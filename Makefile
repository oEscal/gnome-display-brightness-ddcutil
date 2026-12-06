all: pot update-po build

build: schemas
	mkdir -p "./dist"
	gnome-extensions pack \
		--force \
		--extra-source=ui \
		--extra-source=convenienceExt.js \
		--extra-source=conveniencePref.js \
		--extra-source=indicator.js \
		--extra-source=shortcut.js \
		./display-brightness-ddcutil@oescal.github.com/ \
		--out-dir=./dist

install:
	gnome-extensions install \
		--force \
		"./dist/display-brightness-ddcutil@oescal.github.com.shell-extension.zip"

pot:
	mkdir -p "./display-brightness-ddcutil@oescal.github.com/po"
	xgettext \
		--from-code=UTF-8 \
		--output="./display-brightness-ddcutil@oescal.github.com/po/display-brightness-ddcutil.pot" \
		"./display-brightness-ddcutil@oescal.github.com/ui/"* \
		"./display-brightness-ddcutil@oescal.github.com/extension.js" \
		"./display-brightness-ddcutil@oescal.github.com/shortcut.js"

update-po:
	for po_file in "./display-brightness-ddcutil@oescal.github.com/po/"*.po; do \
		msgmerge --update "$$po_file" "display-brightness-ddcutil@oescal.github.com/po/display-brightness-ddcutil.pot"; \
	done

schemas:
	glib-compile-schemas ./display-brightness-ddcutil@oescal.github.com/schemas

clean:
	rm -f "./dist/display-brightness-ddcutil@oescal.github.com.shell-extension.zip"
	rm -f "./display-brightness-ddcutil@oescal.github.com/schemas/gschemas.compiled"
