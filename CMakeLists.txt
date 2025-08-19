cmake_minimum_required(VERSION 4.0.3)

project(GuiApp LANGUAGES CXX C)
set(CMAKE_CXX_STANDARD 23)

set(CMAKE_CONFIGURATION_TYPES "Debug;Release;Dist" CACHE STRING
  "Supported build configurations" FORCE
)

if(NOT CMAKE_BUILD_TYPE)
    message(STATUS "    No build type specified, defaulting to 'Debug'.")
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "Choose build type" FORCE)
endif()

if (MSVC)
    # --- Microsoft ---
else()
    # --- GCC/Clang ---
    # Debug: Symbols ON, Optimization OFF
    set(CMAKE_CXX_FLAGS_DEBUG "-g" CACHE STRING "GCC/Clang Debug flags" FORCE)
    # Release: Symbols ON, Optimization ON
    set(CMAKE_CXX_FLAGS_RELEASE "-O3 -g" CACHE STRING "GCC/Clang Release flags" FORCE)
    # Dist: Symbols OFF, Optimization ON
    set(CMAKE_CXX_FLAGS_DIST "-O3" CACHE STRING "GCC/Clang Distribution flags" FORCE)
endif()

set(GENERATED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/generated")

add_executable(GuiApp 
    wayland.c
    ${GENERATED_DIR}/xdg-shell-protocol.c
)

target_include_directories(GuiApp PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${WAYLAND_INCLUDE_DIRS}
    ${GENERATED_DIR}
)

find_package(PkgConfig REQUIRED)
pkg_check_modules(WAYLAND REQUIRED wayland-client)
pkg_check_modules(XKB REQUIRED xkbcommon)

target_link_libraries(GuiApp PRIVATE
    ${WAYLAND_LIBRARIES}
    ${XKB_LIBRARIES}
)
