# Reusable UI Components

## Overview

Two reusable UI scripts were developed in Godot for use across the Bird Nest and Explore a Habitat games. These components provide scrolling text and fade animations without requiring developers to recreate the functionality.

Both scripts are located in `scripts/UI/`.

## 1. Scrolling Text

**File:** `scripts/UI/scrolling_text.gd`

### Description

The scrolling text component creates a typewriter effect by displaying text one character at a time. It can be used for dialogue, game instructions, and educational information.

### How to Use

1. Add a `RichTextLabel` node to a scene.
2. Attach the existing `scrolling_text.gd` script to the node.
3. Enter the desired text in the Inspector.
4. Adjust the settings as needed.
5. Run the scene to display the text.

### Settings

| Setting | Description |
|---|---|
| `letter_delay` | Time between each character appearing, in seconds. Default: `0.05`. |
| `autoplay` | Automatically starts the text animation when the node enters the scene. Default: `true`. |

### Available Functions

**`play_text()`**

Restarts the typewriter animation from the beginning.

```gdscript
$RichTextLabel.play_text()
```

**`show_all_text()`**

Immediately displays the entire text.

```gdscript
$RichTextLabel.show_all_text()
```

### Notes

- The animation speed can be adjusted separately for each text node.
- The component can be reused on multiple `RichTextLabel` nodes.
- If autoplay is disabled, `play_text()` must be called manually.
- Avoid calling `play_text()` multiple times simultaneously with the current implementation.

## 2. Fade Animations

**File:** `scripts/UI/fade.gd`

### Description

The fade component uses Godot's Tween system to gradually change transparency. It supports fading individual objects in or out and fading the entire screen to black and back.

### How to Use

1. Add a `Node` to the scene.
2. Rename it
3. Attach the existing `fade.gd` script.
4. Adjust `fade_duration` in the Inspector.
5. Call a fade function from another script when needed.

### Settings

| Setting | Description |
|---|---|
| `fade_duration` | Duration of each fade in seconds. Default: `1.0`. |

### Available Functions

**`fade_out(target)`**

Fades an individual object until it is invisible.

```gdscript
$Fade.fade_out($Bird)
```

**`fade_in(target)`**

Fades an individual object until it is fully visible.

```gdscript
$Fade.fade_in($Bird)
```

**`fade_screen()`**

Fades the entire screen to black and then back to normal.

```gdscript
$Fade.fade_screen()
```

### Supported Objects

Object fading supports Godot `CanvasItem` nodes, including:

- `Sprite2D`
- `AnimatedSprite2D`
- `Label` and `RichTextLabel`
- `Control` nodes

### Notes

- The script automatically creates a black overlay for full-screen fading.
- Tween calculates intermediate transparency values, eliminating the need for manual keyframes.
- Screen fades take approximately twice `fade_duration` because they include fading to black and fading back.
- The screen fade does not automatically change scenes. Scene changes must be handled separately.
