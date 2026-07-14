# MeowBuddy — Makefile
# Single entry point for the dev loop. Run `make help` for targets.

.PHONY: help bootstrap generate build test check format lint ast-grep install-hooks install-skills

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-18s\033[0m %s\n", $$1, $$2}'

SCHEME ?= MeowBuddy
CONFIG ?= Debug

bootstrap: install-hooks mint-bootstrap ## Install tooling + hooks (run once on a fresh clone)
	@echo "✅ Bootstrap complete. Run 'make generate' next."

mint-bootstrap: ## Install pinned SwiftLint/SwiftFormat via Mint
	mint bootstrap

generate: ## Regenerate the Xcode project from project.yml
	xcodegen generate

build: generate ## Build the app (Debug by default; CONFIG=Release to override)
	xcodebuild -scheme $(SCHEME) -configuration $(CONFIG) -destination 'platform=macOS' build

test: generate ## Run the host-less Core tests
	xcodebuild -scheme MeowBuddyTests -configuration Debug -destination 'platform=macOS' test

check: format lint ast-grep ## Run the full quality gate (format + lint + ast-grep)

format: ## Auto-format Swift with SwiftFormat
	mint run swiftformat .

lint: ## Lint Swift with SwiftLint (strict)
	mint run swiftlint --strict

ast-grep: ## Run ast-grep architectural rules (Core purity)
	ast-grep scan --rule ast-grep/rules/no-ui-frameworks-in-core.yml

install-hooks: ## Install the git pre-commit hook
	./scripts/install-hooks

install-skills: ## Install repo-local agent skills (gitignored, env-specific)
	npx --yes skills add twostraws/SwiftUI-Agent-Skill --skill swiftui-pro --yes
	npx --yes skills add https://github.com/twostraws/Swift-Concurrency-Agent-Skill --skill swift-concurrency-pro --yes
