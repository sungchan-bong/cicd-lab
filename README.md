# cicd-lab

CI/CD 연습용 저장소입니다. 할 일 API 하나와, 그 API 를 쓰는 iOS 앱의 코드 일부가 있습니다.
데이터는 모두 지어낸 예시입니다. 비밀 값과 회사 정보는 넣지 않습니다.

- `api/` 서버와 테스트: `node --test api/*.test.js`
- `ios/` 이미 설치된 앱이 쓰는 코드: 서버를 켜고 `swift test --package-path ios`
- `.github/workflows/pipeline.yml` 테스트 → image → 승인 → 배포
