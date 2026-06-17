import 'dart:developer';

import 'package:flutter/material.dart';

class Client {
  final String id;
  final String cliente;
  final String telefone;
  final String email;

  Client({
    required this.id,
    required this.cliente,
    required this.telefone,
    required this.email,
  });

  factory Client.fromJson(Map<String, String> json){
    return Client(
    id: json['id'] ?? '',
    cliente: json['client'] ?? '',
    telefone: json['telefone'] ?? '',
    email: json['email'] ?? '',
  );
 }

 @override
 String toString() => 'ClientOrder(id: $id, client: $cliente, telefone: $telefone, email: $email)';

}