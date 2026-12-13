# Contributing to Echidna

Echidna is maintainer-led. [@supermarsx](https://github.com/supermarsx) has final say on what fits and what merges. Focused patches, reproducible reports, and documentation fixes are welcome. A working patch isn't necessarily something the project wants to carry. Forking and redistribution are governed by the [project license](license.md), not the standard MIT license.

- Check [Issues](https://github.com/supermarsx/echidna/issues) first. Use the [general thread](https://github.com/supermarsx/echidna/discussions/23) for questions or setup experiences and the [security policy](security.md) for private reports.
- Send small fixes directly as focused pull requests against `main`. Discuss bigger changes first, especially new hook paths, privileged services, dependency changes and release or install behavior.
- Keep one change per PR. Explain what changed, why, and how you checked it. Include a regression test where practical. Respect the low-latency DSP and keep recovery instructions accurate.
- Run `make test` for native and Python changes (CMake, Ninja, a C/C++ compiler, a JDK with JNI headers, and Python 3). For Android changes run `make check-android` with the toolchain in [Build & Install](docs/build-install.md). Say which checks you couldn't run. Label host, emulator, and physical-device evidence separately; an APK build alone doesn't prove rooted audio works.
- Never commit secrets, private logs, real call recordings, or release binaries. Use synthetic or consented samples. Follow the [code of conduct](code_of_conduct.md) and [accessibility guidance](accessibility.md).

Any device tests should use a device you control, with a known recovery path. See [verification](docs/verification.md) for what has and hasn't been tested.
