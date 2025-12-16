import 'package:flutter/material.dart';

import '../widgets/form_field.dart';
import '../widgets/step_indicator.dart';
import '../services/pincode_service.dart';
import '../services/location_service.dart';
import '../services/api_service.dart';
import '../models/farmer.dart';

class FarmerFormScreen extends StatefulWidget {
  final VoidCallback onSuccess;

  const FarmerFormScreen({
    Key? key,
    required this.onSuccess,
  }) : super(key: key);

  @override
  State<FarmerFormScreen> createState() => _FarmerFormScreenState();
}

class _FarmerFormScreenState extends State<FarmerFormScreen> {
  int currentStep = 0;
  bool locationDisabled = true;
  bool pinLoading = false;
  bool submitting = false;

  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final pinCtrl = TextEditingController();
  final stateCtrl = TextEditingController();
  final districtCtrl = TextEditingController();
  final talukaCtrl = TextEditingController();
  final villageCtrl = TextEditingController();
  final cropCtrl = TextEditingController();
  final acreageCtrl = TextEditingController();
  final dateCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    pinCtrl.addListener(_handlePinChange);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    mobileCtrl.dispose();
    pinCtrl.dispose();
    stateCtrl.dispose();
    districtCtrl.dispose();
    talukaCtrl.dispose();
    villageCtrl.dispose();
    cropCtrl.dispose();
    acreageCtrl.dispose();
    dateCtrl.dispose();
    super.dispose();
  }

  Future<void> _handlePinChange() async {
    if (pinCtrl.text.length == 6) {
      setState(() => pinLoading = true);

      final data = await PincodeService.fetch(pinCtrl.text);

      setState(() {
        pinLoading = false;
        if (data != null) {
          stateCtrl.text = data['state']!;
          districtCtrl.text = data['district']!;
          talukaCtrl.text = data['taluka']!;
          locationDisabled = true;
        } else {
          locationDisabled = false;
          stateCtrl.clear();
          districtCtrl.clear();
          talukaCtrl.clear();
        }
      });
    }
  }

  Widget _buildStep() {
    switch (currentStep) {
      case 0:
        return Column(
          key: const ValueKey(0),
          children: [
            AppFormField(
              label: "Farmer Name",
              controller: nameCtrl,
              validator: (v) => v == null || v.isEmpty ? "Required" : null,
            ),
            AppFormField(
              label: "Mobile Number",
              controller: mobileCtrl,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              validator: (v) =>
                  v == null || v.length != 10 ? "Enter 10-digit number" : null,
            ),
          ],
        );

      case 1:
        return Column(
          key: const ValueKey(1),
          children: [
            AppFormField(
              label: "Pin Code",
              controller: pinCtrl,
              keyboardType: TextInputType.number,
              maxLength: 6,
              validator: (v) =>
                  v == null || v.length != 6 ? "Enter valid pin code" : null,
            ),
            if (pinLoading)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            AppFormField(
              label: "State",
              controller: stateCtrl,
              disabled: locationDisabled,
            ),
            AppFormField(
              label: "District",
              controller: districtCtrl,
              disabled: locationDisabled,
            ),
            AppFormField(
              label: "Taluka",
              controller: talukaCtrl,
              disabled: locationDisabled,
            ),
            AppFormField(
              label: "Village",
              controller: villageCtrl,
              validator: (v) => v == null || v.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              icon: const Icon(Icons.navigation),
              label: const Text("Get My Location"),
              onPressed: () async {
                final km = await LocationService.getDistanceFromAPMC();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "You are ${km.toStringAsFixed(2)} KM from APMC",
                    ),
                  ),
                );
              },
            ),
          ],
        );

      case 2:
        return Column(
          key: const ValueKey(2),
          children: [
            AppFormField(
              label: "Crop Name",
              controller: cropCtrl,
              validator: (v) => v == null || v.isEmpty ? "Required" : null,
            ),
            AppFormField(
              label: "Acreage (in acres)",
              controller: acreageCtrl,
              keyboardType: TextInputType.number,
              validator: (v) => v == null || v.isEmpty ? "Required" : null,
            ),
            AppFormField(
              label: "Harvesting Date",
              controller: dateCtrl,
              validator: (v) => v == null || v.isEmpty ? "Required" : null,
            ),
          ],
        );

      default:
        return const SizedBox();
    }
  }

  Future<void> _submitForm() async {
    setState(() => submitting = true);

    try {
      final distanceKm = await LocationService.getDistanceFromAPMC();

      final farmer = Farmer(
        name: nameCtrl.text,
        mobile: mobileCtrl.text,
        pincode: pinCtrl.text,
        state: stateCtrl.text,
        district: districtCtrl.text,
        taluka: talukaCtrl.text,
        village: villageCtrl.text,
        crop: cropCtrl.text,
        acreage: double.parse(acreageCtrl.text),
        harvestDate: dateCtrl.text,
        distanceKm: distanceKm,
      );

      await ApiService.saveFarmer(farmer);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Farmer Registered Successfully")),
      );

      widget.onSuccess();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}")),
      );
    } finally {
      setState(() => submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            StepIndicator(
              currentStep: currentStep,
              steps: const ["Personal", "Location", "Farm"],
            ),
            const SizedBox(height: 16),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: _buildStep(),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: currentStep == 0
                      ? null
                      : () => setState(() => currentStep--),
                  child: const Text("Back"),
                ),
                ElevatedButton(
                  onPressed: submitting
                      ? null
                      : () {
                          if (!_formKey.currentState!.validate()) return;

                          if (currentStep < 2) {
                            setState(() => currentStep++);
                          } else {
                            _submitForm();
                          }
                        },
                  child: submitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(currentStep == 2 ? "Submit" : "Next"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
