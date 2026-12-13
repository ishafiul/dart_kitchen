import 'package:dart_orpc/dart_orpc.dart';

import 'activity_hub.dart';
import 'kitchen_store.dart';

@Module(
  providers: [KitchenStore, ActivityHub],
  exports: [KitchenStore, ActivityHub],
)
final class StoreModule {
  const StoreModule();
}
