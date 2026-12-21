#import <UIKit/UIKit.h>

static UIWindow *ballWindow;

@interface BallView : UIButton
@end

@implementation BallView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor blackColor];
        self.layer.cornerRadius = 28;
        self.alpha = 0.85;

        UIPanGestureRecognizer *pan =
            [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(move:)];
        [self addGestureRecognizer:pan];
    }
    return self;
}

- (void)move:(UIPanGestureRecognizer *)pan {
    CGPoint p = [pan translationInView:self.superview];
    self.center = CGPointMake(self.center.x + p.x, self.center.y + p.y);
    [pan setTranslation:CGPointZero inView:self.superview];
}
@end

__attribute__((constructor))
static void start(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        CGRect f = CGRectMake(20, 120, 56, 56);
        ballWindow = [[UIWindow alloc] initWithFrame:f];
        ballWindow.windowLevel = UIWindowLevelAlert + 1;

        BallView *ball = [[BallView alloc] initWithFrame:ballWindow.bounds];
        [ballWindow addSubview:ball];
        [ballWindow makeKeyAndVisible];
    });
}
