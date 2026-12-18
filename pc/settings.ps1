# ===== 타석 PC 공용 설정 =====
# 이 파일을 GitHub 의 bay 폴더에 올려 두면 타석 PC 4대가 몇 분 안에 자동으로 받아 적용합니다.
# (이용 중인 타석은 이용이 끝난 뒤 적용) — 바꾸고 싶은 줄의 값만 고쳐서 저장하면 됩니다.
# 여기 없는 항목은 bay_timer.ps1 안의 기본값을 씁니다.

# 직원
$STAFF_PIN         = '0000'  # 직원 비밀번호 — ※ 이 파일은 주소를 아는 사람은 볼 수 있음. 걱정되면 이 줄을 지우고 PC마다 '로컬설정.ps1' 에 적기
$STAFF_UNLOCK_MIN  = 30      # 직원이 잠금을 풀면 몇 분 동안 풀어 둘지

# 잠금 화면 테마 — 'christmas' 또는 'newyear' 로 바꾸면 4대 모두 전환
$LOCK_THEME  = 'christmas'
$NY_YEAR     = '2027 정미년'
$NY_GREETING = '새해 복 많이 받으세요'
$NY_SUB      = '원하시는 모든 일 이루시고 건강한 한 해 되시길 바랍니다'

# 화면
$OPACITY    = 1.0            # 작은 타이머 투명도: 1.0 = 불투명
$TXT_END    = '타석이용 종료하기'   # 이용 중 종료 버튼 글자
$LOCK_SNOW  = $true          # 잠금 화면 눈 (새해 테마는 매화 꽃잎)
$SANTA_SEC  = 45             # 산타 지나가는 간격(초), 0 = 끔

# 자동 클릭
$START_DELAY      = 0.7      # 체크인 알아챈 뒤 첫 버튼까지 (초)
$AUTO_WAIT        = 0.8      # 버튼 사이 (초)
$AUTO_RECHECK     = 1.2      # 누른 뒤 화면 바뀌었는지 확인까지 (초) — 한 번 더 누르면 늘리기
$AUTO_TOL         = 60       # 색 비교 허용치
$BOOT_CHECK_COLOR = $true    # 처음 켜기 Skip: 버튼이 뜰 때까지 기다렸다 누름
$HIDE_CURSOR      = 'auto'   # 마우스 커서: 'auto' = 자동 클릭 동안만 숨김 / 'always' = 항상 숨김 / 'never' = 안 숨김

# 서버
$POLL_SEC   = 10             # 서버 확인 주기 (초)
$UPDATE_MIN = 5              # 새 버전·설정 확인 주기 (분)
