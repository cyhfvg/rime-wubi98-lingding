// 符号页字符。键位 id 与中文 26 键的格子相同，行列直接套用 keyboardLayout 的中文布局。
// 点击 text 显示、symbol 上屏。up / down 是上划和下划；没有这一侧就不写。
// 点按为英文，上划和下划为中文。数字行仍以数字为主键。
// 横屏分栏和中文键盘一样，不包含 ^_^，所以】只在竖屏出现。

{
  // 第一行: 数字，上划对齐美式数字上档
  q: { text: '1', symbol: '1', up: { text: '!', symbol: '!' }, down: { text: '+', symbol: '+' } },
  w: { text: '2', symbol: '2', up: { text: '@', symbol: '@' }, down: { text: '=', symbol: '=' } },
  e: { text: '3', symbol: '3', up: { text: '#', symbol: '#' } },
  r: { text: '4', symbol: '4', up: { text: '$', symbol: '$' }, down: { text: '￥', symbol: '￥' } },
  t: { text: '5', symbol: '5', up: { text: '%', symbol: '%' } },
  y: { text: '6', symbol: '6', up: { text: '^', symbol: '^' }, down: { text: '…', symbol: '……' } },
  u: { text: '7', symbol: '7', up: { text: '&', symbol: '&' } },
  i: { text: '8', symbol: '8', up: { text: '*', symbol: '*' } },
  o: { text: '9', symbol: '9', up: { text: '(', symbol: '(' } },
  p: { text: '0', symbol: '0', up: { text: ')', symbol: ')' } },

  // 第二行: 点按英文句读，上划中文，下划其余中文
  a: { text: ',', symbol: ',', up: { text: '，', symbol: '，' } },
  s: { text: '.', symbol: '.', up: { text: '。', symbol: '。' } },
  d: { text: '\\', symbol: '\\', up: { text: '、', symbol: '、' }, down: { text: '|', symbol: '|' } },
  f: { text: '?', symbol: '?', up: { text: '？', symbol: '？' } },
  g: { text: '!', symbol: '!', up: { text: '！', symbol: '！' } },
  h: { text: ':', symbol: ':', up: { text: '：', symbol: '：' } },
  j: { text: ';', symbol: ';', up: { text: '；', symbol: '；' } },
  k: { text: '"', symbol: '"', up: { text: '“', symbol: '“' }, down: { text: '‘', symbol: '‘' } },
  l: { text: "'", symbol: "'", up: { text: '”', symbol: '”' }, down: { text: '’', symbol: '’' } },
  m: {
    text: '-',
    symbol: '-',
    up: { text: '—', symbol: '—' },
    down: { text: '——', symbol: '——', fontSize: 8 },
  },

  // 第三行中间 6 键。^_^ 只在竖屏
  x: { text: '(', symbol: '(', up: { text: '（', symbol: '（' } },
  c: { text: ')', symbol: ')', up: { text: '）', symbol: '）' } },
  v: { text: '<', symbol: '<', up: { text: '《', symbol: '《' }, down: { text: '『', symbol: '『' } },
  b: { text: '>', symbol: '>', up: { text: '》', symbol: '》' }, down: { text: '』', symbol: '』' } },
  n: { text: '[', symbol: '[', up: { text: '【', symbol: '【' }, down: { text: '{', symbol: '{' } },
  '^_^': { text: ']', symbol: ']', up: { text: '】', symbol: '】' }, down: { text: '}', symbol: '}' } },

  // 底行窄键
  z: { text: '/', symbol: '/' },
}
