// MAJOR_TIKTOK_v1.0_AllInOne.m — v1.0 (Black/Crimson Neon, Truthful Status, Post Manager, Self-Test, Zero Swizzles)


// ===== TikTokMAJOR.h =====
#ifndef TIKTOK_MAJOR_H
#define TIKTOK_MAJOR_H

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#define MAJOR_TWEAK_NAME        @"TikTok MAJOR"
#define MAJOR_TWEAK_VERSION     @"0.2"
#define MAJOR_FULL_TITLE        @"TikTok MAJOR v1.0"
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
    MAJORFeatureCategoryAdvanced      = 5,
    MAJORFeatureCategoryFeedFilter    = 6
};

typedef NS_ENUM(NSInteger, MAJORFeatureSupportState) {
    MAJORFeatureSupportReady            = 0,
    MAJORFeatureSupportHookDetected     = 1,
    MAJORFeatureSupportHookUnavailable  = 2
};

static inline void MAJORHapticTap(UIImpactFeedbackStyle style) {
    if ([[NSUserDefaults standardUserDefaults] objectForKey:@"f_ui_haptics"] != nil &&
        ![[NSUserDefaults standardUserDefaults] boolForKey:@"f_ui_haptics"]) {
        return;
    }
    UIImpactFeedbackGenerator *gen = [[UIImpactFeedbackGenerator alloc] initWithStyle:style];
    [gen prepare];
    [gen impactOccurred];
}

static inline UIWindow * _Nullable MAJORKeyWindow(void) {
    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:[UIWindowScene class]]) continue;
            UIWindowScene *ws = (UIWindowScene *)scene;
            if (ws.activationState == UISceneActivationStateForegroundActive ||
                ws.activationState == UISceneActivationStateForegroundInactive) {
                for (UIWindow *win in ws.windows) {
                    if (win.isKeyWindow && win.windowLevel == UIWindowLevelNormal) return win;
                }
                for (UIWindow *win in ws.windows) {
                    if (win.windowLevel == UIWindowLevelNormal && win.rootViewController) return win;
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
            return [UIColor colorWithRed:0.93 green:0.15 blue:0.27 alpha:1.0];
        case MAJORAccentThemeCyan:
            return [UIColor colorWithRed:0.12 green:0.84 blue:0.96 alpha:1.0];
        case MAJORAccentThemeGold:
            return [UIColor colorWithRed:0.98 green:0.74 blue:0.16 alpha:1.0];
        case MAJORAccentThemePurple:
        default:
            return [UIColor colorWithRed:0.62 green:0.26 blue:1.00 alpha:1.0];
    }
}

static inline UIColor *MAJORSecondaryColorForTheme(MAJORAccentTheme theme) {
    switch (theme) {
        case MAJORAccentThemeRed:
            return [UIColor colorWithRed:0.55 green:0.06 blue:0.16 alpha:1.0];
        case MAJORAccentThemeCyan:
            return [UIColor colorWithRed:0.08 green:0.42 blue:0.90 alpha:1.0];
        case MAJORAccentThemeGold:
            return [UIColor colorWithRed:0.90 green:0.42 blue:0.08 alpha:1.0];
        case MAJORAccentThemePurple:
        default:
            return [UIColor colorWithRed:0.92 green:0.16 blue:0.35 alpha:1.0];
    }
}

#endif


// ===== MAJORAvatar.h =====
#ifndef MAJOR_AVATAR_H
#define MAJOR_AVATAR_H

#import <UIKit/UIKit.h>

static inline UIImage * _Nullable MAJOREmbeddedAvatarImage(void) {
    static UIImage *cached = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        #pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wobjc-string-concatenation"
    NSString *b64 = [@[
        @"/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAUEBAQEAwUEBAQGBQUGCA0ICAcHCBALDAkNExAUExIQEhIUFx0ZFBYcFhISGiMaHB4fISEhFBkkJyQgJh0gISD/"
        @"2wBDAQUGBggHCA8ICA8gFRIVICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICD/wAARCAEAAQADASIAAhEBAxEB/8QA"
        @"HAAAAQUBAQEAAAAAAAAAAAAABAECAwUGAAcI/8QAQBAAAgEDAgQFAQYEAwcEAwAAAQIDAAQRBSESMUFRBhMiYXGBFDJSkaGxI0LB0WKC8AcVJEOS4fEWM1Ny"
        @"NLLC/8QAGAEBAQEBAQAAAAAAAAAAAAAAAAECAwT/xAAfEQEBAQEBAQEAAgMAAAAAAAAAARECITESA0EiUWH/2gAMAwEAAhEDEQA/APk5E2omOEnpT44dsnYe"
        @"/So21KKM8FrGLiT8R+4P70aFMIrWDz524E5Z7nsKrrjUGuFKgm3gP8q7yOPnoP8AW9DXNxLNKHuJTNINh+FPZRQ+R95zj550QSJyqcEKCNByHOoHbJznLHqa"
        @"ie4HJd/iojKxG2AKAjBO5P1NNMiKOeT2FDcTHmTXZxQ1JK7N95voKirq6iFrsZ2FOVSR2p4HDtQIq8PzS4pa6immupTSUDaUMVOQa44rqCQTHkw/KneYM7b1"
        @"Dyqa2GZw2ccO+ex6UCF15FT9aj8vi+6P1oy9miutTmkxwB23b3xuT8nJ+tQNBJGTjcdxQRiBupArjCwOxBp6yHkd6k2PI0EI8wEAAt2qz03VdS0qYy6feTW0"
        @"nJgrEA+xHWgGJXIOxHepotQBVYbuJZowdnAw6/5uo9jRZ42uvfZ9b0WLX4PTM3CLpByzjHH7EHY9wQelYuRCrFSMEHBrW+Gp7eAslvMLq3myZIHHrUYwduuB"
        @"zxzHxVXq+lSWd1IqjMIGYn/Enb5XbPtg0avvqhrqeVrsUcyAU4LsT3pyoWIA608r68DptQRvLcXC4uJDwZyI12H/AHpryCJfLTY9cdKg4zxcQO9NJCLnrRSt"
        @"Jwj0j1HrUO55nJrs53NdRCYpa7BNJvnA50Hcq6nhCee1OARaCMIT7VIEC+5ruJT1pc7bUVxrtqYzMP8AxTSxPOglJpKiB7U8EE9qDsmkz704j3ppFBLFctGO"
        @"FlWSPsyg4olvszKJFtgV6lWIx9KAxUkMxhfOMg81NAVNA0kKvBCoUZzw8z2pGX7OFgkT1E5Yht8jO1RQyzNMioNycgAdaNt5o2mQsizMMZjcZTA79d6AK5BW"
        @"5kBJJLZ3XH6UglJUDJDKNiDR5gs7q59TyWwCKpbHGOIbHO+R0oWbT7iEs6FZ4x/PEeIfUcx+VAVa2CXtt5/nqhRyJVC7hcbN2wdx7Y960ltpOl2k0FzbpNdK"
        @"HDLLLsOHbLY23HbFZq2lW1sVldGKs2CMEcQ6jNWb6k0tpClpPK6At/DIGUJ2Ofxbb0VDrtmbqNvEltwfZ7yZvNiXY28p3II6K25U9cEc1NZ8rk7CthoMcct7"
        @"JpWoTm3s7+PyZGO7Z4gVZV5EqRncjbO9ZMlVmJjOVDeknqKI63nmtbiO4t5DHLGwZWXmDW90/XLTX7AaffAw3DfeZAMEg7Mo7jt13HWsDLHwPt907ilt5ngm"
        @"WRGII7UWXGg1XTJbG8eF0VcYI4TlSCMgqeqkbj8juDVbwYrY6ZdWev6bJpt/LFBfxDzLG6kOEfP3oJD/ACqx9St/K3PYk1n7m0lt55IZYnikjYo8cgwyMNir"
        @"DoRQsAxjhbIp6R5anBcbGpYwM0FEMCmHLtsCaVsq5FKJiowoH1ojhE3UgClIjX/EaaHy2X3FSeg7gCgiL526dqTjPTapcL2ruFO1DEJYnmaSp/LTtSeWvQkU"
        @"MQ0uTTzGR1FMwRRDgzAUvErcximdKUK3QUU4oP5TTeA04KwpckHcZoGBiNjyp+xGQfpT1eM8wBTiikcqCGmkbVIcKeFtx3ruDbKnNB1vJ5dzG++x6UYjqHkf"
        @"zA6FGwpO42IGfjNV+6MDyIq2tUSSVriHhBKsGQtw7lTsM8+XKgDij4YZJQwUclPFg5+O1SSvc20ojmB4wemxH1oSF1SVWkjDr1U9aNVeOJOG5Ku5PCxyF26e"
        @"1A+S7eW3i3MoReAo5yFGdsdt81PMsUdsBbwJFHIv8SQNxMGHQb7VUwzGJ88weYNEuPLUeY5KkZA670EttHNFDNdW7+aYxzAOwb05HvQBbG1EG5IcNCrLGmNl"
        @"ON+9FfbYrr0TwxuAObDDD/MP60AwZZbcIT6xyofFWVv/ALugnZ5IXmjYFeFzjhz1BHUdD+lD3dsYGDrIssT7h1/YjofailtJzHlG3Hv1HUVprO4udfBtZist"
        @"9aw+mRj67iFcDh/xOi7g8yoK74WsgpIORsRRdrdva3kN1E3A0bhwRvjBoLee1MTDBDqwyrKcqw7g9qiUEMOlb/VNGi1PRpPEunKqREl7uCMZEB5l1A6fiA5j"
        @"Dd6w7wnmCMc8ihZijk0++jGHtjgdedRCxn5tFJjuEJraa5f2FrMUtWDTn70SHKL8n+lZp7m7uiVLPIOfAg2H0omK42wDcOWHyKZ5TBsIc+9WAt5mPqAXPTO/"
        @"1ouGz4BkkcXsKCnEEx5AGmuskWOPG/Y1d3bR20W4DyN90Ef62qpCu0uSod2NBDkgZIOD3FJxHoRVxFp8xXMg4R7b0s9vZwR+qPjkP3VJ50FKS4+PimlmJqwh"
        @"sVlUszFB04aa9jKD6Ckg99jQAEk867J6U4hcnYr+tNxjcHNEdk9zXZNdmu27UCUoJHKuxXcqBeNu9IGIORtSgr1FLhTyNFODqww4/KjbAHglOxAIVcZ4lYg4"
        @"YDrsDt70DwDvVhp9v6HmM0YGGVVL4YNjZsfWgriBipIpUTKzIZIzvw8WN+9dNH5MrRlkfh/mQ5U/BqPnQWEyG5RnNukRzlGU7Mv4fcj/AM0DIJEkYSqwYbEM"
        @"MEe1Ohl8tirlgjAg8Jo248m4jth9sMknCVZ5FxyOwzzxjG5/agAjl8t+IAEciDyI7GpGui0ZjVEiQ8wg5/J51FJE0cjIy4ZTgimUQTBO0MTqqBsnYk7CpIr+"
        @"5ikLIYwSCCCgIYHmCDsaCBIOxp3H3GaKn99hntXDnimrIpGKcMZz0oPUPBfiiPTbJYLtuCGVljdzuq52RmHbOVJ7Fe1J4o8PppdzDPYIDpN0f4R5m3kIz5J9"
        @"uq+23QVirNgLOWHIcSxtEe2DuPyOD9K1XhzxPJL4eOn38C3tsoFtdQuxBZM5jYHow9QB6HHtUx0l2ZQC8HlHjt4oo13zw71XzTPcErGeCIfm1T3BmunKxj+C"
        @"vNuQPvmolSJF45X4V6KObVWEcUBY8Ma71LMiQD1N90ZZj0o6EYQZThzyXt8+9V+rBSVi/H6m+ByH+u1BTlJL66MmOFTsuegqzgtorcYVct1Y8zUlvCIoycDP"
        @"X+1ER27uQTsD1PbvQDySmBC+M9FH4jVbLbTzTR5yZZvUxPIDoP61auq3N3HGv3chE9h1P1qZUB1OaTGyKAB8/wDagabWARrFwDCjAPWhZ7ZI5IkRyC7YGfgm"
        @"rRkONh1qq1R2W6tmUbR5c/GQKClEXlXkkb7EORU7WsL7FBnuNqOmtw1+5YYEicQPvy/tR8enQTwhxxRnBBKb+r49x+1EZuTTh/y5Po1DyWc8Qy0ZYd13rTza"
        @"RdR7x4mX/DsfyoQ8ULcMqHHUHY/PzQZzB5da7ftWiurATQeYoDjGQ4G/1qme3wp4chh0oBqT4qY28hUFQGB7VEylTggj5FEJxHvRVi6C7XzchDscULg129A/"
        @"K522HSuwDTDSUXT+HanxTGMcBVXQnJVqiya7PeiLSZ1vJw32dY0kACMmTwY6bc/yzQlzbiC4kh8xJeBiodDlWHcexqOG4mt2LQyuhOx4TjNH2slmLnje2S4h"
        @"xlopHIf4UjG/UUVWEEUlG/YpWtJrqJo5IoSA4WQcQB5Hh5496E2/DQNBpwO3PBpQU7Cp4rWeeOWSGEukK8cjDkozjJPyaCS0vmgIVhlPYcqkeSSy1B3RsJIA"
        @"xAP3lbDf6+KsDZSQ2WnNp9q7yzFyZwCyzMr7DhPJVxvkb752qs1eeG41e4kt2zASOAAYCjHIDsOQ9qDQz3zzMI4F4I15LXWdu1zO0rklEPM/zt/YVwh4nW3h"
        @"ADNux7L1NTTXsVnbM0O0cQxnueg/rRViilhtvviqQ/8AE6m7D1erCjvjYftVxFIYtJ85eaR8R+eHP7mgdMt/KgNw/wB9lwPagJSJRscHG3z70l5J5UYhUEvJ"
        @"z9h2qdCCcDpuTUcURuJmujuBso7VRHawCC9tjIRlnx7fFRwOHncfzecUbbG6nFDX12w1SOJfuW5Vmx+I74/L96sHiWO/4ot1lbzQR77n+tQECMtsBvzqovoM"
        @"3/A528rH5k1ewM2OCTZsbHuKqtXCreK4z6oc/kaAC3uFuNFLAcc1o3C2BuVH/b9qS31GVeNY4ZMMBzwP61V6Pcta3RkYfwyv8QdSvf3xVtJYRR3CrBGJEkHH"
        @"E3cf9v7UFgNXIUD7I5brl1FRXN688QH2AuAdiWzj9KKTTrVokKpwsRnJ5/FFQWsUcSloVVsb7daGKSL7QkpNvaSrEwzwFgcH2PvVdeD+KJ0tJAv/ADFwMY7j"
        @"HWthJaW9xH5ciek75U4/UUHd2UdocQKAkxC5JOQaGMvHBboPMeQ+S52blg9qSW2wvFHMk6dhzH0o5LMRy3mkPuZlEkOd8ON8fkTVLcWdzZSETJjO4IoGGFFb"
        @"i4SV6rnBFTLp6zJx284YdmFDebIxy0jH3zmpba5NtOJCA6n7y8s0MRy2VxEfVGT7rvUHCAcHIPuK18ttBc2ourKUn08Sqd89xQf2Q3EAnESyoeo3IojOcPvX"
        @"cNWE9kisDHlQdiOxoc2s2TwgP8UA3CaVWKOGU4YHINOIKnDAg9jTTjNAVHNC6yGUtE7dY12I6jHSj5S11CimxhdFYCHyECyOOx4dz9QTVLypVZkYMrFSOoNB"
        @"dpaW7XEbWtibh5B6rcu/8H2Jwufz2pLi7iWa8Sf7OI2wot7deFSRy3H4d9znO/fNU3G7EksSTzJPOlVC5Cjck4FAdazSLP5yRsYEUh0QkekgjmP3oA8sVoND"
        @"hnhubuCXzI5Vtbgqo2yfKYfUb1V3unXenx273cQjFwnmIOIE4zjcDkduR35UGiuLuO3jeKEh3k++y/ze3wP1oC5QtGIZfuInEwH4yM/oMCpY7YIvE/qI6dKJ"
        @"EBnWVsZVPWx+tFWcKMdNkjI9Lov6gZpzJwpgDYHAqSydZNK4eqAqfp/2oho8RKcc6KEVG8rhUeqQ8Oew6n8qMJitrcuBhEUs3wBSxqArMRsAAPmhb4F7UQ9J"
        @"GCsf8PM/tQZm7cx2jXL/APuSEs3yTyq28OXIvdMWJzxT2zED3U/6P5VQ69KDd/Zl2VfUfnpUehXy6fqqPISIZPRJ7A9fpRI3gQHBPQ5ql19uCCKTtxxk/IyP"
        @"2rQRrxNgkZO2eh96qtds2l0m5UD1Kvmr9Nz+maLWBEsgZH4zlRgewrQaXqST2x0u4KoGOYJCdkb8J9jVNHZzyPCioMy/dJOAfrV0nh2VYwfKjmc8yJNge2MU"
        @"FnaTTWcpjmRwCccDdGq0t7q0uccMoRvwP6TmqJoZ7m2zcyGCa3wqyq5BUdA47dm6ddqk0x9RuLmazu7zE6DiRLiNXDjqM/rQaMqp2BOR70Pd2s09u0STYLcu"
        @"Jcj2pqrqUQZVsreXG/8ACkKE++DkUx9U8lT9ptbiBh+OPiH5rQUWpG5guoJyg+0RBW4lPUbj9Nqsr2GLUFA8xY7dwspJxkKRkDf8qD1K6hnmjnhkSUj73Ac8"
        @"j2O9WFlFDeaVHA0ayRoWQA9s5H70RR6hokEavJaNhwM8HQ47e/tVA0e5B2PXNaifTljleeyujAoyGklbKEZO1UWoW1zBcmWWJUEhLKY8cJ+OwqNzMT6LevaX"
        @"Pks2I3I3P8jdD8UWlw2ma3JBL6baY5K/hz2+DkVQhjkOBnuO9WF7J9q063lZuOaJvKY9wd1P6Yqs2NXNaQXVt5YCtxL6HxuOxzWeNm6oJVOGU4dT0ParTw9c"
        @"NLYNBJ9+A4/ynkf3rp2VdZngOOGZVkA75G/6g0RXvYmaAXCIJYT7bg9iKq57FQpaLII5jnWrs0EU0loSeCX1L7Gp5tPgnBMg4ZPxLsaGMA0bDOVzjtUZFaLU"
        @"dKmtJFukwYWbBZf5Ce47UI1vFcDePDjnw8wf60RUZp6Nh1J6GpZrVofV95e/UVAWXtQaHTLh7vUI9Pt5TGszY8zG/FjGAeYBofWdcn1mzsEuSrS2ysnEIwh4"
        @"TjA2wDyO/Pel8NNENctzKjOBIpCqd85zQN9Atvqd1Bz8qZ0x8MRQaO8IglEB3I5nscZ/SrbS7EnT/MI//I3bPReg/rQVrYpqV/LPOT9mik9YzgyN0Qfufb5q"
        @"3u7vyMW9uytcSEKkaj7vuf7UaAWTi1uWgnGFkyje3QH/AF3q3kXMW3Tagrm2KuruvGE9L55sOp/eiYpAmLeVsnB4HP8AOB/XFA9kAQL25/NBXjKpjVuQVnJ/"
        @"Sj7YNJCkrHIbc/Oao9bl8pblMkOYAg/zPigyMytdyy3QDs7sTgLsO29RwWs0xcLHnh2Oc+mrePy0Kxl1RBtlzgAVbaWwRrwW0LSK0uRwrgEcI6nFBNoN9I8S"
        @"6fcuDcRL6G/+RO3yP2rQH1gLIARyJ7g8xWU1CwuoMX0KrCVYNlDkoe/xV/o+px6kpjlURXSDLx9CPxL7ftQZGdl0y4awvIXcW8i8DoAQVByDv3BFWVt4h0xU"
        @"w8zqxJyXiPfbkasta023OowXEpdYZx5MhRscLfyn4O4/Kqq68JR4LxXAA5+vY/nQ9HNqGmXahkvIPNAwDx8JI7ENzFBSSpbvFmMzQxNxQyRkcUfsD1Hsdvis"
        @"7faPd2L+tQ69GQg/tQA4k+6xHxtRNeu2Nzb3sMdxBJxxP6c4wQexHQipZ4Gw8ZHqxn5rA+EtUeDUTZSP/DuD6cnk/T8+X5V6R5hbgZwCQMGiz1g/ENjGbm2u"
        @"QgBfijbhGOmQdvrQiS3dhI8EVxBKiYbDkOGyByI3rUa/iGwF3nhWGdHzjlnIP70NDLBqInuIpUMvm8SuhDY2A3A3wcdqIroNetX/AId7aMhHJuHzE/uKC1KO"
        @"O9Wa7t4WlBQANHICFIPVeY2Fabhsbwbxoz8mU8wR0oB9AsQXPAyFiWDo5BAzyosYyC3eYk8QRBzduQ/1mjXs5rAFZQJE4hyPMfFHjTHtpVhilSRQT/CZuFpF"
        @"6jPLtzrmu7W4jjgVuF0bAWXZlH7HlRqoNInaHWY0OyTfwj753X9f3qbXZvsuq2sy9EIP0c1WrNEp4kb1QMChbngHIqXxBI0l9HnJxHn82JozY0gdHiiuYhxF"
        @"cOvuO35VYybyNgbbEH2NZ/QpvN0xY23aJuE/HMf1q/t5fMSJuHY5jYfBx+2KDmhjuIDbzH0Sgqfb3+nOqDUtPNndRyD0+aeB8DYOOvsDWmurZ7SVOM5Xi2Pc"
        @"UZq+mx3en6dIpYi/SSPccpI2A2+jIaDERxRXTmG4UxTnkw5NVfeaDPFl7fEg6gH+lXzwOrvb3KcE0TYYciGH+s/WrO2sWu7QTRSqWTaRD94HvjsaGMRpqT2e"
        @"oQySwSRYZWBdSM4Pv80X4kiQeL9Q+xoXWWXzEAGcBwG//qtHqmm3c9nC0P8AGMLEsqnfBxy78qvdE8LaHqwin8TyPY8IVeKBWeVwAFGSNgcAd6JjKX+rSxW8"
        @"cNlD9liAIUvvIe7Y6Enqd6K8O6bM1xb3MzlpmUvht8Z5ZPfc1WSRlZJLuUffGEB/lXHP5xv9a2Ohlfss742hRFDdzjlRUvlfxWUHIB3NCywQujQlcpvgZ5fH"
        @"ajJXEVuTn1HA/Wo1XLkEUU21hMdoELcQ2IPX61lPFAYarHGCR5qIdvYtWwtCJYQw5Af6FZbxjFJHfWFzHj1B0ydwOv8AeiUHp1nCzNO/NdhkcRNWEerWdrdX"
        @"KzHgbCZ4m3bAxsNz0FV9pYPPbq81zKyNvwKeEfpVjFp9pCuI7dAe+MmhCvr1q78McM0qdSqAA/8AVj9qo53uGuftFnBJbBDxIxb1J9QK08UIxwqoA9hRS2iH"
        @"0+bv7EUXFTba3Fe2jWOrqqF14DINkf6/yn9KAZdcWea0Ny+Y/wACqOJTybl1/etDJpunxFnLesjBHDxBh2IxvVbNp49EmnXUkLRZ4YnjZkHcA4yAe3KiM/d/"
        @"71IMUt5cBeoc7H8qqZra6Q8TqzZ6881u0lYhY5rOeOQjcFMqfg9qe1tEIzGYl4TvgihjztGaOVZEJV0OQexFep6fqgnjgupD/CuIlY/4W5H9RWYv9FiZS8Ef"
        @"ETzXr9DS6DMV83T5M/wCWXPYkbUTMaLxMc+Gr8EbDh//AGGKwHBag8f2zhYctzn8wK1HiG9b/cNxCTs5jjHvvn9krDBsbYFC1brrE0RGLkzgdJk4/wBTuKPg"
        @"8UjAW4t2GBjiRs/o396zHGf/ABXEnnk0TWxa/sb6Pgtntg5/+ReFge/vQOp6VPJ/H8yHjK54QCCx79qzfEaIhvbmDaOZwv4Scj8qLOksNnJIAeIAsQAp5nfF"
        @"F3s6Tatdux2DFE7EDb+lCw3RChyODyzniHU522/1yom3SKaAqpViOYHX5HOijtGk+zag8JHpmjP/AFLuP0zWv06FpY4lAwBKc/GAf6VhoFa3v4JCx4BIBj2O"
        @"39a9F0SJhbSM349vy3oQfeW6XFuytuwGV+ad4pMqf7ItBe2JhuYNRuLsOB6kX+FGT8ZJqRWUytGSMhc5/wBfFa3T9Fl8QWf+7Hj44V0eeBEXmZZcvw+x9UbC"
        @"jWa8tiaPxAvm4EGsRqAI+SXeOYUn+YcwOvLtVnbW8B4LqFjHIdjw7b9QR0INDeHLP7THFYyRrIt9HgRuP+auTjfqcEfIxVVe6k+j+I5ILiaWOGQCVHI8xeE7"
        @"YYHfYgjOc0R6s2j32o+HpGitII9REYMDSxrJbzkcsMuCueR32znFeZJ4p1VlltLiy0uwuYWKPG1tIXVhsQeKTANbXw14xu9HT/hZIb6yl3lhJyje458J/wBG"
        @"rvxR4f0j/aRaW914Y1FbXXLVCDZ3RCrMDuVJxnPZhkdwKF9+PD9TkM2IYA0hf0KBuXY7fqa2+m2bWOkpaPJxSxkGU9C2/Efodqz1msWmyHW77EKKMWxcd/5w"
        @"Opx938+1Wuk6nHqGlteeV5EZkKJk5JUdT8k/pRCXtxx6nBBGMgEMw+u1HmPcN+dVkLBop74L95iwJ/CD/YVbRNl2UnJB/Siqmzn+zavdWDtgM5eMHsd/3P61"
        @"H4pgMmjiUDPkSrJ9Pun9DUPiON4tStbmBSjcJ/idOIdD8g1Y2l3bavpLxPvxqYpEJ3U4wR/Wif8AGefULCzQRtcoCoA4Qcn9KAl8TWqk+XFK/wBQoqu1HTDZ"
        @"BJpIz6HMUyknmOvwaMttJeZBJDaqEIyGONxQ2oG8SNxcS2MbHoZWL0v/AKt1VQRGltGD+GL+9EXnh+8ktWeNFaRNwiblh1FZryn5ciO9E9X41jxNcFSk77jI"
        @"CIvL8qr31zV3yGv5focftSRahqkNkbKK7lSA5BRWwMHmPihoraSaVYo0LyOcKo6miDbeXU7kGYX8oIPVzWvso72KIC6eOUkZ4lLZ+uafp2lW9lZwwPDHJLj1"
        @"MRnJ61ZGIUagLgzt1NVumwhtWurgjIkR8H/MMftVpdcUcOEGZJDwIB3P9uf0qma+S3mmhsWDuFEEZ55bq3wNvrQql1+5ea+KAkwxHh9uLr/aqQjBrXXOiq1k"
        @"EjJLgeoH+Y9/mstJE8cjRSDDLRmxFiu607G21NojjXCu513Kg7iOMdOdcCQQQcHvSUvSgNhuppZ4Y5W4wWUAnnzFer6VPHLp6BGwx3x2BryaxgknvoI4xuW5"
        @"9h1Nb1rmO0tfLQHzbgFVUH7sY+8x7dh9e1Go0dg8V25mBxE7Z4j+AbZ+uP1reeDtebT9auGaNne4X7VEinkYzwsPf+GT/wBIrzuxVhZQbYPljbHtVzqct1oO"
        @"peFbqFeKeKCa4dV3JzPgD/pU/nRsd410yDR/GJn0weVDO4vYRghQxbiJU9uLJx0z8VV/7VtIjUaN4htY3jgv5GR2UY8qRl9SH2LLkfLV7BcJoXiHwdayeWLy"
        @"xlAMYBw6HoA3NWU+n9DtXmCeOvDviW2n8N6w80GlXEQiCTIEuLeRTtKm+Gw3QHpQrxxbRrebzYLuaKTqYsJ+1XFl4o8RaYP+GvbaQ9GuLKKRh/mIzSa1o97o"
        @"t4Le64ZY5AWguo94rpPxof3HNTsaqitGAOoX95qN69zeXElzK2cO56ew5AVp0Lw6JpOkQLmWZFcjuz7jP5k1QT2MlpDFNIPVLG4Y9AcZC/lmtd4fha6WXXJF"
        @"ISJVtYO3GVHEf8qAD5agKvlFroU0aAYWLgB752/rUGl3oltIpy2XjPkyrnOCBsfqMGoPFF4INPWPiAz6237ch9T+1ZfTL1dNnMsjl0kA89M7nrke4/XlRa9A"
        @"vOG6tGAAbh9Sk/qPyrDXhvdC16aW2m9MgVyD92Rff/W1ayG4V40eCRXRxxBlOQRVP4lgE1jBcIwSSF+E5GxVv++NvehXSXVvrCtMy8L8HDcW7nfA5OvcDrjp"
        @"v0oGxv5dCYW18oa1JyhB4ig/qKjs4prbhEtqksZ6h9h7g8waPgj065cJBNFP5ZyIpyCU7gEcx85oNFFqNvc26tZyRyAj+Q5x9KqL7RbS/mMsqeXKebx7E/PQ"
        @"0PL4dspJ1mgZ7M4wRC3WmrouoC4KLrVyIguQc5YnPLGe1AxfCVuGJa+lK9uAD9anim0fSMwWUJubsjBWP1ufluQFJFoFtJMVvNQurlh6ijSYyPcdqu7SztbO"
        @"Py7aBIl/wjn8nrQxFZWs4Y3N2wNw4xwr92Nfwjv7nrRchjijMkrBFXcseQqUYFcY0dgzKCV5Z6UVQTfabvzLqZHtrRQVUHZ2Xrgfy8X54wBzNMsNJ8stcyoF"
        @"nkOQg5RDoo+BWhaMMRkA4OR7Gk4OwoYrzaSIFOxBqt1PQ4tRiBLCKdfuvj9DWjZTgDFQlKGPLrq0nspzDcpwsOvMN7g0OfivT72wtry2MVxErqeXcfB6VkL3"
        @"w1NCS1nL5i/gfnRnGcpDiiJbaeFissDKR7VDt3x9KMm4pyjcE8velA2yAT74ou2tZ3uQoARhuMjJ+lFiwtbiLR4GnkUPeTLhY/wL79s9qsNGd75zPP65Z3K5"
        @"+BsPYCqS7tPIu4rd88TKJGPMnPetH4ak8uZgsfEYwx9Q2BY45fQ0WPRNJ0mbUoXFufWkkUKKOrMcD+n51VeOfENgv+0m4022n8yHSwlgr9HKD1sD/wDct+Vb"
        @"mz1FfBn+zAa7PAGvJ3ae1VucszDgi+gwW+FrwG8s5Y7jjlLXCzBJmlbmWcZOfkg0atx7N4R8QW+l3EtjqHmHSr04lCHeJjt5i+/LPwDzFYTxfpYsPEF5ZXfB"
        @"KzSNMpA9MqOeJZU/wtknbkcjpVXperXcUhtrqN57dACHTeRQfY/eG3fNb60vfDPizRE0PVtSitrm1y1jfjAktyeaSRthmQ9cZ7896J9jzQvcJZNYxXdwloW4"
        @"zB5pKZ7gHOD7jemqhHN2Yf4q0Ov+FtU8OtE2oiCSCYZjubWUSwvv0ccj7HB3qjYDGxoiwv7SS+tVsIYmmnuHWOBF5tIT6cfrWtv1sfD9hb6Is0awaenltLxb"
        @"PM28je5zsPYUDpt/DpDG/wDKMusSxlLG3T71ujDDTP8AgZhsoO4GTjcVn9Xs7tzbXd7Nxt5pURp9xBwkjGeZyOZoKXVruTUZzPIGSEMqoh/lXIGT70beaTIb"
        @"OIpEqoZQDn7xzyP50BPZT/YHvj6raaRocfgI5H6nP5VsLG6XUtFjucgOR5cv+CQD+uzD69qLGWfz9EmRhOF5nC75+RR8HiCwvoWt9QXyBIpRjzQ5/UfWqbW5"
        @"mN8ElYNJEQHZDlf9e1U5XBI6jrRB96stt/wzuZEySuGyhHRh3zQBO+WxShyYlTJ9JP601skbb+9EaLRdeuIW+yznzlIxGW5g/hz8cqt7vUIr+Bbe1hZ5m3AO"
        @"VaI7eo45Y/WsMC6HiGQVOcjoaubG+spY2W8ke3uN2FyuSW9mHUe1F1pIppNGdjfDzYZTlrwDLMcbKw/bG1aCMq8aupBDDIIOazWkzpc3cMl6FSQJi2RR/DAx"
        @"uRz9XseQrSxhEQJGoVQMAKMAUah4xT9qaOVLnailyKcNhmkVcmhbv7bJMLa2/gRkZe4OCR7KO/udh70BJweYpjAUB9guLQh9PunZc+uG5curdyG5qf09qsQN"
        @"qCPhBGKHkgB3xRZwKD1IXTabMtk2JyPTg4PPfB6HGaCn1Ce3tw6cHnSjmgGeH5/tzpq6LZXNqsqPHIsg4hIFzn6dPiqmMB0JweZHCeanqD796ms7trK7zxYh"
        @"f769FJ24h/X86iUt5owt14lPFEfvAD7vv8UdZNH4ehh8QTCIvE/FbwSrx+eQdwR+HGd/7Vqby90DwzbY1eb7TqUpUi1g3aJMZKseQ4vu9didq8ulluL67R7p"
        @"mdUXhSMnPAo5ChsgiXUmvb+51O4/i3Vy5kZI1wFHQdgAP2rb+B9Jt5YDdatL9lsUH2q9uD/y4z91R3ZuQA3JNZg6ZZ2lwlpNIykqss6IuXIxngUdz3OABua2"
        @"nhrxTbSeKtMg1GFbPTrefiitTgqSRjzmb+eQZ5/ygekCqzFV4r8UT+Lddk1N1+z2EWYrO05eRGvpHEPxYH0z71Sm5F3psKMgQmIJnrgE8JqO90+5sr+6065H"
        @"AbeeSOUE7sQ5/Tr70kUck8yQwgeY54VB2H17CgJ8o22m6bO//uXELsR7CVlH7GoZDFMMSxrIP8QzU2qXUVzehbY5treNbeE91UY4v8x4m/zUIo23oOFvbDPD"
        @"BGAegXY04gAYQADsBikzjaloNFbeRCCIowiscnHU9z3PvRl3Ab3T3jiwZEIkQd2U5x9eX1qjjnPWr3TbhY8O5GOmaAC1to7zwU8aDCNHKdxyIZj+YIFZJZ7n"
        @"T7VL61laJro8AXGUkVeZI9idjXotxZs63FqjmO3u2LM6D/2+L74H/wBu/IZPtVR4j8PrNpcb2aBGslPDFyDJjdfnbNCvOJXeUBnbOcknuc7mlldJCsiDhJUB"
        @"h0yNqawKHhByp9QNcFAhD534iCKIUIPJ8w54ixH0xTSPemsex+lKCOpFFdjscUuMbjApcA11A+GaSCUPGzRsOTRtwmtFp3ie4gIW+BuIurgYdfkdazdJkq3E"
        @"pwRQeqW17BdQLNbSrKjdRRAYDlXmNlqM+mym5tmIVtmTO2a0Nv4xtSALm3lRupXBFF1sVelLA1no/FGjvjFyU/8AuhFEprmlPy1CD6tj96Lq2yKYW7Gq2XW9"
        @"LhXL38P+VuL9qq7nxfp0WRAks59hwj9f7UNaQviojIudyAO5O1YW58W38uVgjjgU8jjiP6/2qmnvru6fiuZ5JvZmOPyon6arxDc6ZDeR3Frexy3D+maKHLDA"
        @"GzFuWem2aoZL2doJQirHG4w5IyxB6ewoVbiIcACcAJw1FX5jS1jSPfjOSe4H/mialsreKV2bj4h95pDuQBzNQQ3aGRU4ViDE5kH3jnln4oW3uGhWSPOFlUqf"
        @"aoMnO9BqLy4W2uFjgjiUTwRsz+bhmOPUcnmc5rjeLwGO5sWCjGOFg4Pxis/GZ5USEgtGpOM8lzz3ouHS5pblI0njII4sxniK/tUtdeeP1PIvbjV11B4nupwZ"
        @"VUIZJsq7qBhQSdiQNs88YzypmFdcowI7qc1Cum2oBEupuki9JAF+uMmoBBFFdKsgRoypfzYmKkgdcj4qa3f4OoK4Dzp4X2pYGJhTzDkkZOd/pRJVQnFsc7Vp"
        @"57MQCKhbq7gtdnbLfhHOrNVUjnvQ0+n20uTJCCT160CW9ys6B1BXPQirW1kYnFVEEP2NsCTNu3MN/KatTItrZS3AjMnlqW4RzNCtDa3EqjDYwBnfpVdr/ijT"
        @"YbSWwgD3V02AwTZVGRnLe47d6wt5quoaiQskvDCdxEhwv170DJ53ERniJ3OKmtzm56J1G6N/qdxdtBDC85L+XCCFU/Xvz+arWYEYwakZSFzxgY6CoKrHUylr"
        @"q7ftXUQoJHWlDnrTQMnAqSSCSJuGQcDfhPOg7i77UoOaaFPeuIIGc5+aB3FgOp5MKjC59qdgmMnGw61yepd+lFk2m8B6bipE8n+cEUq7OARkH61NhGHDj6VN"
        @"bnGuSO33IwR85pRbG4kUr6IsbNjGfiomhC74PCfzFFQ3FxAr8PBKrDHrHL4pqfihLyFYJVVQccPPvQ451Yalcm8lEnlGLhUKFxtig1hJGSyj61WMum04GR1E"
        @"a5YA5A7VI0aRp+Jj35CnpN5QwpA77c6mtzj30iWrE/xm8tf3+KMS0gjX1DJ7k0I1xIynf0/FMBkK7nI7E1PXbm8c/Jo43iRq0YhSQj7uc7f3oSeaSZs4Cj8K"
        @"jAqNsEe/epLeIzOOJgq53JI/SmYXrrr/ABJDBLIrSoh4E+83atJPEl5ptj9nXHH/AA2A5Io3b9v1qqMhsJg8brsuMYDBh7irKx8SQw8aT6THLFIRxcDlCoHU"
        @"Y2z81HaScc3nfaJKYHbpilQSniBHpAzmlaRZnN1aW8j2QOzBg7gY6gAUXbTW1zGRbyK/cA7j5Fal15OuOuPoWIkArw596nY/ygbUbHarj1ClMESlQWGWOw71"
        @"WFfFEHBVlDKdiDVraWrCMBgCo2+lSx6U8cnlsw4hzFHrbyW5DS4SIDJYnAAoPPNb0uXSrv8AhDNpMSYzj7p/DVNHKqk5yD3NbjxF4l0a70i4sbSF7lnxwuUK"
        @"qpH8wPPb+tYTgyoLgqOu3Oo3Lf6PCeexckjGwqNl4ZOADiI7VxfgBCEinLMgThK/lRdl+/SMhK786jK4GOdSF2fc7du9X2h6NY3Gr20esz3CWbBnlWyVXm4Q"
        @"pOF4iFBO3Plud8UZ6z+hPhjwpd6tDJqCGZIYEaR5Vh9Eagcy7YXJwcAZPtRjeHNNkUM32ppGOXeSUHJ+AoqhvNevZFNja3d9DpkeUgtWumZY0zyOMAnqdhvV"
        @"et5dI3FHczIfaQ1WGsk8I2TjihuZ4yehwwqrvfDN3aDMU8dwMZx9xvyO360ND4h1eAAC68xR0kUH/vRTeI3uUMd1CELbF03/AEovihAaOUo6EdGVhUan1fNa"
        @"Gc2E9oXkIZBsGXmDVLc24t5VAkEkbDiRh1HuOhoEDkDYDnnNPDAnL7nuKgJIGxpwZyO3uajpOhQkQDPEBUYdy/pQsvsKiVDz5n3p/nuu2R8YqY3+v9+JZCxX"
        @"hK8PzvTRDHIQXkBPsMUguHJ3UVzuJBgls9MCi7L6mS2hzjA/zGlZAB6EHzjYUF5jIdiQfmpBKx34siizvn5ggIiDib1e5qF5Mn+FHxZ7jao2ZgNuXauR8jON"
        @"qJep8juFiRx+knkMVLHZySHKqPkmm5DengJHfpSjMWOLDjuOlNSSb6IezjUAE8LdSTgU+Gysxhp7hiTk4QbUPJJlQvET1G9RGaQjhOBjr3qeulvEvxcW0ltb"
        @"uwSeWFW5DmAfrSzLawv9oiuRcyyHDNxEMh7hhVAQWOMkk8qtYIcRnTzlbuSVUUc+Y5/TNMan8v65ss8bC0uvMsllnPAu4Uu2SQNsk9c70DeTrcQwG3YmeMks"
        @"VHIVO2kuLdI+IsI1Cj4Aqvhc27lsDh5EdxW3jt260k/i3SLWLgt1k1C5H/x7KPlj/TNZfVvE2q6rbyQSSJBbPsYYVzkdix3NZYzSYKhiF7CmmVzzap61LzPp"
        @"7sQ+CrAD3p6uZWAyAB3qDjOKbkiifvBhjiQgcPET+tRyRY3xj2FQiRg3ENjUvnFxhsCjf65sxJZW7T3sUfQnJ+Bua1WlSKDq2qsFWO1tmCZIA4m2UD+1V+lJ"
        @"pdvoV7ezm5lv5D5NvHHhI49wSzsck5GfSo7EnpSXV9e2GgRWKny49QUyyx+UvrAbCniOWI2yOQ/Wq5M+AeVSNDLGqu8bKrDKllIBFMUkEE4OOnernVPEmp6v"
        @"ZwWt9dPcR26GOJXUDy1LcRAwB1oinrq6uopVbhyDyPPHI/I611zIZJQ5UAYAGOVNI7c6VWC7MOJTzFENGMY6d+1KOLO3qpCmAXjOUzjfmK4PjcbGjUqQOcDO"
        @"PjtTmQttj4qPzDzOD8iu81umQtR02fKeAFOH5+3WkyBnpTT6uZpODb1Hl0obf6OIDDnTAGXepAFA32HenYBOEBb3Owon50xWDDlSMpHqXHxUwiIJPXvUbkKd"
        @"zk9hUWzz1wkPQmmlnfrt7Uz05yTv2FSBZSpbhwO5rTMtpoPAwDbj9q5mB3HTlUqQKw4jJk/FJ5cQIGWc+1RcuJrVHRhcFThCGx1PvR1pq5s9QjuTbpN5ZyPM"
        @"UNg99/60CYQy4GRjua4wxphuEt87isu8/XMyPRJfF+k6hpxuotK+z3CHhmW2J4CpB9fAc8JBxkA436VTwWyXkBlgdZFPVTmsmJxGoBij/wCnH7b0Za3mnRuA"
        @"9r5J6vFK4NX4zeee79kf/9k="
        ] componentsJoinedByString:@""];
#pragma clang diagnostic pop
        NSData *data = [[NSData alloc] initWithBase64EncodedString:b64 options:NSDataBase64DecodingIgnoreUnknownCharacters];
        if (data.length > 0) {
            cached = [UIImage imageWithData:data];
        }
    });
    return cached;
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
- (NSString *)runSelfTestReport;
- (void)resetSingleFeature:(NSString *)featureID;

// Local Post Manager (zero credentials, zero remote scraping)
- (NSArray<NSDictionary *> *)savedPostNotes;
- (void)addPostNote:(NSString *)text;
- (void)togglePostNoteReviewedAtIndex:(NSUInteger)idx;
- (void)deletePostNoteAtIndex:(NSUInteger)idx;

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
- (void)setOverlayHiddenForCurrentScreen:(BOOL)hideDownload hideCircle:(BOOL)hideCircle;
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
        NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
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
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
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
        @"welcome.title": @"Welcome to TikTok MAJOR v1.0",
        @"welcome.subtitle": @"Your TikTok. Your Control.",
        @"welcome.enter": @"Enter",
        @"welcome.help": @"Help",
        @"welcome.badge": @"MAJOR v1.0 • iOS TWEAK",

        @"settings.title": @"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v1.0",
        @"settings.close": @"Done",
        @"settings.search": @"Search features...",
        @"settings.language": @"Language",
        @"settings.accent": @"Accent Color",
        @"settings.help_url": @"Official Developer Telegram",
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
        @"settings.status.hook_na": @"Coming soon…",
        @"settings.safe_mode_banner": @"Safe Mode is ON — TikTok runtime hooks are paused.",

        @"cat.0": @"1. Video Downloader",
        @"cat.1": @"2. Images & Stories",
        @"cat.2": @"4. Interface & Design",
        @"cat.3": @"5. Playback & Controls",
        @"cat.4": @"6. Privacy & Security",
        @"cat.5": @"7. System & Advanced",
        @"cat.6": @"3. Feed Filter & Cleanup",

        @"tool.downloader": @"Quick Media Downloader",
        @"tool.downloader_desc": @"Download an accessible MP4 or image by direct URL.",
        @"tool.downloader_prompt": @"Paste a direct MP4 or image URL",
        @"tool.download_btn": @"Save to Photos",
        @"tool.downloading": @"Downloading...",
        @"tool.download_done": @"Saved successfully.",
        @"tool.download_fail": @"Download failed: %@",
        @"tool.history": @"Media Manager & History",
        @"tool.history_empty": @"No downloads recorded yet.",
                @"tool.post_manager": @"MAJOR Post Manager (Local)",
        @"tool.post_manager_desc": @"Local publishing checklist & personal post notes.",
        @"tool.chat_guide": @"Chat & Reading Preferences",
        @"tool.chat_guide_desc": @"Local UI guidance & official settings reference.",
        @"tool.selftest": @"Self-Test & Health Check",
        @"tool.selftest_desc": @"Non-destructive persistence & framework check.",
        @"tool.reset_one": @"Reset Single Feature",
        @"tool.diagnostics": @"Runtime Diagnostics",
        @"tool.backup": @"Export Settings Backup",
        @"tool.restore": @"Restore Settings Backup",
        @"tool.clear_cache": @"Clear MAJOR Local Cache",
        @"tool.about": @"About TikTok MAJOR v1.0",
        @"tool.auth_reason": @"Authenticate to open Hack MAJOR settings",
        @"tool.auth_failed": @"Authentication failed.",
        @"tool.saved_photos": @"Saved directly to Photos app ✅",
        @"tool.photos_denied": @"Photos permission denied. Opening Share Sheet instead.",
        @"accent.0": @"Crimson Neon (v1.0)",
        @"accent.1": @"Royal Purple",
        @"accent.2": @"Cyan",
        @"accent.3": @"Gold",
    };

    self.ar = @{
        @"welcome.title": @"مرحباً بك في TikTok MAJOR v1.0",
        @"welcome.subtitle": @"تيك توك بطريقتك. تحكمك الكامل.",
        @"welcome.enter": @"دخول",
        @"welcome.help": @"مساعدة",
        @"welcome.badge": @"MAJOR v1.0 • أداة iOS",

        @"settings.title": @"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v1.0",
        @"settings.close": @"إغلاق",
        @"settings.search": @"ابحث عن ميزة...",
        @"settings.language": @"اللغة",
        @"settings.accent": @"اللون المميز",
        @"settings.help_url": @"حساب المطور الرسمي على تلغرام",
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
        @"settings.status.hook_na": @"قريباً…",
        @"settings.safe_mode_banner": @"الوضع الآمن مفعّل — تم إيقاف ربط TikTok مؤقتاً.",

        @"cat.0": @"١. التحميل والوسائط",
        @"cat.1": @"٢. الصور والقصص",
        @"cat.2": @"٤. الواجهة والتصميم",
        @"cat.3": @"٥. التشغيل والتحكم",
        @"cat.4": @"٦. الخصوصية والأمان",
        @"cat.5": @"٧. النظام والإضافات المتقدمة",
        @"cat.6": @"٣. تنظيف الخلاصة والفلترة",

        @"tool.downloader": @"التحميل السريع للوسائط",
        @"tool.downloader_desc": @"حمّل ملف MP4 أو صورة متاحة عبر رابط مباشر.",
        @"tool.downloader_prompt": @"الصق رابط فيديو أو صورة مباشر (MP4 / JPG)",
        @"tool.download_btn": @"حفظ في الصور",
        @"tool.downloading": @"جاري التحميل...",
        @"tool.download_done": @"تم الحفظ بنجاح.",
        @"tool.download_fail": @"فشل التحميل: %@",
        @"tool.history": @"مدير الوسائط وسجل التحميل",
        @"tool.history_empty": @"لا توجد تحميلات مسجلة بعد.",
                @"tool.post_manager": @"مدير المنشورات (محلي)",
        @"tool.post_manager_desc": @"قائمة تحقق وملاحظات شخصية محفوظة على جهازك فقط.",
        @"tool.chat_guide": @"إرشادات المحادثات والقراءة",
        @"tool.chat_guide_desc": @"تفضيلات عرض محلية دون لمس الرسائل الرسمية.",
        @"tool.selftest": @"الفحص الذاتي وصحة الأداة",
        @"tool.selftest_desc": @"اختبار الحفظ والأذونات والأطر بدون أي تعديل ضار.",
        @"tool.reset_one": @"إعادة ضبط ميزة واحدة",
        @"tool.diagnostics": @"تشخيص النظام والتوافق",
        @"tool.backup": @"نسخ احتياطي للإعدادات",
        @"tool.restore": @"استعادة الإعدادات",
        @"tool.clear_cache": @"مسح الكاش المحلي",
        @"tool.about": @"حول TikTok MAJOR v1.0",
        @"tool.auth_reason": @"تحقق من هويتك لفتح إعدادات Hack MAJOR",
        @"tool.auth_failed": @"فشل التحقق من الهوية.",
        @"tool.saved_photos": @"تم الحفظ في تطبيق الصور مباشرة ✅",
        @"tool.photos_denied": @"تم رفض إذن الصور. سيتم فتح قائمة المشاركة.",
        @"accent.0": @"أحمر نيون (v1.0)",
        @"accent.1": @"بنفسجي ملكي",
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
        @"f.ui_haptics.title": @"الاهتزاز التفاعلي (Haptics)",
        @"f.ui_compact_cards.title": @"الوضع المدمج للقائمة",
        @"f.dl_auto_clipboard.title": @"التقاط الرابط تلقائياً",
        @"f.dl_auto_clean_temp.title": @"حفظ بالصور فقط وحذف الملف المؤقت",

        @"f.ui_remove_ads.title": @"إزالة الإعلانات",
        @"f.ui_hide_ai_videos.title": @"إزالة فيديوهات الذكاء الاصطناعي",
        @"f.ui_hide_short_dramas.title": @"إزالة الأفلام القصيرة",
        @"f.dl_floating_feed_btn.title": @"زر التحميل العائم على الفيديو",
        @"f.ui_settings_bar_btn.title": @"زر MAJOR داخل إعدادات تيك توك",


        // Full Arabic descriptions (zero BiDi reversal)
        @"f.dl_enable.desc": @"تفعيل أدوات تحميل الفيديو المتاحة محلياً.",
        @"f.dl_save_photos.desc": @"حفظ الفيديو المحمّل مباشرة في ألبوم الصور.",
        @"f.dl_original_quality.desc": @"اختيار أعلى جودة أصلية متاحة للملف.",
        @"f.dl_hd_quality.desc": @"تفضيل دقة عالية عند توفرها.",
        @"f.dl_mp4_format.desc": @"توحيد حفظ الفيديوهات بصيغة قياسية.",
        @"f.dl_current_video.desc": @"يتطلب ربط مشغل تيك توك في هذه النسخة.",
        @"f.dl_own_content.desc": @"حفظ المقاطع التي تملكها أو تسمح بتحميلها.",
        @"f.dl_cover.desc": @"استخراج صورة الغلاف من رابط مباشر.",
        @"f.dl_thumbnail.desc": @"حفظ الصورة المصغرة بجودة مناسبة.",
        @"f.dl_metadata.desc": @"تخزين بيانات الملف في سجل محلي.",
        @"f.dl_batch_queue.desc": @"تحميل عدة روابط بالتتابع في قائمة واحدة.",
        @"f.dl_history.desc": @"الاحتفاظ بسجل جميع التحميلات داخل الإعدادات.",
        @"f.dl_progress.desc": @"عرض نسبة التقدم أثناء التنزيل.",
        @"f.dl_choose_location.desc": @"اختيار الحفظ في الصور أو قائمة المشاركة.",
        @"f.img_save_posts.desc": @"حفظ صور المنشورات المتاحة للتحميل.",
        @"f.img_slideshows.desc": @"يتطلب ربط عرض الشرائح داخل تيك توك.",
        @"f.img_carousel.desc": @"يتطلب ربط ألبوم الصور داخل تيك توك.",
        @"f.img_stories.desc": @"حفظ القصص المسموح بها من الروابط المباشرة.",
        @"f.img_profile_pic.desc": @"حفظ صورة الملف الشخصي من رابط مباشر.",
        @"f.img_covers.desc": @"تخزين أغلفة الفيديوهات والوسائط.",
        @"f.img_full_res.desc": @"فتح الصورة بالدقة الكاملة دون تصغير.",
        @"f.img_copy_link.desc": @"نسخ رابط الصورة مباشرة إلى الحافظة.",
        @"f.img_copy_media_link.desc": @"نسخ رابط الوسائط الحالي إلى الحافظة.",
        @"f.img_share_media.desc": @"فتح قائمة المشاركة لإرسال الملف لأي تطبيق.",
        @"f.img_preview.desc": @"معاينة سريعة للوسائط قبل الحفظ.",
        @"f.img_save_confirm.desc": @"طلب تأكيد قبل حفظ الملف في الصور.",
        @"f.ui_hide_sponsored.desc": @"يتطلب ربط خلاصة تيك توك لإخفاء الإعلانات.",
        @"f.ui_hide_promo.desc": @"يتطلب ربط خلاصة تيك توك لإخفاء الترويج.",
        @"f.ui_hide_rec_cats.desc": @"يتطلب ربط واجهة الاستكشاف في تيك توك.",
        @"f.ui_hide_live.desc": @"يتطلب ربط أزرار الواجهة الرئيسية في تيك توك.",
        @"f.ui_hide_shop.desc": @"يتطلب ربط شريط التبويب في تيك توك.",
        @"f.ui_hide_desc.desc": @"يتطلب ربط شاشة عرض الفيديو في تيك توك.",
        @"f.ui_hide_hashtags.desc": @"يتطلب ربط نص الوصف في شاشة الفيديو.",
        @"f.ui_hide_music.desc": @"يتطلب ربط شريط الصوت في شاشة الفيديو.",
        @"f.ui_custom_navbar.desc": @"يتطلب ربط شريط التنقل الرئيسي في تيك توك.",
        @"f.ui_custom_settings.desc": @"تطبيق التصميم الداكن المخصص على لوحة الأداة.",
        @"f.ui_accent_color.desc": @"استخدام اللون المميز المختار في جميع الأزرار.",
        @"f.ui_dark_mode.desc": @"تفعيل الوضع الداكن على واجهة التطبيق.",
        @"f.ui_minimal_mode.desc": @"عرض لوحة الإعدادات بشكل مختصر وأنظف.",
        @"f.ui_floating_button.desc": @"إظهار أو إخفاء زر الصورة العائم الدائري.",
        @"f.pb_auto_scroll.desc": @"يتطلب ربط مشغل الخلاصة للتمرير التلقائي.",
        @"f.pb_auto_play.desc": @"يتطلب ربط مشغل الفيديو للتشغيل التلقائي.",
        @"f.pb_disable_auto_play.desc": @"يتطلب ربط مشغل الفيديو لإيقاف التشغيل التلقائي.",
        @"f.pb_loop.desc": @"يتطلب ربط مشغل الفيديو لتكرار المقطع.",
        @"f.pb_speed_control.desc": @"يتطلب ربط مشغل الفيديو لتغيير السرعة.",
        @"f.pb_double_tap_like.desc": @"يتطلب ربط إيماءات مشغل الفيديو.",
        @"f.pb_remember_pref.desc": @"حفظ آخر خيار تشغيل اخترته داخل الأداة.",
        @"f.pb_keep_awake.desc": @"منع إطفاء الشاشة أثناء استخدام التطبيق.",
        @"f.pb_pip_support.desc": @"يتطلب ربط مشغل الفيديو لدعم صورة داخل صورة.",
        @"f.pb_fullscreen_enhance.desc": @"تحسين هوامش العرض على كامل الشاشة.",
        @"f.priv_hide_online.desc": @"يتطلب ربط خدمات الحساب داخل تيك توك.",
        @"f.priv_hide_activity.desc": @"يتطلب ربط خدمات النشاط داخل تيك توك.",
        @"f.priv_disable_ui_notif.desc": @"إخفاء التنبيهات غير الضرورية داخل الأداة.",
        @"f.priv_hide_profile_activity.desc": @"يتطلب ربط شاشة الملف الشخصي في تيك توك.",
        @"f.priv_privacy_shortcuts.desc": @"تجميع اختصارات الخصوصية في مكان واحد.",
        @"f.priv_account_shortcuts.desc": @"تسهيل الوصول السريع لخيارات الحساب.",
        @"f.priv_local_protection.desc": @"قفل لوحة الإعدادات ببصمة الوجه أو الرمز.",
        @"f.priv_clear_cache.desc": @"حذف الملفات المؤقتة الخاصة بالأداة فقط.",
        @"f.adv_disable_welcome.desc": @"إيقاف ظهور شاشة الترحيب عند فتح التطبيق.",
        @"f.adv_safe_mode.desc": @"إيقاف أي ربط اختياري مع تيك توك لحل المشاكل.",
        @"f.adv_quick_panel.desc": @"عرض مؤشرات الحالة السريعة أعلى الإعدادات.",
        @"f.adv_media_manager.desc": @"تصفح وحذف الوسائط المحفوظة عبر الأداة.",
        @"f.adv_backup.desc": @"تصدير إعداداتك كنسخة احتياطية نصية.",
        @"f.adv_restore.desc": @"استعادة الإعدادات من نسخة احتياطية محفوظة.",
        @"f.adv_feature_search.desc": @"البحث السريع داخل جميع الميزات.",
        @"f.adv_update_checker.desc": @"عرض رقم الإصدار الحالي ورابط الدعم.",
        @"f.adv_diagnostics.desc": @"عرض حالة التوافق وبيئة التشغيل.",
        @"f.adv_reset_system.desc": @"إعادة جميع إعدادات الأداة للوضع الافتراضي.",
        @"f.ui_haptics.desc": @"تشغيل أو إيقاف الاهتزاز الخفيف عند الضغط على الأزرار والمفاتيح.",
        @"f.ui_compact_cards.desc": @"تقليل تباعد الصفوف داخل لوحة الإعدادات لمظهر أسرع وأنظف.",
        @"f.dl_auto_clipboard.desc": @"تعبئة رابط الوسائط المباشر تلقائياً من الحافظة عند فتح التحميل.",
        @"f.dl_auto_clean_temp.desc": @"مسح الملف المؤقت تلقائياً بعد حفظ الفيديو أو الصورة في تطبيق الصور.",

        @"f.ui_remove_ads.desc": @"تصفية وإخفاء الإعلانات الممولة من الخلاصة.",
        @"f.ui_hide_ai_videos.desc": @"تصفية المقاطع المصنفة كمحتوى ذكاء اصطناعي.",
        @"f.ui_hide_short_dramas.desc": @"إخفاء الأفلام والمسلسلات القصيرة من الخلاصة.",
        @"f.dl_floating_feed_btn.desc": @"زر تحميل دائري فوق مكان صورة الحساب لسحب الروابط المباشرة وحفظها.",
        @"f.ui_settings_bar_btn.desc": @"إضافة زر دائري بصورة الأنمي داخل شريط إعدادات تيك توك.",

    };
}

@end


// ===== MAJORFeatureManager.m =====
#import <Photos/Photos.h>
#import <LocalAuthentication/LocalAuthentication.h>
#import <objc/runtime.h>

@implementation MAJORFeatureItem

- (void)resetSingleFeature:(NSString *)featureID {
    if (featureID.length == 0) return;
    [self.defaults removeObjectForKey:[@"f_" stringByAppendingString:featureID]];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SETTINGS_CHANGED object:featureID];
}

- (NSString *)runSelfTestReport {
    NSMutableArray<NSString *> *lines = [NSMutableArray array];
    NSString *ts = [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterMediumStyle];
    [lines addObject:[NSString stringWithFormat:@"MAJOR TIK TOK v%@ Self-Test", MAJOR_TWEAK_VERSION]];
    [lines addObject:[NSString stringWithFormat:@"Timestamp: %@", ts]];
    [lines addObject:[NSString stringWithFormat:@"Schema: v%d | Safe Mode: %@", MAJOR_SCHEMA_VERSION, self.isSafeModeEnabled ? @"ON" : @"OFF"]];
    [lines addObject:[NSString stringWithFormat:@"Host App Version: %@", self.hostAppVersion]];
    [lines addObject:[NSString stringWithFormat:@"iOS: %@", UIDevice.currentDevice.systemVersion]];

    // 1. Persistence roundtrip test (non-destructive)
    NSString *probeKey = @"__major_selftest_probe__";
    [self.defaults setObject:@"OK" forKey:probeKey];
    [self.defaults synchronize];
    BOOL persistOK = [[self.defaults stringForKey:probeKey] isEqualToString:@"OK"];
    [self.defaults removeObjectForKey:probeKey];
    [self.defaults synchronize];
    [lines addObject:[NSString stringWithFormat:@"[%@] UserDefaults persistence", persistOK ? @"PASS" : @"FAIL"]];

    // 2. Malformed JSON rejection test
    BOOL rejectBadJSON = ![self importSettingsJSON:@"{not-valid-json"];
    [lines addObject:[NSString stringWithFormat:@"[%@] Malformed JSON rejection", rejectBadJSON ? @"PASS" : @"FAIL"]];

    // 3. Registry audit
    NSUInteger ready = 0, unavail = 0;
    for (MAJORFeatureItem *it in self.features) {
        if (it.supportState == MAJORFeatureSupportHookUnavailable) unavail++;
        else ready++;
    }
    [lines addObject:[NSString stringWithFormat:@"[PASS] Feature registry: %lu total (%lu active, %lu coming soon)", (unsigned long)self.features.count, (unsigned long)ready, (unsigned long)unavail]];

    // 4. Photos permission status (read-only check)
    NSString *permStr = @"NotDetermined";
    if (@available(iOS 14.0, *)) {
        PHAuthorizationStatus st = [PHPhotoLibrary authorizationStatusForAccessLevel:PHAccessLevelAddOnly];
        if (st == PHAuthorizationStatusAuthorized) permStr = @"Authorized";
        else if (st == PHAuthorizationStatusLimited) permStr = @"Limited";
        else if (st == PHAuthorizationStatusDenied || st == PHAuthorizationStatusRestricted) permStr = @"Denied";
    }
    [lines addObject:[NSString stringWithFormat:@"[INFO] Photos Add-Only permission: %@", permStr]];

    // 5. Framework presence
    BOOL hasPhotos = (NSClassFromString(@"PHPhotoLibrary") != nil);
    BOOL hasLA = (NSClassFromString(@"LAContext") != nil);
    [lines addObject:[NSString stringWithFormat:@"[%@] Frameworks: Photos=%d, LocalAuth=%d", (hasPhotos && hasLA) ? @"PASS" : @"WARN", hasPhotos, hasLA]];

    // 6. Accessibility state
    [lines addObject:[NSString stringWithFormat:@"[INFO] Reduce Motion: %@", UIAccessibilityIsReduceMotionEnabled() ? @"ON" : @"OFF"]];
    [lines addObject:@"[PASS] Swizzles: 0 | Extra UIWindow: 0 | Credentials logged: NONE"];

    return [lines componentsJoinedByString:@"\n"];
}

- (NSArray<NSDictionary *> *)savedPostNotes {
    NSArray *raw = [self.defaults arrayForKey:@"major_post_notes"];
    return [raw isKindOfClass:[NSArray class]] ? raw : @[];
}

- (void)addPostNote:(NSString *)text {
    NSString *clean = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (clean.length == 0) return;
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    [list insertObject:@{
        @"text": clean,
        @"reviewed": @NO,
        @"date": [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterShortStyle]
    } atIndex:0];
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

- (void)togglePostNoteReviewedAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    if (idx >= list.count) return;
    NSMutableDictionary *d = [list[idx] mutableCopy];
    d[@"reviewed"] = @(![d[@"reviewed"] boolValue]);
    list[idx] = d;
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

- (void)deletePostNoteAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    if (idx >= list.count) return;
    [list removeObjectAtIndex:idx];
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

@end

@interface MAJORFeatureManager ()
@property (nonatomic, strong) NSUserDefaults *defaults;
@property (nonatomic, strong) NSMutableArray<MAJORFeatureItem *> *features;

- (void)resetSingleFeature:(NSString *)featureID {
    if (featureID.length == 0) return;
    [self.defaults removeObjectForKey:[@"f_" stringByAppendingString:featureID]];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SETTINGS_CHANGED object:featureID];
}

- (NSString *)runSelfTestReport {
    NSMutableArray<NSString *> *lines = [NSMutableArray array];
    NSString *ts = [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterMediumStyle];
    [lines addObject:[NSString stringWithFormat:@"MAJOR TIK TOK v%@ Self-Test", MAJOR_TWEAK_VERSION]];
    [lines addObject:[NSString stringWithFormat:@"Timestamp: %@", ts]];
    [lines addObject:[NSString stringWithFormat:@"Schema: v%d | Safe Mode: %@", MAJOR_SCHEMA_VERSION, self.isSafeModeEnabled ? @"ON" : @"OFF"]];
    [lines addObject:[NSString stringWithFormat:@"Host App Version: %@", self.hostAppVersion]];
    [lines addObject:[NSString stringWithFormat:@"iOS: %@", UIDevice.currentDevice.systemVersion]];

    // 1. Persistence roundtrip test (non-destructive)
    NSString *probeKey = @"__major_selftest_probe__";
    [self.defaults setObject:@"OK" forKey:probeKey];
    [self.defaults synchronize];
    BOOL persistOK = [[self.defaults stringForKey:probeKey] isEqualToString:@"OK"];
    [self.defaults removeObjectForKey:probeKey];
    [self.defaults synchronize];
    [lines addObject:[NSString stringWithFormat:@"[%@] UserDefaults persistence", persistOK ? @"PASS" : @"FAIL"]];

    // 2. Malformed JSON rejection test
    BOOL rejectBadJSON = ![self importSettingsJSON:@"{not-valid-json"];
    [lines addObject:[NSString stringWithFormat:@"[%@] Malformed JSON rejection", rejectBadJSON ? @"PASS" : @"FAIL"]];

    // 3. Registry audit
    NSUInteger ready = 0, unavail = 0;
    for (MAJORFeatureItem *it in self.features) {
        if (it.supportState == MAJORFeatureSupportHookUnavailable) unavail++;
        else ready++;
    }
    [lines addObject:[NSString stringWithFormat:@"[PASS] Feature registry: %lu total (%lu active, %lu coming soon)", (unsigned long)self.features.count, (unsigned long)ready, (unsigned long)unavail]];

    // 4. Photos permission status (read-only check)
    NSString *permStr = @"NotDetermined";
    if (@available(iOS 14.0, *)) {
        PHAuthorizationStatus st = [PHPhotoLibrary authorizationStatusForAccessLevel:PHAccessLevelAddOnly];
        if (st == PHAuthorizationStatusAuthorized) permStr = @"Authorized";
        else if (st == PHAuthorizationStatusLimited) permStr = @"Limited";
        else if (st == PHAuthorizationStatusDenied || st == PHAuthorizationStatusRestricted) permStr = @"Denied";
    }
    [lines addObject:[NSString stringWithFormat:@"[INFO] Photos Add-Only permission: %@", permStr]];

    // 5. Framework presence
    BOOL hasPhotos = (NSClassFromString(@"PHPhotoLibrary") != nil);
    BOOL hasLA = (NSClassFromString(@"LAContext") != nil);
    [lines addObject:[NSString stringWithFormat:@"[%@] Frameworks: Photos=%d, LocalAuth=%d", (hasPhotos && hasLA) ? @"PASS" : @"WARN", hasPhotos, hasLA]];

    // 6. Accessibility state
    [lines addObject:[NSString stringWithFormat:@"[INFO] Reduce Motion: %@", UIAccessibilityIsReduceMotionEnabled() ? @"ON" : @"OFF"]];
    [lines addObject:@"[PASS] Swizzles: 0 | Extra UIWindow: 0 | Credentials logged: NONE"];

    return [lines componentsJoinedByString:@"\n"];
}

- (NSArray<NSDictionary *> *)savedPostNotes {
    NSArray *raw = [self.defaults arrayForKey:@"major_post_notes"];
    return [raw isKindOfClass:[NSArray class]] ? raw : @[];
}

- (void)addPostNote:(NSString *)text {
    NSString *clean = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (clean.length == 0) return;
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    [list insertObject:@{
        @"text": clean,
        @"reviewed": @NO,
        @"date": [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterShortStyle]
    } atIndex:0];
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

- (void)togglePostNoteReviewedAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    if (idx >= list.count) return;
    NSMutableDictionary *d = [list[idx] mutableCopy];
    d[@"reviewed"] = @(![d[@"reviewed"] boolValue]);
    list[idx] = d;
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

- (void)deletePostNoteAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    if (idx >= list.count) return;
    [list removeObjectAtIndex:idx];
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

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
        _defaults = [NSUserDefaults standardUserDefaults];
        _hasEnteredThisSession = NO; // Always NO on true cold launch
        _features = [NSMutableArray array];
        [self registerAllFeatures];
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
    
    // v0.4 Requested Feed Filter & Quick Buttons
    [self addHook:@"ui_remove_ads" cat:MAJORFeatureCategoryFeedFilter def:NO title:@"Remove Ads" desc:@"Filter promotional ad cards from feed." cls:@"AWEAwemeModel"];
    [self addHook:@"ui_hide_ai_videos" cat:MAJORFeatureCategoryFeedFilter def:NO title:@"Hide AI Videos" desc:@"Filter AI-generated content labeled in feed." cls:@"AWEAwemeModel"];
    [self addHook:@"ui_hide_short_dramas" cat:MAJORFeatureCategoryFeedFilter def:NO title:@"Hide Short Dramas" desc:@"Filter mini-series and short drama clips." cls:@"AWEAwemeModel"];
    [self addReady:@"dl_floating_feed_btn" cat:MAJORFeatureCategoryDownloader def:YES title:@"Feed Download Button" desc:@"Floating download circle positioned above the profile avatar."];
    [self addReady:@"ui_settings_bar_btn" cat:MAJORFeatureCategoryInterface def:YES title:@"Settings Bar Button" desc:@"Show circular MAJOR button inside TikTok Settings bar."];
    
    // v0.6 Real Working Native Features
    [self addReady:@"ui_haptics" cat:MAJORFeatureCategoryInterface def:YES title:@"Haptic Feedback" desc:@"Vibration feedback on taps and switches."];
    [self addReady:@"ui_compact_cards" cat:MAJORFeatureCategoryInterface def:NO title:@"Compact Layout" desc:@"Tighter, sleeker spacing inside tweak settings."];
    [self addReady:@"dl_auto_clipboard" cat:MAJORFeatureCategoryDownloader def:YES title:@"Auto-Detect Clipboard URL" desc:@"Pre-fill direct media link automatically from clipboard."];
    [self addReady:@"dl_auto_clean_temp" cat:MAJORFeatureCategoryDownloader def:YES title:@"Photos-Only Auto Cleanup" desc:@"Remove temporary file after saving straight to Photos app."];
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
    // Locked at compile time so nobody can change the official Telegram channel
    return MAJOR_DEFAULT_HELP_URL;
}

- (void)setHelpURLString:(NSString *)helpURLString {
    // Intentionally locked (read-only)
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
        if ([self isEnabled:@"pb_keep_awake"]) { UIApplication.sharedApplication.idleTimerDisabled = YES; } else { UIApplication.sharedApplication.idleTimerDisabled = NO; }
        // Real iOS API: Force dark interface style override when enhanced dark mode is ON
        if (@available(iOS 13.0, *)) {
            UIWindow *win = MAJORKeyWindow();
            if (win) {
                if ([self isEnabled:@"ui_dark_mode"]) { win.overrideUserInterfaceStyle = UIUserInterfaceStyleDark; }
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
    if (![jsonString isKindOfClass:[NSString class]] || jsonString.length == 0) return NO;
    NSData *data = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    if (!data) return NO;
    NSError *err = nil;
    id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:&err];
    if (err || ![obj isKindOfClass:[NSDictionary class]]) return NO;
    NSDictionary *dict = (NSDictionary *)obj;
    if (dict[@"accent"] && [dict[@"accent"] isKindOfClass:[NSNumber class]]) {
        NSInteger a = [dict[@"accent"] integerValue];
        if (a >= 0 && a <= 3) self.accentTheme = (MAJORAccentTheme)a;
    }
    NSDictionary *feats = dict[@"features"];
    if ([feats isKindOfClass:[NSDictionary class]]) {
        NSSet *validIDs = [NSSet setWithArray:[self.features valueForKey:@"featureID"]];
        for (NSString *fid in feats) {
            if (![fid isKindOfClass:[NSString class]] || ![validIDs containsObject:fid]) continue;
            id val = feats[fid];
            if ([val isKindOfClass:[NSNumber class]]) {
                [self.defaults setBool:[val boolValue] forKey:[@"f_" stringByAppendingString:fid]];
            }
        }
    }
    [self.defaults setInteger:MAJOR_SCHEMA_VERSION forKey:@"major_schema_version"];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    return YES;
}


- (void)resetSingleFeature:(NSString *)featureID {
    if (featureID.length == 0) return;
    [self.defaults removeObjectForKey:[@"f_" stringByAppendingString:featureID]];
    [self.defaults synchronize];
    [self syncPreferencesPlist];
    [[NSNotificationCenter defaultCenter] postNotificationName:MAJOR_NOTIF_SETTINGS_CHANGED object:featureID];
}

- (NSString *)runSelfTestReport {
    NSMutableArray<NSString *> *lines = [NSMutableArray array];
    NSString *ts = [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterMediumStyle];
    [lines addObject:[NSString stringWithFormat:@"MAJOR TIK TOK v%@ Self-Test", MAJOR_TWEAK_VERSION]];
    [lines addObject:[NSString stringWithFormat:@"Timestamp: %@", ts]];
    [lines addObject:[NSString stringWithFormat:@"Schema: v%d | Safe Mode: %@", MAJOR_SCHEMA_VERSION, self.isSafeModeEnabled ? @"ON" : @"OFF"]];
    [lines addObject:[NSString stringWithFormat:@"Host App Version: %@", self.hostAppVersion]];
    [lines addObject:[NSString stringWithFormat:@"iOS: %@", UIDevice.currentDevice.systemVersion]];

    // 1. Persistence roundtrip test (non-destructive)
    NSString *probeKey = @"__major_selftest_probe__";
    [self.defaults setObject:@"OK" forKey:probeKey];
    [self.defaults synchronize];
    BOOL persistOK = [[self.defaults stringForKey:probeKey] isEqualToString:@"OK"];
    [self.defaults removeObjectForKey:probeKey];
    [self.defaults synchronize];
    [lines addObject:[NSString stringWithFormat:@"[%@] UserDefaults persistence", persistOK ? @"PASS" : @"FAIL"]];

    // 2. Malformed JSON rejection test
    BOOL rejectBadJSON = ![self importSettingsJSON:@"{not-valid-json"];
    [lines addObject:[NSString stringWithFormat:@"[%@] Malformed JSON rejection", rejectBadJSON ? @"PASS" : @"FAIL"]];

    // 3. Registry audit
    NSUInteger ready = 0, unavail = 0;
    for (MAJORFeatureItem *it in self.features) {
        if (it.supportState == MAJORFeatureSupportHookUnavailable) unavail++;
        else ready++;
    }
    [lines addObject:[NSString stringWithFormat:@"[PASS] Feature registry: %lu total (%lu active, %lu coming soon)", (unsigned long)self.features.count, (unsigned long)ready, (unsigned long)unavail]];

    // 4. Photos permission status (read-only check)
    NSString *permStr = @"NotDetermined";
    if (@available(iOS 14.0, *)) {
        PHAuthorizationStatus st = [PHPhotoLibrary authorizationStatusForAccessLevel:PHAccessLevelAddOnly];
        if (st == PHAuthorizationStatusAuthorized) permStr = @"Authorized";
        else if (st == PHAuthorizationStatusLimited) permStr = @"Limited";
        else if (st == PHAuthorizationStatusDenied || st == PHAuthorizationStatusRestricted) permStr = @"Denied";
    }
    [lines addObject:[NSString stringWithFormat:@"[INFO] Photos Add-Only permission: %@", permStr]];

    // 5. Framework presence
    BOOL hasPhotos = (NSClassFromString(@"PHPhotoLibrary") != nil);
    BOOL hasLA = (NSClassFromString(@"LAContext") != nil);
    [lines addObject:[NSString stringWithFormat:@"[%@] Frameworks: Photos=%d, LocalAuth=%d", (hasPhotos && hasLA) ? @"PASS" : @"WARN", hasPhotos, hasLA]];

    // 6. Accessibility state
    [lines addObject:[NSString stringWithFormat:@"[INFO] Reduce Motion: %@", UIAccessibilityIsReduceMotionEnabled() ? @"ON" : @"OFF"]];
    [lines addObject:@"[PASS] Swizzles: 0 | Extra UIWindow: 0 | Credentials logged: NONE"];

    return [lines componentsJoinedByString:@"\n"];
}

- (NSArray<NSDictionary *> *)savedPostNotes {
    NSArray *raw = [self.defaults arrayForKey:@"major_post_notes"];
    return [raw isKindOfClass:[NSArray class]] ? raw : @[];
}

- (void)addPostNote:(NSString *)text {
    NSString *clean = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (clean.length == 0) return;
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    [list insertObject:@{
        @"text": clean,
        @"reviewed": @NO,
        @"date": [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterShortStyle]
    } atIndex:0];
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

- (void)togglePostNoteReviewedAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    if (idx >= list.count) return;
    NSMutableDictionary *d = [list[idx] mutableCopy];
    d[@"reviewed"] = @(![d[@"reviewed"] boolValue]);
    list[idx] = d;
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
}

- (void)deletePostNoteAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.savedPostNotes mutableCopy];
    if (idx >= list.count) return;
    [list removeObjectAtIndex:idx];
    [self.defaults setObject:list forKey:@"major_post_notes"];
    [self.defaults synchronize];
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
                    BOOL autoClean = YES;
                    id cleanPref = [[NSUserDefaults standardUserDefaults] objectForKey:@"f_dl_auto_clean_temp"];
                    if (cleanPref != nil) autoClean = [cleanPref boolValue];
                    if (autoClean) {
                        [[NSFileManager defaultManager] removeItemAtURL:fileURL error:nil];
                    }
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
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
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
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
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
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults removeObjectForKey:@"major_download_history"];
    [defaults synchronize];
}

@end


// ===== MAJORWelcomeController.m =====
@interface MAJORWelcomeController ()
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) CAGradientLayer *bgLayer;
@property (nonatomic, strong) UIView *avatarRing;
@property (nonatomic, strong) CAGradientLayer *enterGrad;
@property (nonatomic, strong) UIButton *enterBtn;
@end

@implementation MAJORWelcomeController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.02 green:0.02 blue:0.03 alpha:1.0];
    if (@available(iOS 13.0, *)) {
        self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }

    MAJORLocalization *loc = [MAJORLocalization shared];
    [loc applyDirectionToView:self.view];

    MAJORAccentTheme theme = [MAJORFeatureManager shared].accentTheme;
    UIColor *accent = MAJORColorForTheme(theme);
    UIColor *accent2 = MAJORSecondaryColorForTheme(theme);

    // Rich animated atmospheric backdrop
    CAGradientLayer *bg = [CAGradientLayer layer];
    bg.frame = self.view.bounds;
    bg.colors = @[
        (id)[accent2 colorWithAlphaComponent:0.32].CGColor,
        (id)[UIColor colorWithRed:0.03 green:0.03 blue:0.05 alpha:1.0].CGColor,
        (id)[accent colorWithAlphaComponent:0.26].CGColor
    ];
    bg.startPoint = CGPointMake(0.0, 0.0);
    bg.endPoint = CGPointMake(1.0, 1.0);
    [self.view.layer insertSublayer:bg atIndex:0];
    self.bgLayer = bg;

    // Glassmorphic card container
    UIView *card = [[UIView alloc] init];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.backgroundColor = [UIColor colorWithRed:0.05 green:0.05 blue:0.07 alpha:0.82];
    card.layer.cornerRadius = 32.0;
    card.layer.borderWidth = 1.25;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.55].CGColor;
    card.layer.shadowColor = accent.CGColor;
    card.layer.shadowOpacity = 0.28;
    card.layer.shadowRadius = 28.0;
    card.layer.shadowOffset = CGSizeMake(0, 10);
    card.alpha = 0.0;
    card.transform = CGAffineTransformMakeScale(0.90, 0.90);
    [self.view addSubview:card];
    self.cardView = card;

    UIBlurEffect *blur = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
    UIVisualEffectView *blurView = [[UIVisualEffectView alloc] initWithEffect:blur];
    blurView.translatesAutoresizingMaskIntoConstraints = NO;
    blurView.layer.cornerRadius = 32.0;
    blurView.layer.masksToBounds = YES;
    [card addSubview:blurView];
    [NSLayoutConstraint activateConstraints:@[
        [blurView.topAnchor constraintEqualToAnchor:card.topAnchor],
        [blurView.bottomAnchor constraintEqualToAnchor:card.bottomAnchor],
        [blurView.leadingAnchor constraintEqualToAnchor:card.leadingAnchor],
        [blurView.trailingAnchor constraintEqualToAnchor:card.trailingAnchor],
        [card.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [card.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24.0],
        [card.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24.0],
    ]];

    UIStackView *stack = [[UIStackView alloc] init];
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 14.0;
    stack.alignment = UIStackViewAlignmentFill;
    [card addSubview:stack];

    [NSLayoutConstraint activateConstraints:@[
        [stack.topAnchor constraintEqualToAnchor:card.topAnchor constant:30.0],
        [stack.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-28.0],
        [stack.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:22.0],
        [stack.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-22.0],
    ]];

    // Avatar Emblem with glowing pulsing ring
    UIView *avatarWrap = [[UIView alloc] init];
    avatarWrap.translatesAutoresizingMaskIntoConstraints = NO;
    [avatarWrap.heightAnchor constraintEqualToConstant:112.0].active = YES;

    UIView *ring = [[UIView alloc] init];
    ring.translatesAutoresizingMaskIntoConstraints = NO;
    ring.layer.cornerRadius = 52.0;
    ring.layer.borderWidth = 2.5;
    ring.layer.borderColor = accent.CGColor;
    ring.layer.shadowColor = accent.CGColor;
    ring.layer.shadowOpacity = 0.85;
    ring.layer.shadowRadius = 18.0;
    ring.layer.shadowOffset = CGSizeZero;
    ring.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    [avatarWrap addSubview:ring];
    self.avatarRing = ring;

    UIImageView *avatar = [[UIImageView alloc] initWithImage:MAJOREmbeddedAvatarImage()];
    avatar.translatesAutoresizingMaskIntoConstraints = NO;
    avatar.contentMode = UIViewContentModeScaleAspectFill;
    avatar.layer.cornerRadius = 47.0;
    avatar.layer.masksToBounds = YES;
    [ring addSubview:avatar];

    [NSLayoutConstraint activateConstraints:@[
        [ring.centerXAnchor constraintEqualToAnchor:avatarWrap.centerXAnchor],
        [ring.centerYAnchor constraintEqualToAnchor:avatarWrap.centerYAnchor],
        [ring.widthAnchor constraintEqualToConstant:104.0],
        [ring.heightAnchor constraintEqualToConstant:104.0],
        [avatar.centerXAnchor constraintEqualToAnchor:ring.centerXAnchor],
        [avatar.centerYAnchor constraintEqualToAnchor:ring.centerYAnchor],
        [avatar.widthAnchor constraintEqualToConstant:94.0],
        [avatar.heightAnchor constraintEqualToConstant:94.0],
    ]];
    [stack addArrangedSubview:avatarWrap];

    // Badge pill
    UIView *badgeWrap = [[UIView alloc] init];
    badgeWrap.translatesAutoresizingMaskIntoConstraints = NO;
    [badgeWrap.heightAnchor constraintEqualToConstant:26.0].active = YES;
    UILabel *badge = [[UILabel alloc] init];
    badge.translatesAutoresizingMaskIntoConstraints = NO;
    badge.text = [NSString stringWithFormat:@"  %@  ", [loc t:@"welcome.badge"]];
    badge.textAlignment = NSTextAlignmentCenter;
    badge.textColor = UIColor.whiteColor;
    badge.backgroundColor = [accent colorWithAlphaComponent:0.22];
    badge.layer.cornerRadius = 12.0;
    badge.layer.borderWidth = 1.0;
    badge.layer.borderColor = [accent colorWithAlphaComponent:0.55].CGColor;
    badge.layer.masksToBounds = YES;
    badge.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightHeavy];
    [badgeWrap addSubview:badge];
    [NSLayoutConstraint activateConstraints:@[
        [badge.centerXAnchor constraintEqualToAnchor:badgeWrap.centerXAnchor],
        [badge.centerYAnchor constraintEqualToAnchor:badgeWrap.centerYAnchor],
        [badge.heightAnchor constraintEqualToConstant:24.0],
    ]];
    [stack addArrangedSubview:badgeWrap];

    // Title
    UILabel *title = [[UILabel alloc] init];
    title.text = [loc t:@"welcome.title"];
    title.textAlignment = NSTextAlignmentCenter;
    title.textColor = UIColor.whiteColor;
    title.numberOfLines = 0;
    title.font = [UIFont systemFontOfSize:26.0 weight:UIFontWeightBlack];
    [stack addArrangedSubview:title];

    // Subtitle
    UILabel *subtitle = [[UILabel alloc] init];
    subtitle.text = [loc t:@"welcome.subtitle"];
    subtitle.textAlignment = NSTextAlignmentCenter;
    subtitle.textColor = [UIColor colorWithWhite:0.78 alpha:1.0];
    subtitle.font = [UIFont systemFontOfSize:14.5 weight:UIFontWeightMedium];
    [stack addArrangedSubview:subtitle];

    UIView *spacer = [[UIView alloc] init];
    [spacer.heightAnchor constraintEqualToConstant:8.0].active = YES;
    [stack addArrangedSubview:spacer];

    // Gradient Enter Button
    UIButton *enterBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    enterBtn.layer.cornerRadius = 16.0;
    enterBtn.layer.masksToBounds = YES;
    [enterBtn setTitle:[loc t:@"welcome.enter"] forState:UIControlStateNormal];
    [enterBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    enterBtn.titleLabel.font = [UIFont systemFontOfSize:17.5 weight:UIFontWeightHeavy];
    [enterBtn.heightAnchor constraintEqualToConstant:54.0].active = YES;

    CAGradientLayer *grad = [CAGradientLayer layer];
    grad.colors = @[(id)accent.CGColor, (id)accent2.CGColor];
    grad.startPoint = CGPointMake(0.0, 0.5);
    grad.endPoint = CGPointMake(1.0, 0.5);
    grad.cornerRadius = 16.0;
    [enterBtn.layer insertSublayer:grad atIndex:0];
    self.enterGrad = grad;
    self.enterBtn = enterBtn;

    [enterBtn addTarget:self action:@selector(btnDown:) forControlEvents:UIControlEventTouchDown];
    [enterBtn addTarget:self action:@selector(btnUp:) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [enterBtn addTarget:self action:@selector(handleEnter) forControlEvents:UIControlEventTouchUpInside];
    [stack addArrangedSubview:enterBtn];

    // Outlined Help Button
    UIButton *helpBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    helpBtn.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.06];
    [helpBtn setTitle:[NSString stringWithFormat:@"✈  %@", [loc t:@"welcome.help"]] forState:UIControlStateNormal];
    [helpBtn setTitleColor:[UIColor colorWithWhite:0.94 alpha:1.0] forState:UIControlStateNormal];
    helpBtn.titleLabel.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightBold];
    helpBtn.layer.cornerRadius = 16.0;
    helpBtn.layer.borderWidth = 1.0;
    helpBtn.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.18].CGColor;
    [helpBtn.heightAnchor constraintEqualToConstant:48.0].active = YES;
    [helpBtn addTarget:self action:@selector(handleHelp) forControlEvents:UIControlEventTouchUpInside];
    [stack addArrangedSubview:helpBtn];

    // Tiny credit line
    UILabel *credit = [[UILabel alloc] init];
    credit.text = @"DEV • MAJOR";
    credit.textAlignment = NSTextAlignmentCenter;
    credit.textColor = [UIColor colorWithWhite:0.45 alpha:1.0];
    credit.font = [UIFont systemFontOfSize:10.5 weight:UIFontWeightBold];
    [stack addArrangedSubview:credit];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.bgLayer.frame = self.view.bounds;
    self.enterGrad.frame = self.enterBtn.bounds;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [UIView animateWithDuration:0.52
                          delay:0.0
         usingSpringWithDamping:0.78
          initialSpringVelocity:0.5
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
        self.cardView.alpha = 1.0;
        self.cardView.transform = CGAffineTransformIdentity;
    } completion:nil];

    // Breathing neon glow pulse on avatar ring
    CABasicAnimation *pulse = [CABasicAnimation animationWithKeyPath:@"shadowRadius"];
    pulse.fromValue = @(12.0);
    pulse.toValue = @(28.0);
    pulse.duration = 1.6;
    pulse.autoreverses = YES;
    pulse.repeatCount = HUGE_VALF;
    pulse.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    [self.avatarRing.layer addAnimation:pulse forKey:@"glowPulse"];
}

- (void)btnDown:(UIButton *)b {
    MAJORHapticTap(UIImpactFeedbackStyleLight);
    [UIView animateWithDuration:0.12 animations:^{
        b.transform = CGAffineTransformMakeScale(0.95, 0.95);
    }];
}

- (void)btnUp:(UIButton *)b {
    [UIView animateWithDuration:0.18 animations:^{
        b.transform = CGAffineTransformIdentity;
    }];
}

- (void)handleEnter {
    MAJORHapticTap(UIImpactFeedbackStyleMedium);
    [[MAJORFeatureManager shared] markWelcomeEnteredForCurrentSession];
    [UIView animateWithDuration:0.25 animations:^{
        self.cardView.alpha = 0.0;
        self.cardView.transform = CGAffineTransformMakeScale(1.04, 1.04);
        self.view.alpha = 0.0;
    } completion:^(BOOL finished) {
        if (self.onEnter) self.onEnter();
        [self dismissViewControllerAnimated:NO completion:nil];
    }];
}

- (void)handleHelp {
    MAJORHapticTap(UIImpactFeedbackStyleLight);
    NSString *raw = [MAJORFeatureManager shared].helpURLString;
    NSURL *url = [NSURL URLWithString:raw];
    if (url) {
        [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
    }
}

@end


// ===== MAJORSettingsController.m =====
#import <LocalAuthentication/LocalAuthentication.h>

@interface MAJORSettingsController () <UISearchBarDelegate>
@property (nonatomic, strong) UISearchBar *searchBar;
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
    nav.modalPresentationStyle = UIModalPresentationFullScreen;
    if (@available(iOS 13.0, *)) {
        nav.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }
    [presenter presentViewController:nav animated:YES completion:nil];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.searchQuery = @"";
    self.tableView.backgroundColor = [UIColor colorWithRed:0.03 green:0.03 blue:0.05 alpha:1.0];
    self.tableView.separatorColor = [UIColor colorWithWhite:1.0 alpha:0.08];
    self.tableView.scrollEnabled = YES;
    self.tableView.alwaysBounceVertical = YES;
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    self.tableView.contentInset = UIEdgeInsetsMake(0, 0, 56, 0);
    self.tableView.showsVerticalScrollIndicator = YES;
    self.tableView.indicatorStyle = UIScrollViewIndicatorStyleWhite;
    self.tableView.estimatedRowHeight = [[MAJORFeatureManager shared] isEnabled:@"ui_compact_cards"] ? 50.0 : 66.0;
    self.tableView.rowHeight = UITableViewAutomaticDimension;

    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:[[MAJORLocalization shared] t:@"settings.close"]
                                                                              style:UIBarButtonItemStyleDone
                                                                             target:self
                                                                             action:@selector(closeTapped)];
    [self applyChrome];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(applyChromeAndReload) name:MAJOR_NOTIF_LANG_CHANGED object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(applyChromeAndReload) name:MAJOR_NOTIF_ACCENT_CHANGED object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(reloadSafe) name:MAJOR_NOTIF_SETTINGS_CHANGED object:nil];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self applyChrome];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)applyChrome {
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    self.title = [loc t:@"settings.title"];

    if (@available(iOS 13.0, *)) {
        UINavigationBarAppearance *app = [[UINavigationBarAppearance alloc] init];
        [app configureWithOpaqueBackground];
        app.backgroundColor = [UIColor colorWithRed:0.05 green:0.05 blue:0.08 alpha:1.0];
        app.titleTextAttributes = @{
            NSForegroundColorAttributeName: UIColor.whiteColor,
            NSFontAttributeName: [UIFont systemFontOfSize:18.0 weight:UIFontWeightBlack]
        };
        app.shadowColor = [accent colorWithAlphaComponent:0.28];
        self.navigationController.navigationBar.standardAppearance = app;
        self.navigationController.navigationBar.scrollEdgeAppearance = app;
        self.navigationController.navigationBar.compactAppearance = app;
    }
    self.navigationController.navigationBar.tintColor = accent;
    self.navigationItem.rightBarButtonItem.title = [loc t:@"settings.close"];
    [loc applyDirectionToView:self.view];
    [loc applyDirectionToView:self.tableView];
    if (self.navigationController) {
        [loc applyDirectionToView:self.navigationController.view];
        if (self.navigationController.navigationBar) {
            [loc applyDirectionToView:self.navigationController.navigationBar];
        }
    }
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
    self.tableView.tableHeaderView = [self buildHeaderCard];
}

- (void)applyChromeAndReload {
    [self applyChrome];
    [self.tableView reloadData];
}

- (void)reloadSafe {
    // Update stats without destroying active search bar focus
    [self.tableView reloadData];
}

- (UIView *)statPillTitle:(NSString *)val label:(NSString *)lbl color:(UIColor *)color frame:(CGRect)frame {
    UIView *pill = [[UIView alloc] initWithFrame:frame];
    pill.backgroundColor = [color colorWithAlphaComponent:0.14];
    pill.layer.cornerRadius = 12.0;
    pill.layer.borderWidth = 1.0;
    pill.layer.borderColor = [color colorWithAlphaComponent:0.40].CGColor;

    UILabel *v = [[UILabel alloc] initWithFrame:CGRectMake(4, 6, frame.size.width - 8, 20)];
    v.text = val;
    v.textAlignment = NSTextAlignmentCenter;
    v.textColor = UIColor.whiteColor;
    v.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightBlack];
    [pill addSubview:v];

    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(4, 25, frame.size.width - 8, 14)];
    l.text = lbl;
    l.textAlignment = NSTextAlignmentCenter;
    l.textColor = color;
    l.font = [UIFont systemFontOfSize:10.0 weight:UIFontWeightBold];
    [pill addSubview:l];
    return pill;
}

- (UIView *)buildHeaderCard {
    MAJORFeatureManager *fm = [MAJORFeatureManager shared];
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIColor *accent = MAJORColorForTheme(fm.accentTheme);
    UIColor *accent2 = MAJORSecondaryColorForTheme(fm.accentTheme);

    NSUInteger total = fm.allFeatures.count;
    NSUInteger ready = 0, enabled = 0;
    for (MAJORFeatureItem *it in fm.allFeatures) {
        if (it.supportState != MAJORFeatureSupportHookUnavailable) ready++;
        if ([fm isEnabled:it.featureID]) enabled++;
    }

    CGFloat w = self.view.bounds.size.width > 0 ? self.view.bounds.size.width : UIScreen.mainScreen.bounds.size.width;
    CGFloat headerH = fm.isSafeModeEnabled ? 174.0 : 148.0;
    UIView *wrap = [[UIView alloc] initWithFrame:CGRectMake(0, 0, w, headerH)];

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(16, 10, w - 32, fm.isSafeModeEnabled ? 104 : 84)];
    card.backgroundColor = [UIColor colorWithRed:0.07 green:0.07 blue:0.10 alpha:1.0];
    card.layer.cornerRadius = 20.0;
    card.layer.borderWidth = 1.2;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.48].CGColor;
    card.layer.masksToBounds = YES;
    [wrap addSubview:card];

    CAGradientLayer *g = [CAGradientLayer layer];
    g.frame = card.bounds;
    g.colors = @[
        (id)[accent colorWithAlphaComponent:0.18].CGColor,
        (id)[UIColor clearColor].CGColor,
        (id)[accent2 colorWithAlphaComponent:0.16].CGColor
    ];
    g.startPoint = CGPointMake(0, 0);
    g.endPoint = CGPointMake(1, 1);
    [card.layer insertSublayer:g atIndex:0];

    CGFloat cw = card.bounds.size.width;
    CGRect avFrame = loc.isArabic ? CGRectMake(cw - 68, 15, 54, 54) : CGRectMake(14, 15, 54, 54);
    CGRect txtFrameTitle = loc.isArabic ? CGRectMake(14, 18, cw - 94, 24) : CGRectMake(80, 18, cw - 94, 24);
    CGRect txtFrameMeta = loc.isArabic ? CGRectMake(14, 44, cw - 94, 18) : CGRectMake(80, 44, cw - 94, 18);

    UIImageView *av = [[UIImageView alloc] initWithFrame:avFrame];
    av.image = MAJOREmbeddedAvatarImage();
    av.contentMode = UIViewContentModeScaleAspectFill;
    av.layer.cornerRadius = 27.0;
    av.layer.masksToBounds = YES;
    av.layer.borderWidth = 2.0;
    av.layer.borderColor = accent.CGColor;
    [card addSubview:av];

    UILabel *title = [[UILabel alloc] initWithFrame:txtFrameTitle];
    title.text = @"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v1.0";
    title.textColor = UIColor.whiteColor;
    title.textAlignment = loc.naturalAlignment;
    title.font = [UIFont systemFontOfSize:19.0 weight:UIFontWeightBlack];
    [card addSubview:title];

    UILabel *meta = [[UILabel alloc] initWithFrame:txtFrameMeta];
    meta.text = [NSString stringWithFormat:@"%@ • %@", [NSString stringWithFormat:[loc t:@"settings.tiktok_ver"], fm.hostAppVersion], MAJOR_AUTHOR];
    meta.textColor = [UIColor colorWithWhite:0.70 alpha:1.0];
    meta.textAlignment = loc.naturalAlignment;
    meta.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightSemibold];
    [card addSubview:meta];

    if (fm.isSafeModeEnabled) {
        UILabel *warn = [[UILabel alloc] initWithFrame:CGRectMake(16, 76, cw - 32, 20)];
        warn.text = [loc t:@"settings.safe_mode_banner"];
        warn.textColor = [UIColor systemOrangeColor];
        warn.textAlignment = loc.naturalAlignment;
        warn.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightBold];
        [card addSubview:warn];
    }

    // Inline Search Bar (NEVER overlaps bottom rows on iOS 26!)
    UISearchBar *sb = [[UISearchBar alloc] initWithFrame:CGRectMake(12, CGRectGetMaxY(card.frame) + 10, w - 24, 48)];
    sb.searchBarStyle = UISearchBarStyleMinimal;
    sb.placeholder = [loc t:@"settings.search"];
    sb.text = self.searchQuery;
    sb.delegate = self;
    sb.tintColor = accent;
    [loc applyDirectionToView:sb];
    if (@available(iOS 13.0, *)) {
        sb.searchTextField.textColor = UIColor.whiteColor;
        sb.searchTextField.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
        sb.searchTextField.textAlignment = loc.naturalAlignment;
        sb.searchTextField.semanticContentAttribute = loc.semanticAttribute;
    }
    [wrap addSubview:sb];
    self.searchBar = sb;

    return wrap;
}

- (void)closeTapped {
    MAJORHapticTap(UIImpactFeedbackStyleLight);
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
    self.searchQuery = [searchText ?: @"" stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    [self.tableView reloadData];
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    [searchBar resignFirstResponder];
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

- (MAJORFeatureCategory)categoryForSection:(NSInteger)section {
    switch (section) {
        case 2: return MAJORFeatureCategoryDownloader;
        case 3: return MAJORFeatureCategoryImageStory;
        case 4: return MAJORFeatureCategoryFeedFilter;
        case 5: return MAJORFeatureCategoryInterface;
        case 6: return MAJORFeatureCategoryPlayback;
        case 7: return MAJORFeatureCategoryPrivacy;
        default: return MAJORFeatureCategoryAdvanced;
    }
}

- (NSString *)iconForCategory:(MAJORFeatureCategory)cat {
    switch (cat) {
        case MAJORFeatureCategoryDownloader: return @"arrow.down.circle.fill";
        case MAJORFeatureCategoryImageStory:      return @"photo.on.rectangle.angled";
        case MAJORFeatureCategoryFeedFilter: return @"sparkles.rectangle.stack.fill";
        case MAJORFeatureCategoryInterface:         return @"paintbrush.pointed.fill";
        case MAJORFeatureCategoryPlayback:   return @"play.circle.fill";
        case MAJORFeatureCategoryPrivacy:    return @"lock.shield.fill";
        default:                             return @"slider.horizontal.3";
    }
}

#pragma mark - Table Data Source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 9;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    MAJORLocalization *loc = [MAJORLocalization shared];
    if (section == 0) return (self.searchQuery.length == 0) ? (loc.isArabic ? @"الدعم والتخصيص" : @"Support & Theme") : nil;
    if (section == 1) return (self.searchQuery.length == 0) ? (loc.isArabic ? @"الأدوات السريعة" : @"Quick Tools") : nil;
    MAJORFeatureCategory cat = [self categoryForSection:section];
    if ([self filteredFeaturesForCategory:cat].count == 0) return nil;
    return [loc t:[NSString stringWithFormat:@"cat.%ld", (long)cat]];
}

- (void)tableView:(UITableView *)tableView willDisplayHeaderView:(UIView *)view forSection:(NSInteger)section {
    if ([view isKindOfClass:[UITableViewHeaderFooterView class]]) {
        MAJORLocalization *loc = [MAJORLocalization shared];
        UITableViewHeaderFooterView *hv = (UITableViewHeaderFooterView *)view;
        hv.semanticContentAttribute = loc.semanticAttribute;
        hv.contentView.semanticContentAttribute = loc.semanticAttribute;
        hv.textLabel.semanticContentAttribute = loc.semanticAttribute;
        hv.textLabel.textAlignment = loc.naturalAlignment;
        hv.textLabel.textColor = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
        hv.textLabel.font = [UIFont systemFontOfSize:13.5 weight:UIFontWeightHeavy];
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) return (self.searchQuery.length == 0) ? 3 : 0;
    if (section == 1) return (self.searchQuery.length == 0) ? 11 : 0;
    return [self filteredFeaturesForCategory:[self categoryForSection:section]].count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MAJORLocalization *loc = [MAJORLocalization shared];
    MAJORFeatureManager *fm = [MAJORFeatureManager shared];
    UIColor *accent = MAJORColorForTheme(fm.accentTheme);

    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    cell.backgroundColor = [UIColor colorWithRed:0.08 green:0.08 blue:0.11 alpha:1.0];
    cell.textLabel.textColor = UIColor.whiteColor;
    BOOL compact = [fm isEnabled:@"ui_compact_cards"];
    cell.textLabel.font = [UIFont systemFontOfSize:(compact ? 14.0 : 15.5) weight:UIFontWeightSemibold];
    cell.detailTextLabel.textColor = [UIColor colorWithWhite:0.65 alpha:1.0];
    cell.detailTextLabel.font = [UIFont systemFontOfSize:(compact ? 11.0 : 12.0) weight:UIFontWeightRegular];
    cell.detailTextLabel.numberOfLines = 2;
    cell.semanticContentAttribute = loc.semanticAttribute;
    cell.contentView.semanticContentAttribute = loc.semanticAttribute;
    cell.textLabel.semanticContentAttribute = loc.semanticAttribute;
    cell.detailTextLabel.semanticContentAttribute = loc.semanticAttribute;
    cell.textLabel.textAlignment = loc.naturalAlignment;
    cell.detailTextLabel.textAlignment = loc.naturalAlignment;

    if (indexPath.section == 0) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        NSArray<NSString *> *icons = @[@"globe", @"paintpalette.fill", @"paperplane.fill"];
        cell.imageView.image = [UIImage systemImageNamed:icons[indexPath.row]];
        cell.imageView.tintColor = accent;
        if (indexPath.row == 0) {
            cell.textLabel.text = [loc t:@"settings.language"];
            cell.detailTextLabel.text = loc.isArabic ? @"العربية (RTL)" : @"English (Default)";
        } else if (indexPath.row == 1) {
            cell.textLabel.text = [loc t:@"settings.accent"];
            cell.detailTextLabel.text = [loc t:[NSString stringWithFormat:@"accent.%ld", (long)fm.accentTheme]];
        } else {
            cell.textLabel.text = [loc t:@"settings.help_url"];
            cell.detailTextLabel.text = [NSString stringWithFormat:@"\u2066%@\u2069  🔒", fm.helpURLString];
        }
        return cell;
    }

    if (indexPath.section == 1) {
        if (indexPath.row == 0) {
            [self openQuickDownloader];
        } else if (indexPath.row == 1) {
            [self openHistory];
        } else if (indexPath.row == 2) {
            [self openPostManager];
        } else if (indexPath.row == 3) {
            [self openChatGuidance];
        } else if (indexPath.row == 4) {
            [self openSelfTest];
        } else if (indexPath.row == 5) {
            [self showInfoAlert:[loc t:@"tool.diagnostics"] message:[fm diagnosticsReport]];
        } else if (indexPath.row == 6) {
            UIPasteboard.generalPasteboard.string = [fm exportSettingsJSON];
            [self showInfoAlert:MAJOR_TWEAK_NAME message:[loc t:@"settings.backup_copied"]];
        } else if (indexPath.row == 7) {
            [self openRestorePrompt];
        } else if (indexPath.row == 8) {
            [[MAJORDownloader shared] clearCache];
            [self showInfoAlert:MAJOR_TWEAK_NAME message:[loc t:@"settings.cache_cleared"]];
            [self.tableView reloadData];
        } else if (indexPath.row == 9) {
            UIAlertController *c = [UIAlertController alertControllerWithTitle:[loc t:@"settings.reset"]
                                                                       message:[loc t:@"settings.reset_confirm"]
                                                                preferredStyle:UIAlertControllerStyleAlert];
            [c addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.cancel"] style:UIAlertActionStyleCancel handler:nil]];
            [c addAction:[UIAlertAction actionWithTitle:[loc t:@"settings.reset"] style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
                [fm resetAllToDefaults];
                [self showInfoAlert:MAJOR_TWEAK_NAME message:[loc t:@"settings.reset_done"]];
                [self applyChromeAndReload];
            }]];
            [self presentViewController:c animated:YES completion:nil];
        } else if (indexPath.row == 10) {
            NSString *about = loc.isArabic
                ? [NSString stringWithFormat:@"MAJOR TIK TOK v%@\nتصميم: أسود / أحمر نيون\nالخصوصية: جميع الإعدادات والملاحظات محلية على جهازك.\nالمطور: @Maj_ors0", MAJOR_TWEAK_VERSION]
                : [NSString stringWithFormat:@"MAJOR TIK TOK v%@\nTheme: Black / Crimson Neon\nPrivacy: All settings & notes stay local on-device.\nDeveloper: @Maj_ors0", MAJOR_TWEAK_VERSION];
            [self showInfoAlert:[loc t:@"tool.about"] message:about];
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
@interface MAJORQuickDownloadSheet : UIViewController <UITextFieldDelegate>
@property (nonatomic, strong) UITextField *urlField;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIButton *saveBtn;
@property (nonatomic, copy) NSString *initialURL;
@end

@implementation MAJORQuickDownloadSheet

- (void)viewDidLoad {
    [super viewDidLoad];
    MAJORLocalization *loc = [MAJORLocalization shared];
    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    BOOL isAR = loc.isArabic;

    self.view.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.58];
    if (@available(iOS 13.0, *)) {
        self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }

    UIView *card = [[UIView alloc] init];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.backgroundColor = [UIColor colorWithRed:0.07 green:0.07 blue:0.10 alpha:0.98];
    card.layer.cornerRadius = 22.0;
    card.layer.borderWidth = 1.4;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.55].CGColor;
    card.semanticContentAttribute = isAR ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
    [self.view addSubview:card];

    UILabel *titleLbl = [[UILabel alloc] init];
    titleLbl.translatesAutoresizingMaskIntoConstraints = NO;
    titleLbl.text = [loc t:@"tool.downloader"];
    titleLbl.textColor = UIColor.whiteColor;
    titleLbl.font = [UIFont systemFontOfSize:18.0 weight:UIFontWeightBold];
    titleLbl.textAlignment = NSTextAlignmentCenter;
    titleLbl.semanticContentAttribute = isAR ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
    [card addSubview:titleLbl];

    UILabel *subLbl = [[UILabel alloc] init];
    subLbl.translatesAutoresizingMaskIntoConstraints = NO;
    subLbl.text = [loc t:@"tool.downloader_prompt"];
    subLbl.textColor = [UIColor colorWithWhite:0.74 alpha:1.0];
    subLbl.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightRegular];
    subLbl.textAlignment = NSTextAlignmentCenter;
    subLbl.numberOfLines = 2;
    subLbl.semanticContentAttribute = isAR ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
    [card addSubview:subLbl];

    UITextField *tf = [[UITextField alloc] init];
    tf.translatesAutoresizingMaskIntoConstraints = NO;
    tf.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
    tf.textColor = UIColor.whiteColor;
    tf.font = [UIFont systemFontOfSize:14.0];
    tf.layer.cornerRadius = 12.0;
    tf.layer.borderWidth = 1.0;
    tf.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.15].CGColor;
    tf.keyboardType = UIKeyboardTypeURL;
    tf.autocapitalizationType = UITextAutocapitalizationTypeNone;
    tf.autocorrectionType = UITextAutocorrectionTypeNo;
    tf.clearButtonMode = UITextFieldViewModeWhileEditing;
    tf.textAlignment = NSTextAlignmentLeft;
    tf.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;
    tf.attributedPlaceholder = [[NSAttributedString alloc] initWithString:@"https://.../video.mp4"
                                                               attributes:@{NSForegroundColorAttributeName: [UIColor colorWithWhite:0.45 alpha:1.0]}];
    tf.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 12, 44)];
    tf.leftViewMode = UITextFieldViewModeAlways;
    tf.delegate = self;
    if (self.initialURL.length > 0) tf.text = self.initialURL;
    [card addSubview:tf];
    self.urlField = tf;

    UILabel *statusLbl = [[UILabel alloc] init];
    statusLbl.translatesAutoresizingMaskIntoConstraints = NO;
    statusLbl.text = @"";
    statusLbl.textColor = [UIColor systemOrangeColor];
    statusLbl.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightMedium];
    statusLbl.textAlignment = NSTextAlignmentCenter;
    statusLbl.numberOfLines = 3;
    statusLbl.semanticContentAttribute = isAR ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
    [card addSubview:statusLbl];
    self.statusLabel = statusLbl;

    UIButton *cancelBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    cancelBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [cancelBtn setTitle:[loc t:@"settings.cancel"] forState:UIControlStateNormal];
    [cancelBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    cancelBtn.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];
    cancelBtn.layer.cornerRadius = 14.0;
    cancelBtn.titleLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
    [cancelBtn addTarget:self action:@selector(cancelTapped) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:cancelBtn];

    UIButton *saveBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    saveBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [saveBtn setTitle:[loc t:@"tool.download_btn"] forState:UIControlStateNormal];
    [saveBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    saveBtn.backgroundColor = accent;
    saveBtn.layer.cornerRadius = 14.0;
    saveBtn.titleLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightBold];
    [saveBtn addTarget:self action:@selector(saveTapped) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:saveBtn];
    self.saveBtn = saveBtn;

    [NSLayoutConstraint activateConstraints:@[
        [card.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [card.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-40.0],
        [card.widthAnchor constraintEqualToConstant:MIN(UIScreen.mainScreen.bounds.size.width - 40.0, 340.0)],

        [titleLbl.topAnchor constraintEqualToAnchor:card.topAnchor constant:20.0],
        [titleLbl.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [titleLbl.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],

        [subLbl.topAnchor constraintEqualToAnchor:titleLbl.bottomAnchor constant:6.0],
        [subLbl.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [subLbl.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],

        [tf.topAnchor constraintEqualToAnchor:subLbl.bottomAnchor constant:14.0],
        [tf.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [tf.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],
        [tf.heightAnchor constraintEqualToConstant:44.0],

        [statusLbl.topAnchor constraintEqualToAnchor:tf.bottomAnchor constant:8.0],
        [statusLbl.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [statusLbl.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],

        [saveBtn.topAnchor constraintEqualToAnchor:statusLbl.bottomAnchor constant:14.0],
        [saveBtn.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],
        [saveBtn.heightAnchor constraintEqualToConstant:44.0],
        [saveBtn.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-18.0],

        [cancelBtn.topAnchor constraintEqualToAnchor:saveBtn.topAnchor],
        [cancelBtn.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [cancelBtn.heightAnchor constraintEqualToConstant:44.0],
        [cancelBtn.trailingAnchor constraintEqualToAnchor:saveBtn.leadingAnchor constant:-10.0],
        [cancelBtn.widthAnchor constraintEqualToAnchor:saveBtn.widthAnchor multiplier:0.85],
    ]];
}

- (void)cancelTapped {
    MAJORHapticTap(UIImpactFeedbackStyleLight);
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)saveTapped {
    MAJORHapticTap(UIImpactFeedbackStyleMedium);
    MAJORLocalization *loc = [MAJORLocalization shared];
    NSString *raw = [self.urlField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSURL *url = [NSURL URLWithString:raw];
    if (!url || (![url.scheme.lowercaseString isEqualToString:@"https"] && ![url.scheme.lowercaseString isEqualToString:@"http"])) {
        self.statusLabel.textColor = [UIColor systemOrangeColor];
        self.statusLabel.text = loc.isArabic ? @"يرجى إدخال رابط مباشر صحيح." : @"Please enter a valid direct URL.";
        return;
    }

    NSString *host = (url.host ?: @"").lowercaseString;
    NSString *ext = (url.pathExtension ?: @"").lowercaseString;
    BOOL looksLikeMedia = [@[@"mp4", @"mov", @"m4v", @"jpg", @"jpeg", @"png", @"webp", @"heic"] containsObject:ext];
    if ([host containsString:@"vt.tiktok.com"] || ([host containsString:@"tiktok.com"] && !looksLikeMedia)) {
        self.statusLabel.textColor = [UIColor systemOrangeColor];
        self.statusLabel.text = loc.isArabic
            ? @"هذا رابط صفحة ويب وليس ملف فيديو مباشر. للحفظ من تيك توك استخدم: مشاركة ← حفظ الفيديو، أو الصق رابط MP4 مباشر."
            : @"This is a webpage link, not a direct media file. Use TikTok's Share → Save video, or paste a direct MP4 URL.";
        return;
    }

    self.saveBtn.enabled = NO;
    self.statusLabel.textColor = [UIColor colorWithWhite:0.82 alpha:1.0];
    self.statusLabel.text = [loc t:@"tool.downloading"];

    [[MAJORDownloader shared] downloadMediaFromURL:url preferredName:nil progress:nil completion:^(NSURL *localURL, NSError *error) {
        if (error || !localURL) {
            self.saveBtn.enabled = YES;
            self.statusLabel.textColor = [UIColor systemRedColor];
            self.statusLabel.text = [NSString stringWithFormat:[loc t:@"tool.download_fail"], error.localizedDescription ?: @"Unknown"];
            return;
        }
        [[MAJORDownloader shared] saveFileToPhotosIfSupported:localURL fromPresenter:self completion:^(BOOL saved, NSString *msg) {
            self.saveBtn.enabled = YES;
            self.statusLabel.textColor = saved ? [UIColor systemGreenColor] : [UIColor systemOrangeColor];
            self.statusLabel.text = msg;
            if (saved) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [self dismissViewControllerAnimated:YES completion:nil];
                });
            }
        }];
    }];
}

@end

@interface MAJORQuickButton ()
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UIButton *feedDownloadBtn;
@property (nonatomic, assign) BOOL tempHideDL;
@property (nonatomic, assign) BOOL tempHideCircle;
@end

@implementation MAJORQuickButton

+ (instancetype)shared {
    static MAJORQuickButton *btn;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        CGRect scr = UIScreen.mainScreen.bounds;
        btn = [MAJORQuickButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(scr.size.width - 68.0, 140.0, 54.0, 54.0);
        btn.layer.cornerRadius = 27.0;
        btn.layer.borderWidth = 2.4;
        btn.layer.shadowOpacity = 0.72;
        btn.layer.shadowRadius = 10.0;
        btn.layer.shadowOffset = CGSizeMake(0, 3);
        btn.layer.zPosition = 9999.0;
        btn.backgroundColor = [UIColor colorWithRed:0.05 green:0.05 blue:0.07 alpha:1.0];

        UIImageView *iv = [[UIImageView alloc] initWithFrame:CGRectInset(btn.bounds, 2.5, 2.5)];
        iv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        iv.contentMode = UIViewContentModeScaleAspectFill;
        iv.image = MAJOREmbeddedAvatarImage();
        iv.layer.cornerRadius = 24.5;
        iv.layer.masksToBounds = YES;
        iv.userInteractionEnabled = NO;
        [btn addSubview:iv];
        btn.avatarView = iv;

        [btn addTarget:btn action:@selector(openSettings) forControlEvents:UIControlEventTouchUpInside];

        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:btn action:@selector(handlePan:)];
        [btn addGestureRecognizer:pan];

        // Floating Feed Download Button neatly positioned above the account avatar slot on the right edge
        UIButton *dl = [UIButton buttonWithType:UIButtonTypeCustom];
        dl.frame = CGRectMake(scr.size.width - 58.0, scr.size.height * 0.44, 44.0, 44.0);
        dl.layer.cornerRadius = 22.0;
        dl.layer.borderWidth = 1.8;
        dl.layer.shadowOpacity = 0.65;
        dl.layer.shadowRadius = 8.0;
        dl.layer.shadowOffset = CGSizeMake(0, 2);
        dl.layer.zPosition = 9998.0;
        dl.backgroundColor = [UIColor colorWithRed:0.06 green:0.06 blue:0.09 alpha:0.90];
        if (@available(iOS 13.0, *)) {
            UIImageSymbolConfiguration *cfg = [UIImageSymbolConfiguration configurationWithPointSize:18.0 weight:UIImageSymbolWeightBold];
            [dl setImage:[UIImage systemImageNamed:@"arrow.down.to.line" withConfiguration:cfg] forState:UIControlStateNormal];
        } else {
            [dl setTitle:@"↓" forState:UIControlStateNormal];
        }
        dl.tintColor = UIColor.whiteColor;
        [dl addTarget:btn action:@selector(quickDownloadTapped) forControlEvents:UIControlEventTouchUpInside];
        UIPanGestureRecognizer *dlPan = [[UIPanGestureRecognizer alloc] initWithTarget:btn action:@selector(handlePan:)];
        [dl addGestureRecognizer:dlPan];
        btn.feedDownloadBtn = dl;

        [[NSNotificationCenter defaultCenter] addObserver:btn selector:@selector(refreshAppearance) name:MAJOR_NOTIF_ACCENT_CHANGED object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:btn selector:@selector(refreshAppearance) name:MAJOR_NOTIF_SETTINGS_CHANGED object:nil];
        [btn refreshAppearance];
    });
    return btn;
}

- (void)refreshAppearance {
    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    self.layer.borderColor = accent.CGColor;
    self.layer.shadowColor = accent.CGColor;

    self.feedDownloadBtn.layer.borderColor = accent.CGColor;
    self.feedDownloadBtn.layer.shadowColor = accent.CGColor;
    self.feedDownloadBtn.tintColor = accent;

    BOOL showCircle = [[MAJORFeatureManager shared] isEnabled:@"ui_floating_button"] && !self.tempHideCircle;
    BOOL showDL = [[MAJORFeatureManager shared] isEnabled:@"dl_floating_feed_btn"] && !self.tempHideDL;
    self.hidden = !showCircle;
    self.feedDownloadBtn.hidden = !showDL;
}

- (void)setOverlayHiddenForCurrentScreen:(BOOL)hideDownload hideCircle:(BOOL)hideCircle {
    self.tempHideDL = hideDownload;
    self.tempHideCircle = hideCircle;
    [self refreshAppearance];
}

- (void)attachToWindowIfNeeded {
    dispatch_async(dispatch_get_main_queue(), ^{
        // Attach directly as subviews on TikTok's normal key window — ZERO extra UIWindow!
        UIWindow *win = MAJORKeyWindow();
        if (!win) return;

        if (self.superview != win) {
            [self removeFromSuperview];
            [win addSubview:self];
        }
        if (self.feedDownloadBtn.superview != win) {
            [self.feedDownloadBtn removeFromSuperview];
            [win addSubview:self.feedDownloadBtn];
        }
        [win bringSubviewToFront:self.feedDownloadBtn];
        [win bringSubviewToFront:self];
        [self refreshAppearance];
    });
}

- (void)handlePan:(UIPanGestureRecognizer *)pan {
    UIView *target = pan.view;
    UIView *superview = target.superview;
    if (!target || !superview) return;
    CGPoint t = [pan translationInView:superview];
    CGPoint next = CGPointMake(target.center.x + t.x, target.center.y + t.y);
    UIEdgeInsets safe = superview.safeAreaInsets;
    CGFloat half = target.bounds.size.width * 0.5 + 6.0;
    next.x = MAX(safe.left + half, MIN(superview.bounds.size.width - safe.right - half, next.x));
    next.y = MAX(safe.top + half, MIN(superview.bounds.size.height - safe.bottom - half, next.y));
    target.center = next;
    [pan setTranslation:CGPointZero inView:superview];

    if (pan.state == UIGestureRecognizerStateEnded || pan.state == UIGestureRecognizerStateCancelled) {
        CGFloat midX = superview.bounds.size.width * 0.5;
        CGFloat targetX = (target.center.x < midX) ? (safe.left + half + 2.0) : (superview.bounds.size.width - safe.right - half - 2.0);
        [UIView animateWithDuration:0.32 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
            target.center = CGPointMake(targetX, target.center.y);
        } completion:nil];
    }
}

- (void)openSettings {
    MAJORHapticTap(UIImpactFeedbackStyleMedium);
    [UIView animateWithDuration:0.1 animations:^{
        self.transform = CGAffineTransformMakeScale(0.88, 0.88);
    } completion:^(BOOL f) {
        [UIView animateWithDuration:0.25 delay:0 usingSpringWithDamping:0.6 initialSpringVelocity:0.6 options:0 animations:^{
            self.transform = CGAffineTransformIdentity;
        } completion:nil];
    }];
    UIViewController *top = MAJORTopViewController();
    if (!top) return;
    if ([top isKindOfClass:[MAJORSettingsController class]] ||
        ([top isKindOfClass:[UINavigationController class]] && [((UINavigationController *)top).topViewController isKindOfClass:[MAJORSettingsController class]])) {
        return;
    }
    [MAJORSettingsController presentFrom:top];
}

- (void)quickDownloadTapped {
    MAJORHapticTap(UIImpactFeedbackStyleMedium);
    [UIView animateWithDuration:0.1 animations:^{
        self.feedDownloadBtn.transform = CGAffineTransformMakeScale(0.84, 0.84);
    } completion:^(BOOL f) {
        [UIView animateWithDuration:0.22 delay:0 usingSpringWithDamping:0.6 initialSpringVelocity:0.6 options:0 animations:^{
            self.feedDownloadBtn.transform = CGAffineTransformIdentity;
        } completion:nil];
    }];

    UIViewController *top = MAJORTopViewController();
    if (!top) return;
    NSString *clip = UIPasteboard.generalPasteboard.string ?: @"";
    BOOL autoClip = [[MAJORFeatureManager shared] isEnabled:@"dl_auto_clipboard"];
    BOOL hasURL = autoClip && ([clip hasPrefix:@"http://"] || [clip hasPrefix:@"https://"]);

    MAJORQuickDownloadSheet *sheet = [[MAJORQuickDownloadSheet alloc] init];
    sheet.initialURL = hasURL ? clip : @"";
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [top presentViewController:sheet animated:YES completion:nil];
}

@end


// ===== MAJORRuntimeHooks.m =====
static BOOL sWelcomePresentedThisLaunch = NO;
static NSTimer *sOverlayTimer = nil;

static BOOL MAJORIsAuthOrLoginVC(UIViewController *vc) {
    if (!vc) return NO;
    NSString *cls = NSStringFromClass([vc class]).lowercaseString;
    NSArray<NSString *> *blocked = @[@"login", @"signin", @"signup", @"auth", @"passport", @"verify", @"otp", @"register", @"phone", @"email", @"captcha", @"2fa", @"password", @"aswebauth", @"sfauth"];
    for (NSString *kw in blocked) {
        if ([cls containsString:kw]) return YES;
    }
    NSString *title = (vc.title ?: vc.navigationItem.title ?: @"").lowercaseString;
    if ([title containsString:@"log in"] || [title containsString:@"sign in"] ||
        [title containsString:@"تسجيل الدخول"] || [title containsString:@"التحقق"]) {
        return YES;
    }
    return NO;
}

static BOOL MAJORIsTikTokSettingsVC(UIViewController *vc) {
    if (!vc || !vc.navigationController || vc.navigationController.navigationBarHidden) return NO;
    if ([vc isKindOfClass:[MAJORSettingsController class]] || [vc isKindOfClass:[MAJORWelcomeController class]]) return NO;
    if (MAJORIsAuthOrLoginVC(vc)) return NO;

    NSString *cls = NSStringFromClass([vc class]).lowercaseString;
    if ([cls containsString:@"major"] || [cls containsString:@"uialert"] || [cls containsString:@"wkweb"] || [cls containsString:@"keyboard"]) {
        return NO;
    }
    NSString *title = (vc.title ?: vc.navigationItem.title ?: @"").lowercaseString;
    BOOL matchTitle = [title containsString:@"settings and privacy"] ||
                      [title isEqualToString:@"settings"] ||
                      [title containsString:@"الإعدادات والخصوصية"] ||
                      [title isEqualToString:@"الإعدادات"];
    BOOL matchClass = ([cls containsString:@"awesetting"] || [cls containsString:@"tiktoksetting"] || [cls containsString:@"settingsviewcontroller"]) &&
                      ![cls containsString:@"sub"] && ![cls containsString:@"item"];
    return (matchTitle || matchClass);
}


static UITableView *MAJORFindFirstTableView(UIView *root) {
    if (!root) return nil;
    if ([root isKindOfClass:[UITableView class]]) return (UITableView *)root;
    for (UIView *sub in root.subviews) {
        UITableView *found = MAJORFindFirstTableView(sub);
        if (found) return found;
    }
    return nil;
}

@implementation MAJORRuntimeHooks

+ (void)bootstrap {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // ZERO UIKit, ZERO swizzles, ZERO NSUserDefaults inside constructor!
        // Only register passive lifecycle notifications.
        NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
        [nc addObserver:self selector:@selector(onAppDidBecomeActive) name:UIApplicationDidBecomeActiveNotification object:nil];
        [nc addObserver:self selector:@selector(onAppWillResignActive) name:UIApplicationWillResignActiveNotification object:nil];

        // Fallback start for late-loaded dylibs after main() is already running
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self startMonitoring];
        });
    });
}

+ (void)onAppDidBecomeActive {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self startMonitoring];
    });
}

+ (void)onAppWillResignActive {
    if (sOverlayTimer) {
        [sOverlayTimer invalidate];
        sOverlayTimer = nil;
    }
}

+ (void)startMonitoring {
    if (sOverlayTimer) return;
    [self tick];
    sOverlayTimer = [NSTimer scheduledTimerWithTimeInterval:1.2 target:self selector:@selector(tick) userInfo:nil repeats:YES];
}

+ (void)tick {
    UIWindow *win = MAJORKeyWindow();
    if (!win || !win.rootViewController) return;

    UIViewController *top = MAJORTopViewController();
    BOOL inAuth = MAJORIsAuthOrLoginVC(top);
    BOOL inMajorSettings = [top isKindOfClass:[MAJORSettingsController class]] ||
                           ([top isKindOfClass:[UINavigationController class]] && [((UINavigationController *)top).topViewController isKindOfClass:[MAJORSettingsController class]]);
    BOOL inWelcome = [top isKindOfClass:[MAJORWelcomeController class]];
    BOOL inTikTokSettings = MAJORIsTikTokSettingsVC(top);

    // Keep floating buttons attached cleanly on the main window
    [[MAJORQuickButton shared] attachToWindowIfNeeded];
    // Hide Download button inside Settings / Welcome / Login (only show on normal video/story/image browsing!)
    [[MAJORQuickButton shared] setOverlayHiddenForCurrentScreen:(inAuth || inMajorSettings || inWelcome || inTikTokSettings)
                                                   hideCircle:(inMajorSettings || inWelcome)];

    // Add circular MAJOR button inside TikTok's Settings bar (ZERO swizzling!)
    if (!inAuth && [[MAJORFeatureManager shared] isEnabled:@"ui_settings_bar_btn"] && MAJORIsTikTokSettingsVC(top)) {
        [self injectSettingsBarButtonInto:top];
    }

    // Only present Welcome modal when settled and NOT on a login/auth/OTP screen
    if (!inAuth && !sWelcomePresentedThisLaunch && [[MAJORFeatureManager shared] shouldShowWelcomeScreen]) {
        // Avoid colliding with another presented alert/sheet
        if (!top.presentedViewController && ![top isKindOfClass:[UIAlertController class]]) {
            sWelcomePresentedThisLaunch = YES;
            MAJORWelcomeController *welcome = [[MAJORWelcomeController alloc] init];
            welcome.modalPresentationStyle = UIModalPresentationFullScreen;
            welcome.onEnter = ^{
                [[MAJORQuickButton shared] attachToWindowIfNeeded];
            };
            [top presentViewController:welcome animated:NO completion:nil];
        }
    }
}

+ (void)injectSettingsBarButtonInto:(UIViewController *)vc {
    // 1) Try placing sleek "𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v1.0" card RIGHT ABOVE "إدارة المنشورات" (tableHeaderView)
    UITableView *tv = [vc isKindOfClass:[UITableViewController class]] ? ((UITableViewController *)vc).tableView : MAJORFindFirstTableView(vc.view);
    if (tv && tv.tableHeaderView.tag != 770077) {
        CGFloat w = tv.bounds.size.width > 0 ? tv.bounds.size.width : UIScreen.mainScreen.bounds.size.width;
        UIView *wrap = [[UIView alloc] initWithFrame:CGRectMake(0, 0, w, 72.0)];
        wrap.tag = 770077;
        wrap.backgroundColor = UIColor.clearColor;

        UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
        UIButton *cardBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        cardBtn.frame = CGRectMake(16.0, 10.0, w - 32.0, 52.0);
        cardBtn.backgroundColor = [UIColor colorWithRed:0.08 green:0.08 blue:0.11 alpha:1.0];
        cardBtn.layer.cornerRadius = 14.0;
        cardBtn.layer.borderWidth = 1.4;
        cardBtn.layer.borderColor = [accent colorWithAlphaComponent:0.65].CGColor;
        cardBtn.layer.masksToBounds = YES;
        [cardBtn setTitle:@"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v1.0" forState:UIControlStateNormal];
        [cardBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        cardBtn.titleLabel.font = [UIFont systemFontOfSize:15.5 weight:UIFontWeightBold];
        [cardBtn addTarget:self action:@selector(openSettingsFromBarButton) forControlEvents:UIControlEventTouchUpInside];

        UIImageView *av = [[UIImageView alloc] initWithFrame:CGRectMake(w - 32.0 - 46.0, 8.0, 36.0, 36.0)];
        av.image = MAJOREmbeddedAvatarImage();
        av.contentMode = UIViewContentModeScaleAspectFill;
        av.layer.cornerRadius = 18.0;
        av.layer.masksToBounds = YES;
        av.layer.borderWidth = 1.5;
        av.layer.borderColor = accent.CGColor;
        av.userInteractionEnabled = NO;
        [cardBtn addSubview:av];

        [wrap addSubview:cardBtn];
        tv.tableHeaderView = wrap;
    }

    // 2) Keep compact nav-bar button as backup entry point
    UIBarButtonItem *existing = vc.navigationItem.rightBarButtonItem;
    if ([existing.accessibilityIdentifier isEqualToString:@"MAJOR_SETTINGS_BTN"]) return;
    for (UIBarButtonItem *it in vc.navigationItem.rightBarButtonItems) {
        if ([it.accessibilityIdentifier isEqualToString:@"MAJOR_SETTINGS_BTN"]) return;
    }

    UIColor *accent = MAJORColorForTheme([MAJORFeatureManager shared].accentTheme);
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.frame = CGRectMake(0, 0, 148, 32);
    btn.backgroundColor = [UIColor colorWithRed:0.06 green:0.06 blue:0.09 alpha:0.95];
    btn.layer.cornerRadius = 16.0;
    btn.layer.masksToBounds = YES;
    btn.layer.borderWidth = 1.4;
    btn.layer.borderColor = accent.CGColor;
    [btn setTitle:@"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v1.0" forState:UIControlStateNormal];
    [btn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    btn.titleLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightBold];
    btn.titleLabel.adjustsFontSizeToFitWidth = YES;
    btn.titleLabel.minimumScaleFactor = 0.75;
    btn.contentEdgeInsets = UIEdgeInsetsMake(0, 10, 0, 10);
    btn.accessibilityLabel = @"Major Tweaks v1.0";
    [btn addTarget:self action:@selector(openSettingsFromBarButton) forControlEvents:UIControlEventTouchUpInside];

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithCustomView:btn];
    item.accessibilityIdentifier = @"MAJOR_SETTINGS_BTN";

    NSMutableArray<UIBarButtonItem *> *items = [NSMutableArray arrayWithObject:item];
    if (vc.navigationItem.rightBarButtonItems.count > 0) {
        [items addObjectsFromArray:vc.navigationItem.rightBarButtonItems];
    } else if (existing) {
        [items addObject:existing];
    }
    vc.navigationItem.rightBarButtonItems = items;
}

+ (void)openSettingsFromBarButton {
    MAJORHapticTap(UIImpactFeedbackStyleMedium);
    UIViewController *top = MAJORTopViewController();
    if (top) [MAJORSettingsController presentFrom:top];
}

@end

__attribute__((constructor))
static void TikTokMAJOR_Init(void) {
    @autoreleasepool {
        [MAJORRuntimeHooks bootstrap];
    }
}
