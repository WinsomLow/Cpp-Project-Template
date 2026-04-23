# Development Skill

Implement C++ code that is correct, safe, readable, and aligned with the
Google C++ Style Guide.

## When to Use

- Implementing any new class, function, or module
- Adding to an existing source file
- Writing CMakeLists.txt for a new target

---

## C++ Implementation Guidelines

### Naming (Google C++ Style)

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

### Header Hygiene

- Every `.h` file has an `#ifndef` include guard (or `#pragma once`).
- Include only what is directly used in that file — no transitive includes.
- Never `using namespace` in a header.
- Forward-declare types instead of including their full header when only a
  pointer or reference is needed.

### Memory and Ownership

- No raw `new` / `delete`. Use `std::unique_ptr`, `std::shared_ptr`, or
  value types instead.
- Express ownership clearly in function signatures:
  - `T*` / `T&` — borrowed, caller retains ownership
  - `std::unique_ptr<T>` — ownership is transferred
- Prefer stack allocation and value semantics over heap when the size is known.

### Const-Correctness

- Mark every method that does not mutate state `const`.
- Pass large objects by `const&`; pass small trivial types by value.
- Prefer `const` local variables; only drop `const` when mutation is required.

### Error Handling

- Return `bool`, an error enum, or a `std::expected`/`std::optional` for
  recoverable errors — do not use exceptions unless the codebase already does.
- Never silently swallow an error or return a sentinel value without documenting it.
- Use `assert()` only for invariants that indicate programmer error, not
  runtime conditions.

### Modern C++ Practices

- Prefer range-based `for` loops and `std::` algorithms over raw index loops.
- Use `auto` when the type is obvious from the right-hand side; avoid it when
  it obscures the type.
- Prefer `constexpr` and `const` over `#define` for constants.
- Use `[[nodiscard]]` on functions whose return value must not be ignored.
- Prefer `std::string_view` over `const std::string&` for read-only string params.
- Use `std::move` when transferring ownership of a local into a function or
  container; avoid unnecessary copies.

---

## CMake Guidelines

- Use `target_*` commands exclusively — no global `include_directories`,
  `link_libraries`, or `add_definitions`.
- Visibility:
  - `PRIVATE` — dependency used only in the implementation, not exposed.
  - `PUBLIC`  — dependency needed by both the implementation and callers.
  - `INTERFACE` — propagated to callers only (header-only libraries).
- New library pattern:
  ```cmake
  add_library(my_lib STATIC my_lib.cc)
  target_include_directories(my_lib
      PUBLIC  "${PROJECT_SOURCE_DIR}/include"
      PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}"
  )
  ```
- New executable pattern:
  ```cmake
  add_executable(my_app main.cc)
  target_link_libraries(my_app PRIVATE my_lib)
  ```
- Register tests with `AddUnitTest()` — do not hand-write `add_executable` +
  `gtest_discover_tests` for unit tests.

---

## Process

1. Write the header (`.h`) — public API, minimal includes, no implementation.
2. Write the implementation (`.cc`) — include only the matching header first,
   then other dependencies.
3. Wire the target in `CMakeLists.txt`.
4. Build and fix all warnings — warnings are treated as errors.
5. Run clang-format: `clang-format -i <file>`.
6. Verify clang-tidy is clean before marking the task done.

## Rules

- No TODO comments in committed code — open a task instead.
- One class per file unless the types are trivially small and tightly coupled.
- Keep functions under ~40 lines; extract helpers when logic nests more than
  two levels deep.
- Do not add code that is not required by the current task (no speculative
  abstractions).
