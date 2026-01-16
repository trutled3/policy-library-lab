mock "tfplan/v2" {
  module {
    source = "./mocks/failure-disabled/mock-tfplan-v2.sentinel"
  }
}

mock "tfresources" {
  module {
    source = "../../../../modules/tfresources/tfresources.sentinel"
  }
}

mock "report" {
  module {
    source = "../../../../modules/advanced-reporter/report.sentinel"
  }
}

test {
    rules = {
        main = false
    }
}
