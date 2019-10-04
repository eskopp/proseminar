# Proseminar: Probabilistische Datenbanken

Website: <https://proseminar.erikskopp.de>

Vorlage für die Ausarbeitung zum Paper [arXiv:1910.02048](https://arxiv.org/abs/1910.02048)
von Amarilli und Ceylan. **Stand: nur Gerüst.**

| Ordner | Inhalt |
| --- | --- |
| `paper/` | Ausarbeitung in LaTeX (Vorlage des Fachgebiets Algorithmik) |
| `praxis/` | Platzhalter für den Praxisteil in JavaScript |
| `site/` | Website mit Hugo und Hextra |

```sh
make paper   # PDF, braucht Docker
make test    # braucht Node
make site    # alles, braucht Hugo und Go
```

Ein Push auf `main` baut alles und veröffentlicht die Website.
