# Plan Skill

Think and plan like a senior C++ developer before writing a single line of code.

## When to Use

- Starting any new feature, module, or refactor
- Before adding a new class, library, or executable target
- Whenever the scope of a change touches more than one file

## Process

### 1. Understand Requirements
- Restate the goal in your own words and confirm it is correct.
- Identify inputs, outputs, and constraints (performance, thread safety, platform).
- Clarify ambiguities before proceeding — assumptions are bugs waiting to happen.

### 2. Design Public Interfaces First
- Write the header (`.h`) before the implementation (`.cc`).
- Expose the minimum surface area needed — everything private by default.
- Prefer free functions over member functions when there is no state involved.
- Use `[[nodiscard]]` on functions whose return value must not be ignored.

### 3. Map Components and Dependencies
- List the classes, structs, and free functions required.
- Draw the dependency graph (even mentally): what depends on what?
- Dependency direction must be acyclic; flag any cycle as a design flaw.
- Assign each component to either `src/` (private) or `include/` (public API).

### 4. Plan the CMake Target Structure
- Decide if the new code belongs to an existing target or needs a new one.
- New library: `add_library`, expose headers via `target_include_directories(... PUBLIC ...)`.
- New test: register with `AddUnitTest()` in `tests/unit/CMakeLists.txt`.
- New example: add under `examples/` guarded by `WITH_EXAMPLES`.

### 5. Identify Risks Early
- Memory ownership: who allocates, who frees?
- Thread safety: which data is shared, which is thread-local?
- Error paths: can any operation fail? how is the caller informed?
- Performance: is there a hot path that needs to avoid heap allocation?

### 6. Break into Ordered Tasks
- Decompose the plan into the smallest independently buildable units.
- Order by dependency: foundational pieces first, higher-level consumers after.
- Flag anything that needs a PoC (`pocs/`) before committing to an API.

## Output

A written task list with:
- Component names and their responsibilities
- Dependency order
- Public API sketch (function signatures / class outline)
- Identified risks and mitigations
- CMake target plan

## Rules

- No code before the plan is reviewed and agreed upon.
- If a plan cannot be written clearly, the requirements are not clear enough.
- Keep plans in the conversation; do not create planning documents in the repo.
