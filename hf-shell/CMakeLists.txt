cmake_minimum_required(VERSION 3.21)
project(hf-shell VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 6.6 REQUIRED COMPONENTS Quick Qml)
qt_standard_project_setup(REQUIRES 6.6)

qt_add_executable(hf-shell src/main.cpp)
qt_add_qml_module(hf-shell URI HogarOS.HFShell VERSION 1.0 QML_FILES qml/Main.qml)
target_link_libraries(hf-shell PRIVATE Qt6::Quick Qt6::Qml)
install(TARGETS hf-shell RUNTIME DESTINATION bin)
