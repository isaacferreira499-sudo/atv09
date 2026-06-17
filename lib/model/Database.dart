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
      id: '123',
      cliente: 'Guilherme Augusto dos Santos Silva',
      telefone: '(12)99701-4471',
      email: 'augustoguilhermesantos222@gmail.com',
    ),
    Client(
      id: '1234',
      cliente: 'Enzo Natalle de Andrade',
      telefone: '(12)99676-2573',
      email: 'ennatalle012@gmail.com',
    ),
    Client(
      id: '12345',
      cliente: 'Davi Alves Paroli',
      telefone: '(12)99724-8441',
      email: 'daviparoli2010@gmail.com',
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