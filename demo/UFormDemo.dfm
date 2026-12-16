object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiSwitch4D - IntentUI Switch Showcase'
  ClientHeight = 716
  ClientWidth = 1040
  Color = 16448250
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 15
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 1040
    Height = 72
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 24
      Top = 14
      Width = 285
      Height = 25
      Caption = 'FluiSwitch4D  —  IntentUI Switch'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1775640
      Font.Height = -19
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
    object lblSubtitle: TLabel
      Left = 24
      Top = 42
      Width = 532
      Height = 15
      Caption = 'Delphi VCL • GDI+ Anti-Aliased • 60fps Ease-Out • Micro-interação de Pressão • Tab / Space / Enter'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8024433
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblEventLog: TLabel
      Left = 600
      Top = 26
      Width = 416
      Height = 20
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Último evento: aguardando interação...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 15426341
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
    object shpHeaderBorder: TShape
      Left = 0
      Top = 71
      Width = 1040
      Height = 1
      Align = alBottom
      Brush.Color = 15197412
      Pen.Color = 15197412
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 72
    Width = 1040
    Height = 644
    Align = alClient
    BevelOuter = bvNone
    Color = 16448250
    ParentBackground = False
    TabOrder = 1
    object pnlSettingsCard: TPanel
      Left = 24
      Top = 20
      Width = 480
      Height = 368
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblSettingsHeader: TLabel
        Left = 20
        Top = 16
        Width = 340
        Height = 20
        Caption = 'Configurações do Sistema (SwitchField • slpLeftFullWidth)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
      object lblSettingsSub: TLabel
        Left = 20
        Top = 37
        Width = 420
        Height = 15
        Caption = 'Clique no título, na descrição ou no switch — ou navegue com Tab + Space/Enter.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlPlaygroundCard: TPanel
      Left = 24
      Top = 404
      Width = 480
      Height = 220
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lblPlaygroundHeader: TLabel
        Left = 20
        Top = 14
        Width = 220
        Height = 20
        Caption = 'Playground Interativo ao Vivo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
      object lblStyle: TLabel
        Left = 20
        Top = 44
        Width = 34
        Height = 15
        Caption = 'Estilo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object cboStyle: TComboBox
        Left = 20
        Top = 61
        Width = 104
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = PlaygroundControlChange
        Items.Strings = (
          'swIntent'
          'swOutline'
          'swWithIcons'
          'swWithText')
      end
      object lblSize: TLabel
        Left = 134
        Top = 44
        Width = 52
        Height = 15
        Caption = 'Tamanho:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object cboSize: TComboBox
        Left = 134
        Top = 61
        Width = 96
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = PlaygroundControlChange
        Items.Strings = (
          'ssSmall'
          'ssMedium'
          'ssLarge'
          'ssCustom')
      end
      object lblLabelPos: TLabel
        Left = 240
        Top = 44
        Width = 74
        Height = 15
        Caption = 'LabelPosition:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object cboLabelPos: TComboBox
        Left = 240
        Top = 61
        Width = 114
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        OnChange = PlaygroundControlChange
        Items.Strings = (
          'slpRight'
          'slpLeft'
          'slpLeftFullWidth'
          'slpTop'
          'slpBottom')
      end
      object lblAccent: TLabel
        Left = 364
        Top = 44
        Width = 58
        Height = 15
        Caption = 'Cor Ativa:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object cboAccent: TComboBox
        Left = 364
        Top = 61
        Width = 96
        Height = 23
        Style = csDropDownList
        TabOrder = 3
        OnChange = PlaygroundControlChange
        Items.Strings = (
          'Blue-600'
          'Emerald'
          'Zinc-900'
          'Violet'
          'Amber'
          'Rose')
      end
      object chkAnimate: TCheckBox
        Left = 20
        Top = 94
        Width = 78
        Height = 17
        Caption = 'Animate'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = PlaygroundControlChange
      end
      object chkShadow: TCheckBox
        Left = 104
        Top = 94
        Width = 110
        Height = 17
        Caption = 'ThumbShadow'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = PlaygroundControlChange
      end
      object chkReadOnly: TCheckBox
        Left = 220
        Top = 94
        Width = 76
        Height = 17
        Caption = 'ReadOnly'
        TabOrder = 6
        OnClick = PlaygroundControlChange
      end
      object chkEnabled: TCheckBox
        Left = 302
        Top = 94
        Width = 68
        Height = 17
        Caption = 'Enabled'
        Checked = True
        State = cbChecked
        TabOrder = 7
        OnClick = PlaygroundControlChange
      end
      object chkBlockProd: TCheckBox
        Left = 20
        Top = 117
        Width = 240
        Height = 17
        Caption = 'Bloquear OnChanging no Modo Produção'
        TabOrder = 8
      end
      object btnFocusDemo: TButton
        Left = 266
        Top = 113
        Width = 110
        Height = 25
        Caption = 'Testar Focus Ring'
        TabOrder = 9
        OnClick = btnFocusDemoClick
      end
      object btnToggleAll: TButton
        Left = 382
        Top = 113
        Width = 78
        Height = 25
        Caption = 'Alternar'
        TabOrder = 10
        OnClick = btnToggleAllClick
      end
    end
    object pnlStylesCard: TPanel
      Left = 524
      Top = 20
      Width = 492
      Height = 192
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lblStylesHeader: TLabel
        Left = 20
        Top = 16
        Width = 280
        Height = 20
        Caption = 'Estilos Visuais (TFluiSwitchStyle)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlSizesCard: TPanel
      Left = 524
      Top = 228
      Width = 492
      Height = 160
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 3
      object lblSizesHeader: TLabel
        Left = 20
        Top = 16
        Width = 340
        Height = 20
        Caption = 'Tamanhos & Cores Personalizadas (TFluiSwitchSize)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlStatesCard: TPanel
      Left = 524
      Top = 404
      Width = 492
      Height = 220
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 4
      object lblStatesHeader: TLabel
        Left = 20
        Top = 16
        Width = 340
        Height = 20
        Caption = 'Estados (Disabled / ReadOnly) & Posições de Rótulo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
    end
  end
end
