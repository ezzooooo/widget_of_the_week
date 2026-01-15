# TechCheck 디자인 사양서

## 📱 스크린샷

![상품목록페이지](./screenshot.png)

## 🎨 디자인 시스템

### 색상 팔레트

```
Primary Background: #FFFFFF (White)
Text Primary:       #1F2937 (Dark Gray)
Border Color:       #E5E7EB (Light Gray)
Secondary/Accent:   #2ECC71 (Green - 인증마크)
```

### 타이포그래피

| 용도        | 폰트       | 크기 | 굵기           |
| ----------- | ---------- | ---- | -------------- |
| 상품명      | Pretendard | 16px | Regular (400)  |
| 가격        | Pretendard | 16px | Bold (700)     |
| 상태바 시간 | SF Pro     | 17px | Semibold (590) |

## 📐 레이아웃 스펙

### 전체 화면

- 디바이스: iPhone (375 x 812)
- 상태바 높이: 50px
- 헤더 높이: 48px
- 콘텐츠 시작: top 123px

### 그리드 시스템

- 좌우 패딩: 16px
- 콘텐츠 너비: 343px (375 - 32)
- 열 개수: 2
- 열 간격: 12px
- 개별 카드 너비: 165.5px

### 상품 카드

```
┌─────────────────────────┐
│  ┌───────────────────┐  │
│  │                 ♡ │  │ ← 이미지 (165.5 x 157)
│  │     [이미지]      │  │   border-radius: 5px
│  │                   │  │   padding: 11px 12px
│  └───────────────────┘  │
│  상품명 ✓               │ ← 16px, Regular
│  1,000,000원            │ ← 16px, Bold
└─────────────────────────┘
```

### FAB (Floating Action Button)

- 위치: 우측 하단
- 크기: 72 x 72px
- 좌표: (292, 727)
- 아이콘: Plus circle solid

## 🔧 컴포넌트 목록

### 1. StatusBarIPhone

- iOS 상태바 컴포넌트
- 시간, 셀룰러, WiFi, 배터리 표시

### 2. NavigationHeader

- 로고: TechCheck (151.6 x 22)
- 액션 버튼: 좋아요, 장바구니

### 3. ProductCard

- 이미지 + 좋아요 버튼
- 상품명 (+ 선택적 인증마크)
- 가격

### 4. ProductGrid

- 2열 그리드 레이아웃
- 반응형 대응 필요

### 5. FloatingAddButton

- 상품 등록 FAB

## 📦 에셋 목록

### 아이콘

| 이름                      | 용도            | 크기  |
| ------------------------- | --------------- | ----- |
| line-md:heart-twotone     | 좋아요 (비활성) | 18x18 |
| line-md:heart-filled      | 좋아요 (활성)   | 18x18 |
| mdi:heart                 | 헤더 좋아요     | 24x24 |
| uil:cart                  | 장바구니        | 24x24 |
| iconoir:plus-circle-solid | FAB             | 72x72 |
| Vector (checkmark)        | 인증마크        | 14x14 |

### 이미지

- 상품 이미지 6개 (맥북, 그래픽카드, 게이밍 컴퓨터, 경복궁, 갤럭시폴드, 램)

## 🔄 상태 관리

### 좋아요 상태

- `heart-twotone`: 좋아요 안 함 (빈 하트)
- `heart-filled`: 좋아요 함 (채워진 하트, 빨간색)

### 상품 데이터 구조

```dart
class Product {
  final String id;
  final String name;
  final int price;
  final String imageUrl;
  final bool isLiked;
  final bool isVerified; // 인증마크 표시 여부
}
```

## 📝 구현 노트

1. **반응형 대응**: 현재 디자인은 375px 기준이나, 태블릿/데스크톱에서는 3-4열로 확장 필요

2. **이미지 비율**: 상품 이미지는 166:157 ≈ 1.06:1 비율 유지

3. **무한 스크롤**: 상품 목록은 스크롤 가능해야 하며, 페이지네이션 또는 무한 스크롤 구현 필요

4. **FAB 위치**: SafeArea 고려하여 하단 여백 조정 필요
