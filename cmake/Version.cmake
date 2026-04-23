# Extracts version from git tags (format: major.minor).
# Call SetupVersion() before project(); it sets:
#   GIT_VERSION_MAJOR, GIT_VERSION_MINOR, GIT_VERSION_PATCH
#   GIT_VERSION_FULL  (major.minor.patch)
#   GIT_SHORT_HASH

find_package(Git QUIET)

function(SetupVersion)
    set(major 0)
    set(minor 1)
    set(patch 0)
    set(hash "unknown")

    if(GIT_FOUND)
        execute_process(
            COMMAND ${GIT_EXECUTABLE} describe --tags --abbrev=0 --match "[0-9]*.[0-9]*"
            WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
            OUTPUT_VARIABLE last_tag
            ERROR_QUIET
            OUTPUT_STRIP_TRAILING_WHITESPACE
        )

        if(last_tag)
            string(REGEX MATCH "^([0-9]+)\\.([0-9]+)" _ "${last_tag}")
            set(major "${CMAKE_MATCH_1}")
            set(minor "${CMAKE_MATCH_2}")

            execute_process(
                COMMAND ${GIT_EXECUTABLE} rev-list "${last_tag}..HEAD" --count
                WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
                OUTPUT_VARIABLE patch
                ERROR_QUIET
                OUTPUT_STRIP_TRAILING_WHITESPACE
            )
        endif()

        execute_process(
            COMMAND ${GIT_EXECUTABLE} rev-parse --short HEAD
            WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
            OUTPUT_VARIABLE hash
            ERROR_QUIET
            OUTPUT_STRIP_TRAILING_WHITESPACE
        )
    endif()

    set(GIT_VERSION_MAJOR "${major}" PARENT_SCOPE)
    set(GIT_VERSION_MINOR "${minor}" PARENT_SCOPE)
    set(GIT_VERSION_PATCH "${patch}" PARENT_SCOPE)
    set(GIT_VERSION_FULL  "${major}.${minor}.${patch}" PARENT_SCOPE)
    set(GIT_SHORT_HASH    "${hash}" PARENT_SCOPE)
endfunction()
