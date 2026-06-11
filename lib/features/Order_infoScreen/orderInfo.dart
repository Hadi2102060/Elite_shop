import 'package:elite_shop/common/Container/rounded_container.dart';
import 'package:elite_shop/common/text/section_heading.dart';
import 'package:elite_shop/features/homescreen/screens/homescreen.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OrderInfoScreen extends StatefulWidget {
  const OrderInfoScreen({super.key});

  @override
  State<OrderInfoScreen> createState() => _OrderInfoScreenState();
}

class _OrderInfoScreenState extends State<OrderInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _address1Ctrl = TextEditingController();
  final _address2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  bool isPlacingOrder = false;
  String _paymentMethod = 'Card';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _address1Ctrl.dispose();
    _address2Ctrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _zipCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final re = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}");
    return re.hasMatch(v) ? null : 'Invalid email';
  }

  Widget _buildTextField({
    TextEditingController? controller,
    String? label,
    TextInputType? keyboardType,
    String? initialValue,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isPlacingOrder = true);

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => isPlacingOrder = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Order placed for ${_nameCtrl.text}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (builder) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Information'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ESizes.defaultSpace),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: ESizes.spaceBtwItems),
                const ESectionHeading(
                  title: 'Shipping Details',
                  showActionButton: false,
                ),
                const SizedBox(height: ESizes.spaceBtwItems),
                ERoundedContainer(
                  padding: const EdgeInsets.all(ESizes.md),
                  backgroundColor: Colors.grey.shade50,
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _nameCtrl,
                        label: 'Full Name',
                        validator: _required,
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      _buildTextField(
                        controller: _emailCtrl,
                        label: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        validator: _validateEmail,
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      _buildTextField(
                        controller: _phoneCtrl,
                        label: 'Phone',
                        keyboardType: TextInputType.phone,
                        validator: _required,
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      _buildTextField(
                        controller: _address1Ctrl,
                        label: 'Address Line 1',
                        validator: _required,
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      _buildTextField(
                        controller: _address2Ctrl,
                        label: 'Address Line 2 (Optional)',
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _cityCtrl,
                              label: 'City',
                              validator: _required,
                            ),
                          ),
                          const SizedBox(width: ESizes.spaceBtwItems),
                          Expanded(
                            child: _buildTextField(
                              controller: _stateCtrl,
                              label: 'State',
                              validator: _required,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _zipCtrl,
                              label: 'ZIP',
                              keyboardType: TextInputType.number,
                              validator: _required,
                            ),
                          ),
                          const SizedBox(width: ESizes.spaceBtwItems),
                          Expanded(
                            child: _buildTextField(
                              controller: TextEditingController(),
                              label: 'Country',
                              initialValue: 'United States',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: ESizes.spaceBtwSections),

                const ESectionHeading(
                  title: 'Payment',
                  showActionButton: false,
                ),
                const SizedBox(height: ESizes.spaceBtwItems),
                ERoundedContainer(
                  padding: const EdgeInsets.all(ESizes.md),
                  backgroundColor: Colors.amber.shade50,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _paymentMethod = 'Card'),
                              child: Row(
                                children: [
                                  Radio<String>(
                                    value: 'Card',
                                    groupValue: _paymentMethod,
                                    onChanged: (v) =>
                                        setState(() => _paymentMethod = v!),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Credit / Debit Card',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _paymentMethod = 'COD'),
                              child: Row(
                                children: [
                                  Radio<String>(
                                    value: 'COD',
                                    groupValue: _paymentMethod,
                                    onChanged: (v) =>
                                        setState(() => _paymentMethod = v!),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Cash on Delivery',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_paymentMethod == 'Card') ...[
                        const SizedBox(height: ESizes.spaceBtwItems),
                        _buildTextField(
                          controller: TextEditingController(),
                          label: 'Card Number',
                          keyboardType: TextInputType.number,
                          validator: _required,
                        ),
                        const SizedBox(height: ESizes.spaceBtwItems),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: TextEditingController(),
                                label: 'Expiry (MM/YY)',
                                keyboardType: TextInputType.datetime,
                                validator: _required,
                              ),
                            ),
                            const SizedBox(width: ESizes.spaceBtwItems),
                            Expanded(
                              child: _buildTextField(
                                controller: TextEditingController(),
                                label: 'CVV',
                                keyboardType: TextInputType.number,
                                validator: _required,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: ESizes.spaceBtwSections),

                const ESectionHeading(
                  title: 'Order Notes',
                  showActionButton: false,
                ),
                const SizedBox(height: ESizes.spaceBtwItems),
                ERoundedContainer(
                  padding: const EdgeInsets.all(ESizes.md),
                  backgroundColor: Colors.purple.shade50,
                  child: TextFormField(
                    controller: _notesCtrl,
                    maxLines: 4,
                    decoration: const InputDecoration.collapsed(
                      hintText: 'Add special instructions (optional)',
                    ),
                  ),
                ),

                const SizedBox(height: ESizes.spaceBtwSections),

                const ESectionHeading(
                  title: 'Order Summary',
                  showActionButton: false,
                ),
                const SizedBox(height: ESizes.spaceBtwItems),
                _buildOrderSummaryCard(),

                const SizedBox(height: ESizes.spaceBtwSections * 2),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildPlaceOrderButton(),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 14 : 12,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 14 : 12,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: isBold ? Colors.blue : Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildOrderSummaryCard() {
    return ERoundedContainer(
      padding: const EdgeInsets.all(ESizes.md),
      backgroundColor: Colors.grey.shade50,
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', '\$170.00'),
          const Divider(height: 16),
          _buildSummaryRow('Shipping', '\$10.00'),
          const Divider(height: 16),
          _buildSummaryRow('Tax (8%)', '\$14.40'),
          const SizedBox(height: 12),
          Container(height: 1, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          _buildSummaryRow('Total', '\$194.40', isBold: true),
        ],
      ),
    );
  }

  Widget _buildPlaceOrderButton() {
    return Container(
      padding: const EdgeInsets.all(ESizes.md),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Total Amount',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$194.40',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: isPlacingOrder ? null : _placeOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                disabledBackgroundColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isPlacingOrder)
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  else
                    const Icon(Iconsax.bag_tick, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    isPlacingOrder ? 'Placing...' : 'Place Order',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
