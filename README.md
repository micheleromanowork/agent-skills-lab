# agent-skills-lab

Raccolta di repo di skill/plugin per agenti di coding, tenute come **submodule** (solo consultazione, nessuna skill attiva qui).

| Repo | Cosa fa | Priorità | Installazione |
|---|---|---|---|
| [ponytail](repos/ponytail) | Stile "poco codice, poca prosa" via hook a ogni sessione. Benchmark loro: -45% token | Alta, da misurare su 1 repo | `/plugin marketplace add DietrichGebert/ponytail` poi `/plugin install ponytail@ponytail` (2 messaggi separati) |
| [hallmark](repos/hallmark) | 50 temi, build della pagina in base allo scopo, linter in Chrome reale | Alta, per landing e redesign prospect | `npx skills add nutlope/hallmark -g` |
| [impeccable](repos/impeccable) | Comandi di design (`polish`, `bolder`, `critique`, `audit`) | Media, si sovrappone a hallmark | `npx impeccable install` poi `/impeccable init` |
| [anatomy](repos/anatomy) | Figure isometriche interattive per spiegare un concetto | Bassa, utile per pitch e clienti | `npx skills add wheresryan22/anatomy -g -a claude-code` |
| [ecc](repos/ecc) | 72 agenti, 328 skill, hook, regole, memoria | Bassa, troppo pesante sul piano Pro: estrarre solo singole skill | `npx ecc-universal@2.2.3 setup` |

## Uso

```bash
git clone --recurse-submodules https://github.com/micheleromanowork/agent-skills-lab
# già clonato:
git submodule update --init --depth 1
# vedere cosa è cambiato upstream rispetto al commit fissato:
scripts/check-updates.sh
```

Il file [RADAR.md](RADAR.md) tiene l'aggiornamento su ciò che può servire a Peloro Digital e al lavoro in Daicar.

## Nota

Le repo sono di terzi: rispetta le loro licenze se copi codice altrove. Se un autore cancella o riscrive la repo, il submodule perde il riferimento: in quel caso fai un fork.
