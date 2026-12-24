# Rotating LED Display

무선전력전송 기반 잔상 효과(POV) 회전 LED 디스플레이. 고정부의 Royer형 인버터와 PCB 송신 코일이 회전부의 수신 코일에 전력을 전달하고, Arduino Nano와 ESP8266으로 회전 위치에 맞춰 LED 패턴을 출력한다.

![SPECS LAB prototype output](REV20261113/media/SPECS_LAB_frame_01.png)

**[사진으로 따라가는 조립 순서](REV20261113/BUILD.md)** · [PCB 주문 파일과 구매표](REV20261113/README.md)

[펌웨어 업로드와 첫 화면 출력](REV20261113/firmware/README.md)

## Required PCBs

회전 디스플레이 한 대를 제작하려면 다음 **3종의 PCB가 각각 1장씩, 총 3장** 필요하다.

| PCB | 역할 | KiCad 프로젝트 | PCB 편집 | 제작 안내 |
| --- | --- | --- | --- | --- |
| RD40 PS V1 | 고정부 전원 및 송신 코일 | [프로젝트](REV20261113/RD40_PS_V1/hardware/RD40_PS_V1.kicad_pro) | [PCB](REV20261113/RD40_PS_V1/hardware/RD40_PS_V1.kicad_pcb) | [안내](REV20261113/RD40_PS_V1/README.md) |
| RD40 Display V1 | 회전부 정류 및 LED 제어 | [프로젝트](REV20261113/RD40_display_V1/hardware/RD40_display_V1.kicad_pro) | [PCB](REV20261113/RD40_display_V1/hardware/RD40_display_V1.kicad_pcb) | [안내](REV20261113/RD40_display_V1/README.md) |
| Sek Coil V2 | 회전부 무선전력 수신 코일 | [프로젝트](REV20261113/Sek_Coil_V2/hardware/Sek_Coil%20V2.kicad_pro) | [PCB](REV20261113/Sek_Coil_V2/hardware/Sek_Coil%20V2.kicad_pcb) | [안내](REV20261113/Sek_Coil_V2/README.md) |GitHub에서 저장소를 클론한 뒤 KiCad에서 해당 보드의 프로젝트 파일을 연다. 배선이나 코일 패턴만 편집하려면 PCB 파일을 직접 열면 된다. 디스플레이와 수신 코일 회로도는 구형 .sch 형식으로 보관했다. KiCad 프로그램은 [공식 다운로드](https://www.kicad.org/download/)에서 설치한다.

## Hardware revisions

| Revision | Description | Design files |
| --- | --- | --- |
| REV20261113 | 2026-11-13 PCB 제작용 출력 기준, 2026년 종합설계 시제품 | [Revision documentation](REV20261113/README.md) |

이 프로젝트는 RD40 공개 설계를 바탕으로 제작·분석하였다. RD40 원본 자료의 라이선스는 [LICENSE-RD40.txt](LICENSE-RD40.txt)에 보존되어 있다. 연구실 프로젝트의 작업 범위는 부품 선정, PCB 제작 및 조립, 펌웨어 업로드, 구동 확인, 무선전력전송 회로 분석 및 시뮬레이션이다.

## References

- [lhm0/rotating_display (RD40)](https://github.com/lhm0/rotating_display) — Ludwin Monz의 원본 회전 디스플레이 설계 및 펌웨어.

## Repository contents

- [Power supply board](REV20261113/RD40_PS_V1/README.md)
- [Rotating display board](REV20261113/RD40_display_V1/README.md)
- [Receiver coil board](REV20261113/Sek_Coil_V2/README.md)
- [Firmware](REV20261113/firmware/README.md)
- [Simulation and results](REV20261113/simulation/README.md)
- [Prototype media](REV20261113/media/README.md)
- [Verification and provenance](REV20261113/VERIFICATION.md)
