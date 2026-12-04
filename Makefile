# SPDX-License-Identifier: GPL-2.0
vendor := $(src)

ifeq ($(CONFIG_ARCH_CANOE),y)
DTC_INCLUDE += \
	$(srctree)/../vendor/qcom/sm8250-modules/qcom/opensource/audio-kernel/include \
	$(srctree)/../vendor/qcom/sm8250-modules/qcom/opensource/camera-kernel \
	$(srctree)/../vendor/qcom/sm8250-modules/qcom/opensource/synx-kernel
endif

ifeq ($(CONFIG_ARCH_KONA),y)
DTC_INCLUDE += \
	$(srctree)/../vendor/qcom/sm8250-modules/qcom/opensource/audio-kernel-legacy/include \
	$(srctree)/../vendor/qcom/sm8250-modules/qcom/opensource/camera-kernel-legacy/include
endif

ifneq "$(wildcard $(vendor)/qcom)" ""
	subdir-y += qcom
endif

# Silence all DTC warnings by default
DTC_FLAGS += -q
