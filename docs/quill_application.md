# quill : application documentation
<ins></ins>
## préambule
> Cette documentation est produite en français en alpha et sera écrite en Anglais lors de la sortie de l'alpha.
> les informations peuvents changer entre les versions. un numéro de version (correspondant à la version supportée) est trouvable dans le titre.
> Si vous voulez contribuer, vous pouvez. Tant que cela n'implique pas l'utilisation de l'IA.

Bonne lecture ! 
<ins></ins>

## Introduction
> quill est un projet de narrative design appliqué. Cela inclus donc un système de fichier (voir Standard QMD), une application et des intégrations dans les moteurs de jeux populaires : Godot, Unity, Roblox et Unreal. 
### Pourquoi quill ?
> quill est une réponse à une question simple et pourtant compliqué: comment je fais pour avoir des dialogues dans mon jeu ?
> Un système de dialogues interactifs est souvent interne (entendez unique) à un projet et doit répondre à des features spécifiques. Le problème n'est pas de le concevoir au final mais bien de l'utiliser lorsqu'on est
> pas directement impliqué dans la réalisation de ce dit système. Les personnes chargé de la narration doivent, à chaque projet, apprendre un système, doivent utiliser des excels ou des fichiers internes ou même du code pour parvenir à afficher "bonjour joueur!".
> On peut donc en convenir que cela peut ralentir et dans le pire des cas, poser des soucis de production. De plus, les dialogues doivent aussi être localiser. Ce qui vient poser un niveau de problèmes en plus.
>
> Quill vient donc poser une base de communication entre la partie narrative et la partie technique de la production. Cela implique un standard de fragments et localisation.
#### Glossaire de quill :
| Nom | Description |
|-----|-------------|
|fragment|une action effectuer lors de la lecture une branche depuis une ancre (entry). Par exemple: un dialogue est séparer en plusieurs fragments. Un pour le NPC, dire "bonjour joueur!" et un autre pour laisser le joueur dire "bonjour John!".


## Vue générale
![img_overview](https://myoctocat.com/assets/images/base-octocat.svg)
### la barre d'actions (en haut)
> cette barre contient les actions relatives à la gestions des fichiers et des paramètres du projet actuel.
> on peut y voir :
> - 'files' : un menu déroulant qui permet d'acc
