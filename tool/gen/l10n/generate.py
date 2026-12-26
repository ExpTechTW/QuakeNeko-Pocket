"""Merges the desktop's strings with Pocket's own and writes lib/l10n.

Not run by hand: tool/gen/l10n_from_desktop.sh imports and generates, and
tool/check/l10n.sh runs `--check`. It needs python3 and nothing else, so the
gate can regenerate everything on a runner that has neither the toolchain nor
a QuakeNeko source tree.

    generate.py --import <QuakeNeko tree> --rev <sha>   refresh the snapshot
    generate.py                                         write lib/l10n
    generate.py --check                                 fail if lib/l10n is stale

Inputs, all next to this file:

    desktop/<lang>.json   the desktop's locale files, copied verbatim
    desktop/source.json   the commit they came from, and which keys are looked
                          up by name at run time
    pocket/<lang>.json    `strings` the desktop does not have, and `overrides`
                          that replace a desktop text under the same key
    reviewed.json         desktop texts that name a key or the mouse and are
                          left alone on purpose, with the reason

The snapshot is checked in rather than only its hash. A hash could say that
something is stale but not what the output should be, and editing one Pocket
string would then need the QuakeNeko source.
"""

import argparse
import json
import pathlib
import re
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[2]
DESKTOP = HERE / "desktop"
POCKET = HERE / "pocket"
OUT = ROOT / "lib" / "l10n"

# Desktop language → ARB locale. Simplified Chinese is the plain `zh` file:
# gen-l10n insists on a base file once `zh_TW` exists, `zh` means Simplified to
# CLDR and to Material's own strings, and a separate zh_CN would be a second
# copy of it. `Locale('zh', 'CN')` resolves to it.
LOCALES = {"zh-TW": "zh_TW", "zh-CN": "zh", "en": "en", "ja": "ja", "ko": "ko"}
TEMPLATE = "en"

REGENERATE = "tool/gen/l10n_from_desktop.sh"

# The desktop's own rule (src/i18n/fill.ts). Any other brace is text.
PLACEHOLDER = re.compile(r"\{([A-Za-z0-9_]+)\}")

DART_RESERVED = set(
    "abstract as assert async await base break case catch class const continue "
    "covariant default deferred do dynamic else enum export extends extension "
    "external factory false final finally for function get hide if implements "
    "import in interface is late library mixin new null of on operator part "
    "required rethrow return sealed set show static super switch sync this "
    "throw true try typedef var void when while with yield".split()
)
# Names the generated class already has.
CLASS_MEMBERS = {
    "of", "delegate", "localizationsDelegates", "supportedLocales",
    "localeName", "hashCode", "runtimeType", "toString", "noSuchMethod",
}  # fmt: skip

# Words that only make sense with a mouse, a keyboard, or a desktop window. A
# key whose text has one in any language needs an override or an entry in
# reviewed.json, so a string the desktop adds later cannot slip in unread.
KEY_NAMES = (
    r"[⌘⌥⇧⌃⎋⌫]|\b(?:Shift(?! window)|Esc|Enter(?! an? | at )|Backspace|Ctrl|Alt)\b"
    r"|[（(](?:End|Home|Delete|[←→↑↓=\-])[)）]"
    r"|[（(][A-Z](?: 開關| 开关| toggles| で切替|로 전환)"
)
DESKTOP_WORDS = {
    "zh-TW": r"右鍵|左鍵|滑鼠|游標|滑過|懸停|滾輪|鍵盤|快捷鍵|按鍵|拖放|拖入|拖到|放開以"
    r"|系統匣|電腦|視窗|處按",
    "zh-CN": r"右键|左键|鼠标|光标|悬停|滚轮|键盘|快捷键|按键|拖放|拖入|拖到|松开以"
    r"|托盘|电脑|(?<!时间)窗口|处按",
    "en": r"(?i)\bclick|\bdouble-click|\bmouse|\bhover|\bpointer|\bcursor|\bwheel\b"
    r"|\bkeyboard|\bshortcut|\bpress (?!start)|\bdrop (?:RESP|files|response|local)"
    r"|\bdropped files|\band drop\b|\btray\b|\bcomputer\b"
    r"|\b(?:main|new|every|into this|on this) window\b",
    "ja": r"クリック|マウス|カーソル|ポインタ|ホイール|キーボード|ショートカット|ドロップ"
    r"|トレイ|コンピューター|(?<!波形)ウィンドウ|を押す",
    "ko": r"클릭|마우스|커서|포인터|휠|키보드|단축키|끌어다|트레이|컴퓨터|이 창|새 창|모든 창"
    r"|누르거나",
}


class Failure(Exception):
    """One or more problems the person running the script has to fix."""


def unique(pairs):
    """An object with no key twice. JSON keeps the last copy without a word, so
    an edit to the other one would do nothing."""
    seen = {}
    for key, value in pairs:
        if key in seen:
            raise ValueError(f"{key} is defined twice")
        seen[key] = value
    return seen


def read_json(path):
    try:
        return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique)
    except (OSError, ValueError) as error:
        shown = path.relative_to(ROOT) if path.is_relative_to(ROOT) else path
        raise Failure(f"{shown}: {error}") from error


def write_json(value):
    return json.dumps(value, ensure_ascii=False, indent=2) + "\n"


def camel(key):
    """`wave.reason_ok` → `waveReasonOk`; `lang.zh-TW` → `langZhTW`."""
    head, *rest = re.split(r"[._-]", key)
    return head + "".join(part[:1].upper() + part[1:] for part in rest)


def dart_parameter(name):
    """A placeholder's Dart name. `class` is a word Dart keeps for itself."""
    result = camel(name)
    return f"{result}_" if result in DART_RESERVED else result


def placeholders(text):
    return set(PLACEHOLDER.findall(text))


def icu(text):
    """The desktop's text as an ICU message (`use-escaping: true`).

    An apostrophe opens a quote in ICU, so it is doubled; a brace that is not
    a placeholder is quoted.
    """
    out = []
    end = 0
    for match in PLACEHOLDER.finditer(text):
        out.append(icu_literal(text[end : match.start()]))
        out.append("{" + dart_parameter(match.group(1)) + "}")
        end = match.end()
    out.append(icu_literal(text[end:]))
    return "".join(out)


def icu_literal(text):
    return re.sub(r"[{}]+", lambda m: f"'{m.group()}'", text.replace("'", "''"))


# ── Import ──────────────────────────────────────────────────────────────────


def scan_dynamic(tree, keys):
    """Which keys the desktop does not spell out where it uses them.

    `prefixes`: a template literal in the page (`wave.status_${status}`) or a
    format! in the engine, where the rest of the key is a value.
    `messages`: whole keys the engine sends as text (MessageView.key and the
    axis labels), found as literals in its sources. Tests are not read: they
    name keys the engine never sends.
    """
    prefixes = set()
    messages = set()
    page = tree / "apps" / "desktop" / "src"
    for path in sorted([*page.rglob("*.ts"), *page.rglob("*.tsx")]):
        if ".test." in path.name:
            continue
        text = path.read_text(encoding="utf-8")
        prefixes.update(re.findall(r"`([a-z][\w-]*\.[\w.-]*)\$\{", text))
    rust = [*(tree / "crates").glob("*/src"), tree / "apps/desktop/src-tauri/src"]
    for path in sorted(p for base in rust for p in base.rglob("*.rs")):
        text = path.read_text(encoding="utf-8")
        messages.update(re.findall(r'"([a-z][\w-]*(?:\.[\w-]+)+)"', text))
        prefixes.update(re.findall(r'"([a-z][\w-]*\.[\w.-]*)\{\}"', text))
    return {
        "prefixes": sorted(p for p in prefixes if any(k.startswith(p) for k in keys)),
        "messages": sorted(messages & keys),
    }


def import_snapshot(tree, rev):
    locales = tree / "apps" / "desktop" / "src" / "i18n" / "locales"
    fresh = {lang: read_json(locales / f"{lang}.json") for lang in LOCALES}
    known = {path.stem for path in locales.glob("*.json")}
    if known != set(LOCALES):
        raise Failure(
            f"the desktop has the languages {sorted(known)}, this script knows "
            f"{sorted(LOCALES)}: add the new one to LOCALES and to AppLanguage"
        )
    overridden = set(read_json(POCKET / f"{TEMPLATE}.json")["overrides"])
    for lang, strings in fresh.items():
        path = DESKTOP / f"{lang}.json"
        before = read_json(path) if path.exists() else {}
        for key in sorted(overridden & set(strings)):
            if key in before and before[key] != strings[key]:
                print(
                    f"  review: {lang} {key} changed upstream and Pocket overrides it\n"
                    f"      was {before[key]}\n      now {strings[key]}",
                    file=sys.stderr,
                )
        DESKTOP.mkdir(exist_ok=True)
        path.write_text(write_json(dict(sorted(strings.items()))), encoding="utf-8")
    source = {"rev": rev, **scan_dynamic(tree, set(fresh[TEMPLATE]))}
    (DESKTOP / "source.json").write_text(write_json(source), encoding="utf-8")


# ── Merge ───────────────────────────────────────────────────────────────────


def flagged(desktop):
    """Key → the languages whose desktop text names a key or the mouse."""
    found = {}
    for lang, strings in desktop.items():
        pattern = re.compile(DESKTOP_WORDS[lang])
        keys = re.compile(KEY_NAMES)
        for key, text in strings.items():
            if pattern.search(text) or keys.search(text):
                found.setdefault(key, []).append(lang)
    return found


def merge():
    """{lang: {key: text}}, {key: description}, after every consistency check."""
    problems = []
    desktop = {lang: read_json(DESKTOP / f"{lang}.json") for lang in LOCALES}
    pocket = {lang: read_json(POCKET / f"{lang}.json") for lang in LOCALES}
    base = set(desktop[TEMPLATE])
    own = set(pocket[TEMPLATE]["strings"])
    overrides = set(pocket[TEMPLATE]["overrides"])

    for lang in LOCALES:
        for name, have, want in (
            (f"desktop/{lang}.json", set(desktop[lang]), base),
            (f"pocket/{lang}.json strings", set(pocket[lang]["strings"]), own),
            (f"pocket/{lang}.json overrides", set(pocket[lang]["overrides"]), overrides),
        ):
            for key in sorted(want - have):
                problems.append(f"{name}: {key} is missing")
            for key in sorted(have - want):
                problems.append(f"{name}: {key} is not in the {TEMPLATE} file")
        for section, strings in pocket[lang].items():
            for key, text in strings.items():
                if not text.strip():
                    problems.append(f"pocket/{lang}.json {section}: {key} is empty")
    for key in sorted(own & base):
        problems.append(f"pocket strings: the desktop has {key} — use it, or override it")
    for key in sorted(overrides - base):
        problems.append(f"pocket overrides: the desktop has no {key} any more")

    reviewed = {
        key
        for group in read_json(HERE / "reviewed.json").values()
        for keys in group.values()
        for key in keys
    }
    hits = flagged(desktop)
    for key in sorted(set(hits) - overrides - reviewed):
        problems.append(
            f"{key} names a key, the mouse or a window ({', '.join(hits[key])}) and has no "
            f"Pocket wording: {desktop[hits[key][0]][key]}"
        )
    for key in sorted(reviewed - set(hits)):
        problems.append(f"reviewed.json: {key} no longer needs an entry")
    for key in sorted(reviewed & overrides):
        problems.append(f"reviewed.json: {key} is overridden, so it is not left alone")

    texts = {
        lang: {**desktop[lang], **pocket[lang]["strings"], **pocket[lang]["overrides"]}
        for lang in LOCALES
    }
    names = {}
    for key in sorted(texts[TEMPLATE]):
        name = camel(key)
        if not re.fullmatch(r"[a-z][A-Za-z0-9]*", name):
            problems.append(f"{key}: {name} is not a Dart identifier")
        elif name in DART_RESERVED or name in CLASS_MEMBERS:
            problems.append(f"{key}: {name} is taken by Dart or by AppLocalizations")
        if name in names:
            problems.append(f"{key} and {names[name]} both become {name}")
        names[name] = key
        used = placeholders(texts[TEMPLATE][key])
        if key in overrides & base and used != placeholders(desktop[TEMPLATE][key]):
            problems.append(f"{key}: the override does not have the desktop's placeholders")
        if len({dart_parameter(p) for p in used}) != len(used):
            problems.append(f"{key}: two placeholders get the same Dart name")
        for lang in LOCALES:
            other = placeholders(texts[lang].get(key, ""))
            if key in texts[lang] and other != used:
                problems.append(
                    f"{lang} {key}: placeholders {sorted(other)}, {TEMPLATE} has {sorted(used)}"
                )
    if problems:
        raise Failure("\n".join(problems))

    descriptions = {key: key for key in base}
    descriptions |= {key: f"{key} (Pocket wording)" for key in overrides}
    descriptions |= {key: f"{key} (Pocket only)" for key in own}
    return texts, descriptions


# ── Output ──────────────────────────────────────────────────────────────────


def arb(lang, texts, descriptions):
    strings = texts[lang]
    out = {
        "@@locale": LOCALES[lang],
        "@@x-generated": f"{REGENERATE} writes this file. Do not edit it.",
    }
    for key in sorted(strings):
        name = camel(key)
        out[name] = icu(strings[key])
        if lang != TEMPLATE:
            continue
        meta = {"description": descriptions[key]}
        used = sorted(dart_parameter(p) for p in placeholders(strings[key]))
        if used:
            meta["placeholders"] = {name: {"type": "Object"} for name in used}
        out[f"@{name}"] = meta
    return write_json(out)


def desktop_text(texts):
    """The Dart lookup by desktop key, for the keys that arrive as data."""
    source = read_json(DESKTOP / "source.json")
    strings = texts[TEMPLATE]
    prefixes = tuple(source["prefixes"])
    keys = [k for k in sorted(strings) if k in source["messages"] or k.startswith(prefixes)]
    cases = []
    for key in keys:
        used = sorted(placeholders(strings[key]))
        call = ", ".join(f"{dart_parameter(p)}: arg('{p}')" for p in used)
        cases.append(f"    '{key}' => l10n.{camel(key)}{f'({call})' if used else ''},")
    return f"""// GENERATED by {REGENERATE}. Do not edit.
// coverage:ignore-file
// dart format off
library;

import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The text of a desktop message [key] that is only known at run time.
///
/// For keys that arrive as data: what the engine sends (`MessageView.key`, an
/// axis label), and the families the desktop builds from a value
/// (`wave.status_` plus a status, `velocity.model.` plus a model id). A key
/// known when the code is written uses its getter instead, so a wrong one is a
/// compile error.
///
/// Null when the key is not one of those; the caller decides what to show,
/// usually the raw value. [args] uses the desktop's placeholder names, and one
/// that is missing is empty text, as on the desktop.
String? desktopText(
  AppLocalizations l10n,
  String key, [
  Map<String, Object> args = const {{}},
]) {{
  Object arg(String name) => args[name] ?? '';
  return switch (key) {{
{chr(10).join(cases)}
    _ => null,
  }};
}}
"""


def outputs():
    texts, descriptions = merge()
    files = {
        OUT / f"app_{LOCALES[lang]}.arb": arb(lang, texts, descriptions) for lang in LOCALES
    }
    files[OUT / "gen" / "desktop_text.dart"] = desktop_text(texts)
    return files


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--import", dest="tree", type=pathlib.Path)
    parser.add_argument("--rev")
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    if args.tree:
        import_snapshot(args.tree, args.rev)
    files = outputs()
    stale = [
        path
        for path, text in files.items()
        if not path.exists() or path.read_text(encoding="utf-8") != text
    ]
    unknown = sorted(set(OUT.glob("*.arb")) - set(files))
    if args.check:
        if stale or unknown:
            lines = [
                f"{path.relative_to(ROOT)} is not what {REGENERATE} --merge writes"
                for path in stale
            ]
            lines += [f"{path.relative_to(ROOT)} has no source" for path in unknown]
            raise Failure("\n".join(lines))
        return
    for path in unknown:
        path.unlink()
    for path in stale:
        path.write_text(files[path], encoding="utf-8")
        print(f"  wrote {path.relative_to(ROOT)}")


try:
    main()
except Failure as failure:
    # One problem per line on stdout: the gate prefixes each with its own mark.
    print(failure)
    sys.exit(1)
