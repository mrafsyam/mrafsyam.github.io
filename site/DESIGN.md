# Design notes

Bold editorial direction on top of the original dark + orange look.

## Colour tokens (`Tk` in `lib/main.dart`)

| Token | Hex | Use |
|---|---|---|
| ink | `#0B0A08` | page background, text on orange/gold fills |
| surface | `#17130F` | alternate section, cards |
| border | `#2C251E` | hairlines only (decorative) |
| cream | `#F4EDE1` | main text |
| muted | `#A39A8E` | secondary text |
| orange | `#FF6B1A` | primary, Raf's colour |
| gold | `#FFC93C` | accent |

Contrast pairings used for text, all >= 4.5:1: cream/ink 17.0, cream/surface 15.9,
muted/ink 7.1, muted/surface 6.7, orange/ink 7.0, orange/surface 6.5,
gold/ink 12.9, ink-on-orange 7.0, ink-on-gold 12.9.
Not for text: cream on orange (2.5), cream on gold (1.3), orange on gold (1.9).

## Type

Bundled in `assets/fonts/` (SIL OFL, licences alongside):
Gloock for display, Inter (variable) for body, DM Mono for labels.

## Motion

Hero lines stagger in, the ball turns slowly, two skill marquees scroll in
opposite directions, and sections fade up once as they enter the viewport.
All of it is switched off when the OS asks for reduced motion.
