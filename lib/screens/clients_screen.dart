import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../model/Database.dart';
import '../model/ClientOrder.dart';
import 'cadastro_order_modal.dart';

class ClientScreen extends StatefulWidget {
  const ClientScreen({super.key});

  @override
  State<ClientScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<ClientScreen> {
  final Database _db = Database();

  List<Client> _clientOrders = [];
  @override
  void initState(){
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
                MaterialPageRoute(
                    builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed:() => {
               Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const ClientScreen()),
                (route) => false,
              )
            }) 
        ],
      ), 
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Painel de Atividades',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ), 
            ), 
            const SizedBox(height: 8),
            const Text('Olá, Técnico. Veja os seus chamados para hoje:'),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _clientOrders.length,
                itemBuilder: (context, index) {
                  final os = _clientOrders[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    child: ListTile(
                      leading: Icon(
                        os.telefone == 'Concluída'
                            ? Icons.check_circle
                            : os.telefone == 'Em Andamento'
                                ? Icons.pending
                                : Icons.error_outline,
                        color: os.telefone == 'Concluída'
                            ? Colors.green
                            : os.telefone == 'Em Andamento'
                                ? Colors.orange
                                : Colors.red,
                      ), 
                      title: Text(
                        '${os.id} - ${os.cliente}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ), 
                      subtitle: Text(os.email ?? ''),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ), 
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.shade50,
                          borderRadius: BorderRadius.circular(4),
                        ), 
                        child: Text(
                          os.telefone ?? '',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ), 
                        ), 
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
      isScrollControlled:
          true, 
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ), 
      builder: (context) => const CadastroOrderModal(),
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