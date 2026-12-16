unit FluiSwitch4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.ExtCtrls,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  FLUI_ZINC_900 = $001B1818; // #18181B
  FLUI_ZINC_500 = $007A7171; // #71717A
  FLUI_ZINC_300 = $00D8D4D4; // #D4D4D8
  FLUI_ZINC_200 = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_100 = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_50  = $00FAFAFA; // #FAFAFA
  FLUI_BLUE_600 = $00EB6325; // #2563EB
  FLUI_BLUE_50  = $00FFF6EF; // #EFF6FF
  FLUI_EMERALD  = $00699605; // #059669

type
  TFluiSwitchStyle = (
    swIntent,
    swOutline,
    swWithIcons,
    swWithText
  );

  TFluiSwitchSize = (
    ssSmall,
    ssMedium,
    ssLarge,
    ssCustom
  );

  TFluiSwitchLabelPosition = (
    slpRight,
    slpLeft,
    slpLeftFullWidth,
    slpTop,
    slpBottom
  );

  TFluiSwitchChangingEvent = procedure(Sender: TObject; NewChecked: Boolean;
    var AllowChange: Boolean) of object;

  TFluiSwitch = class(TCustomControl)
  private
    FChecked: Boolean;
    FReadOnly: Boolean;
    FStyle: TFluiSwitchStyle;
    FSize: TFluiSwitchSize;
    FTrackWidth: Integer;
    FTrackHeight: Integer;
    FThumbMargin: Integer;
    FShowThumbShadow: Boolean;

    FAnimate: Boolean;
    FAnimationDuration: Integer;
    FAnimTimer: TTimer;
    FProgress: Single;
    FStartProgress: Single;
    FTargetProgress: Single;
    FAnimStartTick: Cardinal;
    FPressProgress: Single;

    FTrackColorOff: TColor;
    FTrackColorOn: TColor;
    FTrackBorderColorOff: TColor;
    FTrackBorderColorOn: TColor;
    FThumbColorOff: TColor;
    FThumbColorOn: TColor;
    FOutlineThumbColorOff: TColor;
    FFocusRingColor: TColor;
    FIconColorOn: TColor;
    FIconColorOff: TColor;

    FOnText: string;
    FOffText: string;

    FCaption: string;
    FDescription: string;
    FDescriptionFont: TFont;
    FLabelPosition: TFluiSwitchLabelPosition;
    FLabelSpacing: Integer;

    FHovered: Boolean;
    FPressed: Boolean;
    FMouseDownCaptured: Boolean;
    FInMouseDown: Boolean;
    FKeyboardFocused: Boolean;
    FSpacePressed: Boolean;

    FOnChange: TNotifyEvent;
    FOnChanging: TFluiSwitchChangingEvent;

    procedure SetChecked(const Value: Boolean);
    procedure SetReadOnly(const Value: Boolean);
    procedure SetStyle(const Value: TFluiSwitchStyle);
    procedure SetSize(const Value: TFluiSwitchSize);
    procedure SetTrackWidth(const Value: Integer);
    procedure SetTrackHeight(const Value: Integer);
    procedure SetThumbMargin(const Value: Integer);
    procedure SetShowThumbShadow(const Value: Boolean);
    procedure SetAnimate(const Value: Boolean);
    procedure SetAnimationDuration(const Value: Integer);

    procedure SetTrackColorOff(const Value: TColor);
    procedure SetTrackColorOn(const Value: TColor);
    procedure SetTrackBorderColorOff(const Value: TColor);
    procedure SetTrackBorderColorOn(const Value: TColor);
    procedure SetThumbColorOff(const Value: TColor);
    procedure SetThumbColorOn(const Value: TColor);
    procedure SetOutlineThumbColorOff(const Value: TColor);
    procedure SetFocusRingColor(const Value: TColor);
    procedure SetIconColorOn(const Value: TColor);
    procedure SetIconColorOff(const Value: TColor);

    procedure SetOnText(const Value: string);
    procedure SetOffText(const Value: string);

    procedure SetCaption(const Value: string);
    procedure SetDescription(const Value: string);
    procedure SetDescriptionFont(const Value: TFont);
    procedure SetLabelPosition(const Value: TFluiSwitchLabelPosition);
    procedure SetLabelSpacing(const Value: Integer);

    procedure DescriptionFontChanged(Sender: TObject);
    procedure EnsureAnimTimer;
    procedure StartAnimation(ATarget: Single);
    procedure StartPressAnimation;
    procedure AnimTimerTick(Sender: TObject);

    procedure GetEffectiveTrackSize(out AWidth, AHeight: Single);
    function CreatePillPath(const ARect: TGPRectF): TGPGraphicsPath;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    function GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
    function ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
    function LerpColor(AFrom, ATo: TColor; T: Single; AAlpha: Byte): TGPColor;
    function AdjustBrightness(AColor: TColor; ADelta: Integer): TColor;

    procedure DrawFocusRing(AGraphics: TGPGraphics; const ATrackRect: TGPRectF;
      AOpacity: Single);
    procedure DrawTrackIcons(AGraphics: TGPGraphics; const ATrackRect: TGPRectF;
      AOpacity: Single);
    procedure DrawTrackText(AGraphics: TGPGraphics; const ATrackRect: TGPRectF;
      ABaseThumbDiam, AMargin, AOpacity: Single);
    procedure DrawThumb(AGraphics: TGPGraphics; const ATrackRect: TGPRectF;
      AOpacity: Single);
    procedure MeasureTextBlock(AGraphics: TGPGraphics; AMaxWidth: Single;
      out ACaptionSize, ADescSize: TGPSizeF);
    procedure DrawTextBlock(AGraphics: TGPGraphics; const ATextArea: TGPRectF;
      const ACaptionSize: TGPSizeF; ACenterHoriz: Boolean; AOpacity: Single);

    procedure TryToggle;
    function IsOnTextStored: Boolean;
    function IsOffTextStored: Boolean;
  protected
    procedure Loaded; override;
    procedure Paint; override;
    procedure Resize; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure DoEnter; override;
    procedure DoExit; override;

    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMSetCursor(var Message: TWMSetCursor); message WM_SETCURSOR;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Toggle;
  published
    property Checked: Boolean read FChecked write SetChecked default False;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    property Style: TFluiSwitchStyle read FStyle write SetStyle default swIntent;
    property Size: TFluiSwitchSize read FSize write SetSize default ssMedium;
    property TrackWidth: Integer read FTrackWidth write SetTrackWidth default 40;
    property TrackHeight: Integer read FTrackHeight write SetTrackHeight default 22;
    property ThumbMargin: Integer read FThumbMargin write SetThumbMargin default 2;
    property ShowThumbShadow: Boolean read FShowThumbShadow write SetShowThumbShadow default True;

    property Animate: Boolean read FAnimate write SetAnimate default True;
    property AnimationDuration: Integer read FAnimationDuration write SetAnimationDuration default 160;

    property TrackColorOff: TColor read FTrackColorOff write SetTrackColorOff default FLUI_ZINC_200;
    property TrackColorOn: TColor read FTrackColorOn write SetTrackColorOn default FLUI_BLUE_600;
    property TrackBorderColorOff: TColor read FTrackBorderColorOff write SetTrackBorderColorOff default FLUI_ZINC_300;
    property TrackBorderColorOn: TColor read FTrackBorderColorOn write SetTrackBorderColorOn default FLUI_BLUE_600;
    property ThumbColorOff: TColor read FThumbColorOff write SetThumbColorOff default clWhite;
    property ThumbColorOn: TColor read FThumbColorOn write SetThumbColorOn default clWhite;
    property OutlineThumbColorOff: TColor read FOutlineThumbColorOff write SetOutlineThumbColorOff default FLUI_ZINC_500;
    property FocusRingColor: TColor read FFocusRingColor write SetFocusRingColor default FLUI_BLUE_600;
    property IconColorOn: TColor read FIconColorOn write SetIconColorOn default clWhite;
    property IconColorOff: TColor read FIconColorOff write SetIconColorOff default FLUI_ZINC_500;

    property OnText: string read FOnText write SetOnText stored IsOnTextStored;
    property OffText: string read FOffText write SetOffText stored IsOffTextStored;

    property Caption: string read FCaption write SetCaption;
    property Description: string read FDescription write SetDescription;
    property DescriptionFont: TFont read FDescriptionFont write SetDescriptionFont;
    property LabelPosition: TFluiSwitchLabelPosition read FLabelPosition write SetLabelPosition default slpRight;
    property LabelSpacing: Integer read FLabelSpacing write SetLabelSpacing default 10;

    property Align;
    property Anchors;
    property Color;
    property Constraints;
    property Cursor default crHandPoint;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnChanging: TFluiSwitchChangingEvent read FOnChanging write FOnChanging;
    property OnClick;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

procedure Register;

implementation

const
  FOCUS_RING_PAD = 4.0;
  DESC_LINE_GAP  = 2.0;
  PRESS_ELONGATION_RATIO = 0.18;

function EaseOutCubic(T: Single): Single;
var
  Inv: Single;
begin
  if T <= 0.0 then
    Result := 0.0
  else if T >= 1.0 then
    Result := 1.0
  else
  begin
    Inv := 1.0 - T;
    Result := 1.0 - (Inv * Inv * Inv);
  end;
end;

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

{ TFluiSwitch }

constructor TFluiSwitch.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csClickEvents];
  DoubleBuffered := True;
  TabStop := True;
  Cursor := crHandPoint;

  Width := 200;
  Height := 32;

  Font.Name := 'Google Sans';
  Font.Size := 9;
  Font.Color := FLUI_ZINC_900;

  FDescriptionFont := TFont.Create;
  FDescriptionFont.Name := 'Google Sans';
  FDescriptionFont.Size := 8;
  FDescriptionFont.Color := FLUI_ZINC_500;
  FDescriptionFont.OnChange := DescriptionFontChanged;

  FChecked := False;
  FReadOnly := False;
  FStyle := swIntent;
  FSize := ssMedium;
  FTrackWidth := 40;
  FTrackHeight := 22;
  FThumbMargin := 2;
  FShowThumbShadow := True;

  FAnimate := True;
  FAnimationDuration := 160;
  FAnimTimer := nil;
  FProgress := 0.0;
  FStartProgress := 0.0;
  FTargetProgress := 0.0;
  FAnimStartTick := 0;
  FPressProgress := 0.0;

  FTrackColorOff := FLUI_ZINC_200;
  FTrackColorOn := FLUI_BLUE_600;
  FTrackBorderColorOff := FLUI_ZINC_300;
  FTrackBorderColorOn := FLUI_BLUE_600;
  FThumbColorOff := clWhite;
  FThumbColorOn := clWhite;
  FOutlineThumbColorOff := FLUI_ZINC_500;
  FFocusRingColor := FLUI_BLUE_600;
  FIconColorOn := clWhite;
  FIconColorOff := FLUI_ZINC_500;

  FOnText := 'ON';
  FOffText := 'OFF';

  FCaption := '';
  FDescription := '';
  FLabelPosition := slpRight;
  FLabelSpacing := 10;

  FHovered := False;
  FPressed := False;
  FMouseDownCaptured := False;
  FInMouseDown := False;
  FKeyboardFocused := False;
  FSpacePressed := False;
end;

destructor TFluiSwitch.Destroy;
begin
  FreeAndNil(FAnimTimer);
  FreeAndNil(FDescriptionFont);
  inherited Destroy;
end;

procedure TFluiSwitch.Loaded;
begin
  inherited Loaded;
  if FChecked then
  begin
    FProgress := 1.0;
    FTargetProgress := 1.0;
    FStartProgress := 1.0;
  end
  else
  begin
    FProgress := 0.0;
    FTargetProgress := 0.0;
    FStartProgress := 0.0;
  end;
  FPressProgress := 0.0;
  if Assigned(FAnimTimer) then
    FAnimTimer.Enabled := False;
end;

procedure TFluiSwitch.EnsureAnimTimer;
begin
  if csDesigning in ComponentState then
    Exit;

  if FAnimTimer = nil then
  begin
    FAnimTimer := TTimer.Create(Self);
    FAnimTimer.Enabled := False;
    FAnimTimer.Interval := 16; // ~60fps
    FAnimTimer.OnTimer := AnimTimerTick;
  end;
end;

procedure TFluiSwitch.StartAnimation(ATarget: Single);
begin
  FTargetProgress := ATarget;
  if (not FAnimate) or (csDesigning in ComponentState) or
     (csLoading in ComponentState) then
  begin
    FProgress := ATarget;
    FStartProgress := ATarget;
    if Assigned(FAnimTimer) and (not FPressed) and (FPressProgress <= 0.0) then
      FAnimTimer.Enabled := False;
    Invalidate;
    Exit;
  end;

  FStartProgress := FProgress;
  FAnimStartTick := GetTickCount;
  EnsureAnimTimer;
  if Assigned(FAnimTimer) then
    FAnimTimer.Enabled := True;
end;

procedure TFluiSwitch.StartPressAnimation;
var
  TargetPress: Single;
begin
  if FPressed then
    TargetPress := 1.0
  else
    TargetPress := 0.0;

  if (not FAnimate) or (csDesigning in ComponentState) or
     (csLoading in ComponentState) then
  begin
    FPressProgress := TargetPress;
    Invalidate;
    Exit;
  end;

  EnsureAnimTimer;
  if Assigned(FAnimTimer) then
    FAnimTimer.Enabled := True;
end;

procedure TFluiSwitch.AnimTimerTick(Sender: TObject);
var
  Elapsed: Cardinal;
  Duration: Integer;
  T: Single;
  PosDone: Boolean;
  PressDone: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  // Interpolate thumb travel & color progress
  if Abs(FProgress - FTargetProgress) > 0.001 then
  begin
    Duration := FAnimationDuration;
    if Duration < 16 then
      Duration := 16;
    Elapsed := GetTickCount - FAnimStartTick;
    T := Elapsed / Duration;
    if T >= 1.0 then
    begin
      FProgress := FTargetProgress;
      PosDone := True;
    end
    else
    begin
      FProgress := FStartProgress + (FTargetProgress - FStartProgress) * EaseOutCubic(T);
      PosDone := False;
    end;
  end
  else
  begin
    FProgress := FTargetProgress;
    PosDone := True;
  end;

  // Interpolate thumb press elongation micro-interaction
  if FPressed then
  begin
    if FPressProgress < 1.0 then
    begin
      FPressProgress := FPressProgress + 0.25;
      if FPressProgress > 1.0 then
        FPressProgress := 1.0;
    end;
    PressDone := (FPressProgress >= 1.0);
  end
  else
  begin
    if FPressProgress > 0.0 then
    begin
      FPressProgress := FPressProgress - 0.25;
      if FPressProgress < 0.0 then
        FPressProgress := 0.0;
    end;
    PressDone := (FPressProgress <= 0.0);
  end;

  if PosDone and PressDone and Assigned(FAnimTimer) then
    FAnimTimer.Enabled := False;

  Invalidate;
end;

procedure TFluiSwitch.TryToggle;
var
  NewState: Boolean;
  AllowChange: Boolean;
begin
  if (not Enabled) or FReadOnly then
    Exit;

  NewState := not FChecked;
  AllowChange := True;
  if Assigned(FOnChanging) then
    FOnChanging(Self, NewState, AllowChange);

  if AllowChange then
    SetChecked(NewState);
end;

procedure TFluiSwitch.Toggle;
begin
  TryToggle;
end;

procedure TFluiSwitch.SetChecked(const Value: Boolean);
begin
  if FChecked <> Value then
  begin
    FChecked := Value;
    if FChecked then
      StartAnimation(1.0)
    else
      StartAnimation(0.0);

    if (not (csLoading in ComponentState)) and Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TFluiSwitch.SetReadOnly(const Value: Boolean);
begin
  if FReadOnly <> Value then
  begin
    FReadOnly := Value;
    if FReadOnly and FPressed then
    begin
      FPressed := False;
      StartPressAnimation;
    end;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetStyle(const Value: TFluiSwitchStyle);
begin
  if FStyle <> Value then
  begin
    FStyle := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetSize(const Value: TFluiSwitchSize);
begin
  if FSize <> Value then
  begin
    FSize := Value;
    case FSize of
      ssSmall:
        begin
          FTrackWidth := 28;
          FTrackHeight := 16;
        end;
      ssMedium:
        begin
          FTrackWidth := 40;
          FTrackHeight := 22;
        end;
      ssLarge:
        begin
          FTrackWidth := 52;
          FTrackHeight := 28;
        end;
      ssCustom:
        begin
          // Keep user's custom dimensions
        end;
    end;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetTrackWidth(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(20, Value);
  if FTrackWidth <> Clamped then
  begin
    FTrackWidth := Clamped;
    if not (csLoading in ComponentState) then
      FSize := ssCustom;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetTrackHeight(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(12, Value);
  if FTrackHeight <> Clamped then
  begin
    FTrackHeight := Clamped;
    if not (csLoading in ComponentState) then
      FSize := ssCustom;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetThumbMargin(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(1, Value);
  if FThumbMargin <> Clamped then
  begin
    FThumbMargin := Clamped;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetShowThumbShadow(const Value: Boolean);
begin
  if FShowThumbShadow <> Value then
  begin
    FShowThumbShadow := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetAnimate(const Value: Boolean);
begin
  if FAnimate <> Value then
  begin
    FAnimate := Value;
    if not FAnimate then
    begin
      if Assigned(FAnimTimer) then
        FAnimTimer.Enabled := False;
      if FChecked then
        FProgress := 1.0
      else
        FProgress := 0.0;
      if FPressed then
        FPressProgress := 1.0
      else
        FPressProgress := 0.0;
      Invalidate;
    end;
  end;
end;

procedure TFluiSwitch.SetAnimationDuration(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(16, Value);
  if FAnimationDuration <> Clamped then
    FAnimationDuration := Clamped;
end;

procedure TFluiSwitch.SetTrackColorOff(const Value: TColor);
begin
  if FTrackColorOff <> Value then
  begin
    FTrackColorOff := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetTrackColorOn(const Value: TColor);
begin
  if FTrackColorOn <> Value then
  begin
    FTrackColorOn := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetTrackBorderColorOff(const Value: TColor);
begin
  if FTrackBorderColorOff <> Value then
  begin
    FTrackBorderColorOff := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetTrackBorderColorOn(const Value: TColor);
begin
  if FTrackBorderColorOn <> Value then
  begin
    FTrackBorderColorOn := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetThumbColorOff(const Value: TColor);
begin
  if FThumbColorOff <> Value then
  begin
    FThumbColorOff := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetThumbColorOn(const Value: TColor);
begin
  if FThumbColorOn <> Value then
  begin
    FThumbColorOn := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetOutlineThumbColorOff(const Value: TColor);
begin
  if FOutlineThumbColorOff <> Value then
  begin
    FOutlineThumbColorOff := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetFocusRingColor(const Value: TColor);
begin
  if FFocusRingColor <> Value then
  begin
    FFocusRingColor := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetIconColorOn(const Value: TColor);
begin
  if FIconColorOn <> Value then
  begin
    FIconColorOn := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetIconColorOff(const Value: TColor);
begin
  if FIconColorOff <> Value then
  begin
    FIconColorOff := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetOnText(const Value: string);
begin
  if FOnText <> Value then
  begin
    FOnText := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetOffText(const Value: string);
begin
  if FOffText <> Value then
  begin
    FOffText := Value;
    Invalidate;
  end;
end;

function TFluiSwitch.IsOnTextStored: Boolean;
begin
  Result := FOnText <> 'ON';
end;

function TFluiSwitch.IsOffTextStored: Boolean;
begin
  Result := FOffText <> 'OFF';
end;

procedure TFluiSwitch.SetCaption(const Value: string);
begin
  if FCaption <> Value then
  begin
    FCaption := Value;
    Text := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetDescription(const Value: string);
begin
  if FDescription <> Value then
  begin
    FDescription := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetDescriptionFont(const Value: TFont);
begin
  FDescriptionFont.Assign(Value);
end;

procedure TFluiSwitch.SetLabelPosition(const Value: TFluiSwitchLabelPosition);
begin
  if FLabelPosition <> Value then
  begin
    FLabelPosition := Value;
    Invalidate;
  end;
end;

procedure TFluiSwitch.SetLabelSpacing(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(0, Value);
  if FLabelSpacing <> Clamped then
  begin
    FLabelSpacing := Clamped;
    Invalidate;
  end;
end;

procedure TFluiSwitch.DescriptionFontChanged(Sender: TObject);
begin
  Invalidate;
end;

procedure TFluiSwitch.GetEffectiveTrackSize(out AWidth, AHeight: Single);
begin
  case FSize of
    ssSmall:
      begin
        AWidth := 28.0;
        AHeight := 16.0;
      end;
    ssMedium:
      begin
        AWidth := 40.0;
        AHeight := 22.0;
      end;
    ssLarge:
      begin
        AWidth := 52.0;
        AHeight := 28.0;
      end;
    ssCustom:
      begin
        AWidth := Max(20, FTrackWidth);
        AHeight := Max(12, FTrackHeight);
      end;
  else
    begin
      AWidth := 40.0;
      AHeight := 22.0;
    end;
  end;
end;

function TFluiSwitch.CreatePillPath(const ARect: TGPRectF): TGPGraphicsPath;
var
  Diameter: Single;
  Right: Single;
begin
  Result := TGPGraphicsPath.Create;
  Diameter := Min(ARect.Width, ARect.Height);
  if Diameter < 1.0 then
    Diameter := 1.0;

  Right := ARect.X + ARect.Width;

  if ARect.Width <= ARect.Height + 0.25 then
  begin
    Result.AddEllipse(ARect);
  end
  else
  begin
    Result.AddArc(ARect.X, ARect.Y, Diameter, Diameter, 90.0, 180.0);
    Result.AddArc(Right - Diameter, ARect.Y, Diameter, Diameter, 270.0, 180.0);
    Result.CloseFigure;
  end;
end;

function TFluiSwitch.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
begin
  Result := TGPFontFamily.Create(AFontName);
  if Result.GetLastStatus <> Ok then
  begin
    Result.Free;
    Result := TGPFontFamily.Create('Segoe UI');
    if Result.GetLastStatus <> Ok then
    begin
      Result.Free;
      Result := TGPFontFamily.GenericSansSerif.Clone;
    end;
  end;
end;

function TFluiSwitch.GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
begin
  Result := FontStyleRegular;
  if fsBold in AStyle then
    Result := Result or FontStyleBold;
  if fsItalic in AStyle then
    Result := Result or FontStyleItalic;
  if fsUnderline in AStyle then
    Result := Result or FontStyleUnderline;
  if fsStrikeOut in AStyle then
    Result := Result or FontStyleStrikeout;
end;

function TFluiSwitch.ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  RGBVal: COLORREF;
begin
  RGBVal := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(RGBVal), GetGValue(RGBVal), GetBValue(RGBVal));
end;

function TFluiSwitch.LerpColor(AFrom, ATo: TColor; T: Single; AAlpha: Byte): TGPColor;
var
  C1, C2: COLORREF;
  R, G, B: Byte;
  Clamped: Single;
begin
  if T < 0.0 then
    Clamped := 0.0
  else if T > 1.0 then
    Clamped := 1.0
  else
    Clamped := T;

  C1 := ColorToRGB(AFrom);
  C2 := ColorToRGB(ATo);

  R := ClampByte(Round(GetRValue(C1) + (GetRValue(C2) - GetRValue(C1)) * Clamped));
  G := ClampByte(Round(GetGValue(C1) + (GetGValue(C2) - GetGValue(C1)) * Clamped));
  B := ClampByte(Round(GetBValue(C1) + (GetBValue(C2) - GetBValue(C1)) * Clamped));

  Result := MakeColor(AAlpha, R, G, B);
end;

function TFluiSwitch.AdjustBrightness(AColor: TColor; ADelta: Integer): TColor;
var
  RGBVal: COLORREF;
  R, G, B: Byte;
begin
  RGBVal := ColorToRGB(AColor);
  R := ClampByte(GetRValue(RGBVal) + ADelta);
  G := ClampByte(GetGValue(RGBVal) + ADelta);
  B := ClampByte(GetBValue(RGBVal) + ADelta);
  Result := RGB(R, G, B);
end;

procedure TFluiSwitch.DrawFocusRing(AGraphics: TGPGraphics;
  const ATrackRect: TGPRectF; AOpacity: Single);
var
  RingRect: TGPRectF;
  RingPath: TGPGraphicsPath;
  RingPen: TGPPen;
  RingAlpha: Byte;
begin
  RingRect := MakeRect(
    ATrackRect.X - 2.5,
    ATrackRect.Y - 2.5,
    ATrackRect.Width + 5.0,
    ATrackRect.Height + 5.0
  );
  RingAlpha := ClampByte(Round(225.0 * AOpacity));

  RingPath := CreatePillPath(RingRect);
  try
    RingPen := TGPPen.Create(ColorToGDIP(FFocusRingColor, RingAlpha), 2.0);
    try
      AGraphics.DrawPath(RingPen, RingPath);
    finally
      RingPen.Free;
    end;
  finally
    RingPath.Free;
  end;
end;

procedure TFluiSwitch.DrawTrackIcons(AGraphics: TGPGraphics;
  const ATrackRect: TGPRectF; AOpacity: Single);
var
  IconSize: Single;
  StrokeW: Single;
  CenterY: Single;
  LeftCenterX: Single;
  RightCenterX: Single;
  CheckAlpha: Byte;
  CrossAlpha: Byte;
  Pen: TGPPen;
  Pts: array[0..2] of TGPPointF;
  HalfCross: Single;
begin
  IconSize := ATrackRect.Height * 0.42;
  StrokeW := Max(1.4, ATrackRect.Height * 0.085);
  CenterY := ATrackRect.Y + ATrackRect.Height * 0.5;
  LeftCenterX := ATrackRect.X + ATrackRect.Height * 0.5;
  RightCenterX := ATrackRect.X + ATrackRect.Width - ATrackRect.Height * 0.5;

  // Checkmark on left half (visible when ON)
  CheckAlpha := ClampByte(Round(255.0 * FProgress * AOpacity));
  if CheckAlpha > 6 then
  begin
    Pen := TGPPen.Create(ColorToGDIP(FIconColorOn, CheckAlpha), StrokeW);
    try
      Pen.SetStartCap(LineCapRound);
      Pen.SetEndCap(LineCapRound);
      Pen.SetLineJoin(LineJoinRound);

      Pts[0].X := LeftCenterX - IconSize * 0.42;
      Pts[0].Y := CenterY + IconSize * 0.02;
      Pts[1].X := LeftCenterX - IconSize * 0.10;
      Pts[1].Y := CenterY + IconSize * 0.36;
      Pts[2].X := LeftCenterX + IconSize * 0.44;
      Pts[2].Y := CenterY - IconSize * 0.34;

      AGraphics.DrawLines(Pen, PGPPointF(@Pts[0]), 3);
    finally
      Pen.Free;
    end;
  end;

  // Cross (X) on right half (visible when OFF)
  CrossAlpha := ClampByte(Round(255.0 * (1.0 - FProgress) * AOpacity));
  if CrossAlpha > 6 then
  begin
    HalfCross := IconSize * 0.34;
    Pen := TGPPen.Create(ColorToGDIP(FIconColorOff, CrossAlpha), StrokeW);
    try
      Pen.SetStartCap(LineCapRound);
      Pen.SetEndCap(LineCapRound);

      AGraphics.DrawLine(
        Pen,
        RightCenterX - HalfCross, CenterY - HalfCross,
        RightCenterX + HalfCross, CenterY + HalfCross
      );
      AGraphics.DrawLine(
        Pen,
        RightCenterX + HalfCross, CenterY - HalfCross,
        RightCenterX - HalfCross, CenterY + HalfCross
      );
    finally
      Pen.Free;
    end;
  end;
end;

procedure TFluiSwitch.DrawTrackText(AGraphics: TGPGraphics;
  const ATrackRect: TGPRectF; ABaseThumbDiam, AMargin, AOpacity: Single);
var
  FontPts: Single;
  Family: TGPFontFamily;
  GdipFont: TGPFont;
  StrFmt: TGPStringFormat;
  Brush: TGPSolidBrush;
  OnRect, OffRect: TGPRectF;
  OnAlpha, OffAlpha: Byte;
  FreeSpan: Single;
begin
  FontPts := Max(5.5, ATrackRect.Height * 0.28);
  FreeSpan := Max(4.0, ATrackRect.Width - ABaseThumbDiam - AMargin * 2.0);

  Family := CreateFontFamilySafe(Font.Name);
  try
    GdipFont := TGPFont.Create(Family, FontPts, FontStyleBold, UnitPoint);
    try
      StrFmt := TGPStringFormat.Create;
      try
        StrFmt.SetAlignment(StringAlignmentCenter);
        StrFmt.SetLineAlignment(StringAlignmentCenter);
        StrFmt.SetFormatFlags(StringFormatFlagsNoWrap or StringFormatFlagsNoClip);

        // ON text on the left uncovered area
        OnAlpha := ClampByte(Round(255.0 * FProgress * AOpacity));
        if (FOnText <> '') and (OnAlpha > 8) then
        begin
          OnRect := MakeRect(
            ATrackRect.X + AMargin * 0.5,
            ATrackRect.Y + 0.5,
            FreeSpan + AMargin * 0.5,
            ATrackRect.Height
          );
          Brush := TGPSolidBrush.Create(ColorToGDIP(FIconColorOn, OnAlpha));
          try
            AGraphics.DrawString(FOnText, -1, GdipFont, OnRect, StrFmt, Brush);
          finally
            Brush.Free;
          end;
        end;

        // OFF text on the right uncovered area
        OffAlpha := ClampByte(Round(255.0 * (1.0 - FProgress) * AOpacity));
        if (FOffText <> '') and (OffAlpha > 8) then
        begin
          OffRect := MakeRect(
            ATrackRect.X + ABaseThumbDiam + AMargin,
            ATrackRect.Y + 0.5,
            FreeSpan + AMargin * 0.5,
            ATrackRect.Height
          );
          Brush := TGPSolidBrush.Create(ColorToGDIP(FIconColorOff, OffAlpha));
          try
            AGraphics.DrawString(FOffText, -1, GdipFont, OffRect, StrFmt, Brush);
          finally
            Brush.Free;
          end;
        end;
      finally
        StrFmt.Free;
      end;
    finally
      GdipFont.Free;
    end;
  finally
    Family.Free;
  end;
end;

procedure TFluiSwitch.DrawThumb(AGraphics: TGPGraphics;
  const ATrackRect: TGPRectF; AOpacity: Single);
var
  Margin: Single;
  BaseDiam: Single;
  Elongation: Single;
  ThumbW: Single;
  ThumbH: Single;
  MaxThumbW: Single;
  Travel: Single;
  ThumbRect: TGPRectF;
  ShadowRect1, ShadowRect2: TGPRectF;
  ShadowPath: TGPGraphicsPath;
  ShadowBrush: TGPSolidBrush;
  ThumbPath: TGPGraphicsPath;
  ThumbBrush: TGPSolidBrush;
  ThumbBorderPen: TGPPen;
  AlphaByte: Byte;
  ThumbFillColor: TGPColor;
begin
  Margin := FThumbMargin;
  if FStyle = swOutline then
    Margin := Max(Margin, 3.0);

  BaseDiam := ATrackRect.Height - (Margin * 2.0);
  if BaseDiam < 6.0 then
    BaseDiam := 6.0;

  // Press micro-interaction: gently elongate thumb ~18% horizontally
  Elongation := BaseDiam * PRESS_ELONGATION_RATIO * FPressProgress;
  MaxThumbW := Max(BaseDiam, ATrackRect.Width - (Margin * 2.0));
  ThumbW := Min(MaxThumbW, BaseDiam + Elongation);
  ThumbH := BaseDiam;

  // Anchored left when off (FProgress=0), anchored right when on (FProgress=1)
  Travel := Max(0.0, ATrackRect.Width - (Margin * 2.0) - ThumbW);
  ThumbRect := MakeRect(
    ATrackRect.X + Margin + (Travel * FProgress),
    ATrackRect.Y + (ATrackRect.Height - ThumbH) * 0.5,
    ThumbW,
    ThumbH
  );

  AlphaByte := ClampByte(Round(255.0 * AOpacity));

  // Soft floating drop shadow beneath thumb
  if FShowThumbShadow then
  begin
    ShadowRect2 := MakeRect(
      ThumbRect.X - 0.5,
      ThumbRect.Y + 1.6,
      ThumbRect.Width + 1.0,
      ThumbRect.Height + 0.6
    );
    ShadowPath := CreatePillPath(ShadowRect2);
    try
      ShadowBrush := TGPSolidBrush.Create(
        MakeColor(ClampByte(Round(24.0 * AOpacity)), 0, 0, 0)
      );
      try
        AGraphics.FillPath(ShadowBrush, ShadowPath);
      finally
        ShadowBrush.Free;
      end;
    finally
      ShadowPath.Free;
    end;

    ShadowRect1 := MakeRect(
      ThumbRect.X,
      ThumbRect.Y + 0.9,
      ThumbRect.Width,
      ThumbRect.Height
    );
    ShadowPath := CreatePillPath(ShadowRect1);
    try
      ShadowBrush := TGPSolidBrush.Create(
        MakeColor(ClampByte(Round(38.0 * AOpacity)), 0, 0, 0)
      );
      try
        AGraphics.FillPath(ShadowBrush, ShadowPath);
      finally
        ShadowBrush.Free;
      end;
    finally
      ShadowPath.Free;
    end;
  end;

  // Thumb fill color smoothly interpolated
  if FStyle = swOutline then
    ThumbFillColor := LerpColor(FOutlineThumbColorOff, FTrackColorOn, FProgress, AlphaByte)
  else
    ThumbFillColor := LerpColor(FThumbColorOff, FThumbColorOn, FProgress, AlphaByte);

  ThumbPath := CreatePillPath(ThumbRect);
  try
    ThumbBrush := TGPSolidBrush.Create(ThumbFillColor);
    try
      AGraphics.FillPath(ThumbBrush, ThumbPath);
    finally
      ThumbBrush.Free;
    end;

    // Subtle crisp hairline rim on elevated thumb (IntentUI ring-black/5)
    if FStyle <> swOutline then
    begin
      ThumbBorderPen := TGPPen.Create(
        MakeColor(ClampByte(Round(24.0 * AOpacity)), 0, 0, 0),
        0.75
      );
      try
        AGraphics.DrawPath(ThumbBorderPen, ThumbPath);
      finally
        ThumbBorderPen.Free;
      end;
    end;
  finally
    ThumbPath.Free;
  end;
end;

procedure TFluiSwitch.MeasureTextBlock(AGraphics: TGPGraphics; AMaxWidth: Single;
  out ACaptionSize, ADescSize: TGPSizeF);
var
  LayoutRect: TGPRectF;
  BoundRect: TGPRectF;
  Family: TGPFontFamily;
  GdipFont: TGPFont;
  StrFmt: TGPStringFormat;
  SafeW: Single;
begin
  ACaptionSize.Width := 0.0;
  ACaptionSize.Height := 0.0;
  ADescSize.Width := 0.0;
  ADescSize.Height := 0.0;

  SafeW := Max(8.0, AMaxWidth);
  LayoutRect := MakeRect(0.0, 0.0, SafeW, 1000.0);

  if FCaption <> '' then
  begin
    Family := CreateFontFamilySafe(Font.Name);
    try
      GdipFont := TGPFont.Create(Family, Font.Size, GetGDIPlusFontStyle(Font.Style), UnitPoint);
      try
        StrFmt := TGPStringFormat.Create;
        try
          StrFmt.SetTrimming(StringTrimmingEllipsisCharacter);
          BoundRect := MakeRect(0.0, 0.0, 0.0, 0.0);
          AGraphics.MeasureString(FCaption, -1, GdipFont, LayoutRect, StrFmt, BoundRect);
          ACaptionSize.Width := Ceil(BoundRect.Width);
          ACaptionSize.Height := Ceil(BoundRect.Height);
        finally
          StrFmt.Free;
        end;
      finally
        GdipFont.Free;
      end;
    finally
      Family.Free;
    end;
  end;

  if FDescription <> '' then
  begin
    Family := CreateFontFamilySafe(FDescriptionFont.Name);
    try
      GdipFont := TGPFont.Create(
        Family,
        FDescriptionFont.Size,
        GetGDIPlusFontStyle(FDescriptionFont.Style),
        UnitPoint
      );
      try
        StrFmt := TGPStringFormat.Create;
        try
          StrFmt.SetTrimming(StringTrimmingEllipsisWord);
          BoundRect := MakeRect(0.0, 0.0, 0.0, 0.0);
          AGraphics.MeasureString(FDescription, -1, GdipFont, LayoutRect, StrFmt, BoundRect);
          ADescSize.Width := Ceil(BoundRect.Width);
          ADescSize.Height := Ceil(BoundRect.Height);
        finally
          StrFmt.Free;
        end;
      finally
        GdipFont.Free;
      end;
    finally
      Family.Free;
    end;
  end;
end;

procedure TFluiSwitch.DrawTextBlock(AGraphics: TGPGraphics;
  const ATextArea: TGPRectF; const ACaptionSize: TGPSizeF;
  ACenterHoriz: Boolean; AOpacity: Single);
var
  Family: TGPFontFamily;
  GdipFont: TGPFont;
  StrFmt: TGPStringFormat;
  Brush: TGPSolidBrush;
  CapRect, DescRect: TGPRectF;
  AlphaByte: Byte;
  CurY: Single;
begin
  AlphaByte := ClampByte(Round(255.0 * AOpacity));
  CurY := ATextArea.Y;

  if FCaption <> '' then
  begin
    CapRect := MakeRect(ATextArea.X, CurY, ATextArea.Width, Max(1.0, ACaptionSize.Height + 2.0));
    Family := CreateFontFamilySafe(Font.Name);
    try
      GdipFont := TGPFont.Create(Family, Font.Size, GetGDIPlusFontStyle(Font.Style), UnitPoint);
      try
        StrFmt := TGPStringFormat.Create;
        try
          if ACenterHoriz then
            StrFmt.SetAlignment(StringAlignmentCenter)
          else
            StrFmt.SetAlignment(StringAlignmentNear);
          StrFmt.SetLineAlignment(StringAlignmentNear);
          StrFmt.SetTrimming(StringTrimmingEllipsisCharacter);

          Brush := TGPSolidBrush.Create(ColorToGDIP(Font.Color, AlphaByte));
          try
            AGraphics.DrawString(FCaption, -1, GdipFont, CapRect, StrFmt, Brush);
          finally
            Brush.Free;
          end;
        finally
          StrFmt.Free;
        end;
      finally
        GdipFont.Free;
      end;
    finally
      Family.Free;
    end;

    CurY := CurY + ACaptionSize.Height + DESC_LINE_GAP;
  end;

  if FDescription <> '' then
  begin
    DescRect := MakeRect(
      ATextArea.X,
      CurY,
      ATextArea.Width,
      Max(1.0, (ATextArea.Y + ATextArea.Height) - CurY + 2.0)
    );
    Family := CreateFontFamilySafe(FDescriptionFont.Name);
    try
      GdipFont := TGPFont.Create(
        Family,
        FDescriptionFont.Size,
        GetGDIPlusFontStyle(FDescriptionFont.Style),
        UnitPoint
      );
      try
        StrFmt := TGPStringFormat.Create;
        try
          if ACenterHoriz then
            StrFmt.SetAlignment(StringAlignmentCenter)
          else
            StrFmt.SetAlignment(StringAlignmentNear);
          StrFmt.SetLineAlignment(StringAlignmentNear);
          StrFmt.SetTrimming(StringTrimmingEllipsisWord);

          Brush := TGPSolidBrush.Create(ColorToGDIP(FDescriptionFont.Color, AlphaByte));
          try
            AGraphics.DrawString(FDescription, -1, GdipFont, DescRect, StrFmt, Brush);
          finally
            Brush.Free;
          end;
        finally
          StrFmt.Free;
        end;
      finally
        GdipFont.Free;
      end;
    finally
      Family.Free;
    end;
  end;
end;

procedure TFluiSwitch.Paint;
var
  Graphics: TGPGraphics;
  TrackW, TrackH: Single;
  ClientW, ClientH: Single;
  TrackRect: TGPRectF;
  InnerRect: TGPRectF;
  TextArea: TGPRectF;
  HasText: Boolean;
  AvailTextW: Single;
  CaptionSize, DescSize: TGPSizeF;
  TotalTextH, TotalTextW: Single;
  BlockTop: Single;
  Opacity: Single;
  AlphaByte: Byte;
  EffTrackOff, EffTrackOn: TColor;
  TrackPath: TGPGraphicsPath;
  InnerPath: TGPGraphicsPath;
  TrackBrush: TGPSolidBrush;
  TrackPen: TGPPen;
  BaseThumbDiam: Single;
  CenterTextHoriz: Boolean;
begin
  // Paint solid background first (DoubleBuffered + csOpaque = zero flicker)
  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := Color;
  Canvas.FillRect(ClientRect);

  ClientW := ClientWidth;
  ClientH := ClientHeight;
  if (ClientW <= 0.0) or (ClientH <= 0.0) then
    Exit;

  GetEffectiveTrackSize(TrackW, TrackH);
  if Enabled then
    Opacity := 1.0
  else
    Opacity := 0.50;
  AlphaByte := ClampByte(Round(255.0 * Opacity));

  Graphics := TGPGraphics.Create(Canvas.Handle);
  try
    Graphics.SetSmoothingMode(SmoothingModeAntiAlias);
    Graphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
    Graphics.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    HasText := (FCaption <> '') or (FDescription <> '');
    CenterTextHoriz := FLabelPosition in [slpTop, slpBottom];

    // Calculate layout for TrackRect and TextArea
    TextArea := MakeRect(0.0, 0.0, 0.0, 0.0);
    CaptionSize.Width := 0.0;
    CaptionSize.Height := 0.0;
    DescSize.Width := 0.0;
    DescSize.Height := 0.0;

    if not HasText then
    begin
      TrackRect := MakeRect(
        (ClientW - TrackW) * 0.5,
        (ClientH - TrackH) * 0.5,
        TrackW,
        TrackH
      );
    end
    else
    begin
      case FLabelPosition of
        slpRight:
          begin
            AvailTextW := Max(8.0, ClientW - (FOCUS_RING_PAD * 2.0) - TrackW - FLabelSpacing);
            MeasureTextBlock(Graphics, AvailTextW, CaptionSize, DescSize);
            TotalTextH := CaptionSize.Height + DescSize.Height;
            if (FCaption <> '') and (FDescription <> '') then
              TotalTextH := TotalTextH + DESC_LINE_GAP;

            BlockTop := Max(FOCUS_RING_PAD, (ClientH - TotalTextH) * 0.5);
            if FDescription <> '' then
              TrackRect := MakeRect(
                FOCUS_RING_PAD,
                Max(FOCUS_RING_PAD, BlockTop + (CaptionSize.Height - TrackH) * 0.5),
                TrackW,
                TrackH
              )
            else
              TrackRect := MakeRect(
                FOCUS_RING_PAD,
                (ClientH - TrackH) * 0.5,
                TrackW,
                TrackH
              );

            TextArea := MakeRect(
              TrackRect.X + TrackW + FLabelSpacing,
              BlockTop,
              AvailTextW,
              TotalTextH
            );
          end;

        slpLeft:
          begin
            AvailTextW := Max(8.0, ClientW - (FOCUS_RING_PAD * 2.0) - TrackW - FLabelSpacing);
            MeasureTextBlock(Graphics, AvailTextW, CaptionSize, DescSize);
            TotalTextW := Min(AvailTextW, Max(CaptionSize.Width, DescSize.Width));
            TotalTextH := CaptionSize.Height + DescSize.Height;
            if (FCaption <> '') and (FDescription <> '') then
              TotalTextH := TotalTextH + DESC_LINE_GAP;

            BlockTop := Max(FOCUS_RING_PAD, (ClientH - TotalTextH) * 0.5);
            TextArea := MakeRect(
              FOCUS_RING_PAD,
              BlockTop,
              TotalTextW,
              TotalTextH
            );

            if FDescription <> '' then
              TrackRect := MakeRect(
                Min(ClientW - FOCUS_RING_PAD - TrackW, TextArea.X + TotalTextW + FLabelSpacing),
                Max(FOCUS_RING_PAD, BlockTop + (CaptionSize.Height - TrackH) * 0.5),
                TrackW,
                TrackH
              )
            else
              TrackRect := MakeRect(
                Min(ClientW - FOCUS_RING_PAD - TrackW, TextArea.X + TotalTextW + FLabelSpacing),
                (ClientH - TrackH) * 0.5,
                TrackW,
                TrackH
              );
          end;

        slpLeftFullWidth:
          begin
            AvailTextW := Max(8.0, ClientW - (FOCUS_RING_PAD * 2.0) - TrackW - FLabelSpacing);
            MeasureTextBlock(Graphics, AvailTextW, CaptionSize, DescSize);
            TotalTextH := CaptionSize.Height + DescSize.Height;
            if (FCaption <> '') and (FDescription <> '') then
              TotalTextH := TotalTextH + DESC_LINE_GAP;

            BlockTop := Max(FOCUS_RING_PAD, (ClientH - TotalTextH) * 0.5);
            TextArea := MakeRect(
              FOCUS_RING_PAD,
              BlockTop,
              AvailTextW,
              TotalTextH
            );

            TrackRect := MakeRect(
              ClientW - FOCUS_RING_PAD - TrackW,
              (ClientH - TrackH) * 0.5,
              TrackW,
              TrackH
            );
          end;

        slpTop:
          begin
            AvailTextW := Max(8.0, ClientW - (FOCUS_RING_PAD * 2.0));
            MeasureTextBlock(Graphics, AvailTextW, CaptionSize, DescSize);
            TotalTextH := CaptionSize.Height + DescSize.Height;
            if (FCaption <> '') and (FDescription <> '') then
              TotalTextH := TotalTextH + DESC_LINE_GAP;

            BlockTop := Max(
              FOCUS_RING_PAD,
              (ClientH - (TotalTextH + FLabelSpacing + TrackH)) * 0.5
            );
            TextArea := MakeRect(FOCUS_RING_PAD, BlockTop, AvailTextW, TotalTextH);
            TrackRect := MakeRect(
              (ClientW - TrackW) * 0.5,
              BlockTop + TotalTextH + FLabelSpacing,
              TrackW,
              TrackH
            );
          end;

        slpBottom:
          begin
            AvailTextW := Max(8.0, ClientW - (FOCUS_RING_PAD * 2.0));
            MeasureTextBlock(Graphics, AvailTextW, CaptionSize, DescSize);
            TotalTextH := CaptionSize.Height + DescSize.Height;
            if (FCaption <> '') and (FDescription <> '') then
              TotalTextH := TotalTextH + DESC_LINE_GAP;

            BlockTop := Max(
              FOCUS_RING_PAD,
              (ClientH - (TrackH + FLabelSpacing + TotalTextH)) * 0.5
            );
            TrackRect := MakeRect(
              (ClientW - TrackW) * 0.5,
              BlockTop,
              TrackW,
              TrackH
            );
            TextArea := MakeRect(
              FOCUS_RING_PAD,
              BlockTop + TrackH + FLabelSpacing,
              AvailTextW,
              TotalTextH
            );
          end;
      end;
    end;

    // 1. Crisp 2px outer focus halo (when focused via keyboard)
    if Focused and FKeyboardFocused and Enabled then
      DrawFocusRing(Graphics, TrackRect, Opacity);

    // 2. Track fill & subtle inner border
    EffTrackOff := FTrackColorOff;
    EffTrackOn := FTrackColorOn;
    if FHovered and Enabled and (not FReadOnly) then
    begin
      EffTrackOff := AdjustBrightness(EffTrackOff, -10);
      EffTrackOn := AdjustBrightness(EffTrackOn, -12);
    end;

    TrackPath := CreatePillPath(TrackRect);
    try
      if FStyle = swOutline then
      begin
        // Hollow track with very subtle accent tint when checked
        if FProgress > 0.01 then
        begin
          TrackBrush := TGPSolidBrush.Create(
            ColorToGDIP(EffTrackOn, ClampByte(Round(22.0 * FProgress * Opacity)))
          );
          try
            Graphics.FillPath(TrackBrush, TrackPath);
          finally
            TrackBrush.Free;
          end;
        end;

        InnerRect := MakeRect(
          TrackRect.X + 0.85,
          TrackRect.Y + 0.85,
          TrackRect.Width - 1.7,
          TrackRect.Height - 1.7
        );
        InnerPath := CreatePillPath(InnerRect);
        try
          TrackPen := TGPPen.Create(
            LerpColor(FTrackBorderColorOff, EffTrackOn, FProgress, AlphaByte),
            1.7
          );
          try
            Graphics.DrawPath(TrackPen, InnerPath);
          finally
            TrackPen.Free;
          end;
        finally
          InnerPath.Free;
        end;
      end
      else
      begin
        // Solid IntentUI pill track with smoothly interpolated RGB
        TrackBrush := TGPSolidBrush.Create(
          LerpColor(EffTrackOff, EffTrackOn, FProgress, AlphaByte)
        );
        try
          Graphics.FillPath(TrackBrush, TrackPath);
        finally
          TrackBrush.Free;
        end;

        // Subtle inner border (IntentUI inset-ring polish)
        InnerRect := MakeRect(
          TrackRect.X + 0.5,
          TrackRect.Y + 0.5,
          TrackRect.Width - 1.0,
          TrackRect.Height - 1.0
        );
        InnerPath := CreatePillPath(InnerRect);
        try
          TrackPen := TGPPen.Create(
            LerpColor(
              FTrackBorderColorOff,
              FTrackBorderColorOn,
              FProgress,
              ClampByte(Round(150.0 * Opacity))
            ),
            1.0
          );
          try
            Graphics.DrawPath(TrackPen, InnerPath);
          finally
            TrackPen.Free;
          end;
        finally
          InnerPath.Free;
        end;
      end;
    finally
      TrackPath.Free;
    end;

    // 3. Optional track interior icons or text
    if FStyle = swWithIcons then
      DrawTrackIcons(Graphics, TrackRect, Opacity)
    else if FStyle = swWithText then
    begin
      BaseThumbDiam := Max(6.0, TrackRect.Height - (FThumbMargin * 2.0));
      DrawTrackText(Graphics, TrackRect, BaseThumbDiam, FThumbMargin, Opacity);
    end;

    // 4. Floating circular thumb with soft drop shadow & press elongation
    DrawThumb(Graphics, TrackRect, Opacity);

    // 5. SwitchField Label & Description
    if HasText then
      DrawTextBlock(Graphics, TextArea, CaptionSize, CenterTextHoriz, Opacity);
  finally
    Graphics.Free;
  end;
end;

procedure TFluiSwitch.Resize;
begin
  inherited Resize;
  Invalidate;
end;

procedure TFluiSwitch.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button = mbLeft) and Enabled then
  begin
    FInMouseDown := True;
    try
      if CanFocus then
      begin
        FKeyboardFocused := False;
        SetFocus;
      end;
    finally
      FInMouseDown := False;
    end;

    if not FReadOnly then
    begin
      FMouseDownCaptured := True;
      FPressed := True;
      StartPressAnimation;
    end;
  end;
end;

procedure TFluiSwitch.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  Inside: Boolean;
begin
  inherited MouseMove(Shift, X, Y);
  if FMouseDownCaptured and Enabled and (not FReadOnly) then
  begin
    Inside := PtInRect(ClientRect, Point(X, Y));
    if FPressed <> Inside then
    begin
      FPressed := Inside;
      StartPressAnimation;
    end;
  end;
end;

procedure TFluiSwitch.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  ShouldToggle: Boolean;
begin
  inherited MouseUp(Button, Shift, X, Y);
  if (Button = mbLeft) and FMouseDownCaptured then
  begin
    FMouseDownCaptured := False;
    ShouldToggle := PtInRect(ClientRect, Point(X, Y)) and Enabled and (not FReadOnly);
    FPressed := False;
    StartPressAnimation;

    if ShouldToggle then
      TryToggle;
  end;
end;

procedure TFluiSwitch.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if not Enabled then
    Exit;

  if not FKeyboardFocused then
  begin
    FKeyboardFocused := True;
    Invalidate;
  end;

  if Key = VK_SPACE then
  begin
    Key := 0;
    if (not FReadOnly) and (not FSpacePressed) then
    begin
      FSpacePressed := True;
      FPressed := True;
      StartPressAnimation;
    end;
  end
  else if Key = VK_RETURN then
  begin
    Key := 0;
    if not FReadOnly then
      TryToggle;
  end;
end;

procedure TFluiSwitch.KeyUp(var Key: Word; Shift: TShiftState);
begin
  inherited KeyUp(Key, Shift);
  if Key = VK_SPACE then
  begin
    Key := 0;
    if FSpacePressed then
    begin
      FSpacePressed := False;
      FPressed := False;
      StartPressAnimation;
      if Enabled and (not FReadOnly) then
        TryToggle;
    end;
  end;
end;

procedure TFluiSwitch.DoEnter;
begin
  inherited DoEnter;
  if not FInMouseDown then
    FKeyboardFocused := True;
  Invalidate;
end;

procedure TFluiSwitch.DoExit;
begin
  inherited DoExit;
  FKeyboardFocused := False;
  if FSpacePressed then
  begin
    FSpacePressed := False;
    FPressed := False;
    StartPressAnimation;
  end;
  Invalidate;
end;

procedure TFluiSwitch.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FHovered := True;
  Invalidate;
end;

procedure TFluiSwitch.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FHovered := False;
  Invalidate;
end;

procedure TFluiSwitch.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if not Enabled then
  begin
    FHovered := False;
    FPressed := False;
    FMouseDownCaptured := False;
    FSpacePressed := False;
    FPressProgress := 0.0;
  end;
  Invalidate;
end;

procedure TFluiSwitch.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiSwitch.CMTextChanged(var Message: TMessage);
begin
  inherited;
  FCaption := Text;
  Invalidate;
end;

procedure TFluiSwitch.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_WANTCHARS;
end;

procedure TFluiSwitch.WMSetCursor(var Message: TWMSetCursor);
begin
  if (not (csDesigning in ComponentState)) and (Message.HitTest = HTCLIENT) and
     (FReadOnly or (not Enabled)) then
  begin
    Winapi.Windows.SetCursor(Winapi.Windows.LoadCursor(0, IDC_ARROW));
    Message.Result := 1;
    Exit;
  end;
  inherited;
end;

procedure TFluiSwitch.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiSwitch]);
end;

end.
