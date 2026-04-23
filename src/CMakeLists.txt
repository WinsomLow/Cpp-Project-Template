# Make src/ itself a valid include root for implementation-private headers.
include_directories("${CMAKE_CURRENT_SOURCE_DIR}")
include_directories("${CMAKE_CURRENT_BINARY_DIR}")

# Add your library and executable targets here. Example:
#
#   add_library(my_lib STATIC
#       my_feature.cc
#   )
#   target_include_directories(my_lib
#       PUBLIC  "${PROJECT_SOURCE_DIR}/include"
#       PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}"
#   )
#
#   add_executable(my_app main.cc)
#   target_link_libraries(my_app PRIVATE my_lib)
