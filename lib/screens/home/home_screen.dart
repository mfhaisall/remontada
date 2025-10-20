import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  double soilMoisture = 45.0; 
  bool pumpOn = false;
  bool autoMode = true;

  void togglePump() {
    setState(() {
      pumpOn = !pumpOn;
    });
  }

  void toggleAutoMode() {
    setState(() {
      autoMode = !autoMode;
    });
  }


  void checkAutoIrrigation() {
    if (autoMode) {
      if (soilMoisture < 40 && !pumpOn) {
        setState(() => pumpOn = true);
      } else if (soilMoisture > 70 && pumpOn) {
        setState(() => pumpOn = false);
      }
    }
  }

  @override
  void initState() {
    super.initState();

    
    Future.delayed(const Duration(seconds: 3), updateSensor);
  }

  void updateSensor() async {
    setState(() {
     
      soilMoisture += pumpOn ? 5 : -3;
      if (soilMoisture > 100) soilMoisture = 100;
      if (soilMoisture < 0) soilMoisture = 0;
    });

    checkAutoIrrigation();

   
    Future.delayed(const Duration(seconds: 3), updateSensor);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistem Monitoring Penyiraman Otomatis'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Data Sensor Tanah',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${soilMoisture.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 40,
                        color: soilMoisture < 40
                            ? Colors.red
                            : soilMoisture > 70
                                ? Colors.blue
                                : Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      soilMoisture < 40
                          ? 'Tanah Kering'
                          : soilMoisture > 70
                              ? 'Tanah Basah'
                              : 'Tanah Lembab',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            
            Card(
              color: pumpOn ? Colors.green.shade100 : Colors.red.shade100,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Status Pompa:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      pumpOn ? 'MENYALA' : 'MATI',
                      style: TextStyle(
                        fontSize: 20,
                        color: pumpOn ? Colors.green.shade800 : Colors.red.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

          
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pumpOn ? Colors.red : Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onPressed: autoMode ? null : togglePump,
                  icon: Icon(pumpOn ? Icons.stop : Icons.play_arrow),
                  label: Text(pumpOn ? 'Matikan Pompa' : 'Nyalakan Pompa'),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: autoMode ? Colors.blueGrey : Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onPressed: toggleAutoMode,
                  icon: const Icon(Icons.settings_remote),
                  label: Text(autoMode ? 'Mode Otomatis' : 'Mode Manual'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
