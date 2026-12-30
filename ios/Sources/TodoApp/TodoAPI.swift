import Foundation

// 앱 1.0 에 들어간 코드. 이미 사용자 휴대폰에 설치돼 있어서 서버처럼 바로 고칠 수 없다.
public struct Todo: Decodable, Sendable {
    public let id: Int
    public let title: String
    public let done: Bool
}

public struct TodoList: Decodable, Sendable {
    public let left: Int
    public let items: [Todo]
}

public func loadTodos(from server: URL) async throws -> TodoList {
    let (data, _) = try await URLSession.shared.data(from: server.appending(path: "todos"))
    return try JSONDecoder().decode(TodoList.self, from: data)
}
