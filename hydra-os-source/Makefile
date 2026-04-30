.PHONY: deps build clean validate

deps:
	sudo scripts/install-build-deps.sh

build:
	scripts/build-iso.sh

clean:
	scripts/clean.sh

validate:
	pwsh -ExecutionPolicy Bypass -File scripts/validate-tree.ps1

