generate-policy:
ifeq ($(strip $(name)),)
	@echo flag needs an argument: name
	@echo Usage: make generate-policy name=test-policy service=s3
else ifeq ($(strip $(service)),)
	@echo flag needs an argument: service
	@echo Usage: make generate-policy name=test-policy service=s3
else
	@mkdir -p policies/$(service)
	@mkdir -p docs/policies
	@cp policies/example/policy.sentinel policies/$(service)/$(service)-$(name).sentinel
	@mkdir -p policies/$(service)/test
	@mkdir -p policies/$(service)/test/$(service)-$(name)
	@cp -r policies/example/test/* policies/$(service)/test/$(service)-$(name)
	@touch docs/policies/$(service)-$(name).md
	@echo Policy written to policies/$(service)/$(service)-$(name).sentinel
	@echo Done.
endif
.PHONY: generate-policy