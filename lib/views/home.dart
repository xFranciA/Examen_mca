import 'package:flutter/material.dart';
import 'package:mi_control_academico/class/classone.dart';
import 'package:mi_control_academico/class/classtwo.dart';
import 'package:mi_control_academico/class/classthree.dart';
import 'package:mi_control_academico/class/classfour.dart';
import 'package:mi_control_academico/class/classfive.dart';


class Homeview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Control Académico'),
      ),
      body: ListView(
        children: [
          SizedBox(height: 20),
        
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network('https://img.freepik.com/fotos-premium/icono-perfil-usuario-etiqueta-sobre-fondo-morado_824086-2674.jpg?semt=ais_incoming&w=740&q=80',
                width: 200,
                height: 200,
              ),
            ),
          ),
          SizedBox(height: 20),
            Center(
            child: Text( 'FRANCI SUYAPA ABREGO CRUZ',style: TextStyle( fontSize: 20,fontWeight: FontWeight.bold ),
            textAlign: TextAlign.center, ),),
          SizedBox(height: 20),
          Container(
            color: const Color.fromARGB(255, 183, 131, 229),
            child: ListTile(
              title: Text('Ingles IV',style: TextStyle(color: const Color.fromARGB(255, 250, 248, 248) ),),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => ClassOne()),
                );
              },
            ),
          ),
        
          Container(
            color: const Color.fromARGB(255, 183, 131, 229),
            child: ListTile(
              title: Text('Control Estadistico de la Calidad',style: TextStyle(color: const Color.fromARGB(255, 250, 248, 248) ),),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => Classtwo()),
                );
              },
            ),
          ),
        
          Container(
            color: const Color.fromARGB(255, 183, 131, 229),
            child: ListTile(
              title: Text('Seminario de Hardware y Electricidad',style: TextStyle(color: const Color.fromARGB(255, 250, 248, 248) ),),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => Classthree()),
                );
              },
            ),
          ),

          Container(
            color: const Color.fromARGB(255, 183, 131, 229),
            child: ListTile(
              title: Text('Programacion Movil II',style: TextStyle(color: const Color.fromARGB(255, 250, 248, 248) ),),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => Classfour()),
                );
              },
            ),
          ),

          Container(
            color: const Color.fromARGB(255, 183, 131, 229),
            child: ListTile(
              title: Text('Programacion Multiplataforma',style: TextStyle(color: const Color.fromARGB(255, 250, 248, 248) ),),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => Classfive()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}