PRODUCT_PACKAGES += \
    ContactsProviderOverlay_GMS \
    FrameworkOverlayThemePicker \
    FrameworkResOverlay_GMS \
    GoogleConfigOverlay_GMS \
    PixelConfigOverlay2021_GMS \
    PixelConfigOverlayCommon_GMS \
    PixelDocumentsUIGoogleOverlay_GMS \
    PixelLauncherOverlayThemePicker \
    PixelSetupWizardOverlay2024_GMS \
    PixelSetupWizardOverlayExpressive_GMS \
    SettingsOverlayThemePicker \
    SettingsOverlay_GMS \
    SettingsProviderOverlay_GMS \
    SystemUIGXOverlay_GMS \
    SystemUIOverlayThemePicker \
    SystemUIOverlay_GMS

ifneq ($(WITH_GMS_COMMS_SUITE),false)
PRODUCT_PACKAGES += \
    TeleServiceOverlay_GMS \
    TelecomOverlay_GMS
endif
