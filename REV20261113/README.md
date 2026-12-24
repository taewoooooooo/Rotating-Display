# REV20261113

2026년 11월 13일 생성한 제작용 파일을 기준으로 정리한 회전 디스플레이 하드웨어 리비전이다. 12월에 진행한 시뮬레이션 및 결과 사진도 함께 보관한다.

조립 전 [사진으로 따라가는 조립 순서](BUILD.md)에서 홀 센서와 Nano의 납땜 순서를 확인한다.

## 필수 PCB 3종

한 대에 각 1장씩 필요하다. 부품 구매는 [구매 명세서](BOM_Purchase.xlsx), 보드별 부품 번호와 수량은 각 보드의 BOM을 참고한다.

| 보드 | 부품 목록 | 제작 파일 |
| --- | --- | --- |
| [전원 및 송신 코일](RD40_PS_V1/) | [BOM](RD40_PS_V1/BOM.csv) | [Gerber](RD40_PS_V1/gerbers/gerber_PS.zip) |
| [디스플레이](RD40_display_V1/) | [BOM](RD40_display_V1/BOM.csv) | [Gerber](RD40_display_V1/gerbers/gerber_display.zip) |
| [수신 코일](Sek_Coil_V2/) | PCB 권선 | [Gerber](Sek_Coil_V2/gerbers/gerber_sek_coil.zip) |

## Board parameters

| Parameter | Power supply | Display |
| --- | --- | --- |
| Board dimensions | 130 × 130 mm | 120 × 120 mm |
| Copper layers | 2 | 2 |
| Board material | FR-4 | FR-4 |
| Board thickness | 1.6 mm | 1.6 mm |
| Outer copper | 1 oz | 1 oz |
| Surface finish | Lead-free HASL | Lead-free HASL |
| Assembly | Manual | Manual |

위 값은 당시 제작 주문 화면에서 확인한 설정이다.

## Design outputs

| File / folder | Description |
| --- | --- |
| [RD40_PS_V1/](RD40_PS_V1/) | 고정측 전원 및 송신 코일 PCB |
| [RD40_display_V1/](RD40_display_V1/) | 회전측 디스플레이 PCB |
| [Sek_Coil_V2/](Sek_Coil_V2/) | 회전부 수신 코일 PCB |
| [BOM_Purchase.xlsx](BOM_Purchase.xlsx) | 2026-11-08 부품 구매 명세서 |
| [firmware/](firmware/) | 실제 업로드 작업에 사용된 두 PlatformIO 프로젝트 및 저장된 빌드 산출물 |
| [simulation/](simulation/) | LTspice 모델, 송수신 파형 및 분석 자료 |
| [media/](media/) | 시제품과 출력 결과 사진 |
| [additional-hardware/](additional-hardware/) | 트레이 설계 |
| [hardware-libraries/](hardware-libraries/) | 기존 PCB에서 추출한 풋프린트와 대응표 |

## Operating principle

12 V DC 입력 → Royer형 인버터 → PCB 송신 권선 → 자기 결합 → 회전부 수신 권선 → 브리지 정류 및 전압 조정 → Arduino Nano·ESP8266 및 LED 구동 회로.

홀 센서는 자석을 감지하여 회전 위치 기준을 제공한다. Nano가 LED 점등 타이밍을 제어하고 ESP8266의 웹 인터페이스에서 표시 모드와 이미지를 선택한다.

제작 자료의 확인 범위는 [VERIFICATION.md](VERIFICATION.md)에 있다. 회전부 조립과 실장 전에는 구매 부품의 규격 및 실제 부품 배치를 확인한다.
