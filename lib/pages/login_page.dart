import 'dart:ui';
import 'package:flutter_application_2/widgets/campo_texto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "lib/src/background.png",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  padding: EdgeInsets.all(20),
                  width: size.width * 0.60,
                  height: 400,
                  decoration: BoxDecoration(color: Colors.white.withAlpha(40)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        Text(
                          "LOGIN",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 30),

                        TextFormField(
                          decoration: InputDecoration(
                            label: Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text("Email"),
                            ),
                            suffixIcon: Icon(Icons.email_outlined),
                            isDense: true,
                          ),
                        ),

                        SizedBox(height: 20),

                        CustomIcon(),

                        SizedBox(height: 5),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text("Esuqueceu a", style: TextStyle(fontSize: 12)),
                            TextButton(
                              style: ButtonStyle(
                                padding: WidgetStatePropertyAll(
                                  EdgeInsets.all(1),
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "senha?",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),

                        LembrarCheckBox(),

                        SizedBox(height: 20),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  49,
                                  107,
                                  155,
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Sem conta?",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                              ),
                            TextButton(
                              style: ButtonStyle(
                                padding: WidgetStatePropertyAll(
                                  EdgeInsets.all(1)
                                )
                              ),
                              onPressed: () {},
                              child: Text(
                                "Registre-se",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,cmdkey /delete:git:https://github.com
                                ),
                                ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LembrarCheckBox extends StatelessWidget {
  LembrarCheckBox({super.key});

  RxBool lembrar = false.obs;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Obx(
          () => Checkbox(
            value: lembrar.value,
            onChanged: (q) {
              lembrar.value = q ?? false;
            },
          ),
        ),
        Text(
          "Manter conectado",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ],
    );
  }
}

class CustomIcon extends StatelessWidget {
  CustomIcon({super.key});

  RxBool visibility = false.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TextFormField(
        obscureText: !visibility.value,
        decoration: InputDecoration(
          label: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Senha"),
          ),
          suffixIcon: IconButton(
            onPressed: () {
              visibility.value = !visibility.value;
            },
            icon: Icon(
              visibility.value
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
          ),
          isDense: true,
        ),
      ),
    );
  }
}
