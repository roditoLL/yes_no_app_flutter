import 'package:flutter/material.dart';

void main() => runApp(const YesNoScreen());

class YesNoScreen extends StatelessWidget {
  const YesNoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //se puede poner en el centro el titulo, utilizando el centertitle
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              "https://tse1.explicit.bing.net/th/id/OIP.hFJjFl4Y-TLO2Z-xgJbFwQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
            ),
          ),
        ),
        title: Text("Mi amiguis😊"),
        //centerTitle: true,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //El safeArea utiliza el area segura para colocar los items.
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 100,
                itemBuilder: (context, index) {
                  return Text('Indice: $index');
                },
              ),
            ),
            Text("Hola mundo"),
          ],
        ),
      ),
    );
  }
}
