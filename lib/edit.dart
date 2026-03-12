import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Edit extends StatefulWidget {
  final int index;
  const Edit({super.key, required this.index});

  @override
  State<Edit> createState() => _EditState();
}

class _EditState extends State<Edit> {
  final Box aspirasi = Hive.box('aspirasi');

  final responController = TextEditingController();
  String? selectedStatus;

  @override
  void initState(){
    super.initState();
    final data = Map.from(aspirasi.getAt(widget.index));
      responController.text = (data['respon']);
      selectedStatus = (data['status']);
    
  }
  void ubah(){
    final dataLama = Map.from(aspirasi.getAt(widget.index));
    aspirasi.putAt(widget.index, {
      ...dataLama,
      'respon': responController.text,
      'status': selectedStatus,
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data Berhasil DIsimpan",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
    backgroundColor: Color.fromARGB(255, 68, 12, 221),),);
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("EDIT ASPIRASI",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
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
        child: Column(
          children: [
              TextField(controller: responController,
              maxLines: 3,
                decoration: InputDecoration(
                  label: Text("RESPON ADMIN",style: TextStyle(fontWeight: FontWeight.bold),),
                  border: OutlineInputBorder()
                ),
            ),
            SizedBox(height: 10,),
            DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: InputDecoration(
                  label: Text("STATUS",style: TextStyle(fontWeight: FontWeight.bold),),
                  border: OutlineInputBorder()
                ),
                items: [DropdownMenuItem(value: "Menunggu",child: Text("Menunggu")),
                DropdownMenuItem(value: "Proses",child: Text("Proses")),
                DropdownMenuItem(value: "Selesai",child: Text("Selesai")),
              ], onChanged: (value){
                setState(() {
                  selectedStatus = value;
                });
              }),
              SizedBox(height: 20,),
              SizedBox(
                child: ElevatedButton(onPressed: ubah, child: Text('UBAH ASPIRASI',style: TextStyle(fontWeight: FontWeight.bold),),
                style: ElevatedButton.styleFrom(backgroundColor: Color.fromARGB(255, 204, 45, 236),foregroundColor: Colors.white,),),
                width: double.infinity,
              ),
          ],
        ),
      ),
    );
  }
}