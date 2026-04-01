import 'package:flutter/material.dart';
import 'package:cloud_functions/cloud_functions.dart';

class AnalyzeScreen extends StatefulWidget {
  @override
  _AnalyzeScreenState createState() => _AnalyzeScreenState();
}

class _AnalyzeScreenState extends State<AnalyzeScreen> {
  final TextEditingController followersController = TextEditingController();
  final TextEditingController engagementController = TextEditingController();
  String status = '';

  Future<void> analyzeAccount() async {
    final functions = FirebaseFunctions.instance;
    try {
      final result = await functions.httpsCallable('analyze_account_status').call({
        'followers': int.parse(followersController.text),
        'engagement': double.parse(engagementController.text),
      });
      setState(() {
        status = result.data['status'];
      });
    } catch (e) {
      setState(() {
        status = 'Erro: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Análise de Conta'),
        backgroundColor: Colors.purple,
        elevation: 10,
        shadowColor: Colors.purple.withOpacity(0.5),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple[50]!, Colors.blue[50]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Card(
            elevation: 15,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: EdgeInsets.all(30.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.analytics,
                    size: 80,
                    color: Colors.purple,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Analise sua Conta',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: followersController,
                    decoration: InputDecoration(
                      labelText: 'Número de Seguidores',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      prefixIcon: Icon(Icons.people, color: Colors.purple),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: engagementController,
                    decoration: InputDecoration(
                      labelText: 'Engajamento (%)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      prefixIcon: Icon(Icons.trending_up, color: Colors.purple),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: analyzeAccount,
                    child: Text('Analisar'),
                  ),
                  SizedBox(height: 20),
                  if (status.isNotEmpty)
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: status == 'nova' ? Colors.green[100] : status == 'antiga' ? Colors.blue[100] : Colors.red[100],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        'Status: $status',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: status == 'nova' ? Colors.green[800] : status == 'antiga' ? Colors.blue[800] : Colors.red[800],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}