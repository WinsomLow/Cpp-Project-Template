# Doxygen HTML + XML documentation generation.
# Call SetupDocGen() to register the 'Doxygen' build target.
# Enable with: cmake -DWITH_DOCS_GEN=ON ...
# Build docs:  cmake --build build --target Doxygen

function(SetupDocGen)
    find_package(Doxygen QUIET)

    if(NOT DOXYGEN_FOUND)
        message(STATUS "Doxygen not found — 'Doxygen' target disabled")
        return()
    endif()

    set(DOXYGEN_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/docs/generated")
    set(DOXYGEN_GENERATE_HTML    YES)
    set(DOXYGEN_GENERATE_XML     YES)
    set(DOXYGEN_RECURSIVE        YES)
    set(DOXYGEN_EXTRACT_ALL      YES)
    set(DOXYGEN_PROJECT_NAME     "${PROJECT_NAME}")
    set(DOXYGEN_PROJECT_NUMBER   "${PROJECT_VERSION}")
    set(DOXYGEN_EXCLUDE_PATTERNS
        "*/build/*"
        "*/dist/*"
        "*/3rdparty/*"
        "*/tests/*"
    )

    doxygen_add_docs(Doxygen
        "${CMAKE_SOURCE_DIR}/include"
        "${CMAKE_SOURCE_DIR}/src"
        COMMENT "Generating API documentation with Doxygen"
    )

    message(STATUS "Doxygen found: run 'cmake --build build --target Doxygen'")
endfunction()
