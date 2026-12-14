include ../common.mk

.PHONY: help xfce-setup xfce-panel xfce-panel-dump

help: ## Display Xfce configuration commands
	@echo "$(BOLD)$(CYAN)--- Xfce Desktop Configuration ---$(RESET)"
	@grep -hE "$(HELP_RE)" $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(CYAN)%-20s$(RESET) %s\n", $$1, $$2}'

xfce-setup: xfce-panel ## Link Xfce dotfiles and apply all Xfce settings
	@echo "$(GREEN)✅ Xfce setup complete.$(RESET)"

xfce-panel: ## Apply declarative xfce4-panel layout and plugins
	@chmod +x setup-xfce-panel.sh
	@./setup-xfce-panel.sh
	@echo "$(GREEN)✅ Xfce panel configured.$(RESET)"

xfce-panel-dump: ## Inspect current live xfce4-panel xfconf values
	@echo "$(BOLD)$(CYAN)--- Current Panel Properties ---$(RESET)"
	@xfconf-query -c xfce4-panel -lv

