import 'package:es_flutter/theme.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class Settleup extends StatefulWidget {
  final String payerName;
  final String receiverName;
  final double amount;

  const Settleup({
    super.key,
    required this.payerName,
    required this.receiverName,
    required this.amount,
  });

  @override
  State<Settleup> createState() => _SettleupState();
}

class _SettleupState extends State<Settleup> {
  bool showPaymentOptions = false;

  void shareReminder() {
    final message =
        "${widget.payerName} owes Rs.${widget.amount} to ${widget.receiverName}. Please pay soon 🙂";
    Share.share(message);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/bg flutter.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Settle Up",
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 100),

                // 💸 Payment Info
                Text(
                  "You are paying Rs:${widget.amount} to ${widget.receiverName}",
                  style: TextStyle(
                    fontSize: 18,
                    color: AppTheme.mutedText,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 30),

                // ▼ Select Payment Method ▼
                TextButton(
                  onPressed: () {
                    setState(() {
                      showPaymentOptions = !showPaymentOptions;
                    });
                  },
                  child: Text(
                    showPaymentOptions
                        ? "▲ Hide Payment Methods ▲"
                        : "▼ Select Payment Method ▼",
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontSize: 16,
                    ),
                  ),
                ),

                // 🏦 Payment Options Animated Container
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  height: showPaymentOptions ? 160 : 0,
                  width: showPaymentOptions ? 300 : 0,
                  child: SingleChildScrollView(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.textDark, width: 2),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          TextButton.icon(
                            onPressed: () {},
                            icon: Icon(
                              Icons.payment,
                              color: AppTheme.textLight,
                            ),
                            label: const Text(
                              "UPI",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {},
                            icon: Icon(Icons.paypal, color: AppTheme.textLight),
                            label: const Text(
                              "PayPal",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                // 🔔 Remind Button (Native Share)
                ElevatedButton.icon(
                  onPressed: shareReminder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(
                    Icons.notifications_active,
                    color: Colors.white,
                  ),
                  label: const Text(
                    "Remind",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
