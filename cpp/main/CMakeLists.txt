
project(main)
add_executable(main "src/main.c")

set_target_properties(main PROPERTIES
    C_STANDARD 11
    C_STANDARD_REQUIRED ON
    C_EXTENSIONS OFF
)