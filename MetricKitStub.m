#import <Foundation/Foundation.h>

@protocol MXMetricManagerSubscriber;

__attribute__((visibility("default")))
id __MXSignpostMetricsSnapshot(void) asm("__MXSignpostMetricsSnapshot");

@interface DummySnapshotter : NSObject
- (void)encodeWithOSLogCoder:(id)coder options:(id)options maxLength:(unsigned long)maxLength;
@end

@implementation DummySnapshotter
- (void)encodeWithOSLogCoder:(id)coder options:(id)options maxLength:(unsigned long)maxLength {
    NSLog(@"[MetricKit Stub] DummySnapshotter ignoring encodeWithOSLogCoder");
}
@end

id __MXSignpostMetricsSnapshot(void) {
    static DummySnapshotter *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DummySnapshotter alloc] init];
        NSLog(@"[MetricKit Stub] __MXSignpostMetricsSnapshot called, returning singleton.");
    });
    return instance;
}

@interface MXMetricManager : NSObject
+ (instancetype)sharedManager;
- (void)addSubscriber:(id<MXMetricManagerSubscriber>)subscriber;
- (void)removeSubscriber:(id<MXMetricManagerSubscriber>)subscriber;
@end

@implementation MXMetricManager
+ (instancetype)sharedManager {
    static MXMetricManager *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[MXMetricManager alloc] init];
        NSLog(@"[MetricKit Stub] MXMetricManager singleton created.");
    });
    return manager;
}
- (void)addSubscriber:(id<MXMetricManagerSubscriber>)subscriber {
    NSLog(@"[MetricKit Stub] MXMetricManager received 'addSubscriber:' call.");
}
- (void)removeSubscriber:(id<MXMetricManagerSubscriber>)subscriber {
    NSLog(@"[MetricKit Stub] MXMetricManager received 'removeSubscriber:' call.");
}
@end

@protocol MXMetricManagerSubscriber <NSObject>
@optional
- (void)didReceiveMetricPayloads:(NSArray *)payloads;
- (void)didReceiveDiagnosticPayloads:(NSArray *)payloads;
@end

@interface MXMetricPayload : NSObject
@end
@implementation MXMetricPayload
@end

@interface MXDiagnosticPayload : NSObject
@end
@implementation MXDiagnosticPayload
@end

@interface MXUnit : NSObject
@end
@implementation MXUnit
@end

@interface MXUnitSignalBars : MXUnit
@end
@implementation MXUnitSignalBars
@end
