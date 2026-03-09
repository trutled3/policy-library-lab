mock "tfconfig/v2" {
  module {
    source = "./mocks/policy-failure-server-side-encryption-disabled/mock-tfconfig-v2.sentinel"
  }
}

mock "tfresources" {
  module {
    source = "../../../../modules/tfresources/tfresources.sentinel"
  }
}

mock "report" {
  module {
    source = "../../../../modules/simplified-reporter/report.sentinel"
  }
}

test {
    rules = {
        main = false
    }
}
