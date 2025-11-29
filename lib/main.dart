import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:tpmod12/firebase_options.dart';
import 'package:tpmod12/firestore_service.dart';

Future<void> main() async
{ 
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget 
{
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return const MaterialApp(
      title: "Firebase Test",
      debugShowCheckedModeBanner: false,
      home: MyApp(),
    );
  }
}

class MyApp extends StatefulWidget
{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> 
{
  late final FirestoreService firestoreService;
  late final TextEditingController kontrollerNama;
  late final TextEditingController kontrollerDeskripsi;

  @override
  void initState() 
  {
    super.initState();
    firestoreService = FirestoreService();
    kontrollerNama = TextEditingController();
    kontrollerDeskripsi = TextEditingController();
  }

  @override
  void dispose() 
  {
    kontrollerDeskripsi.dispose();
    kontrollerNama.dispose();
    firestoreService.dispose();
    super.dispose();
  }

  Future<void> _refreshData() async {await firestoreService.getUserRefresh();}

  Future<void> _tambahData() async
  {
    kontrollerNama.clear();
    kontrollerDeskripsi.clear();

    final bool konfirmasi = await showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Penting untuk Android
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.only(
        topLeft: Radius.circular(16.0),
        topRight: Radius.circular(16.0)
      )),
      builder: (BuildContext context)
      {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text(
                  'Tambah data baru',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 18.0,
                    fontWeight: FontWeight.w500
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                TextField(
                  style: WidgetStateTextStyle.resolveWith(
                    (Set<WidgetState> states)
                    {
                      if (states.contains(WidgetState.focused)) 
                      {
                        return const TextStyle(
                          color: Color.fromARGB(255, 30, 136, 229),
                          backgroundColor: Color.fromARGB(255, 238, 238, 238),
                          fontFamily: "Roboto",
                          fontSize: 14.0,
                          fontWeight: FontWeight.w500
                        );
                      }
                      return const TextStyle(
                        color: Color.fromARGB(255, 66, 165, 245),
                        backgroundColor: Color.fromARGB(255, 189, 189, 189),
                        fontFamily: "Roboto",
                        fontSize: 12.0,
                        fontWeight: FontWeight.w300
                      );
                    }
                  ),
                  decoration: InputDecoration(
                    labelText: "Nama",
                    alignLabelWithHint: true,
                    contentPadding: EdgeInsets.all(16.0),
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16.0)))
                  ),
                  controller: kontrollerNama,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 120,
                  child: TextField(
                    style: WidgetStateTextStyle.resolveWith(
                      (Set<WidgetState> states)
                      {
                        if (states.contains(WidgetState.focused)) 
                        {
                          return const TextStyle(
                            color: Color.fromARGB(255, 30, 136, 229),
                            backgroundColor: Color.fromARGB(255, 238, 238, 238),
                            fontFamily: "Roboto",
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500
                          );
                        }
                        return const TextStyle(
                          color: Color.fromARGB(255, 66, 165, 245),
                          backgroundColor: Color.fromARGB(255, 189, 189, 189),
                          fontFamily: "Roboto",
                          fontSize: 12.0,
                          fontWeight: FontWeight.w300
                        );
                      }
                    ),
                    textAlign: TextAlign.left,
                    textAlignVertical: TextAlignVertical.top,
                    expands: true,
                    minLines: null,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      labelText: "Deskripsi",
                      alignLabelWithHint: true,
                      contentPadding: EdgeInsets.all(16.0),
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16.0)))
                    ),
                    controller: kontrollerDeskripsi,
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                        (Set<WidgetState> states)
                        {
                          if (states.contains(WidgetState.pressed)) 
                          {
                            return const TextStyle(
                              fontFamily: "Roboto",
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500
                            );
                          }
                          return const TextStyle(
                            fontFamily: "Roboto",
                            fontSize: 14.0,
                            fontWeight: FontWeight.w300
                          );
                        }
                      ),
                      backgroundColor: WidgetStateProperty.resolveWith(
                        (Set<WidgetState> states)
                        {
                          if (states.contains(WidgetState.pressed)) {return Colors.blue.shade700;}
                          return Colors.blue;
                        }
                      ),
                      foregroundColor: WidgetStateProperty.resolveWith(
                        (Set<WidgetState> states)
                        {
                          if (states.contains(WidgetState.pressed)) {return Colors.white54;}
                          return Colors.white;
                        }
                      ),
                      shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
                        (Set<WidgetState> states)
                        {
                          if (states.contains(WidgetState.pressed)) 
                          {
                            return RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8.0));  
                          }
                          return RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(6.0));
                        }
                      ),
                      side: WidgetStateProperty.resolveWith<BorderSide>(
                        (Set<WidgetState> states)
                        {
                          if (states.contains(WidgetState.pressed)) 
                          {
                            return BorderSide(
                              color: Colors.cyan.shade600, 
                              width: 3.0
                            );
                          }
                          return BorderSide(
                            color: Colors.cyan,
                            width: 1.0
                          );
                        }
                      ),
                      padding: WidgetStateProperty.resolveWith<EdgeInsets>(
                        (Set<WidgetState> states)
                        {
                          if (states.contains(WidgetState.pressed)) 
                          {
                            return EdgeInsets.symmetric(vertical: 16, horizontal: 26);
                          }
                          return EdgeInsets.symmetric(vertical: 14, horizontal: 24);
                        }
                      )
                    ), 
                    onPressed: () => Navigator.of(context).pop(true), 
                    child: const Text("Save")
                  ),
                )
              ],
            ),
          ),
        );
      }
    ) ?? false;

    if (!konfirmasi) {return;}

    if (context.mounted) {showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CircularProgressIndicator(trackGap: 1),
            SizedBox(width: 15),
            Text(
              "Menambahkan data baru...",
              style: TextStyle(
                color: Colors.deepOrange,
                fontFamily: "Roboto",
                fontSize: 16.0,
                fontWeight: FontWeight.w400
              )
            )
          ]
        )
      )
    );}

    try 
    {
      if(kontrollerNama.text.isEmpty || kontrollerDeskripsi.text.isEmpty){throw FlutterError("Konten kosong, tidak ada yang bisa dimodifikasi.");}
      await firestoreService.addUser(
        kontrollerNama.text, 
        kontrollerDeskripsi.text
      );
    } 
    on FlutterError catch (err) {stderr.write("Error saat menambahkan data: $err");}

    if (context.mounted) {Navigator.pop(context);}
    _refreshData();
  }

  Future<void> _ubahData(String id, {String currentName = '', String currentDescription = ''}) async 
  {
    kontrollerNama.text = currentName;
    kontrollerDeskripsi.text = currentDescription;

    final bool konfirmasi = await showDialog(
      context: context, 
      builder: (BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16.0)),
        title: const Text(
          "Ubah data",
          style: TextStyle(
            fontFamily: "Roboto",
            fontSize: 18.0,
            fontWeight: FontWeight.bold
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              style: WidgetStateTextStyle.resolveWith(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.focused)) 
                  {
                    return const TextStyle(
                      color: Color.fromARGB(255, 30, 136, 229),
                      backgroundColor: Color.fromARGB(255, 238, 238, 238),
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500
                    );
                  }
                  return const TextStyle(
                    color: Color.fromARGB(255, 66, 165, 245),
                    backgroundColor: Color.fromARGB(255, 189, 189, 189),
                    fontFamily: "Roboto",
                    fontSize: 12.0,
                    fontWeight: FontWeight.w300
                  );
                }
              ),
              decoration: InputDecoration(
                labelText: "Nama",
                alignLabelWithHint: true,
                contentPadding: EdgeInsets.all(16.0),
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16.0)))),
              controller: kontrollerNama,
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 120,
              child: TextField(
                style: WidgetStateTextStyle.resolveWith(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.focused)) 
                    {
                      return const TextStyle(
                        color: Color.fromARGB(255, 30, 136, 229),
                        backgroundColor: Color.fromARGB(255, 238, 238, 238),
                        fontFamily: "Roboto",
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500
                      );
                    }
                    return const TextStyle(
                      color: Color.fromARGB(255, 66, 165, 245),
                      backgroundColor: Color.fromARGB(255, 189, 189, 189),
                      fontFamily: "Roboto",
                      fontSize: 12.0,
                      fontWeight: FontWeight.w300
                    );
                  }
                ),
                textAlign: TextAlign.left,
                textAlignVertical: TextAlignVertical.top,
                expands: true,
                minLines: null,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  labelText: "Deskripsi",
                  alignLabelWithHint: true,
                  contentPadding: EdgeInsets.all(16.0),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16.0)))
                ),
                controller: kontrollerDeskripsi,
              ),
            ),
          ],
        ),
        actions: <Widget>[
            ElevatedButton(
              style: ButtonStyle(
                textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return const TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500
                      );  
                    }
                    return const TextStyle(
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w300
                    );
                  }
                ),
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.red.shade700;} // Warna saat ditekan
                    return Colors.red;
                  }
                ),
                foregroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.white54;}
                    return Colors.white;
                  }
                ),
                shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8.0));  
                    }
                    return RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(6.0));
                  }
                ),
                side: WidgetStateProperty.resolveWith<BorderSide>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return BorderSide(
                        color: Colors.deepOrange.shade600, 
                        width: 3.0
                      );
                    }
                    return BorderSide(
                      color: Colors.deepOrange,
                      width: 1.0
                    );
                  }
                ),
                padding: WidgetStateProperty.resolveWith<EdgeInsets>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return EdgeInsets.symmetric(vertical: 16, horizontal: 26);
                    }
                    return EdgeInsets.symmetric(vertical: 14, horizontal: 24);
                  }
                )
              ),
              child: const Text('Batal'), 
              onPressed: () 
              {
                Navigator.of(context).pop(false);
                _refreshData();
              }
            ),
          const SizedBox(width: 10),
          ElevatedButton(
            style: ButtonStyle(
              textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) 
                  {
                    return const TextStyle(
                      fontFamily: "Roboto",
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500
                    );  
                  }
                  return const TextStyle(
                    fontFamily: "Roboto",
                    fontSize: 14.0,
                    fontWeight: FontWeight.w300
                  );
                }
              ),
              backgroundColor: WidgetStateProperty.resolveWith<Color>(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) {return Colors.blue.shade700;} // Warna saat ditekan
                  return Colors.blue;
                }
              ),
              foregroundColor: WidgetStateProperty.resolveWith<Color>(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) {return Colors.white54;}
                  return Colors.white;
                }
              ),
              shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) 
                  {
                    return RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8.0));  
                  }
                  return RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(6.0));
                }
              ),
              side: WidgetStateProperty.resolveWith<BorderSide>(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) 
                  {
                    return BorderSide(
                      color: Colors.cyan.shade600, 
                      width: 3.0
                    );
                  }
                  return BorderSide(
                    color: Colors.cyan,
                    width: 1.0
                  );
                }
              ),
              padding: WidgetStateProperty.resolveWith<EdgeInsets>(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) 
                  {
                    return EdgeInsets.symmetric(vertical: 16, horizontal: 26);
                  }
                  return EdgeInsets.symmetric(vertical: 14, horizontal: 24);
                }
              )
            ),
            child: const Text('Simpan'), 
            onPressed: () => Navigator.of(context).pop(true)
          )
        ],
      )
    ) ?? false;
    
    if (!konfirmasi) {return;}

    // 1. Show Loading Indicator (A simple non-dismissible dialog)
    if (context.mounted) 
    {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Row(
            children: <Widget>[
              CircularProgressIndicator(trackGap: 1),
              SizedBox(width: 15),
              Text(
                "Memodifikasi data...",
                style: TextStyle(
                  color: Color.fromARGB(255, 239, 83, 80),
                  fontFamily: "Roboto",
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400
                )
              ),
            ],
          ),
        ),
      );
    }

    try 
    {
      final String nama = kontrollerNama.text.trim();
      final String deskripsi = kontrollerDeskripsi.text.trim();

      if(id == "" || id.isEmpty){throw Exception("Indeks kosong");}

      if (nama.isEmpty || deskripsi.isEmpty) {throw FlutterError("Konten kosong, tidak ada yang bisa dimodifikasi.");}

      // Update 
      await firestoreService.updateUser(id, nama, deskripsi);
    } 
    on FlutterError catch (err) {stderr.write("Error saat memodifikasi teks ($id): $err");}
    catch (err) {stderr.write("Error saat memodifikasi data: $err");}

    if (context.mounted) {Navigator.pop(context);}
    _refreshData();
  }

  Future<void> _deleteAllUsers() async 
  {
    final bool konfirmasi = await showDialog(
      context: context, 
      builder: (BuildContext context)
      {
        return AlertDialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16.0))),
          title: const Text("Konfirmasi Penghapusan"),
          content: const Text("Anda yakin ingin **menghapus semua data**? Tindakan ini tidak dapat dibatalkan."),
          actions: <Widget>[
            TextButton(
              style: ButtonStyle(
                textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return const TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600
                      ); // Pengaturan teks saat ditekan
                    }

                    return const TextStyle(
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w300
                    ); // Pengaturan teks default
                  }
                ),
                foregroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) 
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.blue.shade700;} // Warna saat ditekan
                    return Colors.blue; // Warna default
                  },
                ),
              ),
              onPressed: () => Navigator.of(context).pop(false), // "No" atau Batal
              child: const Text("Batal"),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              style: ButtonStyle(
                textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return const TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600
                      ); // Pengaturan teks saat ditekan 
                    }

                    return const TextStyle(
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w300
                    ); // Pengaturan teks default
                  }
                ),
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) 
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.red.shade700;} // Warna saat ditekan
                    return Colors.red; // Warna default
                  },
                ),
                foregroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.white54;} // Warna saat ditekan
                    return Colors.white; // Warna default
                  }
                ),
                shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
                  (Set<WidgetState> states)
                  {
                    if(states.contains(WidgetState.pressed))
                    {
                      return RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(16.0),
                        side: const BorderSide(
                          color: Color.fromARGB(255, 167, 106, 0),
                          width: 5
                        )
                      ); // Bentuk dialog saat ditekan
                    }
                    return RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8.0),
                      side: const BorderSide(
                        color: Color.fromARGB(168, 212, 127, 0),
                        width: 1
                      )
                    ); // Bentuk dialog default
                  }
                )
              ),
              onPressed: () => Navigator.of(context).pop(true), // "Yes" atau Lanjutkan
              child: const Text("Hapus"),
            ),
          ],
        );
      }
    ) ?? false; // Nilai default jika dialog ditutup tanpa memilih

    if(!konfirmasi){return;}
    
    // 1. Show Loading Indicator (A simple non-dismissible dialog)
    if (context.mounted) 
    {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Row(
            children: <Widget>[
              CircularProgressIndicator(trackGap: 1),
              SizedBox(width: 15),
              Text(
                "Menghapus semua data...",
                style: TextStyle(
                  color: Color.fromARGB(255, 239, 83, 80),
                  fontFamily: "Roboto",
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400
                )
              ),
            ],
          ),
        ),
      );
    }

    try {await firestoreService.clear();} 
    catch (e) {stderr.write("Error saat menghapus semua data: $e");}

    if (context.mounted) {Navigator.pop(context);}
    _refreshData();
  }

  Future<void> _deleteUsersById(String id) async 
  {
    final bool konfirmasi = await showDialog(
      context: context, 
      builder: (BuildContext context)
      {
        return AlertDialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16.0))),
          title: const Text("Konfirmasi Penghapusan"),
          content: const Text("Anda yakin ingin **menghapus semua data**? Tindakan ini tidak dapat dibatalkan."),
          actions: <Widget>[
            TextButton(
              style: ButtonStyle(
                textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return const TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600
                      ); // Pengaturan teks saat ditekan
                    }

                    return const TextStyle(
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w300
                    ); // Pengaturan teks default
                  }
                ),
                foregroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) 
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.blue.shade700;} // Warna saat ditekan
                    return Colors.blue; // Warna default
                  },
                ),
              ),
              onPressed: () => Navigator.of(context).pop(false), // "No" atau Batal
              child: const Text("Batal"),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              style: ButtonStyle(
                textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) 
                    {
                      return const TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600
                      ); // Pengaturan teks saat ditekan 
                    }

                    return const TextStyle(
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w300
                    ); // Pengaturan teks default
                  }
                ),
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) 
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.red.shade700;} // Warna saat ditekan
                    return Colors.red; // Warna default
                  },
                ),
                foregroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states)
                  {
                    if (states.contains(WidgetState.pressed)) {return Colors.white54;} // Warna saat ditekan
                    return Colors.white; // Warna default
                  }
                ),
                shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
                  (Set<WidgetState> states)
                  {
                    if(states.contains(WidgetState.pressed))
                    {
                      return RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(16.0),
                        side: const BorderSide(
                          color: Color.fromARGB(255, 167, 106, 0),
                          width: 5
                        )
                      ); // Bentuk dialog saat ditekan
                    }
                    return RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8.0),
                      side: const BorderSide(
                        color: Color.fromARGB(168, 212, 127, 0),
                        width: 1
                      )
                    ); // Bentuk dialog default
                  }
                )
              ),
              onPressed: () => Navigator.of(context).pop(true), // "Yes" atau Lanjutkan
              child: const Text("Hapus"),
            ),
          ],
        );
      }
    ) ?? false; // Nilai default jika dialog ditutup tanpa memilih

    if(!konfirmasi){return;}
    
    // 1. Show Loading Indicator (A simple non-dismissible dialog)
    if (context.mounted) 
    {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Row(
            children: <Widget>[
              CircularProgressIndicator(trackGap: 1),
              SizedBox(width: 15),
              Text(
                "Menghapus data yang dipilih...",
                style: TextStyle(
                  color: Color.fromARGB(255, 239, 83, 80),
                  fontFamily: "Roboto",
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400
                )
              ),
            ],
          ),
        ),
      );
    }

    try {await firestoreService.deleteUser(id);} 
    catch (e) {stderr.write("Error saat menghapus data pada id ($id): $e");}

    if (context.mounted) {Navigator.pop(context);}
    _refreshData();
  }

  void tampilSnackBar()
  {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text(
        "Tambahkan data disini",
        style: TextStyle(
          fontSize: 18.0,
          color: Colors.blueGrey,
          fontFamily: "Roboto",
          fontWeight: FontWeight.w500
        )
      ),
      action: SnackBarAction(label: "Tambah", onPressed: _tambahData),
    ));
  }

  @override
  Widget build(BuildContext context) 
  {
    return StreamBuilder<QuerySnapshot<Object?>>(
      stream: firestoreService.getUsersSnapStreams(), 
      builder: (context, AsyncSnapshot<QuerySnapshot<Object?>> snapshot)
      {
        final List<QueryDocumentSnapshot<Object?>> docs = snapshot.data?.docs ?? [];
        
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'CRUD firestore',
              style: TextStyle(
                color: Colors.deepOrange,
                fontFamily: "Roboto",
                fontSize: 24.0,
                fontWeight: FontWeight.w700
              )
            ),
            actions: <Widget>[
              IconButton(
                style: ButtonStyle(
                  iconColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states)
                    {
                      if (states.contains(WidgetState.pressed)) {return Colors.red.shade700;}
                      return Colors.red;
                    }
                  )
                ),
                onPressed: docs.isEmpty ? null : _deleteAllUsers, 
                icon: Icon(Icons.delete)
              )
            ],
          ),
          // 3 'if-then's from previous code has been moved to this 3-layered ternary
          body: (snapshot.connectionState == ConnectionState.waiting) 
          ? const Center(child: CircularProgressIndicator(color: Colors.deepOrange)) 
          : (snapshot.hasError) 
          ? Center(child: Text(
              "Terjadi kesalahan saat mengambil data!",
              style: WidgetStateTextStyle.resolveWith(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) 
                  {
                    return const TextStyle(
                      color: Colors.grey,
                      fontFamily: "Roboto",
                      fontWeight: FontWeight.w500
                    );
                  }
                  return const TextStyle(
                    color: Colors.black,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w300
                  );
                }
              )
            ))
          : (docs.isEmpty) 
          ? Center(child: Text(
              "Tidak ada data!",
              style: WidgetStateTextStyle.resolveWith(
                (Set<WidgetState> states)
                {
                  if (states.contains(WidgetState.pressed)) 
                  {
                    return const TextStyle(
                      color: Colors.grey,
                      fontFamily: "Roboto",
                      fontWeight: FontWeight.w500
                    );
                  }
                  return const TextStyle(
                    color: Colors.black,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w300
                  );
                }
              ),
            ))
          : ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, int index)
            {
              final Map<String, dynamic> firebaseDataItem = docs[index].data() as Map<String, dynamic>;
              final String docId = docs[index].id;

              return Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 4.0, horizontal: 8.0),
                child: GestureDetector(
                  onTap: () =>  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => FirebaseDetailPage(
                      firebaseItem: firebaseDataItem,
                      documentId: docId,
                    ))
                  ),
                  child: Card(
                    elevation: 0,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      side: const BorderSide(
                        color: Color.fromARGB(255, 230, 230, 230),
                        width: 1
                      ),
                    ),
                    child: ListTile(
                      leading: Icon(
                        Icons.person,
                        color: Colors.grey,
                      ),
                      title: Text(
                        firebaseDataItem['nama'] ?? 'John/ Jane Doe',
                        style: const TextStyle(
                          fontFamily: "Roboto",
                          fontSize: 18.0,
                          fontWeight: FontWeight.normal
                        ),
                      ),
                      subtitle: Text(
                        firebaseDataItem['deskripsi'] ?? 'Lorem Ipsum Dolor Sit Amet...',
                        maxLines: 1, // Maksimal 1 baris
                        overflow: TextOverflow.ellipsis, // Gunakan '...' Apabila melebihi batas
                        style: const TextStyle(
                          fontFamily: "Roboto",
                          fontSize: 14.0,
                          fontWeight: FontWeight.normal
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            style: ButtonStyle(
                              iconColor: WidgetStateProperty.resolveWith<Color>(
                                (Set<WidgetState> states)
                                {
                                  if (states.contains(WidgetState.pressed)) {return Colors.lightBlue.shade700;} // Warna saat ditekan
                                  return Colors.lightBlue; // Warna default
                                }
                              )
                            ),
                            icon: const Icon(Icons.edit),
                            onPressed: () => _ubahData(
                              docId, 
                              currentName: firebaseDataItem['nama'], 
                              currentDescription: firebaseDataItem['deskripsi']
                            ),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            style: ButtonStyle(
                              iconColor: WidgetStateProperty.resolveWith<Color>(
                                (Set<WidgetState> states)
                                {
                                  if (states.contains(WidgetState.pressed)) {return Colors.red.shade700;} // Warna saat ditekan
                                  return Colors.red; // Warna default
                                }
                              )
                            ),
                            icon: const Icon(Icons.delete),
                            onPressed: () => _deleteUsersById(docId),
                          )
                        ],
                      ),
                      
                    ),
                  ),
                ),
              );              
            }
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: tampilSnackBar,
            child: Icon(Icons.add)
          )
        );
      }
    );
  }
}

// Hanya halaman informasi, jadi tidak butuh interaksi dinamis (stateful)
class FirebaseDetailPage extends StatelessWidget 
{
  final Map<String, dynamic> firebaseItem;
  final String documentId;
  
  // Mencegah laman detail kosong
  const FirebaseDetailPage({super.key, required this.firebaseItem, required this.documentId});

  @override
  Widget build(BuildContext context) 
  {
    final String title = firebaseItem["nama"] ?? 'Tanpa Nama';
    final String description = firebaseItem["deskripsi"] ?? 'Tanpa deskripsi';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Halaman Detail",
          style: TextStyle(
            fontSize: 18.0,
            fontFamily: "Roboto",
            fontWeight: FontWeight.bold
          ),
          textAlign: TextAlign.center
        ),
        automaticallyImplyLeading: false, // Ada logic untuk kembali ke halaman utama. Ini nggak usah dipakai
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          // Gunakan mainAxisSize.max untuk membuat Spacer() mendorong tombolnya ke bawah widget
          mainAxisSize: MainAxisSize.max, 
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 22.0,
                  fontFamily: "Roboto",
                  fontWeight: FontWeight.w700
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: Text(
                'ID Dokumen: $documentId',
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.grey,
                  fontFamily: "Roboto",
                  fontWeight: FontWeight.w300
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              description,
              style: const TextStyle(
                fontSize: 14.0,
                fontFamily: "Roboto",
                fontWeight: FontWeight.normal
              ),
              textAlign: TextAlign.justify,
            ),
            const Spacer(),
            // Mengurus laman kembali dari halaman detil
            Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(const Size.fromHeight(50)), // Make button full width
                  textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                    (Set<WidgetState> states)
                    {
                      if(states.contains(WidgetState.pressed))
                      {
                        return const TextStyle(
                          fontFamily: "Roboto", 
                          fontSize: 16.0, 
                          fontWeight: FontWeight.w600
                        ); // Pengaturan teks saat ditekan
                      }
                      return const TextStyle(
                        fontFamily: "Roboto", 
                        fontSize: 14.0, 
                        fontWeight: FontWeight.w300
                      ); // Pengaturan teks default
                    }
                  ),
                  foregroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) 
                    {
                      if (states.contains(WidgetState.pressed)) {return Colors.white54;} // Warna saat ditekan
                      return Colors.white; // Warna default
                    },
                  ),
                  backgroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states)
                    {
                      if (states.contains(WidgetState.pressed)) {return Colors.blue.shade700;} // Warna saat ditekan
                      return Colors.blue; // Warna default
                    }
                  ),
                  shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
                    (Set<WidgetState> states)
                    {
                      if(states.contains(WidgetState.pressed))
                      {
                        return RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                          side: const BorderSide(
                            color: Color.fromARGB(255, 0, 151, 167),
                            width: 5
                          )
                        ); // Bentuk dialog saat ditekan
                      }
                      return RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        side: const BorderSide(
                          color: Color.fromARGB(255, 0, 188, 212),
                          width: 1
                        )
                      ); // Bentuk dialog default
                    }
                  )
                ),
                child: const Text("KEMBALI"),
                onPressed: () => Navigator.pop(context),
              ),
            )
          ],
        ),
      ),
    );
  }
}