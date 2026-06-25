# qmk
My keymap for the Boardsource Unicorne (RP2040 split keyboard).

## Setup

### 1. Install QMK CLI

```sh
pip install qmk
```

Or via your package manager (e.g. `brew install qmk/qmk/qmk` on macOS).

### 2. Clone and set up QMK firmware

```sh
qmk setup
```

This clones `qmk/qmk_firmware` into `~/qmk_firmware` and installs dependencies. Say **yes** when prompted.

### 3. Clone this repo and copy the keymap

Copy the keyboard config files into QMK:

```sh
# keyboard-level config (config.h, keyboard.json)
cp ~/code/qmk/boardsource_unicorne/config.h \
   ~/code/qmk/boardsource_unicorne/keyboard.json \
   ~/qmk_firmware/keyboards/boardsource/unicorne/

# keymap
mkdir -p ~/qmk_firmware/keyboards/boardsource/unicorne/keymaps/mymap
cp ~/code/qmk/boardsource_unicorne/keymap.c \
   ~/qmk_firmware/keyboards/boardsource/unicorne/keymaps/mymap/
```

### 4. Compile

```sh
qmk compile -kb boardsource/unicorne -km mymap
```

The output `.uf2` file will appear in `~/qmk_firmware/` (e.g. `boardsource_unicorne_mymap.uf2`).

### 5. Flash — both halves

Run the flash script — it compiles once and walks you through both halves:

```sh
./flash.sh
```

When prompted for each half, hold **BOOT** while plugging in USB. The script detects the drive automatically, copies the firmware, and waits for it to disconnect before asking for the next one.

Either half can be plugged into your PC — whichever has USB connected becomes the master automatically.

---

## Layers

![layer0](assets/layer0.png?raw=true)
![layer1](assets/layer1.png?raw=true)
![layer2](assets/layer2.png?raw=true)
![layer3](assets/layer3.png?raw=true)
