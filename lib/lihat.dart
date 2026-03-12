import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:thursday/login.dart';

class Lihat extends StatelessWidget {
  Lihat({super.key});
  final Box aspirasi = Hive.box('aspirasi');

  String FormatTanggal(tanggal){
    DateTime dt = DateTime.parse(tanggal);
    return DateFormat('dd/MM/yyy - HH:MM').format(dt);
  }
   
   Color StatusWarna(status){
    switch(status){
      case "Proses":
      return Color.fromARGB(255, 255, 190, 11);
      case "Selesai":
      return Color.fromARGB(255, 68, 12, 221);
      default:
      return Color.fromARGB(255, 236, 42, 68);
    }
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LIHAT ASPIRASI",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));}, icon: Icon(Icons.admin_panel_settings,color: Colors.white))
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: LinearGradient(colors: [
            Color.fromARGB(255, 68, 12, 221),
            Color.fromARGB(255, 204, 45, 236),
            Color.fromARGB(255, 236, 42, 68),
            Color.fromARGB(255, 255, 190, 11),
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ValueListenableBuilder(valueListenable: aspirasi.listenable(), builder: (context,Box box,_){
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context,index){
            final data = Map.from(box.getAt(index));
            return Card(
              child: ListTile(
                title: Text(data['kategori']),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Lokasi: ${data['lokasi']}"),
                    Text("Tanggal: ${FormatTanggal(data['tanggal'])}"),
                    Text("Respon Admin: ${data['respon']}"),
                  ],
                ),
                trailing: Chip(label: Text(data['status'],style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
                backgroundColor: StatusWarna(data['status']),),
              ),
            );
          });
        }),
      ),
    );
  }
}