.PHONY: setup css css-watch serve build

THEME_DIR := $(notdir $(CURDIR))
THEMES_DIR := $(dir $(CURDIR))
TAILWIND := ./node_modules/.bin/tailwindcss

setup:
	hvm use $$(cat .hvm)
	npm ci

css:
	$(TAILWIND) -c tailwind.config.js -i assets/css/tailwind.css -o static/css/main.css --minify

css-watch:
	$(TAILWIND) -c tailwind.config.js -i assets/css/tailwind.css -o static/css/main.css --watch

serve:
	hugo server --source exampleSite --themesDir "$(THEMES_DIR)" --theme "$(THEME_DIR)"

build: css
	hugo --source exampleSite --themesDir "$(THEMES_DIR)" --theme "$(THEME_DIR)" --gc --minify
