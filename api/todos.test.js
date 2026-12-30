const test = require('node:test');
const assert = require('node:assert');
const { todos, left } = require('./todos');

test('끝나지 않은 할 일만 센다', () => {
  assert.strictEqual(left(todos), 2);
});

test('할 일이 없으면 0 이다', () => {
  assert.strictEqual(left([]), 0);
});
