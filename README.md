# P03 · Laplace Immo · Base de données relationnelle

**Concevoir, alimenter et interroger une base immobilière SQLite**

**Auteur : NEJJAM Wahid** — Parcours Expert Data Engineer et Sciences des Données  
**OpenClassrooms · Projet de formation** · Version portfolio

![Python](https://img.shields.io/badge/Python-17324D?style=flat-square) ![Pandas](https://img.shields.io/badge/Pandas-17324D?style=flat-square) ![SQL](https://img.shields.io/badge/SQL-17324D?style=flat-square) ![SQLite](https://img.shields.io/badge/SQLite-17324D?style=flat-square) ![Jupyter](https://img.shields.io/badge/Jupyter-17324D?style=flat-square)

> Étude pédagogique. Les valeurs sont celles des livrables d'origine, pas une mesure actualisée ni un environnement de production. Les données sources ne sont pas redistribuées.


## 1. Contexte et objectifs

La direction du cas d'étude Laplace Immo souhaite disposer d'une base commune pour analyser les prix, les volumes et les territoires à partir des ventes observées au premier semestre 2020.

| Indicateur | Valeur documentée |
|---|---:|
| Régions | 17 |
| Départements | 96 |
| Communes | 3 125 |
| Biens et ventes chargés | 34 169 chacun |
| Requêtes métier | 12 |
| Violation de clé étrangère | 0 |

## 2. Analyse fonctionnelle

![Bête à cornes — Laplace Immo](docs/visuels/bete-a-cornes.png)

[Diagramme des fonctions](docs/visuels/diagramme-explicatif.png) · [Pieuvre](docs/visuels/pieuvre.png) · [FAST](docs/visuels/fast.png) · [Contraintes](docs/visuels/contraintes.png)

## 3. Workflow et architecture

![Workflow de construction](docs/visuels/workflow.png)

![Schéma relationnel 3NF](docs/visuels/schema-relationnel.png)

Les six tables REGION, DEPARTEMENT, COMMUNE, TYPE_LOCAL, BIEN et VENTE séparent les entités géographiques, les biens et les ventes. Les clés permettent de relier les tables. Les codes géographiques sont conservés en texte pour préserver les zéros initiaux et les cas corses.

Consulter le [dictionnaire technique](docs/dictionnaire-technique.md) et le [DDL SQLite](sql/schema.sql).

## 4. Résultats et qualité

![Résultats SQL agrégés](docs/visuels/resultats-sql.png)

![Indicateurs de qualité](docs/visuels/kpi-qualite.png)

Les 12 requêtes SQL traitent notamment la répartition des ventes, les prix moyens au m², l'évolution trimestrielle et les comparaisons communales. Les observations sont issues de l'extrait du projet ; les prix, volumes et ratios ne sont pas des statistiques exhaustives du marché français.

Les 18 montants manquants demeurent NULL. Les valeurs atypiques et les codes postaux manquants sont signalés plutôt que supprimés silencieusement.

## 5. Reproduire

Les fichiers sources de l'exercice ne sont pas redistribués. Des copies autorisées de `Valeurs-foncières.xlsx`, `fr-esr-referentiel-geographique.xlsx` et `donnees_communes.xlsx` doivent être placées à la racine.

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install .
python -m jupyter lab
```

Exécuter [notebook.ipynb](notebook.ipynb) dans l'ordre : construction du modèle, génération des six CSV locaux, création de la base `sorties_partie2/DataImmo.sqlite`, analyses. Le dossier [sql](sql/) fournit les 12 requêtes et le schéma. Les scripts ne nécessitent pas la publication de la base.

## 6. Pilotage et limites

![Planning et budget estimatifs](docs/visuels/planning-budget.png)

Le chiffrage est un scénario prévisionnel, sans relevé de coût réel. Il faut continuer à contrôler les jointures, les montants absents et la représentativité des données. L'acquéreur est écarté de la base de travail ; l'extrait d'origine reste à accès restreint.

## Confidentialité et traçabilité

- Ne jamais versionner les données brutes, les identifiants, les mots de passe, les jetons, les fichiers de configuration secrets ou les sorties détaillées.
- Les sources d'origine, leurs éventuels droits de réutilisation et les versions exactes des extractions doivent être vérifiés avant une redistribution.
- Le notebook contient le code et des visuels de référence. Les tables de sortie détaillées ont été retirées ; il n'a pas été réexécuté dans ce dossier portfolio.
- Ce dépôt n'inclut ni les documents de correction pédagogique, ni les notes de soutenance privées.

