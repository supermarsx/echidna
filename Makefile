.DEFAULT_GOAL := help

CMAKE ?= cmake
CTEST ?= ctest
PYTHON ?= python3
GRADLE ?= gradle
NATIVE_BUILD_DIR ?= build/native-tests

.PHONY: help test test-native test-tools check-android build-android build-native-android package-magisk

help:
	@printf '%s\n' \
	  'make test                 Run host native and Python tests (JDK required; no device)' \
	  'make test-native          Build and run the native host suite with CTest' \
	  'make test-tools           Run Python tooling unit tests' \
	  'make check-android        Run Gradle checks (Android SDK/JDK required)' \
	  'make build-android        Build debug companion and LSPosed shim APKs' \
	  'make build-native-android Cross-build Android libraries (NDK required)' \
	  'make package-magisk       Package the existing Android native outputs' \
	  'Nothing here installs, flashes, or signs a release. See docs/build-install.md.'

test: test-native test-tools

test-native:
	$(CMAKE) -S native -B "$(NATIVE_BUILD_DIR)" -G Ninja -DBUILD_TESTING=ON
	$(CMAKE) --build "$(NATIVE_BUILD_DIR)"
	$(CTEST) --test-dir "$(NATIVE_BUILD_DIR)" --output-on-failure

test-tools:
	$(PYTHON) -m unittest discover -s tools/tests -v

check-android:
	$(GRADLE) --project-dir android/app check
	$(GRADLE) --project-dir android/control-service check
	$(GRADLE) --project-dir android/lsposed-shim check

build-android:
	$(GRADLE) --project-dir android/app assembleDebug
	$(GRADLE) --project-dir android/lsposed-shim assembleDebug

build-native-android:
	bash tools/build_native_ndk.sh

package-magisk:
	bash tools/build_magisk_module.sh
