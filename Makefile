.PHONY: verify run web-export-help

verify:
	bash scripts/verify.sh

run:
	godot --path .

web-export-help:
	@echo "Open the project in Godot, install web export templates, then use Project > Export."
