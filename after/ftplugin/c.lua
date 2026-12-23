if vim.uv.fs_stat "CMakeLists.txt" then
  vim.opt_local.makeprg = "cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug && cmake --build build"
else
  vim.opt_local.makeprg = "gcc -g -Wall %:p:S -o %:p:r:S -lm"
end
