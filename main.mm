#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@end

@interface WebVC : UIViewController <WKNavigationDelegate>
@property (nonatomic, strong) WKWebView *web;
@property (nonatomic, copy) NSString *urlString;
- (instancetype)initWithURL:(NSString *)url title:(NSString *)title;
@end

@implementation WebVC
- (instancetype)initWithURL:(NSString *)url title:(NSString *)title {
    self = [super init];
    if (self) { self.urlString = url; self.title = title; }
    return self;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    WKWebViewConfiguration *cfg = [[WKWebViewConfiguration alloc] init];
    cfg.allowsInlineMediaPlayback = YES;
    cfg.mediaTypesRequiringUserActionForPlayback = WKAudiovisualMediaTypeNone;
    cfg.websiteDataStore = [WKWebsiteDataStore defaultDataStore];
    self.web = [[WKWebView alloc] initWithFrame:self.view.bounds configuration:cfg];
    self.web.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.web.navigationDelegate = self;
    self.web.customUserAgent = @"Mozilla/5.0 (iPhone; CPU iPhone OS 12_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/12.0 Mobile/15E148 Safari/604.1";
    [self.view addSubview:self.web];
    [self.web loadRequest:[NSURLRequest requestWithURL:[NSURL URLWithString:self.urlString]]];
}
- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)action decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler {
    NSURL *u = action.request.URL;
    if ([u.scheme isEqualToString:@"http"] || [u.scheme isEqualToString:@"https"]) {
        decisionHandler(WKNavigationActionPolicyAllow);
    } else {
        decisionHandler(WKNavigationActionPolicyCancel);
    }
}
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    NSString *js = @"(function(){var s=document.createElement('style');s.innerHTML='[class*=\"app-download\"],[id*=\"app-download\"],.tiktok-app-banner{display:none!important}';document.head.appendChild(s);})();";
    [webView evaluateJavaScript:js completionHandler:nil];
}
@end

@implementation AppDelegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
    self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];

    UITabBarController *tab = [[UITabBarController alloc] init];
    tab.tabBar.barTintColor = [UIColor blackColor];
    tab.tabBar.tintColor = [UIColor whiteColor];
    tab.tabBar.unselectedItemTintColor = [UIColor grayColor];

    WebVC *home = [[WebVC alloc] initWithURL:@"https://www.tiktok.com/" title:@"Home"];
    WebVC *search = [[WebVC alloc] initWithURL:@"https://www.tiktok.com/search" title:@"Search"];
    WebVC *inbox = [[WebVC alloc] initWithURL:@"https://www.tiktok.com/messages" title:@"Inbox"];
    WebVC *profile = [[WebVC alloc] initWithURL:@"https://www.tiktok.com/me" title:@"Profile"];

    NSArray *vcs = @[
        [[UINavigationController alloc] initWithRootViewController:home],
        [[UINavigationController alloc] initWithRootViewController:search],
        [[UINavigationController alloc] initWithRootViewController:inbox],
        [[UINavigationController alloc] initWithRootViewController:profile]
    ];
    [tab setViewControllers:vcs];

    self.window.rootViewController = tab;
    [self.window makeKeyAndVisible];
    return YES;
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
    }
}
