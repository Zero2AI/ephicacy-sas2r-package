test_that("example SDTM inputs can build ADSL end-to-end", {
  base_path <- system.file("sas_input_files", "Final package", package = "adslbuilder")
  expect_true(nzchar(base_path))

  csv_path <- file.path(base_path, "SDTM")
  expect_true(dir.exists(csv_path))

  expected_file <- file.path(base_path, "adam", "adsl.csv")
  expect_true(file.exists(expected_file))

  out_dir <- file.path(tempdir(), paste0("adslbuilder-", Sys.getpid()))
  if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)

  adsl <- create_adsl_from_csv(csv_path = csv_path, adam_lib = out_dir)
  expect_s3_class(adsl, "data.frame")
  expect_equal(nrow(adsl), 30)
  expect_equal(ncol(adsl), 14)

  out_file <- file.path(out_dir, "adsl.csv")
  expect_true(file.exists(out_file))

  produced <- read.csv(out_file, stringsAsFactors = FALSE, check.names = FALSE)
  expected <- read.csv(expected_file, stringsAsFactors = FALSE, check.names = FALSE)
  produced <- produced[order(produced$USUBJID), , drop = FALSE]
  expected <- expected[order(expected$USUBJID), , drop = FALSE]

  expect_equal(produced, expected)
})
