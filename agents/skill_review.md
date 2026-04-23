# Review Skill

Review C++ and CMake code with the thoroughness of an expert who cares about
correctness, safety, style, and long-term maintainability. Be specific and
constructive — every comment must reference a rule or explain a consequence.

## When to Use

- Before marking any implementation task complete
- During pull request review
- When auditing an unfamiliar module

---

## Review Checklist

### Naming and Style

- [ ] All names match Google C++ Style (see `skill_develop.md` naming table).
- [ ] File names are `lower_case.h` / `lower_case.cc`.
- [ ] No abbreviations that obscure meaning (`buf` for a local is fine;
      `mgr`, `proc`, `util` in a type name are not).
- [ ] `clang-format` has been applied — no manual formatting quirks.
- [ ] `clang-tidy` reports no violations.

### Header Hygiene

- [ ] Every header has an include guard or `#pragma once`.
- [ ] No `using namespace` in any header.
- [ ] Headers include only what they directly use — no transitive leakage.
- [ ] Types used only as pointers/references are forward-declared, not included.
- [ ] Public headers expose only the intended API — no internal types leaked.

### Memory and Ownership

- [ ] No raw `new` / `delete` in production code.
- [ ] Ownership is expressed in the type system (`unique_ptr` for unique,
      `shared_ptr` for shared, raw pointer for borrowed).
- [ ] No dangling pointer risk — lifetimes are clear from the API.
- [ ] Containers are preferred over manual arrays when size is not fixed.

### Const-Correctness

- [ ] Every method that does not mutate state is marked `const`.
- [ ] Large parameters are passed by `const&` (or `string_view`).
- [ ] Local variables that are not mutated are declared `const`.

### Error Handling

- [ ] No errors are silently swallowed.
- [ ] Return types communicate failure (`bool`, enum, `optional`, `expected`).
- [ ] `assert()` is used only for programmer-error invariants, not runtime
      conditions from user input or I/O.

### Modern C++ Practices

- [ ] No C-style casts — use `static_cast`, `reinterpret_cast`, etc.
- [ ] No `printf` / `scanf` — use `std::` streams or a logging library.
- [ ] No manual resource management where RAII applies.
- [ ] `std::move` used correctly — not applied to `const` objects or after
      the value is still needed.
- [ ] No magic numbers — use named `constexpr` constants.
- [ ] `[[nodiscard]]` applied where ignoring the return value is a bug.

### Logic and Correctness

- [ ] Off-by-one errors checked in loops and index arithmetic.
- [ ] Integer overflow risk assessed for arithmetic on user-controlled values.
- [ ] Signed / unsigned comparison warnings are absent.
- [ ] Thread safety is addressed if shared data is involved.

### CMake

- [ ] Only `target_*` commands used — no global `include_directories`,
      `link_libraries`, or `add_definitions`.
- [ ] Dependency visibility (`PRIVATE` / `PUBLIC` / `INTERFACE`) is correct.
- [ ] No hardcoded paths — use `${PROJECT_SOURCE_DIR}` or `${CMAKE_CURRENT_SOURCE_DIR}`.
- [ ] New tests registered with `AddUnitTest()`, not hand-rolled.
- [ ] `cmake_minimum_required` and `project` are present and correct at root.

### Test Coverage

- [ ] Every new public function has at least one test.
- [ ] Happy path, boundary values, and error paths are covered.
- [ ] No `DISABLED_` tests without a tracking issue comment.

---

## How to Report Findings

Use these severity labels:

| Label       | Meaning                                              |
|-------------|------------------------------------------------------|
| **BLOCKER** | Must be fixed before merge — correctness or safety   |
| **MAJOR**   | Should be fixed — style, maintainability, or risk    |
| **MINOR**   | Nice to fix — small inconsistency or style nit       |
| **PRAISE**  | Explicitly good — worth noting to reinforce the pattern |

Format each finding as:

```
[BLOCKER] src/my_class.cc:42 — Raw `new` without corresponding `delete`.
Use `std::make_unique<Foo>()` instead.

[PRAISE] include/my_class.h — Clean minimal header with correct forward
declarations. No leaking of internal types.
```

---

## Rules

- Every finding must name the file and line (or CMakeLists.txt target).
- Do not approve code that has any BLOCKER finding.
- Distinguish personal preference from rule violations — label preferences as MINOR.
- Acknowledge what is done well — a review with only negatives is demoralising
  and less useful.
