import 'package:flutter/material.dart';

class CampoTexto extends StatefulWidget{
  final String hint;

  final IconData icone;

  final bool senha;

  const CampoTexto(
    {
      super.key,
      required this.hint,
      required this.icone,
      this.senha = false, 
    });

    @override
    State<CampoTexto> createState() => _CampoTextoState();

}
class _CampoTextoState extends State<CampoTexto>{
  bool ocultaSenha = true;
  @override
  Widget build(BuildContext context) {
    
    return TextField(
      obscureText: widget.senha ? ocultaSenha: false,
      decoration: InputDecoration(
        hintText: widget.hint,
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Icon(widget.icone),
        contentPadding: EdgeInsets.symmetric(vertical: 0),

        suffixIcon: widget.senha ? IconButton(
          icon: Icon(
            ocultaSenha ? Icons.visibility_off: Icons.visibility,
            // size: 25,
          ),
          onPressed: (){
            setState(() {
              ocultaSenha =! ocultaSenha;
            });
          },
        ): null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

