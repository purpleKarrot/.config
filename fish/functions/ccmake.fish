function ccmake
  set -x CMAKE_C_COMPILER_LAUNCHER (which ccache)
  set -x CMAKE_CXX_COMPILER_LAUNCHER (which ccache)
  set -x CMAKE_BUILD_PARALLEL_LEVEL (nproc)
  set -x CMAKE_COLOR_DIAGNOSTICS 1
  set -x CMAKE_EXPORT_COMPILE_COMMANDS 1
  set -x CMAKE_GENERATOR Ninja
  set -x CMAKE_INSTALL_PREFIX $HOME/.local
  set -x CMAKE_POLICY_VERSION_MINIMUM 3.5
  command ccmake $argv
end
