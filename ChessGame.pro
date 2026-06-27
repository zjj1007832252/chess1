QT       += core gui widgets

CONFIG += c++17

# Override LIBS to use dynamic linking with GCC 13.1
QMAKE_LIBS_QT_ENTRY =
QMAKE_LIBS_RELEASE = C:\Qt\6.8.3\mingw_64\lib\libQt6Widgets.a C:\Qt\6.8.3\mingw_64\lib\libQt6Gui.a C:\Qt\6.8.3\mingw_64\lib\libQt6Core.a -lmingw32 -lshell32

# Allow console output for debugging
CONFIG -= console
CONFIG -= windows
QMAKE_LFLAGS_CONSOLE = -mconsole

# Remove problematic Qt6EntryPoint library
QMAKE_LIBS -= -lQt6EntryPoint

TARGET = xiangqi
TEMPLATE = app

SOURCES += \
    main.cpp \
    chessboard.cpp \
    chesspiece.cpp \
    chessgame.cpp \
    ai.cpp \
    mainwindow.cpp \
    boardwidget.cpp

HEADERS += \
    chessboard.h \
    chesspiece.h \
    chessgame.h \
    ai.h \
    mainwindow.h \
    boardwidget.h

RESOURCES += resources.qrc
