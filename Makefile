BASEDIR=$(CURDIR)
OUTPUTDIR=$(BASEDIR)/public

R2_BUCKET ?= personal-page
ifeq ($(strip $(R2_BUCKET)),)
R2_BUCKET := personal-page
endif
CF_ACCOUNT_ID ?=
R2_ENDPOINT ?= https://$(CF_ACCOUNT_ID).r2.cloudflarestorage.com

ZOLA ?= zola
CHROME ?= google-chrome
PDF_PORT ?= 18080


help:
	@echo 'Makefile for the Zola site'
	@echo ''
	@echo '   make build        generate the site into public/'
	@echo '   make serve        serve the site and rebuild on change'
	@echo '   make pdf          build the site and print /cv/ to PDF'
	@echo '   make r2_upload    build, print the PDF, and sync public/ to R2'
	@echo '   make clean        remove the generated site'
	@echo ''

build:
	$(ZOLA) build

serve:
	$(ZOLA) serve

clean:
	rm -rf "$(OUTPUTDIR)"

pdf: build
	@set -e; \
	pid=""; \
	cleanup() { if [ -n "$$pid" ]; then kill "$$pid" 2>/dev/null || true; fi; }; \
	trap cleanup EXIT; \
	python3 -m http.server "$(PDF_PORT)" --bind 127.0.0.1 --directory "$(OUTPUTDIR)" >/dev/null 2>&1 & \
	pid=$$!; \
	ready=0; \
	for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do \
	  if curl -fsS "http://127.0.0.1:$(PDF_PORT)/cv/" >/dev/null 2>&1; then \
	    ready=1; \
	    break; \
	  fi; \
	  sleep 0.2; \
	done; \
	test "$$ready" -eq 1; \
	"$(CHROME)" --headless --disable-gpu --no-sandbox --no-pdf-header-footer \
	  --print-to-pdf="$(OUTPUTDIR)/serhii_riabukha_cv.pdf" \
	  "http://127.0.0.1:$(PDF_PORT)/cv/"

r2_upload: pdf
	AWS_REGION=auto \
	AWS_REQUEST_CHECKSUM_CALCULATION=when_required \
	AWS_RESPONSE_CHECKSUM_VALIDATION=when_required \
	aws s3 sync "$(OUTPUTDIR)"/ s3://$(R2_BUCKET) \
		--endpoint-url "$(R2_ENDPOINT)" \
		--delete


.PHONY: help build serve clean pdf r2_upload
