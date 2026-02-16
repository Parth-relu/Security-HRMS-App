part of 'send_otp_bloc.dart';

@freezed
class SendOtpState with _$SendOtpState {
  const factory SendOtpState.initial() = _Initial;

    const factory SendOtpState.loading() = _Loading;

  const factory SendOtpState.success(String message) = _Success;

  const factory SendOtpState.error(String error) = _Error;
}
