<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI Switch 4D Logo" width="280">
</p>

<h1 align="center">FluiSwitch4D</h1>

<p align="center">
  <strong>Componente moderno de alternância (Switch / Toggle) para Delphi VCL inspirado no IntentUI Switch, com renderização GDI+ anti-aliased, animação fluida de 60fps, micro-interação de pressão e layout completo SwitchField com título e descrição.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **Fidelidade Visual IntentUI (GDI+ Anti-Aliased):** Trilho em formato pílula com borda interna sutil e thumb circular flutuante com sombra suave (`ShowThumbShadow`), totalmente livre de dependências externas.
- 🎬 **Animação Ease-Out 60fps (`Animate` / `AnimationDuration`):** Interpola suavemente a posição X do thumb **e** realiza transição gradativa de cores RGB entre os estados desligado e ligado (`160 ms` por padrão, seguro em design-time).
- 👆 **Micro-interação de Pressão:** Ao manter o clique (ou a tecla `Space`) pressionado, o thumb alonga-se horizontalmente (~18%), ancorado à esquerda quando desligado e à direita quando ligado — fiel ao comportamento tátil do IntentUI e iOS.
- ⌨️ **Acessibilidade & Focus Ring:** Suporte nativo a foco por teclado (`TabStop := True`), anel de foco externo nítido de 2px (`FocusRingColor`) e alternância via `Space` ou `Enter`.
- 🎭 **4 Estilos Visuais (`TFluiSwitchStyle`):** `swIntent` (pílula sólida com thumb elevado), `swOutline` (trilho vazado com borda e thumb coloridos), `swWithIcons` (checkmark e X vetoriais GDI+ no trilho) e `swWithText` (textos `OnText`/`OffText` no interior do trilho).
- 📐 **4 Tamanhos (`TFluiSwitchSize`):** `ssSmall` (28x16), `ssMedium` (40x22, padrão IntentUI), `ssLarge` (52x28) e `ssCustom` (`TrackWidth` x `TrackHeight`).
- 📝 **Layout SwitchField Completo:** Suporte a `Caption`, `Description` (subtítulo secundário com `DescriptionFont`) e 5 posições (`slpRight`, `slpLeft`, `slpLeftFullWidth`, `slpTop`, `slpBottom`), com `slpLeftFullWidth` ideal para linhas de telas de Configurações.
- 🛡️ **Estados e Eventos Completos:** Estados `Disabled` (~50% de opacidade) e `ReadOnly`, além de `OnChange` e `OnChanging(Sender, NewChecked, var AllowChange)` para validação ou bloqueio condicional.

---

## 📦 Instalação

1. Abra o Delphi IDE (Delphi XE até Delphi 12 Athens).
2. Abra o pacote `FluiSwitch4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiSwitch4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente **`TFluiSwitch`** será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiSwitch4D\src` ao campo **Library Path**.

---

## 📋 Propriedades do Componente

### ⚙️ Estado, Comportamento e Animação

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Checked` | `Boolean` | `False` | Estado atual do switch (`True` = ligado, `False` = desligado). |
| `ReadOnly` | `Boolean` | `False` | Impede alterações por interação do usuário mantendo a legibilidade visual. |
| `Animate` | `Boolean` | `True` | Ativa ou desativa as animações suaves de 60fps (desativado automaticamente em `csDesigning`). |
| `AnimationDuration` | `Integer` | `160` | Duração da animação ease-out em milissegundos (mínimo `16 ms`). |
| `ShowThumbShadow` | `Boolean` | `True` | Exibe sombra suave de elevação sob o thumb flutuante. |
| `TabStop` | `Boolean` | `True` | Permite foco por teclado (`Tab`) e alternância via `Space` / `Enter`. |

---

### 🎨 Estilo, Dimensões e Cores

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Style` | `TFluiSwitchStyle` | `swIntent` | Estilo visual (`swIntent`, `swOutline`, `swWithIcons`, `swWithText`). |
| `Size` | `TFluiSwitchSize` | `ssMedium` | Tamanho pré-definido (`ssSmall`, `ssMedium`, `ssLarge`, `ssCustom`). |
| `TrackWidth` | `Integer` | `40` | Largura do trilho em pixels quando `Size = ssCustom`. |
| `TrackHeight` | `Integer` | `22` | Altura do trilho em pixels quando `Size = ssCustom`. |
| `ThumbMargin` | `Integer` | `2` | Espaçamento interno em pixels entre a borda do trilho e o thumb. |
| `TrackColorOff` | `TColor` | `$00E7E4E4` | Cor do trilho desligado (Zinc-200 `#E4E4E7`). |
| `TrackColorOn` | `TColor` | `$00EB6325` | Cor do trilho ligado (Blue-600 `#2563EB`). |
| `TrackBorderColorOff` | `TColor` | `$00D8D4D4` | Cor da borda interna sutil quando desligado (Zinc-300 `#D4D4D8`). |
| `TrackBorderColorOn` | `TColor` | `$00EB6325` | Cor da borda interna quando ligado. |
| `ThumbColorOff` | `TColor` | `clWhite` | Cor do thumb no estado desligado. |
| `ThumbColorOn` | `TColor` | `clWhite` | Cor do thumb no estado ligado. |
| `OutlineThumbColorOff` | `TColor` | `$007A7171` | Cor do thumb desligado no estilo `swOutline` (Zinc-500 `#71717A`). |
| `FocusRingColor` | `TColor` | `$00EB6325` | Cor do halo externo de foco de 2px ao focar via teclado. |
| `IconColorOn` | `TColor` | `clWhite` | Cor do checkmark (`swWithIcons`) ou `OnText` (`swWithText`). |
| `IconColorOff` | `TColor` | `$007A7171` | Cor do ícone X (`swWithIcons`) ou `OffText` (`swWithText`). |
| `OnText` | `string` | `'ON'` | Texto exibido no trilho quando ligado no estilo `swWithText`. |
| `OffText` | `string` | `'OFF'` | Texto exibido no trilho quando desligado no estilo `swWithText`. |

---

### 🏷️ SwitchField (Rótulo e Descrição)

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Caption` | `string` | `''` | Título principal do campo. Clicar no texto também alterna o switch. |
| `Description` | `string` | `''` | Subtítulo descritivo secundário exibido logo abaixo do `Caption`. |
| `DescriptionFont` | `TFont` | `Google Sans, 8, Zinc-500` | Fonte personalizada da descrição secundária. |
| `LabelPosition` | `TFluiSwitchLabelPosition` | `slpRight` | Posicionamento relativo entre rótulo e trilho (`slpRight`, `slpLeft`, `slpLeftFullWidth`, `slpTop`, `slpBottom`). |
| `LabelSpacing` | `Integer` | `10` | Espaçamento em pixels entre o trilho e o bloco de texto. |

---

### ⚡ Eventos e Métodos Públicos

| Membro | Assinatura | Descrição |
| :--- | :--- | :--- |
| `OnChange` | `TNotifyEvent` | Disparado sempre que `Checked` muda de valor. |
| `OnChanging` | `procedure(Sender: TObject; NewChecked: Boolean; var AllowChange: Boolean)` | Disparado antes da alternância por interação ou `Toggle`; defina `AllowChange := False` para cancelar. |
| `Toggle` | `procedure Toggle;` | Alterna o estado do switch respeitando `Enabled`, `ReadOnly` e `OnChanging`. |

---

## 🧩 Tipos e Enumeradores

```pascal
type
  // Estilos visuais do componente
  TFluiSwitchStyle = (
    swIntent,     // Pílula sólida estilo IntentUI + thumb branco com sombra
    swOutline,    // Trilho vazado com borda e thumb na cor de destaque quando ativo
    swWithIcons,  // Checkmark e X vetoriais desenhados em GDI+ dentro do trilho
    swWithText    // Textos concisos OnText / OffText dentro do trilho
  );

  // Tamanhos suportados
  TFluiSwitchSize = (
    ssSmall,      // 28 x 16 px
    ssMedium,     // 40 x 22 px (padrão IntentUI)
    ssLarge,      // 52 x 28 px
    ssCustom      // Dimensões definidas por TrackWidth e TrackHeight
  );

  // Posicionamento do rótulo e descrição (SwitchField)
  TFluiSwitchLabelPosition = (
    slpRight,          // Rótulo à direita do switch
    slpLeft,           // Rótulo à esquerda adjacente ao switch
    slpLeftFullWidth,  // Rótulo à esquerda e switch alinhado na borda direita (estilo Settings)
    slpTop,            // Rótulo acima do switch
    slpBottom          // Rótulo abaixo do switch
  );

  // Evento de validação pré-alteração
  TFluiSwitchChangingEvent = procedure(Sender: TObject; NewChecked: Boolean;
    var AllowChange: Boolean) of object;
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiSwitch4D, Vcl.Graphics;

procedure TFormConfig.ConfigurarSwitch;
var
  SwNotif: TFluiSwitch;
begin
  SwNotif := TFluiSwitch.Create(Self);
  SwNotif.Parent := Self;
  SwNotif.SetBounds(24, 24, 420, 52);
  SwNotif.Color := clWhite;

  // Estilo SwitchField em linha de Configurações
  SwNotif.Style := swWithIcons;
  SwNotif.Size := ssMedium;
  SwNotif.LabelPosition := slpLeftFullWidth;
  SwNotif.LabelSpacing := 12;
  SwNotif.Caption := 'Notificações em Tempo Real';
  SwNotif.Description := 'Receba alertas instantâneos de novas mensagens e aprovações.';
  SwNotif.Font.Style := [fsBold];

  // Cores FLUI (formato BGR $00BBGGRR)
  SwNotif.TrackColorOn := FLUI_EMERALD;        // #059669
  SwNotif.TrackBorderColorOn := FLUI_EMERALD;
  SwNotif.FocusRingColor := FLUI_EMERALD;

  // Animação e eventos
  SwNotif.Animate := True;
  SwNotif.AnimationDuration := 160;
  SwNotif.ShowThumbShadow := True;
  SwNotif.Checked := True;
  SwNotif.OnChanging := SwitchChanging;
  SwNotif.OnChange := SwitchChange;
end;
```

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiSwitch4D" width="820">
</p>

O repositório inclui um projeto de demonstração interativo no padrão visual oficial **FLUI** (`FluiEdit4D` / `FluiPanel4D`) dentro da pasta [`demo/`](demo/):

- **Barra lateral rolável (`Configurações | Props`):** Controles ao vivo (`TComboBox`, `TTrackBar`, `TColorBox`, `TEdit`, `TCheckBox`) para ajustar estilo, tamanho, largura/altura personalizadas, cores, título, descrição, posição do rótulo, `OnText`/`OffText`, duração da animação e bloqueio via `OnChanging`.
- **Painel de Pré-visualização (`#F8F8F8`):** Card de pré-visualização ao vivo, painel de configurações com linhas `SwitchField` (`slpLeftFullWidth`) e galeria com todos os 4 estilos, tamanhos e estados (`Desabilitado` e `Somente Leitura`).
- **Identidade Visual FLUI:** Logo oficial (`assets/FLUI-logo.png`) embutida como recurso `RCDATA` no executável e fonte **Google Sans** (`fonts-style/GoogleSans-VariableFont_GRAD,opsz,wght.ttf`) registrada em runtime via `AddFontResourceEx`.

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiSwitch4D.rc
dcc32 -B -Q -N0build -LEbuild -LNbuild FluiSwitch4D.dpk
brcc32 demo\DemoSwitch.rc
dcc32 -B -Q -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoSwitch.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32` com 0 erros e 0 warnings).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows, zero dependências externas).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
