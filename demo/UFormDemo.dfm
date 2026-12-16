object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiSwitch4D - Demonstra'#231#227'o Interativa'
  ClientHeight = 740
  ClientWidth = 980
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 174
    Height = 76
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 204
    Top = 30
    Width = 220
    Height = 30
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 440
    Top = 0
    Width = 540
    Height = 740
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object pnlHeroCard: TPanel
      Left = 20
      Top = 20
      Width = 500
      Height = 192
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lbPreviewTitle: TLabel
        Left = 18
        Top = 14
        Width = 300
        Height = 20
        Caption = 'Pr'#233'-visualiza'#231#227'o ao Vivo (TFluiSwitch)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbPreviewHint: TLabel
        Left = 18
        Top = 36
        Width = 460
        Height = 15
        Caption = 'Clique no trilho ou texto, ou navegue com Tab e alterne com Space/Enter.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object lbEventStatus: TLabel
        Left = 18
        Top = 162
        Width = 464
        Height = 18
        AutoSize = False
        Caption = #218'ltimo evento: aguardando intera'#231#227'o...'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnlSettingsCard: TPanel
      Left = 20
      Top = 228
      Width = 500
      Height = 244
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lbSettingsCardTitle: TLabel
        Left = 18
        Top = 14
        Width = 380
        Height = 20
        Caption = 'Painel de Configura'#231#245'es (SwitchField '#8226' slpLeftFullWidth)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnlGalleryCard: TPanel
      Left = 20
      Top = 488
      Width = 500
      Height = 232
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lbGalleryCardTitle: TLabel
        Left = 18
        Top = 14
        Width = 310
        Height = 20
        Caption = 'Estilos Visuais, Tamanhos e Estados'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 438
    Height = 648
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbBasic: TGroupBox
      Left = 14
      Top = 6
      Width = 398
      Height = 194
      Caption = ' Configura'#231#227'o B'#225'sica '
      TabOrder = 0
      object lbStyle: TLabel
        Left = 14
        Top = 24
        Width = 86
        Height = 15
        Caption = 'Estilo Visual:'
      end
      object lbSize: TLabel
        Left = 208
        Top = 24
        Width = 64
        Height = 15
        Caption = 'Tamanho:'
      end
      object lbTrackW: TLabel
        Left = 14
        Top = 76
        Width = 100
        Height = 15
        Caption = 'Largura: 40 px'
      end
      object lbTrackH: TLabel
        Left = 208
        Top = 76
        Width = 94
        Height = 15
        Caption = 'Altura: 22 px'
      end
      object cbbStyle: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'swIntent'
          'swOutline'
          'swWithIcons'
          'swWithText')
      end
      object cbbSize: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = cbbSizeChange
        Items.Strings = (
          'ssSmall (28x16)'
          'ssMedium (40x22)'
          'ssLarge (52x28)'
          'ssCustom')
      end
      object tbarTrackW: TTrackBar
        Left = 10
        Top = 94
        Width = 186
        Height = 30
        Max = 88
        Min = 24
        Position = 40
        TabOrder = 2
        OnChange = TrackDimChange
      end
      object tbarTrackH: TTrackBar
        Left = 204
        Top = 94
        Width = 182
        Height = 30
        Max = 44
        Min = 14
        Position = 22
        TabOrder = 3
        OnChange = TrackDimChange
      end
      object chkChecked: TCheckBox
        Left = 14
        Top = 132
        Width = 114
        Height = 17
        Caption = 'Ligado (Checked)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = LiveConfigChange
      end
      object chkAnimate: TCheckBox
        Left = 146
        Top = 132
        Width = 118
        Height = 17
        Caption = 'Anima'#231#227'o 60fps'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = LiveConfigChange
      end
      object chkShadow: TCheckBox
        Left = 278
        Top = 132
        Width = 106
        Height = 17
        Caption = 'Sombra Thumb'
        Checked = True
        State = cbChecked
        TabOrder = 6
        OnClick = LiveConfigChange
      end
      object chkReadOnly: TCheckBox
        Left = 14
        Top = 160
        Width = 152
        Height = 17
        Caption = 'Somente Leitura (ReadOnly)'
        TabOrder = 7
        OnClick = LiveConfigChange
      end
      object chkEnabled: TCheckBox
        Left = 184
        Top = 160
        Width = 136
        Height = 17
        Caption = 'Habilitado (Enabled)'
        Checked = True
        State = cbChecked
        TabOrder = 8
        OnClick = LiveConfigChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 208
      Width = 398
      Height = 136
      Caption = ' Cores do Componente '
      TabOrder = 1
      object lbTrackOn: TLabel
        Left = 14
        Top = 24
        Width = 116
        Height = 15
        Caption = 'Trilho Ligado (On):'
      end
      object lbTrackOff: TLabel
        Left = 208
        Top = 24
        Width = 132
        Height = 15
        Caption = 'Trilho Desligado (Off):'
      end
      object lbThumbColor: TLabel
        Left = 14
        Top = 76
        Width = 94
        Height = 15
        Caption = 'Cor do Thumb:'
      end
      object lbFocusColor: TLabel
        Left = 208
        Top = 76
        Width = 118
        Height = 15
        Caption = 'Anel de Foco (2px):'
      end
      object cbTrackOn: TColorBox
        Left = 14
        Top = 42
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 0
        OnChange = ColorConfigChange
      end
      object cbTrackOff: TColorBox
        Left = 208
        Top = 42
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 1
        OnChange = ColorConfigChange
      end
      object cbThumbColor: TColorBox
        Left = 14
        Top = 94
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 2
        OnChange = ColorConfigChange
      end
      object cbFocusColor: TColorBox
        Left = 208
        Top = 94
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 3
        OnChange = ColorConfigChange
      end
    end
    object gbLabel: TGroupBox
      Left = 14
      Top = 352
      Width = 398
      Height = 174
      Caption = ' R'#243'tulo e Descri'#231#227'o (SwitchField) '
      TabOrder = 2
      object lbCaption: TLabel
        Left = 14
        Top = 24
        Width = 92
        Height = 15
        Caption = 'T'#237'tulo (Caption):'
      end
      object lbDescription: TLabel
        Left = 14
        Top = 74
        Width = 132
        Height = 15
        Caption = 'Descri'#231#227'o (Description):'
      end
      object lbLabelPos: TLabel
        Left = 14
        Top = 124
        Width = 104
        Height = 15
        Caption = 'Posi'#231#227'o do R'#243'tulo:'
      end
      object lbLabelSpacing: TLabel
        Left = 208
        Top = 124
        Width = 120
        Height = 15
        Caption = 'Espa'#231'amento: 10 px'
      end
      object edtCaption: TEdit
        Left = 14
        Top = 42
        Width = 368
        Height = 23
        TabOrder = 0
        Text = 'Modo Escuro Inteligente'
        OnChange = LiveConfigChange
      end
      object edtDescription: TEdit
        Left = 14
        Top = 92
        Width = 368
        Height = 23
        TabOrder = 1
        Text = 'Ajusta automaticamente o contraste da interface conforme o hor'#225'rio.'
        OnChange = LiveConfigChange
      end
      object cbbLabelPos: TComboBox
        Left = 14
        Top = 141
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        OnChange = LiveConfigChange
        Items.Strings = (
          'slpRight'
          'slpLeft'
          'slpLeftFullWidth'
          'slpTop'
          'slpBottom')
      end
      object tbarLabelSpacing: TTrackBar
        Left = 204
        Top = 138
        Width = 182
        Height = 30
        Max = 28
        Min = 0
        Position = 10
        TabOrder = 3
        OnChange = LiveConfigChange
      end
    end
    object gbTextAnim: TGroupBox
      Left = 14
      Top = 534
      Width = 398
      Height = 186
      Caption = ' Textos Internos, Anima'#231#227'o e Eventos '
      TabOrder = 3
      object lbOnText: TLabel
        Left = 14
        Top = 24
        Width = 126
        Height = 15
        Caption = 'Texto Ligado (OnText):'
      end
      object lbOffText: TLabel
        Left = 208
        Top = 24
        Width = 142
        Height = 15
        Caption = 'Texto Desligado (OffText):'
      end
      object lbDuration: TLabel
        Left = 14
        Top = 74
        Width = 176
        Height = 15
        Caption = 'Dura'#231#227'o da Anima'#231#227'o: 160 ms'
      end
      object edtOnText: TEdit
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        TabOrder = 0
        Text = 'ON'
        OnChange = LiveConfigChange
      end
      object edtOffText: TEdit
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        TabOrder = 1
        Text = 'OFF'
        OnChange = LiveConfigChange
      end
      object tbarDuration: TTrackBar
        Left = 10
        Top = 92
        Width = 376
        Height = 30
        Frequency = 40
        Max = 600
        Min = 40
        Position = 160
        TabOrder = 2
        OnChange = LiveConfigChange
      end
      object chkBlockChanging: TCheckBox
        Left = 14
        Top = 126
        Width = 340
        Height = 17
        Caption = 'Bloquear altera'#231#227'o do Preview via evento OnChanging'
        TabOrder = 3
      end
      object btnFocusPreview: TButton
        Left = 14
        Top = 150
        Width = 184
        Height = 27
        Caption = 'Focar Preview (Focus Ring)'
        TabOrder = 4
        OnClick = btnFocusPreviewClick
      end
      object btnToggleAll: TButton
        Left = 208
        Top = 150
        Width = 174
        Height = 27
        Caption = 'Alternar Todos'
        TabOrder = 5
        OnClick = btnToggleAllClick
      end
    end
  end
end
