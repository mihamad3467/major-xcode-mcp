#import <UIKit/UIKit.h>

static void ShowWelcomeBanner(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIWindow *window = nil;
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if ([scene isKindOfClass:[UIWindowScene class]] &&
                scene.activationState == UISceneActivationStateForegroundActive) {
                UIWindowScene *ws = (UIWindowScene *)scene;
                for (UIWindow *w in ws.windows) {
                    if (w.isKeyWindow) { window = w; break; }
                }
                if (!window && ws.windows.count > 0) window = ws.windows.firstObject;
                if (window) break;
            }
        }
        if (!window) return;

        UILabel *label = [[UILabel alloc] init];
        label.text = @"شكراً لتثبيت تطبيقنا على جهازك";
        label.textColor = UIColor.whiteColor;
        label.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.82];
        label.font = [UIFont boldSystemFontOfSize:15.0];
        label.textAlignment = NSTextAlignmentCenter;
        label.numberOfLines = 0;
        label.layer.cornerRadius = 12.0;
        label.clipsToBounds = YES;
        label.translatesAutoresizingMaskIntoConstraints = NO;
        [window addSubview:label];

        [NSLayoutConstraint activateConstraints:@[
            [label.topAnchor constraintEqualToAnchor:window.safeAreaLayoutGuide.topAnchor constant:12.0],
            [label.centerXAnchor constraintEqualToAnchor:window.centerXAnchor],
            [label.widthAnchor constraintLessThanOrEqualToAnchor:window.widthAnchor multiplier:0.9],
            [label.heightAnchor constraintGreaterThanOrEqualToConstant:40.0]
        ]];
    });
}

__attribute__((constructor))
static void InitWelcomeBanner(void) {
    [[NSNotificationCenter defaultCenter]
        addObserverForName:UIApplicationDidBecomeActiveNotification
                    object:nil
                     queue:[NSOperationQueue mainQueue]
                usingBlock:^(__unused NSNotification *note) {
                    ShowWelcomeBanner();
                }];
}
