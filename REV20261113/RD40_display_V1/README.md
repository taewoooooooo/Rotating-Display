# RD40 Display V1 — Rotating Display Board

회전부의 수신 전력 정류 및 전압 조정 회로, Arduino Nano, ESP-01S, 홀 센서 및 LED 구동 회로를 포함한다.

![PCB top](PCB_3D_Top.png)
![PCB bottom](PCB_3D_Bottom.png)

| File | Description |
| --- | --- |
| [Schematics.pdf](Schematics.pdf) | 원본 회로도 PDF |
| [BOM.csv](BOM.csv) | PCB 배치 목록에서 추출한 BOM |
| [PickPlace.csv](PickPlace.csv) | PCB에서 추출한 좌표, mm 단위 |
| [PCB_layers.pdf](PCB_layers.pdf) | 동박, 마스크, 실크 레이어 PDF |
| [gerbers/](gerbers/) | 실제 제작 당시 생성된 Gerber ZIP과 개별 Gerber 및 드릴 파일 |
| [hardware/](hardware/) | KiCad PCB 및 레거시 회로도 원본 |

기판 크기 120 × 120 mm, 2층, 1.6 mm, 1 oz. `LED_line`과 같은 복합 풋프린트는 BOM에서 단일 PCB 배치로 표시되므로 개별 LED 구매 수량은 [구매 명세서](../BOM_Purchase.xlsx)를 참고한다. PCB는 수동 실장 방식으로 제작하였으며 좌표 파일은 참고용이다.
