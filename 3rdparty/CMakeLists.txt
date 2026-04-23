# Third-party vendored dependencies.
#
# For libraries that ship their own CMakeLists.txt use add_subdirectory():
#   add_subdirectory(spdlog)
#
# For header-only or manual installs, expose them as INTERFACE targets:
#   add_library(my_lib INTERFACE)
#   target_include_directories(my_lib INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}/my_lib/include)
#
# Downloaded deps (via FetchContent) are declared in the root CMakeLists.txt.
