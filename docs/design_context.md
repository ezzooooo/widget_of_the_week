# TechCheck 상품목록페이지 디자인 컨텍스트

## Figma URL
https://www.figma.com/design/4pbAVapAht4Tmmw7hhywKF/Tech-Check?node-id=28-86&m=dev

## 페이지 정보
- **페이지명**: 상품목록페이지 (list_page)
- **Node ID**: 28:86
- **크기**: 375 x 812 (iPhone 기준)

## 디자인 토큰

### 색상
| 이름 | 값 |
|------|------|
| White | #FFFFFF |
| Text Primary | #1F2937 |
| Secondary-color/500 | #2ECC71 |
| Border | #E5E7EB |

### 타이포그래피
| 이름 | 설정 |
|------|------|
| Body/Primary | Font(family: "Pretendard", style: Regular, size: 16, weight: 400) |

## 컴포넌트 구조

### 1. Status Bar (iOS)
- 높이: 50px
- 배경: White
- 시간 표시: SF Pro Semibold, 17px

### 2. 헤더 (Navigation Bar)
- 높이: 48px
- 좌측: TechCheck 로고 (151.6 x 22)
- 우측: 하트 아이콘 (24x24), 장바구니 아이콘 (24x24)
- 하단 테두리: #E5E7EB, 1px

### 3. 상품 그리드
- 패딩: 좌우 16px
- 열 개수: 2
- 열 간격: 12px
- 행 간격: 상품 간 간격

### 4. 상품 카드
- 너비: 165.5px (부모의 절반 - 간격)
- 구조:
  - 이미지 영역: 165.5 x 157px, border-radius: 5px
  - 좋아요 아이콘: 우측 상단, 18x18 (line-md:heart-twotone)
  - 상품명: Pretendard Regular, 16px, #1F2937
  - 가격: Pretendard Bold, 16px, #1F2937

### 5. FAB (Floating Action Button)
- 위치: 우측 하단 (right: 11, bottom: 13)
- 크기: 72 x 72px
- 아이콘: iconoir:plus-circle-solid

## 상품 목록 데이터

| 상품명 | 가격 | 좋아요 상태 |
|--------|------|-------------|
| 맥북 | 800,000원 | 빈 하트 + 인증마크 |
| 그래픽카드 | 1,600,000원 | 빈 하트 |
| 게이밍 컴퓨터 | 1,350,000원 | 빈 하트 |
| 경복궁 | 10,000원 | 채워진 하트 (좋아요됨) |
| 갤럭시폴드 | 400,000원 | 빈 하트 |
| 램 | 300,000원 | 빈 하트 |

## 생성된 React+Tailwind 코드 (참고용)

```jsx
const imgFrame204 = "http://localhost:3845/assets/aadd928bc2540e70ab4462f6f357c94c2268f0a9.png";
const imgFrame205 = "http://localhost:3845/assets/724c73175a8cd71dd6c2377390831b00de91ff5d.png";
const imgFrame206 = "http://localhost:3845/assets/f0c0af6839b2298c8863b3981cf2333283959f96.png";
const imgFrame207 = "http://localhost:3845/assets/c5dd23793103144090f0d146bccfb311880660a5.png";
const imgFrame208 = "http://localhost:3845/assets/1349cd35a0fa59e39f16c6265a44388b5ac9cdb7.png";
const imgFrame209 = "http://localhost:3845/assets/444a37957e7fa1a1663e116a1ea0afe7e1e0ee3a.png";
const img = "http://localhost:3845/assets/2f7af92a290b833d2dc02c2deffbd3cfb362cb8e.svg";
const img1 = "http://localhost:3845/assets/f7362d49a3a3be2994a501c3031ce41d8e27f562.svg";
const img2 = "http://localhost:3845/assets/146ff8f9e983bba6c0eef87deb916af7baef0c43.svg";
const imgLineMdHeartTwotone = "http://localhost:3845/assets/72d399f9e19ec48ffce7157da3f0c9ffd30ebd8f.svg";
const imgVector = "http://localhost:3845/assets/b97af7eb80611294d5ba2894e8c25023d67adf8a.svg";
const imgLineMdHeartFilled = "http://localhost:3845/assets/424b74d639116fb3dc005b2ab19a77d1b7eddb07.svg";
const imgGroup27 = "http://localhost:3845/assets/58b10e8ac819617577695d96397152dd68f5a75f.svg";
const img3 = "http://localhost:3845/assets/58412e4ac8d1aeab5c6d9140053bde4fe0247a67.svg";
const imgMdiHeart = "http://localhost:3845/assets/f7cf643d96c2ca071a7e5dd441cb8590d7e4fc8d.svg";
const imgUilCart = "http://localhost:3845/assets/76c65e02fd4d1bae7a021f3fc619cc424494b6d1.svg";

// ... (전체 React 컴포넌트 코드는 Figma MCP에서 생성됨)
```

## Flutter 변환 가이드

위 디자인을 Flutter로 구현할 때 참고사항:

1. **색상 정의**
```dart
const Color textPrimary = Color(0xFF1F2937);
const Color backgroundColor = Colors.white;
const Color borderColor = Color(0xFFE5E7EB);
const Color secondaryColor = Color(0xFF2ECC71);
```

2. **폰트 설정**
```dart
TextStyle productName = TextStyle(
  fontFamily: 'Pretendard',
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: Color(0xFF1F2937),
);

TextStyle productPrice = TextStyle(
  fontFamily: 'Pretendard',
  fontSize: 16,
  fontWeight: FontWeight.w700,
  color: Color(0xFF1F2937),
);
```

3. **반응형 그리드**
```dart
GridView.builder(
  padding: EdgeInsets.symmetric(horizontal: 16),
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 12,
    mainAxisSpacing: 16,
    childAspectRatio: 0.75,
  ),
  // ...
);
```
