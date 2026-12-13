cmake_minimum_required(VERSION 3.15)
project(LuauOracle LANGUAGES CXX C)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(LUAU_BUILD_CLI OFF CACHE BOOL "" FORCE)
set(LUAU_BUILD_TESTS OFF CACHE BOOL "" FORCE)

add_subdirectory(vendor/luau luau)

add_executable(oracle
    native/analysis.cpp
    native/collector.cpp
    native/format.cpp
    native/globals.cpp
    native/main.cpp
    native/mutations.cpp
    native/parse.cpp
    native/record.cpp
    native/tokens.cpp)
target_compile_features(oracle PRIVATE cxx_std_17)
target_link_libraries(oracle PRIVATE Luau.Analysis)
set_target_properties(oracle PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
