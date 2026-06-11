Game Mod Integrity Ledger DApp V2

핵심 흐름:
게임 모더가 모드 파일을 제출하면 SHA-256 해시를 추출하고, 발표용 악성 파일 위험 검사를 통과한 모드만 블록체인에 인증 등록합니다.
인증 등록 시 모더가 검증 플랫폼에 Sepolia 테스트 ETH 수수료를 지불합니다.
인증된 모드는 VERIFIED MOD 마크를 받습니다.

역할:
- Account 1: 검증 플랫폼 / 스마트컨트랙트 배포자 / 수수료 수신자
- Account 2: 모더 / 모드 제출자 / 수수료 결제자

파일:
- index.html: GitHub Pages에 올릴 발표용 사이트
- GameModIntegrityLedger.sol: Remix에서 Sepolia에 배포할 스마트컨트랙트
- 발표_준비_순서.txt: 발표 준비 단계

주의:
브라우저 단독으로 실제 백신 수준의 악성코드 검사는 불가능합니다.
현재 검사는 발표용 데모 로직이며, 실제 서비스는 서버에서 ClamAV, YARA, VirusTotal API 등을 연동해야 합니다.
