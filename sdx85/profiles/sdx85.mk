qti_exclude_filter = $(filter-out $($(1)_EXCLUDE_$(2)),$($(1)))
qti_exclude_filter_all = $(foreach g,$(1),$(call qti_exclude_filter,$(g),$(2)))
include $(TOPDIR)/owrt-qti-conf/sdx.mk
ifeq ($(PRPL_VERSION),)
-include $(TOPDIR)/owrt-qti-msdc-prop/qtimsdcprop.mk
-include $(TOPDIR)/owrt-qti-emergencyalert-prop/qtiemergencyalertprop.mk
include $(TOPDIR)/owrt-qti-ipq-prop/qtiipqprop.mk
include $(TOPDIR)/owrt-qti-ipq/qtiipq.mk
-include $(TOPDIR)/owrt-qti-ipq-ezmesh/feeds/qtiipqezmesh.mk
-include $(TOPDIR)/owrt-qti-wlan/qtiwlan.mk
-include $(TOPDIR)/owrt-qti-dataplatform-prop/qtidataplatformprop.mk
-include $(TOPDIR)/owrt-qti-dataplatform-oss/qtidataplatformoss.mk
else
-include $(TOPDIR)/owrt-qti-ipq-open/qtiipqopen.mk
endif
include $(TOPDIR)/owrt-qti-perf-prop/qtiperfprop.mk
include $(TOPDIR)/owrt-qti-sensors-prop/qtisensorsprop.mk

# include mk files available only in internal builds
ifneq ($(EXTERNAL_BUILD),1)
	include $(TOPDIR)/owrt-qti-sensors-internal/qtisensorsinternal.mk
endif

ifeq ($(CONFIG_OTA_RECOVERY_UPDATE),y)
RECOVERYUPDATER=recovery-updater
endif

define Profile/mbb
	NAME:=Qualcomm Technologies Inc., Kobuk Profile
	PACKAGES:=$(OPENWRT_STANDARD) \
                $(COREBSP_UTILS) $(UTILS) \
                $(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISSMGRPROP) \
                $(QTIAUDIO) $(QTIAUDIOALGOS) \
                $(QTICOREINTERNAL) $(QTISENSORSINTERNAL) $(QTISENSORSPROP)  \
		$(QTIDATA) $(QTIDATAPROP) $(QTIDATAINTERNAL) \
                $(QTISECURITY) $(QTISECURITYPROP) $(QTISECURITYINTERNAL) \
                $(QTIBT) $(QTIBTPROP) $(QTINTERNAL) $(QTIWLAN) $(QTIWLANPROP) \
                $(QTILOCATION) $(QTILOCATIONPROP) $(QTILOCATIONINTERNAL) \
                $(QTIPERFPROP) \
                $(QTIMSDCPROP) $(QTIEMERGENCYALERTPROP) \
                -edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig
ifneq ($(EXTERNAL_BUILD),1)
   PACKAGES += $(QTIRILPROP)
endif
endef

define Profile/mbb/Description
	Mbb sdx85 package set configuration.
	Enables complete set of modules for sdx85 target.
endef

$(eval $(call Profile,mbb))

define Profile/cpe
	NAME:=Qualcomm Technologies Inc., Kobuk' CPE Profile
	PACKAGES:=$(OPENWRT_STANDARD) \
		$(COREBSP_UTILS) $(UTILS) \
		$(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISSMGRPROP) \
		$(QTICOREINTERNAL) $(QTINTERNAL) $(QTINTERNALDEBUG) \
		$(QTILOCATION) $(QTILOCATIONPROP) $(QTILOCATIONINTERNAL) \
		$(QTIDATA) $(QTIDATAPROP) $(QTIDATAINTERNAL) \
		$(QTIPERFPROP) \
		$(QTIIPQ) $(QTIIPQPROP) $(QTIPRPLOPEN) \
		$(QTISECURITY) $(QTISECURITYPROP) $(QTISECURITYINTERNAL) \
		$(QTIMSDCPROP) $(QTIEMERGENCYALERTPROP) $(QTIIPQEZMESH) \
                $(QTIDATAPLATFORMPROP) $(QTIDATAPLATFORMOSS) \
		-edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig
endef

define Profile/cpe/Description
	CPE sdx85 package set configuration.
	Enables complete set of modules for sdx85 target.
endef

$(eval $(call Profile,cpe))

QTIGROUPS_cpe-min:=QTIBSP QTIBSPPROP QTICORE QTICOREPROP QTISSMGR QTISSMGRPROP \
	QTICOREINTERNAL QTISENSORSPROP QTINTERNAL \
	QTIDATA QTIDATAPROP QTIDATAINTERNAL \
	QTIPERFPROP \
	QTIIPQ QTIIPQPROP QTIPRPLOPEN \
	QTISECURITY QTISECURITYPROP QTISECURITYINTERNAL \
	QTIEMERGENCYALERTPROP

define Profile/cpe-min
	NAME:=Qualcomm Technologies Inc., Kobuk' CPE-MIN Profile
	PACKAGES:=$(OPENWRT_STANDARD) \
		$(COREBSP_UTILS) $(UTILS) \
		$(call qti_exclude_filter_all,$(QTIGROUPS_cpe-min),cpe-min) \
		-edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig \
		-iw
endef

define Profile/cpe-min/Description
	CPE-MIN sdx85 package set configuration.
	Enables complete set of modules for sdx85 target.
endef

$(eval $(call Profile,cpe-min))

define Profile/cpe-tarang
        NAME:=Qualcomm Technologies Inc., Kobuk' CPE-TARANG Profile
        PACKAGES:=$(OPENWRT_STANDARD) \
                $(COREBSP_UTILS) $(UTILS) \
                $(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISSMGRPROP) \
                $(QTICOREINTERNAL) $(QTINTERNAL) \
                $(QTILOCATION) $(QTILOCATIONPROP) $(QTILOCATIONINTERNAL) \
		$(QTIDATA) $(QTIDATAPROP) $(QTIDATAINTERNAL) \
		$(QTIIPQ) $(QTIIPQPROP) \
		$(QTIPERFPROP) \
                $(QTISECURITY) $(QTISECURITYPROP) $(QTISECURITYINTERNAL) \
                -edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig \
                -iw-full
endef

define Profile/cpe-tarang/Description
        CPE_TARANG sdx85 package set configuration.
        Enables complete set of modules for sdx85 target.
endef

$(eval $(call Profile,cpe-tarang))

define Profile/cpe-v1
	NAME:=Qualcomm Technologies Inc., Kobuk' CPE-V1 Profile
	PACKAGES:=$(OPENWRT_STANDARD) \
		$(COREBSP_UTILS) $(UTILS) \
		$(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISSMGRPROP) \
		$(QTICOREINTERNAL) $(QTINTERNAL) \
		$(QTILOCATION) $(QTILOCATIONPROP) $(QTILOCATIONINTERNAL) \
		$(QTIDATA) $(QTIDATAPROP) $(QTIDATAINTERNAL) \
		$(QTIPERFPROP) \
		$(QTIIPQ) $(QTIIPQPROP) \
		$(QTISECURITY) $(QTISECURITYPROP) $(QTISECURITYINTERNAL) \
		$(QTIMSDCPROP) $(QTIEMERGENCYALERTPROP) \
		-edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig \
		-iw-full
endef

define Profile/cpe-v1/Description
	CPE-V1 sdx85 package set configuration.
	Enables complete set of modules for sdx85 target.
endef

$(eval $(call Profile,cpe-v1))

define Profile/mbb-min
        NAME:=Qualcomm Technologies Inc., Kobuk' MBB Minimal Profile
        PACKAGES:=$(OPENWRT_STANDARD) \
                $(COREBSP_UTILS) $(UTILS) \
                $(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISSMGRPROP) \
                $(QTICOREINTERNAL) $(QTILOCATION) $(QTILOCATIONPROP) $(QTILOCATIONINTERNAL) \
                $(QTIDATA) $(QTIDATAPROP) $(QTIDATAINTERNAL) \
                $(QTISENSORSPROP) $(QTINTERNAL) \
                $(QTISECURITY) $(QTISECURITYPROP) $(QTISECURITYINTERNAL) \
                $(QTIMSDCPROP) $(QTIEMERGENCYALERTPROP) $(QTIWLANMIN) \
                -edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig -lftp
endef

define Profile/mbb-min/Description
        MBB Minimal sdx85 package set configuration.
        Enables mbb-min set of modules for sdx85 target.
endef

$(eval $(call Profile,mbb-min))

define Profile/mbb-512
        NAME:=Qualcomm Technologies Inc., Kobuk' MBB 512MB Profile
        PACKAGES:=$(OPENWRT_STANDARD) \
                $(COREBSP_UTILS) $(UTILS) \
                $(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISSMGRPROP) \
                $(QTISENSORSPROP) $(QTIDATA512M) $(QTIDATAPROP512M) $(QTINTERNAL) \
                $(QTILOCATION) $(QTILOCATIONPROP) $(QTILOCATIONINTERNAL) \
                $(QTISECURITY) $(QTISECURITYPROP) $(QTISECURITYINTERNAL) \
                $(QTIMSDCPROP) $(QTIEMERGENCYALERTPROP) \
                -edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig -qdss_config \
                -lftp -rproc-tracing -kpigen
endef

define Profile/mbb-512/Description
        MBB 512MB sdx85 package set configuration.
        Enables mbb-512 set of modules for sdx85 target.
endef

$(eval $(call Profile,mbb-512))

define Profile/recovery
        NAME:=Qualcomm Technologies Inc., Recovery Profile
        PACKAGES:=$(OPENWRT_STANDARD) \
                $(COREBSP_UTILS) $(UTILS) \
                $(QTIBSP) $(QTIBSPPROP) $(QTICORE) $(QTICOREPROP) $(QTISSMGR) $(QTISENSORSPROP) \
                $(call qti_exclude_filter,QTISSMGRPROP,recovery) \
	        -ipa_fws -edk2 -mkbootimg -linux-msm-5.4_dt -lacpd libtirpc -swconfig -postboot \
                -usb-composition usb-composition-recovery -initmss -sign_abl applypatch bsdiff-ota edify \
                libdivsufsort librecovery-updater-msm recovery updater -subsystem-ramdump -rproc-tracing -lftp -kpigen
endef

define Profile/recovery/Description
        Recovery sdx85 package set configuration.
        Enables recovery set of modules for sdx85 target.
endef

$(eval $(call Profile,recovery))


define Profile/initramfs
        NAME:=Qualcomm Technologies Inc., initramfs Profile
        PACKAGES:=$(QTIBSPINITRAMFS)
endef

define Profile/initramfs/Description
        initramfs sdxecho package set configuration.
        Enables recovery set of modules for sdxecho target.
endef

$(eval $(call Profile,initramfs))
