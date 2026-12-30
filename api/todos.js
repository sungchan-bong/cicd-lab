const todos = [
  { id: 1, title: '장보기', done: true },
  { id: 2, title: '운동하기', done: false },
  { id: 3, title: 'CI 배우기', done: false },
];

const left = (list) => list.filter((t) => !t.done).length;

module.exports = { todos, left };
