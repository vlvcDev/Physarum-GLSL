# openFrameworks 0.12.1 Linux build. Use ./run.sh for setup and launch.
.DEFAULT_GOAL := Release
APPNAME := physarum
# The 0.12.1 Linux template defaults to gold, which newer distros split out.
PROJECT_LDFLAGS += -fuse-ld=bfd
ifeq ($(wildcard $(OF_ROOT)/libs/openFrameworksCompiled/project/makefileCommon/compile.project.mk),)
$(error Set OF_ROOT to the openFrameworks 0.12.1 SDK root, or run ./run.sh)
endif
include $(OF_ROOT)/libs/openFrameworksCompiled/project/makefileCommon/compile.project.mk
