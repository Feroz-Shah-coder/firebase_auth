import "package:flutter/material.dart";

class CustomButton extends StatelessWidget {
  final String tittle;
  final bool loading;
  final VoidCallback onTap;
  const CustomButton({super.key, required this.tittle, required this.onTap, this.loading = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(color: const Color.fromARGB(255, 5, 147, 52)),
        child: Center(
          child: loading ? CircularProgressIndicator( strokeWidth: 4, color: Colors.white,) : Text(
            tittle,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
