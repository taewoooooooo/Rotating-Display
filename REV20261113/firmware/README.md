# Firmware

프로젝트 구동 시험에서 사용한 PlatformIO 작업 폴더의 소스와 당시 남아 있는 빌드 산출물을 보관한다.

| Project | Target | Build outputs |
| --- | --- | --- |
| [RD40_Arduino_nano](RD40_Arduino_nano/) | Arduino Nano ATmega328P, `nanoatmega328` | [firmware.hex](RD40_Arduino_nano/build/firmware.hex) |
| [RD40_ESP8266](RD40_ESP8266/) | ESP-01S, `esp01_1m`, LittleFS | [firmware.bin](RD40_ESP8266/build/firmware.bin), [littlefs.bin](RD40_ESP8266/build/littlefs.bin) |

## Build and upload

각 폴더를 PlatformIO 프로젝트로 열어 `pio run`으로 빌드할 수 있다. 해당 보드를 연결해 `pio run -t upload`를 수행하고, ESP8266 프로젝트에서는 웹 인터페이스 자료를 `pio run -t uploadfs`로 LittleFS에 기록한다. 실제 업로드 시 부트 모드, 전압 및 연결 상태에 맞게 포트를 선택한다.

ESP-01S의 JP1은 프로그래밍 시 P 표시 쪽 두 핀, 일반 동작 시 반대쪽 두 핀을 연결했던 당시 작업 기록을 참고한다. Nano와 ESP-01S에는 각각 다른 펌웨어가 들어간다.

Nano의 최종 업로드 당시 6,420바이트 읽기 대조가 일치했다. ESP는 펌웨어와 웹 파일 업로드 후 휴대폰에서 RD40 웹 화면을 확인했다. 저장된 바이너리와 현재 장치 메모리의 재대조 시험은 수행하지 않았다.
