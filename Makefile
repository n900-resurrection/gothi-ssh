# gothi-ssh: a module for gothi (apps/n900-gothi) that switches the SSH server of the system (openssh-server, port 22) on and off.
# Targets and conventions: ../../mk/app.mk
override APP := gothi-ssh
VERSION ?= 0.1.0
include ../../mk/app.mk
