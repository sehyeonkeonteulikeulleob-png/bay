param([int]$Bay = 1, [switch]$TestOnce, [switch]$NoBoot)

# ==================== 기본 설정 ====================
# ※ 실제 운영 값은 온라인 'settings.ps1' 에서 바꿉니다 (모든 타석 PC에 자동 적용).
#   이 파일의 값은 settings.ps1 에 없는 항목만 쓰이는 기본값입니다.
# Apps Script 웹앱 주소 — config.js 의 API_URL 과 똑같이
$API_URL    = 'https://script.google.com/macros/s/AKfycbwFIWO6BAUXB_P3OhdkaXE1NofND7MKyBG-x_T4Q8h3bXh17KEtUqduj3rgbVFqksnn/exec'

# 체크인 전 화면 잠금
$LOCK_SCREEN       = $true   # 체크인 전에는 화면 전체를 "체크인 후 이용해 주세요"로 덮음 ($false 면 예전처럼 작은 창만)
$LOCK_WHEN_OFFLINE = $false  # 인터넷이 끊겼을 때도 잠글지 ($false = 끊기면 잠금을 풀어 영업이 멈추지 않게)
$STAFF_PIN         = '0000'  # 직원 비밀번호 — 잠금 화면 오른쪽 아래 [직원] 또는 타이머 닫기 때 사용. 꼭 바꾸세요
$STAFF_UNLOCK_MIN  = 30      # 직원이 잠금을 풀면 몇 분 동안 풀어 둘지
$LOCK_SNOW         = $true   # 잠금 화면에 눈 내리는 효과 (PC가 버벅이면 $false)
$LOCK_THEME        = 'christmas'   # 잠금 화면 테마: 'christmas' / 'newyear'
$NY_YEAR           = '2027 정미년'
$NY_GREETING       = '새해 복 많이 받으세요'   # '복' 글자는 붉게 크게
$NY_SUB            = '원하시는 모든 일 이루시고 건강한 한 해 되시길 바랍니다'
$SANTA_SEC         = 45      # 산타 썰매가 몇 초마다 한 번 하늘을 지나갈지 (0 = 산타 끔)

# 작은 타이머 창 (체크인 후)
$POSITION   = 'top-right'    # 처음 뜨는 위치: top-left / top-center / top-right
$MARGIN     = 12             # 화면 옆 가장자리에서 띄우는 간격 (픽셀)
$MARGIN_TOP = 60             # 화면 위에서 띄우는 간격 (픽셀) — 골프 프로그램 상단 버튼을 안 가리게
$SCALE      = 1.0            # 크기 배율: 1.0 = 가로 250픽셀, 1.5 = 1.5배
$OPACITY    = 1.0            # 투명도: 1.0 = 불투명, 0.7 = 꽤 비침
$REMEMBER   = $true          # 마우스로 옮긴 자리를 기억해서 다음에도 거기에 띄움

# 골프 프로그램 버튼 자동 클릭 — 처음 한 번 직원이 [자동 … 위치 설정]으로 버튼 자리를 알려 줘야 동작
$AUTO_START = $true          # 체크인되면 시작 버튼들 자동 클릭 (예: Normal Rounding → OK → OK)
$AUTO_END   = $true          # 시간이 끝나면 종료 버튼들 자동 클릭 (예: 나가기 → 확인 → 첫 화면)
$AUTO_BOOT  = $true          # 타이머가 켜질 때 한 번, 골프 프로그램 첫 화면의 버튼(예: Skip) 자동 클릭
$BOOT_CHECK_COLOR = $true    # 처음 켜기 버튼 색 확인 ($false = 색 확인 없이 정해진 시간에 누름 — 영상 위의 Skip 은 색이 계속 바뀌어서)
$BOOT_DELAY = 30             # (색 확인 안 할 때) 타이머가 켜지고 몇 초 뒤에 누를지 — 골프 프로그램이 Skip 화면까지 뜨는 시간에 맞추기
$BOOT_WAIT  = 180            # (색 확인 할 때) 그 버튼이 나타나기를 최대 몇 초 기다릴지
$BOOT_SETTLE = 1.0           # (색 확인 할 때) Skip 이 보인 뒤 이 시간(초) 동안 계속 떠 있으면 누름 — 막 뜬 순간 눌러서 씹히는 것 방지
$AUTO_MAX   = 8              # 한 번에 기록할 수 있는 버튼 수
$AUTO_RETRY = 3              # 한 버튼을 최대 몇 번까지 다시 누를지 (눌렀는데 화면이 그대로면 다시 누름)
$AUTO_RECHECK = 1.2          # 누른 뒤 화면이 그대로면 이 시간(초) 뒤에 다시 누름 — 다음 버튼이 먼저 뜨면 기다리지 않고 바로 넘어감
$AUTO_SETTLE = 0.25          # 시작·종료 버튼: 버튼이 보인 뒤 이 시간(초) 있다가 누름 (막 뜬 순간 씹힘 방지)
$AUTO_WAIT  = 0.8            # 버튼 사이 기다리는 시간 (초) — 화면이 늦게 바뀌면 늘리기
$AUTO_TOL   = 60               # 버튼 색 비교 허용치 — 화면이 맞는데 안 눌리면 늘리기
$START_DELAY = 0.7            # 체크인을 알아챈 뒤 첫 버튼을 누르기까지 기다리는 시간 (초)
$CLICK_MODE = 1               # 누르는 방식: 1 = 실제 마우스와 같은 방식(SendInput), 2 = 예전 방식 — 안 되면 바꿔 보기
$AUTO_CHECK_COLOR = $true    # 버튼 색을 확인하고 누를지 ($false 면 색 확인 없이 기록한 자리를 순서대로 누름)
$HIDE_CURSOR = 'auto'         # 마우스 커서: 'auto' = 자동 클릭하는 동안만 숨김 / 'always' = 항상 숨김(터치 전용) / 'never' = 안 숨김
$AUTO_LOG   = $true          # 자동 클릭 기록을 '자동클릭_로그.txt' 에 남김 (안 눌릴 때 원인 확인용)

$VOICE      = $true          # 종료 예고·종료 음성 안내 ($false 로 끄기 / 한국어 음성이 없는 PC에서는 자동으로 꺼짐)
$POLL_SEC   = 10             # 서버 확인 주기 (초)
$TXT_END    = '타석이용 종료하기'   # 이용 중 타이머의 종료 버튼 글자
$UPDATE_MIN = 5              # 몇 분마다 온라인에 새 버전·설정이 있는지 확인할지
# =====================================================================

# 온라인 공용 설정(settings.ps1) → 이 PC만의 설정(로컬설정.ps1) 순서로 덮어씀
foreach ($cfg in @('settings.ps1', '로컬설정.ps1')) {
  $cp = Join-Path $PSScriptRoot $cfg
  if (Test-Path $cp) { try { . $cp } catch {} }
}
$UPDATE_BASE = ''
try {
  $uf = Join-Path $PSScriptRoot '업데이트주소.txt'
  if (Test-Path $uf) { $u = @(Get-Content $uf -Encoding UTF8 | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') })
    if ($u.Count) { $UPDATE_BASE = $u[0].Trim().TrimEnd('/') + '/' } }
} catch {}
$script:exitCode = 0

$ErrorActionPreference = 'Stop'

# ---------- 공통 함수 ----------
function Format-MMSS([int]$sec) { '{0:00}:{1:00}' -f [math]::Floor($sec / 60), ($sec % 60) }
function Format-Dur([int]$sec) {
  $m = [math]::Floor($sec / 60); $s = $sec % 60
  if ($m -eq 0) { return "${s}초" }
  if ($s -eq 0) { return "${m}분" }
  return "${m}분 ${s}초"
}
function Get-BayWord([int]$n) { $w = @('', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구', '십'); if ($n -ge 1 -and $n -le 10) { $w[$n] } else { "$n" } }

# 서버 응답(st)과 받은 시각(atUtc)으로 지금 이 타석의 상태를 계산
function Get-BayView($st, [DateTime]$atUtc, [int]$bay, [DateTime]$nowUtc) {
  $b = $null
  foreach ($x in $st.bays) { if ([int]$x.no -eq $bay) { $b = $x } }
  if ($null -eq $b) { return @{ mode = 'none' } }
  if ($b.status -eq 'busy') {
    $srvNow = [double]$st.now + ($nowUtc - $atUtc).TotalMilliseconds
    $playAt = if ($b.playAt) { [double]$b.playAt } else { [double]$b.startAt }
    $total = [int][math]::Max(1, [math]::Round(([double]$b.endAt - $playAt) / 1000))
    $r = [int][math]::Min($total, [math]::Max(0, [math]::Round(([double]$b.endAt - $srvNow) / 1000)))
    $prep = [int][math]::Max(0, [math]::Ceiling(($playAt - $srvNow) / 1000))   # 입장 준비 남은 초
    return @{ mode = 'busy'; remain = $r; prep = $prep; warn = ($r -le [int]$st.warnSec); warnSec = [int]$st.warnSec; key = "$($b.endAt)" }
  }
  if ($b.status -eq 'held') { return @{ mode = 'held' } }
  return @{ mode = 'free' }
}

# ---------- 서버 통신: 화면이 멈추지 않도록 뒤에서 따로 돌림 ----------
$shared = [hashtable]::Synchronized(@{ json = $null; at = $null; err = $null; post = $null; stop = $false; update = $null })
$worker = [PowerShell]::Create()
$null = $worker.AddScript({
  param($shared, $url, $pollSec, $updBase, $dir, $updMin)
  try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}
  $nextUpd = [DateTime]::UtcNow.AddMinutes([math]::Max(1, $updMin))
  while (-not $shared.stop) {
    # 온라인에 새 버전·설정이 올라왔는지 확인 (바뀐 게 있으면 $shared.update 에 표시 → 화면 쪽에서 쉬는 때 다시 시작)
    if ($updBase -and -not $shared.update -and [DateTime]::UtcNow -gt $nextUpd) {
      $nextUpd = [DateTime]::UtcNow.AddMinutes([math]::Max(1, $updMin))
      $hold = ''; $hf = Join-Path $dir '업데이트_보류.txt'
      if (Test-Path $hf) { $hold = ([IO.File]::ReadAllText($hf)).Trim() }
      foreach ($n in @('bay_timer.ps1', 'settings.ps1', 'auto_start.txt', 'auto_end.txt', 'auto_boot.txt')) {
        try {
          $rq = [Net.HttpWebRequest]::Create($updBase + $n + '?t=' + [DateTime]::UtcNow.Ticks); $rq.Timeout = 15000; $rq.ReadWriteTimeout = 15000
          $rs = $rq.GetResponse(); $ms = New-Object IO.MemoryStream; $rs.GetResponseStream().CopyTo($ms); $rs.Close()
          $b = $ms.ToArray()
          if (-not ($b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF)) { $b = [byte[]]([byte[]](0xEF, 0xBB, 0xBF) + $b) }
          $txt = [Text.Encoding]::UTF8.GetString($b)
          if ($n -eq 'bay_timer.ps1' -and -not $txt.Contains('# BAY_TIMER_END')) { continue }
          $h = [BitConverter]::ToString([Security.Cryptography.SHA1]::Create().ComputeHash($b))
          if ($n -eq 'bay_timer.ps1' -and $h -eq $hold) { continue }
          $lp = Join-Path $dir $n
          $old = if (Test-Path $lp) { [BitConverter]::ToString([Security.Cryptography.SHA1]::Create().ComputeHash([IO.File]::ReadAllBytes($lp))) } else { '' }
          if ($h -ne $old) { $shared.update = $n; break }
        } catch {}
      }
    }
    try {
      $wc = New-Object System.Net.WebClient
      $wc.Encoding = [System.Text.Encoding]::UTF8
      if ($shared.post) {
        $body = $shared.post; $shared.post = $null
        $wc.Headers['Content-Type'] = 'text/plain;charset=utf-8'
        $null = $wc.UploadString($url, $body)
      }
      $t = $wc.DownloadString($url + '?action=status')
      if ($t -and $t.TrimStart().StartsWith('{')) { $shared.json = $t; $shared.at = [DateTime]::UtcNow; $shared.err = $null }
      else { $shared.err = '응답 오류' }
      $wc.Dispose()
    } catch { $shared.err = $_.Exception.Message }
    for ($i = 0; $i -lt ($pollSec * 4) -and -not $shared.post -and -not $shared.stop; $i++) { Start-Sleep -Milliseconds 250 }
  }
}).AddArgument($shared).AddArgument($API_URL).AddArgument($POLL_SEC).AddArgument($UPDATE_BASE).AddArgument($PSScriptRoot).AddArgument($UPDATE_MIN)
$null = $worker.BeginInvoke()

# ---------- (점검용) 화면 없이 한 번만 읽고 끝 ----------
if ($TestOnce) {
  for ($i = 0; $i -lt 60 -and -not $shared.json -and -not $shared.err; $i++) { Start-Sleep -Milliseconds 250 }
  $shared.stop = $true
  if ($shared.err) { "ERR $($shared.err)"; exit 1 }
  $v = Get-BayView ($shared.json | ConvertFrom-Json) $shared.at $Bay ([DateTime]::UtcNow)
  "mode=$($v.mode) remain=$($v.remain) prep=$($v.prep) warn=$($v.warn)"
  exit 0
}

# ---------- 화면 (항상 위, 테두리 없는 창) ----------
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Windows.Forms, System.Drawing -TypeDefinition @"
using System;
using System.Windows.Forms;
using System.Runtime.InteropServices;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
// 체크인 전 잠금 화면 (겨울 테마): 밤하늘 + 눈 + 산타 썰매 비행 + 반짝이는 크리스마스 트리 + 체크인 안내
public class BayLockPanel : Panel {
  public string Brand = "SEHYEON CC  ·  스크린 연습 타석";
  public string Title = "", Message = "", Sub = "", Theme = "free";
  public int SantaSec = 45;         // 산타가 몇 초마다 한 번 지나갈지 (0 = 끔)
  public bool Snow = true;
  public long Ms = 0;               // 애니메이션 시계 (50ms 마다 증가)

  Timer anim; Random rnd = new Random(7);
  const int N = 160;
  float[] fx = new float[N], fy = new float[N], fs = new float[N], fv = new float[N], fa = new float[N];
  Bitmap bg; string bgKey = "";
  // 산타 뒤 반짝이 꼬리
  const int SP = 90;
  float[] sx = new float[SP], sy = new float[SP], sl = new float[SP]; int spNext = 0;

  public BayLockPanel() {
    SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.UserPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
    for (int i = 0; i < N; i++) Reset(i, true);
    anim = new Timer(); anim.Interval = 50;
    anim.Tick += delegate { if (Visible) { Step(); Invalidate(); } };
    anim.Start();
  }

  void Reset(int i, bool anywhere) {
    fx[i] = (float)rnd.NextDouble(); fy[i] = anywhere ? (float)rnd.NextDouble() : -0.03f;
    double d = rnd.NextDouble();
    fs[i] = (float)(2 + d * 7); fv[i] = (float)(0.0008 + d * 0.0026); fa[i] = (float)(90 + d * 150);
  }
  public void Step() {
    Ms += 50;
    int fr = (int)(Ms / 50);
    for (int i = 0; i < N; i++) {
      fy[i] += fv[i];
      fx[i] += (float)Math.Sin((fr + i * 37) * 0.03) * 0.00045f;
      if (fy[i] > 1.03f) Reset(i, false);
    }
    for (int i = 0; i < SP; i++) if (sl[i] > 0) { sl[i] -= 0.035f; sy[i] += 0.6f; }
    float x, y, a; if (SantaAt(out x, out y, out a)) {          // 썰매 뒤에서 반짝이 생성
      for (int k = 0; k < 2; k++) {
        sx[spNext] = x - 5 + (float)rnd.NextDouble() * 10; sy[spNext] = y + 30 + (float)rnd.NextDouble() * 14;
        sl[spNext] = 1f; spNext = (spNext + 1) % SP;
      }
    }
  }

  // 산타 위치 (1080 기준 좌표). 지나가는 중이면 true
  const double FLY = 15000;
  bool SantaAt(out float x, out float y, out float ang) {
    x = y = ang = 0;
    if (SantaSec <= 0 || Width < 10 || Season == "newyear") return false;
    double period = Math.Max(FLY + 2000, SantaSec * 1000.0);
    double t = (Ms - 4000) % period;                  // 켜고 4초 뒤 첫 비행
    if (Ms < 4000 || t > FLY) return false;
    double u = t / FLY;
    float s = Height / 1080f, Wn = Width / s;
    x = (float)(-500 + (Wn + 700) * u);
    y = (float)(185 - 35 * u + 18 * Math.Sin(u * Math.PI * 4));
    ang = (float)(-3 + 4 * Math.Cos(u * Math.PI * 4));
    return true;
  }

  void Palette(out Color top, out Color bot, out Color accent) {
    if (Theme == "held") { top = Color.FromArgb(16, 32, 62); bot = Color.FromArgb(30, 64, 104); accent = Color.FromArgb(150, 200, 255); }
    else if (Theme == "none") { top = Color.FromArgb(34, 34, 38); bot = Color.FromArgb(58, 56, 51); accent = Color.FromArgb(200, 196, 186); }
    else { top = Color.FromArgb(9, 24, 46); bot = Color.FromArgb(14, 59, 36); accent = Color.FromArgb(230, 200, 119); }
  }
  static GraphicsPath Round(RectangleF r, float rad) {
    GraphicsPath p = new GraphicsPath(); float d = Math.Max(1f, rad * 2);
    p.AddArc(r.X, r.Y, d, d, 180, 90); p.AddArc(r.Right - d, r.Y, d, d, 270, 90);
    p.AddArc(r.Right - d, r.Bottom - d, d, d, 0, 90); p.AddArc(r.X, r.Bottom - d, d, d, 90, 90); p.CloseFigure();
    return p;
  }
  static Font F(float px, bool bold) { return new Font("Malgun Gothic", Math.Max(6f, px), bold ? FontStyle.Bold : FontStyle.Regular, GraphicsUnit.Pixel); }
  static Color A(Color c, float k) { return Color.FromArgb(Math.Max(0, Math.Min(255, (int)(c.A * k))), c.R, c.G, c.B); }

  void BuildBg(int W, int H) {
    string key = W + "x" + H + Theme;
    if (bg != null && bgKey == key) return;
    if (bg != null) bg.Dispose();
    bg = new Bitmap(Math.Max(1, W), Math.Max(1, H)); bgKey = key;
    using (Graphics g = Graphics.FromImage(bg)) {
      g.SmoothingMode = SmoothingMode.AntiAlias; float s = H / 1080f;
      Color top, bot, acc; Palette(out top, out bot, out acc);
      using (LinearGradientBrush b = new LinearGradientBrush(new Rectangle(0, 0, W, H), top, bot, 90f)) g.FillRectangle(b, 0, 0, W, H);
      Random r2 = new Random(3);                                           // 멀리 있는 별
      for (int i = 0; i < 70; i++) using (SolidBrush b = new SolidBrush(Color.FromArgb(40 + r2.Next(90), 255, 255, 240))) {
        float z = (1 + (float)r2.NextDouble() * 1.6f) * s; g.FillEllipse(b, (float)r2.NextDouble() * W, (float)r2.NextDouble() * H * 0.55f, z, z);
      }
      for (int k = 6; k >= 1; k--) using (SolidBrush b = new SolidBrush(Color.FromArgb(10, 255, 246, 220)))
        g.FillEllipse(b, W - 330 * s - k * 14 * s, 70 * s - k * 14 * s, 170 * s + k * 28 * s, 170 * s + k * 28 * s);
      using (SolidBrush b = new SolidBrush(Color.FromArgb(235, 250, 246, 232))) g.FillEllipse(b, W - 300 * s, 100 * s, 110 * s, 110 * s);
      using (SolidBrush b = new SolidBrush(Color.FromArgb(28, 230, 240, 255))) g.FillEllipse(b, -0.2f * W, H - 230 * s, 0.8f * W, 520 * s);
      using (SolidBrush b = new SolidBrush(Color.FromArgb(40, 235, 244, 255))) g.FillEllipse(b, 0.35f * W, H - 170 * s, 0.9f * W, 460 * s);
      using (SolidBrush b = new SolidBrush(Color.FromArgb(52, 240, 247, 255))) g.FillEllipse(b, -0.1f * W, H - 110 * s, 1.2f * W, 400 * s);
      BuildTree(g, s, W, H);
    }
  }

  // ===== 산타 썰매 (오른쪽을 향해 날아감, 원점 = 썰매 바닥 가운데) =====
  void DrawSanta(Graphics g, float s) {
    float x, y, ang; if (!SantaAt(out x, out y, out ang)) return;
    float k = s * 1.05f;
    for (int i = 0; i < SP; i++) if (sl[i] > 0) {                          // 반짝이 꼬리
      float z = (2 + 4 * sl[i]) * s;
      using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(220 * sl[i]), (i % 3 == 0) ? 255 : 255, (i % 3 == 0) ? 255 : 220, (i % 3 == 0) ? 255 : 130)))
        g.FillEllipse(b, sx[i] * s - z / 2, sy[i] * s - z / 2, z, z);
    }
    GraphicsState st = g.Save();
    g.TranslateTransform(x * s, y * s); g.RotateTransform(ang); g.ScaleTransform(k, k);
    double ph = Ms / 1000.0 * 9;
    Color fur = Color.FromArgb(150, 98, 56), furD = Color.FromArgb(112, 70, 38), ant = Color.FromArgb(222, 196, 150);
    using (Pen rein = new Pen(Color.FromArgb(230, 200, 119), 2.2f)) {        // 고삐
      g.DrawBezier(rein, 62, -38, 120, -20, 150, -40, 188, -40);
      g.DrawBezier(rein, 205, -40, 240, -30, 260, -42, 300, -44);
    }
    DrawDeer(g, 170, ph, fur, furD, ant, false);
    DrawDeer(g, 290, ph + 1.3, fur, furD, ant, true);
    // 선물 자루
    using (SolidBrush b = new SolidBrush(Color.FromArgb(150, 110, 70))) g.FillEllipse(b, -62, -78, 52, 56);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(60, 150, 90))) g.FillRectangle(b, -40, -86, 18, 16);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(200, 60, 70))) g.FillRectangle(b, -24, -80, 16, 14);
    // 산타
    using (SolidBrush b = new SolidBrush(Color.FromArgb(205, 32, 44))) { g.FillEllipse(b, -8, -82, 46, 50); }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(240, 200, 170))) g.FillEllipse(b, 6, -104, 22, 22);
    using (SolidBrush b = new SolidBrush(Color.White)) { g.FillEllipse(b, 4, -92, 28, 24); g.FillRectangle(b, 2, -104, 30, 6); }
    PointF[] hat = { new PointF(2, -101), new PointF(32, -101), new PointF(10, -128), new PointF(-6, -116) };
    using (SolidBrush b = new SolidBrush(Color.FromArgb(205, 32, 44))) g.FillPolygon(b, hat);
    using (SolidBrush b = new SolidBrush(Color.White)) { g.FillEllipse(b, -12, -122, 11, 11); g.FillRectangle(b, 0, -104, 34, 6); }
    using (Pen p = new Pen(Color.FromArgb(205, 32, 44), 8f)) { p.StartCap = LineCap.Round; p.EndCap = LineCap.Round; g.DrawLine(p, 30, -66, 56, -46); }   // 고삐 잡은 팔
    using (SolidBrush b = new SolidBrush(Color.FromArgb(40, 30, 30))) g.FillEllipse(b, 52, -50, 9, 9);
    // 썰매
    using (GraphicsPath sp = new GraphicsPath()) {
      sp.AddBezier(-70, -60, -78, -10, -60, -6, -30, -6);
      sp.AddLine(-30, -6, 50, -6);
      sp.AddBezier(50, -6, 72, -6, 78, -26, 66, -44);
      sp.AddLine(66, -44, 40, -44);
      sp.AddBezier(40, -44, 20, -36, 0, -36, -20, -50);
      sp.AddBezier(-20, -50, -40, -64, -54, -72, -70, -60);
      sp.CloseFigure();
      using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(-80, -75, 160, 72), Color.FromArgb(225, 40, 50), Color.FromArgb(140, 18, 28), 90f)) g.FillPath(b, sp);
      using (Pen p = new Pen(Color.FromArgb(230, 200, 119), 2.5f)) g.DrawPath(p, sp);
    }
    using (Pen p = new Pen(Color.FromArgb(230, 200, 119), 3.5f)) {           // 활주 날
      p.StartCap = LineCap.Round; p.EndCap = LineCap.Round;
      g.DrawLine(p, -40, -6, -40, 6); g.DrawLine(p, 36, -6, 36, 6);
      g.DrawLine(p, -60, 6, 70, 6);
      g.DrawArc(p, 62, -10, 22, 18, 90, -200);
    }
    g.Restore(st);
  }
  void DrawDeer(Graphics g, float cx, double ph, Color fur, Color furD, Color ant, bool lead) {
    float bob = (float)Math.Sin(ph) * 3;
    GraphicsState st = g.Save(); g.TranslateTransform(cx, -40 + bob);
    float sw = (float)Math.Sin(ph) * 22;
    using (Pen leg = new Pen(furD, 5f)) {                                     // 다리 (달리는 동작)
      leg.StartCap = LineCap.Round; leg.EndCap = LineCap.Round;
      g.DrawLine(leg, 22, 6, 44 + sw * 0.6f, 26 - Math.Abs(sw) * 0.3f);
      g.DrawLine(leg, 14, 8, 30 - sw * 0.4f, 30);
      g.DrawLine(leg, -20, 6, -42 - sw * 0.6f, 24 - Math.Abs(sw) * 0.3f);
      g.DrawLine(leg, -12, 8, -28 + sw * 0.4f, 30);
    }
    using (SolidBrush b = new SolidBrush(fur)) {
      g.FillEllipse(b, -32, -14, 66, 28);                                    // 몸
      PointF[] neck = { new PointF(18, -8), new PointF(30, -12), new PointF(46, -34), new PointF(36, -38) };
      g.FillPolygon(b, neck);
      g.FillEllipse(b, 34, -46, 28, 16);                                     // 머리
    }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(235, 225, 205))) g.FillEllipse(b, -38, -10, 10, 10);   // 꼬리
    using (Pen p = new Pen(ant, 2.6f)) {                                       // 뿔
      p.StartCap = LineCap.Round; p.EndCap = LineCap.Round;
      g.DrawLine(p, 40, -44, 30, -64); g.DrawLine(p, 34, -56, 24, -60); g.DrawLine(p, 31, -62, 34, -72);
      g.DrawLine(p, 44, -45, 42, -66); g.DrawLine(p, 43, -58, 52, -64);
    }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(30, 20, 15))) g.FillEllipse(b, 46, -42, 4, 4);
    if (lead) {                                                              // 빨간 코
      using (SolidBrush b = new SolidBrush(Color.FromArgb(70, 255, 60, 60))) g.FillEllipse(b, 52, -46, 18, 18);
      using (SolidBrush b = new SolidBrush(Color.FromArgb(255, 40, 40))) g.FillEllipse(b, 57, -41, 8, 8);
    } else using (SolidBrush b = new SolidBrush(Color.FromArgb(50, 35, 28))) g.FillEllipse(b, 58, -40, 6, 6);
    using (Pen p = new Pen(Color.FromArgb(205, 32, 44), 4f)) g.DrawLine(p, 22, -14, 30, 6);   // 마구
    g.Restore(st);
  }

  // ===== 크리스마스 트리 (몸통은 배경에 한 번만 그리고, 전구·별만 매 프레임) =====
  float tcx, tby;
  PointF[] lp = new PointF[0]; int[] lc = new int[0]; float[] lph = new float[0];
  static readonly Color[] LCOL = { Color.FromArgb(255, 72, 72), Color.FromArgb(255, 206, 84), Color.FromArgb(90, 170, 255), Color.FromArgb(110, 230, 130), Color.FromArgb(255, 244, 222) };
  static readonly float[,] TIER = { { -600, -430, 115 }, { -505, -300, 180 }, { -395, -165, 245 }, { -270, -25, 310 } };   // 층: 꼭대기y, 바닥y, 반폭 (트리 바닥=0, 1080 기준)

  void BuildTree(Graphics g, float s, int W, int H) {
    tcx = W - 0.23f * W; tby = H - 120 * s;
    Random r3 = new Random(11);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(225, 240, 247, 255))) g.FillEllipse(b, tcx - 300 * s, tby - 18 * s, 600 * s, 80 * s);   // 눈 더미
    using (SolidBrush b = new SolidBrush(Color.FromArgb(96, 62, 36))) g.FillRectangle(b, tcx - 34 * s, tby - 50 * s, 68 * s, 62 * s);             // 기둥
    for (int i = 3; i >= 0; i--) {
      float top = tby + TIER[i, 0] * s, bot = tby + TIER[i, 1] * s, hw = TIER[i, 2] * s, th = bot - top;
      using (GraphicsPath p = new GraphicsPath()) using (GraphicsPath snow = new GraphicsPath()) {
        p.AddBezier(tcx, top, tcx + hw * 0.35f, top + th * 0.45f, tcx + hw * 0.75f, bot - th * 0.15f, tcx + hw, bot);
        int sc = 5; float step = 2 * hw / sc;
        for (int k = 0; k < sc; k++) {
          float x1 = tcx + hw - k * step, x0 = x1 - step;
          p.AddBezier(x1, bot, x1 - step * 0.25f, bot + 22 * s, x0 + step * 0.25f, bot + 22 * s, x0, bot);
          snow.AddBezier(x1, bot, x1 - step * 0.25f, bot + 22 * s, x0 + step * 0.25f, bot + 22 * s, x0, bot);
        }
        p.AddBezier(tcx - hw, bot, tcx - hw * 0.75f, bot - th * 0.15f, tcx - hw * 0.35f, top + th * 0.45f, tcx, top);
        p.CloseFigure();
        using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(tcx - hw, top - 1, hw * 2, th + 24 * s), Color.FromArgb(34, 116, 70), Color.FromArgb(12, 60, 38), 90f)) g.FillPath(b, p);
        using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(tcx - hw - 1, top, hw * 2 + 2, th), Color.FromArgb(0, 0, 0, 0), Color.FromArgb(80, 0, 20, 10), 0f)) g.FillPath(b, p);   // 오른쪽 그늘
        using (Pen pen = new Pen(Color.FromArgb(215, 242, 248, 255), 9 * s)) { pen.StartCap = LineCap.Round; pen.EndCap = LineCap.Round; g.DrawPath(pen, snow); }   // 가지 끝 눈
      }
    }
    // 장식 공
    Color[] oc = { Color.FromArgb(205, 40, 50), Color.FromArgb(220, 175, 70), Color.FromArgb(200, 205, 215) };
    for (int i = 0; i < 4; i++) for (int k = 0; k < 3 + i; k++) {
      float top = tby + TIER[i, 0] * s, bot = tby + TIER[i, 1] * s, hw = TIER[i, 2] * s;
      float fy2 = 0.35f + (float)r3.NextDouble() * 0.5f, yy = top + (bot - top) * fy2, half = hw * (0.25f + 0.7f * fy2) * 0.8f;
      float xx = tcx - half + (float)r3.NextDouble() * half * 2, rr = (9 + (float)r3.NextDouble() * 5) * s;
      Color c = oc[(i + k) % 3];
      using (SolidBrush b = new SolidBrush(c)) g.FillEllipse(b, xx - rr, yy - rr, rr * 2, rr * 2);
      using (SolidBrush b = new SolidBrush(Color.FromArgb(150, 255, 255, 255))) g.FillEllipse(b, xx - rr * 0.5f, yy - rr * 0.6f, rr * 0.6f, rr * 0.5f);
    }
    // 선물 상자
    Gift(g, tcx - 165 * s, tby - 50 * s, 86 * s, 62 * s, Color.FromArgb(200, 36, 48), Color.FromArgb(240, 205, 110));
    Gift(g, tcx + 62 * s, tby - 40 * s, 74 * s, 52 * s, Color.FromArgb(40, 110, 190), Color.FromArgb(245, 245, 245));
    Gift(g, tcx + 150 * s, tby - 28 * s, 56 * s, 40 * s, Color.FromArgb(225, 175, 60), Color.FromArgb(200, 36, 48));
    // 전구 줄 (층마다 2줄, 비스듬히 늘어진 모양)
    System.Collections.Generic.List<PointF> pts = new System.Collections.Generic.List<PointF>();
    System.Collections.Generic.List<int> cols = new System.Collections.Generic.List<int>();
    int ci = 0;
    using (Pen wire = new Pen(Color.FromArgb(120, 20, 30, 20), 2 * s)) {
      for (int i = 0; i < 4; i++) {
        float top = tby + TIER[i, 0] * s, bot = tby + TIER[i, 1] * s, hw = TIER[i, 2] * s;
        float[] fr = { 0.5f, 0.86f };
        for (int w2 = 0; w2 < 2; w2++) {
          float f = fr[w2], y0 = top + (bot - top) * f, half = hw * (0.2f + 0.75f * f) * 0.88f;
          int cnt = Math.Max(4, (int)(half * 2 / (34 * s)));
          float tilt = ((i + w2) % 2 == 0 ? 1 : -1) * 14 * s;
          PointF prev = PointF.Empty;
          for (int k = 0; k <= cnt; k++) {
            float u = (float)k / cnt;
            PointF q = new PointF(tcx - half + 2 * half * u, y0 - tilt + 2 * tilt * u + 16 * s * (float)Math.Sin(u * Math.PI));
            if (k > 0) g.DrawLine(wire, prev, q);
            prev = q; pts.Add(q); cols.Add(ci++ % LCOL.Length);
          }
        }
      }
    }
    lp = pts.ToArray(); lc = cols.ToArray(); lph = new float[lp.Length];
    for (int i = 0; i < lph.Length; i++) lph[i] = (float)(r3.NextDouble() * Math.PI * 2);
  }
  static void Gift(Graphics g, float x, float y, float w, float h, Color box, Color rib) {
    using (SolidBrush b = new SolidBrush(box)) g.FillRectangle(b, x, y, w, h);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(50, 0, 0, 0))) g.FillRectangle(b, x + w * 0.6f, y, w * 0.4f, h);
    using (SolidBrush b = new SolidBrush(rib)) { g.FillRectangle(b, x + w * 0.42f, y, w * 0.16f, h); g.FillRectangle(b, x, y + h * 0.4f, w, h * 0.16f); }
    using (Pen p = new Pen(rib, Math.Max(2f, w * 0.07f))) { g.DrawEllipse(p, x + w * 0.22f, y - h * 0.32f, w * 0.28f, h * 0.32f); g.DrawEllipse(p, x + w * 0.5f, y - h * 0.32f, w * 0.28f, h * 0.32f); }
  }

  // 전구 깜빡임: 8초마다 모드 변경 (번갈아 켜졌다 꺼짐 → 반짝반짝 → 아래에서 위로 물결)
  void DrawLights(Graphics g, float s) {
    double t = Ms / 1000.0; int mode = (int)(t / 8) % 3;
    for (int i = 0; i < lp.Length; i++) {
      double v;
      if (mode == 0) v = 0.1 + 0.9 * Math.Min(1, Math.Max(0, Math.Sin(t * Math.PI / 0.7 + (i % 2) * Math.PI) * 3));
      else if (mode == 1) { double q = Math.Max(0, Math.Sin(t * 2.6 + lph[i])); v = 0.15 + 0.85 * q * q; }
      else v = 0.12 + 0.88 * Math.Min(1, Math.Max(0, Math.Sin(t * 5 + lp[i].Y / (45 * s)) * 2));
      float bv = (float)v; Color c = LCOL[lc[i]];
      float x = lp[i].X, y = lp[i].Y;
      if (bv > 0.25f) {
        float gr = 20 * s;
        using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(55 * bv), c))) g.FillEllipse(b, x - gr, y - gr, gr * 2, gr * 2);
        gr = 11 * s;
        using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(90 * bv), c))) g.FillEllipse(b, x - gr, y - gr, gr * 2, gr * 2);
      }
      float k = 0.3f + 0.7f * bv, cr = 5.5f * s;
      using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(c.R * k), (int)(c.G * k), (int)(c.B * k)))) g.FillEllipse(b, x - cr, y - cr, cr * 2, cr * 2);
      if (bv > 0.7f) using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(220 * (bv - 0.6f) / 0.4f), 255, 255, 255))) g.FillEllipse(b, x - cr * 0.45f, y - cr * 0.45f, cr * 0.9f, cr * 0.9f);
    }
    // 꼭대기 별 (은은하게 숨쉬듯)
    float pulse = 0.7f + 0.3f * (float)Math.Sin(t * 2.4), sx2 = tcx, sy2 = tby - 606 * s;
    for (int k = 3; k >= 1; k--) { float gr = (22 + k * 16) * s * (0.85f + 0.15f * pulse);
      using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(30 * pulse), 255, 215, 110))) g.FillEllipse(b, sx2 - gr, sy2 - gr, gr * 2, gr * 2); }
    PointF[] star = new PointF[10];
    for (int k = 0; k < 10; k++) { double a = -Math.PI / 2 + k * Math.PI / 5; float rr = (k % 2 == 0 ? 36 : 15) * s;
      star[k] = new PointF(sx2 + (float)Math.Cos(a) * rr, sy2 + (float)Math.Sin(a) * rr); }
    using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(sx2 - 36 * s, sy2 - 36 * s, 72 * s, 72 * s), Color.FromArgb(255, 240, 170), Color.FromArgb(225, 165, 50), 90f)) g.FillPolygon(b, star);
    using (Pen p = new Pen(Color.FromArgb((int)(200 * pulse), 255, 250, 220), 1.5f * s)) g.DrawPolygon(p, star);
  }

  // ===================== 새해 테마 (정미년: 한지 배경 · 겹산 · 붉은 해 · 소나무 · 붉은 양 · 복주머니 · 매화 꽃잎) =====================
  public string Season = "christmas";      // "christmas" / "newyear"
  public int SunStyle = 1;                 // 새해 해 모양: 1 = 금빛 해돋이 / 2 = 노을빛만 / 0 = 붉은 원
  public string YearText = "2027 정미년";
  public string Greeting = "새해 복 많이 받으세요";
  public string GreetingSub = "원하시는 모든 일 이루시고 건강한 한 해 되시길 바랍니다";
  System.Drawing.Text.PrivateFontCollection pfc; FontFamily brushFam; string brushPath = "";
  Bitmap nyBg; string nyKey = "";

  public void SetBrushFont(string path) {
    try {
      if (string.IsNullOrEmpty(path) || path == brushPath || !System.IO.File.Exists(path)) return;
      pfc = new System.Drawing.Text.PrivateFontCollection(); pfc.AddFontFile(path);
      brushFam = pfc.Families[0]; brushPath = path;
    } catch { brushFam = null; }
  }
  Font Brush(float px) {
    if (brushFam == null) { try { brushFam = new FontFamily("Nanum Brush Script"); } catch { } }   // 설치된 붓글씨 폰트가 있으면 사용
    if (brushFam != null) return new Font(brushFam, Math.Max(6f, px), FontStyle.Regular, GraphicsUnit.Pixel);
    return F(px * 0.8f, true);
  }

  // 전통 구름: 원 여러 개를 겹쳐 테두리만 바깥에 남김
  static void Cloud(Graphics g, float x, float y, float k, int alpha) {
    float[,] c = { { 0, 0, 44 }, { 46, -16, 54 }, { 100, -4, 46 }, { 146, 6, 34 }, { 60, 18, 40 }, { -40, 10, 30 } };
    using (Pen p = new Pen(Color.FromArgb(alpha, 112, 150, 140), 6 * k))
      for (int i = 0; i < c.GetLength(0); i++) g.DrawEllipse(p, x + (c[i, 0] - c[i, 2]) * k, y + (c[i, 1] - c[i, 2]) * k, c[i, 2] * 2 * k, c[i, 2] * 2 * k);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(alpha, 252, 248, 238)))
      for (int i = 0; i < c.GetLength(0); i++) g.FillEllipse(b, x + (c[i, 0] - c[i, 2]) * k, y + (c[i, 1] - c[i, 2]) * k, c[i, 2] * 2 * k, c[i, 2] * 2 * k);
    using (Pen p = new Pen(Color.FromArgb(alpha * 2 / 3, 112, 150, 140), 3 * k)) {   // 안쪽 소용돌이
      g.DrawArc(p, x + 22 * k, y - 40 * k, 50 * k, 50 * k, 200, 250);
      g.DrawArc(p, x + 34 * k, y - 28 * k, 26 * k, 26 * k, 200, 250);
    }
  }

  static GraphicsPath Ridge(int W, int H, float s, float hBase, float amp, float freq, float ph, float rise) {
    GraphicsPath p = new GraphicsPath(); int n = 60;
    PointF[] pts = new PointF[n + 3];
    for (int i = 0; i <= n; i++) {
      float x = W * i / (float)n, u = (float)i / n;
      float y = H - hBase * s * (0.55f + rise * u) - amp * s * (float)(Math.Sin(u * freq + ph) * 0.7 + Math.Sin(u * freq * 2.3 + ph * 1.7) * 0.3);
      pts[i] = new PointF(x, y);
    }
    pts[n + 1] = new PointF(W, H); pts[n + 2] = new PointF(0, H);
    p.AddCurve(pts, 0, n, 0.5f); p.AddLine(W, pts[n].Y, W, H); p.AddLine(W, H, 0, H); p.CloseFigure();
    return p;
  }

  void BuildNewYearBg(int W, int H, float s) {
    string key = W + "x" + H + "s" + SunStyle;
    if (nyBg != null && nyKey == key) return;
    if (nyBg != null) nyBg.Dispose();
    nyBg = new Bitmap(Math.Max(1, W), Math.Max(1, H)); nyKey = key;
    using (Graphics g = Graphics.FromImage(nyBg)) {
      g.SmoothingMode = SmoothingMode.AntiAlias;
      using (LinearGradientBrush b = new LinearGradientBrush(new Rectangle(0, 0, W, H), Color.FromArgb(246, 239, 224), Color.FromArgb(234, 222, 198), 90f)) g.FillRectangle(b, 0, 0, W, H);
      Random r = new Random(5);                                                     // 한지 결
      for (int i = 0; i < 900; i++) using (SolidBrush b = new SolidBrush(Color.FromArgb(10 + r.Next(18), 150, 120, 80))) {
        float x = (float)r.NextDouble() * W, y = (float)r.NextDouble() * H, w2 = (2 + (float)r.NextDouble() * 10) * s;
        g.FillEllipse(b, x, y, w2, w2 * 0.35f);
      }
      // 해 — SunStyle: 1 = 금빛 해돋이(산 뒤에서 떠오름 + 빛살 + 구름띠) / 2 = 해 없이 노을빛만 / 0 = 예전 붉은 원
      float sx = 0.79f * W, sy = H - 470 * s, sr = 150 * s;
      if (SunStyle == 0) {
        for (int k = 5; k >= 1; k--) using (SolidBrush b = new SolidBrush(Color.FromArgb(14, 230, 90, 50))) g.FillEllipse(b, sx - sr - k * 22 * s, sy - sr - k * 22 * s, (sr + k * 22 * s) * 2, (sr + k * 22 * s) * 2);
        using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(sx - sr, sy - sr, sr * 2, sr * 2), Color.FromArgb(232, 92, 58), Color.FromArgb(200, 52, 38), 90f)) g.FillEllipse(b, sx - sr, sy - sr, sr * 2, sr * 2);
      } else {
        sy = H - 445 * s; sr = 125 * s;
        using (GraphicsPath gp = new GraphicsPath()) {                              // 노을 번짐
          gp.AddEllipse(sx - 620 * s, sy - 420 * s, 1240 * s, 840 * s);
          using (PathGradientBrush pb = new PathGradientBrush(gp)) {
            pb.CenterPoint = new PointF(sx, sy);
            pb.CenterColor = SunStyle == 2 ? Color.FromArgb(150, 250, 190, 120) : Color.FromArgb(120, 252, 206, 130);
            pb.SurroundColors = new Color[] { Color.FromArgb(0, 250, 230, 190) };
            g.FillPath(pb, gp);
          }
        }
        if (SunStyle == 1) {
          for (int k = 4; k >= 1; k--) using (SolidBrush b = new SolidBrush(Color.FromArgb(18, 250, 190, 90))) g.FillEllipse(b, sx - sr - k * 16 * s, sy - sr - k * 16 * s, (sr + k * 16 * s) * 2, (sr + k * 16 * s) * 2);
          using (GraphicsPath gp = new GraphicsPath()) {                            // 금빛 해 (가운데 밝은 금색 → 가장자리 주황)
            gp.AddEllipse(sx - sr, sy - sr, sr * 2, sr * 2);
            using (PathGradientBrush pb = new PathGradientBrush(gp)) {
              pb.CenterPoint = new PointF(sx - sr * 0.2f, sy - sr * 0.3f);
              pb.CenterColor = Color.FromArgb(255, 252, 230, 150);
              pb.SurroundColors = new Color[] { Color.FromArgb(255, 238, 150, 64) };
              g.FillPath(pb, gp);
            }
          }
          using (Pen p = new Pen(Color.FromArgb(150, 214, 150, 60), 3 * s)) g.DrawEllipse(p, sx - sr, sy - sr, sr * 2, sr * 2);
          // 해를 가로지르는 가는 구름띠 (전통 문양 느낌)
          float[,] band = { { -1.7f, -0.38f, 2.5f }, { -0.5f, 0.02f, 2.4f } };
          for (int i = 0; i < 2; i++) {
            float bx = sx + band[i, 0] * sr, by = sy + band[i, 1] * sr, bw = band[i, 2] * sr, bh = 20 * s;
            using (GraphicsPath bp = Round(new RectangleF(bx, by, bw, bh), bh / 2)) {
              using (SolidBrush b = new SolidBrush(Color.FromArgb(240, 252, 248, 238))) g.FillPath(b, bp);
              using (Pen p = new Pen(Color.FromArgb(200, 112, 150, 140), 2.5f * s)) g.DrawPath(p, bp);
            }
            using (Pen p = new Pen(Color.FromArgb(200, 112, 150, 140), 2.5f * s)) g.DrawArc(p, bx + bw - bh * 0.2f, by - bh * 0.3f, bh * 1.3f, bh * 1.3f, 150, 260);
          }
        }
      }
      Cloud(g, 0.60f * W, H - 560 * s, 1.0f * s, 235);
      // 겹산 (먼 산 → 가까운 산)
      Color[] mc = { Color.FromArgb(188, 208, 195), Color.FromArgb(140, 176, 160), Color.FromArgb(92, 138, 124), Color.FromArgb(52, 98, 88) };
      float[] hb = { 430, 330, 235, 140 }, am = { 46, 40, 30, 22 }, fq = { 7f, 5.2f, 8.5f, 6f }, ph = { 0.4f, 2.1f, 1.2f, 3.3f };
      for (int i = 0; i < 4; i++) using (GraphicsPath p = Ridge(W, H, s, hb[i], am[i], fq[i], ph[i], 0.55f)) {
        RectangleF bb = p.GetBounds();
        using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(bb.X, bb.Y - 1, bb.Width, bb.Height + 2), mc[i], Color.FromArgb(Math.Min(255, mc[i].R + 50), Math.Min(255, mc[i].G + 45), Math.Min(255, mc[i].B + 40)), 90f)) g.FillPath(b, p);
        if (i == 1) Cloud(g, 0.50f * W, H - 290 * s, 0.75f * s, 225);
      }
      // 소나무 (오른쪽)
      float tx = 0.935f * W, ty = H - 40 * s;
      using (Pen p = new Pen(Color.FromArgb(96, 64, 44), 22 * s)) { p.StartCap = LineCap.Round; p.EndCap = LineCap.Round; g.DrawBezier(p, tx, ty, tx - 10 * s, ty - 160 * s, tx - 70 * s, ty - 260 * s, tx - 40 * s, ty - 420 * s); }
      using (Pen p = new Pen(Color.FromArgb(96, 64, 44), 9 * s)) { p.StartCap = LineCap.Round; p.EndCap = LineCap.Round;
        g.DrawBezier(p, tx - 30 * s, ty - 250 * s, tx - 80 * s, ty - 280 * s, tx - 140 * s, ty - 290 * s, tx - 190 * s, ty - 320 * s);
        g.DrawBezier(p, tx - 45 * s, ty - 340 * s, tx, ty - 370 * s, tx + 40 * s, ty - 380 * s, tx + 80 * s, ty - 410 * s); }
      float[,] pine = { { -40, -430, 120, 46 }, { -190, -330, 110, 40 }, { 70, -420, 100, 38 }, { -120, -380, 90, 34 }, { -10, -480, 80, 30 } };
      for (int i = 0; i < pine.GetLength(0); i++) {
        float cx = tx + pine[i, 0] * s, cy = ty + pine[i, 1] * s, w = pine[i, 2] * s, h = pine[i, 3] * s;
        using (SolidBrush b = new SolidBrush(Color.FromArgb(36, 78, 60))) g.FillEllipse(b, cx - w, cy - h * 0.6f, w * 2, h * 1.2f);
        using (SolidBrush b = new SolidBrush(Color.FromArgb(70, 120, 92))) g.FillEllipse(b, cx - w * 0.85f, cy - h * 0.6f, w * 1.7f, h * 0.6f);
      }
    }
  }

  // 붉은 양 (정미년) — 10초마다: 고개 숙여 풀 뜯기 → 고개 들고 오물오물 씹기 → 쉬기 (가끔 눈 깜빡)
  void DrawSheepAnim(Graphics g, float x, float y, float k) {
    double t = Ms / 1000.0, p = t % 10.0;
    float ang = 0, chew = 0, grassLen = 0;
    Func<double, double> ease = delegate(double u) { u = Math.Max(0, Math.Min(1, u)); return u * u * (3 - 2 * u); };
    if (p < 0.8) ang = (float)(-55 * ease(p / 0.8));
    else if (p < 2.6) ang = (float)(-55 + 4 * Math.Sin(p * 14));                       // 풀 뜯기 (톡톡)
    else if (p < 3.3) { ang = (float)(-55 * (1 - ease((p - 2.6) / 0.7))); grassLen = 1; }
    else if (p < 7.0) { chew = (float)((Math.Sin(p * 10) + 1) / 2); grassLen = (float)(1 - (p - 3.3) / 3.7); }   // 오물오물
    bool blink = (p > 7.6 && p < 7.75) || (p > 9.1 && p < 9.25);
    float breath = 1 + 0.015f * (float)Math.Sin(t * 2.2);

    // 풀 (발 앞, 뜯는 자리)
    using (Pen gp = new Pen(Color.FromArgb(118, 176, 92), 4 * k)) {
      gp.StartCap = LineCap.Round; gp.EndCap = LineCap.Round;
      float gx = x - 128 * k, gy = y + 62 * k;
      for (int i = 0; i < 7; i++) { float dx = (i - 3) * 9 * k, sway = (float)Math.Sin(t * 1.8 + i) * 3 * k;
        g.DrawBezier(gp, gx + dx, gy, gx + dx, gy - 12 * k, gx + dx * 1.4f + sway, gy - 20 * k, gx + dx * 1.7f + sway, gy - (22 + (i % 3) * 6) * k); }
      gx = x + 110 * k; gy = y + 64 * k;
      for (int i = 0; i < 5; i++) { float dx = (i - 2) * 9 * k, sway = (float)Math.Sin(t * 1.6 + i * 2) * 3 * k;
        g.DrawBezier(gp, gx + dx, gy, gx + dx, gy - 10 * k, gx + dx * 1.3f + sway, gy - 16 * k, gx + dx * 1.6f + sway, gy - (18 + (i % 2) * 6) * k); }
    }
    using (SolidBrush sh = new SolidBrush(Color.FromArgb(50, 30, 50, 40))) g.FillEllipse(sh, x - 90 * k, y + 52 * k, 190 * k, 22 * k);
    using (Pen lp = new Pen(Color.FromArgb(70, 50, 45), 9 * k)) { lp.StartCap = LineCap.Round; lp.EndCap = LineCap.Round;
      g.DrawLine(lp, x - 50 * k, y + 20 * k, x - 52 * k, y + 60 * k); g.DrawLine(lp, x - 20 * k, y + 24 * k, x - 18 * k, y + 62 * k);
      g.DrawLine(lp, x + 30 * k, y + 24 * k, x + 32 * k, y + 62 * k); g.DrawLine(lp, x + 58 * k, y + 20 * k, x + 60 * k, y + 60 * k); }
    // 몸 (숨쉬듯 살짝)
    GraphicsState st0 = g.Save();
    g.TranslateTransform(x, y + 40 * k); g.ScaleTransform(1, breath); g.TranslateTransform(-x, -(y + 40 * k));
    float[,] wool = { { 0, 0, 52 }, { -48, 6, 38 }, { 48, 6, 38 }, { -26, -30, 36 }, { 26, -30, 36 }, { -60, -18, 28 }, { 64, -14, 28 }, { 0, 26, 40 } };
    using (SolidBrush b = new SolidBrush(Color.FromArgb(170, 34, 30)))
      for (int i = 0; i < wool.GetLength(0); i++) g.FillEllipse(b, x + (wool[i, 0] - wool[i, 2] - 3) * k, y + (wool[i, 1] - wool[i, 2] + 3) * k, wool[i, 2] * 2 * k, wool[i, 2] * 2 * k);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(206, 52, 42)))
      for (int i = 0; i < wool.GetLength(0); i++) g.FillEllipse(b, x + (wool[i, 0] - wool[i, 2]) * k, y + (wool[i, 1] - wool[i, 2]) * k, wool[i, 2] * 2 * k, wool[i, 2] * 2 * k);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(90, 255, 200, 180)))
      for (int i = 3; i < 5; i++) g.FillEllipse(b, x + (wool[i, 0] - 14) * k, y + (wool[i, 1] - 18) * k, 24 * k, 14 * k);
    g.Restore(st0);
    // 머리 (목을 중심으로 숙였다 들었다, 왼쪽을 봄)
    float hx = x - 92 * k, hy = y - 34 * k, pvx = x - 40 * k, pvy = y - 5 * k;
    GraphicsState st = g.Save();
    g.TranslateTransform(pvx, pvy); g.RotateTransform(ang); g.TranslateTransform(-pvx, -pvy);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(206, 52, 42))) g.FillEllipse(b, hx - 8 * k, hy - 34 * k, 52 * k, 34 * k);
    float jaw = chew * 3 * k;                                                     // 씹을 때 아래턱이 내려감
    using (SolidBrush b = new SolidBrush(Color.FromArgb(246, 228, 204))) {
      g.FillEllipse(b, hx - 18 * k, hy - 18 * k, 56 * k, 50 * k);
      g.FillEllipse(b, hx - 12 * k + (float)Math.Sin(t * 10) * chew * 2 * k, hy + 14 * k + jaw, 40 * k, 20 * k);
    }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(206, 52, 42))) g.FillEllipse(b, hx - 4 * k, hy - 36 * k, 40 * k, 26 * k);
    using (SolidBrush b = new SolidBrush(Color.FromArgb(230, 196, 170))) g.FillEllipse(b, hx + 28 * k, hy - 8 * k + (float)Math.Sin(t * 3) * 1.5f * k, 30 * k, 14 * k);
    using (Pen hp = new Pen(Color.FromArgb(150, 110, 70), 6 * k)) { hp.StartCap = LineCap.Round; g.DrawArc(hp, hx + 18 * k, hy - 30 * k, 30 * k, 30 * k, 180, 260); }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(50, 36, 30))) {
      if (blink) { using (Pen ep = new Pen(Color.FromArgb(50, 36, 30), 2.5f * k)) { g.DrawLine(ep, hx - 2 * k, hy + 7 * k, hx + 5 * k, hy + 7 * k); g.DrawLine(ep, hx + 16 * k, hy + 7 * k, hx + 23 * k, hy + 7 * k); } }
      else { g.FillEllipse(b, hx - 2 * k, hy + 2 * k, 7 * k, 9 * k); g.FillEllipse(b, hx + 16 * k, hy + 2 * k, 7 * k, 9 * k); }
    }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(120, 240, 120, 120))) { g.FillEllipse(b, hx - 12 * k, hy + 14 * k, 12 * k, 7 * k); g.FillEllipse(b, hx + 22 * k, hy + 14 * k, 12 * k, 7 * k); }
    // 입: 씹을 때 오물오물 + 입에 문 풀
    float mx = hx + 6 * k + (float)Math.Sin(t * 10) * chew * 2 * k, my = hy + 22 * k + jaw * 0.6f;
    if (grassLen > 0.02f) using (Pen gp = new Pen(Color.FromArgb(88, 150, 70), 3.5f * k)) {
      gp.StartCap = LineCap.Round; gp.EndCap = LineCap.Round;
      float L = 26 * k * grassLen, wig = (float)Math.Sin(t * 10) * chew * 4 * k;
      g.DrawLine(gp, mx, my, mx - L, my + 6 * k + wig);
      g.DrawLine(gp, mx, my, mx - L * 0.8f, my - 4 * k - wig * 0.6f);
      g.DrawLine(gp, mx + 2 * k, my, mx - L * 0.6f, my + 12 * k + wig * 0.4f);
    }
    if (chew > 0.05f || grassLen > 0.02f) using (SolidBrush b = new SolidBrush(Color.FromArgb(150, 80, 70))) g.FillEllipse(b, mx - 4 * k, my - 3 * k, 12 * k, (3 + chew * 5) * k);
    else using (Pen mp = new Pen(Color.FromArgb(120, 80, 60), 2.5f * k)) g.DrawArc(mp, hx + 4 * k, hy + 16 * k, 12 * k, 8 * k, 20, 140);
    g.Restore(st);
  }

  // 복주머니 (흔들림)
  void DrawPouch(Graphics g, float s, int W) {
    double t = Ms / 1000.0; float ang = (float)(Math.Sin(t * 1.4) * 5);
    float px = W - 170 * s, py = 0;
    GraphicsState st = g.Save();
    g.TranslateTransform(px, py); g.RotateTransform(ang); g.ScaleTransform(s, s);
    using (Pen p = new Pen(Color.FromArgb(190, 40, 34), 3)) g.DrawLine(p, 0, 0, 0, 150);
    using (GraphicsPath bag = new GraphicsPath()) {
      bag.AddBezier(-26, 190, -90, 210, -96, 300, -60, 330);
      bag.AddBezier(-60, 330, -30, 352, 30, 352, 60, 330);
      bag.AddBezier(60, 330, 96, 300, 90, 210, 26, 190);
      bag.CloseFigure();
      using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(-96, 186, 192, 168), Color.FromArgb(222, 58, 46), Color.FromArgb(168, 30, 30), 90f)) g.FillPath(b, bag);
    }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(222, 58, 46))) g.FillPolygon(b, new PointF[] { new PointF(-26, 192), new PointF(-40, 160), new PointF(40, 160), new PointF(26, 192) });
    using (SolidBrush b = new SolidBrush(Color.FromArgb(214, 170, 72))) { g.FillRectangle(b, -30, 182, 60, 12); g.FillEllipse(b, -12, 140, 24, 24); }
    using (Pen p = new Pen(Color.FromArgb(214, 170, 72), 3)) { g.DrawEllipse(p, -34, 128, 28, 22); g.DrawEllipse(p, 6, 128, 28, 22); }
    using (SolidBrush b = new SolidBrush(Color.FromArgb(245, 214, 130))) g.FillEllipse(b, -34, 236, 68, 68);
    using (Font f = F(46, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(180, 36, 30))) {
      StringFormat sf = new StringFormat(); sf.Alignment = StringAlignment.Center; sf.LineAlignment = StringAlignment.Center;
      g.DrawString("福", f, b, new RectangleF(-34, 238, 68, 68), sf);
    }
    using (Pen p = new Pen(Color.FromArgb(214, 170, 72), 2.5f)) for (int i = -3; i <= 3; i++) g.DrawLine(p, i * 3, 350, i * 5, 400);   // 술
    g.Restore(st);
  }

  void PaintNewYear(Graphics g, int W, int H, float s) {
    BuildNewYearBg(W, H, s); g.DrawImageUnscaled(nyBg, 0, 0);
    g.SmoothingMode = SmoothingMode.AntiAlias; g.TextRenderingHint = System.Drawing.Text.TextRenderingHint.AntiAliasGridFit;
    double t = Ms / 1000.0;
    // 흘러가는 구름
    float cw = W + 600 * s;
    Cloud(g, (float)((t * 18 * s) % cw) - 300 * s, 250 * s, 0.75f * s, 200);
    Cloud(g, (float)((t * 11 * s + cw * 0.55) % cw) - 300 * s, 380 * s, 0.6f * s, 170);
    // 매화 꽃잎
    if (Snow) for (int i = 0; i < 46; i++) {
      float px2 = fx[i] * W, py2 = fy[i] * H, z = (fs[i] + 5) * s * 1.3f, a = (float)((t * 60 + i * 47) % 360);
      GraphicsState st = g.Save(); g.TranslateTransform(px2, py2); g.RotateTransform(a);
      using (SolidBrush b = new SolidBrush(Color.FromArgb((int)(fa[i] * 0.85f), 236, 140, 160))) g.FillEllipse(b, -z, -z * 0.45f, z * 2, z * 0.9f);
      g.Restore(st);
    }
    DrawSheepAnim(g, 0.70f * W, H - 150 * s, 1.15f * s);
    DrawPouch(g, s, W);
    // 새해 인사 (오른쪽 위)
    StringFormat ty = StringFormat.GenericTypographic;
    float gx = 0.50f * W, gy = 70 * s;
    using (Font f = F(28 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(166, 120, 46))) g.DrawString(YearText, f, b, gx + 6 * s, gy);
    // 붓글씨 인사 — 오른쪽 복주머니 앞까지 들어가게 크기 자동 조절, '복'만 붉게 크게
    string[] parts = Greeting.Split(' ');
    float avail = W - 300 * s - gx, bsz = 118 * s, k = 1f;
    for (int pass = 0; pass < 2; pass++) {
      float tw = 0;
      using (Font f = Brush(bsz * k)) using (Font fb = Brush(bsz * k * 1.3f))
        foreach (string part in parts) { bool fu = part == "복" || part == "福"; tw += g.MeasureString(part, fu ? fb : f, 4000, ty).Width + 22 * s * k; }
      if (tw > avail) k *= avail / tw; else break;
    }
    float x = gx, y = gy + 40 * s;
    using (Font f = Brush(bsz * k)) using (Font fb = Brush(bsz * k * 1.3f)) {
      foreach (string part in parts) {
        bool fu = part == "복" || part == "福";
        Font ff = fu ? fb : f;
        using (SolidBrush b = new SolidBrush(fu ? Color.FromArgb(196, 40, 32) : Color.FromArgb(40, 34, 30)))
          g.DrawString(part, ff, b, x, fu ? y - bsz * k * 0.22f : y, ty);
        x += g.MeasureString(part, ff, 4000, ty).Width + 22 * s * k;
      }
    }
    using (Font f = F(24 * s, false)) using (SolidBrush b = new SolidBrush(Color.FromArgb(110, 96, 80))) g.DrawString(GreetingSub, f, b, gx + 6 * s, gy + 190 * s);
    // 체크인 안내 (왼쪽)
    float left = 130 * s, textW = 0.5f * W;
    Color msg = Theme == "held" ? Color.FromArgb(40, 84, 140) : (Theme == "none" ? Color.FromArgb(110, 100, 90) : Color.FromArgb(178, 44, 36));
    using (Font f = F(30 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(160, 120, 50))) g.DrawString(Brand, f, b, left, 230 * s);
    using (Font f = F(150 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(40, 36, 32))) g.DrawString(Title, f, b, new RectangleF(left - 8 * s, 280 * s, textW, 210 * s));
    using (Font f = F(60 * s, true)) using (SolidBrush b = new SolidBrush(msg)) g.DrawString(Message, f, b, new RectangleF(left, 500 * s, textW, 200 * s));
    using (Font f = F(30 * s, false)) using (SolidBrush b = new SolidBrush(Color.FromArgb(96, 86, 72))) g.DrawString(Sub, f, b, new RectangleF(left, 720 * s, textW, 110 * s));
    using (Font f = F(20 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(150, 230, 236, 226))) g.DrawString("직원", f, b, W - 110 * s, H - 60 * s);
  }

  protected override void OnPaint(PaintEventArgs e) {
    int W = Width, H = Height; if (W < 10 || H < 10) return;
    float s = H / 1080f; Graphics g = e.Graphics;
    if (Season == "newyear") { PaintNewYear(g, W, H, s); return; }
    BuildBg(W, H); g.DrawImageUnscaled(bg, 0, 0);
    g.SmoothingMode = SmoothingMode.AntiAlias; g.TextRenderingHint = System.Drawing.Text.TextRenderingHint.AntiAliasGridFit;
    Color top, bot, acc; Palette(out top, out bot, out acc);
    DrawSanta(g, s);
    DrawLights(g, s);
    if (Snow) for (int i = 0; i < N; i++) {
      float sz = fs[i] * s;
      using (SolidBrush b = new SolidBrush(Color.FromArgb((int)fa[i], 255, 255, 255))) g.FillEllipse(b, fx[i] * W, fy[i] * H, sz, sz);
    }
    float left = 130 * s, textW = 0.56f * W;
    using (Font f = F(30 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(201, 162, 75))) g.DrawString(Brand, f, b, left, 230 * s);
    using (Font f = F(150 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(250, 250, 246))) g.DrawString(Title, f, b, new RectangleF(left - 8 * s, 280 * s, textW, 210 * s));
    using (Font f = F(60 * s, true)) using (SolidBrush b = new SolidBrush(acc)) g.DrawString(Message, f, b, new RectangleF(left, 500 * s, textW, 200 * s));
    using (Font f = F(30 * s, false)) using (SolidBrush b = new SolidBrush(Color.FromArgb(205, 225, 235, 230))) g.DrawString(Sub, f, b, new RectangleF(left, 720 * s, textW, 110 * s));

    using (Font f = F(20 * s, true)) using (SolidBrush b = new SolidBrush(Color.FromArgb(120, 200, 215, 210))) g.DrawString("직원", f, b, W - 110 * s, H - 60 * s);
  }
}
public class BayOverlay : Form {
  [DllImport("user32.dll")] static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);
  [DllImport("user32.dll")] static extern bool ReleaseCapture();
  [DllImport("user32.dll")] static extern IntPtr SendMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);
  // 눌러도 골프 프로그램의 포커스를 뺏지 않음 + 작업 표시줄에 안 보임 + 항상 위
  protected override bool ShowWithoutActivation { get { return true; } }
  protected override CreateParams CreateParams {
    get { CreateParams cp = base.CreateParams; cp.ExStyle |= 0x08000000 | 0x00000080 | 0x00000008; return cp; }
  }
  public void KeepOnTop() { SetWindowPos(this.Handle, new IntPtr(-1), 0, 0, 0, 0, 0x0001 | 0x0002 | 0x0010); }
  public void DragMove() { ReleaseCapture(); SendMessage(this.Handle, 0xA1, new IntPtr(2), IntPtr.Zero); }
}
public static class BayNative {
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
  [DllImport("user32.dll")] static extern IntPtr GetDC(IntPtr hWnd);
  [DllImport("user32.dll")] static extern int ReleaseDC(IntPtr hWnd, IntPtr hDC);
  [DllImport("gdi32.dll")] static extern uint GetPixel(IntPtr hdc, int x, int y);
  [DllImport("user32.dll")] static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] static extern void mouse_event(uint f, uint dx, uint dy, uint d, UIntPtr e);
  // 화면 한 점의 색 (0xRRGGBB, 읽기 실패 -1)
  public static int ScreenPixel(int x, int y) {
    IntPtr dc = GetDC(IntPtr.Zero); uint c = GetPixel(dc, x, y); ReleaseDC(IntPtr.Zero, dc);
    if (c == 0xFFFFFFFF) return -1;
    return (int)(((c & 0xFF) << 16) | (c & 0xFF00) | ((c >> 16) & 0xFF));
  }
  // 실제 마우스와 같은 경로(SendInput)로 이동·클릭 — 게임 프로그램이 받아들이는 방식
  [StructLayout(LayoutKind.Sequential)] struct MOUSEINPUT { public int dx; public int dy; public uint mouseData; public uint dwFlags; public uint time; public IntPtr dwExtraInfo; }
  [StructLayout(LayoutKind.Sequential)] struct INPUT { public uint type; public MOUSEINPUT mi; }
  [DllImport("user32.dll", SetLastError = true)] static extern uint SendInput(uint n, INPUT[] inputs, int size);
  [DllImport("user32.dll")] static extern int GetSystemMetrics(int i);
  static void Send(int dx, int dy, uint flags) {
    INPUT[] a = new INPUT[1];
    a[0].type = 0; a[0].mi.dx = dx; a[0].mi.dy = dy; a[0].mi.dwFlags = flags;
    SendInput(1, a, Marshal.SizeOf(typeof(INPUT)));
  }
  static void MoveAbs(int x, int y) {
    int w = GetSystemMetrics(0), h = GetSystemMetrics(1);
    Send((int)((x * 65535L) / Math.Max(1, w - 1)), (int)((y * 65535L) / Math.Max(1, h - 1)), 0x8000 | 0x0001);
  }
  // 마우스를 화면 구석으로 치워 둠 (버튼 위에 마우스가 있으면 버튼 색이 바뀌어 확인이 안 됨)
  public static void ParkCursor() { MoveAbs(3, 3); SetCursorPos(3, 3); }
  // 마우스 커서 숨기기/되살리기 (자동 클릭 때 커서가 왔다갔다 보이지 않게)
  [DllImport("user32.dll")] static extern IntPtr CreateCursor(IntPtr hInst, int x, int y, int w, int h, byte[] andMask, byte[] xorMask);
  [DllImport("user32.dll")] static extern bool SetSystemCursor(IntPtr hcur, uint id);
  [DllImport("user32.dll")] static extern bool SystemParametersInfo(uint act, uint p1, IntPtr p2, uint ini);
  static readonly uint[] CursorIds = { 32512, 32513, 32514, 32515, 32516, 32640, 32641, 32642, 32643, 32644, 32645, 32646, 32648, 32649, 32650, 32651 };
  public static bool CursorHidden = false;
  public static void HideCursor() {
    if (CursorHidden) return;
    foreach (uint id in CursorIds) {
      byte[] andMask = new byte[128], xorMask = new byte[128];
      for (int i = 0; i < 128; i++) andMask[i] = 0xFF;
      SetSystemCursor(CreateCursor(IntPtr.Zero, 0, 0, 32, 32, andMask, xorMask), id);
    }
    CursorHidden = true;
  }
  public static void ShowCursor() { SystemParametersInfo(0x57, 0, IntPtr.Zero, 0); CursorHidden = false; }
  public static void ClickInput(int x, int y) {
    MoveAbs(x + 4, y + 4); System.Threading.Thread.Sleep(120);
    MoveAbs(x, y); System.Threading.Thread.Sleep(120);
    Send(1, 0, 0x0001); System.Threading.Thread.Sleep(30); Send(-1, 0, 0x0001);   // 살짝 흔들기 (움직임 감지용)
    System.Threading.Thread.Sleep(150);
    Send(0, 0, 0x0002); System.Threading.Thread.Sleep(150); Send(0, 0, 0x0004);   // 누름 → 뗌
  }
  public static void ClickAt(int x, int y) {
    SetCursorPos(x + 2, y + 2); System.Threading.Thread.Sleep(120);   // 버튼 위에 마우스 올리기 (프로그램이 알아채게)
    SetCursorPos(x, y); System.Threading.Thread.Sleep(150);
    mouse_event(0x0002, 0, 0, 0, UIntPtr.Zero); System.Threading.Thread.Sleep(150);   // 꾹 눌렀다
    mouse_event(0x0004, 0, 0, 0, UIntPtr.Zero);                                      // 뗌
  }
}
"@

try { $null = [BayNative]::SetProcessDPIAware() } catch {}
function Update-Cursor {   # 지금 상황에 맞게 커서 숨김/보임
  try {
    $hide = ($HIDE_CURSOR -eq 'always' -and -not $script:calOpen -and -not $script:staffUntil) -or ($HIDE_CURSOR -ne 'never' -and $script:auto)
    if ($hide -and -not [BayNative]::CursorHidden) { [BayNative]::HideCursor() }
    elseif (-not $hide -and [BayNative]::CursorHidden) { [BayNative]::ShowCursor() }
  } catch {}
}
try { [BayNative]::ShowCursor() } catch {}   # 예전에 비정상 종료로 숨은 채 남았으면 되살림
$script:isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)   # 화면 배율(125% 등)에서도 좌표가 맞게
function Px([double]$n) { [int][math]::Round($n * $SCALE) }
function Rgb([string]$hex) { [System.Drawing.ColorTranslator]::FromHtml($hex) }
function FontPx([double]$px) { New-Object System.Drawing.Font('Malgun Gothic', [single]$px, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel) }

$W = Px 250; $H_BIG = Px 92; $H_SMALL = Px 36; $H_BTN = Px 38
$form = New-Object BayOverlay
$form.FormBorderStyle = 'None'; $form.StartPosition = 'Manual'; $form.ShowInTaskbar = $false; $form.TopMost = $true
$form.BackColor = Rgb '#0e3b24'
$form.Size = New-Object System.Drawing.Size($W, $H_SMALL)

# 작은 창 자리 (처음 자리 + 옮긴 자리 기억)
$scr = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$homeX = switch ($POSITION) { 'top-left' { $scr.Left + $MARGIN } 'top-right' { $scr.Right - $W - $MARGIN } default { $scr.Left + [int](($scr.Width - $W) / 2) } }
$homeLoc = New-Object System.Drawing.Point($homeX, ($scr.Top + $MARGIN_TOP))
$script:smallLoc = $homeLoc
$posFile = Join-Path $PSScriptRoot ("위치_${Bay}번.txt")
if ($REMEMBER -and (Test-Path $posFile)) {
  try {
    $xy = (Get-Content $posFile -Raw).Trim().Split(',') | ForEach-Object { [int]$_ }
    $vs = [System.Windows.Forms.SystemInformation]::VirtualScreen
    if ($xy[0] -ge $vs.Left -and $xy[1] -ge $vs.Top -and $xy[0] + 40 -le $vs.Right -and $xy[1] + 20 -le $vs.Bottom) {
      $script:smallLoc = New-Object System.Drawing.Point($xy[0], $xy[1])
    }
  } catch {}
}
$form.Location = $script:smallLoc

# 두 가지 화면: 잠금(전체) / 작은 타이머
$pLock = New-Object BayLockPanel;  $pLock.Dock = 'Fill';  $pLock.Visible = $false; $pLock.Snow = $LOCK_SNOW; $pLock.SantaSec = $SANTA_SEC
$pLock.Season = $LOCK_THEME; $pLock.YearText = $NY_YEAR; $pLock.Greeting = $NY_GREETING; $pLock.GreetingSub = $NY_SUB
# 새해 테마 붓글씨 글꼴: 폴더에 없으면 온라인(pc 폴더)에서 한 번 받아 둠 — 윈도우에 설치하지 않음
$brushFont = Join-Path $PSScriptRoot 'NanumBrushScript-Regular.ttf'
if ($LOCK_THEME -eq 'newyear' -and -not (Test-Path $brushFont) -and $UPDATE_BASE) {
  try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $rq = [Net.HttpWebRequest]::Create($UPDATE_BASE + 'NanumBrushScript-Regular.ttf'); $rq.Timeout = 20000; $rq.ReadWriteTimeout = 20000
    $rs = $rq.GetResponse(); $fs = [IO.File]::Create($brushFont + '.tmp'); $rs.GetResponseStream().CopyTo($fs); $fs.Close(); $rs.Close()
    Move-Item ($brushFont + '.tmp') $brushFont -Force
  } catch { try { Remove-Item ($brushFont + '.tmp') -Force -ErrorAction SilentlyContinue } catch {} }
}
if (Test-Path $brushFont) { $pLock.SetBrushFont($brushFont) }
$pSmall = New-Object System.Windows.Forms.Panel; $pSmall.Dock = 'Fill'; $pSmall.BackColor = Rgb '#0e3b24'
$form.Controls.Add($pLock); $form.Controls.Add($pSmall)

function New-Label($parent, [string]$color) {
  $l = New-Object System.Windows.Forms.Label
  $l.AutoSize = $false; $l.TextAlign = 'MiddleCenter'
  $l.ForeColor = Rgb $color; $l.BackColor = [System.Drawing.Color]::Transparent
  $parent.Controls.Add($l); return $l
}

# 오른쪽 아래 [직원] 자리를 누르면 직원 비밀번호
$pLock.add_MouseClick({
  param($s, $e)
  if ($e.X -gt $pLock.Width - 180 -and $e.Y -gt $pLock.Height - 110) {
    if (Ask-Pin) { $script:staffUntil = [DateTime]::UtcNow.AddMinutes($STAFF_UNLOCK_MIN) }
  }
})

# --- 작은 타이머 ---
$lblTop  = New-Label $pSmall '#e6c877'; $lblTop.Text = "${Bay}번 타석"
$lblTop.Font = New-Object System.Drawing.Font('Malgun Gothic', [single](11 * $SCALE), [System.Drawing.FontStyle]::Bold)
$lblTop.SetBounds(0, 0, $W, (Px 36))
$lblTime = New-Label $pSmall '#ffffff'; $lblTime.Text = '--:--'; $lblTime.Visible = $false
$lblTime.Font = New-Object System.Drawing.Font('Malgun Gothic', [single](30 * $SCALE), [System.Drawing.FontStyle]::Bold)
$lblTime.SetBounds(0, (Px 30), $W, (Px 58))

# [먼저 끝났어요] 버튼 — 이용 중일 때만 보임. 누르면 [종료하기] [취소] 로 바뀌고, 5초 안에 안 누르면 원래대로
function New-Btn([string]$text, [string]$bg, [string]$fg, [int]$x, [int]$w) {
  $l = New-Label $pSmall $fg
  $l.Text = $text; $l.Cursor = [System.Windows.Forms.Cursors]::Hand; $l.Visible = $false
  $l.Font = New-Object System.Drawing.Font('Malgun Gothic', [single](10 * $SCALE), [System.Drawing.FontStyle]::Bold)
  $l.BackColor = Rgb $bg
  $l.SetBounds($x, ($H_BIG + (Px 2)), $w, ($H_BTN - (Px 10)))
  return $l
}
$pad = Px 8; $half = [int](($W - $pad * 3) / 2)
$btnEnd = New-Btn $TXT_END '#f7f4ec' '#15241b' $pad ($W - $pad * 2)
$btnYes = New-Btn '종료하기' '#a4493f' '#ffffff' $pad $half
$btnNo  = New-Btn '취소' '#f7f4ec' '#15241b' ($pad * 2 + $half) $half
$script:askUntil = $null
$script:endSent = $null
function Update-Buttons([bool]$show) {
  if ($script:askUntil -and [DateTime]::UtcNow -gt $script:askUntil) { $script:askUntil = $null }
  $ask = $show -and [bool]$script:askUntil
  $e = $show -and -not $ask
  if ($btnEnd.Visible -ne $e) { $btnEnd.Visible = $e }
  if ($btnYes.Visible -ne $ask) { $btnYes.Visible = $ask; $btnNo.Visible = $ask }
}
$btnEnd.add_Click({ $script:askUntil = [DateTime]::UtcNow.AddSeconds(5); Update-Buttons $true })
$btnNo.add_Click({ $script:askUntil = $null; Update-Buttons $true })
$btnYes.add_Click({ $shared.post = '{"action":"end","bay":' + $Bay + '}'; $script:askUntil = $null; $script:endSent = [DateTime]::UtcNow; Update-Buttons $false })

# ---------- 직원 비밀번호 ----------
$script:pinOpen = $false
$script:staffUntil = $null
function Ask-Pin {
  Add-Type -AssemblyName Microsoft.VisualBasic
  $script:pinOpen = $true; $form.TopMost = $false
  try { $p = [Microsoft.VisualBasic.Interaction]::InputBox('직원 비밀번호를 입력하세요', "${Bay}번 타석 · 직원 확인", '') }
  finally { $form.TopMost = $true; $script:pinOpen = $false }
  return ($p -eq $STAFF_PIN)
}

# ---------- 오른쪽 버튼 메뉴 (작은 창) ----------
$menu = New-Object System.Windows.Forms.ContextMenuStrip
$miVoice = $menu.Items.Add('음성 테스트')
$miReset = $menu.Items.Add('위치 처음으로')
$miRelock = $menu.Items.Add('잠금 다시 켜기')
$miSetStart = $menu.Items.Add('자동 시작 위치 설정 (직원)')
$miSetEnd = $menu.Items.Add('자동 종료 위치 설정 (직원)')
$miSetBoot = $menu.Items.Add('처음 켜기 위치 설정 (직원)')
$miTestStart = $menu.Items.Add('자동 시작 테스트')
$miTestEnd = $menu.Items.Add('자동 종료 테스트')
$miTestBoot = $menu.Items.Add('처음 켜기 테스트')
$miClose = $menu.Items.Add('타이머 닫기 (직원)')
$miVoice.add_Click({
  if ($speaker) { Say "$(Get-BayWord $Bay)번 타석 음성 안내 테스트입니다." }
  else { $null = [System.Windows.Forms.MessageBox]::Show('이 PC에서는 음성 안내를 낼 수 없습니다. (설정에서 꺼져 있거나, 윈도우에 한국어 음성이 없습니다)', '음성 테스트') }
})
$miReset.add_Click({
  try { if (Test-Path $posFile) { Remove-Item $posFile -Force } } catch {}
  $script:smallLoc = $homeLoc; if ($script:view -eq 'small') { $form.Location = $homeLoc }
})
$miRelock.add_Click({ $script:staffUntil = $null })
$miSetStart.add_Click({ if (Ask-Pin) { Start-Cal 'start' } })
$miSetEnd.add_Click({ if (Ask-Pin) { Start-Cal 'end' } })
$miTestStart.add_Click({ Start-Auto 'start' 0.5 })
$miTestEnd.add_Click({ Start-Auto 'end' 0.5 })
$miSetBoot.add_Click({ if (Ask-Pin) { Start-Cal 'boot' } })
$miTestBoot.add_Click({ Start-Auto 'boot' 0.5 })
$miClose.add_Click({ if (Ask-Pin) { $form.Close() } })
foreach ($c in @($pSmall, $lblTop, $lblTime)) {
  $c.ContextMenuStrip = $menu
  $c.add_MouseDown({ param($s, $e) if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left -and $script:view -eq 'small') { $form.DragMove() } })
}
$form.add_ResizeEnd({
  if ($script:view -ne 'small') { return }
  $script:smallLoc = $form.Location
  if ($REMEMBER) { try { Set-Content -Path $posFile -Value ("{0},{1}" -f $form.Left, $form.Top) -Encoding ASCII } catch {} }
})

# ---------- 음성 (한국어 음성이 설치된 PC에서만) ----------
$speaker = $null
if ($VOICE) {
  try {
    Add-Type -AssemblyName System.Speech
    $sp = New-Object System.Speech.Synthesis.SpeechSynthesizer
    $ko = $sp.GetInstalledVoices() | Where-Object { $_.Enabled -and $_.VoiceInfo.Culture.Name -like 'ko*' } | Select-Object -First 1
    if ($ko) { $sp.SelectVoice($ko.VoiceInfo.Name); $speaker = $sp }
  } catch { $speaker = $null }
}
function Say([string]$text) { if ($speaker) { try { $null = $speaker.SpeakAsync($text) } catch {} } }

# ---------- 자동 클릭 ----------
# 위치 파일 (같은 폴더): 시작 '자동시작_N번.txt' / 종료 '자동종료_N번.txt' — 한 줄에 "x,y,색"
$autoFiles = @{ start = (Join-Path $PSScriptRoot ("자동시작_${Bay}번.txt")); end = (Join-Path $PSScriptRoot ("자동종료_${Bay}번.txt")); boot = (Join-Path $PSScriptRoot ("자동부팅_${Bay}번.txt")) }
$autoName = @{ start = '시작'; end = '종료'; boot = '처음 켜기' }
function Read-AutoPoints([string]$kind) {
  $pts = @()
  $f = $autoFiles[$kind]
  if (-not (Test-Path $f)) { $f = Join-Path $PSScriptRoot ("auto_{0}.txt" -f $kind) }   # 이 PC 위치 파일이 없으면 온라인 공용 위치 사용
  if (Test-Path $f) {
    foreach ($ln in (Get-Content $f)) {
      $a = $ln.Trim().Split(',')
      if ($a.Count -ge 3) { $pts += ,@([int]$a[0], [int]$a[1], [int]$a[2]) }
    }
  }
  return ,$pts
}
$logFile = Join-Path $PSScriptRoot '자동클릭_로그.txt'
function Write-AutoLog([string]$msg) {
  if (-not $AUTO_LOG) { return }
  try {
    if ((Test-Path $logFile) -and (Get-Item $logFile).Length -gt 200KB) { Remove-Item $logFile -Force }
    Add-Content -Path $logFile -Value ("{0}  {1}번  {2}" -f (Get-Date -Format 'MM-dd HH:mm:ss'), $Bay, $msg) -Encoding UTF8
  } catch {}
}
function Click-Point([int]$x, [int]$y) { if ($CLICK_MODE -eq 2) { [BayNative]::ClickAt($x, $y) } else { [BayNative]::ClickInput($x, $y) } }
function Hex([int]$c) { if ($c -lt 0) { '읽기실패' } else { '#{0:X6}' -f $c } }
function Test-Color([int]$a, [int]$b) {
  if (-not $AUTO_CHECK_COLOR) { return $true }
  if ($a -lt 0 -or $b -lt 0) { return $false }
  $d = [math]::Abs((($a -shr 16) -band 255) - (($b -shr 16) -band 255)) + [math]::Abs((($a -shr 8) -band 255) - (($b -shr 8) -band 255)) + [math]::Abs(($a -band 255) - ($b -band 255))
  return ($d -le $AUTO_TOL)
}
# 버튼마다: 그 자리 색이 기록한 버튼 색과 같을 때만 누름 → 다른 화면이면 아무것도 안 누르고 멈춤
# 누르는 동안은 작은 타이머 창을 잠깐 숨김 (버튼을 가리지 않게)
$script:auto = $null
$script:ending = $false
$autoTimer = New-Object System.Windows.Forms.Timer
$autoTimer.Interval = 250
function Stop-Auto {
  $autoTimer.Stop()
  if ($script:auto -and $script:auto.kind -eq 'end') { $script:ending = $false }
  $script:auto = $null
  if (-not $form.Visible) { $form.Show() }
  Update-Cursor
}
function Start-Auto([string]$kind, [double]$delaySec, [double]$waitSec = 5) {
  $pts = Read-AutoPoints $kind
  if ($pts.Count -eq 0) { Write-AutoLog "자동 $($autoName[$kind]): 위치 설정이 없어 건너뜀"; if ($kind -eq 'end') { $script:ending = $false }; return }
  if ($script:auto) { Stop-Auto }
  $t = [DateTime]::UtcNow
  Write-AutoLog ("--- 자동 {0} 시작 (버튼 {1}개, 관리자 권한: {2})" -f $autoName[$kind], $pts.Count, $script:isAdmin)
  $script:auto = @{ kind = $kind; nocolor = ($kind -eq 'boot' -and -not $BOOT_CHECK_COLOR); pts = $pts; i = 0; tries = 0; parked = $false; seen = $null; recheckAt = $t; next = $t.AddSeconds($delaySec); deadline = $t.AddSeconds($delaySec + $waitSec) }
  $autoTimer.Start()
  Update-Cursor
}
$autoTimer.add_Tick({
  try {
    $a = $script:auto
    if (-not $a) { $autoTimer.Stop(); return }
    $now = [DateTime]::UtcNow
    if ($now -lt $a.next) { return }
    if (-not $a.parked) {   # 시작 전: 타이머 창 숨기고 마우스 치우기 → 화면이 바뀔 틈
      $a.parked = $true
      if ($form.Visible) { $form.Hide() }
      [BayNative]::ParkCursor()
      $a.next = $now.AddMilliseconds(600); $a.deadline = $a.deadline.AddMilliseconds(600); return
    }
    $p = $a.pts[$a.i]
    $cur = [BayNative]::ScreenPixel($p[0], $p[1])
    $here = $a.nocolor -or (Test-Color $cur $p[2])
    if ($now -gt $a.deadline) {   # 화면이 안 맞으면 멈춤
      Write-AutoLog ("{0}번째 버튼: 시간 초과로 멈춤 (기록 색 {1}, 지금 색 {2})" -f ($a.i + 1), (Hex $p[2]), (Hex $cur)); Stop-Auto; return
    }
    if ($a.tries -gt 0 -and $a.nocolor) {   # 색 확인 안 하는 경우: 한 번 누르면 다음으로
      Write-AutoLog ("{0}번째 버튼: 누름 (색 확인 안 함)" -f ($a.i + 1))
      $a.i = $a.i + 1; $a.tries = 0
      if ($a.i -ge $a.pts.Count) { Stop-Auto; return }
      $a.next = $now.AddSeconds($AUTO_WAIT); $a.deadline = $a.next.AddSeconds(8)
      return
    }
    if ($a.tries -gt 0) {
      # 방금 누른 버튼 확인: 다음 버튼이 뜨면 바로 성공 → 다음 단계 (0.25초마다 확인)
      #                   다음 버튼이 안 뜨면 $AUTO_RECHECK 초 뒤에 판단: 화면이 바뀌었으면 성공, 그대로면 다시 누름
      $nextShown = $false
      if ($a.i + 1 -lt $a.pts.Count) { $q = $a.pts[$a.i + 1]; $nextShown = Test-Color ([BayNative]::ScreenPixel($q[0], $q[1])) $q[2] }
      $due = $now -ge $a.recheckAt
      if ($nextShown -or ($due -and -not $here)) {
        Write-AutoLog ("{0}번째 버튼: 성공 ({1}번 누름{2})" -f ($a.i + 1), $a.tries, $(if ($nextShown) { ', 다음 버튼 바로 확인' } else { '' }))
        [BayNative]::ParkCursor()
        $a.i = $a.i + 1; $a.tries = 0; $a.seen = $null
        if ($a.i -ge $a.pts.Count) { Stop-Auto; return }
        $a.next = if ($nextShown) { $now } else { $now.AddSeconds($AUTO_WAIT) }
        $a.deadline = $a.next.AddSeconds(8)
      } elseif (-not $due) {
        $a.next = $now.AddMilliseconds(250)   # 아직 판단 전 — 다음 버튼이 뜨는지 계속 봄
      } elseif ($a.tries -lt $AUTO_RETRY) {
        Write-AutoLog ("{0}번째 버튼: 화면 그대로 → 다시 누름" -f ($a.i + 1))
        Click-Point $p[0] $p[1]   # 화면이 그대로 → 씹힘, 다시 누름
        $a.tries = $a.tries + 1; $t2 = [DateTime]::UtcNow; $a.recheckAt = $t2.AddSeconds($AUTO_RECHECK); $a.next = $t2.AddMilliseconds(250); $a.deadline = $a.recheckAt.AddSeconds(8)
      } else { Write-AutoLog ("{0}번째 버튼: {1}번 눌러도 화면이 안 바뀜 → 멈춤 (클릭이 프로그램에 안 들어가는 중)" -f ($a.i + 1), $a.tries); Stop-Auto }
      return
    }
    if (-not $here) { $a.seen = $null }
    $settle = if ($a.kind -eq 'boot') { $BOOT_SETTLE } else { $AUTO_SETTLE }
    if ($here -and -not $a.nocolor -and $settle -gt 0) {   # 버튼이 막 뜬 순간 누르면 씹히므로 잠깐 계속 떠 있는지 보고 누름
      if (-not $a.seen) { $a.seen = $now; if ($a.kind -eq 'boot') { Write-AutoLog ("Skip 보임 → {0}초 확인 후 누름" -f $settle) }; return }
      if (($now - $a.seen).TotalSeconds -lt $settle) { return }
    }
    if ($here) {
      Write-AutoLog ("{0}번째 버튼 ({1},{2}) 누름" -f ($a.i + 1), $p[0], $p[1])
      Click-Point $p[0] $p[1]
      $t2 = [DateTime]::UtcNow
      $a.tries = 1; $a.recheckAt = $t2.AddSeconds($AUTO_RECHECK); $a.deadline = $a.recheckAt.AddSeconds(8)
      $a.next = if ($a.kind -eq 'boot') { $a.recheckAt } else { $t2.AddMilliseconds(250) }   # 처음 켜기(Skip)는 영상 때문에 예전처럼 다 기다렸다 판단
    }
  } catch { Write-AutoLog "자동 클릭 오류: $($_.Exception.Message)"; Stop-Auto }
})

# 위치 설정: 반투명 화면에 안내 → 직원이 누른 자리를 기록하고, 그 자리를 실제로 눌러 다음 화면으로 넘어감
$script:calOpen = $false
$calForm = New-Object System.Windows.Forms.Form
$calForm.FormBorderStyle = 'None'; $calForm.StartPosition = 'Manual'; $calForm.ShowInTaskbar = $false; $calForm.TopMost = $true
$calForm.BackColor = Rgb '#000000'; $calForm.Opacity = 0.4
$calBand = New-Object System.Windows.Forms.Panel; $calBand.Dock = 'Bottom'; $calBand.Height = 150; $calBand.BackColor = Rgb '#0e3b24'
$calLbl = New-Object System.Windows.Forms.Label
$calLbl.AutoSize = $false; $calLbl.TextAlign = 'MiddleLeft'; $calLbl.Dock = 'Fill'; $calLbl.Padding = New-Object System.Windows.Forms.Padding(30, 0, 0, 0)
$calLbl.BackColor = Rgb '#0e3b24'; $calLbl.ForeColor = Rgb '#ffffff'; $calLbl.Font = FontPx 26
function New-CalBtn([string]$text, [string]$bg, [string]$fg) {
  $b = New-Object System.Windows.Forms.Label
  $b.Text = $text; $b.AutoSize = $false; $b.TextAlign = 'MiddleCenter'; $b.Dock = 'Right'; $b.Width = 230
  $b.BackColor = Rgb $bg; $b.ForeColor = Rgb $fg; $b.Font = FontPx 24; $b.Cursor = [System.Windows.Forms.Cursors]::Hand
  return $b
}
$calSave = New-CalBtn '저장하고 끝내기' '#c9a24b' '#15241b'
$calMove = New-CalBtn '안내 위/아래로' '#24405f' '#ffffff'
$calCancel = New-CalBtn '취소' '#a4493f' '#ffffff'
$calBand.Controls.Add($calLbl); $calBand.Controls.Add($calSave); $calBand.Controls.Add($calMove); $calBand.Controls.Add($calCancel)
$calForm.Controls.Add($calBand)
$calTimer = New-Object System.Windows.Forms.Timer
$script:cal = $null
function Show-CalStep {
  $c = $script:cal; $n = $c.pts.Count + 1
  $calLbl.Text = "자동 $($autoName[$c.kind]) 위치 설정 · 지금까지 $($c.pts.Count)개 기록`n손님이 누르는 순서대로 $n 번째 버튼을 누르세요. 다 눌렀으면 [저장하고 끝내기]"
  $calForm.Bounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $calForm.Show(); $calForm.TopMost = $true; $calForm.Activate()
}
function Start-Cal([string]$kind) {
  if ($script:auto) { Stop-Auto }
  $script:cal = @{ kind = $kind; pts = @(); pend = $null; phase = '' }
  $script:calOpen = $true
  Show-CalStep
}
function End-Cal([string]$msg) {
  $calTimer.Stop(); $calForm.Hide(); $script:calOpen = $false; $script:cal = $null
  if ($msg) { $null = [System.Windows.Forms.MessageBox]::Show($msg, "${Bay}번 타석 · 자동 클릭") }
}
function Save-Cal {
  $c = $script:cal; if (-not $c) { return }
  if ($c.pts.Count -eq 0) { End-Cal '기록한 버튼이 없어 저장하지 않았습니다. (기존 설정은 그대로)'; return }
  $lines = $c.pts | ForEach-Object { '{0},{1},{2}' -f $_[0], $_[1], $_[2] }
  Set-Content -Path $autoFiles[$c.kind] -Value $lines -Encoding ASCII
  $when = switch ($c.kind) { 'start' { '체크인되면' } 'end' { '이용 시간이 끝나면' } default { '타이머가 켜질 때 한 번' } }
  End-Cal "저장했습니다. 다음부터 $when 버튼 $($c.pts.Count)개를 자동으로 누릅니다.`n확인: 해당 화면에서 오른쪽 버튼 → [자동 $($autoName[$c.kind]) 테스트]"
}
$calSave.add_Click({ Save-Cal })
$calCancel.add_Click({ End-Cal '자동 클릭 위치 설정을 취소했습니다. (기존 설정은 그대로)' })
$calMove.add_Click({ $calBand.Dock = if ($calBand.Dock -eq 'Bottom') { 'Top' } else { 'Bottom' } })
$calDown = {
  param($s, $e)
  $c = $script:cal
  if (-not $c -or $c.phase) { return }
  if ($e.Button -ne [System.Windows.Forms.MouseButtons]::Left) { return }
  $c.pend = [System.Windows.Forms.Control]::MousePosition
  $calForm.Hide()
  $c.phase = 'sample'; $calTimer.Interval = 300; $calTimer.Start()   # 반투명 화면이 사라진 뒤 색을 읽음
}
$calForm.add_MouseDown($calDown); $calLbl.add_MouseDown($calDown)
$calTimer.add_Tick({
  $calTimer.Stop()
  $c = $script:cal; if (-not $c) { return }
  try {
  if ($c.phase -eq 'sample') {
    $p = $c.pend
    $col = [BayNative]::ScreenPixel($p.X, $p.Y)
    $c.pts += ,@($p.X, $p.Y, $col)
    Click-Point $p.X $p.Y
    if ($c.pts.Count -ge $AUTO_MAX) { Save-Cal; return }
    $c.phase = 'next'; $calTimer.Interval = [int]($AUTO_WAIT * 1000 + 1000); $calTimer.Start()   # 다음 화면이 뜰 때까지 기다림
  } elseif ($c.phase -eq 'next') {
    $c.phase = ''
    Show-CalStep
  }
  } catch { Write-AutoLog "위치 설정 오류: $($_.Exception.Message)"; End-Cal "위치 설정 중 오류가 났습니다. '자동클릭_로그.txt' 를 확인해 주세요." }
})

# ---------- 화면 전환 ----------
$script:view = ''
function Enter-Lock {
  $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  if ($script:view -ne 'lock') {
    $script:view = 'lock'; $script:askUntil = $null
    $pSmall.Visible = $false; $pLock.Visible = $true
    $form.Opacity = 1.0
  }
  if ($form.Bounds -ne $b) { $form.Bounds = $b }
}
function Enter-Small {
  if ($script:view -eq 'small') { return }
  $script:view = 'small'
  $pLock.Visible = $false; $pSmall.Visible = $true
  $form.Opacity = $OPACITY
  $form.Bounds = New-Object System.Drawing.Rectangle($script:smallLoc.X, $script:smallLoc.Y, $W, $H_SMALL)
}
function Show-Lock([string]$title, [string]$msg, [string]$sub, [string]$theme) {
  Enter-Lock
  $pLock.Title = $title; $pLock.Message = $msg; $pLock.Sub = $sub; $pLock.Theme = $theme
}
$script:mode = ''
function Set-Mode([string]$mode, [string]$top, [string]$topColor, [string]$bg, [string]$time, [string]$timeColor, [bool]$canEnd = $false) {
  Enter-Small
  $big = [bool]$time
  $h = if ($big) { $H_BIG } else { $H_SMALL }
  if ($canEnd) { $h += $H_BTN }
  Update-Buttons $canEnd
  if ($form.Height -ne $h) { $form.Height = $h }
  if ($lblTime.Visible -ne $big) { $lblTime.Visible = $big }
  if ($lblTop.Text -ne $top) { $lblTop.Text = $top }
  if ($big -and $lblTime.Text -ne $time) { $lblTime.Text = $time }
  if ($script:mode -ne "$mode|$bg|$topColor|$timeColor") {
    $script:mode = "$mode|$bg|$topColor|$timeColor"
    $pSmall.BackColor = Rgb $bg; $lblTop.ForeColor = Rgb $topColor
    if ($timeColor) { $lblTime.ForeColor = Rgb $timeColor }
  }
}

# ---------- 1초마다 갱신 ----------
$script:st = $null; $script:lastJson = $null; $script:said = @{}; $script:lastMode = ''; $script:autoDone = @{}; $script:autoEndDone = @{}; $script:lastBusyKey = $null
$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 1000
$timer.add_Tick({
  try {
    if (-not $script:pinOpen -and -not $script:calOpen -and -not $menu.Visible) { $form.KeepOnTop() }   # 다른 프로그램이 위로 와도 다시 맨 위로
    Update-Cursor
    $now = [DateTime]::UtcNow
    if ($script:staffUntil -and $now -gt $script:staffUntil) { $script:staffUntil = $null }
    $staff = [bool]$script:staffUntil
    if ($miRelock.Visible -ne $staff) { $miRelock.Visible = $staff }
    # 새 버전·설정 적용: 이용 중이 아닐 때만 조용히 다시 시작 (실행기 bay_start.ps1 이 새 파일을 받아 다시 켬)
    if ($shared.update -and $script:lastMode -ne 'busy' -and -not $script:auto -and -not $script:ending -and -not $script:calOpen -and -not $script:pinOpen -and -not $staff) {
      Write-AutoLog ("온라인에 새 파일({0}) → 다시 시작해서 적용" -f $shared.update)
      $script:exitCode = 100; $timer.Stop(); $form.Close(); return
    }
    if ($shared.json -and $shared.json -ne $script:lastJson) { $script:lastJson = $shared.json; $script:st = $shared.json | ConvertFrom-Json }

    # 서버와 연결 안 됨
    if (-not $script:st -or ($now - $shared.at).TotalSeconds -gt 60) {
      if ($LOCK_SCREEN -and $LOCK_WHEN_OFFLINE -and -not $staff -and $script:st) {
        Show-Lock "${Bay}번 타석" '연결 확인 중입니다' '잠시 후 다시 확인해 주세요' 'none'
      } else {
        $msg = if ($script:st -or $shared.err) { '연결 확인 중…' } else { '불러오는 중…' }
        Set-Mode 'wait' "${Bay}번 타석 · $msg" '#b9c2b8' '#15241b' '' ''
      }
      return
    }

    $v = Get-BayView $script:st $shared.at $Bay $now
    # 체크인 감지 → 시작 버튼 자동 클릭
    if ($v.mode -eq 'busy' -and $script:lastMode -and $script:lastMode -ne 'busy' -and $AUTO_START -and -not $script:autoDone[$v.key]) {
      $script:autoDone[$v.key] = 1
      Write-AutoLog '체크인 감지'
      Start-Auto 'start' $START_DELAY   # 잠금 화면이 사라진 뒤 시작
    }
    # 종료 감지 (남은 시간 0, 또는 [먼저 끝났어요]로 이용 중이 아니게 됨) → 종료 버튼 자동 클릭, 끝난 뒤 잠금
    $endKey = $null
    if ($v.mode -eq 'busy' -and $v.remain -le 0) { $endKey = $v.key }
    elseif ($v.mode -ne 'busy' -and $script:lastMode -eq 'busy') { $endKey = $script:lastBusyKey }
    if ($endKey -and $AUTO_END -and -not $script:autoEndDone[$endKey]) {
      $script:autoEndDone[$endKey] = 1
      Write-AutoLog ("이용 종료 감지 ({0})" -f $(if ($v.mode -eq 'busy') { '시간 끝남' } else { '먼저 끝났어요 / 서버 종료' }))
      $script:ending = $true
      Start-Auto 'end' 1.0
    }
    if ($v.mode -eq 'busy') { $script:lastBusyKey = $v.key }
    $script:lastMode = $v.mode
    if ($script:endSent -and ($v.mode -ne 'busy' -or ($now - $script:endSent).TotalSeconds -gt 20)) { $script:endSent = $null }

    if ($script:endSent) {
      Set-Mode 'ending' "${Bay}번 타석 · 종료 처리 중…" '#b9c2b8' '#15241b' '' ''
    } elseif ($v.mode -eq 'busy') {
      # 체크인 됨 → 작은 타이머
      if ($v.remain -le 0) {
        Set-Mode 'end' "${Bay}번 타석 · 이용 시간 종료" '#ffffff' '#a4493f' '00:00' '#ffffff'
        if (-not $script:said["$($v.key)e"]) { $script:said["$($v.key)e"] = 1; Say "$(Get-BayWord $Bay)번 타석 이용시간이 종료되었습니다. 이용해 주셔서 감사합니다." }
      } elseif ($v.warn) {
        Set-Mode 'warn' "${Bay}번 타석 · 곧 종료" '#15241b' '#e3a93c' (Format-MMSS $v.remain) '#15241b' $true
        if (-not $script:said["$($v.key)w"]) { $script:said["$($v.key)w"] = 1; Say "$(Get-BayWord $Bay)번 타석, 종료 $(Format-Dur $v.warnSec) 전입니다." }
      } elseif ($v.prep -gt 0) {
        Set-Mode 'busy' "${Bay}번 타석 · $($v.prep)초 후 시작" '#e6c877' '#0e3b24' (Format-MMSS $v.remain) '#ffffff' $true
      } else {
        Set-Mode 'busy' "${Bay}번 타석 · 남은 시간" '#e6c877' '#0e3b24' (Format-MMSS $v.remain) '#ffffff' $true
      }
    } elseif ($script:ending) {
      # 종료 버튼 자동 클릭 중 — 끝나면 잠금
      Set-Mode 'ending' "${Bay}번 타석 · 정리 중…" '#b9c2b8' '#15241b' '' ''
    } elseif ($staff) {
      # 직원이 잠금을 풀어 둔 상태
      $left = [int][math]::Ceiling(($script:staffUntil - $now).TotalMinutes)
      Set-Mode 'staff' "${Bay}번 타석 · 직원 해제 중 (${left}분)" '#cfe0f5' '#24405f' '' ''
    } elseif (-not $LOCK_SCREEN) {
      $t = if ($v.mode -eq 'held') { '입장 대기 중' } else { '이용 가능' }
      Set-Mode $v.mode "${Bay}번 타석 · $t" '#b9d8c2' '#15241b' '' ''
    } elseif ($v.mode -eq 'held') {
      Show-Lock "${Bay}번 타석 · 입장 대기" '호출된 고객님은 입구 태블릿에서 [입장 시작]을 눌러 주세요' '입장을 시작하면 이 화면이 사라지고 이용 시간이 시작됩니다.' 'held'
    } elseif ($v.mode -eq 'none') {
      Show-Lock "${Bay}번 타석" '현재 운영하지 않는 타석입니다' '다른 타석을 이용해 주세요.' 'none'
    } else {
      Show-Lock "${Bay}번 타석" '입구 태블릿에서 체크인 후 이용해 주세요' '체크인하면 이 화면이 사라지고 이용 시간이 시작됩니다.' 'free'
    }
  } catch {}
})
$form.add_Shown({
  $timer.Start()
  if ($AUTO_BOOT -and -not $NoBoot -and ((Read-AutoPoints 'boot').Count -gt 0)) {
    if ($BOOT_CHECK_COLOR) { Start-Auto 'boot' 3 $BOOT_WAIT } else { Start-Auto 'boot' $BOOT_DELAY 10 }
  }
})
$form.add_FormClosed({ try { [BayNative]::ShowCursor() } catch {}; $timer.Stop(); $shared.stop = $true; if ($speaker) { $speaker.Dispose() } })
[System.Windows.Forms.Application]::EnableVisualStyles()
[System.Windows.Forms.Application]::Run($form)
exit $script:exitCode
# BAY_TIMER_END
