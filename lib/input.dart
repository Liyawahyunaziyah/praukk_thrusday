import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:thursday/lihat.dart';

class Input extends StatefulWidget {
  const Input({super.key});

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  final Box aspirasi = Hive.box('aspirasi');

  String? selectedJurusan;
  String? selectedkategori;

  final nisController = TextEditingController();
  final lokasiController = TextEditingController();
  final keteranganController = TextEditingController();

  void simpan(){
    if(nisController.text.isEmpty ||
    lokasiController.text.isEmpty ||
    keteranganController.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Isi Semua Field",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      backgroundColor: Color.fromARGB(255, 236, 42, 68),));
    }
    aspirasi.add({
      'nis': nisController.text,
      'jurusan': selectedJurusan,
      'kategori': selectedkategori,
      'lokasi': lokasiController.text,
      'keterangan': keteranganController.text,
      'tanggal': DateTime.now().toString(),
      'respon': "",
      'status': "Menunggu",
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data Berhasil Disimpan",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
    backgroundColor: Color.fromARGB(255, 68, 12, 221),),);

    nisController.clear();
    lokasiController.clear();
    keteranganController.clear();
    setState(() {
      selectedJurusan = null;
      selectedkategori = null;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("INPUT ASPIRASI",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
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
            TextField(controller: nisController,
              decoration: InputDecoration(
                label: Text("NIS",style: TextStyle(fontWeight: FontWeight.bold),),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            DropdownButtonFormField<String>(
              value: selectedJurusan,
              decoration: InputDecoration(
                label: Text("JURUSAN",style: TextStyle(fontWeight: FontWeight.bold),),
                border: OutlineInputBorder()
              ),
              items: [DropdownMenuItem(value: "RPL",child: Text("RPL")),
              DropdownMenuItem(value: "TKJ",child: Text("TKJ")),
              DropdownMenuItem(value: "TKR",child: Text("TKR")),
              DropdownMenuItem(value: "TSM",child: Text("TSM")),
              DropdownMenuItem(value: "KEPERAWATAN",child: Text("KEPERAWATAN")),
              DropdownMenuItem(value: "TEKNIK PENGELASAN",child: Text("TEKNIK PENGELASAN")),
            ], onChanged: (value){
              setState(() {
                selectedJurusan = value;
              });
            }),
            SizedBox(height: 10,),
            DropdownButtonFormField<String>(
              value: selectedkategori,
              decoration: InputDecoration(
                label: Text("JURUSAN",style: TextStyle(fontWeight: FontWeight.bold),),
                border: OutlineInputBorder()
              ),
              items: [DropdownMenuItem(value: "SARANA",child: Text("SARANA")),
              DropdownMenuItem(value: "KEAMANAN",child: Text("KEAMANAN")),
              DropdownMenuItem(value: "KEBERSIHAN",child: Text("KEBERSIHAN")),
            ], onChanged: (value){
              setState(() {
                selectedkategori = value;
              });
            }),
            SizedBox(height: 10,),
            TextField(controller: lokasiController,
              decoration: InputDecoration(
                label: Text("LOKASI",style: TextStyle(fontWeight: FontWeight.bold),),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(controller: keteranganController,
            maxLines: 3,
              decoration: InputDecoration(
                label: Text("KETERANGAN",style: TextStyle(fontWeight: FontWeight.bold),),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 30,),
            SizedBox(
              child: ElevatedButton(onPressed: simpan, child: Text('KIRIM ASPIRASI',style: TextStyle(fontWeight: FontWeight.bold),),
              style: ElevatedButton.styleFrom(backgroundColor: Color.fromARGB(255, 204, 45, 236),foregroundColor: Colors.white,),),
              width: double.infinity,
            ),
            SizedBox(height: 15,),
            SizedBox(
              child: ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Lihat()));}, child: Text('LIHAT ASPIRASI',style: TextStyle(fontWeight: FontWeight.bold,color: Color.fromARGB(255, 204, 45, 236),),),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white, side: BorderSide(color: Color.fromARGB(255, 204, 45, 236),width: 2),),),
              width: double.infinity,
            )
          ],
        ),
      ),
    );
  }
}