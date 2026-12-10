#import <Cocoa/Cocoa.h>

@interface AppDelegate : NSObject <NSApplicationDelegate>
@property (strong, nonatomic) NSStatusItem *statusItem;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)notification {
    NSLog(@"=== TestStatusBar: Creating status item ===");

    // Create status bar item
    self.statusItem = [[NSStatusBar systemStatusBar] statusItemWithLength:NSVariableStatusItemLength];

    NSLog(@"StatusItem created: %@", self.statusItem);
    NSLog(@"StatusItem button: %@", self.statusItem.button);

    // Set simple text
    self.statusItem.button.title = @"TEST";

    // Also try with an image
    NSImage *image = [NSImage imageNamed:NSImageNameStatusAvailable];
    image.template = YES;
    self.statusItem.button.image = image;

    NSLog(@"Button title set to: %@", self.statusItem.button.title);
    NSLog(@"Button frame: %@", NSStringFromRect(self.statusItem.button.frame));
    NSLog(@"Button isHidden: %d", self.statusItem.button.isHidden);
    NSLog(@"=== Setup complete ===");
}

@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSApplication *app = [NSApplication sharedApplication];
        AppDelegate *delegate = [[AppDelegate alloc] init];
        [app setDelegate:delegate];
        [app run];
    }
    return 0;
}
