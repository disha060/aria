import 'package:flutter/material.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  // Filter options
  RangeValues _priceRange = const RangeValues(50, 500);
  List<String> _selectedColors = [];
  List<String> _selectedSizes = [];
  List<String> _selectedCategories = [];

  // Available options
  final List<String> _colors = ['Black', 'White', 'Pink', 'Blue', 'Red', 'Green'];
  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL'];
  final List<String> _categories = ['Dresses', 'Tops', 'Bottoms', 'Accessories'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Filters',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Reset all filters
              setState(() {
                _priceRange = const RangeValues(50, 500);
                _selectedColors.clear();
                _selectedSizes.clear();
                _selectedCategories.clear();
              });
            },
            child: const Text(
              'Reset',
              style: TextStyle(
                color: Color(0xFFF098B2),
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// PRICE RANGE
                  _buildSectionTitle('Price Range'),
                  _buildPriceRangeSlider(),
                  
                  const SizedBox(height: 30),
                  
                  /// COLORS
                  _buildSectionTitle('Colors'),
                  _buildChoiceChips(_colors, _selectedColors),
                  
                  const SizedBox(height: 30),
                  
                  /// SIZES
                  _buildSectionTitle('Sizes'),
                  _buildChoiceChips(_sizes, _selectedSizes),
                  
                  const SizedBox(height: 30),
                  
                  /// CATEGORIES
                  _buildSectionTitle('Categories'),
                  _buildChoiceChips(_categories, _selectedCategories),
                ],
              ),
            ),
          ),
          
          /// APPLY BUTTON
          _buildApplyButton(),
        ],
      ),
    );
  }

  /// ---------------- SECTION TITLE ----------------
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  /// ---------------- PRICE RANGE SLIDER ----------------
  Widget _buildPriceRangeSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RangeSlider(
          values: _priceRange,
          min: 0,
          max: 1000,
          divisions: 100,
          labels: RangeLabels(
            '\$${_priceRange.start.round()}',
            '\$${_priceRange.end.round()}',
          ),
          onChanged: (RangeValues values) {
            setState(() {
              _priceRange = values;
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('\$${_priceRange.start.round()}'),
            Text('\$${_priceRange.end.round()}'),
          ],
        ),
      ],
    );
  }

  /// ---------------- CHOICE CHIPS ----------------
  Widget _buildChoiceChips(List<String> options, List<String> selectedList) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: options.map((option) {
        final isSelected = selectedList.contains(option);
        return ChoiceChip(
          label: Text(option),
          selected: isSelected,
          selectedColor: const Color(0xFFF098B2),
          backgroundColor: Colors.white,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black54,
          ),
          onSelected: (bool selected) {
            setState(() {
              if (selected) {
                // Add option to selected list if not already present
                if (!selectedList.contains(option)) {
                  selectedList.add(option);
                }
              } else {
                // Remove option from selected list
                selectedList.remove(option);
              }
            });
          },
        );
      }).toList(),
    );
  }

  /// ---------------- APPLY BUTTON ----------------
  Widget _buildApplyButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            // Apply filters and go back
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF098B2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const Text(
            'Apply Filters',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}