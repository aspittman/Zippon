import 'dart:io';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserInfoPage extends StatefulWidget {
  final String userName;

  const UserInfoPage({super.key, required this.userName});

  @override
  State<UserInfoPage> createState() => _UserInfoPageState();
}

class _UserInfoPageState extends State<UserInfoPage> {
  File? _avatarFile;
  final ImagePicker _picker = ImagePicker();

  final List<double> _dailySavings = [5.2, 7.8, 4.5, 9.1, 6.3];
  final List<double> _weeklySavings = [28.0, 32.4, 30.2, 35.8];
  final List<double> _monthlySavings = [120.5, 135.9, 142.2, 131.7, 148.3, 155.4];

  Future<void> _pickAvatarImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _avatarFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image pick failed: $e')),
        );
      }
    }
  }

  double get _totalSavings =>
      _dailySavings.fold(0.0, (p, e) => p + e) +
      _weeklySavings.fold(0.0, (p, e) => p + e) +
      _monthlySavings.fold(0.0, (p, e) => p + e);

  Widget _buildSavingsLineChart() {
    final allValues = [..._dailySavings, ..._weeklySavings, ..._monthlySavings];
    final maxValue = allValues.isNotEmpty ? allValues.reduce((a, b) => a > b ? a : b) : 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Savings Trends',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 300,
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: true,
                horizontalInterval: maxValue / 4,
              ),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      int index = value.toInt();
                      if (index < _dailySavings.length) {
                        return Text('D${index + 1}', style: const TextStyle(fontSize: 10));
                      } else if (index < _dailySavings.length + _weeklySavings.length) {
                        return Text('W${index - _dailySavings.length + 1}', style: const TextStyle(fontSize: 10));
                      } else if (index < _dailySavings.length + _weeklySavings.length + _monthlySavings.length) {
                        return Text('M${index - _dailySavings.length - _weeklySavings.length + 1}', style: const TextStyle(fontSize: 10));
                      }
                      return const Text('');
                    },
                    interval: 1,
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      return Text('\u20B9${value.toInt()}', style: const TextStyle(fontSize: 10));
                    },
                    interval: maxValue > 0 ? maxValue / 4 : 1,
                    reservedSize: 50,
                  ),
                ),
              ),
              borderData: FlBorderData(show: true),
              lineBarsData: [
                // Daily savings line
                LineChartBarData(
                  spots: List.generate(
                    _dailySavings.length,
                    (index) => FlSpot(index.toDouble(), _dailySavings[index]),
                  ),
                  isCurved: true,
                  color: Colors.blue,
                  barWidth: 2,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 4,
                        color: Colors.blue,
                        strokeColor: Colors.blueAccent,
                      );
                    },
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: Colors.blue.withAlpha(30),
                  ),
                ),
                // Weekly savings line
                LineChartBarData(
                  spots: List.generate(
                    _weeklySavings.length,
                    (index) => FlSpot(
                      (_dailySavings.length + index).toDouble(),
                      _weeklySavings[index],
                    ),
                  ),
                  isCurved: true,
                  color: Colors.green,
                  barWidth: 2,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 4,
                        color: Colors.green,
                        strokeColor: Colors.greenAccent,
                      );
                    },
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: Colors.green.withAlpha(30),
                  ),
                ),
                // Monthly savings line
                LineChartBarData(
                  spots: List.generate(
                    _monthlySavings.length,
                    (index) => FlSpot(
                      (_dailySavings.length + _weeklySavings.length + index).toDouble(),
                      _monthlySavings[index],
                    ),
                  ),
                  isCurved: true,
                  color: Colors.orange,
                  barWidth: 2,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 4,
                        color: Colors.orange,
                        strokeColor: Colors.orangeAccent,
                      );
                    },
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: Colors.orange.withAlpha(30),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Legend
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildLegendItem('Daily', Colors.blue),
            _buildLegendItem('Weekly', Colors.green),
            _buildLegendItem('Monthly', Colors.orange),
          ],
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Welcome ${widget.userName}',
          style: const TextStyle(
            fontFamily: 'Roboto',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickAvatarImage,
              child: CircleAvatar(
                radius: 56,
                backgroundColor: Colors.blue.shade100,
                backgroundImage: _avatarFile != null ? FileImage(_avatarFile!) : null,
                child: _avatarFile == null
                    ? const Icon(Icons.person, size: 56, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text('Add / Change Profile Image'),
              onPressed: _pickAvatarImage,
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Savings Summary',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text('Daily total: \u20B9${_dailySavings.fold(0.0, (p, e) => p + e).toStringAsFixed(2)}'),
                    Text('Weekly total: \u20B9${_weeklySavings.fold(0.0, (p, e) => p + e).toStringAsFixed(2)}'),
                    Text('Monthly total: \u20B9${_monthlySavings.fold(0.0, (p, e) => p + e).toStringAsFixed(2)}'),
                    const SizedBox(height: 8),
                    Text(
                      'All-time coupon savings: \u20B9${_totalSavings.toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildSavingsLineChart(),
          ],
        ),
      ),
    );
  }
}
