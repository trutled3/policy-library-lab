# policy-library-lab

This repository contains a sample HashiCorp Sentinel policy library structure. This repository is modeled after the [policy-library-CIS-Policy-Set-for-AWS-Terraform](https://github.com/hashicorp/policy-library-CIS-Policy-Set-for-AWS-Terraform) repository.

## What this repository contains

- `Makefile` for generating new policy files in a standardized manor.
- Formatting all sentinel files at once.
- An example policy checking that all S3 buckets have object encryption enabled.
- An [template](./policies/example/) policy structure.
- A reporter module for formatting Sentinel violations in to a tabular format. See the `report` section under modules below.

## How to use

To format all Sentinel files,

```bash
make fmt
```

To generate a new Sentinel policy, and tests,

```bash
make generate-policy -service=s3 -name=block-public-access
```

## Modules

A handful of helper modules are contained in this repository such as aiding with parsing mock files and generating a standardized report of any policy violations.

### Report

Takes a map of policy violations and custom labels returns a formatted table of violations to the Sentinel logs.

Example Usage,

Policy Usage:
```hcl
violating_resources = {}
for violations as violation, rc {
	violating_resources[rc.address] = reporter.violation({
		"severity":    "High",
		"message":     "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
		"remediation": "Disable 'associate_public_ip_address'.",
		"custom": {
			"approver": "Security Team",
		},
	})
}
```

Sentinel Log:
```bash
sentinel test
FAIL - s3-object-server-side-encryption-enabled.sentinel
  PASS - test/s3-object-server-side-encryption-enabled/failure-encryption-disabled.hcl
  FAIL - test/s3-object-server-side-encryption-enabled/failure-test.hcl
    expected "main" to be true, got: false

    logs:
      Found 2 resource violations

      ----------------------------------------------------------------------
      ❌ aws_s3_bucket.this
      issue:    Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed
                do eiusmod tempor incididunt ut labore et dolore magna
                aliqua. Ut enim ad minim veniam, quis nostrud exercitation
                ullamco laboris nisi ut aliquip ex ea commodo consequat.
                Duis aute irure dolor in reprehenderit in voluptate velit
                esse cillum dolore eu fugiat nulla pariatur. Excepteur sint
                occaecat cupidatat non proident, sunt in culpa qui officia
                deserunt mollit anim id est laborum.
      remediation: Disable 'associate_public_ip_address'.
      approver: Security Team
      standards: https://docs.corp.com/standards/aws-s3-bucket
      ----------------------------------------------------------------------
      ❌ aws_s3_bucket.foobar
      issue:    Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed
                do eiusmod tempor incididunt ut labore et dolore magna
                aliqua. Ut enim ad minim veniam, quis nostrud exercitation
                ullamco laboris nisi ut aliquip ex ea commodo consequat.
                Duis aute irure dolor in reprehenderit in voluptate velit
                esse cillum dolore eu fugiat nulla pariatur. Excepteur sint
                occaecat cupidatat non proident, sunt in culpa qui officia
                deserunt mollit anim id est laborum.
      remediation: Disable 'associate_public_ip_address'.
      approver: Security Team
      standards: https://docs.corp.com/standards/aws-s3-bucket

    trace:
      s3-object-server-side-encryption-enabled.sentinel:59:1 - Rule "main"
        Value:
          false
```

