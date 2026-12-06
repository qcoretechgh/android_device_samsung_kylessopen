LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_BOOTLOADER_BOARD_NAME),kylessopen)
include $(call all-subdir-makefiles)

# Symlink *.msm7627a.so -> *.msm7x27a.so for ro.board.platform=msm7627a
define make_7627a_symlink
$(TARGET_OUT_SHARED_LIBRARIES)/hw/$(1).msm7627a.so: $(LOCAL_PATH)/Android.mk
	@echo "Symlink: $$@ -> $(1).msm7x27a.so"
	@mkdir -p $$(dir $$@)
	@rm -rf $$@
	$$(hide) ln -sf $(1).msm7x27a.so $$@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_SHARED_LIBRARIES)/hw/$(1).msm7627a.so
endef

$(foreach m,gralloc lights gps hwcomposer copybit,$(eval $(call make_7627a_symlink,$(m))))

endif
