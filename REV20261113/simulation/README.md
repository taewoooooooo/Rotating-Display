# Wireless power transfer simulation

- `RD_LED8_Mohan_TXCurrents_20ns.cir` — 발표에 사용한 송신 전류·수신 전압 분석의 LTspice netlist.
- `TX_RX_Waveforms_Steady.csv` / `.pdf` — 동일 시간축의 송신 권선 전류와 정류기 입력 전압 결과.
- `Plot_TX_RX_Waveforms_Steady.m` — CSV로 파형을 재생성하는 MATLAB 코드.
- `RD40_Royer_Inverter_Lf_Purple.png` — 회로 내 피드백 권선 설명 그림.
- `RD40_PCB_Coil_Windings.png` — PCB의 권선 배치 설명 그림.
- `drafts/` — 이전 모델 작업 파일.

현재 분석의 결과는 시뮬레이션이며 시제품의 실측 효율 또는 전달 전력을 나타내지 않는다. LTspice 설치의 표준 다이오드 및 BJT 라이브러리(`standard.dio`, `standard.bjt`)가 필요하고, 모델의 기타 의존 파일은 함께 보관했다. 이번 정리 작업에서 시뮬레이션을 재실행하지는 않았다.
