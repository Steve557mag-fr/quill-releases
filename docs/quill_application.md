# quill : application documentation
<ins></ins>

## remarques
> Cette documentation est produite en français en alpha et sera écrite en Anglais lors de la sortie de l'alpha.
> Les informations peuvent changer entre les versions. Un numéro de version (correspondant à la version supportée) est trouvable dans le titre.
> Si vous voulez contribuer, vous pouvez. Tant que cela n'implique pas l'utilisation de l'IA.

Bonne lecture ! 

## Introduction
> quill est un projet de narrative design appliqué. Cela inclut donc un système de fichier (voir Standard QMD), une application et des intégrations dans les moteurs de jeux populaires : Godot, Unity, Roblox et Unreal. 

### Pourquoi quill ?
> quill est une réponse à une question simple mais pourtant compliquée à répondre: comment je fais pour avoir des dialogues dans mon jeu ?
> Un système de dialogues interactifs est souvent interne (entendez unique) à un projet et doit répondre à des features spécifiques. Le problème n'est pas de le concevoir au final mais bien de l'utiliser lorsqu'on n'est pas directement impliqué dans la réalisation de ce dit système.
> Les personnes chargées de la narration doivent, à chaque projet, apprendre un système, doivent utiliser des excels ou des fichiers internes ou même du code pour parvenir à afficher "bonjour joueur!".
> On peut donc en convenir que cela peut ralentir et dans le pire des cas, poser des soucis de production. De plus, les dialogues doivent aussi être localisés. Ce qui vient poser un niveau de problèmes en plus.
>
> Quill vient donc poser une base de communication entre la partie narrative et la partie technique de la production. Cela implique un standard de fragments et localisation.

### Glossaire de quill :
| Nom | Description |
|-----|-------------|
|fragment|une action effectuée lors de la lecture une branche depuis une ancre (entry). Par exemple: un dialogue est séparé en plusieurs fragments. Un pour le NPC, dire "bonjour joueur!" et un autre pour laisser le joueur dire "bonjour John!".|
|lien|Connexion entre deux ou plusieurs fragments. Chaque lien est unidirectionnel.|
|branche|Un ensemble de fragments liés entre eux, débutant la plupart du temps par un ancrage (un fragment entry). Permet de découper le poids dans la mémoire lors de la lecture en jeu.|
|qmd/fichier qmd|le qmd (quill mapping/data) est le format de fichier utiliser pour interfacer avec l'intégration dans un moteur de jeu. Il emporte donc le strict nécessaire pour lire les branches.|
|qsave|le qsave (quill save) est le format de fichier permettant de sauvegarder un projet réalisé sur quill.|
|addon|le terme est utilisé pour tout fichier .lua placé dans le dossier ´/addons´. Ils permettent d'ajouter des features à l'application (voir addons)|

<ins></ins>

## Vue générale
![img_overview](https://github.com/Steve557mag-fr/quill-releases/blob/main/docs/assets/overview.png)

### la barre d'actions (en haut)
> cette barre contient les actions relatives à la gestions des fichiers et des paramètres du projet actuel.
> on peut y voir :
> - 'files' : un menu déroulant qui permet d'acc
> - 'options' : toutes les options pour configurer les fiches personnages et gérer d'autres options (voir Options).

### workspace (au milieu)
> C'est l'espace principal de travail. Il est composée d'une vue nodal et d'une vue en liste (pas encore finie).
> Il possède des contrôles qui permettent la création, la suppression, la modification et la recherche de fragments.
> Il est possible de changer la langue du workspace avec ´SHIFT+L´. 

#### vue nodale
> Chaque fragment est représenté par un noeud rectangulaire. 

|Nom|Contrôle|Description|
|---|----|-----------|
| Se Déplacer | MIDDLE_CLICK (HOLD) | permet de se déplacer dans l'espace nodal. |
| Zoomer | SCROLL_MOUSE_WHEEL | permet d'agrandir ou rétrécir l'espace nodal. |
| Lier | RIGHT_CLICK (DRAG) | permet de lier deux noeuds. Commencez à maintenir le clique sur le premier noeud et relâchez sur le deuxième. |


<ins></ins>
