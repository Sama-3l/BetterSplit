import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_payment_update_state.dart';

class AddPaymentUpdateCubit extends Cubit<AddPaymentUpdateState> {
  AddPaymentUpdateCubit() : super(AddPaymentUpdateInitial());
}
