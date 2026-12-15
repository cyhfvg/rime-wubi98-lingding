local swipeData = import 'swipeData.libsonnet';

local custom = {  // 同字母但是不同设置的，在这里加上，会覆盖掉swipeData.libsonnet中对应的按键设置以供英文键盘使用。
  swipe_up: {
    // action同仓皮肤定义，label可选text/systemImageName, 具体见仓皮肤文档，若不想显示，可设置为text: ""
    // 第一行 {{{1
    q: { action: { symbol: '!' }, label: { text: '!' }, processByRIME: 'false' },
    w: { action: { symbol: '@' }, label: { text: '@' }, processByRIME: 'false' },
    // }}}
    e: { action: { symbol: '·' }, label: { text: '·' }, processByRIME: 'false' },
    h: { action: { symbol: '<' }, label: { text: '<' }, processByRIME: 'false' },
    j: { action: { symbol: '>' }, label: { text: '>' }, processByRIME: 'false' },
    o: { action: { symbol: '—' }, label: { text: '—' }, processByRIME: 'false' },
    p: { action: { symbol: '…' }, label: { text: '…' }, processByRIME: 'false' },

    // 第二行 {{{2
    k: { action: { symbol: ':' }, label: { text: ':' }, processByRIME: 'false' },
    l: { action: { symbol: '"' }, label: { text: '"' }, processByRIME: 'false' },
    m: { action: { symbol: '?' }, label: { text: '?' }, processByRIME: 'false' },
    // }}}

    // 第三行 {{{3
    v: { action: { symbol: '(' }, label: { text: '(' }, processByRIME: 'false' },
    b: { action: { symbol: ')' }, label: { text: ')' }, processByRIME: 'false' },
    n: { action: { symbol: '.' }, label: { text: '.' }, processByRIME: 'false' },
    // }}}

    space: { action: { keyboardType: 'pinyin' } },
  },
  swipe_down: {

    // 第二行 {{{2
    a: { action: 'tab', label: { text: 'tab' }, center: { x: 0.5, y: 0.8 }, processByRIME: 'false' },
    k: { action: { symbol: ';' }, label: { text: ';' }, processByRIME: 'false' },
    l: { action: { symbol: "'" }, label: { text: "'" }, processByRIME: 'false' },
    m: { action: { symbol: '/' }, label: { text: '/' }, processByRIME: 'false' },
    b: { action: { symbol: '\\' }, label: { text: '\\' }, processByRIME: 'false' },
    e: { action: { symbol: '~' }, label: { text: '~' }, processByRIME: 'false' },
    // }}}

    // 第三行 {{{3
    x: { action: { shortcut: '#cut' } },
    c: { action: { shortcut: '#copy' } },
    v: { action: { shortcut: '#paste' } },

    n: { action: { symbol: ',' }, label: { text: ',' }, processByRIME: 'false' },
    // }}}

  },
};

// ^_^ 划动已迁到 e. 英文层只隐藏 ^_^ 本体.
local hide(obj, keys) =
  std.foldl(function(acc, key) acc + { [key]:: null }, keys, obj);

{
  swipe_up: hide(swipeData.swipe_up + custom.swipe_up, ['^_^']),
  swipe_down: hide(swipeData.swipe_down + custom.swipe_down, ['^_^']),
}
