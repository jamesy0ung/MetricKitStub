#import <Foundation/Foundation.h>

@protocol MXMetricManagerSubscriber;

@interface MXMetricManager : NSObject
+ (instancetype)sharedManager;
- (void)addSubscriber:(id<MXMetricManagerSubscriber>)subscriber;
- (void)removeSubscriber:(id<MXMetricManagerSubscriber>)subscriber;
@end

@interface MXMetricPayload : NSObject
@end

@interface MXDiagnosticPayload : NSObject
@end

@interface MXUnit : NSObject
@end

@interface MXUnitSignalBars : MXUnit
@end

@protocol MXMetricManagerSubscriber <NSObject>
@optional
- (void)didReceiveMetricPayloads:(NSArray *)payloads;
- (void)didReceiveDiagnosticPayloads:(NSArray *)payloads;
@end

extern id __MXSignpostMetricsSnapshot(void);
