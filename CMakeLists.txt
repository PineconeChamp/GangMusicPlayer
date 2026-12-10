cmake_minimum_required(VERSION 3.20)

project(SampleApp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets Quick)

qt_standard_project_setup()

qt_add_executable(sample-app
    src/main.cpp
)

qt_add_qml_module(sample-app
    URI MyApplication
    VERSION 1.0
    QML_FILES
        src/Main.qml
)

target_link_libraries(sample-app
    PRIVATE Qt6::Widgets
    PRIVATE Qt6::Quick
)