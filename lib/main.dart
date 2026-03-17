import 'package:flutter/material.dart';

void main() {
  runApp(const PCBuilderApp());
}

class PCBuilderApp extends StatelessWidget {
  const PCBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PC Builder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const PCBuilderHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PCBuilderHomeScreen extends StatefulWidget {
  const PCBuilderHomeScreen({super.key});

  @override
  State<PCBuilderHomeScreen> createState() => _PCBuilderHomeScreenState();
}

class _PCBuilderHomeScreenState extends State<PCBuilderHomeScreen> {
  // Variáveis para guardar os valores selecionados
  String? selectedCpu;
  String? selectedGpu;
  String? selectedRam;
  String? selectedPower;
  String? selectedStorage;
  String? selectedMonitorHz;

  // Listas de opções para os Dropdowns
  final List<String> cpuOptions = [
    'Ryzen 5 7600',
    'Ryzen 7 2700',
    'Ryzen 7 5800X3D',
    'Core i5-13600K'
  ];
  final List<String> gpuOptions = [
    'RX 6700 XT',
    'RTX 4060',
    'RTX 4070',
    'RX 7800 XT'
  ];
  final List<String> ramOptions = [
    '4 GB',
    '8 GB',
    '16 GB',
    '32 GB',
    '64 GB'
  ];
  final List<String> powerOptions = [
    '500W 80 Plus',
    '600W 80 Plus Bronze',
    '750W 80 Plus Gold',
    '850W 80 Plus Gold',
    '1000W 80 Plus Platinum'
  ];
  final List<String> storageOptions = [
    '256 GB NVMe M.2',
    '512 GB NVMe M.2',
    '1 TB NVMe M.2',
    '2 TB NVMe M.2',
    '1 TB SATA SSD'
  ];
  final List<String> monitorHzOptions = [
    '60 Hz',
    '75 Hz',
    '144 Hz',
    '165 Hz',
    '240 Hz'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PC Upgrade Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      // Permite a rolagem da tela para caber todos os campos
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Monte seu Setup:',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Selecione os componentes para simular o upgrade do seu computador.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 32),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Processador (CPU)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.memory),
                ),
                value: selectedCpu,
                items: cpuOptions.map((String val) {
                  return DropdownMenuItem<String>(value: val, child: Text(val));
                }).toList(),
                onChanged: (val) => setState(() => selectedCpu = val),
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Placa de Vídeo (GPU)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.developer_board),
                ),
                value: selectedGpu,
                items: gpuOptions.map((String val) {
                  return DropdownMenuItem<String>(value: val, child: Text(val));
                }).toList(),
                onChanged: (val) => setState(() => selectedGpu = val),
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Memória RAM',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.memory_outlined),
                ),
                value: selectedRam,
                items: ramOptions.map((String val) {
                  return DropdownMenuItem<String>(value: val, child: Text(val));
                }).toList(),
                onChanged: (val) => setState(() => selectedRam = val),
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Fonte de Energia',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.power),
                ),
                value: selectedPower,
                items: powerOptions.map((String val) {
                  return DropdownMenuItem<String>(value: val, child: Text(val));
                }).toList(),
                onChanged: (val) => setState(() => selectedPower = val),
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Armazenamento SSD',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.save),
                ),
                value: selectedStorage,
                items: storageOptions.map((String val) {
                  return DropdownMenuItem<String>(value: val, child: Text(val));
                }).toList(),
                onChanged: (val) => setState(() => selectedStorage = val),
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Taxa de Atualização do Monitor',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monitor),
                ),
                value: selectedMonitorHz,
                items: monitorHzOptions.map((String val) {
                  return DropdownMenuItem<String>(value: val, child: Text(val));
                }).toList(),
                onChanged: (val) => setState(() => selectedMonitorHz = val),
              ),

              const SizedBox(height: 40),

              // Botão de Enviar com validação simples
              ElevatedButton(
                onPressed: () {
                  // Verifica se TODOS os campos foram preenchidos
                  if (selectedCpu != null &&
                      selectedGpu != null &&
                      selectedRam != null &&
                      selectedPower != null &&
                      selectedStorage != null &&
                      selectedMonitorHz != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Setup montado com sucesso! 🚀'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Por favor, preencha todos os campos do setup.'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Finalizar Setup', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}