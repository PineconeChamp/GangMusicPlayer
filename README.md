# GangMusicPlayer
Lets self host everything guys

# Tech Stack
Kinda undecided up to us, that Rust framework looks cool but we all know at least a bit of CPP so i think just QT works its more from-scratch as well so that will be fun

Other than that just full CPP for now if you wanna add something random make a feature branch maybe? Like Runa you were working on the Youtube API stuff in python so we could even add that.

# Stuff we could add
Playlist importer, raw metadata so that we can eventually have some sort of solver module that grabs the songs from our servers or if we dont have it pulls it from a torrent.

Hi-Fi Flac Playing i feel is required, customisable home page and no stupid recommendations stuff

User accounts so we can not be bombarded by each others music but can also go have a look at what each other is listening to

Listening partys, more complicated we'd need a VPS as some sort of relay server and have streaming setup, i think for now just doing local files and playlist importing would be a good start.

Build a good foundation like modular UI classes and stuff to make building easier later

# How to develop
Using Clang rn i think its probably a fine choice, dev on nix should be easy I think most of us understand nix develop so it should be just running that in the directory from your terminal and then booting vscode or whatever IDE from the terminal

Um you need some vscode settings as well specifically
```
{
    "configurations": [
        {
            "name": "Linux",
            "includePath": [
                "${workspaceFolder}/**"
            ],
            "defines": []
        }
    ],
    "version": 4,

    "clangd.arguments": [
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
        "--header-insertion=iwyu",
        "--compile-commands-dir=${workspaceFolder}/build",
        "--query-driver=/nix/store/*-clang-wrapper-*/bin/clang++",
  ],
  "C_Cpp.intelliSenseEngine": "disabled",
  "cmake.configureOnOpen": true
}
```
The main one so that clang intellisence (i know its not called that) doesnt freak out is "--query-driver=/nix/store/*-clang-wrapper-*/bin/clang++"
also disable microsoft C_Cpp.intelliSenseEngine so it doesnt shout at you.
I'd never used project specific vscode settings before but its just .vscode/settings.json

# Rules
Lets do this like kinda well try and comment stuff and such and do good commit messages ig
