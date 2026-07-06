RUBY_PREFIX := /opt/homebrew/opt/ruby@3.3
BUNDLE := $(RUBY_PREFIX)/bin/bundle
JEKYLL_CONFIG := _config.yml,_config.dev.yml

export BUNDLE_PATH := vendor/bundle

.PHONY: install build serve ruby-version

install:
	$(BUNDLE) install

build:
	$(BUNDLE) exec jekyll build --config $(JEKYLL_CONFIG)

serve:
	$(BUNDLE) exec jekyll serve --config $(JEKYLL_CONFIG) --host 127.0.0.1 --port 4000

ruby-version:
	$(RUBY_PREFIX)/bin/ruby --version
	$(BUNDLE) --version
