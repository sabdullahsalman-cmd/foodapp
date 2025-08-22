import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class OrderSuccessPage extends StatefulWidget {
  final double orderTotal;
  final String customerName;
  final String customerEmail;
  final String customerCity;

  const OrderSuccessPage({
    Key? key,
    required this.orderTotal,
    required this.customerName,
    required this.customerEmail,
    required this.customerCity,
  }) : super(key: key);

  @override
  _OrderSuccessPageState createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _bounceController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _bounceAnimation;

  String orderId = '';
  String estimatedDelivery = '30-45 mins';

  @override
  void initState() {
    super.initState();

    // Generate random order ID
    orderId = 'FD${Random().nextInt(999999999).toString().padLeft(9, '0')}';

    // Initialize animations
    _animationController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    _bounceController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    _bounceAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _bounceController,
      curve: Curves.elasticInOut,
    ));

    // Start animations
    _animationController.forward();

    // Bounce animation loop
    Future.delayed(Duration(milliseconds: 1000), () {
      _bounceController.repeat(reverse: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Confirmation",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.white),
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.2,
            colors: [
              Color(0xFF3E1F47),
              Color(0xFF0D7377),
            ],
            stops: [0.3, 1.0],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 100),

            // Progress Indicator
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _buildStepIndicator(0, 'Cart', true),
                  Expanded(child: _buildProgressLine(true)),
                  _buildStepIndicator(1, 'Delivery', true),
                  Expanded(child: _buildProgressLine(true)),
                  _buildStepIndicator(2, 'Payment', true),
                ],
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Order Success Card
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimation.value,
                          child: Opacity(
                            opacity: _fadeAnimation.value,
                            child: Container(
                              padding: EdgeInsets.all(30),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.amberAccent.withOpacity(0.3),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.amberAccent.withOpacity(0.2),
                                    blurRadius: 20,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // Success Animation/Illustration
                                  AnimatedBuilder(
                                    animation: _bounceAnimation,
                                    builder: (context, child) {
                                      return Transform.scale(
                                        scale: _bounceAnimation.value,
                                        child: Container(
                                          width: 120,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.amberAccent,
                                                Colors.amber[700]!,
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.amberAccent.withOpacity(0.4),
                                                blurRadius: 20,
                                                offset: Offset(0, 10),
                                              ),
                                            ],
                                          ),
                                          child: Icon(
                                            Icons.check,
                                            size: 60,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                                  SizedBox(height: 24),

                                  Text(
                                    'Order Successful!',
                                    style: GoogleFonts.poppins(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.amberAccent,
                                    ),
                                  ),

                                  SizedBox(height: 12),

                                  Text(
                                    'Thank you ${widget.customerName.split(' ')[0]}! Your delicious Pakistani food is being prepared and will be delivered to ${widget.customerCity} shortly.',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      color: Colors.white70,
                                      height: 1.5,
                                    ),
                                  ),

                                  SizedBox(height: 30),

                                  // Order Details
                                  Container(
                                    padding: EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.amberAccent.withOpacity(0.2),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        _buildOrderDetail('Order Number', orderId),
                                        SizedBox(height: 12),
                                        _buildOrderDetail('Total Amount', 'PKR ${widget.orderTotal.toStringAsFixed(0)}'),
                                        SizedBox(height: 12),
                                        _buildOrderDetail('Estimated Delivery', estimatedDelivery),
                                        SizedBox(height: 12),
                                        _buildOrderDetail('Delivery City', widget.customerCity),
                                        SizedBox(height: 12),
                                        _buildOrderDetail('Payment Status', 'Cash on Delivery'),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: 24),

                                  // Food Icons Animation
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _buildFoodIcon('🍛', 0), // Biryani
                                      SizedBox(width: 16),
                                      _buildFoodIcon('🍖', 200), // Karahi
                                      SizedBox(width: 16),
                                      _buildFoodIcon('🍢', 400), // Tikka
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 30),

                    // Action Buttons
                    _buildActionButton(
                      icon: Icons.location_on,
                      label: 'Track Your Order',
                      color: Colors.amberAccent,
                      textColor: Colors.black,
                      onPressed: () {
                        _showTrackingDialog(context);
                      },
                    ),

                    SizedBox(height: 16),

                    _buildActionButton(
                      icon: Icons.receipt_long,
                      label: 'View Order Details',
                      color: Colors.transparent,
                      textColor: Colors.amberAccent,
                      onPressed: () {
                        _showOrderDetailsDialog(context);
                      },
                      isOutlined: true,
                    ),

                    SizedBox(height: 16),

                    _buildActionButton(
                      icon: Icons.restaurant_menu,
                      label: 'Order Again',
                      color: Colors.transparent,
                      textColor: Colors.white70,
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      isOutlined: true,
                    ),

                    SizedBox(height: 30),

                    // Help Section
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.amberAccent.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.headset_mic,
                              color: Colors.greenAccent,
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Need Help?',
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Contact our support team for any assistance',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.white54,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: Colors.amberAccent,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.amberAccent,
              width: 2,
            ),
          ),
          child: Icon(Icons.check, color: Colors.black, size: 16),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.amberAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressLine(bool isCompleted) {
    return Container(
      height: 2,
      margin: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }

  Widget _buildOrderDetail(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFoodIcon(String emoji, int delay) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _animationController.value,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.amberAccent.withOpacity(0.3),
              ),
            ),
            child: Center(
              child: Text(
                emoji,
                style: TextStyle(fontSize: 28),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onPressed,
    bool isOutlined = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: isOutlined
          ? OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: textColor),
        label: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: textColor == Colors.amberAccent ? Colors.amberAccent : Colors.white30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      )
          : ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: textColor),
        label: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          shadowColor: Colors.amberAccent.withOpacity(0.4),
        ),
      ),
    );
  }

  void _showTrackingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black87,
        title: Text(
          'Order Tracking',
          style: GoogleFonts.poppins(
            color: Colors.amberAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restaurant, size: 48, color: Colors.amberAccent),
            SizedBox(height: 16),
            Text(
              'Your order is being prepared by the restaurant in ${widget.customerCity}.',
              style: GoogleFonts.poppins(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Estimated delivery: $estimatedDelivery',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.amberAccent,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'You will receive SMS updates on your phone.',
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: GoogleFonts.poppins(color: Colors.amberAccent),
            ),
          ),
        ],
      ),
    );
  }

  void _showOrderDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black87,
        title: Text(
          'Order Details',
          style: GoogleFonts.poppins(
            color: Colors.amberAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order #: $orderId',
                style: GoogleFonts.poppins(color: Colors.white)),
            SizedBox(height: 8),
            Text('Customer: ${widget.customerName}',
                style: GoogleFonts.poppins(color: Colors.white)),
            SizedBox(height: 8),
            Text('Email: ${widget.customerEmail}',
                style: GoogleFonts.poppins(color: Colors.white)),
            SizedBox(height: 8),
            Text('City: ${widget.customerCity}',
                style: GoogleFonts.poppins(color: Colors.white)),
            SizedBox(height: 8),
            Text('Total: PKR ${widget.orderTotal.toStringAsFixed(0)}',
                style: GoogleFonts.poppins(color: Colors.white)),
            SizedBox(height: 8),
            Text('Status: Preparing',
                style: GoogleFonts.poppins(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Text('Payment: Cash on Delivery',
                style: GoogleFonts.poppins(color: Colors.white70)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: GoogleFonts.poppins(color: Colors.amberAccent),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _bounceController.dispose();
    super.dispose();
  }
}
