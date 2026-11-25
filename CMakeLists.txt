cmake_minimum_required(VERSION 3.22)
project(Kathryn)
set(CMAKE_CXX_STANDARD 17)

####### -O3 for EVERY target in this tree, including the verilated ridecore library
####### added below via add_subdirectory. this must stay on so the kride (kathryn)
####### and ride (verilator) simulators are always compared at the same
####### optimization level. the kathryn jit built sim .so is compiled separately by
####### modelCompile/startGen.sh, whose level is the opLevel argument of SimInterface
####### (also 3) -- keep the two in sync.
add_compile_options(-O3)
#set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)
#set(CMAKE_BUILD_TYPE Debug)
#add_definitions(-DMODELCOMPILEVB) ### model compile verbose

option(BUILD_RIDECORE "Enable RideCore integration" OFF) # for cmake side
if (BUILD_RIDECORE)
    add_definitions(-DBUILD_RIDECORE)   # for CXX code side
endif ()



####### -DNOTEXCEED64 removed: >64-bit values are now supported end-to-end
####### (re-enables the wide auto-sim cases simAutoTest9/12/13/22)
add_compile_definitions(KATHRYN_PROJ_FOLD_PATH=${CMAKE_SOURCE_DIR})

INCLUDE_DIRECTORIES( ./src )

FILE(GLOB_RECURSE SRC_ABS             RELATIVE ${CMAKE_SOURCE_DIR} "src/abstract/*.cpp")
FILE(GLOB_RECURSE SRC_APP             RELATIVE ${CMAKE_SOURCE_DIR} "src/application/*.cpp")
FILE(GLOB_RECURSE SRC_FED             RELATIVE ${CMAKE_SOURCE_DIR} "src/frontEnd/*.cpp")
FILE(GLOB_RECURSE SRC_MODEL           RELATIVE ${CMAKE_SOURCE_DIR} "src/model/*.cpp")
FILE(GLOB_RECURSE SRC_SIM             RELATIVE ${CMAKE_SOURCE_DIR} "src/sim/*.cpp")
FILE(GLOB_RECURSE SRC_GEN             RELATIVE ${CMAKE_SOURCE_DIR} "src/gen/*.cpp")
FILE(GLOB_RECURSE SRC_TEST            RELATIVE ${CMAKE_SOURCE_DIR} "src/test/*.cpp")
FILE(GLOB_RECURSE SRC_UTIL            RELATIVE ${CMAKE_SOURCE_DIR} "src/util/*.cpp")
FILE(GLOB_RECURSE SRC_EXAMPLE         RELATIVE ${CMAKE_SOURCE_DIR} "src/example/*.cpp")
FILE(GLOB_RECURSE SRC_PARAM           RELATIVE ${CMAKE_SOURCE_DIR} "src/params/*.cpp")
FILE(GLOB_RECURSE SRC_LIB             RELATIVE ${CMAKE_SOURCE_DIR} "src/lib/*.cpp")
FILE(GLOB_RECURSE SRC_MODEL_COMPILE   RELATIVE ${CMAKE_SOURCE_DIR} "src/modelCompile/proxyEventBase.cpp")


if (BUILD_RIDECORE)
    INCLUDE_DIRECTORIES(./extSim/ridecore/src/test/ridecoreVer)
    add_subdirectory(extSim/ridecore/src/fpga)
    FILE(GLOB_RECURSE SRC_RIDE_SIM RELATIVE ${CMAKE_SOURCE_DIR} "extSim/ridecore/src/test/ridecoreVer/*.cpp")
else ()
    set(SRC_RIDE_SIM "")
endif ()


add_executable(Kathryn
        main.cpp
        #main2.cpp
        #main3.cpp
        src/kathryn.cpp
        ${SRC_ABS}
        ${SRC_APP}
        ${SRC_FED}
        ${SRC_MODEL}
        ${SRC_SIM}
        ${SRC_GEN}
        ${SRC_TEST}
        ${SRC_UTIL}
        ${SRC_EXAMPLE}
        ${SRC_PARAM}
        ${SRC_LIB}
        ${SRC_MODEL_COMPILE}
        ${SRC_RIDE_SIM}

        #blinkSample.cpp
)

if (BUILD_RIDECORE)
    target_link_libraries(Kathryn PRIVATE verilator_ridecore)
endif ()

#add gw100_mini construction request only for exper now

set(GW100_UNIT_ENTRY "${CMAKE_SOURCE_DIR}/gw100_local/gw100_unit_gen.cpp"
    CACHE FILEPATH "Entry source file for GW100 minimal unit generator")

if (EXISTS "${GW100_UNIT_ENTRY}")
    add_executable(gw100_unit_gen
            ${GW100_UNIT_ENTRY}
            src/kathryn.cpp
            src/frontEnd/cmd/paramReader.cpp
            ${SRC_ABS}
            ${SRC_MODEL}
            ${SRC_SIM}
            ${SRC_GEN}
            ${SRC_UTIL}
            ${SRC_PARAM}
            ${SRC_LIB}
            ${SRC_MODEL_COMPILE}
    )
endif ()