.PHONY: check check-guards

GUARDS_BASE ?= origin/master
GUARDS_PATHS := claude/hooks git/hooks Makefile

check:
	@set -e; for f in claude/hooks/*.sh git/hooks/pre-push; do bash -n "$$f"; done
	jq . gemini/settings.json >/dev/null
	@if [ -z "$$CI" ] \
		&& base=$$(git merge-base HEAD "$(GUARDS_BASE)") \
		&& changed=$$(git diff --no-renames --name-only "$$base" -- $(GUARDS_PATHS)) \
		&& untracked=$$(git ls-files --others --exclude-standard -- $(GUARDS_PATHS)) \
		&& [ -z "$$changed$$untracked" ]; then \
		echo "check-guards skipped: no change under $(GUARDS_PATHS) (run it with: make check-guards)"; \
	else \
		$(MAKE) --no-print-directory check-guards; \
	fi

check-guards:
	HOOKS=$(CURDIR)/claude/hooks claude/hooks/check-guards.sh
