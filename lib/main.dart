import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const RingerApp());

class RingerApp extends StatelessWidget {
  const RingerApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Directionality(textDirection: TextDirection.rtl, child: HomePage()),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const channel = MethodChannel('ringer');

  Future<void> setMode(BuildContext context, String mode, String done) async {
    String message;
    try {
      final ok = await channel.invokeMethod<bool>('setMode', mode);
      message = ok == true
          ? done
          : 'فعّل إذن "عدم الإزعاج" للتطبيق ثم ارجع واضغط الزر مرة أخرى';
    } catch (e) {
      message = 'تعذر تغيير الوضع على هذا الجهاز';
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Widget button(
    BuildContext context,
    String label,
    IconData icon,
    String mode,
    String done,
  ) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFF424242),
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(72),
        textStyle: const TextStyle(fontSize: 22),
      ),
      onPressed: () => setMode(context, mode, done),
      icon: Icon(icon, size: 30),
      label: Text(label),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFBDBDBD),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              button(
                context,
                'صامت',
                Icons.volume_off,
                'silent',
                'تم تفعيل الوضع الصامت',
              ),
              button(
                context,
                'عام',
                Icons.volume_up,
                'normal',
                'تم تفعيل الوضع العام',
              ),
              button(
                context,
                'هزاز',
                Icons.vibration,
                'vibrate',
                'تم تفعيل وضع الهزاز',
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
