SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
INFO_COLOR := \033[36;1m
WARNING_COLOR := \033[33;1m
ERROR_COLOR := \033[31;1m
RESET_COLOR := \033[0m
TF_DIR := terraform

.PHONY: help terraform git ansible tf.init


help: ## shows this help
	@grep -E "^[a-zA-Z._-]+:.*?## .*$$" $(MAKEFILE_LIST) |\
	 sort | awk 'BEGIN {FS=".*?##"} {printf "$(INFO_COLOR)%-20s$(RESET_COLOR)%s\n", $$1, $$2}'

terraform: ## show terraform version
	@terraform -v

tf.init:
	@terraform -chdir=$(TF_DIR) init

git.init:
	@./$(GIT_DIR)/main.sh

ansible.play:
	@ansible-playbook $(ANSIBLE-DIR)/localhost/playbook.yml