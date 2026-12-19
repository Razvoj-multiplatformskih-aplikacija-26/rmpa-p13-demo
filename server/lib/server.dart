Map<String, Object?> odgovor(String zahtev) => switch (zahtev) {
      'GET /rezervacije/42' => {'id': 42, 'sto': 4, 'pocetak': '2026-12-25T19:00', 'osobe': 4},
      _ => {'greska': 'nepoznat zahtev'},
    };
