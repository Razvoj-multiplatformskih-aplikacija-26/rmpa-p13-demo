import 'package:flutter/material.dart';

import 'platforma/putanje.dart';

class KarticaRezervacije extends StatelessWidget {
  const KarticaRezervacije({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.table_restaurant),
            SizedBox(width: 12),
            Text('Sto 4 · 4 osobe'),
            Spacer(),
            Text('25. 12. u 19:00'),
          ],
        ),
      ),
    );
  }
}

class MestoPotvrde extends StatelessWidget {
  const MestoPotvrde({super.key, required this.razdvajac});

  final String razdvajac;

  @override
  Widget build(BuildContext context) {
    return Text('Potvrda: Dokumenti${razdvajac}Rezervacije');
  }
}

class EkranRezervacije extends StatefulWidget {
  const EkranRezervacije({super.key});

  @override
  State<EkranRezervacije> createState() => _EkranRezervacijeState();
}

class _EkranRezervacijeState extends State<EkranRezervacije> {
  var _potvrdjeno = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rezervacija')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const KarticaRezervacije(),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton(onPressed: () => setState(() => _potvrdjeno = false), child: const Text('Otkaži')),
                const SizedBox(width: 8),
                FilledButton(onPressed: () => setState(() => _potvrdjeno = true), child: const Text('Potvrdi')),
              ],
            ),
            if (_potvrdjeno) ...[
              const SizedBox(height: 12),
              const Text('Potvrđeno'),
              MestoPotvrde(razdvajac: razdvajac),
            ],
          ],
        ),
      ),
    );
  }
}
