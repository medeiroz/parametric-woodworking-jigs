# Publicação no MakerWorld
Rascunho em 2026-12-05, no padrão de `../../corner-panel-bracket/makerworld/PUBLISHING.md`.
Enviado ao MakerWorld em 2026-12-05 12:31 e aprovado no mesmo dia:
https://makerworld.com/en/models/3751904-customizable-shelf-support-with-screw-cap
(rascunho 10972213). Os testes
de carga, do retangular e do 3x14 ficaram para depois do envio (ver o checklist).
## Arquivos
| arquivo | uso |
|---|---|
| `../shelf_support.scad` | enviar ao Parametric Model Maker (gera o botão *Customize*) |
| `../cap_fit_test.scad` | opcional: placa de teste da folga da tampa |
| `images/cover_4x3.png`, `images/cover_3x4.png` | capas em render; a capa real é `../photos/cover.jpg` |
| `images/in_use.png` | galeria: duas prateleiras apoiadas, redondos embaixo e retangulares em cima |
| `images/exploded.png` | galeria: painel, copo, parafuso e tampa |
| `images/section.png` | galeria: corte com o parafuso, o cone e a tampa rente |
| `images/sizes.png` | galeria: as quatro combinações com as medidas |
| `images/cap_fit_test.png` | galeria: placa de teste da folga da tampa |
| `images/presets.png` | galeria: os 4 presets |
| `images/profiles/profile_*.png` | uma imagem por preset, para os perfis de impressão |
Para refazer as imagens: `tools/promo.sh`. As imagens são renders; o painel, as
prateleiras e os parafusos nelas são ilustrativos.
## Perfis (presets)
| Preset | STL | Mesa ocupada (mm) |
|---|---|---|
| Round 3x14 | `../stl/shelf_support_round_3x14.stl` | 13 x 25 x 7 |
| Round 4x14 | `../stl/shelf_support_round_4x14.stl` | 15 x 29 x 7 |
| Rectangular 3x14, 2 screws | `../stl/shelf_support_rectangular_3x14.stl` | 29 x 25 x 7 |
| Rectangular 4x14, 2 screws | `../stl/shelf_support_rectangular_4x14.stl` | 31 x 29 x 7 |
Cada STL traz o copo e a tampa (uma por parafuso), `part` all, com os valores padrão do
arquivo. Extras avulsos em `../stl/`: `shelf_support_cup_round_4x14.stl` (só o copo, sem
tampa), `shelf_support_cap_4x14.stl` (só a tampa) e `shelf_support_cap_fit_test_4x14.stl`
(cinco tampas com folgas de 0 a 0,1 mm, marcadas com 1 a 5 pontos).
O `../stl/shelf_support_rectangular_4x14.3mf` é um projeto do Bambu Studio e traz o
`DesignerUserId` da conta; não enviar sem decidir isso.
## Fotos reais
O formulário exige ao menos 3 fotos reais. Em 2026-12-05 os originais do app Fotos
(`IMG_3096` a `IMG_3110`, sem a 3098) foram exportados, reduzidos para 1920 px no lado
maior e limpos (sem GPS nem outros metadados) com `MAX=1920 tools/clean_photos.sh`. As
cópias estão em `../photos/`; `../photos/cover.jpg` é a `IMG_3105` (capa 4:3 do anúncio; a capa 3:4 é a `IMG_3103`).
Ordem sugerida para o anúncio:
| # | Foto | O que mostra |
|---|---|---|
| 1 | `IMG_3103` (capa) | retangular e redondo com as tampas, vistos de cima |
| 2 | `IMG_3110` | retangular e redondo, cada um com a tampa já encaixada |
| 3 | `IMG_3105` | copos e tampas, vista lateral |
| 4 | `IMG_3107` | copos e tampas, em perspectiva |
| 5 | `IMG_3104` | os dois copos e as três tampas |
| 6 | `IMG_3106` | o mesmo, em ângulo |
| 7 | `IMG_3108`, `IMG_3109` | retangular com as duas tampas encaixadas e uma tampa avulsa (4x14) |
| 8 | `IMG_3102` | copo redondo instalado na lateral, com tampa |
| 9 | `IMG_3101` | tampa encaixada, vista de frente |
| 10 | `IMG_3096`, `IMG_3100` | copo redondo parafusado, sem a tampa |
| 11 | `IMG_3097`, `IMG_3099` | parafuso na cabeça afundada, sem a tampa (mostra o cone) |
Todas as fotos são do 4x14. As fotos montadas na lateral do armário são só do redondo; do
retangular não haverá foto dele montado, então o anúncio o mostra só nas fotos da mesa e nos
renders (`images/in_use.png`, `images/section.png`). Falta uma foto da prateleira apoiada
nos copos redondos. Para fotos novas: copiar os originais para `../photos/raw/` (fora do
git) e rodar `tools/clean_photos.sh`. O Fotos exporta HEIC e o `magick` desta máquina não
lê HEIC: converter antes com `sips -s format jpeg -s formatOptions 95 <heic> --out <jpg>`
(deixar os HEIC em `../photos/raw/heic/`). O padrão do script é 2048 px; para 1920 px
(full HD), `MAX=1920 tools/clean_photos.sh`. Para subir ao MakerWorld em tamanho cheio,
rodar `FULL=1 tools/clean_photos.sh`: as cópias vão para `../photos/raw/full/`, fora do
git.
## Checklist
- [x] Imprimir o redondo 4x14 e testar o cone alargado (`head_clearance` 1) e o encaixe da
      tampa (folga 0,025, escolhida na placa de teste).
- [ ] Imprimir e testar o retangular 4x14 (cone, parafusos e tampas).
- [ ] Testar a carga: parafusar num painel e carregar a prateleira, redondo e retangular.
- [ ] Imprimir e testar o 3x14 (cone, parafuso e tampa).
- [x] Tirar e limpar as fotos reais (14 fotos, 1920 px, em `../photos/`).
- [ ] Tirar a foto da prateleira apoiada nos copos redondos (opcional).
- [ ] Testar no Parametric Model Maker: `part` all/cup/cap, `shape` round/rectangular,
      `screw` 3x14/4x14, `screws` 1 e 2, `wall` e `fit_clearance`.
- [x] Enviar o `.scad`, os 4 STL dos presets, o copo redondo avulso e a placa de teste da folga.
      O 3MF do Bambu Studio não foi enviado (traz o `DesignerUserId`).
- [ ] Perfil de impressão: opcional; adicionar com um 3MF salvo no Bambu Studio.
- [x] Licença no MakerWorld: Creative Commons Attribution (CC BY), como nos outros.
- [x] Publicar: enviado em 2026-12-05 12:31. Categoria "Outros modelos de casas", 11 tags,
      capa 4:3 `IMG_3105`, capa 3:4 `IMG_3103`, 14 fotos reais e 6 renders.
- [x] Aprovado (2026-12-05): link no README do projeto e na tabela do
      README da raiz (com `photos/cover.jpg`).
Categoria sugerida: ferragens para móveis (confirmar no formulário).
## Texto da publicação
### Title
Customizable Shelf Support with Screw Cap
### Description
Shelf support for the inside of a cabinet. You screw the cup to the side panel, the
shelf rests on it, and a press-fit cap hides the screw.
- **Two shapes:** round (one screw) or rectangular (one or two screws, with a flat
  surface for the shelf).
- **Two screws:** 3 x 14 mm or 4 x 14 mm countersunk. The cup, the countersink and the
  cap all follow the screw you pick.
- **Cap:** a flat disc that presses into the seat above the screw head and ends flush
  with the rim.
- **Print and go:** each file has the cup and its cap(s) on the plate. Print only the
  cup if you do not want the caps.
**Sizes (default)**
| Screw | Round | Rectangular, 2 screws |
|---|---|---|
| 3 x 14 | 13 x 13 x 7 mm | 29 x 13 x 7 mm |
| 4 x 14 | 15 x 15 x 7 mm | 31 x 15 x 7 mm |
**You also need**
- 1 countersunk screw 3 x 14 or 4 x 14 mm per cup (2 per rectangular cup)
**How to use**
1. Mark the height on both side panels so the shelf ends up level. For the rectangular
   cup, mark two holes 16 mm apart on a horizontal line.
2. Put the cup on the panel with the opening towards the inside of the cabinet and drive
   the screw through it. The head sits below the rim.
3. Press the cap into the seat with your thumb.
4. Rest the shelf on the cups. With the rectangular one, keep its long side horizontal so
   the shelf sits on a flat surface.
The shelf load goes from the cup into the panel; the screw only holds the cup.
**Customize**
| Parameter | Default | What it does |
|---|---|---|
| Part | all | cup and caps, cup only or caps only |
| Shape | round | round or rectangular |
| Screw | 4x14 | countersunk 3 x 14 or 4 x 14 mm |
| Screws per cup | 2 | rectangular only: 1 or 2 |
| Screw spacing | 16 mm | rectangular only: distance between the screws (32 fits the 32 mm furniture system) |
| Cap clearance | 0.025 mm | gap between the cap and its seat, each side; raise it if the cap is tight |
| Wall | 2.5 mm | wall around the cap seat; sets the outside size |
**Fit the cap to your printer**
The default clearance was tuned on a 0.4 mm printer. The listing includes a small
test plate with five caps (clearance 0 to 0.1 mm, marked with 1 to 5 dots). Press each
one into a printed cup and use the value of the one that holds firmly.
**Suggested print settings**
PETG or ABS, 0.2 mm layers, 4 walls, 30% gyroid infill, no supports. Print the cup with
the opening up and the caps flat side down, as laid out in the files.
**Please test before you trust it**
These supports have not been load tested. Print one, screw it to a panel and load it
before you put a full shelf on it.
### Tags
shelf support, shelf bracket, shelf pin, cabinet, furniture hardware, screw cap, shelf holder, woodworking, MDF, customizable, parametric, openscad
### Source code
OpenSCAD source, presets and STL files on GitHub:
https://github.com/medeiroz/parametric-woodworking-jigs
### Credits
Inspired by the common white round shelf supports sold in packs for cabinets.
