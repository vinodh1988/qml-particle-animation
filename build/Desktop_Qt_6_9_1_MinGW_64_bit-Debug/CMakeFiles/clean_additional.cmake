# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appParticleExample_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appParticleExample_autogen.dir\\ParseCache.txt"
  "appParticleExample_autogen"
  )
endif()
