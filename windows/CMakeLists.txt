cmake_minimum_required(VERSION 3.14)
project(smartmenukiosk LANGUAGES CXX)

set(BINARY_NAME "smartmenukiosk")

set(CMAKE_CXX_STANDARD 17)

# Configure build output directory
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE "Release")
endif()

# Flutter library that was generated as part of the build.
# If FLUTTER_ROOT is not set, this will look for flutter inside the build dir.
set(FLUTTER_ROOT "flutter" CACHE STRING "The Flutter Engine root")

# Configuration provided via flutter tool arguments.
include(${FLUTTER_ROOT}/windows/generated_config.cmake)

# Define the application target.
# Any application must have a main() function that returns an int,
# as shown below.
add_executable(${BINARY_NAME} WIN32
  "${FLUTTER_ROOT}/windows/runner/main.cpp"
  "${FLUTTER_ROOT}/windows/runner/utils.cpp"
  "${FLUTTER_ROOT}/windows/runner/win32_window.cpp"
  "runner/main.cpp"
  "runner/utils.cpp"
  "runner/win32_window.cpp"
)

# Apply the standard set of build settings associated with using the Flutter
# embedding as described at https://github.com/flutter/flutter/wiki/Desktop-shells
apply_standard_settings(${BINARY_NAME})

# Resolve any Windows target platform version issues
if(MSVC)
  target_compile_options(${BINARY_NAME} PRIVATE
    /W4 /WX
    /EHsc
  )
endif()

# Add plugin targets
add_subdirectory(flutter)

# Apply the standard set of build settings associated with using the Flutter
# embedding, as described at:
# https://github.com/flutter/flutter/wiki/Desktop-shells
target_link_libraries(${BINARY_NAME} PRIVATE flutter flutter_wrapper_app)

# Enable Windows Runtime for the flutter_wrapper_app to build correctly.
# Not strictly necessary, but highly recommended.
target_compile_options(${BINARY_NAME} PRIVATE /EHsc /W4 /WX)
