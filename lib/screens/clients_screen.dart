import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../model/Database.dart';
import '../model/ClientOrder.dart';
import 'cadastro_order_modal.dart';
import 'home_screen.dart';
import 'clients_modal.dart';

class ClientScreen extends StatefulWidget {
  const ClientScreen({super.key});

  @override
  State<ClientScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<ClientScreen> {
  final Database _db = Database();

  List<Client> _clientOrders = [];
  @override
  void initState() {
    super.initState();

    _clientOrders = _db.getClients();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechService Home'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sair do App',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),

          
        ],
      ),
      drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFF1E3A8A),
            ),
            child: Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.account_circle),
            title: const Text('Clientes'),
            onTap: () {
             
              Navigator.pop(context); 
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ClientScreen()),
              );
            },
          ),
        ],
      ),
    ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Painel de Clientes',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Olá, Técnico. Veja os seus clientes:'),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _clientOrders.length,
                itemBuilder: (context, index) {
                  final os = _clientOrders[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    color: Color(0xFFD9D9D9),
                    elevation: 2,
                    child: ListTile(
                      titleAlignment: ListTileTitleAlignment.top,
                      leading: Icon(
                        Icons.account_circle,
                        color: Colors.blueGrey.shade700,
                        size: 52,
                      ),
                      title: Text(
                        '${os.cliente}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ), 
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment
                            .start, 
                        children: [
                          const SizedBox(
                            height: 4,
                          ), 
                          
                          Row(
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                color: Colors.blueGrey.shade700,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                os.telefone ?? '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                            height: 4,
                          ), 
                          
                          Row(
                            children: [
                              Icon(
                                Icons.mail_outline,
                                color: Colors.blueGrey.shade700,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                os.email ?? '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: const Icon(
                        Icons
                            .favorite_border, 
                        color: Colors.black54,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final Client? novoClient = await showModalBottomSheet<Client>(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const ClientModal(),
          );

          if (novoClient != null) {
            print('Nova OS recebida: ${novoClient.cliente}');

            setState(() {
              _db.addClient(novoClient);

              _clientOrders = _db.getClients();
            });

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Ordem de serviço salva com sucesso!'),
              ),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
