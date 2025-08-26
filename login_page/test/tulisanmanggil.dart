      // // body dengan backgroun gambar
      // body: Container(
      //   decoration: const BoxDecoration(
      //     image: DecorationImage(
      //       image: AssetImage("assets/images/backgroun.jpg"),
      //     ),
      //   ),

      //   // biar bisa di scrool
      //   child: SingleChildScrollView(
      //     child: Column(
      //       // biar ke pojok awal
      //       mainAxisAlignment: MainAxisAlignment.start,
      //       children: [
      //         Row(
      //           crossAxisAlignment: CrossAxisAlignment.end,
      //           children: [
      //             Text(
      //               "$randomGreeting $textUsername",
      //               style: TextStyle(
      //                 color: Colors.black,
      //                 fontSize: 28,
      //                 fontWeight: FontWeight.bold,
      //               ),
      //             ),
      //             Container(
      //               height: 32,
      //               width: 32,
      //               decoration: BoxDecoration(
      //                 shape: BoxShape.circle,
      //                 image: DecorationImage(
      //                   image: AssetImage("assets/images/profile.png"),
      //                 ),
      //               ),
      //             ),
      //             SizedBox(width: 24),
      //           ],
      //         ),

      //         Align(
      //           alignment: Alignment.bottomCenter,
      //           child: Container(
      //             height: MediaQuery.of(context).size.height * 0.62,
      //             width: width,
      //             decoration: const BoxDecoration(
      //               color: Colors.lightBlue,
      //               borderRadius: BorderRadius.only(
      //                 topLeft: Radius.circular(25),
      //                 topRight: Radius.circular(25),
      //               ),
      //             ),
      //             child: Padding(
      //               padding: const EdgeInsets.all(24),
      //               child: Column(
      //                 crossAxisAlignment: CrossAxisAlignment.start,
      //                 children: [const Text("Apa Rencanamu hari ini?")],
      //               ),
      //             ),
      //           ),
      //         ),

      //         ElevatedButton(
      //           onPressed: () {
      //             Navigator.push(
      //               context,
      //               MaterialPageRoute(builder: (context) => Hal3()),
      //             );
      //           },
      //           child: Text("Menuju hal 3"),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),