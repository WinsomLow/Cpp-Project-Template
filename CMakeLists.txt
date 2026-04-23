cmake_minimum_required(VERSION 3.22)

# === Compiler & Language ===
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(COMMON_WARNING_FLAGS)
if(MSVC)
    list(APPEND COMMON_WARNING_FLAGS /W4)
elseif(CMAKE_CXX_COMPILER_ID MATCHES "Clang|AppleClang")
    list(APPEND COMMON_WARNING_FLAGS
        -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion
    )
elseif(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    list(APPEND COMMON_WARNING_FLAGS
        -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion -Wold-style-cast
    )
endif()
if(COMMON_WARNING_FLAGS)
    add_compile_options(${COMMON_WARNING_FLAGS})
endif()

# === CMake Modules ===
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

include(FetchContent)
set(FETCHCONTENT_BASE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/dist")

include(Version)
SetupVersion()

# === Project Declaration ===
project(GeneralCppTemplate VERSION ${GIT_VERSION_FULL} LANGUAGES CXX)

message(STATUS "Building ${PROJECT_NAME} v${PROJECT_VERSION} (${GIT_SHORT_HASH})")

# === Output Directories ===
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")

# === Build Options ===
option(WITH_TESTS    "Build the automated test suite"        ON)
option(WITH_EXAMPLES "Build example applications"            OFF)
option(WITH_POCS     "Build proofs of concept"               OFF)
option(WITH_DOCS_GEN "Generate API documentation (Doxygen)"  OFF)

# === Documentation ===
if(WITH_DOCS_GEN)
    include(DocGen)
    SetupDocGen()
endif()

# === Third-Party Dependencies ===
add_subdirectory(3rdparty)

# === Public Headers ===
include_directories("${CMAKE_CURRENT_SOURCE_DIR}/include")
include("${CMAKE_CURRENT_SOURCE_DIR}/include/CMakeLists.txt")

# === Core Sources ===
add_subdirectory(src)

# === Tests ===
if(WITH_TESTS)
    enable_testing()
    include(UnitTest)
    SetupUnitTest()
    add_subdirectory(tests)
endif()

# === Examples ===
if(WITH_EXAMPLES)
    add_subdirectory(examples)
endif()

# === POCs ===
if(WITH_POCS)
    add_subdirectory(pocs)
endif()
