# Firmware

프로젝트 구동 시험에서 사용한 PlatformIO 작업 폴더의 소스와 당시 남아 있는 빌드 산출물을 보관한다.

| Project | Target | Build outputs |
| --- | --- | --- |
| [RD40_Arduino_nano](RD40_Arduino_nano/) | Arduino Nano ATmega328P, `nanoatmega328` | [firmware.hex](RD40_Arduino_nano/build/firmware.hex) |
| [RD40_ESP8266](RD40_ESP8266/) | ESP-01S, `esp01_1m`, LittleFS | [firmware.bin](RD40_ESP8266/build/firmware.bin), [littlefs.bin](RD40_ESP8266/build/littlefs.bin) |

## 1. Nano 업로드

VS Code에서 PlatformIO를 설치하고 [Nano 프로젝트](RD40_Arduino_nano/)를 연다. 기판에 납땜하기 전에 Nano만 USB로 연결한다. PlatformIO 터미널에서 프로젝트 폴더를 기준으로 실행한다.

```sh
pio run
pio run -t upload
```

업로드 성공 후 USB를 분리한다. [조립 안내](../BUILD.md)에 따라 홀 센서를 먼저 장착한 뒤 Nano를 납땜한다.

## 2. ESP-01S 연결

모터를 끄고 전원을 분리한 상태에서 디스플레이 보드의 **FT232 표시가 있는 U1**에 3.3 V 신호를 쓰는 USB–시리얼 어댑터를 연결한다. 핀 번호는 [PCB 설계](../RD40_display_V1/hardware/RD40_display_V1.kicad_pcb) 기준이다.

| 어댑터 | U1 | ESP-01S |
| --- | --- | --- |
| RX | 2 | TX |
| TX | 3 | RX |
| GND | 6, GND 표시 쪽 끝 | 공통 접지 |

U1의 4번은 PCB에서 연결되지 않는다. 어댑터 VCC는 연결하지 않는다. JP1을 P 표시 쪽 두 핀에 꽂고 전원 보드에 12 V를 공급한다. ESP의 3.3 V 전원을 확인하고 SW1을 눌러 프로그래밍 모드로 재시작한다.

## 3. ESP 펌웨어와 웹 파일 업로드

[ESP8266 프로젝트](RD40_ESP8266/)를 열고 아래 명령을 실행한다. 포트가 여러 개라면 각 업로드 명령 끝에 실제 포트를 지정한다. 예를 들어 Windows에서는 `--upload-port COM5`처럼 입력한다.

```sh
pio run -t upload
pio run -t uploadfs
```

두 번째 명령은 웹 화면과 이미지 파일을 LittleFS에 기록한다. 기존 설정과 이미지가 덮어써질 수 있다. 연결이 안 되면 JP1 위치를 확인하고 SW1을 눌러 다시 시도한다. 완료 후 전원과 어댑터를 분리하고 JP1을 P 반대쪽 두 핀으로 옮긴다.

## 4. 첫 화면 출력

1. 모터는 정지시킨 채 전원을 켠다. 저장된 Wi-Fi 연결이 없으면 휴대폰에서 **RD40** 네트워크에 접속하고 브라우저에서 [192.168.4.1](http://192.168.4.1/)을 연다.
2. [specs.png](../media/specs.png)를 휴대폰에 저장한다. 웹 화면의 **image manager → load image**에서 파일을 선택하고 **save .rd40**을 누른다.
3. 목록에 `specs.rd40`이 나타나면 이름을 길게 누르고 **select image → done**을 선택한다. 메인 화면에서 **image**를 선택한다. 목록에 파일이 안 보이면 짧은 영문 파일명으로 다시 시도한다.
4. [조립 및 정지 상태 검사](../BUILD.md)를 마친 뒤 저속에서 SPECS LAB 글자를 확인한다. [구동 사진](../media/README.md)

## 확인 기록

당시 Nano는 업로드 후 6,420바이트를 읽어 대조했고 ESP는 휴대폰으로 웹 화면을 확인했다. 별도 복사본에서 재빌드한 Nano HEX와 ESP BIN은 저장된 파일과 일치했다. LittleFS는 빌드에 성공했지만 저장된 이미지와 해시가 달랐다. 원인은 미확인이다.
