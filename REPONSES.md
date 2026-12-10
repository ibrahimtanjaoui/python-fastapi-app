# TP 8 – Stratégies GitHub Actions

## Q1. Combinaisons de la matrice de base

La matrice génère **6 jobs**. Les deux systèmes exécutent chacun les tests sur
trois versions de Python. Les six jobs ont réussi. [Exécution de la matrice de base](https://github.com/ibrahimtanjaoui/python-fastapi-app/actions/runs/48460419946)

| Runner | Versions de Python |
| --- | --- |
| `ubuntu-latest` | `3.11`, `3.12`, `3.13` |
| `windows-latest` | `3.11`, `3.12`, `3.13` |

## Q2. Effet de `exclude` et `include`

La matrice génère toujours **6 jobs**. `exclude` retire Windows avec Python 3.11,
puis `include` ajoute Ubuntu avec Python 3.14 et `experimental: true`. La règle
`continue-on-error` autorise un échec de ce seul job sans faire échouer le
workflow. Les six jobs ont réussi. [Exécution avec `exclude` et `include`](https://github.com/ibrahimtanjaoui/python-fastapi-app/actions/runs/48460492649)

## Q3. Tentative d’exclusion de Python 3.14

Ajouter Python 3.14 à `exclude` laisserait le job expérimental dans la matrice.
GitHub applique `exclude` à la matrice de base, qui contient les versions 3.11 à
3.13, puis ajoute Ubuntu avec Python 3.14 via `include`. Pour retirer ce job, il
faut supprimer son entrée `include`. [Syntaxe des matrices GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#jobsjob_idstrategymatrixexclude)

## Q4. Comportement de `fail-fast`

Le test temporaire `test_break.py` échouait sur Windows. Le même délai de 60
secondes a été ajouté aux jobs Ubuntu dans les deux exécutions pour qu’ils
soient encore en cours au moment du premier échec Windows.

| Réglage | Réussis | Échoués | Annulés | Exécution |
| --- | --- | --- | --- | --- |
| `true` | 0 | 1, Windows 3.13 | 5, Windows 3.12 et les quatre jobs Ubuntu | [Voir l’exécution](https://github.com/ibrahimtanjaoui/python-fastapi-app/actions/runs/48460546707) |
| `false` | 4, Ubuntu 3.11 à 3.14 | 2, Windows 3.12 et 3.13 | 0 | [Voir l’exécution](https://github.com/ibrahimtanjaoui/python-fastapi-app/actions/runs/48460586508) |

Avec `true`, le premier échec d’un job obligatoire annule les autres jobs en
cours ou en attente. Ce réglage économise du temps de calcul quand un seul
échec suffit pour interrompre la validation. Avec `false`, tous les jobs vont
au bout, ce qui permet de repérer précisément les plateformes et versions
touchées. Le test temporaire et le délai ont été supprimés après l’expérience.

## Q5. Raisons d’utiliser `max-parallel`

1. Réserver de la capacité sur un pool de runners partagés pour que les autres
   équipes et workflows puissent démarrer.
2. Éviter de saturer une ressource utilisée par les tests, par exemple une
   base de données de test ou une API soumise à des quotas.

Avec `max-parallel: 2`, GitHub a affiché deux jobs en cours et quatre en
attente au début. Les jobs suivants ont démarré à mesure que les places se
libéraient. Les six jobs ont réussi. [Exécution finale](https://github.com/ibrahimtanjaoui/python-fastapi-app/actions/runs/48460663926) · [Capture de l’onglet Actions](.github/tp8-matrix.png)
