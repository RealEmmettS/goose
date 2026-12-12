// Small, local SF Symbol tiles for the Mac sidebar. Draw once at launch on
// the AppKit thread and let the SDK retain the resulting high-DPI textures.
#import <AppKit/AppKit.h>

size_t goose_sidebar_icon(size_t index, unsigned char *bytes, size_t capacity) {
    @autoreleasepool {
        NSArray *names = @[@"house.fill", @"gearshape.fill", @"circle.lefthalf.filled",
                           @"figure.walk", @"speaker.wave.2.fill", @"desktopcomputer"];
        NSArray *fallback = @[@"H", @"⚙", @"◐", @"↗", @"♪", @"i"];
        const unsigned colors[] = {0xff9227, 0x888992, 0x25262b, 0x31ba6c, 0xf04367, 0x208bfa};
        if (index >= names.count) return 0;
        NSBitmapImageRep *bitmap = [[NSBitmapImageRep alloc]
            initWithBitmapDataPlanes:NULL pixelsWide:80 pixelsHigh:80 bitsPerSample:8
            samplesPerPixel:4 hasAlpha:YES isPlanar:NO colorSpaceName:NSCalibratedRGBColorSpace
            bytesPerRow:0 bitsPerPixel:0];
        if (!bitmap) return 0;
        bitmap.size = NSMakeSize(20, 20);
        [NSGraphicsContext saveGraphicsState];
        [NSGraphicsContext setCurrentContext:[NSGraphicsContext graphicsContextWithBitmapImageRep:bitmap]];
        const unsigned rgb = colors[index];
        NSColor *base = [NSColor colorWithSRGBRed:(rgb >> 16) / 255.
                                           green:((rgb >> 8) & 255) / 255.
                                            blue:(rgb & 255) / 255. alpha:1];
        NSBezierPath *tile = [NSBezierPath bezierPathWithRoundedRect:NSMakeRect(.25,.25,19.5,19.5)
                                                             xRadius:4.6 yRadius:4.6];
        NSGradient *finish = [[NSGradient alloc] initWithStartingColor:
            [base blendedColorWithFraction:.12 ofColor:NSColor.blackColor] endingColor:
            [base blendedColorWithFraction:.18 ofColor:NSColor.whiteColor]];
        [finish drawInBezierPath:tile angle:90];
        [[NSColor colorWithWhite:1 alpha:.28] setStroke];
        tile.lineWidth = .45;
        [tile stroke];
        NSImage *symbol = nil;
        if (@available(macOS 11.0, *)) {
            symbol = [NSImage imageWithSystemSymbolName:names[index] accessibilityDescription:nil];
            NSImageSymbolConfiguration *style = [NSImageSymbolConfiguration configurationWithPointSize:14
                                                                  weight:NSFontWeightSemibold];
            symbol = [symbol imageWithSymbolConfiguration:style];
        }
        if (symbol.size.width > 0 && symbol.size.height > 0) {
            CGFloat size = index == 1 || index == 2 ? 17 : 15;
            CGFloat scale = size / MAX(symbol.size.width, symbol.size.height);
            CGFloat w = symbol.size.width * scale, h = symbol.size.height * scale;
            NSImage *tinted = [NSImage imageWithSize:symbol.size flipped:NO drawingHandler:^BOOL(NSRect bounds) {
                [symbol drawInRect:bounds];
                [NSColor.whiteColor setFill];
                NSRectFillUsingOperation(bounds, NSCompositingOperationSourceIn);
                return YES;
            }];
            [tinted drawInRect:NSMakeRect(10-w/2,10-h/2,w,h)];
        } else {
            NSDictionary *attrs = @{NSFontAttributeName:[NSFont boldSystemFontOfSize:13],
                                    NSForegroundColorAttributeName:NSColor.whiteColor};
            NSSize size = [fallback[index] sizeWithAttributes:attrs];
            [fallback[index] drawAtPoint:NSMakePoint(10-size.width/2,10-size.height/2) withAttributes:attrs];
        }
        [NSGraphicsContext restoreGraphicsState];
        NSData *png = [bitmap representationUsingType:NSBitmapImageFileTypePNG properties:@{}];
        if (!png.length || png.length > capacity) return 0;
        memcpy(bytes, png.bytes, png.length);
        return png.length;
    }
}
