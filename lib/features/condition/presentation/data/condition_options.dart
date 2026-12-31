// 운임 조건 관련 드롭다운 옵션 정의

// ─────────────────────────────────────────
// 2026년도 기간 상수 및 헬퍼
// ─────────────────────────────────────────

/// 2027년 1월 운영지침 기간 값
const kPeriod2027Jan = '2027-01-01~2027-01-31';

/// 2026년 11월 운영지침 기간 값
const kPeriod2026Nov = '2026-11-01~2026-11-30';

/// 2026년 8월 운영지침 기간 값
const kPeriod2026Aug = '2026-08-01~2026-08-31';

/// 2026년 2월 운영지침 기간 값 (기존 로직 - 지역 할증 미적용)
const kPeriod2026Feb = '2026-01-01~2026-01-31';

/// 2026년 4월 운영지침 기간 값 (신규 로직 - 지역 할증 적용)
/// API 호출 시에는 kPeriod2026Feb 와 동일한 값으로 정규화됩니다.
const kPeriod2026Apr = '2026-01-01~2026-01-31-apr';

/// 2026년 이후 개정 고시 기간 여부 (할증 옵션 및 2026 이후 로직 적용 대상)
bool isPeriod2026(String? period) {
  if (period == null || period.length < 4) return false;
  final year = int.tryParse(period.substring(0, 4));
  return year != null && year >= 2026;
}

/// 4월 운영지침인지 여부 (지역 기점 할증 계산 로직 활성화 여부)
bool isAprilGuideline(String? period) => period == kPeriod2026Apr;

/// [드롭다운 옵션 클래스]
class DropdownOption {
  final String value;
  final String label;
  final bool disabled;

  const DropdownOption({
    required this.value,
    required this.label,
    this.disabled = false,
  });
}

/// 앱 실행 및 초기화 시 기본으로 선택되는 기간 값
const kDefaultPeriod = kPeriod2027Jan;

/// 기본 선택 기간 옵션
DropdownOption get defaultPeriodOption => periodOptions.firstWhere(
  (opt) => opt.value == kDefaultPeriod,
  orElse: () => periodOptions.first,
);

// 드롭다운 옵션들
const periodOptions = [
  DropdownOption(value: kPeriod2027Jan, label: '2027년 01월 (01월 01일 ~ 진행중)'),
  DropdownOption(value: kPeriod2026Nov, label: '2026년 11월 (11월 01일 ~ 12월 31일)'),
  DropdownOption(value: kPeriod2026Aug, label: '2026년 08월 (08월 01일 ~ 10월 31일)'),
  // ─── 2026년 02월 공시 (두 가지 운영지침) ───
  // DropdownOption(
  //   value: kPeriod2026Apr, // 4월 운영지침: 첫 번째 = 앱 실행 시 기본 선택
  //   label: '2026년 02월 (02월 01일 ~ 진행중) 4월 운영지침',
  // ),
  DropdownOption(
    value: kPeriod2026Feb, // 2월 운영지침: 기존 계산 방식
    label: '2026년 02월 (02월 01일 ~ 07월 31일)',
  ),
  DropdownOption(
    value: '2022-07-01~2022-12-31',
    label: '2022년 07월 (07월 01일 ~ 12월 31일)',
  ),
  DropdownOption(
    value: '2022-04-01~2022-06-30',
    label: '2022년 04월 (04월 01일 ~ 06월 30일)',
  ),
  DropdownOption(
    value: '2022-02-18~2022-03-31',
    label: '2022년 02월 (02월 18일 ~ 03월 31일)',
  ),
  DropdownOption(
    value: '2021-12-01~2022-02-17',
    label: '2021년 12월 (12월 01일 ~ 02월 17일)',
  ),
  DropdownOption(
    value: '2021-09-01~2021-11-30',
    label: '2021년 09월 (09월 01일 ~ 11월 30일)',
  ),
  DropdownOption(
    value: '2021-06-01~2021-08-31',
    label: '2021년 06월 (06월 01일 ~ 08월 31일)',
  ),
  DropdownOption(
    value: '2021-01-01~2021-05-31',
    label: '2021년 01월 (01월 01일 ~ 05월 31일)',
  ),
];

const typeOptions = [
  DropdownOption(value: '', label: '유형 (필수 선택)'),
  DropdownOption(value: 'transport', label: '안전운송운임'),
  DropdownOption(value: 'driver', label: '운수사업자간운임'),
  DropdownOption(value: 'safe', label: '안전위탁운임'),
];

const sectionOptions = [
  DropdownOption(value: '', label: '구간 (필수 선택)'),
  DropdownOption(value: '', label: '(왕복-기점별)', disabled: true),
  DropdownOption(value: 'busan-north', label: '부산북항기점(왕복)'),
  DropdownOption(value: 'busan-new', label: '부산신항기점(왕복)'),
  DropdownOption(value: 'incheon', label: '인천항기점(왕복)'),
  DropdownOption(value: 'incheon-new', label: '인천신항기점(왕복)'),
  DropdownOption(value: 'incheon-intl', label: '인천항국제여객터미널기점(왕복)'),
  DropdownOption(value: 'gwangyang', label: '광양항기점(왕복)'),
  DropdownOption(value: 'pyeongtaek', label: '평택항기점(왕복)'),
  DropdownOption(value: 'ulsan-old', label: '울산구항기점(왕복)'),
  DropdownOption(value: 'ulsan-new', label: '울산신항기점(왕복)'),
  DropdownOption(value: 'pohang', label: '포항항기점(왕복)'),
  DropdownOption(value: 'gunsan', label: '군산항기점(왕복)'),
  DropdownOption(value: 'masan', label: '마산항기점(왕복)'),
  DropdownOption(value: 'daesan', label: '대산항기점(왕복)'),
  DropdownOption(value: 'uiwang', label: '의왕ICD기점(왕복)'),
  DropdownOption(value: '', label: '(왕복-거리별)', disabled: true),
  DropdownOption(value: 'distance', label: '거리(KM)별 운임(왕복)'),
  DropdownOption(value: 'distance-incheon', label: '거리(KM)별-인천지역(왕복)'),
  DropdownOption(value: 'distance-pyeongtaek', label: '거리(KM)별-평택지역(왕복)'),
  DropdownOption(value: '', label: '(편도)', disabled: true),
  DropdownOption(
    value: 'busan-north-oneway',
    label: '부산북항기점(편도, 공컨테이너 장치장: 의왕ICD)',
  ),
  DropdownOption(
    value: 'busan-new-oneway',
    label: '부산신항기점(편도, 공컨테이너 장치장: 의왕ICD)',
  ),
  DropdownOption(
    value: 'gwangyang-oneway',
    label: '광양항기점(편도, 공컨테이너 장치장: 의왕ICD)',
  ),
];

// section label 가져오기 함수
String getSectionLabel(String value) {
  final option = sectionOptions.firstWhere(
    (opt) => opt.value == value,
    orElse: () => const DropdownOption(value: '', label: '알 수 없음'),
  );
  return option.label;
}
