# Advanced Test Skill

Validate performance, memory safety, and correctness under stress using
benchmarking, profiling, and sanitiser tools.

## When to Use

- Before declaring a performance-sensitive feature complete
- When a regression is suspected after a refactor
- When running a release readiness check
- When investigating a memory leak or crash report

---

## Benchmarking

### Setup

Add benchmark targets in `tests/benchmark/CMakeLists.txt`:
```cmake
add_executable(my_feature_bench my_feature_bench.cc)
target_link_libraries(my_feature_bench PRIVATE my_lib benchmark::benchmark_main)
```

Fetch Google Benchmark via FetchContent in the root `CMakeLists.txt` (or
`cmake/UnitTest.cmake`) when benchmarks are enabled.

### Writing a Benchmark

```cpp
#include <benchmark/benchmark.h>
#include "my_feature.h"

static void BM_MyFeature(benchmark::State& state) {
    MyFeature feature;
    for (auto _ : state) {
        benchmark::DoNotOptimize(feature.Compute(state.range(0)));
    }
    state.SetComplexityN(state.range(0));
}
BENCHMARK(BM_MyFeature)->Range(8, 8 << 10)->Complexity();

BENCHMARK_MAIN();
```

### Rules

- Always build in `Release` mode (`-O2` or `/O2`) — debug builds produce
  meaningless benchmark numbers.
- Use `benchmark::DoNotOptimize()` to prevent the compiler from eliding the
  work under test.
- Use `benchmark::ClobberMemory()` after writes to prevent store elision.
- Document the baseline numbers in a comment in the benchmark file so
  regressions are visible in code review.
- Flag any regression greater than **5 %** as a BLOCKER in review.

---

## Sanitisers

Enable via CMake configure flags. Use Clang or GCC.

| Sanitiser                  | Flag                          | Detects                                      |
|----------------------------|-------------------------------|----------------------------------------------|
| AddressSanitizer (ASan)    | `-fsanitize=address`          | Heap/stack overflows, use-after-free, leaks  |
| UndefinedBehaviorSanitizer | `-fsanitize=undefined`        | UB: overflow, null deref, bad casts          |
| ThreadSanitizer (TSan)     | `-fsanitize=thread`           | Data races                                   |
| MemorySanitizer (MSan)     | `-fsanitize=memory`           | Uninitialized memory reads (Clang only)      |

Configure with sanitisers:
```bash
cmake -S . -B build_asan -G Ninja \
    -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer" \
    -DCMAKE_BUILD_TYPE=RelWithDebInfo
cmake --build build_asan
ctest --test-dir build_asan --output-on-failure
```

### Rules

- Run ASan + UBSan together on every CI build that enables tests.
- Fix every sanitiser finding before merging — they represent real bugs.
- Do not suppress a sanitiser report without a documented explanation.

---

## Memory Leak Detection

### Valgrind (Linux)

```bash
valgrind --leak-check=full --error-exitcode=1 ./build/bin/my_app
```

### LeakSanitizer

Included automatically with ASan on Linux. Output appears at process exit.
Set `LSAN_OPTIONS=verbosity=1` for detailed stack traces.

---

## Profiling

### Linux — `perf`

```bash
perf record -g ./build/bin/my_app
perf report
```

### Linux — `gprof`

Build with `-pg`, run the binary, then:
```bash
gprof ./build/bin/my_app gmon.out | less
```

### Windows — Visual Studio Profiler

Use the Performance Profiler (`Alt+F2`) with CPU Usage and Memory Usage
tools enabled. Profile a Release build.

### Interpreting Results

1. Identify the top 3 hot functions by self-time.
2. Check whether they can be improved by:
   - Avoiding heap allocation in the hot path
   - Reducing cache misses (data layout / access pattern)
   - Removing redundant work (caching, lazy evaluation)
   - Using SIMD intrinsics or compiler auto-vectorisation hints
3. Re-benchmark after each change to confirm improvement.

---

## Stress and Fuzz Testing

### Stress Testing

Run the feature under:
- Large input sizes (10×, 100× the typical load)
- Concurrent access from multiple threads (if applicable)
- Randomised input sequences

Report any crash, hang, or output divergence.

### Fuzz Testing (libFuzzer)

```bash
cmake ... -DCMAKE_CXX_FLAGS="-fsanitize=fuzzer,address"
```

Entry point:
```cpp
extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    MyParser parser;
    parser.Parse({reinterpret_cast<const char*>(data), size});
    return 0;
}
```

Run for at least 60 seconds; treat any crash as a BLOCKER.

---

## Output / Deliverables

- Benchmark numbers (before / after) with build configuration noted
- Sanitiser run result: CLEAN or list of findings with severity
- Profiler flamegraph or top-N hot functions
- Memory leak report: CLEAN or leak count with stack traces
- Written summary: what was tested, what was found, what was fixed
