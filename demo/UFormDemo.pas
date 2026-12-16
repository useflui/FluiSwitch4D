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
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  FluiSwitch4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbPreviewTitle: TLabel;
    lbPreviewHint: TLabel;
    lbEventStatus: TLabel;
    pnlSettingsCard: TPanel;
    lbSettingsCardTitle: TLabel;
    pnlGalleryCard: TPanel;
    lbGalleryCardTitle: TLabel;
    ScrollBox1: TScrollBox;
    gbBasic: TGroupBox;
    lbStyle: TLabel;
    lbSize: TLabel;
    lbTrackW: TLabel;
    lbTrackH: TLabel;
    cbbStyle: TComboBox;
    cbbSize: TComboBox;
    tbarTrackW: TTrackBar;
    tbarTrackH: TTrackBar;
    chkChecked: TCheckBox;
    chkAnimate: TCheckBox;
    chkShadow: TCheckBox;
    chkReadOnly: TCheckBox;
    chkEnabled: TCheckBox;
    gbColors: TGroupBox;
    lbTrackOn: TLabel;
    lbTrackOff: TLabel;
    lbThumbColor: TLabel;
    lbFocusColor: TLabel;
    cbTrackOn: TColorBox;
    cbTrackOff: TColorBox;
    cbThumbColor: TColorBox;
    cbFocusColor: TColorBox;
    gbLabel: TGroupBox;
    lbCaption: TLabel;
    lbDescription: TLabel;
    lbLabelPos: TLabel;
    lbLabelSpacing: TLabel;
    edtCaption: TEdit;
    edtDescription: TEdit;
    cbbLabelPos: TComboBox;
    tbarLabelSpacing: TTrackBar;
    gbTextAnim: TGroupBox;
    lbOnText: TLabel;
    lbOffText: TLabel;
    lbDuration: TLabel;
    edtOnText: TEdit;
    edtOffText: TEdit;
    tbarDuration: TTrackBar;
    chkBlockChanging: TCheckBox;
    btnFocusPreview: TButton;
    btnToggleAll: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure cbbSizeChange(Sender: TObject);
    procedure TrackDimChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnFocusPreviewClick(Sender: TObject);
    procedure btnToggleAllClick(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FPreviewSwitch: TFluiSwitch;
    FSettingsSwitches: array[0..2] of TFluiSwitch;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure BuildHeroPreview;
    procedure BuildSettingsShowcase;
    procedure BuildGalleryShowcase;
    procedure AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
    procedure SyncControlsFromPreview;
    procedure HandlePreviewChanging(Sender: TObject; NewChecked: Boolean;
      var AllowChange: Boolean);
    procedure HandleSwitchChange(Sender: TObject);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;
  ACCENT_VIOLET   = $00ED3A7C; // #7C3AED
  ACCENT_AMBER    = $000677D9; // #D97706
  ACCENT_ROSE     = $00481DE1; // #E11D48
  ACCENT_INDIGO   = $00E5464F; // #4F46E5

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;

  FUpdatingUI := True;
  try
    BuildHeroPreview;
    BuildSettingsShowcase;
    BuildGalleryShowcase;
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
var
  LShape: TShape;
begin
  LShape := TShape.Create(Self);
  LShape.Parent := AParent;
  LShape.Left := 18;
  LShape.Top := ATop;
  LShape.Width := AWidth;
  LShape.Height := 1;
  LShape.Brush.Color := FLUI_ZINC_100;
  LShape.Pen.Color := FLUI_ZINC_100;
end;

procedure TFormDemo.BuildHeroPreview;
begin
  FPreviewSwitch := TFluiSwitch.Create(Self);
  FPreviewSwitch.Parent := pnlHeroCard;
  FPreviewSwitch.SetBounds(18, 60, 464, 92);
  FPreviewSwitch.Color := FLUI_ZINC_50;
  FPreviewSwitch.Font.Name := 'Google Sans';
  FPreviewSwitch.Font.Size := 10;
  FPreviewSwitch.Font.Style := [fsBold];
  FPreviewSwitch.DescriptionFont.Name := 'Google Sans';
  FPreviewSwitch.DescriptionFont.Size := 8;
  FPreviewSwitch.Style := swIntent;
  FPreviewSwitch.Size := ssMedium;
  FPreviewSwitch.LabelPosition := slpLeftFullWidth;
  FPreviewSwitch.LabelSpacing := 10;
  FPreviewSwitch.Caption := 'Modo Escuro Inteligente';
  FPreviewSwitch.Description := 'Ajusta automaticamente o contraste da interface conforme o horário.';
  FPreviewSwitch.TrackColorOn := FLUI_BLUE_600;
  FPreviewSwitch.TrackColorOff := FLUI_ZINC_200;
  FPreviewSwitch.TrackBorderColorOn := FLUI_BLUE_600;
  FPreviewSwitch.FocusRingColor := FLUI_BLUE_600;
  FPreviewSwitch.Checked := True;
  FPreviewSwitch.OnChanging := HandlePreviewChanging;
  FPreviewSwitch.OnChange := HandleSwitchChange;
end;

procedure TFormDemo.BuildSettingsShowcase;
var
  LSw: TFluiSwitch;
begin
  // Linha 1: Notificações Push (swIntent, Blue-600)
  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlSettingsCard;
  LSw.SetBounds(18, 44, 464, 54);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Font.Style := [fsBold];
  LSw.DescriptionFont.Name := 'Google Sans';
  LSw.Style := swIntent;
  LSw.Size := ssMedium;
  LSw.LabelPosition := slpLeftFullWidth;
  LSw.Caption := 'Notificações Push';
  LSw.Description := 'Receba alertas instantâneos de mensagens e aprovações em tempo real.';
  LSw.TrackColorOn := FLUI_BLUE_600;
  LSw.TrackBorderColorOn := FLUI_BLUE_600;
  LSw.FocusRingColor := FLUI_BLUE_600;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;
  FSettingsSwitches[0] := LSw;
  AddDivider(pnlSettingsCard, 102, 460);

  // Linha 2: Autenticação em Dois Fatores (swWithIcons, Indigo)
  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlSettingsCard;
  LSw.SetBounds(18, 108, 464, 54);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Font.Style := [fsBold];
  LSw.DescriptionFont.Name := 'Google Sans';
  LSw.Style := swWithIcons;
  LSw.Size := ssMedium;
  LSw.LabelPosition := slpLeftFullWidth;
  LSw.Caption := 'Autenticação em Dois Fatores (2FA)';
  LSw.Description := 'Exige código temporário de verificação ao acessar em novos dispositivos.';
  LSw.TrackColorOn := ACCENT_INDIGO;
  LSw.TrackBorderColorOn := ACCENT_INDIGO;
  LSw.FocusRingColor := ACCENT_INDIGO;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;
  FSettingsSwitches[1] := LSw;
  AddDivider(pnlSettingsCard, 166, 460);

  // Linha 3: Salvamento Automático (swWithText, Large, Emerald)
  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlSettingsCard;
  LSw.SetBounds(18, 172, 464, 54);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Font.Style := [fsBold];
  LSw.DescriptionFont.Name := 'Google Sans';
  LSw.Style := swWithText;
  LSw.Size := ssLarge;
  LSw.OnText := 'SIM';
  LSw.OffText := 'NÃO';
  LSw.LabelPosition := slpLeftFullWidth;
  LSw.Caption := 'Salvamento Automático na Nuvem';
  LSw.Description := 'Sincroniza suas alterações automaticamente a cada 30 segundos.';
  LSw.TrackColorOn := FLUI_EMERALD;
  LSw.TrackBorderColorOn := FLUI_EMERALD;
  LSw.FocusRingColor := FLUI_EMERALD;
  LSw.Checked := False;
  LSw.OnChange := HandleSwitchChange;
  FSettingsSwitches[2] := LSw;
end;

procedure TFormDemo.BuildGalleryShowcase;
var
  LSw: TFluiSwitch;
begin
  // Estilos: swIntent, swOutline, swWithIcons, swWithText
  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(18, 44, 224, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Style := swIntent;
  LSw.Size := ssMedium;
  LSw.Caption := 'swIntent (Padrão)';
  LSw.TrackColorOn := FLUI_BLUE_600;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(256, 44, 224, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Style := swOutline;
  LSw.Size := ssMedium;
  LSw.Caption := 'swOutline (Contorno)';
  LSw.TrackColorOn := ACCENT_VIOLET;
  LSw.FocusRingColor := ACCENT_VIOLET;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(18, 84, 224, 38);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Style := swWithIcons;
  LSw.Size := ssLarge;
  LSw.Caption := 'swWithIcons (Ícones)';
  LSw.TrackColorOn := FLUI_EMERALD;
  LSw.TrackBorderColorOn := FLUI_EMERALD;
  LSw.FocusRingColor := FLUI_EMERALD;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(256, 84, 224, 38);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Style := swWithText;
  LSw.Size := ssLarge;
  LSw.OnText := 'ON';
  LSw.OffText := 'OFF';
  LSw.Caption := 'swWithText (ON / OFF)';
  LSw.TrackColorOn := FLUI_ZINC_900;
  LSw.TrackBorderColorOn := FLUI_ZINC_900;
  LSw.FocusRingColor := FLUI_ZINC_900;
  LSw.Checked := False;
  LSw.OnChange := HandleSwitchChange;

  AddDivider(pnlGalleryCard, 128, 460);

  // Tamanhos: ssSmall, ssMedium, ssLarge
  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(18, 138, 150, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Size := ssSmall;
  LSw.Caption := 'Pequeno (28x16)';
  LSw.TrackColorOn := FLUI_BLUE_600;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(176, 138, 150, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Size := ssMedium;
  LSw.Caption := 'Médio (40x22)';
  LSw.TrackColorOn := FLUI_EMERALD;
  LSw.TrackBorderColorOn := FLUI_EMERALD;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(332, 136, 154, 38);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Size := ssLarge;
  LSw.Caption := 'Grande (52x28)';
  LSw.TrackColorOn := ACCENT_ROSE;
  LSw.TrackBorderColorOn := ACCENT_ROSE;
  LSw.Checked := True;
  LSw.OnChange := HandleSwitchChange;

  // Estados: Desabilitado (Off), Desabilitado (On), Somente Leitura
  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(18, 182, 154, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Size := ssSmall;
  LSw.Caption := 'Desabilitado (Off)';
  LSw.Checked := False;
  LSw.Enabled := False;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(176, 182, 154, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Size := ssSmall;
  LSw.Caption := 'Desabilitado (On)';
  LSw.Checked := True;
  LSw.Enabled := False;

  LSw := TFluiSwitch.Create(Self);
  LSw.Parent := pnlGalleryCard;
  LSw.SetBounds(332, 182, 154, 34);
  LSw.Color := clWhite;
  LSw.Font.Name := 'Google Sans';
  LSw.Size := ssSmall;
  LSw.Caption := 'Somente Leitura';
  LSw.TrackColorOn := ACCENT_AMBER;
  LSw.TrackBorderColorOn := ACCENT_AMBER;
  LSw.Checked := True;
  LSw.ReadOnly := True;
end;

procedure TFormDemo.SyncControlsFromPreview;
begin
  if FPreviewSwitch = nil then
    Exit;

  cbbStyle.ItemIndex := Ord(FPreviewSwitch.Style);
  cbbSize.ItemIndex := Ord(FPreviewSwitch.Size);
  tbarTrackW.Position := FPreviewSwitch.TrackWidth;
  tbarTrackH.Position := FPreviewSwitch.TrackHeight;
  lbTrackW.Caption := Format('Largura: %d px', [FPreviewSwitch.TrackWidth]);
  lbTrackH.Caption := Format('Altura: %d px', [FPreviewSwitch.TrackHeight]);

  chkChecked.Checked := FPreviewSwitch.Checked;
  chkAnimate.Checked := FPreviewSwitch.Animate;
  chkShadow.Checked := FPreviewSwitch.ShowThumbShadow;
  chkReadOnly.Checked := FPreviewSwitch.ReadOnly;
  chkEnabled.Checked := FPreviewSwitch.Enabled;

  cbTrackOn.Selected := FPreviewSwitch.TrackColorOn;
  cbTrackOff.Selected := FPreviewSwitch.TrackColorOff;
  cbThumbColor.Selected := FPreviewSwitch.ThumbColorOn;
  cbFocusColor.Selected := FPreviewSwitch.FocusRingColor;

  edtCaption.Text := FPreviewSwitch.Caption;
  edtDescription.Text := FPreviewSwitch.Description;
  cbbLabelPos.ItemIndex := Ord(FPreviewSwitch.LabelPosition);
  tbarLabelSpacing.Position := FPreviewSwitch.LabelSpacing;
  lbLabelSpacing.Caption := Format('Espaçamento: %d px', [FPreviewSwitch.LabelSpacing]);

  edtOnText.Text := FPreviewSwitch.OnText;
  edtOffText.Text := FPreviewSwitch.OffText;
  tbarDuration.Position := FPreviewSwitch.AnimationDuration;
  lbDuration.Caption := Format('Duração da Animação: %d ms', [FPreviewSwitch.AnimationDuration]);
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSwitch = nil) then
    Exit;

  FUpdatingUI := True;
  try
    if cbbStyle.ItemIndex >= 0 then
      FPreviewSwitch.Style := TFluiSwitchStyle(cbbStyle.ItemIndex);

    FPreviewSwitch.Checked := chkChecked.Checked;
    FPreviewSwitch.Animate := chkAnimate.Checked;
    FPreviewSwitch.ShowThumbShadow := chkShadow.Checked;
    FPreviewSwitch.ReadOnly := chkReadOnly.Checked;
    FPreviewSwitch.Enabled := chkEnabled.Checked;

    FPreviewSwitch.Caption := edtCaption.Text;
    FPreviewSwitch.Description := edtDescription.Text;
    if cbbLabelPos.ItemIndex >= 0 then
      FPreviewSwitch.LabelPosition := TFluiSwitchLabelPosition(cbbLabelPos.ItemIndex);

    FPreviewSwitch.LabelSpacing := tbarLabelSpacing.Position;
    lbLabelSpacing.Caption := Format('Espaçamento: %d px', [tbarLabelSpacing.Position]);

    FPreviewSwitch.OnText := edtOnText.Text;
    FPreviewSwitch.OffText := edtOffText.Text;
    FPreviewSwitch.AnimationDuration := tbarDuration.Position;
    lbDuration.Caption := Format('Duração da Animação: %d ms', [tbarDuration.Position]);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.cbbSizeChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSwitch = nil) then
    Exit;

  FUpdatingUI := True;
  try
    if cbbSize.ItemIndex >= 0 then
    begin
      FPreviewSwitch.Size := TFluiSwitchSize(cbbSize.ItemIndex);
      tbarTrackW.Position := FPreviewSwitch.TrackWidth;
      tbarTrackH.Position := FPreviewSwitch.TrackHeight;
      lbTrackW.Caption := Format('Largura: %d px', [FPreviewSwitch.TrackWidth]);
      lbTrackH.Caption := Format('Altura: %d px', [FPreviewSwitch.TrackHeight]);
    end;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.TrackDimChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSwitch = nil) then
    Exit;

  FUpdatingUI := True;
  try
    FPreviewSwitch.TrackWidth := tbarTrackW.Position;
    FPreviewSwitch.TrackHeight := tbarTrackH.Position;
    cbbSize.ItemIndex := Ord(ssCustom);
    lbTrackW.Caption := Format('Largura: %d px', [tbarTrackW.Position]);
    lbTrackH.Caption := Format('Altura: %d px', [tbarTrackH.Position]);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSwitch = nil) then
    Exit;

  FPreviewSwitch.TrackColorOn := cbTrackOn.Selected;
  FPreviewSwitch.TrackBorderColorOn := cbTrackOn.Selected;
  FPreviewSwitch.TrackColorOff := cbTrackOff.Selected;
  FPreviewSwitch.ThumbColorOn := cbThumbColor.Selected;
  FPreviewSwitch.ThumbColorOff := cbThumbColor.Selected;
  FPreviewSwitch.FocusRingColor := cbFocusColor.Selected;
end;

procedure TFormDemo.btnFocusPreviewClick(Sender: TObject);
begin
  if Assigned(FPreviewSwitch) and FPreviewSwitch.CanFocus then
  begin
    FPreviewSwitch.SetFocus;
    lbEventStatus.Caption := 'Foco ativo no Preview — pressione Space ou Enter para alternar!';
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

procedure TFormDemo.HandlePreviewChanging(Sender: TObject; NewChecked: Boolean;
  var AllowChange: Boolean);
begin
  if chkBlockChanging.Checked then
  begin
    AllowChange := False;
    lbEventStatus.Caption := 'OnChanging bloqueado (AllowChange := False)!';
  end;
end;

procedure TFormDemo.HandleSwitchChange(Sender: TObject);
var
  LSw: TFluiSwitch;
  LState: string;
begin
  if Sender is TFluiSwitch then
  begin
    LSw := TFluiSwitch(Sender);
    if LSw.Checked then
      LState := 'Ligado'
    else
      LState := 'Desligado';

    lbEventStatus.Caption := Format('OnChange: "%s" -> %s', [LSw.Caption, LState]);

    if (LSw = FPreviewSwitch) and (not FUpdatingUI) then
    begin
      FUpdatingUI := True;
      try
        chkChecked.Checked := LSw.Checked;
      finally
        FUpdatingUI := False;
      end;
    end;
  end;
end;

end.
