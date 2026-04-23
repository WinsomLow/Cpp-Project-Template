# Cpp-Project-Template

Generic C++ project template with a CMake module system, GoogleTest
integration, and GitHub Actions CI.

## Architecture

Public API headers live in `include/`; implementation-private headers stay in
`src/` alongside their `.cc` files.

### Directory layout

```
cmake/        CMake modules (Version, UnitTest, DocGen)
include/      Public headers
src/          Library and application source files
tests/
  unit/       GoogleTest unit tests
  benchmark/  Manual performance benchmarks
examples/     Standalone example programs (WITH_EXAMPLES=ON)
pocs/         Proofs of concept (WITH_POCS=ON)
3rdparty/     Vendored third-party libraries
docs/
  Convention/   Coding standards and style guides
  Design/       Architecture and design decisions
  WayOfWorking/ Development workflow
resources/    Static assets (icons, configs, etc.)
testcases/    Manual test inputs
scripts/      Build and maintenance scripts
agents/       Agent guidelines and skills
  MainAgent.md        Project context and quick reference
  skill_plan.md       Planning skill — design before coding
  skill_develop.md    Development skill — Google C++ implementation
  skill_unit_test.md  Unit test skill — GTest and GMock
  skill_review.md     Review skill — C++ and CMake expert review
  skill_advanced_test.md  Advanced test skill — benchmarking and profiling
```

## Build

```bash
cmake -S . -B build -G Ninja
cmake --build build
ctest --test-dir build --output-on-failure
```

### Build options

| Option           | Default | Description                           |
|------------------|---------|---------------------------------------|
| `WITH_TESTS`     | ON      | Compile and register GoogleTest suite |
| `WITH_EXAMPLES`  | OFF     | Build example applications            |
| `WITH_POCS`      | OFF     | Build proofs-of-concept targets       |
| `WITH_DOCS_GEN`  | OFF     | Generate Doxygen API docs             |

Generate docs after enabling:

```bash
cmake --build build --target Doxygen
```

## CMake modules (`cmake/`)

| Module           | Purpose                                                        |
|------------------|----------------------------------------------------------------|
| `Version.cmake`  | Git-tag-based version (major.minor.patch) via `SetupVersion()` |
| `UnitTest.cmake` | GoogleTest via FetchContent + `AddUnitTest()` / `AddMockUnitTest()` |
| `DocGen.cmake`   | Doxygen HTML/XML via `SetupDocGen()`                           |

## Adding a library

1. Add `.cc` files under `src/`.
2. In `src/CMakeLists.txt`, define the target:
   ```cmake
   add_library(my_lib STATIC my_feature.cc)
   target_include_directories(my_lib
       PUBLIC  "${PROJECT_SOURCE_DIR}/include"
       PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}"
   )
   ```
3. Place public headers in `include/` and register them in
   `include/CMakeLists.txt`.

## Adding a test

In `tests/unit/CMakeLists.txt`:

```cmake
AddUnitTest(my_feature_test my_feature_test.cc)
target_link_libraries(my_feature_test PRIVATE my_lib)
```

## Adding an executable

In `src/CMakeLists.txt`:

```cmake
add_executable(my_app main.cc)
target_link_libraries(my_app PRIVATE my_lib)
```

## Coding convention

Pure [Google C++ Style Guide](https://google.github.io/styleguide/cppguide.html).

| Entity               | Convention         | Example           |
|----------------------|--------------------|-------------------|
| Types / Classes      | `CamelCase`        | `MyClass`         |
| Functions / Methods  | `CamelCase`        | `ComputeValue()`  |
| Variables / Params   | `lower_case`       | `my_variable`     |
| Private members      | `lower_case_`      | `value_`          |
| Constants            | `kCamelCase`       | `kMaxRetries`     |
| Namespaces           | `lower_case`       | `my_namespace`    |
| Macros               | `UPPER_CASE`       | `MY_MACRO`        |
| Files                | `lower_case.h/.cc` | `my_class.h`      |

Enforced by `.clang-tidy` (naming) and `.clang-format` (`BasedOnStyle: Google`).

## Skills

Apply the relevant skill for each type of task:

| Task                        | Skill file                  |
|-----------------------------|-----------------------------|
| Designing a new feature     | `skill_plan.md`             |
| Writing C++ / CMake code    | `skill_develop.md`          |
| Writing unit tests          | `skill_unit_test.md`        |
| Reviewing code or a PR      | `skill_review.md`           |
| Benchmarking / profiling    | `skill_advanced_test.md`    |
