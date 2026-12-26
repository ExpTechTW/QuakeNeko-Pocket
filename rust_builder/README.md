# rust_builder

Builds the crate in [`rust/`](../rust) into the app: a Dart build hook (`hook/build.dart`)
on iOS, [cargokit](cargokit) from Gradle on Android. There is no app code here.

How the two are pinned to the toolchain:
[AGENTS.md § iOS dependencies](../AGENTS.md#ios-dependencies) and
[§ Cargokit toolchain pin](../AGENTS.md#cargokit-toolchain-pin).
