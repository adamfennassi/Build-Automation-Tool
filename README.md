# Automakefile - Generateur automatique de Makefile

## Description

Automakefile est un script Bash qui genere automatiquement un Makefile a partir d'un fichier de configuration. Il detecte les sources, les headers, les librairies et cree un Makefile complet avec les regles de compilation, nettoyage, backup et restauration.

## Utilisation

```
./automakefile fichier_config
```

## Format du fichier de configuration

```
PROJECT_DIR=mon_projet
SOURCES_DIR=src
HEADERS_DIR=include
LIBS_DIR=libs
EXEC=mon_programme
CC=gcc
CFLAGS=-Wall -Wextra
LDFLAGS=-lm
BCK_DIR=backup
ZIP=tar
```

## Regles generees

Le Makefile genere contient les regles suivantes :
- `all` : compile le projet
- `clean` : supprime les fichiers objets
- `fclean` : supprime les fichiers objets et le binaire
- `re` : recompile tout
- `backup` : cree une archive du projet
- `backup-count` : affiche le nombre de backups

## Exemple

```
./automakefile fakeProj1/config
```

Genere un Makefile fonctionnel pour le projet de test inclus.
