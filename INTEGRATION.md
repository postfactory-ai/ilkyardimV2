# İlk Yardım V2 – Flagship Icon Pack (Style C)

This pack contains **14 Apple Health–style micro-illustration WebP icons** and two stable Flutter widgets.

## Files
- `assets/icons/medical_scene/*.webp` (14 icons)
- `lib/src/widgets/premium_medical_icon.dart`
- `lib/src/widgets/pressable_scale.dart`

## Add assets to pubspec.yaml
```yaml
flutter:
  assets:
    - assets/icons/medical_scene/
```

## Use in card UI
```dart
import 'package:ilkyardim_v2/src/widgets/premium_medical_icon.dart';

PremiumMedicalIcon(
  asset: 'assets/icons/medical_scene/cpr.webp',
  size: 52,
)
```

## Optional: press animation
```dart
import 'package:ilkyardim_v2/src/widgets/pressable_scale.dart';

PressableScale(
  onTap: () {},
  child: yourCard,
)
```

## Icon mapping
- first_aid: assets/icons/medical_scene/first_aid.webp
- assessment: assets/icons/medical_scene/assessment.webp
- cpr: assets/icons/medical_scene/cpr.webp
- airway: assets/icons/medical_scene/airway.webp
- bleeding: assets/icons/medical_scene/bleeding.webp
- injury: assets/icons/medical_scene/injury.webp
- burn: assets/icons/medical_scene/burn.webp
- fracture: assets/icons/medical_scene/fracture.webp
- consciousness: assets/icons/medical_scene/consciousness.webp
- poisoning: assets/icons/medical_scene/poisoning.webp
- bite: assets/icons/medical_scene/bite.webp
- foreign_body: assets/icons/medical_scene/foreign_body.webp
- drowning: assets/icons/medical_scene/drowning.webp
- transport: assets/icons/medical_scene/transport.webp
