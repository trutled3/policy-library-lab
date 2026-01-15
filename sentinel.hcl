import "module" "report" {
    source = "./modules/advanced-reporter/report.sentinel"
}

import "module" "tfresources" {
  source = "./modules/tfresources/tfresources.sentinel"
}

policy "s3-object-server-side-encryption-enabled" {
  source = "./policies/s3/s3-object-server-side-encryption-enabled.sentinel"
  enforcement_level = "advisory"
}