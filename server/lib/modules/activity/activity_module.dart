import 'package:dart_orpc/dart_orpc.dart';

import '../../store/store_module.dart';
import 'activity_controller.dart';

@Module(imports: [StoreModule], controllers: [ActivityController])
final class ActivityModule {
  const ActivityModule();
}
