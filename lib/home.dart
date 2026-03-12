import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:thursday/edit.dart';
import 'package:thursday/input.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
   void delete(int index){
    aspirasi.deleteAt(index);
   }
   void logout(BuildContext context){
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("Logout",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      content: Text("Apakah Anda Yakin Ingin Logout",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),backgroundColor: Color.fromARGB(255, 68, 12, 221),
      actions: [TextButton(onPressed: (){Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Input()),(Route) => false);}, child: Text("Ya",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),
      TextButton(onPressed: (){Navigator.pop(context);}, child: Text("No",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),))],
    ));
   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LIHAT ASPIRASI",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(onPressed: (){logout(context);}, icon: Icon(Icons.logout,color: Colors.white))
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
                    Chip(label: Text(data['status'],style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
                backgroundColor: StatusWarna(data['status']),),
                  ],
                ),
                trailing: Row(mainAxisSize: MainAxisSize.min,children: [
                  IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=> Edit(index: index)));}, icon: Icon(Icons.edit,color: Color.fromARGB(255, 255, 190, 11),)),
                  IconButton(onPressed: (){delete(index);}, icon: Icon(Icons.delete,color: Color.fromARGB(255, 236, 42, 68),))
                ],)
              ),
            );
          });
        }),
      ),
    );
  }
}