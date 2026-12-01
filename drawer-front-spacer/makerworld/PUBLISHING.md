# Publicação no MakerWorld

## Arquivos

| arquivo | uso |
|---|---|
| `../drawer_front_spacer.scad` | enviar ao Parametric Model Maker (gera o botão *Customize*) |
| `images/cover_4x3.png` | capa na web |
| `images/cover_3x4.png` | capa no app |
| `images/pieces.png` | galeria: as duas peças com legenda |
| `images/in_use.png` | galeria: em uso, entre duas frentes de gaveta |
| `images/angles.png` | galeria: quatro ângulos |
| `images/front_gap.png` | galeria: vãos de 3, 4 e 6 mm |
| `images/presets.png` | galeria: espessuras de 14 a 22 mm |
| `images/profiles/profile_14mm.png … 22mm.png` | uma imagem por espessura, para os perfis |

Para refazer as imagens: `tools/promo.sh`.

## Perfis (espessuras)

| Preset | STL | Mesa ocupada (mm) |
|---|---|---|
| 14 mm | `../stl/drawer_front_spacer_14mm.stl` | 43 x 105 x 40 |
| 15 mm | `../stl/drawer_front_spacer_15mm.stl` | 43 x 108 x 40 |
| 16 mm | `../stl/drawer_front_spacer_16mm.stl` | 43 x 111 x 40 |
| 17 mm | `../stl/drawer_front_spacer_17mm.stl` | 43 x 114 x 40 |
| 18 mm | `../stl/drawer_front_spacer_18mm.stl` | 43 x 117 x 40 |
| 19 mm | `../stl/drawer_front_spacer_19mm.stl` | 43 x 120 x 40 |
| 20 mm | `../stl/drawer_front_spacer_20mm.stl` | 43 x 123 x 40 |
| 21 mm | `../stl/drawer_front_spacer_21mm.stl` | 43 x 126 x 40 |
| 22 mm | `../stl/drawer_front_spacer_22mm.stl` | 43 x 129 x 40 |

Os STL usam vão de 3 mm e folga de 0,35. O padrão do arquivo tem vão de 4 mm.

## Atualização do anúncio (2026-11-30)

Mudou no arquivo: folga padrão de 0,30 para 0,35 mm e gravação de 1,2 para 0,6 mm.
As fotos reais atuais são de impressões anteriores a essa mudança.
Depois desse envio a gravação passou para 0,9 mm, por enquanto só no GitHub: o `.scad` do
anúncio segue com 0,6. A mudança é pequena demais para gerar uma nova versão.

- [ ] Imprimir uma peça nova e conferir encaixe e gravação de 0,9 mm.
- [x] Enviar o `.scad` novo ao anúncio (2026-11-30; o antigo foi excluído).
- [x] Descrição: folga 0,35 e três renders (`in_use`, `front_gap`, `presets`), entre
      "How to use" e "Customize".
- [x] Publicar: enviado em 2026-11-30 18:25, status "Verificando".
- [ ] Depois de aprovado, conferir a página e testar o *Customize* com o arquivo novo.
- [ ] Atualizar capas e galeria (continuam as fotos reais anteriores).
- [ ] Atualizar os perfis de impressão (o publicado é anterior à mudança).

## Fotos em alta no anúncio

Em 2026-12-01 15:21 (em "Verificando") as capas e as fotos reais foram trocadas por cópias em tamanho
cheio, na mesma ordem: capa 4:3 recorte de `IMG_3029` (`cover.jpg`), capa 3:4 `IMG_3031.jpg`; galeria
`IMG_3029`, `3028`, `3031`, `3030`, `3032` e `3027`.

## Checklist

- [x] Imprimir o jogo (fotos em `../photos/`, geradas com `front_gap = 3`).
- [ ] Testar o encaixe na chapa (ajustar `clearance` se preciso).
- [x] Enviar o `.scad` ao rascunho.
- [x] Testar no Parametric Model Maker: `all`, `side` e `center`, com 18/4 e 15/3.
      Textos e fonte corretos.
- [ ] Confirmar o download de STL (o download abre a escolha de impressora; não foi
      concluído).
- [x] Capas e fotos reais. Metadados removidos de `../photos/`; fotos novas vêm com GPS e precisam ser limpas.
- [x] Licença no MakerWorld: Creative Commons Attribution (CC BY).
- [ ] Revisar o texto publicado, principalmente "How to use" e as sugestões de impressão.
- [x] Publicar: enviado em 2026-11-27 09:27, status "Verificando".
- [x] Aprovado e no ar em 2026-11-27, com o botão *Customize*:
      https://makerworld.com/en/models/3695410-customizable-drawer-front-spacer-jig
- [ ] Conferir o download de STL.
- [ ] Alinhar o número de paredes: a descrição diz 3, o perfil de impressão diz 4.

O título usado no rascunho é "Customizable Drawer Front Spacer Jig" (limite de 50
caracteres). Categoria: Ferramentas manuais.

## Já atendido no arquivo

- Parâmetros, descrições, comentários e mensagens de erro em inglês.
- Geometria no nível principal, uma mesa.
- Arquivo único, sem bibliotecas externas.
- Poucos parâmetros no grupo principal; o restante em *Advanced*.
- Só recursos básicos do OpenSCAD. O PMM pode rodar a versão 2021; este arquivo foi
  testado localmente apenas na 2026.10.11.

## Texto da publicação

### Title

Customizable Drawer Front Spacer Jig

### Description

Keep an even gap between stacked drawer fronts while you install them.

The set has two kinds of pieces:

- **Side piece (print 2):** has a closed base that rests against the side edge of the
  drawer fronts. The same part works on the left and on the right.
- **Center piece (print 1):** taller and open, for the middle of the fronts.

Board thickness and gap are engraved on both walls of every piece, so you can tell
different sets apart. The engraving follows the values you choose.

**How to use**

1. Place a side piece at each end of the lower drawer front, with the base against
   the side edge.
2. Add the center piece in the middle for wide fronts.
3. Rest the upper front on the spacers, fix it in place, then remove the spacers.

**Customize**

| Parameter | Default | What it does |
|---|---|---|
| Part | all | full set, side piece or center piece |
| Board thickness | 18 mm | thickness of your drawer front |
| Front gap | 4 mm | gap between the fronts |
| Clearance | 0.35 mm | increase if the fit is too tight |
| Arm length | 20 mm | length of each arm |
| Side height / Center height | 20 / 40 mm | height of each piece |
| Wall / Base thickness | 3.65 / 3 mm | strength |

**Suggested print settings**

PLA or PETG, 0.2 mm layers, 3 walls, 15-20% infill, no supports. Print in the
orientation provided.

### Tags

drawer, drawer front, spacer, jig, woodworking, cabinet, furniture assembly,
installation tool, customizable, parametric, openscad

### Source code

OpenSCAD source, presets and STL files on GitHub:
https://github.com/medeiroz/parametric-woodworking-jigs

### Credits

Inspired by "Drawer front spacer 4mm melamine 18mm":
https://makerworld.com/en/models/2950038-drawer-front-spacer-4mm-melamine-18mm
