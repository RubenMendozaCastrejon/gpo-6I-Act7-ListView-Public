import 'package:flutter/material.dart';

void main() => runApp(AppInvestech());

class AppInvestech extends StatelessWidget {
  const AppInvestech({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Investech",
      home: Empresas(),
      debugShowCheckedModeBanner: false,
    );
  }
} // Fin clase AppInvestech

class Empresas extends StatelessWidget {
  const Empresas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(      
      appBar: AppBar(
        // Configuración de colores y estilo
        backgroundColor: const Color.fromARGB(255, 35, 41, 58),
        surfaceTintColor: Colors.white,
        elevation: 0.5, // Una sombra muy sutil para separar del cuerpo
        centerTitle: true,
        
        // Icono principal (Leading)
        leading: const Icon(
          Icons.monetization_on_outlined, 
          color: Color.fromARGB(255, 255, 255, 255), // Gris claro como solicitaste
        ),
        
        // Título
        title: const Text(
          'Investech',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255), // Gris claro
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        
        // Iconos de acción a la derecha
        actions: [
          IconButton(
            icon: const Icon(Icons.build, color: Color.fromARGB(255, 255, 255, 255)), // Herramienta
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.emergency, color: Color.fromARGB(255, 255, 255, 255)), // Emergencia
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt, color: Color.fromARGB(255, 255, 255, 255)), // Cámara
            onPressed: () {},
          ),
        ],
      ), 
      
      body: ListView(
        padding: const EdgeInsets.all(16.0), // Espaciado alrededor de la lista
        children: [
          // Elemento 1
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.amber,
                child: Icon(Icons.star, color: Colors.white),
              ),
              title: const Text('Elemento Destacado'),
              subtitle: const Text('Nivel básico de Flutter'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),

          // Elemento 2
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.wb_cloudy, color: Colors.white),
              ),
              title: const Text('Estado del Clima'),
              subtitle: const Text('Consulta el reporte hoy'),
              trailing: const Icon(Icons.cloud_download, color: Colors.blue),
            ),
          ),

          // Elemento 3
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.greenAccent,
                child: Icon(Icons.account_balance_wallet, color: Colors.white),
              ),
              title: const Text('Finanzas Personales'),
              subtitle: const Text('Ahorros del mes'),
              trailing: const Icon(Icons.add_circle, color: Colors.green),
            ),
          ),

          // Elemento 4
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.deepOrangeAccent,
                child: Icon(Icons.notifications_active, color: Colors.white),
              ),
              title: const Text('Notificaciones'),
              subtitle: const Text('Tienes 3 mensajes nuevos'),
              trailing: const Badge(label: Text('3')),
            ),
          ),

          // Elemento 5
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.purpleAccent,
                child: Icon(Icons.settings, color: Colors.white),
              ),
              title: const Text('Configuración'),
              subtitle: const Text('Ajustes de la cuenta'),
              trailing: const Icon(Icons.tune),
            ),
          ),
        ],
      ),

    );
  }
}

