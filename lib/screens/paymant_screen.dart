import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../l10n/strings.dart';
import '../services/app_state.dart';

// ---------- DATA ----------
class SubPlan {
  final String name;
  final int price;
  const SubPlan(this.name, this.price);
}

const List<SubPlan> subPlans = [
  SubPlan('Basic', 29000),
  SubPlan('Premium', 59000),
];

const List<String> payMethods = [
  'QRIS',
  'GoPay',
  'OVO',
  'DANA',
  'Transfer Bank',
  'Kartu Kredit',
];

class PayOrder {
  final String id;
  final SubPlan plan;
  final String method;
  final int total;
  final DateTime time;
  const PayOrder({
    required this.id,
    required this.plan,
    required this.method,
    required this.total,
    required this.time,
  });
}

int feeFor(String method) => method == 'QRIS' ? 0 : 1500;

String rp(int n) {
  final s = n
      .toString()
      .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.');
  return 'Rp$s';
}

String _two(int v) => v.toString().padLeft(2, '0');

String _fmtTime(DateTime t) =>
    '${_two(t.day)}/${_two(t.month)}/${t.year} ${_two(t.hour)}:${_two(t.minute)}';

String _newOrderId() {
  final n = DateTime.now().millisecondsSinceEpoch % 100000000;
  return 'MM${n.toString().padLeft(8, '0')}';
}

// ---------- TERJEMAHAN KHUSUS PEMBAYARAN ----------
const Map<String, Map<String, String>> _s = {
  'id': {
    'next': 'Lanjutkan',
    'confirm': 'Konfirmasi pembayaran',
    'summary': 'Ringkasan pesanan',
    'plan': 'Paket',
    'method': 'Metode',
    'price': 'Harga',
    'fee': 'Biaya layanan',
    'free': 'Gratis',
    'total': 'Total',
    'show_qr': 'Tampilkan kode QRIS',
    'scan_qr': 'Pindai untuk membayar',
    'qr_hint':
        'Buka aplikasi bank atau e-wallet, pilih Scan, lalu arahkan kamera ke kode ini.',
    'valid': 'Berlaku',
    'expired': 'Kode kedaluwarsa. Kembali dan buat transaksi baru.',
    'simulate': 'Simulasikan pembayaran berhasil',
    'cancel_tx': 'Batalkan transaksi',
    'processing': 'Memproses pembayaran…',
    'wait': 'Jangan tutup aplikasi.',
    'done': 'Pembayaran berhasil',
    'order_id': 'No. transaksi',
    'paid_with': 'Dibayar dengan',
    'time': 'Waktu',
    'start': 'Mulai menonton',
  },
  'en': {
    'next': 'Continue',
    'confirm': 'Confirm payment',
    'summary': 'Order summary',
    'plan': 'Plan',
    'method': 'Method',
    'price': 'Price',
    'fee': 'Service fee',
    'free': 'Free',
    'total': 'Total',
    'show_qr': 'Show QRIS code',
    'scan_qr': 'Scan to pay',
    'qr_hint':
        'Open your bank or e-wallet app, choose Scan, then point the camera at this code.',
    'valid': 'Valid for',
    'expired': 'Code expired. Go back and start a new transaction.',
    'simulate': 'Simulate successful payment',
    'cancel_tx': 'Cancel transaction',
    'processing': 'Processing payment…',
    'wait': 'Please keep the app open.',
    'done': 'Payment successful',
    'order_id': 'Order no.',
    'paid_with': 'Paid with',
    'time': 'Time',
    'start': 'Start watching',
  },
  'ms': {
    'next': 'Teruskan',
    'confirm': 'Sahkan pembayaran',
    'summary': 'Ringkasan pesanan',
    'plan': 'Pelan',
    'method': 'Kaedah',
    'price': 'Harga',
    'fee': 'Caj perkhidmatan',
    'free': 'Percuma',
    'total': 'Jumlah',
    'show_qr': 'Papar kod QRIS',
    'scan_qr': 'Imbas untuk membayar',
    'qr_hint':
        'Buka aplikasi bank atau e-dompet, pilih Imbas, kemudian halakan kamera ke kod ini.',
    'valid': 'Sah selama',
    'expired': 'Kod tamat tempoh. Kembali dan buat transaksi baharu.',
    'simulate': 'Simulasi pembayaran berjaya',
    'cancel_tx': 'Batalkan transaksi',
    'processing': 'Memproses pembayaran…',
    'wait': 'Jangan tutup aplikasi.',
    'done': 'Pembayaran berjaya',
    'order_id': 'No. transaksi',
    'paid_with': 'Dibayar dengan',
    'time': 'Masa',
    'start': 'Mula menonton',
  },
};

String _p(BuildContext c, String k) {
  c.dependOnInheritedWidgetOfExactType<LangScope>(); // ikut ganti bahasa
  final l = AppState.instance.lang;
  return _s[l]?[k] ?? _s['id']![k] ?? k;
}

// ---------- WIDGET BANTU ----------
class _Line extends StatelessWidget {
  final String label, value;
  final bool bold;
  const _Line(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 130,
          child: Text(label,
              style: TextStyle(
                  color: Colors.white60,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        ),
        Expanded(
          child: Text(value,
              style: TextStyle(
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                color: bold ? Theme.of(context).colorScheme.primary : null,
              )),
        ),
      ]),
    );
  }
}

class _Box extends StatelessWidget {
  final List<Widget> children;
  const _Box(this.children);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF211C2E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(children: children),
      );
}

Widget _bigButton(String label, VoidCallback? onTap, {bool outlined = false}) {
  const pad = EdgeInsets.symmetric(vertical: 16);
  if (outlined) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: pad,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onTap,
      child: Text(label),
    );
  }
  return FilledButton(
    style: FilledButton.styleFrom(padding: pad),
    onPressed: onTap,
    child: Text(label),
  );
}

// ---------- 1) PILIH PAKET & METODE ----------
class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});
  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _plan = 1;
  int _method = 0;

  Widget _option(String title, String? sub, bool selected, VoidCallback onTap) {
    final primary = Theme.of(context).colorScheme.primary;
    return Card(
      color: const Color(0xFF211C2E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: selected ? primary : Colors.transparent),
      ),
      child: ListTile(
        title: Text(title),
        subtitle: sub == null ? null : Text(sub),
        trailing: Icon(
            selected ? Icons.check_circle : Icons.radio_button_unchecked,
            color: selected ? primary : null),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('subscription'))),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(context.tr('choose_plan'),
            style: Theme.of(context).textTheme.titleMedium),
        for (var i = 0; i < subPlans.length; i++)
          _option(
              subPlans[i].name,
              '${rp(subPlans[i].price)}${context.tr('per_month')}',
              _plan == i,
              () => setState(() => _plan = i)),
        const SizedBox(height: 16),
        Text(context.tr('pay_method'),
            style: Theme.of(context).textTheme.titleMedium),
        for (var i = 0; i < payMethods.length; i++)
          _option(payMethods[i], null, _method == i,
              () => setState(() => _method = i)),
        const SizedBox(height: 16),
        _bigButton(
          _p(context, 'next'),
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CheckoutScreen(
                plan: subPlans[_plan],
                method: payMethods[_method],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

// ---------- 2) KONFIRMASI PEMBAYARAN ----------
class CheckoutScreen extends StatelessWidget {
  final SubPlan plan;
  final String method;
  const CheckoutScreen({super.key, required this.plan, required this.method});

  void _confirm(BuildContext context) {
    final order = PayOrder(
      id: _newOrderId(),
      plan: plan,
      method: method,
      total: plan.price + feeFor(method),
      time: DateTime.now(),
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => method == 'QRIS'
            ? QrisScreen(order: order)
            : ProcessingScreen(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fee = feeFor(method);
    final total = plan.price + fee;
    return Scaffold(
      appBar: AppBar(title: Text(_p(context, 'confirm'))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text(_p(context, 'summary'),
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        _Box([
          _Line(_p(context, 'plan'), 'MeloMovie ${plan.name}'),
          _Line(_p(context, 'method'), method),
          _Line(_p(context, 'price'), rp(plan.price)),
          _Line(_p(context, 'fee'), fee == 0 ? _p(context, 'free') : rp(fee)),
          const Divider(),
          _Line(_p(context, 'total'), rp(total), bold: true),
        ]),
        const SizedBox(height: 24),
        _bigButton(
          method == 'QRIS'
              ? _p(context, 'show_qr')
              : '${context.tr('pay')} ${rp(total)}',
          () => _confirm(context),
        ),
      ]),
    );
  }
}

// ---------- 3) KODE QRIS ----------
class QrisScreen extends StatefulWidget {
  final PayOrder order;
  const QrisScreen({super.key, required this.order});
  @override
  State<QrisScreen> createState() => _QrisScreenState();
}

class _QrisScreenState extends State<QrisScreen> {
  int _left = 15 * 60; // 15 menit
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 0) {
        t.cancel();
        return;
      }
      setState(() => _left--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _clock => '${_two(_left ~/ 60)}:${_two(_left % 60)}';

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    final expired = _left <= 0;
    return Scaffold(
      appBar: AppBar(title: const Text('QRIS')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Center(
          child: Text(_p(context, 'scan_qr'),
              style: Theme.of(context).textTheme.titleMedium),
        ),
        const SizedBox(height: 14),
        Center(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              QrImageView(
                // TODO: ganti dengan string QRIS asli dari Midtrans/Xendit
                data: 'MELOMOVIE|QRIS|${o.id}|${o.total}',
                version: QrVersions.auto,
                size: 220,
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 6),
              const Text('QRIS · MeloMovie',
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.w800)),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(rp(o.total),
              style:
                  const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 6),
        Center(
          child: expired
              ? Text(_p(context, 'expired'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.redAccent))
              : Text.rich(TextSpan(children: [
                  TextSpan(
                      text: '${_p(context, 'valid')} ',
                      style: const TextStyle(color: Colors.white60)),
                  TextSpan(
                      text: _clock,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary)),
                ])),
        ),
        const SizedBox(height: 12),
        Text(_p(context, 'qr_hint'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white60, height: 1.4)),
        const SizedBox(height: 20),
        // Di aplikasi asli, tombol ini diganti pengecekan status dari server.
        _bigButton(
          _p(context, 'simulate'),
          expired
              ? null
              : () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => ProcessingScreen(order: o)),
                  ),
        ),
        const SizedBox(height: 10),
        _bigButton(_p(context, 'cancel_tx'), () => Navigator.pop(context),
            outlined: true),
      ]),
    );
  }
}

// ---------- 4) MEMPROSES ----------
class ProcessingScreen extends StatefulWidget {
  final PayOrder order;
  const ProcessingScreen({super.key, required this.order});
  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      AppState.instance.activate(widget.order.plan.name);
      // Hapus semua halaman pembayaran, sisakan halaman utama (navbar)
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => SuccessScreen(order: widget.order)),
        (r) => r.isFirst,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const SizedBox(
              width: 56,
              height: 56,
              child: CircularProgressIndicator(strokeWidth: 5),
            ),
            const SizedBox(height: 24),
            Text(_p(context, 'processing'),
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(_p(context, 'wait'),
                style: const TextStyle(color: Colors.white60)),
          ]),
        ),
      ),
    );
  }
}

// ---------- 5) TRANSAKSI SELESAI ----------
class SuccessScreen extends StatelessWidget {
  final PayOrder order;
  const SuccessScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(24), children: [
            const SizedBox(height: 50),
            Center(
              child: Container(
                width: 84,
                height: 84,
                decoration:
                    BoxDecoration(shape: BoxShape.circle, color: primary),
                child: const Icon(Icons.check,
                    size: 52, color: Color(0xFF1A1200)),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(_p(context, 'done'),
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(
                  '${context.tr('sub_ok')} · MeloMovie ${order.plan.name}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white60)),
            ),
            const SizedBox(height: 22),
            _Box([
              _Line(_p(context, 'order_id'), order.id),
              _Line(_p(context, 'paid_with'), order.method),
              _Line(_p(context, 'total'), rp(order.total)),
              _Line(_p(context, 'time'), _fmtTime(order.time)),
            ]),
            const SizedBox(height: 24),
            _bigButton(_p(context, 'start'),
                () => Navigator.popUntil(context, (r) => r.isFirst)),
          ]),
        ),
      ),
    );
  }
}
