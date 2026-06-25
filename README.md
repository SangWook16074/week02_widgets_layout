# Week 02 · 위젯 & 레이아웃

<!-- repo-banner -->
> 📦 이 저장소는 [**Flutter 12주 코드랩**](https://github.com/SangWook16074) 시리즈의 한 챕터입니다.
> 루트 저장소에서 git submodule로 묶여 있으며, 단독으로도 실행됩니다.
>
> ```bash
> flutter pub get && flutter run
> ```

## 🎯 목표

- Flutter UI는 **위젯을 중첩**해서 만든다는 것을 체득한다
- `Column`(세로) · `Row`(가로) · `Stack`(겹침)으로 화면을 배치한다
- `Container` · `Padding` · `SizedBox` · `Card`로 여백과 모양을 다듬는다
- 작은 위젯(`_Stat`)을 만들어 **재사용**하는 감각을 익힌다

결과물: **프로필 카드** 화면 (배너 + 아바타 + 통계 + 소개 카드)

## 🧰 사전 준비

```bash
flutter pub get
```

---

## 🪜 단계별 따라가기

전체 구조는 [`lib/main.dart`](lib/main.dart)에 있습니다. 세 조각으로 나뉩니다.

```
ProfilePage (Scaffold + 스크롤)
  └─ Column
       ├─ ProfileHeader   ← Stack: 배너 위에 아바타 겹치기
       ├─ StatsRow        ← Row: 게시물/팔로워/팔로잉 가로 배치
       └─ AboutCard       ← Card + Column: 소개 + 태그
```

### 1단계 — Column으로 세로 쌓기

`ProfilePage`의 body는 `Column`입니다. 자식들을 위에서 아래로 쌓습니다.

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.stretch, // 가로로 꽉 채움
  children: [ ProfileHeader(), SizedBox(height: 16), StatsRow(), ... ],
)
```

- `mainAxisAlignment` = **주축**(Column이면 세로) 정렬
- `crossAxisAlignment` = **교차축**(Column이면 가로) 정렬
- `SizedBox(height: 16)` = 자식 사이의 **간격**

> ⚠️ **흔한 오류** — `Column`이 화면보다 길면 노란/검은 줄무늬(overflow) 경고가 납니다.
> `SingleChildScrollView`로 감싸면 스크롤되어 해결됩니다. (이미 적용돼 있어요.)

### 2단계 — Stack으로 겹쳐 그리기

`ProfileHeader`는 배너 위에 아바타를 **겹쳐** 놓습니다.

```dart
Stack(
  alignment: Alignment.bottomCenter,
  clipBehavior: Clip.none,        // 영역 밖으로 삐져나와도 안 잘림
  children: [
    Container(height: 120, ...),  // 배너 (먼저 그려짐 = 아래층)
    Positioned(bottom: -32, child: CircleAvatar(...)), // 아바타 (위층)
  ],
)
```

- `Stack`의 자식은 **나중에 올수록 위에** 그려집니다.
- `Positioned`로 자식의 위치를 픽셀 단위로 조정합니다(`bottom: -32` = 아래로 삐져나옴).

### 3단계 — Row로 가로 배치 + 재사용 위젯

`StatsRow`는 통계 3개를 가로로 균등 배치합니다.

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly, // 균등 분배
  children: [ _Stat(label: '게시물', value: '24'), ... ],
)
```

`_Stat`은 "숫자 위, 라벨 아래"를 그리는 작은 위젯입니다. 똑같은 모양을 3번
복붙하지 않고 **위젯 하나로 추출**해 재사용했습니다.

> ✅ **체크포인트** — 같은 UI가 반복되면 `class _Xxx extends StatelessWidget`으로
> 빼세요. 이게 Flutter에서 "컴포넌트를 만든다"의 의미입니다.

### 4단계 — Card · Padding · Chip

`AboutCard`는 `Card`(그림자 있는 둥근 상자) 안에 `Padding`으로 여백을 주고
`Column`으로 내용을 쌓은 뒤, `Chip`으로 태그를 표시합니다.

> 💡 **여백 3총사**: `Padding`(안쪽 여백), `SizedBox`(고정 간격),
> `Container`의 `margin`(바깥 여백). 상황에 맞게 골라 쓰세요.

---

## ▶️ 실행

```bash
flutter run
```

확인할 것:
- 배너 아래로 둥근 아바타가 살짝 내려와 겹쳐 보인다
- 게시물/팔로워/팔로잉이 가로로 균등하게 놓인다
- 소개 카드와 `#Flutter` 등 태그가 보인다

`r`(핫 리로드)로 색·간격을 바꿔가며 레이아웃 감각을 익혀보세요.

> ℹ️ 테스트는 12주차부터 도입합니다. 지금은 `flutter analyze`와 실행으로 확인하세요.

---

## 🚀 도전 과제

1. `StatsRow`에 "좋아요" 통계를 하나 더 추가해보세요.
2. `AboutCard`에 이메일 줄을 `Row(children: [Icon(Icons.email), Text(...)])`로 추가해보세요.
3. 아바타를 탭하면 `SnackBar`가 뜨게 만들어보세요.
   (힌트: `GestureDetector`나 `InkWell`로 감싸기)

> 다음 주(03)에서는 `TextField`로 **입력**을 받고, `ListView`로 **목록**을 그리고,
> `Navigator`로 **화면을 전환**합니다.
