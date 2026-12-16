unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  FluiSwitch4D;

type
  TFormDemo = class(TForm)
    pnlHeader: TPanel;
    lblTitle: TLabel;
    lblSubtitle: TLabel;
    lblEventLog: TLabel;
    shpHeaderBorder: TShape;
    pnlBody: TPanel;
    pnlSettingsCard: TPanel;
    lblSettingsHeader: TLabel;
    lblSettingsSub: TLabel;
    pnlPlaygroundCard: TPanel;
    lblPlaygroundHeader: TLabel;
    lblStyle: TLabel;
    cboStyle: TComboBox;
    lblSize: TLabel;
    cboSize: TComboBox;
    lblLabelPos: TLabel;
    cboLabelPos: TComboBox;
    lblAccent: TLabel;
    cboAccent: TComboBox;
    chkAnimate: TCheckBox;
    chkShadow: TCheckBox;
    chkReadOnly: TCheckBox;
    chkEnabled: TCheckBox;
    chkBlockProd: TCheckBox;
    btnFocusDemo: TButton;
    btnToggleAll: TButton;
    pnlStylesCard: TPanel;
    lblStylesHeader: TLabel;
    pnlSizesCard: TPanel;
    lblSizesHeader: TLabel;
    pnlStatesCard: TPanel;
    lblStatesHeader: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure PlaygroundControlChange(Sender: TObject);
    procedure btnFocusDemoClick(Sender: TObject);
    procedure btnToggleAllClick(Sender: TObject);
  private
    FPreviewSwitch: TFluiSwitch;
    FSettingsSwitches: array[0..4] of TFluiSwitch;
    procedure BuildSettingsRows;
    procedure BuildStyleShowcase;
    procedure BuildSizeShowcase;
    procedure BuildStatesAndPositions;
    procedure BuildPlaygroundSwitch;
    procedure AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
    procedure HandleSwitchChange(Sender: TObject);
    procedure HandleProdSwitchChanging(Sender: TObject; NewChecked: Boolean;
      var AllowChange: Boolean);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  ACCENT_VIOLET = $00ED3A7C; // #7C3AED
  ACCENT_AMBER  = $000677D9; // #D97706
  ACCENT_ROSE   = $00481DE1; // #E11D48
  ACCENT_INDIGO = $00E5464F; // #4F46E5

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  cboStyle.ItemIndex := 0;
  cboSize.ItemIndex := 1;
  cboLabelPos.ItemIndex := 0;
  cboAccent.ItemIndex := 0;

  BuildSettingsRows;
  BuildStyleShowcase;
  BuildSizeShowcase;
  BuildStatesAndPositions;
  BuildPlaygroundSwitch;
end;

procedure TFormDemo.AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
var
  Shp: TShape;
begin
  Shp := TShape.Create(Self);
  Shp.Parent := AParent;
  Shp.Left := 20;
  Shp.Top := ATop;
  Shp.Width := AWidth;
  Shp.Height := 1;
  Shp.Brush.Color := FLUI_ZINC_100;
  Shp.Pen.Color := FLUI_ZINC_100;
end;

procedure TFormDemo.BuildSettingsRows;
var
  Sw: TFluiSwitch;
begin
  // Row 1: Push Notifications (swIntent, Blue-600)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSettingsCard;
  Sw.SetBounds(16, 62, 444, 52);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssMedium;
  Sw.LabelPosition := slpLeftFullWidth;
  Sw.Caption := 'Notificações Push';
  Sw.Description := 'Receba alertas instantâneos de mensagens e atualizações em tempo real.';
  Sw.Font.Style := [fsBold];
  Sw.TrackColorOn := FLUI_BLUE_600;
  Sw.FocusRingColor := FLUI_BLUE_600;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;
  FSettingsSwitches[0] := Sw;
  AddDivider(pnlSettingsCard, 118, 436);

  // Row 2: Weekly Email Summary (swIntent, Emerald)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSettingsCard;
  Sw.SetBounds(16, 122, 444, 52);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssMedium;
  Sw.LabelPosition := slpLeftFullWidth;
  Sw.Caption := 'Resumo Semanal por E-mail';
  Sw.Description := 'Relatório consolidado de métricas enviado toda segunda-feira às 08h.';
  Sw.Font.Style := [fsBold];
  Sw.TrackColorOn := FLUI_EMERALD;
  Sw.TrackBorderColorOn := FLUI_EMERALD;
  Sw.FocusRingColor := FLUI_EMERALD;
  Sw.Checked := False;
  Sw.OnChange := HandleSwitchChange;
  FSettingsSwitches[1] := Sw;
  AddDivider(pnlSettingsCard, 178, 436);

  // Row 3: 2FA Security (swWithIcons, Indigo)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSettingsCard;
  Sw.SetBounds(16, 182, 444, 52);
  Sw.Color := clWhite;
  Sw.Style := swWithIcons;
  Sw.Size := ssMedium;
  Sw.LabelPosition := slpLeftFullWidth;
  Sw.Caption := 'Autenticação em Dois Fatores (2FA)';
  Sw.Description := 'Exige código temporário ao fazer login em novos dispositivos.';
  Sw.Font.Style := [fsBold];
  Sw.TrackColorOn := ACCENT_INDIGO;
  Sw.TrackBorderColorOn := ACCENT_INDIGO;
  Sw.FocusRingColor := ACCENT_INDIGO;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;
  FSettingsSwitches[2] := Sw;
  AddDivider(pnlSettingsCard, 238, 436);

  // Row 4: Auto-Save Cloud (swWithText, Large, Emerald)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSettingsCard;
  Sw.SetBounds(16, 242, 444, 52);
  Sw.Color := clWhite;
  Sw.Style := swWithText;
  Sw.Size := ssLarge;
  Sw.OnText := 'ON';
  Sw.OffText := 'OFF';
  Sw.LabelPosition := slpLeftFullWidth;
  Sw.Caption := 'Salvamento Automático na Nuvem';
  Sw.Description := 'Sincroniza alterações automaticamente a cada 30 segundos.';
  Sw.Font.Style := [fsBold];
  Sw.TrackColorOn := FLUI_EMERALD;
  Sw.TrackBorderColorOn := FLUI_EMERALD;
  Sw.FocusRingColor := FLUI_EMERALD;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;
  FSettingsSwitches[3] := Sw;
  AddDivider(pnlSettingsCard, 298, 436);

  // Row 5: Production Mode (OnChanging guard demo)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSettingsCard;
  Sw.SetBounds(16, 302, 444, 52);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssMedium;
  Sw.LabelPosition := slpLeftFullWidth;
  Sw.Caption := 'Modo Produção (Evento OnChanging)';
  Sw.Description := 'Marque "Bloquear OnChanging" abaixo para impedir a alternância.';
  Sw.Font.Style := [fsBold];
  Sw.TrackColorOn := ACCENT_AMBER;
  Sw.TrackBorderColorOn := ACCENT_AMBER;
  Sw.FocusRingColor := ACCENT_AMBER;
  Sw.Checked := False;
  Sw.OnChanging := HandleProdSwitchChanging;
  Sw.OnChange := HandleSwitchChange;
  FSettingsSwitches[4] := Sw;
end;

procedure TFormDemo.BuildStyleShowcase;
var
  Sw: TFluiSwitch;
begin
  // 1. swIntent
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStylesCard;
  Sw.SetBounds(18, 46, 220, 56);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssMedium;
  Sw.Caption := 'swIntent';
  Sw.Description := 'Pílula sólida + sombra suave';
  Sw.TrackColorOn := FLUI_BLUE_600;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // 2. swOutline
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStylesCard;
  Sw.SetBounds(254, 46, 220, 56);
  Sw.Color := clWhite;
  Sw.Style := swOutline;
  Sw.Size := ssMedium;
  Sw.Caption := 'swOutline';
  Sw.Description := 'Trilho vazado + borda e thumb ativos';
  Sw.TrackColorOn := ACCENT_VIOLET;
  Sw.FocusRingColor := ACCENT_VIOLET;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // 3. swWithIcons
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStylesCard;
  Sw.SetBounds(18, 114, 220, 56);
  Sw.Color := clWhite;
  Sw.Style := swWithIcons;
  Sw.Size := ssLarge;
  Sw.Caption := 'swWithIcons';
  Sw.Description := 'Checkmark e X vetoriais GDI+';
  Sw.TrackColorOn := FLUI_EMERALD;
  Sw.TrackBorderColorOn := FLUI_EMERALD;
  Sw.FocusRingColor := FLUI_EMERALD;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // 4. swWithText
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStylesCard;
  Sw.SetBounds(254, 114, 220, 56);
  Sw.Color := clWhite;
  Sw.Style := swWithText;
  Sw.Size := ssLarge;
  Sw.OnText := 'ON';
  Sw.OffText := 'OFF';
  Sw.Caption := 'swWithText';
  Sw.Description := 'Rótulos ON / OFF no trilho';
  Sw.TrackColorOn := FLUI_ZINC_900;
  Sw.TrackBorderColorOn := FLUI_ZINC_900;
  Sw.FocusRingColor := FLUI_ZINC_900;
  Sw.Checked := False;
  Sw.OnChange := HandleSwitchChange;
end;

procedure TFormDemo.BuildSizeShowcase;
var
  Sw: TFluiSwitch;
begin
  // ssSmall (28x16)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSizesCard;
  Sw.SetBounds(18, 48, 216, 40);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssSmall;
  Sw.Caption := 'ssSmall (28x16)';
  Sw.TrackColorOn := FLUI_BLUE_600;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // ssMedium (40x22)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSizesCard;
  Sw.SetBounds(254, 48, 220, 40);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssMedium;
  Sw.Caption := 'ssMedium (40x22)';
  Sw.TrackColorOn := FLUI_EMERALD;
  Sw.TrackBorderColorOn := FLUI_EMERALD;
  Sw.FocusRingColor := FLUI_EMERALD;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // ssLarge (52x28)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSizesCard;
  Sw.SetBounds(18, 98, 216, 46);
  Sw.Color := clWhite;
  Sw.Style := swIntent;
  Sw.Size := ssLarge;
  Sw.Caption := 'ssLarge (52x28)';
  Sw.TrackColorOn := ACCENT_ROSE;
  Sw.TrackBorderColorOn := ACCENT_ROSE;
  Sw.FocusRingColor := ACCENT_ROSE;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // ssCustom (64x32)
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlSizesCard;
  Sw.SetBounds(254, 98, 220, 46);
  Sw.Color := clWhite;
  Sw.Style := swWithText;
  Sw.Size := ssCustom;
  Sw.TrackWidth := 64;
  Sw.TrackHeight := 32;
  Sw.OnText := 'SIM';
  Sw.OffText := 'NÃO';
  Sw.Caption := 'ssCustom (64x32)';
  Sw.TrackColorOn := ACCENT_VIOLET;
  Sw.TrackBorderColorOn := ACCENT_VIOLET;
  Sw.FocusRingColor := ACCENT_VIOLET;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;
end;

procedure TFormDemo.BuildStatesAndPositions;
var
  Sw: TFluiSwitch;
begin
  // Disabled Off
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStatesCard;
  Sw.SetBounds(18, 46, 150, 36);
  Sw.Color := clWhite;
  Sw.Caption := 'Disabled (Off)';
  Sw.Checked := False;
  Sw.Enabled := False;

  // Disabled On
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStatesCard;
  Sw.SetBounds(178, 46, 150, 36);
  Sw.Color := clWhite;
  Sw.Caption := 'Disabled (On)';
  Sw.Checked := True;
  Sw.Enabled := False;

  // ReadOnly On
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStatesCard;
  Sw.SetBounds(336, 46, 144, 36);
  Sw.Color := clWhite;
  Sw.Caption := 'ReadOnly';
  Sw.TrackColorOn := ACCENT_AMBER;
  Sw.TrackBorderColorOn := ACCENT_AMBER;
  Sw.Checked := True;
  Sw.ReadOnly := True;

  AddDivider(pnlStatesCard, 90, 450);

  // LabelPosition: slpLeft
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStatesCard;
  Sw.SetBounds(18, 108, 140, 48);
  Sw.Color := clWhite;
  Sw.LabelPosition := slpLeft;
  Sw.Caption := 'slpLeft';
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // LabelPosition: slpTop
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStatesCard;
  Sw.SetBounds(176, 102, 130, 66);
  Sw.Color := clWhite;
  Sw.LabelPosition := slpTop;
  Sw.LabelSpacing := 6;
  Sw.Caption := 'slpTop';
  Sw.TrackColorOn := FLUI_EMERALD;
  Sw.TrackBorderColorOn := FLUI_EMERALD;
  Sw.Checked := True;
  Sw.OnChange := HandleSwitchChange;

  // LabelPosition: slpBottom
  Sw := TFluiSwitch.Create(Self);
  Sw.Parent := pnlStatesCard;
  Sw.SetBounds(326, 102, 140, 66);
  Sw.Color := clWhite;
  Sw.LabelPosition := slpBottom;
  Sw.LabelSpacing := 6;
  Sw.Caption := 'slpBottom';
  Sw.TrackColorOn := ACCENT_VIOLET;
  Sw.TrackBorderColorOn := ACCENT_VIOLET;
  Sw.Checked := False;
  Sw.OnChange := HandleSwitchChange;
end;

procedure TFormDemo.BuildPlaygroundSwitch;
begin
  FPreviewSwitch := TFluiSwitch.Create(Self);
  FPreviewSwitch.Parent := pnlPlaygroundCard;
  FPreviewSwitch.SetBounds(18, 142, 442, 70);
  FPreviewSwitch.Color := FLUI_ZINC_50;
  FPreviewSwitch.Caption := 'Preview Interativo TFluiSwitch';
  FPreviewSwitch.Description := 'Altere as opções acima em tempo real.';
  FPreviewSwitch.Font.Style := [fsBold];
  FPreviewSwitch.Checked := True;
  FPreviewSwitch.OnChange := HandleSwitchChange;
end;

procedure TFormDemo.PlaygroundControlChange(Sender: TObject);
var
  Accent: TColor;
begin
  if FPreviewSwitch = nil then
    Exit;

  case cboStyle.ItemIndex of
    0: FPreviewSwitch.Style := swIntent;
    1: FPreviewSwitch.Style := swOutline;
    2: FPreviewSwitch.Style := swWithIcons;
    3: FPreviewSwitch.Style := swWithText;
  end;

  case cboSize.ItemIndex of
    0: FPreviewSwitch.Size := ssSmall;
    1: FPreviewSwitch.Size := ssMedium;
    2: FPreviewSwitch.Size := ssLarge;
    3:
      begin
        FPreviewSwitch.TrackWidth := 58;
        FPreviewSwitch.TrackHeight := 28;
        FPreviewSwitch.Size := ssCustom;
      end;
  end;

  case cboLabelPos.ItemIndex of
    0: FPreviewSwitch.LabelPosition := slpRight;
    1: FPreviewSwitch.LabelPosition := slpLeft;
    2: FPreviewSwitch.LabelPosition := slpLeftFullWidth;
    3: FPreviewSwitch.LabelPosition := slpTop;
    4: FPreviewSwitch.LabelPosition := slpBottom;
  end;

  case cboAccent.ItemIndex of
    0: Accent := FLUI_BLUE_600;
    1: Accent := FLUI_EMERALD;
    2: Accent := FLUI_ZINC_900;
    3: Accent := ACCENT_VIOLET;
    4: Accent := ACCENT_AMBER;
    5: Accent := ACCENT_ROSE;
  else
    Accent := FLUI_BLUE_600;
  end;

  FPreviewSwitch.TrackColorOn := Accent;
  FPreviewSwitch.TrackBorderColorOn := Accent;
  FPreviewSwitch.FocusRingColor := Accent;
  FPreviewSwitch.Animate := chkAnimate.Checked;
  FPreviewSwitch.ShowThumbShadow := chkShadow.Checked;
  FPreviewSwitch.ReadOnly := chkReadOnly.Checked;
  FPreviewSwitch.Enabled := chkEnabled.Checked;
end;

procedure TFormDemo.btnFocusDemoClick(Sender: TObject);
begin
  if Assigned(FPreviewSwitch) and FPreviewSwitch.CanFocus then
  begin
    FPreviewSwitch.SetFocus;
    lblEventLog.Caption := 'Foco ativo no Preview — pressione Space ou Enter!';
  end;
end;

procedure TFormDemo.btnToggleAllClick(Sender: TObject);
var
  I: Integer;
begin
  for I := Low(FSettingsSwitches) to High(FSettingsSwitches) do
    if Assigned(FSettingsSwitches[I]) then
      FSettingsSwitches[I].Toggle;

  if Assigned(FPreviewSwitch) then
    FPreviewSwitch.Toggle;
end;

procedure TFormDemo.HandleSwitchChange(Sender: TObject);
var
  Sw: TFluiSwitch;
  StateStr: string;
begin
  if Sender is TFluiSwitch then
  begin
    Sw := TFluiSwitch(Sender);
    if Sw.Checked then
      StateStr := 'ON'
    else
      StateStr := 'OFF';
    lblEventLog.Caption := Format('OnChange: "%s" -> %s', [Sw.Caption, StateStr]);
  end;
end;

procedure TFormDemo.HandleProdSwitchChanging(Sender: TObject;
  NewChecked: Boolean; var AllowChange: Boolean);
begin
  if chkBlockProd.Checked then
  begin
    AllowChange := False;
    lblEventLog.Caption := 'OnChanging BLOQUEADO (AllowChange := False)!';
  end;
end;

end.
