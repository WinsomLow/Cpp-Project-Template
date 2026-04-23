# GoogleTest setup via FetchContent.
# Call SetupUnitTest() once after enabling testing.
# Use AddUnitTest() / AddMockUnitTest() to register each test target.

include(FetchContent)
include(GoogleTest)

function(SetupUnitTest)
    FetchContent_Declare(
        googletest
        GIT_REPOSITORY https://github.com/google/googletest.git
        GIT_TAG        v1.15.2
    )
    set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
    set(BUILD_GMOCK             ON CACHE BOOL "" FORCE)
    FetchContent_MakeAvailable(googletest)
endfunction()

# AddUnitTest(target_name source1 [source2 ...])
function(AddUnitTest target_name)
    add_executable(${target_name} ${ARGN})
    target_link_libraries(${target_name} PRIVATE GTest::gtest_main)
    target_include_directories(${target_name} PRIVATE
        "${PROJECT_SOURCE_DIR}/include"
        "${PROJECT_SOURCE_DIR}/src"
    )
    gtest_discover_tests(${target_name})
endfunction()

# AddMockUnitTest(target_name source1 [source2 ...])
function(AddMockUnitTest target_name)
    add_executable(${target_name} ${ARGN})
    target_link_libraries(${target_name} PRIVATE GTest::gtest_main GTest::gmock_main)
    target_include_directories(${target_name} PRIVATE
        "${PROJECT_SOURCE_DIR}/include"
        "${PROJECT_SOURCE_DIR}/src"
    )
    gtest_discover_tests(${target_name})
endfunction()
