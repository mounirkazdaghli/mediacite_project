import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import '../../controllers/borrowing_controller.dart';
import '../../controllers/user_controller.dart';

class BorrowScreen extends StatefulWidget {
  @override
  _BorrowScreenState createState() => _BorrowScreenState();
}

class _BorrowScreenState extends State<BorrowScreen> {
  MobileScannerController cameraController = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    final borrowingController = Provider.of<BorrowingController>(context);
    final userController = Provider.of<UserController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Emprunter un média'),
        actions: [
          IconButton(
            icon: Icon(Icons.flashlight_on),
            onPressed: () => cameraController.toggleTorch(),
          ),
          IconButton(
            icon: Icon(Icons.cameraswitch),
            onPressed: () => cameraController.switchCamera(),
          ),
        ],
      ),
      body: MobileScanner(
        controller: cameraController,
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            if (barcode.rawValue != null) {
              _processBarcode(barcode.rawValue!, borrowingController, userController);
            }
          }
        },
      ),
    );
  }

  void _processBarcode(String barcode, BorrowingController borrowingController, UserController userController) {
    // Assume barcode is mediaId
    if (userController.currentUser != null) {
      borrowingController.borrowMedia(userController.currentUser!.id, barcode);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Média emprunté!')));
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}