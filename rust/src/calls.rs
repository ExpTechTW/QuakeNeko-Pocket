//! Runs commands off the UI isolate, in the order they must run.
//!
//! flutter_rust_bridge would run each call on its worker pool. Two calls made
//! one after the other can then run in either order, and as many slow ones as
//! there are workers stop every other. So a call has two halves: [`begin`]
//! puts it in line at once, on the caller's thread, and [`finish`] waits for
//! the answer. Commands of one window that must keep their order share that
//! window's [`Lane`]; the others get a thread each ([`Turn`]).

use std::collections::HashMap;
use std::panic::{AssertUnwindSafe, catch_unwind};
use std::sync::atomic::{AtomicU32, Ordering};
use std::sync::{LazyLock, Mutex, mpsc};
use std::thread;

use tokio::sync::oneshot;

use crate::commands::{self, Call, Reply, Turn};
use crate::{lock, startup};

type Answer = Result<Reply, String>;
type Job = Box<dyn FnOnce() + Send>;

/// The answers calls are waiting for, by ticket.
static WAITING: LazyLock<Mutex<HashMap<u32, oneshot::Receiver<Answer>>>> =
    LazyLock::new(Mutex::default);
static NEXT: AtomicU32 = AtomicU32::new(1);

/// One window's commands, one after the other. The thread ends with the
/// shell that owns the lane.
pub(crate) struct Lane(mpsc::Sender<Job>);

impl Lane {
    pub(crate) fn new() -> Self {
        let (tx, rx) = mpsc::channel::<Job>();
        thread::Builder::new()
            .name("qn-commands".into())
            .spawn(move || {
                while let Ok(job) = rx.recv() {
                    job();
                }
            })
            .expect("spawn command lane");
        Self(tx)
    }
}

/// Starts `command` and returns its ticket for [`finish`]. Never waits: the
/// UI isolate calls it directly, so that calls line up in the order they are
/// made. An error is the call's answer.
pub(crate) fn begin(window: String, command: &str, args_json: String) -> u32 {
    let ticket = NEXT.fetch_add(1, Ordering::Relaxed);
    let (tx, rx) = oneshot::channel();
    lock(&WAITING).insert(ticket, rx);
    if let Err((tx, err)) = start(window, command, args_json, tx) {
        let _ = tx.send(Err(err));
    }
    ticket
}

fn start(
    window: String,
    command: &str,
    args_json: String,
    tx: oneshot::Sender<Answer>,
) -> Result<(), (oneshot::Sender<Answer>, String)> {
    let found =
        startup::hub().and_then(|hub| Ok((commands::find(command)?, hub.shell_for(&window)?, hub)));
    let (command, shell, hub) = match found {
        Ok(found) => found,
        Err(err) => return Err((tx, err)),
    };
    let job: Job = Box::new(move || {
        let answer = guarded(|| Call::new(hub, window, command, &args_json)?.run());
        // Nobody waits any more when the page went away.
        let _ = tx.send(answer);
    });
    match command.turn {
        // A closed lane drops the job and with it the sender, which
        // `finish` reports.
        Turn::InOrder => drop(shell.lane.0.send(job)),
        Turn::Aside => {
            let spawned = thread::Builder::new().name("qn-command".into()).spawn(job);
            if let Err(err) = spawned {
                log::warn!("cannot start a thread for {}: {err}", command.name);
            }
        }
    }
    Ok(())
}

/// The answer of `work`, or an error when it panicked: a lane must outlive
/// one bad command. The panic hook has logged the panic.
fn guarded(work: impl FnOnce() -> Answer) -> Answer {
    catch_unwind(AssertUnwindSafe(work))
        .unwrap_or_else(|_| Err("the command failed unexpectedly; the log has the details".into()))
}

/// Waits for the answer to call `ticket`.
pub(crate) async fn finish(ticket: u32) -> Answer {
    let waiting = lock(&WAITING).remove(&ticket);
    match waiting {
        Some(answer) => answer
            .await
            .unwrap_or_else(|_| Err("the engine stopped before the command finished".into())),
        None => Err(format!("no call {ticket}")),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    use std::time::Duration;

    #[test]
    fn a_lane_keeps_the_order_and_outlives_a_panic() {
        let lane = Lane::new();
        let (tx, rx) = mpsc::channel();
        for n in 0..20u64 {
            let tx = tx.clone();
            let job: Job = Box::new(move || {
                // The first ones take longest, so any two that ran at the
                // same time would finish out of order.
                thread::sleep(Duration::from_millis(20 - n));
                let answer = guarded(|| if n == 3 { panic!("boom") } else { json(n) });
                let _ = tx.send((n, answer.is_ok()));
            });
            lane.0.send(job).expect("lane");
        }
        drop(tx);
        let got: Vec<(u64, bool)> = rx.iter().collect();
        let want: Vec<(u64, bool)> = (0..20).map(|n| (n, n != 3)).collect();
        assert_eq!(got, want);
    }

    fn json(n: u64) -> Answer {
        Ok(Reply::Json(n.to_string()))
    }

    #[test]
    fn a_call_without_a_hub_answers_with_an_error() {
        let ticket = begin("main".into(), "engine_info", String::new());
        let runtime = tokio::runtime::Builder::new_current_thread()
            .build()
            .expect("runtime");
        assert_eq!(
            runtime.block_on(finish(ticket)),
            Err("the engine is not running".into())
        );
        // Asked for once only.
        assert!(runtime.block_on(finish(ticket)).is_err());
    }
}
