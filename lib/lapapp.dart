import 'package:flutter/material.dart';

class Lab1 extends StatefulWidget {
  const Lab1({super.key});

  @override
  State<Lab1> createState() => _Lab1State();
}

class _Lab1State extends State<Lab1> {
  //set controller text field
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtLastname = TextEditingController();
  //password
  TextEditingController txtpwd = TextEditingController();

  //focusNode
  FocusNode ftxtUsername = FocusNode();

  @override
  void dispose() {
    txtUsername.dispose();
    txtLastname.dispose();
    txtpwd.dispose();
    ftxtUsername.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: txtUsername,
                focusNode: ftxtUsername,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  labelText: 'ຊື່',
                  filled: true,
                  fillColor: Colors.white,
                  labelStyle: TextStyle(color: Colors.blue, fontSize: 18),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
              child: TextField(
                controller: txtpwd,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  labelText: 'ລະຫັດຜ່ານ',
                  filled: true,
                  fillColor: Colors.white,
                  labelStyle: TextStyle(color: Colors.blue, fontSize: 18),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${txtUsername.text} ສູ່ລະບົບ\nລະຫັດຜ່ານ: ${txtpwd.text}',
                            style: TextStyle(fontSize: 18),
                          ),
                          duration: Duration(seconds: 8),
                        ),
                      );
                    });
                  },
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      'ເຂົ້າສູ່ລະບົບ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                  onPressed: () {
                    //clear text fields
                    setState(() {
                      txtUsername.clear();
                      txtpwd.clear();
                      //foucus back to username
                      Future.microtask(() {
                        FocusScope.of(context).requestFocus(ftxtUsername);
                      });
                    });
                  },
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      'ຍົກເລີກ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}