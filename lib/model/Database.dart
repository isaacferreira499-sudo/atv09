import '../model/ServiceOrder.dart';
import '../model/ClientOrder.dart';

class Database {
  static final Database _instance = Database._internal();

  Database._internal();

  factory Database() => _instance;

  final List<ServiceOrder> serviceOrdersMock = [
    ServiceOrder(
      id: 'OS-2026-001',
      cliente: 'Lab de Informática 3',
      status: 'Em Andamento',
      desc: 'Manutenção preventiva dos computadores.',
    ),
    ServiceOrder(
      id: 'OS-2026-002',
      cliente: 'Secretaria Executiva',
      status: 'Aberta',
      desc: 'Configuração de nova sub-rede local.',
    ),
    ServiceOrder(
      id: 'OS-2026-003',
      cliente: 'Bloco Técnico B',
      status: 'Concluída',
      desc: 'Troca de switch e testes de patch panel.',
    ),
  ];

  final List<Client> clientOrdersMock = [
    Client(
      id: '1',
      cliente: 'KGe',
      telefone: '(12)12345-6789',
      email: 'kge@gmail.com',
    ),
    Client(
      id: '2',
      cliente: 'Flávio',
      telefone: '(12)24681-1214',
      email: 'flavio@gmail.com',
    ),
    Client(
      id: '3',
      cliente: 'Lúcio',
      telefone: '(12)98765-4321',
      email: 'lucio@gmail.com',
    ),
  ];



  List<ServiceOrder> getOrders() {
    return serviceOrdersMock;
  }

  void addOrder(ServiceOrder order) {
    serviceOrdersMock.add(order);
  }

  List<Client> getClients() {
    return clientOrdersMock;
  }

  void addClient(Client order) {
    clientOrdersMock.add(order);
  }
}