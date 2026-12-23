// TikTok MAJOR v0.1.1 — Amalgamated Single-File Build
// Developer: MAJOR | Your TikTok. Your Control.
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <Photos/Photos.h>
#import <LocalAuthentication/LocalAuthentication.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

// ===== TikTokMAJOR.h =====
#ifndef TIKTOK_MAJOR_H
#define TIKTOK_MAJOR_H

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#define MAJOR_TWEAK_NAME        @"TikTok MAJOR"
#define MAJOR_TWEAK_VERSION     @"0.1.1"
#define MAJOR_FULL_TITLE        @"TikTok MAJOR v0.1.1"
#define MAJOR_AUTHOR            @"MAJOR"
#define MAJOR_TAGLINE           @"Your TikTok. Your Control."
#define MAJOR_BUNDLE_SUITE      @"com.major.tiktokmajor"
#define MAJOR_DEFAULT_HELP_URL  @"https://t.me/Maj_ors0"

#define MAJOR_NOTIF_SETTINGS_CHANGED @"MAJORSettingsDidChangeNotification"
#define MAJOR_NOTIF_LANG_CHANGED     @"MAJORLanguageDidChangeNotification"
#define MAJOR_NOTIF_ACCENT_CHANGED   @"MAJORAccentDidChangeNotification"
#define MAJOR_NOTIF_SAFE_MODE        @"MAJORSafeModeDidChangeNotification"

typedef NS_ENUM(NSInteger, MAJORAccentTheme) {
    MAJORAccentThemePurple = 0,
    MAJORAccentThemeRed    = 1,
    MAJORAccentThemeCyan   = 2,
    MAJORAccentThemeGold   = 3
};

typedef NS_ENUM(NSInteger, MAJORFeatureCategory) {
    MAJORFeatureCategoryDownloader    = 0,
    MAJORFeatureCategoryImageStory    = 1,
    MAJORFeatureCategoryInterface     = 2,
    MAJORFeatureCategoryPlayback      = 3,
    MAJORFeatureCategoryPrivacy       = 4,
    MAJORFeatureCategoryAdvanced      = 5
};

typedef NS_ENUM(NSInteger, MAJORFeatureSupportState) {
    MAJORFeatureSupportReady            = 0, // Pure iOS API (works on all versions)
    MAJORFeatureSupportHookDetected     = 1, // TikTok target class detected at runtime
    MAJORFeatureSupportHookUnavailable  = 2  // Target class absent in this TikTok build
};

static inline UIWindow * _Nullable MAJORKeyWindow(void) {
    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:[UIWindowScene class]]) continue;
            UIWindowScene *ws = (UIWindowScene *)scene;
            if (ws.activationState == UISceneActivationStateForegroundActive ||
                ws.activationState == UISceneActivationStateForegroundInactive) {
                for (UIWindow *win in ws.windows) {
                    if (win.isKeyWindow) return win;
                }
                if (ws.windows.count > 0) return ws.windows.firstObject;
            }
        }
    }
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    return UIApplication.sharedApplication.keyWindow ?: UIApplication.sharedApplication.windows.firstObject;
#pragma clang diagnostic pop
}

static inline UIViewController * _Nullable MAJORTopViewController(void) {
    UIWindow *win = MAJORKeyWindow();
    UIViewController *vc = win.rootViewController;
    while (vc.presentedViewController) {
        vc = vc.presentedViewController;
    }
    return vc;
}

static inline UIColor *MAJORColorForTheme(MAJORAccentTheme theme) {
    switch (theme) {
        case MAJORAccentThemeRed:
            return [UIColor colorWithRed:0.95 green:0.18 blue:0.32 alpha:1.0];
        case MAJORAccentThemeCyan:
            return [UIColor colorWithRed:0.13 green:0.83 blue:0.93 alpha:1.0];
        case MAJORAccentThemeGold:
            return [UIColor colorWithRed:0.98 green:0.75 blue:0.18 alpha:1.0];
        case MAJORAccentThemePurple:
        default:
            return [UIColor colorWithRed:0.60 green:0.28 blue:0.98 alpha:1.0];
    }
}

#endif

// ===== MAJORLocalization.h =====
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MAJORLocalization : NSObject

+ (instancetype)shared;
@property (nonatomic, copy) NSString *languageCode; // @"en" or @"ar"
@property (nonatomic, readonly) BOOL isArabic;

- (NSString *)t:(NSString *)key;
- (NSString *)featureTitle:(NSString *)featureID fallback:(NSString *)fallback;
- (NSString *)featureDesc:(NSString *)featureID fallback:(NSString *)fallback;
- (UISemanticContentAttribute)semanticAttribute;
- (NSTextAlignment)naturalAlignment;
- (void)applyDirectionToView:(UIView *)view;

@end

NS_ASSUME_NONNULL_END

// ===== MAJORFeatureManager.h =====
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MAJORFeatureItem : NSObject
@property (nonatomic, copy) NSString *featureID;
@property (nonatomic, copy) NSString *titleEN;
@property (nonatomic, copy) NSString *descEN;
@property (nonatomic, assign) MAJORFeatureCategory category;
@property (nonatomic, assign) BOOL defaultValue;
@property (nonatomic, assign) MAJORFeatureSupportState supportState;
@property (nonatomic, copy, nullable) NSString *targetClassName;
@property (nonatomic, copy, nullable) NSString *unavailableReason;
@end

@interface MAJORFeatureManager : NSObject

+ (instancetype)shared;

@property (nonatomic, readonly) NSArray<MAJORFeatureItem *> *allFeatures;
@property (nonatomic, assign) BOOL hasEnteredThisSession;
@property (nonatomic, assign) MAJORAccentTheme accentTheme;
@property (nonatomic, copy) NSString *helpURLString;

- (NSArray<MAJORFeatureItem *> *)featuresInCategory:(MAJORFeatureCategory)category;
- (BOOL)isEnabled:(NSString *)featureID;
- (void)setEnabled:(BOOL)enabled forFeature:(NSString *)featureID;
- (void)resetAllToDefaults;
- (void)syncPreferencesPlist;

// Runtime / version compatibility
- (NSString *)hostAppVersion;
- (NSString *)hostBundleID;
- (BOOL)isSafeModeEnabled;
- (BOOL)shouldShowWelcomeScreen;
- (void)markWelcomeEnteredForCurrentSession;
- (void)applySystemLevelFeatures;
- (NSString *)diagnosticsReport;

// Backup / Restore
- (NSString *)exportSettingsJSON;
- (BOOL)importSettingsJSON:(NSString *)jsonString;

@end

NS_ASSUME_NONNULL_END

// ===== MAJORDownloader.h =====
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^MAJORDownloadProgressBlock)(float progress);
typedef void (^MAJORDownloadCompletionBlock)(NSURL * _Nullable localURL, NSError * _Nullable error);

@interface MAJORDownloader : NSObject

+ (instancetype)shared;

- (void)downloadMediaFromURL:(NSURL *)url
               preferredName:(nullable NSString *)name
                    progress:(nullable MAJORDownloadProgressBlock)progressBlock
                  completion:(MAJORDownloadCompletionBlock)completion;

- (void)saveFileToPhotosIfSupported:(NSURL *)fileURL
                       fromPresenter:(UIViewController *)presenter
                          completion:(void (^)(BOOL savedToPhotos, NSString *message))completion;

- (NSArray<NSDictionary *> *)downloadHistory;
- (unsigned long long)cacheSizeBytes;
- (void)clearCache;

@end

NS_ASSUME_NONNULL_END

// ===== MAJORWelcomeController.h =====
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MAJORWelcomeController : UIViewController
@property (nonatomic, copy, nullable) void (^onEnter)(void);
@end

NS_ASSUME_NONNULL_END

// ===== MAJORSettingsController.h =====
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MAJORSettingsController : UITableViewController
+ (void)presentFrom:(UIViewController *)presenter;
@end

NS_ASSUME_NONNULL_END

// ===== MAJORQuickButton.h =====
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MAJORQuickButton : UIButton
+ (instancetype)shared;
- (void)attachToWindowIfNeeded;
- (void)refreshAppearance;
- (void)openSettings;
@end

NS_ASSUME_NONNULL_END

// ===== MAJORRuntimeHooks.h =====
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MAJORRuntimeHooks : NSObject
+ (void)bootstrap;
@end

NS_ASSUME_NONNULL_END

// ===== MAJORLocalization.m =====

@interface MAJORLocalization ()
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *en;
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *ar;
@end

@implementation MAJORLocalization

+ (instancetype)shared {
    static MAJORLocalization *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[MAJORLocalization alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:MAJOR_BUNDLE_SUITE];
        NSString *saved = [defaults stringForKey:@"major_language"];
        _languageCode = ([saved isEqualToString:@"ar"]) ? @"ar" : @"en";
        [self buildDictionaries];
    }
    return self;
}

- (BOOL)isArabic {
    return [self.languageCode isEqualToString:@"ar"];
}

- (void)setLanguageCode:(NSString *)languageCode {
    NSString *normalized = [languageCode isEqualToString:@"ar"] ? @"ar" : @"en";
    if ([_languageCode isEqualToString:normalized]) return;
    _languageCode = [normalized copy];
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:MAJOR_BUNDLE_SUITE];
    [defaults setObject:_languageCode forKey:@"major_language"];
    [defaults synchronize];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_LANG_CHANGED object:nil];
}

- (UISemanticContentAttribute)semanticAttribute {
    return self.isArabic ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
}

- (NSTextAlignment)naturalAlignment {
    return self.isArabic ? NSTextAlignmentRight : NSTextAlignmentLeft;
}

- (void)applyDirectionToView:(UIView *)view {
    view.semanticContentAttribute = self.semanticAttribute;
}

- (NSString *)t:(NSString *)key {
    NSDictionary *dict = self.isArabic ? self.ar : self.en;
    NSString *val = dict[key];
    if (!val) val = self.en[key];
    return val ?: key;
}

- (NSString *)featureTitle:(NSString *)featureID fallback:(NSString *)fallback {
    NSString *key = [NSString stringWithFormat:@"f.%@.title", featureID];
    NSDictionary *dict = self.isArabic ? self.ar : self.en;
    return dict[key] ?: fallback;
}

- (NSString *)featureDesc:(NSString *)featureID fallback:(NSString *)fallback {
    NSString *key = [NSString stringWithFormat:@"f.%@.desc", featureID];
    NSDictionary *dict = self.isArabic ? self.ar : self.en;
    return dict[key] ?: fallback;
}

- (void)buildDictionaries {
    self.en = @{
        @"welcome.title": @"Welcome to TikTok MAJOR v0.1",
        @"welcome.subtitle": @"Your TikTok. Your Control.",
        @"welcome.enter": @"Enter",
        @"welcome.help": @"Help",
        @"welcome.badge": @"MAJOR v0.1 • iOS TWEAK",

        @"settings.title": @"Hack MAJOR",
        @"settings.close": @"Done",
        @"settings.search": @"Search features...",
        @"settings.language": @"Language",
        @"settings.accent": @"Accent Color",
        @"settings.help_url": @"Help URL (Telegram)",
        @"settings.help_url_prompt": @"Enter Help URL",
        @"settings.save": @"Save",
        @"settings.cancel": @"Cancel",
        @"settings.reset": @"Reset All Settings",
        @"settings.reset_confirm": @"Reset all Hack MAJOR settings to default values?",
        @"settings.reset_done": @"All settings have been reset to defaults.",
        @"settings.cache_cleared": @"MAJOR local cache cleared successfully.",
        @"settings.backup_copied": @"Settings backup JSON copied to clipboard.",
        @"settings.restore_prompt": @"Paste your backup JSON string",
        @"settings.restore_ok": @"Settings restored successfully.",
        @"settings.restore_fail": @"Invalid backup JSON format.",
        @"settings.stats": @"%lu Features • %lu Ready • %lu Enabled",
        @"settings.tiktok_ver": @"TikTok %@",
        @"settings.status.ready": @"READY",
        @"settings.status.hook_ok": @"HOOK OK",
        @"settings.status.hook_na": @"UNAVAILABLE",
        @"settings.safe_mode_banner": @"Safe Mode is ON — TikTok runtime hooks are paused.",

        @"cat.0": @"A. Video Downloader",
        @"cat.1": @"B. Image & Story Tools",
        @"cat.2": @"C. Interface Customization",
        @"cat.3": @"D. Playback Features",
        @"cat.4": @"E. Privacy & Controls",
        @"cat.5": @"F. MAJOR Advanced Tools",

        @"tool.downloader": @"Quick Media Downloader",
        @"tool.downloader_desc": @"Download an accessible MP4 or image by direct URL.",
        @"tool.downloader_prompt": @"Paste direct media URL (https://...)",
        @"tool.download_btn": @"Download",
        @"tool.downloading": @"Downloading...",
        @"tool.download_done": @"Saved successfully.",
        @"tool.download_fail": @"Download failed: %@",
        @"tool.history": @"Media Manager & History",
        @"tool.history_empty": @"No downloads recorded yet.",
        @"tool.diagnostics": @"Runtime Diagnostics",
        @"tool.backup": @"Export Settings Backup",
        @"tool.restore": @"Restore Settings Backup",
        @"tool.clear_cache": @"Clear MAJOR Local Cache",
        @"tool.about": @"About TikTok MAJOR v0.1",
        @"tool.auth_reason": @"Authenticate to open Hack MAJOR settings",
        @"tool.auth_failed": @"Authentication failed.",
        @"tool.saved_photos": @"Saved to Photos Library.",
        @"tool.photos_denied": @"Photos permission denied. Opening Share Sheet instead.",
        @"accent.0": @"Purple",
        @"accent.1": @"Red",
        @"accent.2": @"Cyan",
        @"accent.3": @"Gold",
    };

    self.ar = @{
        @"welcome.title": @"مرحباً بك في TikTok MAJOR v0.1",
        @"welcome.subtitle": @"تيك توك بطريقتك. تحكمك الكامل.",
        @"welcome.enter": @"دخول",
        @"welcome.help": @"مساعدة",
        @"welcome.badge": @"MAJOR v0.1 • أداة iOS",

        @"settings.title": @"Hack MAJOR",
        @"settings.close": @"إغلاق",
        @"settings.search": @"ابحث عن ميزة...",
        @"settings.language": @"اللغة",
        @"settings.accent": @"اللون المميز",
        @"settings.help_url": @"رابط المساعدة (Telegram)",
        @"settings.help_url_prompt": @"أدخل رابط المساعدة",
        @"settings.save": @"حفظ",
        @"settings.cancel": @"إلغاء",
        @"settings.reset": @"إعادة ضبط الإعدادات",
        @"settings.reset_confirm": @"هل تريد إعادة جميع إعدادات Hack MAJOR إلى الوضع الافتراضي؟",
        @"settings.reset_done": @"تمت إعادة جميع الإعدادات إلى الوضع الافتراضي.",
        @"settings.cache_cleared": @"تم مسح ذاكرة التخزين المؤقت الخاصة بـ MAJOR بنجاح.",
        @"settings.backup_copied": @"تم نسخ نسخة الإعدادات الاحتياطية (JSON) إلى الحافظة.",
        @"settings.restore_prompt": @"الصق نص النسخة الاحتياطية JSON",
        @"settings.restore_ok": @"تمت استعادة الإعدادات بنجاح.",
        @"settings.restore_fail": @"صيغة النسخة الاحتياطية غير صالحة.",
        @"settings.stats": @"%lu ميزة • %lu جاهزة • %lu مفعّلة",
        @"settings.tiktok_ver": @"تيك توك %@",
        @"settings.status.ready": @"جاهزة",
        @"settings.status.hook_ok": @"مدعومة",
        @"settings.status.hook_na": @"غير مدعومة",
        @"settings.safe_mode_banner": @"الوضع الآمن مفعّل — تم إيقاف ربط TikTok مؤقتاً.",

        @"cat.0": @"A. تحميل الفيديو",
        @"cat.1": @"B. أدوات الصور والقصص",
        @"cat.2": @"C. تخصيص الواجهة",
        @"cat.3": @"D. ميزات التشغيل",
        @"cat.4": @"E. الخصوصية والتحكم",
        @"cat.5": @"F. أدوات MAJOR المتقدمة",

        @"tool.downloader": @"التحميل السريع للوسائط",
        @"tool.downloader_desc": @"حمّل ملف MP4 أو صورة متاحة عبر رابط مباشر.",
        @"tool.downloader_prompt": @"الصق رابط الوسائط المباشر (https://...)",
        @"tool.download_btn": @"تحميل",
        @"tool.downloading": @"جاري التحميل...",
        @"tool.download_done": @"تم الحفظ بنجاح.",
        @"tool.download_fail": @"فشل التحميل: %@",
        @"tool.history": @"مدير الوسائط وسجل التحميل",
        @"tool.history_empty": @"لا توجد تحميلات مسجلة بعد.",
        @"tool.diagnostics": @"تشخيص النظام والتوافق",
        @"tool.backup": @"نسخ احتياطي للإعدادات",
        @"tool.restore": @"استعادة الإعدادات",
        @"tool.clear_cache": @"مسح الكاش المحلي",
        @"tool.about": @"حول TikTok MAJOR v0.1",
        @"tool.auth_reason": @"تحقق من هويتك لفتح إعدادات Hack MAJOR",
        @"tool.auth_failed": @"فشل التحقق من الهوية.",
        @"tool.saved_photos": @"تم الحفظ في مكتبة الصور.",
        @"tool.photos_denied": @"تم رفض إذن الصور. سيتم فتح قائمة المشاركة.",
        @"accent.0": @"بنفسجي",
        @"accent.1": @"أحمر",
        @"accent.2": @"سماوي",
        @"accent.3": @"ذهبي",

        // Arabic titles for key features
        @"f.dl_enable.title": @"تفعيل محمّل الفيديو",
        @"f.dl_save_photos.title": @"حفظ الفيديو في الصور",
        @"f.dl_original_quality.title": @"تفضيل الجودة الأصلية",
        @"f.dl_hd_quality.title": @"تفضيل جودة HD",
        @"f.dl_mp4_format.title": @"فرض صيغة MP4",
        @"f.dl_current_video.title": @"تحميل الفيديو الحالي",
        @"f.dl_own_content.title": @"تحميل محتواك الخاص",
        @"f.dl_cover.title": @"حفظ غلاف الفيديو",
        @"f.dl_thumbnail.title": @"حفظ الصورة المصغرة",
        @"f.dl_metadata.title": @"حفظ بيانات الفيديو (JSON)",
        @"f.dl_batch_queue.title": @"طابور تحميل متعدد",
        @"f.dl_history.title": @"سجل التحميلات الدائم",
        @"f.dl_progress.title": @"إظهار شريط التقدم",
        @"f.dl_choose_location.title": @"اختيار مكان الحفظ",
        @"f.img_save_posts.title": @"حفظ صور المنشورات المتاحة",
        @"f.img_slideshows.title": @"حفظ عروض الشرائح",
        @"f.img_carousel.title": @"حفظ مجموعة الصور",
        @"f.img_stories.title": @"حفظ القصص المسموح بها",
        @"f.img_profile_pic.title": @"حفظ صورة الحساب",
        @"f.img_covers.title": @"حفظ أغلفة الوسائط",
        @"f.img_full_res.title": @"فتح الصورة بالدقة الكاملة",
        @"f.img_copy_link.title": @"نسخ رابط الصورة",
        @"f.img_copy_media_link.title": @"نسخ رابط الوسائط",
        @"f.img_share_media.title": @"مشاركة الوسائط لتطبيق آخر",
        @"f.img_preview.title": @"معاينة الوسائط داخل التطبيق",
        @"f.img_save_confirm.title": @"تأكيد عند الحفظ",
        @"f.ui_hide_sponsored.title": @"إخفاء المحتوى المموّل",
        @"f.ui_hide_promo.title": @"إخفاء العناصر الترويجية",
        @"f.ui_hide_rec_cats.title": @"إخفاء فئات التوصيات",
        @"f.ui_hide_live.title": @"إخفاء زر البث المباشر",
        @"f.ui_hide_shop.title": @"إخفاء زر المتجر",
        @"f.ui_hide_desc.title": @"إخفاء وصف الفيديو",
        @"f.ui_hide_hashtags.title": @"إخفاء الهاشتاقات",
        @"f.ui_hide_music.title": @"إخفاء معلومات الصوت",
        @"f.ui_custom_navbar.title": @"تخصيص شريط التنقل",
        @"f.ui_custom_settings.title": @"تخصيص مظهر الإعدادات",
        @"f.ui_accent_color.title": @"تفعيل اللون المميز",
        @"f.ui_dark_mode.title": @"تحسين الوضع الداكن",
        @"f.ui_minimal_mode.title": @"وضع الواجهة المختصرة",
        @"f.ui_floating_button.title": @"زر MAJOR العائم",
        @"f.pb_auto_scroll.title": @"التمرير التلقائي",
        @"f.pb_auto_play.title": @"تشغيل الفيديو تلقائياً",
        @"f.pb_disable_auto_play.title": @"تعطيل التشغيل التلقائي",
        @"f.pb_loop.title": @"تكرار الفيديو",
        @"f.pb_speed_control.title": @"التحكم بسرعة التشغيل",
        @"f.pb_double_tap_like.title": @"النقر المزدوج للإعجاب",
        @"f.pb_remember_pref.title": @"تذكر آخر إعداد تشغيل",
        @"f.pb_keep_awake.title": @"إبقاء الشاشة مضاءة",
        @"f.pb_pip_support.title": @"دعم صورة داخل صورة",
        @"f.pb_fullscreen_enhance.title": @"تحسين ملء الشاشة",
        @"f.priv_hide_online.title": @"إخفاء حالة الاتصال",
        @"f.priv_hide_activity.title": @"إخفاء مؤشرات النشاط",
        @"f.priv_disable_ui_notif.title": @"إيقاف إشعارات الواجهة",
        @"f.priv_hide_profile_activity.title": @"إخفاء نشاط الحساب",
        @"f.priv_privacy_shortcuts.title": @"اختصارات الخصوصية",
        @"f.priv_account_shortcuts.title": @"اختصارات الحساب",
        @"f.priv_local_protection.title": @"قفل الإعدادات بـ Face ID",
        @"f.priv_clear_cache.title": @"مسح كاش MAJOR",
        @"f.adv_disable_welcome.title": @"تعطيل شاشة الترحيب",
        @"f.adv_safe_mode.title": @"الوضع الآمن (Safe Mode)",
        @"f.adv_quick_panel.title": @"لوحة MAJOR السريعة",
        @"f.adv_media_manager.title": @"مدير الوسائط",
        @"f.adv_backup.title": @"نسخ احتياطي للإعدادات",
        @"f.adv_restore.title": @"استعادة الإعدادات",
        @"f.adv_feature_search.title": @"بحث الميزات",
        @"f.adv_update_checker.title": @"فحص التحديثات",
        @"f.adv_diagnostics.title": @"التشخيص وفحص الكلاسات",
        @"f.adv_reset_system.title": @"نظام إعادة الضبط",
    };
}

@end

// ===== MAJORFeatureManager.m =====
#import <objc/runtime.h>

@implementation MAJORFeatureItem
@end

@interface MAJORFeatureManager ()
@property (nonatomic, strong) NSUserDefaults *defaults;
@property (nonatomic, strong) NSMutableArray<MAJORFeatureItem *> *features;
@end

@implementation MAJORFeatureManager

+ (instancetype)shared {
    static MAJORFeatureManager *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[MAJORFeatureManager alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _defaults = [[NSUserDefaults alloc] initWithSuiteName:MAJOR_BUNDLE_SUITE];
        _hasEnteredThisSession = NO; // Always NO on true cold launch
        _features = [NSMutableArray array];
        [self registerAllFeatures];
        [self applySystemLevelFeatures];
    }
    return self;
}

- (NSString *)preferencesPlistPath {
    NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
    NSString *dir = [docs stringByAppendingPathComponent:@"TikTokMAJOR"];
    [[NSFileManager defaultManager] createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
    return [dir stringByAppendingPathComponent:@"MAJORPreferences.plist"];
}

- (void)syncPreferencesPlist {
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    dict[@"version"] = MAJOR_TWEAK_VERSION;
    dict[@"language"] = [MAJORLocalization shared].languageCode;
    dict[@"accentTheme"] = @((NSInteger)self.accentTheme);
    dict[@"helpURL"] = self.helpURLString;
    NSMutableDictionary *toggles = [NSMutableDictionary dictionary];
    for (MAJORFeatureItem *item in self.features) {
        toggles[item.featureID] = @([self isEnabled:item.featureID]);
    }
    dict[@"features"] = toggles;
    [dict writeToFile:[self preferencesPlistPath] atomically:YES];
}

- (void)addReady:(NSString *)fid cat:(MAJORFeatureCategory)cat def:(BOOL)def title:(NSString *)title desc:(NSString *)desc {
    MAJORFeatureItem *item = [MAJORFeatureItem new];
    item.featureID = fid;
    item.category = cat;
    item.defaultValue = def;
    item.titleEN = title;
    item.descEN = desc;
    item.supportState = MAJORFeatureSupportReady;
    [self.features addObject:item];
}

- (void)addHook:(NSString *)fid cat:(MAJORFeatureCategory)cat def:(BOOL)def title:(NSString *)title desc:(NSString *)desc cls:(NSString *)clsName {
    MAJORFeatureItem *item = [MAJORFeatureItem new];
    item.featureID = fid;
    item.category = cat;
    item.defaultValue = def;
    item.titleEN = title;
    item.descEN = desc;
    item.targetClassName = clsName;
    Class cls = NSClassFromString(clsName);
    if (cls != Nil) {
        item.supportState = MAJORFeatureSupportHookDetected;
    } else {
        item.supportState = MAJORFeatureSupportHookUnavailable;
        item.unavailableReason = [NSString stringWithFormat:@"Class '%@' not found in TikTok %@", clsName, [self hostAppVersion]];
    }
    [self.features addObject:item];
}

- (void)registerAllFeatures {
    // A. Video Downloader (14)
    [self addReady:@"dl_enable" cat:MAJORFeatureCategoryDownloader def:YES title:@"Download Video" desc:@"Enable MAJOR direct media downloader."];
    [self addReady:@"dl_save_photos" cat:MAJORFeatureCategoryDownloader def:YES title:@"Save Video to Photos" desc:@"Save downloaded videos to iOS Photos Library."];
    [self addReady:@"dl_original_quality" cat:MAJORFeatureCategoryDownloader def:YES title:@"Original Quality Preference" desc:@"Prefer original source stream when available."];
    [self addReady:@"dl_hd_quality" cat:MAJORFeatureCategoryDownloader def:YES title:@"HD Quality Preference" desc:@"Select highest available HD stream."];
    [self addReady:@"dl_mp4_format" cat:MAJORFeatureCategoryDownloader def:YES title:@"Save as MP4" desc:@"Store downloaded videos with .mp4 extension."];
    [self addReady:@"dl_current_video" cat:MAJORFeatureCategoryDownloader def:YES title:@"Download Current Video" desc:@"Quick download accessible URL via Quick Panel."];
    [self addReady:@"dl_own_content" cat:MAJORFeatureCategoryDownloader def:YES title:@"Download Own Content" desc:@"Allow archiving your own accessible uploads."];
    [self addReady:@"dl_cover" cat:MAJORFeatureCategoryDownloader def:NO title:@"Download Video Cover" desc:@"Save video cover artwork when URL is provided."];
    [self addReady:@"dl_thumbnail" cat:MAJORFeatureCategoryDownloader def:NO title:@"Download Video Thumbnail" desc:@"Save preview thumbnail image."];
    [self addReady:@"dl_metadata" cat:MAJORFeatureCategoryDownloader def:NO title:@"Save Video Metadata" desc:@"Write sidecar JSON metadata alongside downloads."];
    [self addReady:@"dl_batch_queue" cat:MAJORFeatureCategoryDownloader def:YES title:@"Multi-Video Queue" desc:@"Queue multiple accessible downloads sequentially."];
    [self addReady:@"dl_history" cat:MAJORFeatureCategoryDownloader def:YES title:@"Save Download History" desc:@"Keep persistent local log of downloaded files."];
    [self addReady:@"dl_progress" cat:MAJORFeatureCategoryDownloader def:YES title:@"Show Download Progress" desc:@"Display live percentage progress during downloads."];
    [self addReady:@"dl_choose_location" cat:MAJORFeatureCategoryDownloader def:YES title:@"Choose Save Location" desc:@"Offer iOS Share Sheet / Files save destination."];

    // B. Image & Story Tools (12)
    [self addReady:@"img_save_posts" cat:MAJORFeatureCategoryImageStory def:YES title:@"Save Accessible Images" desc:@"Save images from accessible direct URLs."];
    [self addReady:@"img_slideshows" cat:MAJORFeatureCategoryImageStory def:YES title:@"Save Photo Slideshows" desc:@"Batch save slideshow image arrays."];
    [self addReady:@"img_carousel" cat:MAJORFeatureCategoryImageStory def:YES title:@"Save Photo Carousel" desc:@"Archive carousel frames in sequence."];
    [self addReady:@"img_stories" cat:MAJORFeatureCategoryImageStory def:YES title:@"Save Permitted Stories" desc:@"Save story media where saving is permitted."];
    [self addReady:@"img_profile_pic" cat:MAJORFeatureCategoryImageStory def:YES title:@"Save Profile Pictures" desc:@"Preview and save accessible profile photos."];
    [self addReady:@"img_covers" cat:MAJORFeatureCategoryImageStory def:YES title:@"Save Covers" desc:@"Save media cover artwork to Photos or Files."];
    [self addReady:@"img_full_res" cat:MAJORFeatureCategoryImageStory def:YES title:@"Open Full Resolution" desc:@"View images in a full-screen zoomable viewer."];
    [self addReady:@"img_copy_link" cat:MAJORFeatureCategoryImageStory def:YES title:@"Copy Image Link" desc:@"Copy direct image URL to system clipboard."];
    [self addReady:@"img_copy_media_link" cat:MAJORFeatureCategoryImageStory def:YES title:@"Copy Media Link" desc:@"Copy accessible media URL to clipboard."];
    [self addReady:@"img_share_media" cat:MAJORFeatureCategoryImageStory def:YES title:@"Share Media" desc:@"Share saved media via UIActivityViewController."];
    [self addReady:@"img_preview" cat:MAJORFeatureCategoryImageStory def:YES title:@"Media Preview" desc:@"Preview media before saving to Photos."];
    [self addReady:@"img_save_confirm" cat:MAJORFeatureCategoryImageStory def:YES title:@"Media Save Confirmation" desc:@"Show confirmation alert after saving."];

    // C. Interface Customization (14)
    [self addHook:@"ui_hide_sponsored" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Sponsored Content" desc:@"Filter sponsored feed cells when class matches." cls:@"AWEFeedTableViewController"];
    [self addHook:@"ui_hide_promo" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Promotional UI" desc:@"Suppress optional promo popups when detected." cls:@"AWEPopupManager"];
    [self addHook:@"ui_hide_rec_cats" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Recommendation Chips" desc:@"Hide feed recommendation category strips." cls:@"AWEFeedChannelManager"];
    [self addHook:@"ui_hide_live" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide LIVE Entry" desc:@"Hide LIVE tab/entry button when detected." cls:@"AWEMainTabBarViewController"];
    [self addHook:@"ui_hide_shop" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Shop Entry" desc:@"Hide Shop tab/icon where supported." cls:@"TTKShopTabViewController"];
    [self addHook:@"ui_hide_desc" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Video Description" desc:@"Hide feed caption overlay text." cls:@"AWEFeedCellViewController"];
    [self addHook:@"ui_hide_hashtags" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Hashtags" desc:@"Hide hashtag rows in feed overlays." cls:@"AWEPlayInteractionViewController"];
    [self addHook:@"ui_hide_music" cat:MAJORFeatureCategoryInterface def:NO title:@"Hide Music Info" desc:@"Hide spinning disc & audio ticker." cls:@"AWEPlayInteractionViewController"];
    [self addReady:@"ui_custom_navbar" cat:MAJORFeatureCategoryInterface def:YES title:@"Custom Navigation Bar" desc:@"Apply MAJOR dark styling to tweak navigation."];
    [self addReady:@"ui_custom_settings" cat:MAJORFeatureCategoryInterface def:YES title:@"Custom Settings Appearance" desc:@"Enable modern grouped card styling."];
    [self addReady:@"ui_accent_color" cat:MAJORFeatureCategoryInterface def:YES title:@"Custom MAJOR Accent Color" desc:@"Apply chosen Purple/Red/Cyan/Gold accent."];
    [self addReady:@"ui_dark_mode" cat:MAJORFeatureCategoryInterface def:NO title:@"Dark Mode Enhancements" desc:@"Force dark appearance on supported windows."];
    [self addReady:@"ui_minimal_mode" cat:MAJORFeatureCategoryInterface def:NO title:@"Minimal Interface Mode" desc:@"Compact labels inside Hack MAJOR dashboard."];
    [self addReady:@"ui_floating_button" cat:MAJORFeatureCategoryInterface def:YES title:@"MAJOR Floating Button" desc:@"Draggable quick-access M button on screen."];

    // D. Playback Features (10)
    [self addHook:@"pb_auto_scroll" cat:MAJORFeatureCategoryPlayback def:NO title:@"Auto Scroll" desc:@"Advance to next video when finished." cls:@"AWEFeedTableViewController"];
    [self addHook:@"pb_auto_play" cat:MAJORFeatureCategoryPlayback def:YES title:@"Auto Play" desc:@"Keep automatic playback active." cls:@"AWEAwemePlayVideoController"];
    [self addHook:@"pb_disable_auto_play" cat:MAJORFeatureCategoryPlayback def:NO title:@"Disable Auto Play" desc:@"Pause videos initially until tapped." cls:@"AWEAwemePlayVideoController"];
    [self addHook:@"pb_loop" cat:MAJORFeatureCategoryPlayback def:NO title:@"Video Loop" desc:@"Loop playback continuously." cls:@"AWEAwemePlayVideoController"];
    [self addHook:@"pb_speed_control" cat:MAJORFeatureCategoryPlayback def:NO title:@"Playback Speed Options" desc:@"Adjust playback speed (0.5x – 2.0x)." cls:@"AWEAwemePlayVideoController"];
    [self addHook:@"pb_double_tap_like" cat:MAJORFeatureCategoryPlayback def:YES title:@"Double Tap to Like" desc:@"Toggle double-tap like gesture." cls:@"AWEPlayInteractionViewController"];
    [self addReady:@"pb_remember_pref" cat:MAJORFeatureCategoryPlayback def:YES title:@"Remember Playback Prefs" desc:@"Persist playback selections locally."];
    [self addReady:@"pb_keep_awake" cat:MAJORFeatureCategoryPlayback def:NO title:@"Keep Screen Awake" desc:@"Disable iOS auto-lock while active (real API)."];
    [self addReady:@"pb_pip_support" cat:MAJORFeatureCategoryPlayback def:NO title:@"Picture-in-Picture Helper" desc:@"Enable PiP capability hint where supported."];
    [self addReady:@"pb_fullscreen_enhance" cat:MAJORFeatureCategoryPlayback def:NO title:@"Full Screen Enhancements" desc:@"Prefer clean edge-to-edge presentation."];

    // E. Privacy & Controls (8)
    [self addHook:@"priv_hide_online" cat:MAJORFeatureCategoryPrivacy def:NO title:@"Hide Online Status" desc:@"Attempt to suppress online presence flag." cls:@"AWEIMOnlineStatusManager"];
    [self addHook:@"priv_hide_activity" cat:MAJORFeatureCategoryPrivacy def:NO title:@"Hide Activity Indicators" desc:@"Suppress optional activity indicators." cls:@"AWEIMConversationManager"];
    [self addHook:@"priv_disable_ui_notif" cat:MAJORFeatureCategoryPrivacy def:NO title:@"Disable UI Notifications" desc:@"Hide non-essential in-app toast prompts." cls:@"AWEInnerNotificationManager"];
    [self addHook:@"priv_hide_profile_activity" cat:MAJORFeatureCategoryPrivacy def:NO title:@"Hide Profile Activity" desc:@"Hide optional profile activity elements." cls:@"AWEUserProfileViewController"];
    [self addReady:@"priv_privacy_shortcuts" cat:MAJORFeatureCategoryPrivacy def:YES title:@"Privacy Settings Shortcuts" desc:@"Open iOS App Privacy settings in one tap."];
    [self addReady:@"priv_account_shortcuts" cat:MAJORFeatureCategoryPrivacy def:YES title:@"Quick Account Info" desc:@"Inspect local app bundle & runtime info."];
    [self addReady:@"priv_local_protection" cat:MAJORFeatureCategoryPrivacy def:NO title:@"Local Settings Protection" desc:@"Require Face ID / Passcode for Hack MAJOR."];
    [self addReady:@"priv_clear_cache" cat:MAJORFeatureCategoryPrivacy def:YES title:@"Clear MAJOR Local Cache" desc:@"Wipe temporary downloaded files."];

    // F. MAJOR Advanced Tools (10)
    [self addReady:@"adv_disable_welcome" cat:MAJORFeatureCategoryAdvanced def:NO title:@"Disable Welcome Screen" desc:@"Skip Welcome screen on cold launches."];
    [self addReady:@"adv_safe_mode" cat:MAJORFeatureCategoryAdvanced def:NO title:@"Safe Mode" desc:@"Pause all TikTok runtime hooks immediately."];
    [self addReady:@"adv_quick_panel" cat:MAJORFeatureCategoryAdvanced def:YES title:@"MAJOR Quick Panel" desc:@"Quick actions sheet for downloads & settings."];
    [self addReady:@"adv_media_manager" cat:MAJORFeatureCategoryAdvanced def:YES title:@"MAJOR Media Manager" desc:@"Browse & share downloaded items."];
    [self addReady:@"adv_backup" cat:MAJORFeatureCategoryAdvanced def:YES title:@"Settings Backup" desc:@"Export configuration as JSON."];
    [self addReady:@"adv_restore" cat:MAJORFeatureCategoryAdvanced def:YES title:@"Settings Restore" desc:@"Import JSON configuration from clipboard."];
    [self addReady:@"adv_feature_search" cat:MAJORFeatureCategoryAdvanced def:YES title:@"Feature Search" desc:@"Filter all features in English or Arabic."];
    [self addReady:@"adv_update_checker" cat:MAJORFeatureCategoryAdvanced def:YES title:@"Update Checker" desc:@"Display current build metadata & channel."];
    [self addReady:@"adv_diagnostics" cat:MAJORFeatureCategoryAdvanced def:YES title:@"MAJOR Diagnostics" desc:@"Inspect TikTok version & runtime class probes."];
    [self addReady:@"adv_reset_system" cat:MAJORFeatureCategoryAdvanced def:YES title:@"Reset System" desc:@"Restore all tweak settings to defaults."];
}

- (NSArray<MAJORFeatureItem *> *)allFeatures {
    return [self.features copy];
}

- (NSArray<MAJORFeatureItem *> *)featuresInCategory:(MAJORFeatureCategory)category {
    NSMutableArray *result = [NSMutableArray array];
    for (MAJORFeatureItem *item in self.features) {
        if (item.category == category) [result addObject:item];
    }
    return result;
}

- (BOOL)isEnabled:(NSString *)featureID {
    NSString *key = [@"f_" stringByAppendingString:featureID];
    id val = [self.defaults objectForKey:key];
    if (val != nil) return [val boolValue];
    for (MAJORFeatureItem *item in self.features) {
        if ([item.featureID isEqualToString:featureID]) return item.defaultValue;
    }
    return NO;
}

- (void)setEnabled:(BOOL)enabled forFeature:(NSString *)featureID {
    NSString *key = [@"f_" stringByAppendingString:featureID];
    [self.defaults setBool:enabled forKey:key];
    // Mutually exclusive playback toggle
    if ([featureID isEqualToString:@"pb_disable_auto_play"] && enabled) {
        [self.defaults setBool:NO forKey:@"f_pb_auto_play"];
    } else if ([featureID isEqualToString:@"pb_auto_play"] && enabled) {
        [self.defaults setBool:NO forKey:@"f_pb_disable_auto_play"];
    }
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [self applySystemLevelFeatures];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SETTINGS_CHANGED object:featureID];
    if ([featureID isEqualToString:@"adv_safe_mode"]) {
        [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SAFE_MODE object:nil];
    }
}

- (void)resetAllToDefaults {
    for (MAJORFeatureItem *item in self.features) {
        [self.defaults removeObjectForKey:[@"f_" stringByAppendingString:item.featureID]];
    }
    [self.defaults removeObjectForKey:@"major_accent"];
    [self.defaults removeObjectForKey:@"major_help_url"];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [self applySystemLevelFeatures];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SETTINGS_CHANGED object:nil];
}

- (MAJORAccentTheme)accentTheme {
    NSInteger val = [self.defaults integerForKey:@"major_accent"];
    if (val < 0 || val > 3) val = 0;
    return (MAJORAccentTheme)val;
}

- (void)setAccentTheme:(MAJORAccentTheme)accentTheme {
    [self.defaults setInteger:(NSInteger)accentTheme forKey:@"major_accent"];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_ACCENT_CHANGED object:nil];
}

- (NSString *)helpURLString {
    NSString *saved = [self.defaults stringForKey:@"major_help_url"];
    return (saved.length > 0) ? saved : MAJOR_DEFAULT_HELP_URL;
}

- (void)setHelpURLString:(NSString *)helpURLString {
    NSString *clean = [helpURLString stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (clean.length == 0) clean = MAJOR_DEFAULT_HELP_URL;
    [self.defaults setObject:clean forKey:@"major_help_url"];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
}

- (NSString *)hostAppVersion {
    return NSBundle.mainBundle.infoDictionary[@"CFBundleShortVersionString"] ?: @"Unknown";
}

- (NSString *)hostBundleID {
    return NSBundle.mainBundle.bundleIdentifier ?: @"Unknown";
}

- (BOOL)isSafeModeEnabled {
    return [self isEnabled:@"adv_safe_mode"];
}

- (BOOL)shouldShowWelcomeScreen {
    if ([self isEnabled:@"adv_disable_welcome"]) return NO;
    return !self.hasEnteredThisSession;
}

- (void)markWelcomeEnteredForCurrentSession {
    self.hasEnteredThisSession = YES;
}

- (void)applySystemLevelFeatures {
    dispatch_async(dispatch_get_main_queue(), ^{
        // Real iOS API: Keep Screen Awake
        UIApplication.sharedApplication.idleTimerDisabled = [self isEnabled:@"pb_keep_awake"];
        // Real iOS API: Force dark interface style override when enhanced dark mode is ON
        if (@available(iOS 13.0, *)) {
            UIWindow *win = MAJORKeyWindow();
            if (win) {
                win.overrideUserInterfaceStyle = [self isEnabled:@"ui_dark_mode"] ? UIUserInterfaceStyleDark : UIUserInterfaceStyleUnspecified;
            }
        }
    });
}

- (NSString *)diagnosticsReport {
    NSUInteger ready = 0, hookOK = 0, hookNA = 0, enabled = 0;
    NSMutableString *missing = [NSMutableString string];
    for (MAJORFeatureItem *item in self.features) {
        if ([self isEnabled:item.featureID]) enabled++;
        if (item.supportState == MAJORFeatureSupportReady) ready++;
        else if (item.supportState == MAJORFeatureSupportHookDetected) hookOK++;
        else {
            hookNA++;
            [missing appendFormat:@"- %@ (%@)\n", item.featureID, item.targetClassName ?: @"?"];
        }
    }
    return [NSString stringWithFormat:
            @"%@\nAuthor: %@\nHost App: %@ (v%@)\niOS: %@\nSafe Mode: %@\n\nTotal Features: %lu\nReady (iOS API): %lu\nHooks Detected: %lu\nHooks Unavailable: %lu\nEnabled: %lu\n\nUnavailable in this build:\n%@",
            MAJOR_FULL_TITLE, MAJOR_AUTHOR,
            [self hostBundleID], [self hostAppVersion],
            UIDevice.currentDevice.systemVersion,
            [self isSafeModeEnabled] ? @"ON" : @"OFF",
            (unsigned long)self.features.count,
            (unsigned long)ready,
            (unsigned long)hookOK,
            (unsigned long)hookNA,
            (unsigned long)enabled,
            missing.length ? missing : @"None"];
}

- (NSString *)exportSettingsJSON {
    NSMutableDictionary *toggles = [NSMutableDictionary dictionary];
    for (MAJORFeatureItem *item in self.features) {
        toggles[item.featureID] = @([self isEnabled:item.featureID]);
    }
    NSDictionary *payload = @{
        @"tweak": MAJOR_FULL_TITLE,
        @"language": [MAJORLocalization shared].languageCode,
        @"accentTheme": @((NSInteger)self.accentTheme),
        @"helpURL": self.helpURLString,
        @"features": toggles
    };
    NSData *data = [NSJSONSerialization dataWithJSONObject:payload options:NSJSONWritingPrettyPrinted error:nil];
    return data ? [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] : @"{}";
}

- (BOOL)importSettingsJSON:(NSString *)jsonString {
    NSData *data = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    if (!data) return NO;
    id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
    if (![obj isKindOfClass:[NSDictionary class]]) return NO;
    NSDictionary *dict = (NSDictionary *)obj;
    if ([dict[@"language"] isKindOfClass:[NSString class]]) {
        [MAJORLocalization shared].languageCode = dict[@"language"];
    }
    if ([dict[@"accentTheme"] isKindOfClass:[NSNumber class]]) {
        self.accentTheme = [dict[@"accentTheme"] integerValue];
    }
    if ([dict[@"helpURL"] isKindOfClass:[NSString class]]) {
        self.helpURLString = dict[@"helpURL"];
    }
    if ([dict[@"features"] isKindOfClass:[NSDictionary class]]) {
        NSDictionary *feats = dict[@"features"];
        for (NSString *fid in feats) {
            if ([feats[fid] isKindOfClass:[NSNumber class]]) {
                [self.defaults setBool:[feats[fid] boolValue] forKey:[@"f_" stringByAppendingString:fid]];
            }
        }
    }
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [self applySystemLevelFeatures];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SETTINGS_CHANGED object:nil];
    return YES;
}

@end

// ===== MAJORDownloader.m =====
#import <Photos/Photos.h>

@interface MAJORDownloader () <NSURLSessionDownloadDelegate>
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSMutableDictionary<NSURLSessionTask *, MAJORDownloadProgressBlock> *progressMap;
@property (nonatomic, strong) NSMutableDictionary<NSURLSessionTask *, MAJORDownloadCompletionBlock> *completionMap;
@property (nonatomic, strong) NSMutableDictionary<NSURLSessionTask *, NSString *> *nameMap;
@end

@implementation MAJORDownloader

+ (instancetype)shared {
    static MAJORDownloader *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[MAJORDownloader alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        NSURLSessionConfiguration *cfg = [NSURLSessionConfiguration defaultSessionConfiguration];
        cfg.timeoutIntervalForRequest = 30.0;
        _session = [NSURLSession sessionWithConfiguration:cfg delegate:self delegateQueue:NSOperationQueue.mainQueue];
        _progressMap = [NSMutableDictionary dictionary];
        _completionMap = [NSMutableDictionary dictionary];
        _nameMap = [NSMutableDictionary dictionary];
    }
    return self;
}

- (NSString *)downloadsDirectory {
    NSString *caches = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES).firstObject;
    NSString *dir = [caches stringByAppendingPathComponent:@"TikTokMAJOR_Downloads"];
    [[NSFileManager defaultManager] createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
    return dir;
}

- (void)downloadMediaFromURL:(NSURL *)url
               preferredName:(NSString *)name
                    progress:(MAJORDownloadProgressBlock)progressBlock
                  completion:(MAJORDownloadCompletionBlock)completion {
    if (!url || !url.scheme.length) {
        NSError *err = [NSError errorWithDomain:@"MAJORDownloader" code:-1 userInfo:@{NSLocalizedDescriptionKey: @"Invalid URL"}];
        if (completion) completion(nil, err);
        return;
    }
    NSURLSessionDownloadTask *task = [self.session downloadTaskWithURL:url];
    if (progressBlock) self.progressMap[task] = [progressBlock copy];
    if (completion) self.completionMap[task] = [completion copy];
    self.nameMap[task] = name ?: url.lastPathComponent ?: [NSString stringWithFormat:@"major_%ld.mp4", (long)NSDate.date.timeIntervalSince1970];
    [task resume];
}

- (void)URLSession:(NSURLSession *)session
      downloadTask:(NSURLSessionDownloadTask *)downloadTask
      didWriteData:(int64_t)bytesWritten
 totalBytesWritten:(int64_t)totalBytesWritten
totalBytesExpectedToWrite:(int64_t)totalBytesExpectedToWrite {
    if (totalBytesExpectedToWrite <= 0) return;
    MAJORDownloadProgressBlock cb = self.progressMap[downloadTask];
    if (cb) cb((float)totalBytesWritten / (float)totalBytesExpectedToWrite);
}

- (void)URLSession:(NSURLSession *)session
      downloadTask:(NSURLSessionDownloadTask *)downloadTask
didFinishDownloadingToURL:(NSURL *)location {
    MAJORDownloadCompletionBlock completion = self.completionMap[downloadTask];
    NSString *rawName = self.nameMap[downloadTask] ?: @"media.mp4";
    if ([[MAJORFeatureManager shared] isEnabled:@"dl_mp4_format"] && rawName.pathExtension.length == 0) {
        rawName = [rawName stringByAppendingPathExtension:@"mp4"];
    }
    NSString *destPath = [[self downloadsDirectory] stringByAppendingPathComponent:
                          [NSString stringWithFormat:@"%.0f_%@", NSDate.date.timeIntervalSince1970, rawName]];
    NSURL *destURL = [NSURL fileURLWithPath:destPath];
    NSError *moveErr = nil;
    [[NSFileManager defaultManager] moveItemAtURL:location toURL:destURL error:&moveErr];

    if (moveErr) {
        if (completion) completion(nil, moveErr);
    } else {
        if ([[MAJORFeatureManager shared] isEnabled:@"dl_metadata"]) {
            NSDictionary *meta = @{
                @"sourceURL": downloadTask.originalRequest.URL.absoluteString ?: @"",
                @"savedPath": destPath,
                @"timestamp": @((long long)NSDate.date.timeIntervalSince1970),
                @"tweak": MAJOR_FULL_TITLE
            };
            NSData *jsonData = [NSJSONSerialization dataWithJSONObject:meta options:NSJSONWritingPrettyPrinted error:nil];
            [jsonData writeToFile:[destPath stringByAppendingString:@".json"] atomically:YES];
        }
        if ([[MAJORFeatureManager shared] isEnabled:@"dl_history"]) {
            [self recordHistoryWithName:rawName path:destPath source:downloadTask.originalRequest.URL.absoluteString ?: @""];
        }
        if (completion) completion(destURL, nil);
    }
    [self.progressMap removeObjectForKey:downloadTask];
    [self.completionMap removeObjectForKey:downloadTask];
    [self.nameMap removeObjectForKey:downloadTask];
}

- (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task didCompleteWithError:(NSError *)error {
    if (!error) return;
    MAJORDownloadCompletionBlock completion = self.completionMap[task];
    if (completion) completion(nil, error);
    [self.progressMap removeObjectForKey:task];
    [self.completionMap removeObjectForKey:task];
    [self.nameMap removeObjectForKey:task];
}

- (void)saveFileToPhotosIfSupported:(NSURL *)fileURL
                       fromPresenter:(UIViewController *)presenter
                          completion:(void (^)(BOOL, NSString *))completion {
    BOOL isImage = [@[@"jpg", @"jpeg", @"png", @"webp", @"heic"] containsObject:fileURL.pathExtension.lowercaseString];
    PHAuthorizationStatus status = PHAuthorizationStatusNotDetermined;
    if (@available(iOS 14.0, *)) {
        status = [PHPhotoLibrary authorizationStatusForAccessLevel:PHAccessLevelAddOnly];
    }
    void (^doSave)(void) = ^{
        [[PHPhotoLibrary sharedPhotoLibrary] performChanges:^{
            if (isImage) {
                [PHAssetChangeRequest creationRequestForAssetFromImageAtFileURL:fileURL];
            } else {
                [PHAssetChangeRequest creationRequestForAssetFromVideoAtFileURL:fileURL];
            }
        } completionHandler:^(BOOL success, NSError * _Nullable error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (success) {
                    if (completion) completion(YES, [[MAJORLocalization shared] t:@"tool.saved_photos"]);
                } else {
                    UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[fileURL] applicationActivities:nil];
                    [presenter presentViewController:share animated:YES completion:nil];
                    if (completion) completion(NO, error.localizedDescription ?: @"Opened Share Sheet");
                }
            });
        }];
    };

    if (status == PHAuthorizationStatusAuthorized || status == PHAuthorizationStatusLimited) {
        doSave();
    } else if (status == PHAuthorizationStatusNotDetermined) {
        if (@available(iOS 14.0, *)) {
            [PHPhotoLibrary requestAuthorizationForAccessLevel:PHAccessLevelAddOnly handler:^(PHAuthorizationStatus newStatus) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (newStatus == PHAuthorizationStatusAuthorized || newStatus == PHAuthorizationStatusLimited) {
                        doSave();
                    } else {
                        UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[fileURL] applicationActivities:nil];
                        [presenter presentViewController:share animated:YES completion:nil];
                        if (completion) completion(NO, [[MAJORLocalization shared] t:@"tool.photos_denied"]);
                    }
                });
            }];
        }
    } else {
        UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[fileURL] applicationActivities:nil];
        [presenter presentViewController:share animated:YES completion:nil];
        if (completion) completion(NO, [[MAJORLocalization shared] t:@"tool.photos_denied"]);
    }
}

- (void)recordHistoryWithName:(NSString *)name path:(NSString *)path source:(NSString *)source {
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:MAJOR_BUNDLE_SUITE];
    NSMutableArray *list = [[defaults arrayForKey:@"major_download_history"] mutableCopy] ?: [NSMutableArray array];
    [list insertObject:@{
        @"name": name,
        @"path": path,
        @"source": source,
        @"date": [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterShortStyle]
    } atIndex:0];
    if (list.count > 100) [list removeLastObject];
    [defaults setObject:list forKey:@"major_download_history"];
    [defaults synchronize];
}

- (NSArray<NSDictionary *> *)downloadHistory {
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:MAJOR_BUNDLE_SUITE];
    return [defaults arrayForKey:@"major_download_history"] ?: @[];
}

- (unsigned long long)cacheSizeBytes {
    NSString *dir = [self downloadsDirectory];
    NSArray *files = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:dir error:nil];
    unsigned long long total = 0;
    for (NSString *f in files) {
        NSDictionary *attrs = [[NSFileManager defaultManager] attributesOfItemAtPath:[dir stringByAppendingPathComponent:f] error:nil];
        total += [attrs fileSize];
    }
    return total;
}

- (void)clearCache {
    NSString *dir = [self downloadsDirectory];
    [[NSFileManager defaultManager] removeItemAtPath:dir error:nil];
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:MAJOR_BUNDLE_SUITE];
    [defaults removeObjectForKey:@"major_download_history"];
    [defaults synchronize];
}

@end

// ===== MAJORWelcomeController.m =====

@interface MAJORWelcomeController ()
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) CAGradientLayer *glowLayer;
@end

@implementation MAJORWelcomeController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.03 green:0.03 blue:0.05 alpha:1.0];
    if (@available(iOS 13.0, *)) {
        self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }

    MAJORLocalization *loc = [MAJORLocalization shared];
    [loc applyDirectionToView:self.view];

    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);

    // Subtle radial-style gradient backdrop
    CAGradientLayer *bg = [CAGradientLayer layer];
    bg.frame = self.view.bounds;
    bg.colors = @[
        (id)[accent colorWithAlphaComponent:0.22].CGColor,
        (id)[UIColor colorWithRed:0.04 green:0.04 blue:0.06 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0.85 green:0.12 blue:0.28 alpha:0.16].CGColor
    ];
    bg.startPoint = CGPointMake(0.0, 0.0);
    bg.endPoint = CGPointMake(1.0, 1.0);
    [self.view.layer insertSublayer:bg atIndex:0];
    self.glowLayer = bg;

    // Centered sleek card
    UIView *card = [[UIView alloc] init];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.94];
    card.layer.cornerRadius = 28.0;
    card.layer.borderWidth = 1.0;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.55].CGColor;
    card.alpha = 0.0;
    card.transform = CGAffineTransformMakeScale(0.92, 0.92);
    [self.view addSubview:card];
    self.cardView = card;

    [NSLayoutConstraint activateConstraints:@[
        [card.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [card.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:26.0],
        [card.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-26.0],
    ]];

    UIStackView *stack = [[UIStackView alloc] init];
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 14.0;
    stack.alignment = UIStackViewAlignmentFill;
    [card addSubview:stack];

    [NSLayoutConstraint activateConstraints:@[
        [stack.topAnchor constraintEqualToAnchor:card.topAnchor constant:28.0],
        [stack.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-26.0],
        [stack.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:22.0],
        [stack.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-22.0],
    ]];

    // Emblem "M"
    UIView *emblemWrap = [[UIView alloc] init];
    emblemWrap.translatesAutoresizingMaskIntoConstraints = NO;
    [emblemWrap.heightAnchor constraintEqualToConstant:66.0].active = YES;

    UILabel *emblem = [[UILabel alloc] init];
    emblem.translatesAutoresizingMaskIntoConstraints = NO;
    emblem.text = @"M";
    emblem.textAlignment = NSTextAlignmentCenter;
    emblem.textColor = UIColor.whiteColor;
    emblem.font = [UIFont systemFontOfSize:34.0 weight:UIFontWeightBlack];
    emblem.backgroundColor = accent;
    emblem.layer.cornerRadius = 18.0;
    emblem.layer.masksToBounds = YES;
    [emblemWrap addSubview:emblem];
    [NSLayoutConstraint activateConstraints:@[
        [emblem.centerXAnchor constraintEqualToAnchor:emblemWrap.centerXAnchor],
        [emblem.centerYAnchor constraintEqualToAnchor:emblemWrap.centerYAnchor],
        [emblem.widthAnchor constraintEqualToConstant:64.0],
        [emblem.heightAnchor constraintEqualToConstant:64.0],
    ]];
    [stack addArrangedSubview:emblemWrap];

    // Badge
    UILabel *badge = [[UILabel alloc] init];
    badge.text = [loc t:@"welcome.badge"];
    badge.textAlignment = NSTextAlignmentCenter;
    badge.textColor = accent;
    badge.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightBold];
    [stack addArrangedSubview:badge];

    // Title
    UILabel *title = [[UILabel alloc] init];
    title.text = [loc t:@"welcome.title"];
    title.textAlignment = NSTextAlignmentCenter;
    title.textColor = UIColor.whiteColor;
    title.numberOfLines = 0;
    title.font = [UIFont systemFontOfSize:24.0 weight:UIFontWeightBold];
    [stack addArrangedSubview:title];

    // Subtitle
    UILabel *subtitle = [[UILabel alloc] init];
    subtitle.text = [loc t:@"welcome.subtitle"];
    subtitle.textAlignment = NSTextAlignmentCenter;
    subtitle.textColor = [UIColor colorWithWhite:0.72 alpha:1.0];
    subtitle.font = [UIFont systemFontOfSize:14.0 weight:UIFontWeightMedium];
    [stack addArrangedSubview:subtitle];

    // Spacer
    UIView *spacer = [[UIView alloc] init];
    [spacer.heightAnchor constraintEqualToConstant:8.0].active = YES;
    [stack addArrangedSubview:spacer];

    // Enter Button
    UIButton *enterBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    enterBtn.backgroundColor = accent;
    [enterBtn setTitle:[loc t:@"welcome.enter"] forState:UIControlStateNormal];
    [enterBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    enterBtn.titleLabel.font = [UIFont systemFontOfSize:17.0 weight:UIFontWeightBold];
    enterBtn.layer.cornerRadius = 15.0;
    [enterBtn.heightAnchor constraintEqualToConstant:52.0].active = YES;
    [enterBtn addTarget:self action:@selector(handleEnter) forControlEvents:UIControlEventTouchUpInside];
    [stack addArrangedSubview:enterBtn];

    // Help Button
    UIButton *helpBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    helpBtn.backgroundColor = [UIColor colorWithWhite:0.15 alpha:1.0];
    [helpBtn setTitle:[loc t:@"welcome.help"] forState:UIControlStateNormal];
    [helpBtn setTitleColor:[UIColor colorWithWhite:0.92 alpha:1.0] forState:UIControlStateNormal];
    helpBtn.titleLabel.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightSemibold];
    helpBtn.layer.cornerRadius = 15.0;
    helpBtn.layer.borderWidth = 1.0;
    helpBtn.layer.borderColor = [UIColor colorWithWhite:0.28 alpha:1.0].CGColor;
    [helpBtn.heightAnchor constraintEqualToConstant:48.0].active = YES;
    [helpBtn addTarget:self action:@selector(handleHelp) forControlEvents:UIControlEventTouchUpInside];
    [stack addArrangedSubview:helpBtn];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.glowLayer.frame = self.view.bounds;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [UIView animateWithDuration:0.48
                          delay:0.0
         usingSpringWithDamping:0.82
          initialSpringVelocity:0.4
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
        self.cardView.alpha = 1.0;
        self.cardView.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)handleEnter {
    [[MAJORFeatureManager shared] markWelcomeEnteredForCurrentSession];
    [UIView animateWithDuration:0.24 animations:^{
        self.cardView.alpha = 0.0;
        self.cardView.transform = CGAffineTransformMakeScale(0.95, 0.95);
        self.view.alpha = 0.0;
    } completion:^(BOOL finished) {
        if (self.onEnter) self.onEnter();
        [self dismissViewControllerAnimated:NO completion:nil];
    }];
}

- (void)handleHelp {
    NSString *raw = [MAJORFeatureManager shared].helpURLString;
    NSURL *url = [NSURL URLWithString:raw];
    if (url) {
        [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
    }
}

@end

// ===== MAJORSettingsController.m =====
#import <LocalAuthentication/LocalAuthentication.h>

@interface MAJORSettingsController () <UISearchResultsUpdating>
@property (nonatomic, strong) UISearchController *searchController;
@property (nonatomic, copy) NSString *searchQuery;
@end

@implementation MAJORSettingsController

+ (void)presentFrom:(UIViewController *)presenter {
    if (!presenter) return;
    if ([[MAJORFeatureManager shared] isEnabled:@"priv_local_protection"]) {
        LAContext *ctx = [[LAContext alloc] init];
        NSError *err = nil;
        if ([ctx canEvaluatePolicy:LAPolicyDeviceOwnerAuthentication error:&err]) {
            [ctx evaluatePolicy:LAPolicyDeviceOwnerAuthentication
                localizedReason:[[MAJORLocalization shared] t:@"tool.auth_reason"]
                          reply:^(BOOL success, NSError * _Nullable error) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (success) {
                        [self showNavFrom:presenter];
                    } else {
                        UIAlertController *a = [UIAlertController alertControllerWithTitle:MAJOR_TWEAK_NAME
                                                                                   message:[[MAJORLocalization shared] t:@"tool.auth_failed"]
                                                                            preferredStyle:UIAlertControllerStyleAlert];
                        [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
                        [presenter presentViewController:a animated:YES completion:nil];
                    }
                });
            }];
            return;
        }
    }
    [self showNavFrom:presenter];
}

+ (void)showNavFrom:(UIViewController *)presenter {
    MAJORSettingsController *vc = [[MAJORSettingsController alloc] initWithStyle:UITableViewStyleInsetGrouped];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:vc];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    if (@available(iOS 13.0, *)) {
        nav.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }
    [presenter presentViewController:nav animated:YES completion:nil];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.searchQuery = @"";
    self.tableView.backgroundColor = [UIColor colorWithRed:0.04 green:0.04 blue:0.06 alpha:1.0];
    self.tableView.separatorColor = [UIColor colorWithWhite:0.18 alpha:1.0];

    UISearchController *sc = [[UISearchController alloc] initWithSearchResultsController:nil];
    sc.searchResultsUpdater = self;
    sc.obscuresBackgroundDuringPresentation = NO;
    sc.searchBar.placeholder = [[MAJORLocalization shared] t:@"settings.search"];
    self.navigationItem.searchController = sc;
    self.searchController = sc;

    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:[[MAJORLocalization shared] t:@"settings.close"]
                                                                              style:UIBarButtonItemStyleDone
                                                                             target:self
                                                                             action:@selector(closeTapped)];
    [self applyChrome];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(applyChromeAndReload) name:MAJOR_NOTIF_LANG_CHANGED object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(applyChromeAndReload) name:MAJOR_NOTIF_ACCENT_CHANGED object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(reloadSafe) name:MAJOR_NOTIF_SETTINGS_CHANGED object:nil];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)applyChrome {
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    self.title = [loc t:@"settings.title"];
    self.navigationController.navigationBar.tintColor = accent;
    self.navigationItem.rightBarButtonItem.title = [loc t:@"settings.close"];
    self.searchController.searchBar.placeholder = [loc t:@"settings.search"];
    [loc applyDirectionToView:self.view];
    [loc applyDirectionToView:self.tableView];
    if (self.navigationController.navigationBar) {
        [loc applyDirectionToView:self.navigationController.navigationBar];
    }
    self.tableView.tableHeaderView = [self buildHeaderCard];
}

- (void)applyChromeAndReload {
    [self applyChrome];
    [self.tableView reloadData];
}

- (void)reloadSafe {
    self.tableView.tableHeaderView = [self buildHeaderCard];
    [self.tableView reloadData];
}

- (UIView *)buildHeaderCard {
    MAJORFeatureManager *fm = [MAJORFeatureManager shared];
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIColor *accent = MAJORColorForTheme(fm.accentTheme);

    NSUInteger total = fm.allFeatures.count;
    NSUInteger ready = 0, enabled = 0;
    for (MAJORFeatureItem *it in fm.allFeatures) {
        if (it.supportState != MAJORFeatureSupportHookUnavailable) ready++;
        if ([fm isEnabled:it.featureID]) enabled++;
    }

    UIView *wrap = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.bounds.size.width, fm.isSafeModeEnabled ? 136 : 104)];
    UIView *card = [[UIView alloc] initWithFrame:CGRectInset(wrap.bounds, 16, 8)];
    card.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    card.backgroundColor = [UIColor colorWithWhite:0.09 alpha:1.0];
    card.layer.cornerRadius = 18.0;
    card.layer.borderWidth = 1.0;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.45].CGColor;
    [wrap addSubview:card];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, card.bounds.size.width - 32, 24)];
    title.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    title.text = MAJOR_FULL_TITLE;
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont systemFontOfSize:19.0 weight:UIFontWeightBold];
    title.textAlignment = loc.naturalAlignment;
    [card addSubview:title];

    UILabel *stats = [[UILabel alloc] initWithFrame:CGRectMake(16, 38, card.bounds.size.width - 32, 20)];
    stats.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    stats.text = [NSString stringWithFormat:[loc t:@"settings.stats"], (unsigned long)total, (unsigned long)ready, (unsigned long)enabled];
    stats.textColor = accent;
    stats.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightSemibold];
    stats.textAlignment = loc.naturalAlignment;
    [card addSubview:stats];

    UILabel *meta = [[UILabel alloc] initWithFrame:CGRectMake(16, 60, card.bounds.size.width - 32, 18)];
    meta.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    meta.text = [NSString stringWithFormat:@"%@ • %@", [NSString stringWithFormat:[loc t:@"settings.tiktok_ver"], fm.hostAppVersion], MAJOR_TAGLINE];
    meta.textColor = [UIColor colorWithWhite:0.65 alpha:1.0];
    meta.font = [UIFont systemFontOfSize:12.0 weight:UIFontWeightRegular];
    meta.textAlignment = loc.naturalAlignment;
    [card addSubview:meta];

    if (fm.isSafeModeEnabled) {
        UILabel *warn = [[UILabel alloc] initWithFrame:CGRectMake(16, 86, card.bounds.size.width - 32, 24)];
        warn.autoresizingMask = UIViewAutoresizingFlexibleWidth;
        warn.text = [loc t:@"settings.safe_mode_banner"];
        warn.textColor = [UIColor systemOrangeColor];
        warn.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightSemibold];
        warn.textAlignment = loc.naturalAlignment;
        [card addSubview:warn];
    }
    return wrap;
}

- (void)closeTapped {
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)updateSearchResultsForSearchController:(UISearchController *)searchController {
    self.searchQuery = [searchController.searchBar.text ?: @"" stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    [self.tableView reloadData];
}

- (NSArray<MAJORFeatureItem *> *)filteredFeaturesForCategory:(MAJORFeatureCategory)cat {
    NSArray<MAJORFeatureItem *> *items = [[MAJORFeatureManager shared] featuresInCategory:cat];
    if (self.searchQuery.length == 0) return items;
    NSString *q = self.searchQuery.lowercaseString;
    MAJORLocalization *loc = [MAJORLocalization shared];
    NSMutableArray *res = [NSMutableArray array];
    for (MAJORFeatureItem *it in items) {
        NSString *tLoc = [loc featureTitle:it.featureID fallback:it.titleEN].lowercaseString;
        if ([it.titleEN.lowercaseString containsString:q] ||
            [it.descEN.lowercaseString containsString:q] ||
            [tLoc containsString:q] ||
            [it.featureID.lowercaseString containsString:q]) {
            [res addObject:it];
        }
    }
    return res;
}

#pragma mark - Table Data Source

// Section 0: Core Preferences (Language, Accent, Help URL)
// Section 1: Action Tools (Downloader, History, Diagnostics, Backup, Restore, Clear Cache, Reset, About)
// Sections 2..7: 6 Feature Categories
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 8;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    MAJORLocalization *loc = [MAJORLocalization shared];
    if (section == 0) return loc.isArabic ? @"الإعدادات العامة" : @"General";
    if (section == 1) return loc.isArabic ? @"الأدوات السريعة" : @"Tools & Actions";
    return [loc t:[NSString stringWithFormat:@"cat.%ld", (long)(section - 2)]];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) return (self.searchQuery.length == 0) ? 3 : 0;
    if (section == 1) return (self.searchQuery.length == 0) ? 8 : 0;
    return [self filteredFeaturesForCategory:(MAJORFeatureCategory)(section - 2)].count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MAJORLocalization *loc = [MAJORLocalization shared];
    MAJORFeatureManager *fm = [MAJORFeatureManager shared];
    UIColor *accent = MAJORColorForTheme(fm.accentTheme);

    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    cell.backgroundColor = [UIColor colorWithWhite:0.09 alpha:1.0];
    cell.textLabel.textColor = UIColor.whiteColor;
    cell.detailTextLabel.textColor = [UIColor colorWithWhite:0.65 alpha:1.0];
    cell.detailTextLabel.numberOfLines = 2;
    cell.textLabel.textAlignment = loc.naturalAlignment;
    cell.detailTextLabel.textAlignment = loc.naturalAlignment;
    [loc applyDirectionToView:cell.contentView];

    if (indexPath.section == 0) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        if (indexPath.row == 0) {
            cell.textLabel.text = [loc t:@"settings.language"];
            cell.detailTextLabel.text = loc.isArabic ? @"العربية (RTL)" : @"English (Default)";
        } else if (indexPath.row == 1) {
            cell.textLabel.text = [loc t:@"settings.accent"];
            cell.detailTextLabel.text = [loc t:[NSString stringWithFormat:@"accent.%ld", (long)fm.accentTheme]];
        } else {
            cell.textLabel.text = [loc t:@"settings.help_url"];
            cell.detailTextLabel.text = fm.helpURLString;
        }
        return cell;
    }

    if (indexPath.section == 1) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        NSArray<NSString *> *titles = @[
            [loc t:@"tool.downloader"],
            [loc t:@"tool.history"],
            [loc t:@"tool.diagnostics"],
            [loc t:@"tool.backup"],
            [loc t:@"tool.restore"],
            [loc t:@"tool.clear_cache"],
            [loc t:@"settings.reset"],
            [loc t:@"tool.about"]
        ];
        cell.textLabel.text = titles[indexPath.row];
        if (indexPath.row == 0) cell.detailTextLabel.text = [loc t:@"tool.downloader_desc"];
        if (indexPath.row == 1) cell.detailTextLabel.text = [NSString stringWithFormat:@"%lu", (unsigned long)[MAJORDownloader shared].downloadHistory.count];
        if (indexPath.row == 5) {
            unsigned long long bytes = [MAJORDownloader shared].cacheSizeBytes;
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%.2f MB", bytes / 1048576.0];
        }
        if (indexPath.row == 6) cell.textLabel.textColor = [UIColor systemRedColor];
        return cell;
    }

    // Feature toggle rows
    MAJORFeatureItem *item = [self filteredFeaturesForCategory:(MAJORFeatureCategory)(indexPath.section - 2)][indexPath.row];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.textLabel.text = [loc featureTitle:item.featureID fallback:item.titleEN];

    NSString *statusTag = [loc t:@"settings.status.ready"];
    if (item.supportState == MAJORFeatureSupportHookDetected) statusTag = [loc t:@"settings.status.hook_ok"];
    else if (item.supportState == MAJORFeatureSupportHookUnavailable) statusTag = [loc t:@"settings.status.hook_na"];

    NSString *descText = item.descEN;
    if (item.supportState == MAJORFeatureSupportHookUnavailable && item.unavailableReason) {
        descText = item.unavailableReason;
    }
    cell.detailTextLabel.text = [NSString stringWithFormat:@"[%@] %@", statusTag, descText];
    if (item.supportState == MAJORFeatureSupportHookUnavailable) {
        cell.detailTextLabel.textColor = [UIColor systemOrangeColor];
    }

    UISwitch *sw = [[UISwitch alloc] init];
    sw.onTintColor = accent;
    sw.on = [fm isEnabled:item.featureID];
    sw.enabled = (item.supportState != MAJORFeatureSupportHookUnavailable);
    sw.accessibilityIdentifier = item.featureID;
    [sw addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
    cell.accessoryView = sw;
    return cell;
}

- (void)toggleChanged:(UISwitch *)sender {
    if (!sender.accessibilityIdentifier) return;
    [[MAJORFeatureManager shared] setEnabled:sender.on forFeature:sender.accessibilityIdentifier];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    MAJORLocalization *loc = [MAJORLocalization shared];
    MAJORFeatureManager *fm = [MAJORFeatureManager shared];

    if (indexPath.section == 0) {
        if (indexPath.row == 0) {
            UIAlertController *sheet = [UIAlertController alertControllerWithTitle:[loc t:@"settings.language"] message:nil preferredStyle:UIAlertControllerStyleActionSheet];
            [sheet addAction:[UIAlertAction actionWithTitle:@"English" style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
                [MAJORLocalization shared].languageCode = @"en";
                [fm syncPreferencesPlist];
            }]];
            [sheet addAction:[UIAlertAction actionWithTitle:@"العربية" style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
                [MAJORLocalization shared].languageCode = @"ar";
                [fm syncPreferencesPlist];
            }]];
            [sheet addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
            [self presentViewController:sheet animated:YES completion:nil];
        } else if (indexPath.row == 1) {
            UIAlertController *sheet = [UIAlertController alertControllerWithTitle:[loc t:@"settings.accent"] message:nil preferredStyle:UIAlertControllerStyleActionSheet];
            for (NSInteger i = 0; i < 4; i++) {
                NSString *name = [loc t:[NSString stringWithFormat:@"accent.%ld", (long)i]];
                [sheet addAction:[UIAlertAction actionWithTitle:name style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
                    fm.accentTheme = (MAJORAccentTheme)i;
                }]];
            }
            [sheet addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
            [self presentViewController:sheet animated:YES completion:nil];
        } else {
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:[loc t:@"settings.help_url"]
                                                                           message:[loc t:@"settings.help_url_prompt"]
                                                                    preferredStyle:UIAlertControllerStyleAlert];
            [alert addTextFieldWithConfigurationHandler:^(UITextField *tf) {
                tf.text = fm.helpURLString;
                tf.keyboardType = UIKeyboardTypeURL;
            }];
            [alert addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
            [alert addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.save"] style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
                fm.helpURLString = alert.textFields.firstObject.text ?: MAJOR_DEFAULT_HELP_URL;
                [self.tableView reloadData];
            }]];
            [self presentViewController:alert animated:YES completion:nil];
        }
        return;
    }

    if (indexPath.section == 1) {
        switch (indexPath.row) {
            case 0: [self showDownloaderPrompt]; break;
            case 1: [self showHistory]; break;
            case 2: [self showAlert:[loc t:@"tool.diagnostics"] message:[fm diagnosticsReport]]; break;
            case 3: {
                UIPasteboard.generalPasteboard.string = [fm exportSettingsJSON];
                [self showAlert:MAJOR_TWEAK_NAME message:[loc t:@"settings.backup_copied"]];
                break;
            }
            case 4: [self showRestorePrompt]; break;
            case 5: {
                [[MAJORDownloader shared] clearCache];
                [self.tableView reloadData];
                [self showAlert:MAJOR_TWEAK_NAME message:[loc t:@"settings.cache_cleared"]];
                break;
            }
            case 6: {
                UIAlertController *c = [UIAlertController alertControllerWithTitle:[loc t:@"settings.reset"]
                                                                           message:[loc t:@"settings.reset_confirm"]
                                                                    preferredStyle:UIAlertControllerStyleAlert];
                [c addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
                [c addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.reset"] style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
                    [fm resetAllToDefaults];
                    [self showAlert:MAJOR_TWEAK_NAME message:[loc t:@"settings.reset_done"]];
                }]];
                [self presentViewController:c animated:YES completion:nil];
                break;
            }
            case 7: {
                NSString *about = [NSString stringWithFormat:@"%@\nDeveloper: %@\n%@\n\nHelp: %@", MAJOR_FULL_TITLE, MAJOR_AUTHOR, MAJOR_TAGLINE, fm.helpURLString];
                [self showAlert:[loc t:@"tool.about"] message:about];
                break;
            }
        }
    }
}

- (void)showDownloaderPrompt {
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:[loc t:@"tool.downloader"]
                                                                   message:[loc t:@"tool.downloader_prompt"]
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *tf) {
        tf.placeholder = @"https://example.com/video.mp4";
        tf.keyboardType = UIKeyboardTypeURL;
    }];
    [alert addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:[loc t:@"tool.download_btn"] style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
        NSString *raw = alert.textFields.firstObject.text ?: @"";
        NSURL *url = [NSURL URLWithString:[raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]];
        if (!url) return;
        UIAlertController *prog = [UIAlertController alertControllerWithTitle:[loc t:@"tool.downloading"] message:@"0%" preferredStyle:UIAlertControllerStyleAlert];
        [self presentViewController:prog animated:YES completion:nil];
        [[MAJORDownloader shared] downloadMediaFromURL:url preferredName:nil progress:^(float p) {
            prog.message = [NSString stringWithFormat:@"%d%%", (int)(p * 100.0f)];
        } completion:^(NSURL *localURL, NSError *error) {
            [prog dismissViewControllerAnimated:YES completion:^{
                if (error || !localURL) {
                    [self showAlert:MAJOR_TWEAK_NAME message:[NSString stringWithFormat:[loc t:@"tool.download_fail"], error.localizedDescription ?: @"Unknown"]];
                    return;
                }
                if ([[MAJORFeatureManager shared] isEnabled:@"dl_save_photos"]) {
                    [[MAJORDownloader shared] saveFileToPhotosIfSupported:localURL fromPresenter:self completion:^(BOOL saved, NSString *msg) {
                        [self.tableView reloadData];
                        if (saved) [self showAlert:MAJOR_TWEAK_NAME message:msg];
                    }];
                } else {
                    UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[localURL] applicationActivities:nil];
                    [self presentViewController:share animated:YES completion:nil];
                    [self.tableView reloadData];
                }
            }];
        }];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)showHistory {
    MAJORLocalization *loc = [MAJORLocalization shared];
    NSArray *hist = [MAJORDownloader shared].downloadHistory;
    if (hist.count == 0) {
        [self showAlert:[loc t:@"tool.history"] message:[loc t:@"tool.history_empty"]];
        return;
    }
    NSMutableString *msg = [NSMutableString string];
    for (NSDictionary *entry in hist) {
        [msg appendFormat:@"• %@ (%@)\n", entry[@"name"], entry[@"date"]];
    }
    [self showAlert:[loc t:@"tool.history"] message:msg];
}

- (void)showRestorePrompt {
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:[loc t:@"tool.restore"]
                                                                   message:[loc t:@"settings.restore_prompt"]
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *tf) {
        tf.text = UIPasteboard.generalPasteboard.string;
    }];
    [alert addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.save"] style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
        BOOL ok = [[MAJORFeatureManager shared] importSettingsJSON:alert.textFields.firstObject.text ?: @""];
        [self showAlert:MAJOR_TWEAK_NAME message:[loc t:ok ? @"settings.restore_ok" : @"settings.restore_fail"]];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)showAlert:(NSString *)title message:(NSString *)msg {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:title message:msg preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:a animated:YES completion:nil];
}

@end

// ===== MAJORQuickButton.m =====

@interface MAJORPassThroughWindow : UIWindow
@property (nonatomic, weak) UIView *interactiveTarget;
@end

@implementation MAJORPassThroughWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    if (self.interactiveTarget && !self.interactiveTarget.hidden && self.interactiveTarget.alpha > 0.01) {
        CGPoint p = [self.interactiveTarget convertPoint:point fromView:self];
        if ([self.interactiveTarget pointInside:p withEvent:event]) {
            return [self.interactiveTarget hitTest:p withEvent:event];
        }
    }
    return nil; // Pass all other touches directly through to the app
}
@end

@interface MAJOROverlayRootController : UIViewController
@end

@implementation MAJOROverlayRootController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
}
- (BOOL)canBecomeFirstResponder {
    return YES;
}
@end

@interface MAJORQuickButton ()
@property (nonatomic, strong) MAJORPassThroughWindow *overlayWindow;
@end

@implementation MAJORQuickButton

+ (instancetype)shared {
    static MAJORQuickButton *btn;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        btn = [MAJORQuickButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(16.0, 140.0, 48.0, 48.0);
        btn.layer.cornerRadius = 24.0;
        btn.layer.masksToBounds = YES;
        btn.layer.borderWidth = 2.0;
        btn.titleLabel.font = [UIFont systemFontOfSize:21.0 weight:UIFontWeightBlack];
        [btn setTitle:@"M" forState:UIControlStateNormal];
        [btn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        [btn addTarget:btn action:@selector(openSettings) forControlEvents:UIControlEventTouchUpInside];

        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:btn action:@selector(handlePan:)];
        [btn addGestureRecognizer:pan];

        [[NSNotificationCenter defaultCenter] addObserver:btn selector:@selector(refreshAppearance) name:MAJOR_NOTIF_ACCENT_CHANGED object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:btn selector:@selector(refreshAppearance) name:MAJOR_NOTIF_SETTINGS_CHANGED object:nil];
        [btn refreshAppearance];
    });
    return btn;
}

- (void)refreshAppearance {
    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    self.backgroundColor = [UIColor colorWithRed:0.06 green:0.06 blue:0.09 alpha:0.92];
    self.layer.borderColor = accent.CGColor;
    [self setTitleColor:accent forState:UIControlStateNormal];
    BOOL enabled = [[MAJORFeatureManager shared] isEnabled:@"ui_floating_button"];
    self.hidden = !enabled;
    if (self.overlayWindow) {
        self.overlayWindow.hidden = !enabled;
    }
}

- (UIWindowScene *)activeWindowScene {
    if (@available(iOS 13.0, *)) {
        UIWindowScene *fallback = nil;
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:[UIWindowScene class]]) continue;
            UIWindowScene *ws = (UIWindowScene *)scene;
            if (!fallback) fallback = ws;
            if (ws.activationState == UISceneActivationStateForegroundActive ||
                ws.activationState == UISceneActivationStateForegroundInactive) {
                return ws;
            }
        }
        return fallback;
    }
    return nil;
}

- (void)attachToWindowIfNeeded {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!self.overlayWindow) {
            if (@available(iOS 13.0, *)) {
                UIWindowScene *ws = [self activeWindowScene];
                if (ws) {
                    self.overlayWindow = [[MAJORPassThroughWindow alloc] initWithWindowScene:ws];
                }
            }
            if (!self.overlayWindow) {
                self.overlayWindow = [[MAJORPassThroughWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
            }
            self.overlayWindow.backgroundColor = UIColor.clearColor;
            self.overlayWindow.windowLevel = UIWindowLevelAlert + 100.0;
            self.overlayWindow.rootViewController = [[MAJOROverlayRootController alloc] init];
            self.overlayWindow.interactiveTarget = self;
            [self.overlayWindow.rootViewController.view addSubview:self];
            self.overlayWindow.hidden = ![[MAJORFeatureManager shared] isEnabled:@"ui_floating_button"];
        } else {
            if (@available(iOS 13.0, *)) {
                UIWindowScene *ws = [self activeWindowScene];
                if (ws && self.overlayWindow.windowScene != ws) {
                    self.overlayWindow.windowScene = ws;
                }
            }
            if (self.superview != self.overlayWindow.rootViewController.view) {
                [self.overlayWindow.rootViewController.view addSubview:self];
            }
        }
        [self refreshAppearance];
    });
}

- (void)handlePan:(UIPanGestureRecognizer *)pan {
    UIView *superview = self.superview;
    if (!superview) return;
    CGPoint t = [pan translationInView:superview];
    CGPoint next = CGPointMake(self.center.x + t.x, self.center.y + t.y);
    UIEdgeInsets safe = superview.safeAreaInsets;
    next.x = MAX(safe.left + 28.0, MIN(superview.bounds.size.width - safe.right - 28.0, next.x));
    next.y = MAX(safe.top + 28.0, MIN(superview.bounds.size.height - safe.bottom - 28.0, next.y));
    self.center = next;
    [pan setTranslation:CGPointZero inView:superview];
}

- (void)openSettings {
    UIViewController *top = MAJORTopViewController();
    if (!top && self.overlayWindow.rootViewController) {
        top = self.overlayWindow.rootViewController;
    }
    if (top) {
        [MAJORSettingsController presentFrom:top];
    }
}

@end

// ===== MAJORRuntimeHooks.m =====

static BOOL sWelcomePresentedThisLaunch = NO;
static BOOL sStartupToastShown = NO;
static NSInteger sRetryCount = 0;

@implementation UIWindow (MAJORShakeShortcut)
- (void)motionEnded:(UIEventSubtype)motion withEvent:(UIEvent *)event {
    if (motion == UIEventSubtypeMotionShake) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [[MAJORQuickButton shared] attachToWindowIfNeeded];
            [[MAJORQuickButton shared] openSettings];
        });
    }
    [super motionEnded:motion withEvent:event];
}
@end

@implementation MAJORRuntimeHooks

+ (void)bootstrap {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        [MAJORFeatureManager shared];

        NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
        [nc addObserver:self selector:@selector(onAppDidFinishLaunching) name:UIApplicationDidFinishLaunchingNotification object:nil];
        [nc addObserver:self selector:@selector(onAppDidBecomeActive) name:UIApplicationDidBecomeActiveNotification object:nil];

        // Start retry loop directly from constructor so late-loaded dylibs never miss launch!
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self pollUntilReady];
        });
    });
}

+ (void)onAppDidFinishLaunching {
    sRetryCount = 0;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self pollUntilReady];
    });
}

+ (void)onAppDidBecomeActive {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.4 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [[MAJORFeatureManager shared] applySystemLevelFeatures];
        [[MAJORQuickButton shared] attachToWindowIfNeeded];
        if (!sWelcomePresentedThisLaunch && [[MAJORFeatureManager shared] shouldShowWelcomeScreen]) {
            [self handleLaunchPresentation];
        }
    });
}

+ (void)pollUntilReady {
    UIWindow *win = MAJORKeyWindow();
    if (win && win.rootViewController) {
        [[MAJORQuickButton shared] attachToWindowIfNeeded];
        [self showStartupToastOnWindow:win];
        [self handleLaunchPresentation];
        return;
    }
    sRetryCount++;
    if (sRetryCount < 30) { // retry up to 15 seconds (30 * 0.5s)
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self pollUntilReady];
        });
    }
}

+ (void)showStartupToastOnWindow:(UIWindow *)win {
    if (sStartupToastShown || !win) return;
    sStartupToastShown = YES;
    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    UILabel *banner = [[UILabel alloc] init];
    banner.text = @"  TikTok MAJOR v0.1.1 Active  ";
    banner.textColor = UIColor.whiteColor;
    banner.backgroundColor = [UIColor colorWithRed:0.05 green:0.05 blue:0.08 alpha:0.92];
    banner.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightBold];
    banner.textAlignment = NSTextAlignmentCenter;
    banner.layer.cornerRadius = 16.0;
    banner.layer.borderWidth = 1.2;
    banner.layer.borderColor = accent.CGColor;
    banner.layer.masksToBounds = YES;
    banner.alpha = 0.0;
    banner.translatesAutoresizingMaskIntoConstraints = NO;
    [win addSubview:banner];
    [win bringSubviewToFront:banner];

    [NSLayoutConstraint activateConstraints:@[
        [banner.centerXAnchor constraintEqualToAnchor:win.centerXAnchor],
        [banner.topAnchor constraintEqualToAnchor:win.safeAreaLayoutGuide.topAnchor constant:8.0],
        [banner.heightAnchor constraintEqualToConstant:34.0],
    ]];

    [UIView animateWithDuration:0.3 animations:^{
        banner.alpha = 1.0;
    } completion:^(BOOL finished) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:0.4 animations:^{
                banner.alpha = 0.0;
            } completion:^(BOOL done) {
                [banner removeFromSuperview];
            }];
        });
    }];
}

+ (void)handleLaunchPresentation {
    [[MAJORQuickButton shared] attachToWindowIfNeeded];
    MAJORFeatureManager *fm = [MAJORFeatureManager shared];
    if (![fm shouldShowWelcomeScreen] || sWelcomePresentedThisLaunch) return;

    UIViewController *top = MAJORTopViewController();
    if (!top) return;

    sWelcomePresentedThisLaunch = YES;
    MAJORWelcomeController *welcome = [[MAJORWelcomeController alloc] init];
    welcome.modalPresentationStyle = UIModalPresentationFullScreen;
    welcome.onEnter = ^{
        [[MAJORQuickButton shared] attachToWindowIfNeeded];
    };
    [top presentViewController:welcome animated:NO completion:nil];
}

@end

__attribute__((constructor))
static void TikTokMAJOR_Init(void) {
    @autoreleasepool {
        [MAJORRuntimeHooks bootstrap];
    }
}
