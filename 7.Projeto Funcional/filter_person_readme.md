# Filter Person - VLC Media Player Extension

[🇧🇷 Português](#-português) | [🇺🇸 English](#-english)

---

## 🇧🇷 Português

**Filter Person** é uma extensão leve desenvolvida em Lua para o **VLC Media Player** que organiza e reproduz a fila de músicas de forma aleatória, respeitando níveis de prioridade definidos nos metadados dos arquivos de áudio.

### ✨ Funcionalidades

* **Reprodução Priorizada por Categorias:** Agrupa as faixas da playlist atual em três níveis de prioridade (`Favorita`, `Secundaria` e `Terciaria`), tocando todas as faixas de um grupo antes de avançar para o próximo.
* **Embaralhamento sem Repetição:** Utiliza o algoritmo *Fisher-Yates* dentro de cada grupo de prioridade para garantir uma ordem aleatória justa sem repetir músicas no mesmo ciclo.
* **Alternância Rápida de Modos:** Interface nativa (`vlc.dialog`) que permite alternar facilmente entre a fila personalizada (**Custom**) e o modo aleatório nativo do player (**Padrao**).
* **Fallback Automático:** Arquivos sem tag de gênero ou com categorias não mapeadas são classificados automaticamente no grupo `Terciaria`.

### 🏷️ Preparação dos Metadados

Para que a extensão classifique suas músicas corretamente, preencha o campo **Gênero** (*Genre*) das tags ID3/metadados dos seus arquivos de áudio com um dos seguintes valores (não diferencia maiúsculas de minúsculas):

* `Favorita` — Primeira prioridade de reprodução.
* `Secundaria` — Segunda prioridade de reprodução (toca após o término de todas as favoritas).
* `Terciaria` — Terceira prioridade de reprodução (arquivos sem gênero definido também caem aqui).

### 🚀 Instalação

1. Baixe o arquivo `Filter_Person.lua` deste repositório.
2. Copie o arquivo para a pasta de extensões do VLC de acordo com o seu sistema operacional *(crie a pasta `extensions` caso ela ainda não exista)*:
   * **Windows:** `%APPDATA%\vlc\lua\extensions\`
   * **Linux:** `~/.local/share/vlc/lua/extensions/`
   * **macOS:** `~/Library/Application Support/org.videolan.vlc/lua/extensions/`
3. Abra (ou reinicie) o **VLC Media Player**.

### 🎮 Como Usar

1. Carregue suas músicas na lista de reprodução do VLC.
2. No menu superior do player, acesse **Exibir** (*View*) > **Filter Person**.
3. Na janela da extensão, escolha o modo desejado:
   * **Custom:** Ativa a fila por prioridade e inicia a reprodução imediatamente.
   * **Padrao:** Desativa o filtro personalizado e retorna ao modo aleatório padrão do VLC.
4. Clique em **Aplicar**.

---

## 🇺🇸 English

**Filter Person** is a lightweight Lua extension for **VLC Media Player** that organizes and shuffles your playback queue based on custom priority levels defined in your audio files' metadata.

### ✨ Features

* **Priority-Based Playback:** Groups tracks in the current playlist into three priority tiers (`Favorita`, `Secundaria`, and `Terciaria`), playing all tracks in a higher tier before moving on to the next.
* **Non-Repeating Shuffle:** Uses the *Fisher-Yates* shuffle algorithm within each priority group to ensure a true random order without repeating tracks in the same cycle.
* **Quick Mode Switching:** Native GUI (`vlc.dialog`) allowing you to seamlessly switch between the prioritized queue (**Custom**) and VLC's built-in shuffle (**Padrao**).
* **Automatic Fallback:** Tracks missing a genre tag or containing unmapped values are automatically placed in the `Terciaria` tier.

### 🏷️ Metadata Setup

For the extension to sort your tracks properly, set the **Genre** metadata field of your audio files to one of the following values (case-insensitive):

* `Favorita` — Highest playback priority (plays first).
* `Secundaria` — Medium playback priority (plays after all `Favorita` tracks finish).
* `Terciaria` — Lowest playback priority (tracks with no genre tag also fall back to this tier).

### 🚀 Installation

1. Download the `Filter_Person.lua` file from this repository.
2. Place the file into your VLC extensions directory based on your operating system *(create the `extensions` folder if it does not exist)*:
   * **Windows:** `%APPDATA%\vlc\lua\extensions\`
   * **Linux:** `~/.local/share/vlc/lua/extensions/`
   * **macOS:** `~/Library/Application Support/org.videolan.vlc/lua/extensions/`
3. Open (or restart) **VLC Media Player**.

### 🎮 Usage

1. Load your audio files into the VLC playlist.
2. In the top menu bar, go to **View** > **Filter Person**.
3. In the extension dialog, select your preferred playback mode:
   * **Custom:** Enables the priority queue and starts playback immediately.
   * **Padrao:** Disables custom filtering and restores VLC's default random playback.
4. Click **Aplicar** (Apply).

---

**Author:** PandaSC | **License:** MIT