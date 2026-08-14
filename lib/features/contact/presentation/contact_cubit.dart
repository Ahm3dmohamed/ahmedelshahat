import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ContactState {}

class ContactInitial extends ContactState {}

class ContactLoading extends ContactState {}

class ContactSuccess extends ContactState {
  final String message;
  ContactSuccess(this.message);
}

class ContactError extends ContactState {
  final String error;
  ContactError(this.error);
}

class ContactCubit extends Cubit<ContactState> {
  ContactCubit() : super(ContactInitial());

  Future<void> submitMessage({
    required String name,
    required String email,
    required String message,
  }) async {
    emit(ContactLoading());
    // Simulate real network submission delay
    await Future.delayed(const Duration(milliseconds: 1200));

    if (name.trim().isEmpty || email.trim().isEmpty || message.trim().length < 10) {
      emit(ContactError('Please fill out all required fields correctly.'));
      return;
    }

    emit(ContactSuccess('Message sent successfully! Thank you for reaching out.'));
  }

  void reset() {
    emit(ContactInitial());
  }
}
