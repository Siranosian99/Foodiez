import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/request_order_repository.dart';

class RequestOrderProvider  extends ChangeNotifier {
  final RequestOrderRepository repository;
  RequestOrderProvider(this.repository);
}