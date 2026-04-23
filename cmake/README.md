# cmake

CMake modules included by the root `CMakeLists.txt`.

| Module                    | Purpose                                                      |
|---------------------------|--------------------------------------------------------------|
| `Version.cmake`           | Extracts `major.minor.patch` from git tags via `SetupVersion()` |
| `UnitTest.cmake`          | Downloads GoogleTest (FetchContent) and provides `AddUnitTest()` / `AddMockUnitTest()` |
| `DocGen.cmake`            | Registers a `Doxygen` build target via `SetupDocGen()`       |
