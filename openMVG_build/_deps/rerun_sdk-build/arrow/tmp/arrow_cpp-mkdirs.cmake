# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp")
  file(MAKE_DIRECTORY "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp")
endif()
file(MAKE_DIRECTORY
  "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp-build"
  "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow"
  "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/tmp"
  "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp-stamp"
  "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src"
  "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp-stamp"
)

set(configSubDirs Debug;Release;MinSizeRel;RelWithDebInfo;Maintainer)
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "F:/3D_Restruction/openMVG_build/_deps/rerun_sdk-build/arrow/src/arrow_cpp-stamp${cfgdir}") # cfgdir has leading slash
endif()
