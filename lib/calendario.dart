import 'package:flutter/material.dart';

class CalendarioSemanal extends StatelessWidget {
  final List<String> dias = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'];
  final List<String> horas = [
    '1 PM', '2 PM', '3 PM', '4 PM', '5 PM', '6 PM', '7 PM', '8 PM', '9 PM', '10 PM', '11 PM'
  ];

  // Tareas estáticas: Map<día, Map<hora, tarea>>
  final Map<String, Map<String, List<String>>> tareas = {
    'Dom': {
      '1 PM': ['Casa', 'Desayuno familiar', 'Reunión Zoom'],
      '3 PM': ['Ir al parque', 'Llamar a mamá'],
      '6 PM': ['Ver película', 'Cena especial'],
    },
    'Lun': {
      '1 PM': ['Clase de matemáticas', 'Casa'],
      '2 PM': ['Reunión equipo', 'Enviar reporte'],
      '4 PM': ['Gimnasio', 'Leer libro'],
      '6 PM': ['Estudiar Flutter', 'Cocinar'],
    },
    'Mar': {
      '2 PM': ['Tarea de inglés', 'Videollamada'],
      '3 PM': ['Comprar víveres', 'Pagar servicios'],
      '5 PM': ['Estudiar', 'Jugar fútbol'],
    },
    'Mié': {
      '1 PM': ['Revisión médica', 'Casa'],
      '4 PM': ['Día de las Fuerzas A', 'Tarea de historia'],
      '7 PM': ['Cine', 'Cena con amigos'],
    },
    'Jue': {
      '2 PM': ['Clase de arte', 'Casa'],
      '5 PM': ['Reunión Zoom', 'Estudiar'],
      '8 PM': ['Ver serie', 'Cocinar'],
    },
    'Vie': {
      '1 PM': ['Casa', 'Desayuno especial'],
      '6 PM': ['Asesoramiento Prete', 'Tarea de física', 'Llamar a papá'],
      '9 PM': ['Fiesta', 'Ver película'],
    },
    'Sáb': {
      '2 PM': ['Casa', 'Limpiar cuarto'],
      '4 PM': ['Estudiar Flutter', 'Jugar videojuegos'],
      '7 PM': ['Cena familiar', 'Leer novela'],
    },
  };

  @override
  Widget build(BuildContext context) {
    DateTime hoy = DateTime.now();
  String mes = _nombreMes(hoy.month);
  int anio = hoy.year;
  int diaActual = hoy.weekday % 7; // 0=Dom, 1=Lun, ...

    return Scaffold(
      backgroundColor: Color(0xFF181818),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.calendar_today, color: Colors.white),
            SizedBox(width: 8),
            Text('$mes de $anio', style: TextStyle(color: Colors.white)),
          ],
        ),
        backgroundColor: Color(0xFF181818),
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: Color(0xFF23272A),
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: dias.asMap().entries.map((entry) {
                int idx = entry.key;
                String d = entry.value;
                bool esHoy = idx == diaActual;
                return Expanded(
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      decoration: esHoy
                          ? BoxDecoration(
                              color: Colors.blueAccent,
                              shape: BoxShape.circle,
                            )
                          : null,
                      child: Text(
                        d,
                        style: TextStyle(
                          color: esHoy ? Colors.white : Colors.white70,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.white12)),
              ),
              child: ListView.builder(
                itemCount: horas.length,
                itemBuilder: (context, rowIdx) {
                  return Container(
                    height: 56,
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.white12)),
                    ),
                    child: Row(
                      children: dias.map((dia) {
                        List<String>? listaTareas = tareas[dia]?[horas[rowIdx]];
                        return Expanded(
                          child: Container(
                            alignment: Alignment.center,
                            child: listaTareas != null
                              ? SingleChildScrollView(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: listaTareas.map((tarea) => EventoWidget(
                                      hora: horas[rowIdx],
                                      titulo: tarea,
                                      color: _colorTarea(tarea),
                                    )).toList(),
                                  ),
                                )
                              : SizedBox.shrink(),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _nombreMes(int mes) {
    const nombres = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    return nombres[mes - 1];
  }

  Color _colorTarea(String tarea) {
    if (tarea == 'Casa') return Colors.blue[700]!;
    if (tarea == 'Día de las Fuerzas A') return Colors.green[700]!;
    if (tarea == 'Asesoramiento Prete') return Colors.blue[300]!;
    return Colors.orangeAccent;
  }
}

class EventoWidget extends StatelessWidget {
  final String hora;
  final String titulo;
  final Color color;

  const EventoWidget({
    required this.hora,
    required this.titulo,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Flexible(
            child: Text(hora,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: 8),
          Flexible(
            child: Text(titulo,
              style: TextStyle(color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
