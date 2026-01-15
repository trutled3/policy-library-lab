generate-policy:
ifeq ($(strip $(name)),)
	@echo flag needs an argument: name
	@echo Usage: make generate name=test-policy
else
	@mkdir -p policies
	@mkdir -p docs/policies
	@cp example/policy.sentinel policies/$(name).sentinel
	@mkdir -p policies/test
	@mkdir -p policies/test/$(name)
	@cp -r example/test/policy/* policies/test/$(name)
	@cp example/policy.md docs/policies/$(name).md
	@echo Policy written to policies/$(name)/$(name).sentinel
	@echo Done.
endif
.PHONY: generate-policy