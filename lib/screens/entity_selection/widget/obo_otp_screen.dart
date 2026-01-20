import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_verify_notifier.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

class OBOOTPScreen extends StatefulWidget {
  const OBOOTPScreen(
      {Key? key, required this.customerId, required this.mobileNo})
      : super(key: key);
  final String customerId;
  final String mobileNo;

  @override
  State<OBOOTPScreen> createState() => _OBOOTPScreenState();
}

class _OBOOTPScreenState extends State<OBOOTPScreen> {
  late final TextEditingController one;
  late final TextEditingController two;
  late final TextEditingController three;
  late final TextEditingController four;
  late final TextEditingController five;
  late final TextEditingController six;



  @override
  void initState() {
    timer = Timer.periodic( const Duration(seconds: 1), (_) {
      if (secondsRemaining != 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        setState(() {
          enableResend = true;
        });
      }
    });
    one = TextEditingController();
    two = TextEditingController();
    three = TextEditingController();
    four = TextEditingController();
    five = TextEditingController();
    six = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    one.dispose();
    two.dispose();
    three.dispose();
    four.dispose();
    five.dispose();
    six.dispose();
    _firstField.dispose();
    timer.cancel();
    super.dispose();
  }

  int secondsRemaining = 30;
  bool enableResend = false;
  late Timer timer;
  bool _isLoading = false;
  bool _isLoadingResend = false;
  final _formKey = GlobalKey<FormState>();
  final FocusNode _firstField = FocusNode();

  @override
  Widget build(BuildContext context) {
    final verifyNotifier =
    Provider.of<CustomerVerifyNotifier>(context, listen: false);
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery
            .of(context)
            .viewInsets
            .bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 50),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "An OTP has been sent to the selected customer",
              style: Theme
                  .of(context)
                  .textTheme
                  .headlineMedium,
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "Verify the OTP",
              style: Theme
                  .of(context)
                  .textTheme
                  .displaySmall,
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "Enter the OTP they received on",
              style: Theme
                  .of(context)
                  .textTheme
                  .headlineSmall,
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              widget.mobileNo
                  .replaceAll(RegExp(r'.(?=.{2})'), 'X'),
              style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium,
            ),
            const SizedBox(
              height: 15,
            ),
            SizedBox(
              width: double.infinity,
              child: Form(
                key: _formKey,
                child: Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  // spacing: 30,
                  direction: Axis.horizontal,
                  // runSpacing: 10,
                  children: [
                    _otpTextField(context:context,autoFocus: true,controller: one),
                    _otpTextField(context:context, autoFocus:false,controller :two),
                    _otpTextField(context:context, autoFocus:false,controller :three),
                    _otpTextField(context:context, autoFocus:false,controller :four),
                    _otpTextField(context:context, autoFocus:false,controller :five),
                    _otpTextField(context:context, autoFocus:false,controller :six),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            // Text(
            //   'seconds remaining: $secondsRemaining',
            //   style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.red,),
            // ),
            Row(
              children: [
                Text(
                  "Didn't receive message? ",
                  style: Theme
                      .of(context)
                      .textTheme
                      .headlineSmall,
                ),
                // const SizedBox(
                //   width: 5,
                // ),
                _isLoadingResend
                    ? const CircularIndicatorWidget()
                    :TextButton(onPressed: enableResend ? _resendCode : null ,
                  child: Text(
                  "Resend OTP",
                  style: Theme
                      .of(context)
                      .textTheme
                      .headlineSmall!
                      .copyWith(fontWeight: FontWeight.w700,color: enableResend?Colors.black:Colors.grey),
                ),),
                enableResend?const SizedBox():Text(
                  'in 0:$secondsRemaining',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.red,),
                ),
              ],
            ),

            const SizedBox(
              height: 15,
            ),
            Center(
              child: _isLoading
                  ? const CircularProgressIndicator(
                color: Colors.black,
              )
                  : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(360, 40)),
                  onPressed: () async {
                    FocusManager.instance.primaryFocus!.unfocus();
    if (_formKey.currentState!.validate()) {
      final otpNumber =
          "${one.text}${two.text}${three.text}${four.text}${five.text}${six.text}";
      setState(() {
        _isLoading = true;
      });
      await verifyNotifier.customerLogin(context: context, customerId: widget.customerId, otpNumber: otpNumber);
      setState(() {
        _isLoading = false;
      });
    }


                  },
                  child: Text(
                    "Confirm",
                    style: Theme
                        .of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white),
                  )),
            ),
            MediaQuery
                .of(context)
                .viewInsets
                .bottom == 0
                ? const SizedBox(
              height: 103,
            )
                : const SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
    );
  }
  
  void _resendCode() {
    setState((){
      _isLoadingResend=true;
    });
    one.clear();
    two.clear();
    three.clear();
    four.clear();
    five.clear();
    six.clear();
    FocusManager.instance.primaryFocus!.unfocus();
    setState((){
      _isLoadingResend = false;
      secondsRemaining = 60;
      enableResend = false;
    });
  }

  Widget _otpTextField({
    required BuildContext context, required bool autoFocus, required TextEditingController controller}) {
    return Container(
      height: MediaQuery
          .of(context)
          .size
          .shortestSide * 0.13,
      // height: 71,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.transparent),
        borderRadius: BorderRadius.circular(5),
        color: Colors.transparent,
        shape: BoxShape.rectangle,
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: TextFormField(
          controller: controller,
          validator: (v){
            if(v!.isEmpty){
              return "Enter the value";
            }
          },
          autofocus: autoFocus,
          decoration: const InputDecoration(
            border: InputBorder.none,
          ),
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
          ],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          style: Theme
              .of(context)
              .textTheme
              .displaySmall,
          maxLines: 1,
          onChanged: (value) {
            if (value.length == 1 && six.text.isEmpty) {
              FocusScope.of(context).nextFocus();
            }
            if (value.isEmpty && one.text.isNotEmpty) {
              FocusScope.of(context).previousFocus();
            }
            // else {
            //   setState(() {
            //     enteredNumberList.add(value);
            //     String newValue = enteredNumberList.join("");
            //     enteredNumber = newValue;
            //   });
            // }
          },
        ),
      ),
    );
  }
}
