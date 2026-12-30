import XCTest
import TodoApp

final class OldAppTests: XCTestCase {
    // 새 서버를 실제로 켜 두고, 앱 1.0 의 코드로 읽어 본다.
    func testOldAppCanReadNewServer() async throws {
        let list = try await loadTodos(from: URL(string: "http://localhost:8080")!)
        XCTAssertEqual(list.items.first?.title, "장보기")
    }
}
