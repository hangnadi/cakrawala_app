
import 'package:flutter/material.dart';

class InteraksiPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _InteraksiPageState();
}

class _InteraksiPageState extends State<InteraksiPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Interaction Page'),),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                child: const Text("Snackbar"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Data ini telah di hapus"),
                      duration: Duration(seconds: 3),
                      action: SnackBarAction(
                        label: "UNDO",
                        onPressed: () {}
                      ),
                    )
                  );
                },
              ),
              ElevatedButton(
                child: const Text("Alert Dialog"),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Warning"),
                      content: Text("Device Anda in vulnurable state. \nPercaya?"),
                      actions: [
                        TextButton(onPressed: () {}, child: Text("Tidak")),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Ya")
                        ),
                      ],
                    )
                  );
                },
              ),
              ElevatedButton(
                child: const Text("Simple Dialog"),
                onPressed: () async {
                  final String? pilihan = await showDialog(
                      context: context,
                      builder: (context) => SimpleDialog(
                        title: Text("Pilih metode pembayaran"),
                        children: [
                          SimpleDialogOption(
                            child: ListTile(
                              leading: Icon(Icons.access_alarm),
                              title: Text("Transfer Bank"),
                              subtitle: Text('BCA, Mandiri, etc'),
                            ),
                            onPressed: () {
                              Navigator.pop(context, 'Transfer Bank');
                            },
                          ),
                          SimpleDialogOption(
                            child: ListTile(
                              leading: Icon(Icons.account_circle),
                              title: Text("QRIS"),
                              subtitle: Text('QRIS'),
                            ),
                            onPressed: () {
                              Navigator.pop(context, 'QR');
                            },
                          ),
                        ],
                      )
                  );
                  if (pilihan != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(pilihan),
                        duration: Duration(seconds: 1),
                      )
                    );
                  }
                },
              ),
              ElevatedButton(
                child: const Text("Bottomsheet"),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: EdgeInsets.fromLTRB(16, 8, 16, 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 40, height: 4,
                            margin: EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(2)
                            ),
                          ),
                          Text('data'),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.account_circle),
                            title: Text("data1"),
                            onTap: () { Navigator.pop(context); },
                          ),
                          ListTile(
                            leading: Icon(Icons.account_circle),
                            title: Text("data2"),
                            onTap: () { Navigator.pop(context); },
                          )
                        ],
                      ),
                    )
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}