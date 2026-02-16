part of 'send_otp_bloc.dart';

@freezed
class SendOtpEvent with _$SendOtpEvent {
  const factory SendOtpEvent.sendOtp({required Map<String, dynamic> reqBody}) = _SendOtp;
}