# Smoke tests that run without torch/onnx installed (all heavy backends are
# requireNamespace-guarded inside the engine).

test_that("exported API is available", {
  expect_true(inherits(SlmEngine, "R6ClassGenerator"))
  expect_true(is.function(slm_engine))
  expect_true(is.function(list_local_models))
  expect_true(is.function(download_model))
})

test_that("list_local_models returns an empty result for an empty directory", {
  empty_dir <- file.path(tempdir(), paste0("slm-empty-", as.integer(Sys.time())))
  dir.create(empty_dir, showWarnings = FALSE)
  on.exit(unlink(empty_dir, recursive = TRUE), add = TRUE)
  res <- list_local_models(paths = empty_dir)
  expect_true(is.null(res) || NROW(res) == 0)
})
