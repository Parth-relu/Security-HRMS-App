import 'dart:developer';

import 'package:security_hrms/src/modules/auth/data/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_event.dart';
part 'send_otp_state.dart';
part 'send_otp_bloc.freezed.dart';

class SendOtpBloc extends Bloc<SendOtpEvent, SendOtpState> {
  final Authrepo _authrepo;
  SendOtpBloc(this._authrepo) : super(SendOtpState.initial()) {
    on<_SendOtp>(_onSendOtp);
  }

  void _onSendOtp(_SendOtp event, Emitter<SendOtpState> emit) async {
    emit(const SendOtpState.loading());
    try {
      final response = await _authrepo.login(reqBody: event.reqBody);
      log('Send Otp response==>${response.data.toString()}');
      emit(SendOtpState.success(response.data['message']));
    } catch (e) {
      emit(SendOtpState.error(e.toString()));
    }
  }
}
