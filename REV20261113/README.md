# REV20261113

2026년 11월 13일 생성한 제작용 파일을 기준으로 정리한 회전 디스플레이 하드웨어 리비전이다. 12월에 진행한 시뮬레이션 및 결과 사진도 함께 보관한다.

조립 전 [사진으로 따라가는 조립 순서](BUILD.md)에서 홀 센서와 Nano의 납땜 순서를 확인한다.

## 제작 순서

1. 아래 표의 Gerber ZIP 3개로 보드를 준비한다.
2. 구매표의 부품 번호를 아래 주문 전 확인 사항과 대조한다.
3. [조립 사진](BUILD.md)을 따라 실장하고 Nano 장착 전에 [펌웨어](firmware/README.md)를 올린다.
4. 모터를 끈 채 [전압과 홀 센서](BUILD.md)를 확인하고 [웹 화면에서 이미지](firmware/README.md)를 선택한다.

## 필수 PCB 3종

한 대에 각 1장씩 필요하다. 부품 구매는 [구매 명세서](BOM_Purchase.xlsx), 보드별 부품 번호와 수량은 각 보드의 BOM을 참고한다.

| 보드 | 부품 목록 | 제작 파일 |
| --- | --- | --- |
| [전원 및 송신 코일](RD40_PS_V1/) | [BOM](RD40_PS_V1/BOM.csv) | [Gerber](RD40_PS_V1/gerbers/gerber_PS.zip) |
| [디스플레이](RD40_display_V1/) | [BOM](RD40_display_V1/BOM.csv) | [Gerber](RD40_display_V1/gerbers/gerber_display.zip) |
| [수신 코일](Sek_Coil_V2/) | PCB 권선 | [Gerber](Sek_Coil_V2/gerbers/gerber_sek_coil.zip) |

## 주문 전 확인 사항

- 구매표의 전원부 25번은 RD40_PS_V1, 디스플레이 36번은 Sek_Coil V2다. 디스플레이 35번의 HiRes POV nano V8 대신 위 표의 **RD40_display_V1** 제작 파일을 사용한다.
- 전원부 26번 tray는 원본의 허브 고정용 PCB다. 3장 구성에서는 허브에 회전판을 고정할 방법을 먼저 확인한다. [원본 조립 사진](media/assembly/figure16.jpeg)
- 전원 보드의 SW1과 U1–U6은 구매표에 별도 항목이 없다. [전원 보드 BOM](RD40_PS_V1/BOM.csv)에서 스위치와 2 mm 핀 6개를 확인한다.
- 디스플레이 U7은 구매표에 A1104EUA-T, PCB에 A3144로 표시된다. 실제 장착 모델은 미확인이다. 부품을 주문하기 전에 핀 배열을 확인한다. LED는 40개, 정류용 쇼트키 다이오드는 4개다.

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

위 표는 당시 전원·디스플레이 보드의 주문 화면 기준이다. **수신 코일**은 [Gerber 작업 파일](Sek_Coil_V2/gerbers/Sek_Coil%20V2-job.gbrjob) 기준 98.15 × 98.15 mm, 2층, 두께 1.6 mm, 동박 35 µm다. 표면 처리는 주문 전에 확인한다.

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
