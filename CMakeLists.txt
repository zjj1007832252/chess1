cmake_minimum_required(VERSION 3.16)
project(Xiangqi LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Default to Release build when no build type is specified (single-config generators)
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

find_package(Qt6 COMPONENTS Core Widgets Gui REQUIRED)

# Set Qt's MOC options
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

add_executable(xiangqi
    main.cpp
    chessboard.cpp
    chesspiece.cpp
    chessgame.cpp
    ai.cpp
    mainwindow.cpp
    boardwidget.cpp
)

# Link without subsystem
target_link_libraries(xiangqi
    Qt6::Core
    Qt6::Widgets
    Qt6::Gui
)

# Set console subsystem for debugging
set_target_properties(xiangqi PROPERTIES
    WIN32_EXECUTABLE FALSE
    LINK_FLAGS "-mconsole"
)

# Copy only the necessary Qt runtime files (instead of the whole Qt bin dir)
get_target_property(_qmake_executable Qt6::qmake IMPORTED_LOCATION)
get_filename_component(_qt_bin_dir "${_qmake_executable}" DIRECTORY)
set(_qt_plugin_dir "${_qt_bin_dir}/../plugins")

# Qt DLLs actually linked by the target
set(_qt_dlls
    Qt6Core.dll
    Qt6Gui.dll
    Qt6Widgets.dll
)
# MinGW runtime DLLs required by any GCC-built binary
set(_gcc_dlls
    libgcc_s_seh-1.dll
    libstdc++-6.dll
    libwinpthread-1.dll
)

foreach(_dll IN LISTS _qt_dlls _gcc_dlls)
    add_custom_command(TARGET xiangqi POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
                "${_qt_bin_dir}/${_dll}"
                "$<TARGET_FILE_DIR:xiangqi>"
        VERBATIM
    )
endforeach()

# Windows platform plugin (required for QWidget-based GUI on Windows)
add_custom_command(TARGET xiangqi POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E make_directory
            "$<TARGET_FILE_DIR:xiangqi>/platforms"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
            "${_qt_plugin_dir}/platforms/qwindows.dll"
            "$<TARGET_FILE_DIR:xiangqi>/platforms/"
    COMMENT "Copying platform plugin"
)