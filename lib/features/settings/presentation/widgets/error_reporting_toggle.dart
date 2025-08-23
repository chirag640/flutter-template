import 'package:flutter/material.dart';
import 'package:flutter_setup_template/core/services/error_reporting.dart';

class ErrorReportingToggle extends StatefulWidget {
  const ErrorReportingToggle({super.key});

  @override
  State<ErrorReportingToggle> createState() => _ErrorReportingToggleState();
}

class _ErrorReportingToggleState extends State<ErrorReportingToggle> {
  bool _enabled = true;

  @override
  void initState() {
    super.initState();
    ErrorReporting.isEnabled().then((val) {
      setState(() => _enabled = val);
    });
  }

  Future<void> _onChanged(bool v) async {
    await ErrorReporting.setEnabled(v);
    setState(() => _enabled = v);
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Enable error reporting'),
      subtitle: const Text('Send anonymous crash reports to help improve the app'),
      value: _enabled,
      onChanged: _onChanged,
    );
  }
}
