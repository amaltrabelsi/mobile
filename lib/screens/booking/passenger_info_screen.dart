import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flight_search_provider.dart';
import '../../providers/booking_provider.dart';
import '../../models/booking/passenger.dart';
import '../../utils/validators.dart';
import '../../utils/passport_validator.dart';
import '../../utils/constants.dart';
import '../../theme/colors.dart';

import 'booking_confirmation_screen.dart';

class PassengerInfoScreen extends StatefulWidget {
  const PassengerInfoScreen({super.key});

  @override
  State<PassengerInfoScreen> createState() => _PassengerInfoScreenState();
}

class _PassengerInfoScreenState extends State<PassengerInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<PassengerFormData> _passengerForms = [];
  final _contactEmailController = TextEditingController();
  final _contactPhoneController = TextEditingController();

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeScreen();
  }

  Future<void> _initializeScreen() async {
    // Note: PASSENGERS-DETAILS API not called here.
    // Instead, we use requiredFieldsToBook from REPRICE response
    // which was already fetched in FlightDetailScreen.
    
    if (mounted) {
      setState(() {
        _isLoading = false;
        _initializePassengerForms();
      });
    }
  }

  void _initializePassengerForms() {
    final searchProvider = Provider.of<FlightSearchProvider>(context, listen: false);
    
    // Get required fields from repriceResponse (from REPRICE API call)
    final repriceResponse = searchProvider.repriceResponse;
    final requiredFields = repriceResponse?.pricedItineraries.first.requiredFieldsToBook;
    
    // If requiredFields not available, use defaults (all true)
    final showDob = requiredFields?.dobRequired ?? true;
    final showTitle = requiredFields?.titleRequired ?? true;
    final showGender = requiredFields?.genderRequired ?? true;
    final showNationality = requiredFields?.nationalityRequired ?? true;
    final showPassport = requiredFields?.passportNumberRequired ?? true;
    final showPassportExpiry = requiredFields?.passportExpiryRequired ?? true;
    final showIssueCountry = requiredFields?.issueCountryRequired ?? false;
    final showNationalID = requiredFields?.nationalIDRequired ?? false;
    
    for (int i = 0; i < searchProvider.adults; i++) {
      _passengerForms.add(PassengerFormData(
        passengerType: AppConstants.adultType,
        index: i,
        showDob: showDob,
        showTitle: showTitle,
        showGender: showGender,
        showNationality: showNationality,
        showPassport: showPassport,
        showPassportExpiry: showPassportExpiry,
        showIssueCountry: showIssueCountry,
        showNationalID: showNationalID,
      ));
    }
    
    for (int i = 0; i < searchProvider.children; i++) {
      _passengerForms.add(PassengerFormData(
        passengerType: AppConstants.childType,
        index: i,
        showDob: showDob,
        showTitle: showTitle,
        showGender: showGender,
        showNationality: showNationality,
        showPassport: showPassport,
        showPassportExpiry: showPassportExpiry,
        showIssueCountry: showIssueCountry,
        showNationalID: showNationalID,
      ));
    }
    
    for (int i = 0; i < searchProvider.infants; i++) {
      _passengerForms.add(PassengerFormData(
        passengerType: AppConstants.infantType,
        index: i,
        showDob: showDob,
        showTitle: showTitle,
        showGender: showGender,
        showNationality: showNationality,
        showPassport: showPassport,
        showPassportExpiry: showPassportExpiry,
        showIssueCountry: showIssueCountry,
        showNationalID: showNationalID,
      ));
    }
  }

  @override
  void dispose() {
    _contactEmailController.dispose();
    _contactPhoneController.dispose();
    super.dispose();
  }

  Future<void> _submitPassengerInfo() async {
    if (!_formKey.currentState!.validate()) return;

    final List<PassengerPassportData> passportDataList = _passengerForms.map((form) {
      return PassengerPassportData(
        passportNumber: form.passportController.text.trim(),
        expiryDate: form.passportExpiry,
      );
    }).toList();

    final searchProvider = Provider.of<FlightSearchProvider>(context, listen: false);
    DateTime? travelDate;
    if (searchProvider.departureDate != null) {
      travelDate = searchProvider.departureDate;
    }

    final validationErrors = PassportValidator.validateAllPassengers(
      passengers: passportDataList,
      travelDate: travelDate,
    );

    if (validationErrors.isNotEmpty) {
      String errorMessage = 'Please fix the following errors:\n';
      validationErrors.forEach((index, errors) {
        final passengerNum = index + 1;
        errors.forEach((field, error) {
          if (error != null) {
            errorMessage += 'Passenger $passengerNum: $error\n';
          }
        });
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
      return;
    }

    final bookingProvider = Provider.of<BookingProvider>(context, listen: false);
    bookingProvider.reset();

    for (final formData in _passengerForms) {
      final passenger = formData.toPassenger();
      bookingProvider.addPassenger(passenger);
    }

    bookingProvider.setContactInfo(
      _contactEmailController.text.trim(),
      _contactPhoneController.text.trim(),
    );

    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BookingConfirmationScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: SkyExplorerColors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(SkyExplorerColors.primary),
              ),
              const SizedBox(height: 16),
              Text(
                'Loading passenger template...',
                style: TextStyle(color: SkyExplorerColors.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: SkyExplorerColors.background,
      appBar: AppBar(
        backgroundColor: SkyExplorerColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Passenger Information',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // Progress indicator
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    SkyExplorerColors.primary,
                    SkyExplorerColors.primary.withOpacity(0.8),
                  ],
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStepIndicator('1', 'Search', true),
                  _buildStepLine(true),
                  _buildStepIndicator('2', 'Select', true),
                  _buildStepLine(true),
                  _buildStepIndicator('3', 'Details', true),
                  _buildStepLine(false),
                  _buildStepIndicator('4', 'Confirm', false),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: SkyExplorerColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: SkyExplorerColors.primary.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: SkyExplorerColors.primary,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Please enter passenger details exactly as they appear on government-issued travel documents.',
                            style: TextStyle(
                              color: SkyExplorerColors.textPrimary,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Passenger forms
                  ..._passengerForms.asMap().entries.map((entry) {
                    final index = entry.key;
                    final formData = entry.value;
                    return PassengerFormWidget(
                      key: ValueKey(index),
                      formData: formData,
                      passengerNumber: index + 1,
                    );
                  }),

                  const SizedBox(height: 24),

                  // Contact Information
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.contact_mail_outlined,
                              color: SkyExplorerColors.primary,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Contact Information',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: SkyExplorerColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _contactEmailController,
                          decoration: InputDecoration(
                            labelText: 'Email Address',
                            prefixIcon: Icon(Icons.email_outlined, color: SkyExplorerColors.primary),
                            hintText: 'your@email.com',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                            ),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.validateEmail,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _contactPhoneController,
                          decoration: InputDecoration(
                            labelText: 'Phone Number',
                            prefixIcon: Icon(Icons.phone_outlined, color: SkyExplorerColors.primary),
                            hintText: '+213 XXX XXX XXX',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                            ),
                          ),
                          keyboardType: TextInputType.phone,
                          validator: Validators.validatePhone,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),

            // Continue button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _submitPassengerInfo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SkyExplorerColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue to Booking',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods for _PassengerInfoScreenState
  Widget _buildStepIndicator(String number, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.white.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                color: isActive ? SkyExplorerColors.primary : Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(isActive ? 1.0 : 0.7),
            fontSize: 11,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool isActive) {
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.only(bottom: 20),
      color: isActive ? Colors.white : Colors.white.withOpacity(0.3),
    );
  }
}

// PassengerFormData class
class PassengerFormData {
  final String passengerType;
  final int index;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController nationalityController = TextEditingController();
  final TextEditingController indTelController = TextEditingController(text: '+213');
  
  String title = 'MR';
  String gender = 'M';
  DateTime? dateOfBirth;
  DateTime? passportExpiry;
  String passportIssueCountry = 'DZ';
  String typeDoc = 'P';

  // Dynamic field visibility flags from requiredFieldsToBook
  final bool showDob;
  final bool showTitle;
  final bool showGender;
  final bool showNationality;
  final bool showPassport;
  final bool showPassportExpiry;
  final bool showIssueCountry;
  final bool showNationalID;

  PassengerFormData({
    required this.passengerType,
    required this.index,
    this.showDob = true,
    this.showTitle = true,
    this.showGender = true,
    this.showNationality = true,
    this.showPassport = true,
    this.showPassportExpiry = true,
    this.showIssueCountry = false,
    this.showNationalID = false,
  });

  Passenger toPassenger() {
    return Passenger(
      title: title,
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      dateOfBirth: dateOfBirth?.toIso8601String().split('T')[0] ?? '',
      passengerType: passengerType,
      gender: gender,
      nationality: nationalityController.text.trim().toUpperCase(),
      passportNumber: passportController.text.trim(),
      passportExpiry: passportExpiry?.toIso8601String().split('T')[0] ?? '',
      passportIssueCountry: passportIssueCountry,
      typeDoc: typeDoc,
      indTel: indTelController.text.trim(),
    );
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    passportController.dispose();
    nationalityController.dispose();
    indTelController.dispose();
  }
}

// PassengerFormWidget - complete stateful widget
class PassengerFormWidget extends StatefulWidget {
  final PassengerFormData formData;
  final int passengerNumber;

  const PassengerFormWidget({
    super.key,
    required this.formData,
    required this.passengerNumber,
  });

  @override
  State<PassengerFormWidget> createState() => _PassengerFormWidgetState();
}

class _PassengerFormWidgetState extends State<PassengerFormWidget> {
  String get passengerTypeLabel {
    switch (widget.formData.passengerType) {
      case AppConstants.adultType:
        return 'Adult';
      case AppConstants.childType:
        return 'Child';
      case AppConstants.infantType:
        return 'Infant';
      default:
        return 'Passenger';
    }
  }

  IconData get passengerIcon {
    switch (widget.formData.passengerType) {
      case AppConstants.adultType:
        return Icons.person;
      case AppConstants.childType:
        return Icons.child_care;
      case AppConstants.infantType:
        return Icons.baby_changing_station;
      default:
        return Icons.person;
    }
  }

  Future<void> _selectDate(BuildContext context, bool isExpiry) async {
    final DateTime initialDate;
    final DateTime firstDate;
    final DateTime lastDate;

    if (isExpiry) {
      initialDate = DateTime.now().add(const Duration(days: 180));
      firstDate = DateTime.now();
      lastDate = DateTime.now().add(const Duration(days: 3650));
    } else {
      if (widget.formData.passengerType == AppConstants.adultType) {
        initialDate = DateTime.now().subtract(const Duration(days: 365 * 30));
        firstDate = DateTime.now().subtract(const Duration(days: 365 * 100));
        lastDate = DateTime.now().subtract(const Duration(days: 365 * 12));
      } else if (widget.formData.passengerType == AppConstants.childType) {
        initialDate = DateTime.now().subtract(const Duration(days: 365 * 6));
        firstDate = DateTime.now().subtract(const Duration(days: 365 * 12));
        lastDate = DateTime.now().subtract(const Duration(days: 365 * 2));
      } else {
        initialDate = DateTime.now().subtract(const Duration(days: 180));
        firstDate = DateTime.now().subtract(const Duration(days: 365 * 2));
        lastDate = DateTime.now();
      }
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: SkyExplorerColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isExpiry) {
          widget.formData.passportExpiry = picked;
        } else {
          widget.formData.dateOfBirth = picked;
        }
      });
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: SkyExplorerColors.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: SkyExplorerColors.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    passengerIcon,
                    color: SkyExplorerColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$passengerTypeLabel ${widget.passengerNumber}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: SkyExplorerColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Title and Gender (conditional)
                if (widget.formData.showTitle || widget.formData.showGender)
                  Row(
                    children: [
                      if (widget.formData.showTitle)
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: widget.formData.title,
                            decoration: InputDecoration(
                              labelText: 'Title',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                              ),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'MR', child: Text('Mr')),
                              DropdownMenuItem(value: 'MRS', child: Text('Mrs')),
                              DropdownMenuItem(value: 'MS', child: Text('Ms')),
                              DropdownMenuItem(value: 'MISS', child: Text('Miss')),
                              DropdownMenuItem(value: 'MSTR', child: Text('Master')),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  widget.formData.title = value;
                                });
                              }
                            },
                          ),
                        ),
                      if (widget.formData.showTitle && widget.formData.showGender)
                        const SizedBox(width: 12),
                      if (widget.formData.showGender)
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: widget.formData.gender,
                            decoration: InputDecoration(
                              labelText: 'Gender',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                              ),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'M', child: Text('Male')),
                              DropdownMenuItem(value: 'F', child: Text('Female')),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  widget.formData.gender = value;
                                });
                              }
                            },
                          ),
                        ),
                    ],
                  ),
                if (widget.formData.showTitle || widget.formData.showGender)
                  const SizedBox(height: 16),

                // First Name (always shown)
                TextFormField(
                  controller: widget.formData.firstNameController,
                  decoration: InputDecoration(
                    labelText: 'First Name',
                    hintText: 'As per passport',
                    prefixIcon: Icon(Icons.person_outline, color: SkyExplorerColors.primary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                    ),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: Validators.validateRequired,
                ),
                const SizedBox(height: 16),

                // Last Name (always shown)
                TextFormField(
                  controller: widget.formData.lastNameController,
                  decoration: InputDecoration(
                    labelText: 'Last Name',
                    hintText: 'As per passport',
                    prefixIcon: Icon(Icons.person_outline, color: SkyExplorerColors.primary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                    ),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: Validators.validateRequired,
                ),
                const SizedBox(height: 16),

                // Date of Birth (conditional)
                if (widget.formData.showDob) ...[
                  InkWell(
                    onTap: () => _selectDate(context, false),
                    borderRadius: BorderRadius.circular(8),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Date of Birth',
                        prefixIcon: Icon(Icons.calendar_today, color: SkyExplorerColors.primary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                        ),
                      ),
                      child: Text(
                        _formatDate(widget.formData.dateOfBirth),
                        style: TextStyle(
                          color: widget.formData.dateOfBirth != null 
                              ? SkyExplorerColors.textPrimary 
                              : SkyExplorerColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Nationality (conditional)
                if (widget.formData.showNationality) ...[
                  Row(
                    children: [
                      SizedBox(
                        width: 100,
                        child: TextFormField(
                          controller: widget.formData.indTelController,
                          decoration: InputDecoration(
                            labelText: 'Code',
                            hintText: '+213',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                            ),
                          ),
                          keyboardType: TextInputType.phone,
                          validator: Validators.validateRequired,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: widget.formData.nationalityController,
                          decoration: InputDecoration(
                            labelText: 'Nationality',
                            hintText: 'Country code (e.g., DZ)',
                            prefixIcon: Icon(Icons.flag_outlined, color: SkyExplorerColors.primary),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                            ),
                          ),
                          textCapitalization: TextCapitalization.characters,
                          maxLength: 2,
                          validator: Validators.validateRequired,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                // Passport/ID fields (conditional)
                if (widget.formData.showPassport || widget.formData.showNationalID) ...[
                  DropdownButtonFormField<String>(
                    value: widget.formData.typeDoc,
                    decoration: InputDecoration(
                      labelText: 'Document Type',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'P', child: Text('Passport')),
                      DropdownMenuItem(value: 'N', child: Text('National ID')),
                      DropdownMenuItem(value: 'R', child: Text('Resident ID')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          widget.formData.typeDoc = value;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: widget.formData.passportController,
                    decoration: InputDecoration(
                      labelText: widget.formData.typeDoc == 'P' ? 'Passport Number' : 'ID Number',
                      helperText: '6-15 characters, alphanumeric only',
                      prefixIcon: Icon(Icons.badge_outlined, color: SkyExplorerColors.primary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                      ),
                    ),
                    textCapitalization: TextCapitalization.characters,
                    validator: PassportValidator.validatePassportNumber,
                  ),
                  const SizedBox(height: 16),
                ],

                // Passport Expiry (conditional)
                if (widget.formData.showPassportExpiry) ...[
                  InkWell(
                    onTap: () => _selectDate(context, true),
                    borderRadius: BorderRadius.circular(8),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Passport Expiry',
                        prefixIcon: Icon(Icons.event_available, color: SkyExplorerColors.primary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: SkyExplorerColors.primary, width: 2),
                        ),
                      ),
                      child: Text(
                        _formatDate(widget.formData.passportExpiry),
                        style: TextStyle(
                          color: widget.formData.passportExpiry != null 
                              ? SkyExplorerColors.textPrimary 
                              : SkyExplorerColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
