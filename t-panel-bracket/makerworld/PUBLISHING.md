# Publicação no MakerWorld

Segue o padrão de `../../drawer-front-spacer/makerworld/PUBLISHING.md`. Enviado ao
MakerWorld em 2026-12-01 14:53 e aprovado no mesmo dia:
https://makerworld.com/en/models/3725328-customizable-t-panel-joint-jig-with-drill-guide

## Arquivos

| arquivo | uso |
|---|---|
| `../t_panel_bracket.scad` | enviar ao Parametric Model Maker (gera o botão *Customize*) |
| `../photos/cover.jpg` | capa na web (foto real, 4:3) |
| `../photos/IMG_3054.jpg` | capa no app (foto real, 3:4) |
| `images/cover_4x3.png`, `images/cover_3x4.png` | capas em render, de reserva |
| `images/in_use.png` | galeria: em uso, com as chapas e a broca |
| `images/exploded.png` | galeria: parafusos, tubos e pino |
| `images/detail.png` | galeria: dobradiça e gravação |
| `images/angles.png` | galeria: quatro ângulos |
| `images/pin_options.png` | galeria: pino com 1, 3, 5 e 8 furos |
| `images/leg_length.png` | galeria: comprimento das pernas |
| `images/presets.png` | galeria: presets de 14 a 22 mm |
| `images/profiles/profile_14mm.png … 22mm.png` | uma imagem por preset, para os perfis de impressão |

Para refazer as imagens: `tools/promo.sh`. As imagens são renders; chapas, parafusos,
tubos e broca nelas são ilustrativos.

## Perfis (presets)

| Preset | STL | Mesa ocupada (mm) |
|---|---|---|
| 14 mm | `../stl/t_panel_bracket_14mm.stl` | 100 x 125 x 33 |
| 15 mm | `../stl/t_panel_bracket_15mm.stl` | 100 x 126 x 33 |
| 16 mm | `../stl/t_panel_bracket_16mm.stl` | 100 x 126 x 33 |
| 17 mm | `../stl/t_panel_bracket_17mm.stl` | 100 x 127 x 33 |
| 18 mm | `../stl/t_panel_bracket_18mm.stl` | 100 x 127 x 33 |
| 19 mm | `../stl/t_panel_bracket_19mm.stl` | 100 x 128 x 33 |
| 20 mm | `../stl/t_panel_bracket_20mm.stl` | 100 x 128 x 33 |
| 21 mm | `../stl/t_panel_bracket_21mm.stl` | 100 x 129 x 33 |
| 22 mm | `../stl/t_panel_bracket_22mm.stl` | 100 x 129 x 33 |

Cada STL traz o conjunto completo com o padrão do arquivo (`clearance` 0,35, pernas de
50 mm, pino de 3 furos a cada 12 mm).

## Fotos reais

O formulário exige ao menos 3 fotos reais. Enviar nesta ordem (já sem metadados):

| # | Arquivo em `../photos/` | O que mostra |
|---|---|---|
| 1 | `cover.jpg` | conjunto na mesa: gravação, orelha da dobradiça e pino |
| 2 | `IMG_3054.jpg` | frente com a gravação "15 MM" e o pino de 3 furos |
| 3 | `IMG_3058.jpg` | três quartos, de cima |
| 4 | `IMG_3055.jpg` | de cima: canais em T, janela e pino |
| 5 | `IMG_3057.jpg` | de perto: furo da dobradiça e pino |

`IMG_3056.jpg` é a mesma imagem de `cover.jpg` e abre a galeria.

Não usar no anúncio `IMG_3044` a `IMG_3047`: são
da primeira versão (pino de 1 furo, pernas e folga diferentes, gravação de 1,2 mm).

As peças fotografadas são de 15 mm (renders e texto usam 18) e foram impressas antes
de a gravação passar para 0,9 mm.

Ainda faltam:

- em uso numa junta em T de chapas reais, com a broca num furo;
- parafuso da dobradiça e tubos montados, com o pino levantado;
- resultado: a junta furada ou parafusada.

Para fotos novas: copiar os originais para `../photos/raw/` (fora do git) e rodar
`tools/clean_photos.sh`. As do repositório têm 2048 px no lado
maior. Para subir ao MakerWorld em tamanho cheio, rodar `FULL=1 tools/clean_photos.sh`:
as cópias vão para `../photos/raw/full/`, fora do git.

## Fotos em alta no anúncio

Em 2026-12-01 15:15 as capas e as fotos reais foram trocadas por cópias em tamanho
cheio, na mesma ordem: capa 4:3 `IMG_3056` (`cover.jpg`), capa 3:4 `IMG_3054.jpg`; galeria
`IMG_3056`, `3054`, `3058`, `3055` e `3057`.

## Checklist

- [x] Imprimir (15 mm, pino de 3 furos).
- [ ] Testar: encaixe na chapa, gravação de 0,9 mm legível, firmeza da dobradiça e
      precisão dos três furos.
- [x] Tirar e limpar as fotos reais do conjunto na mesa.
- [ ] Tirar as fotos que faltam (opcional para enviar).
- [x] Enviar o `.scad` e os 9 STL ao rascunho.
- [x] Testar no Parametric Model Maker (2026-12-01): `part` all/bracket/pin, espessuras
      14, 18 e 22, `leg_length` 50 e 100, pino de 1, 3 e 8 furos.
- [ ] Perfil de impressão: o envio por STL/CAD não exigiu. Adicionar depois, com um
      3MF salvo no Bambu Studio.
- [x] Licença no rascunho: Creative Commons Attribution (CC BY).
- [x] Publicar: enviado em 2026-12-01 14:53, status "Verificando".
- [x] Aprovado em 2026-12-01. Link nos READMEs.
- [ ] Testar o *Customize* pela página e o download de STL.
- [ ] Revisar o texto e as sugestões de impressão com o resultado do teste.

Categoria sugerida: Ferramentas manuais.

## Texto da publicação

### Title

Customizable T Panel Joint Jig with Drill Guide

### Description

Assembly jig for a T joint. It holds a shelf against the middle of a panel while you
drill through the outer panel into the shelf edge.

- **Bracket:** two channels in a T, with a window in the base to see the joint and the
  board thickness engraved on the front.
- **Drill pin:** swings on a screw hinge and takes metal tubes as drill bushings.
- Both panels must have the same thickness.

**Note:** above 128 mm of leg length the bracket is wider than a 256 mm bed.

**You also need**

- 1 countersunk screw 4 x 25 mm (hinge; 4 x 30 mm also fits)
- 1 metal tube, 5 mm outside and 3 mm inside, 8 mm long, per guide hole (3 with the
  default pin)
- 3 mm drill bit

**How to use**

1. Put the pin in the front slot, flat face towards the panel, and drive the screw
   through the countersunk side. Press the tubes into the holes.
2. Stand the outer panel in the long channel and the shelf in the middle channel,
   against it. Check the joint through the window in the base.
3. Raise the pin against the outer panel.
4. Drill through the middle hole for one screw, or through the first and third holes
   (24 mm apart) for two. The holes are 41, 53 and 65 mm from the panel edge.

**Customize**

| Parameter | Default | What it does |
|---|---|---|
| Part | all | bracket and pin, bracket only or pin only |
| Board thickness | 18 mm | 8 to 30 mm |
| Leg length | 50 mm | the three legs, 40 to 200 mm |
| Guide holes | 3 | 1 to 8 holes in the pin |
| Hole spacing | 12 mm | distance between holes |
| Clearance | 0.35 mm | increase if the fit is too tight |
| Guide hole diameter | 5.2 mm | outside diameter of the tube plus fit |
| Screw hole diameter | 4.5 mm | hinge screw holes (screw diameter plus clearance) |
| Pilot hole diameter | 3.4 mm | blind hole where the screw cuts its thread |

**Suggested print settings**

PLA or PETG, 0.2 mm layers, 4 walls, 20-25% infill, no supports. Print in the
orientation provided.

### Tags

T joint, shelf, jig, drill guide, cabinet, furniture assembly, woodworking, MDF, assembly bracket, customizable, parametric, openscad

### Source code

OpenSCAD source, presets and STL files on GitHub:
https://github.com/medeiroz/parametric-woodworking-jigs

### Credits

Dimensions follow Giovanni's "T-panel assembly bracket":
https://makerworld.com/en/models/3302665
