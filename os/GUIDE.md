# Atelier OS : mode d'emploi

Le chef est ton **PDG IA**. Il dirige 14 agents ; toi, tu donnes la direction.

## Le chef travaille aussi sans toi
Il passe seul dans le cloud **vers 6 h 47, 12 h 47 et 19 h 47**, PC éteint. Il exécute tes ordres du QG, fait travailler les agents, corrige ou remplace celui qui échoue, et écrit le brief le matin. Il ne te laisse que les envois, les prix, les contrats et les paiements : tu réponds avec les boutons **Valider / Refuser** de l'onglet Brief.
C'est la session **« Chef autonome »** dans claude.ai/code : ouvre-la pour lui parler. Pour le mettre en pause : tâches programmées, « Chef autonome du QG ».

## Où donner des ordres
- **Dans Claude Code** (équipe complète) : https://claude.ai/code, dépôt `clemstudio/clemstudio.github.io`, branche `claude/tiktok-video-shlpbj` (tant qu'elle n'est pas fusionnée dans `main`, les commandes n'existent que sur cette branche).
- **Dans le QG**, menu Business > Agents, « Tout de suite, ici » : pour une demande rapide, page ouverte.

## Que taper dans Claude Code
| Je veux… | Je tape |
|---|---|
| Le point du jour | `/brief` |
| Trouver des clients | `/chef prospecte 3 garages à Seynod` |
| Relancer | `/chef relance mes prospects` |
| Auditer un site | `/chef audite le site exemple.fr` |
| Une proposition après un appel | `/chef proposition pour <entreprise> : <notes d'appel>` |
| Accueillir un client signé | `/chef nouveau client <entreprise>` |
| Une facture, les impayés | `/chef facture le site de …` · `/chef relance les impayés` |
| Un contrat | `/chef relis ce contrat` · `/chef modèle de contrat` |
| L'avancement des projets | `/chef point hebdo des projets` |
| Contenu TikTok / Insta | `/chef écris 3 scripts TikTok sur …` |
| Une fiche, un quiz, un planning | `/chef fiche sur …` · `/chef quiz de 10 questions sur …` · `/chef planning jusqu'aux partiels` |
| Répondre à une décision | Boutons du QG, ou `/chef valide <décision>` · `/chef refuse <décision>` |
| Poser une question | Écris-la simplement, sans `/chef` |

## Qui fait quoi
| Pôle | Agents |
|---|---|
| Croissance | Malo (prospection), Iris (audit), Lou (contenu), Nina (relances, propositions), Eva (traduction) |
| Clients | Sam (accueil), Léo (support), Rose (clients à risque) |
| Opérations | Max (factures, impayés), Inès (contrats, mentions légales), Tom (suivi de projet) |
| Études | Ana (fiches), Théo (QCM, doses), Jade (planning) |

## Où voir les résultats
- **QG** https://claude.ai/artifact/8g5GF3xUmpV8jQn8GqE9qr, menu Business > Agents : Brief, Roadmap (le schéma de toute l'équipe), Bureau, Carte, Tâches, Journal. Onglet Prospects : ton suivi de prospection.
- **Notion**, page « Mon QG Claude » : Clients Clem Studio, Décisions à valider, Fiche entreprise, Tâches, Contenus.

## Règles
1. Chaque agent a une seule mission et des outils limités ; il ne voit que ce que le chef lui donne.
2. Chaque action est notée : onglet Journal du QG et `os/journal/`.
3. Rien d'important sans toi : prix, contrat, paiement, envoi. Les agents préparent, tu valides et tu envoies.
4. Ce dépôt est **public** : prospects, clients, audits, propositions et cours n'y vont pas (ils sont ignorés par git). Aucune donnée de patient, nulle part.
