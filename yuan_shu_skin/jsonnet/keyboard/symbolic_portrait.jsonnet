// 符号-竖屏
//
local animation = import '../lib/animation.libsonnet';
local center = import '../lib/center.libsonnet';
local collectionData = import '../lib/collectionData.libsonnet';
local color = import '../lib/color.libsonnet';
local fontSize = import '../lib/fontSize.libsonnet';
local keyboardLayout = import '../lib/keyboardLayout.libsonnet';
local others = import '../lib/others.libsonnet';
local utils = import '../lib/utils.libsonnet';

local createButton(params={}) =
  local isNumber = std.get(params, 'isNumber', false);
  local isLetter = std.get(params, 'isLetter', false);
  local isSymbolic = std.get(params, 'isSymbolic', false);

  std.prune({
    size: std.get(params, 'size'),
    bounds: std.get(params, 'bounds'),

    backgroundStyle:
      if isLetter then
        'alphabeticBackgroundStyle'
      else if isNumber then
        'numericBackgroundStyle'
      else if isSymbolic then
        'symbolicBackgroundStyle'
      else
        std.get(params, 'backgroundStyle', 'systemButtonBackgroundStyle'),

    foregroundStyle: std.get(params, 'foregroundStyle', params.key + 'ButtonForegroundStyle'),

    action: std.get(params, 'action', { character: params.key }),
    repeatAction: std.get(params, 'repeatAction'),

    // 动画
    animation: [
      'ButtonScaleAnimation',
    ],
  });

// 默认中符, symbolLang 为真时切英符. 字形不变的键也走 symbol, 不再经 RIME.
local symbolSpecs = [
  { id: 'one', zh: '1', en: '1', isNumber: true },
  { id: 'two', zh: '2', en: '2', isNumber: true },
  { id: 'three', zh: '3', en: '3', isNumber: true },
  { id: 'four', zh: '4', en: '4', isNumber: true },
  { id: 'five', zh: '5', en: '5', isNumber: true },
  { id: 'six', zh: '6', en: '6', isNumber: true },
  { id: 'seven', zh: '7', en: '7', isNumber: true },
  { id: 'eight', zh: '8', en: '8', isNumber: true },
  { id: 'nine', zh: '9', en: '9', isNumber: true },
  { id: 'zero', zh: '0', en: '0', isNumber: true },
  { id: 'exclamation', zh: '！', en: '!' },
  { id: 'at_sign', zh: '@', en: '@' },
  { id: 'pound_sign', zh: '#', en: '#' },
  { id: 'dollar_sign', zh: '￥', en: '$' },
  { id: 'percent_sign', zh: '%', en: '%' },
  { id: 'caret', zh: '……', en: '^' },
  { id: 'ampersand', zh: '&', en: '&' },
  { id: 'star', zh: '*', en: '*' },
  { id: 'left_parentheses', zh: '（', en: '(' },
  { id: 'right_parentheses', zh: '）', en: ')' },
  { id: 'left_brackets', zh: '【', en: '[' },
  { id: 'right_brackets', zh: '】', en: ']' },
  { id: 'left_braces', zh: '『', en: '{' },
  { id: 'right_braces', zh: '』', en: '}' },
  { id: 'backslash', zh: '、', en: '\\' },
  { id: 'vertical_bar', zh: '｜', en: '|' },
  { id: 'colon', zh: '：', en: ':' },
  { id: 'semicolon', zh: '；', en: ';' },
  { id: 'single_quote', zh: '’', en: "'" },
  { id: 'double_quote', zh: '”', en: '"' },
  { id: 'less_than_sign', zh: '《', en: '<' },
  { id: 'greater_than_sign', zh: '》', en: '>' },
  { id: 'comma', zh: '，', en: ',' },
  { id: 'period', zh: '。', en: '.' },
  { id: 'question_mark', zh: '？', en: '?' },
  { id: 'forward_slash', zh: '/', en: '/' },
  { id: 'hyphen', zh: '—', en: '-' },
  { id: 'underscore', zh: '——', en: '_' },
  { id: 'plus', zh: '+', en: '+' },
  { id: 'equals_sign', zh: '=', en: '=' },
];

local symbolText(theme, text) = utils.makeTextStyle(params={
  text: text,
  normalColor: color[theme]['按键前景颜色'],
  highlightColor: color[theme]['按键前景颜色'],
  fontSize: fontSize['按键前景文字大小'] - 3,
});

local symbolCells(theme, buttonSize) =
  std.foldl(
    function(acc, spec)
      local isNumber = std.get(spec, 'isNumber', false);
      local changed = spec.zh != spec.en;
      acc + {
        [spec.id + '_Button']: createButton(params={
          key: spec.zh,
          size: std.get(buttonSize, '普通键size'),
          isNumber: isNumber,
          isSymbolic: !isNumber,
          foregroundStyle: spec.id + '_ButtonForegroundStyle',
          action: { symbol: spec.zh },
        }) + (
          if changed then {
            states: [
              {
                when: { skinState: 'symbolLang' },
                action: { symbol: spec.en },
                foregroundStyle: spec.id + '_ButtonEnForegroundStyle',
              },
            ],
          } else {}
        ),
        [spec.id + '_ButtonForegroundStyle']: symbolText(theme, spec.zh),
        [if changed then spec.id + '_ButtonEnForegroundStyle']: symbolText(theme, spec.en),
      },
    symbolSpecs,
    {}
  );

local fnText(theme, text, delta) = utils.makeTextStyle(params={
  text: text,
  normalColor: color[theme]['按键前景颜色'],
  highlightColor: color[theme]['按键前景颜色'],
  fontSize: fontSize['按键前景文字大小'] - delta,
});

local keyboard(theme) =
  local ButtonSize = keyboardLayout.getSymbolicButtonSize(theme);
  {
    keyboardHeight: others['竖屏']['键盘总高度'],
    keyboardLayout:
      [
        {
          HStack: {
            subviews: [
              { Cell: 'one_Button' },
              { Cell: 'two_Button' },
              { Cell: 'three_Button' },
              { Cell: 'four_Button' },
              { Cell: 'five_Button' },
              { Cell: 'six_Button' },
              { Cell: 'seven_Button' },
              { Cell: 'eight_Button' },
              { Cell: 'nine_Button' },
              { Cell: 'zero_Button' },
            ],
          },
        },
        {
          HStack: {
            subviews: [
              { Cell: 'exclamation_Button' },
              { Cell: 'at_sign_Button' },
              { Cell: 'pound_sign_Button' },
              { Cell: 'dollar_sign_Button' },
              { Cell: 'percent_sign_Button' },
              { Cell: 'caret_Button' },
              { Cell: 'ampersand_Button' },
              { Cell: 'star_Button' },
              { Cell: 'left_parentheses_Button' },
              { Cell: 'right_parentheses_Button' },
            ],
          },
        },
        {
          HStack: {
            subviews: [
              { Cell: 'left_brackets_Button' },
              { Cell: 'right_brackets_Button' },
              { Cell: 'left_braces_Button' },
              { Cell: 'right_braces_Button' },
              { Cell: 'backslash_Button' },
              { Cell: 'vertical_bar_Button' },
              { Cell: 'colon_Button' },
              { Cell: 'semicolon_Button' },
              { Cell: 'single_quote_Button' },
              { Cell: 'double_quote_Button' },
            ],
          },
        },
        {
          HStack: {
            subviews: [
              { Cell: 'shift_Button' },
              { Cell: 'lock_Button' },
              { Cell: 'less_than_sign_Button' },
              { Cell: 'greater_than_sign_Button' },
              { Cell: 'comma_Button' },
              { Cell: 'period_Button' },
              { Cell: 'question_mark_Button' },
              { Cell: 'forward_slash_Button' },
              { Cell: 'symbolbackspaceButton' },
            ],
          },
        },
        {
          HStack: {
            subviews: [
              { Cell: 'symCursorLeftButton' },
              { Cell: 'symCursorRightButton' },
              { Cell: 'symLineHeadButton' },
              { Cell: 'symLineTailButton' },
            ],
          },
        },
        {
          HStack: {
            subviews: [
              { Cell: 'symbol_return_Button' },
              { Cell: 'hyphen_Button' },
              { Cell: 'underscore_Button' },
              { Cell: 'plus_Button' },
              { Cell: 'equals_sign_Button' },
              { Cell: 'spaceButton' },
              { Cell: 'enterButton' },
            ],
          },
        },
      ],
    keyboardStyle: {
      insets: {
        top: 3,
        bottom: 3,
        left: 4,
        right: 4,
      },
      backgroundStyle: 'keyboardBackgroundStyle',
    },
    keyboardBackgroundStyle: {
      buttonStyleType: 'geometry',
      normalColor: color[theme]['键盘背景颜色'],
    },

    alphabeticBackgroundStyle: utils.makeGeometryStyle(
      params={
        insets: { top: 5, left: 3, bottom: 5, right: 3 },
        normalColor: color[theme]['字母键背景颜色-普通'],
        highlightColor: color[theme]['字母键背景颜色-高亮'],
        cornerRadius: 7,
        normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
        highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
      }
    ),
    numericBackgroundStyle: utils.makeGeometryStyle(
      params={
        insets: { top: 4, left: 3, bottom: 4, right: 3 },
        normalColor: color[theme]['字母键背景颜色-普通'],
        highlightColor: color[theme]['字母键背景颜色-高亮'],
        cornerRadius: 7,
        normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
        highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
      }
    ),
    symbolicBackgroundStyle: utils.makeGeometryStyle(
      params={
        insets: { top: 5, left: 3, bottom: 5, right: 3 },
        normalColor: color[theme]['字母键背景颜色-普通'],
        highlightColor: color[theme]['字母键背景颜色-高亮'],
        cornerRadius: 7,
        normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
        highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
      }
    ),
    systemButtonBackgroundStyle: utils.makeGeometryStyle(
      params={
        insets: { top: 4, left: 3, bottom: 4, right: 3 },
        normalColor: color[theme]['功能键背景颜色-普通'],
        highlightColor: color[theme]['功能键背景颜色-高亮'],
        cornerRadius: 7,
        normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
        highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
      }
    ),

    shift_Button: createButton(
      params={
        key: 'shift',
        action: { toggleSkinState: 'symbolLang' },
        size: std.get(ButtonSize, 'shift键size'),
        isLetter: false,
      },
    ) + {
      states: [
        {
          when: { skinState: 'symbolLang' },
          foregroundStyle: 'shiftButtonEnForegroundStyle',
        },
      ],
    },
    shiftButtonForegroundStyle: fnText(theme, '中符', 5),
    shiftButtonEnForegroundStyle: fnText(theme, '英符', 5),

    lock_Button: createButton(
      params={
        key: 'lock',
        size: std.get(ButtonSize, 'lock键size'),
        foregroundStyle: 'unlock_ButtonForegroundStyle',
        action: 'symbolicKeyboardLockStateToggle',
        isNumber: false,
        isLetter: false,
        isSymbolic: false,
      }
    ) + {
      states: [
        {
          when: { symbolicKeyboardLocked: true },
          foregroundStyle: 'lock_ButtonForegroundStyle',
        },
      ],
    },
    lock_ButtonForegroundStyle: utils.makeSystemImageStyle(
      params={
        systemImageName: 'lock',
        normalColor: color[theme]['按键前景颜色'],
        highlightColor: color[theme]['按键前景颜色'],
        fontSize: fontSize['按键前景sf符号大小'],
        center: { y: 0.53 },
      }
    ),
    unlock_ButtonForegroundStyle: utils.makeSystemImageStyle(
      params={
        systemImageName: 'lock.open',
        normalColor: color[theme]['按键前景颜色'],
        highlightColor: color[theme]['按键前景颜色'],
        fontSize: fontSize['按键前景sf符号大小'],
        center: { y: 0.53 },
      }
    ),

    symbolbackspaceButton: createButton(
      params={
        key: 'symbolbackspace',
        size: std.get(ButtonSize, 'backspace键size'),
        action: 'backspace',
        repeatAction: 'backspace',
        isNumber: false,
        isLetter: false,
      }
    ),
    symbolbackspaceButtonForegroundStyle: utils.makeSystemImageStyle(
      params={
        systemImageName: 'delete.left',
        normalColor: color[theme]['按键前景颜色'],
        highlightColor: color[theme]['按键前景颜色'],
        fontSize: fontSize['数字键盘数字前景字体大小'] - 3,
        center: { y: 0.53 },
      }
    ),

    symCursorLeftButton: createButton(params={
      key: 'symCursorLeft',
      action: 'moveCursorBackward',
      size: { width: { percentage: 0.25 } },
      foregroundStyle: 'symCursorLeftButtonForegroundStyle',
    }),
    symCursorLeftButtonForegroundStyle: fnText(theme, '←', 3),
    symCursorRightButton: createButton(params={
      key: 'symCursorRight',
      action: 'moveCursorForward',
      size: { width: { percentage: 0.25 } },
      foregroundStyle: 'symCursorRightButtonForegroundStyle',
    }),
    symCursorRightButtonForegroundStyle: fnText(theme, '→', 3),
    symLineHeadButton: createButton(params={
      key: 'symLineHead',
      action: { shortcut: '#行首' },
      size: { width: { percentage: 0.25 } },
      foregroundStyle: 'symLineHeadButtonForegroundStyle',
    }),
    symLineHeadButtonForegroundStyle: fnText(theme, '行首', 5),
    symLineTailButton: createButton(params={
      key: 'symLineTail',
      action: { shortcut: '#行尾' },
      size: { width: { percentage: 0.25 } },
      foregroundStyle: 'symLineTailButtonForegroundStyle',
    }),
    symLineTailButtonForegroundStyle: fnText(theme, '行尾', 5),

    symbol_return_Button: createButton(
      params={
        key: 'symbolreturn',
        size: std.get(ButtonSize, '返回键size'),
        action: 'returnLastKeyboard',
        isNumber: false,
      }
    ),
    symbolreturnButtonForegroundStyle: fnText(theme, 'Back', 3),

    spaceButton: createButton(
      params={
        key: 'space',
        size: std.get(ButtonSize, 'space键size'),
        backgroundStyle: 'alphabeticBackgroundStyle',
        foregroundStyle: [
          'spaceButtonForegroundStyle',
          'spaceButtonForegroundStyle2',
        ],
        action: 'space',
        isLetter: false,
        isSymbolic: true,
      }
    ),
    spaceButtonForegroundStyle: utils.makeTextStyle(
      params={
        text: 'space',
        normalColor: color[theme]['按键前景颜色'],
        highlightColor: color[theme]['按键前景颜色'],
        fontSize: fontSize['按键前景文字大小'] - 3,
        center: center['功能键前景文字偏移'],
      }
    ),
    spaceButtonForegroundStyle2: utils.makeTextStyle({
      text: 'char',
      fontSize: 8,
      center: { x: 0.17, y: 0.2 },
      normalColor: color[theme]['划动字符颜色'],
      highlightColor: color[theme]['划动字符颜色'],
    }),

    enterButton: createButton(
      params={
        key: 'enter',
        size: std.get(ButtonSize, 'enter键size'),
        action: 'enter',
        isLetter: false,
      }
    ) + {
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'enterButtonForegroundStyle0',
      states: [
        {
          when: { returnKeyType: [1, 4] },
          backgroundStyle: 'enterButtonBlueBackgroundStyle',
          foregroundStyle: 'enterButtonForegroundStyle14',
        },
        {
          when: { returnKeyType: [6] },
          backgroundStyle: 'enterButtonBlueBackgroundStyle',
          foregroundStyle: 'enterButtonForegroundStyle6',
        },
        {
          when: { returnKeyType: [7] },
          backgroundStyle: 'enterButtonBlueBackgroundStyle',
          foregroundStyle: 'enterButtonForegroundStyle7',
        },
        {
          when: { returnKeyType: [9] },
          backgroundStyle: 'enterButtonBlueBackgroundStyle',
          foregroundStyle: 'enterButtonForegroundStyle9',
        },
      ],
    },

    enterButtonForegroundStyle0: utils.makeTextStyle(
      params={
        text: 'Return',
        normalColor: color[theme]['按键前景颜色'],
        highlightColor: color[theme]['按键前景颜色'],
        fontSize: fontSize['按键前景文字大小'] - 3,
        center: center['功能键前景文字偏移'],
      }
    ),
    enterButtonForegroundStyle6: utils.makeTextStyle(
      params={
        text: 'Search',
        normalColor: color[theme]['长按选中字体颜色'],
        highlightColor: color[theme]['长按非选中字体颜色'],
        fontSize: fontSize['按键前景文字大小'] - 3,
        center: center['功能键前景文字偏移'],
      }
    ),
    enterButtonForegroundStyle7: utils.makeTextStyle(
      params={
        text: 'Send',
        normalColor: color[theme]['长按选中字体颜色'],
        highlightColor: color[theme]['长按非选中字体颜色'],
        fontSize: fontSize['按键前景文字大小'] - 3,
        center: center['功能键前景文字偏移'],
      }
    ),
    enterButtonForegroundStyle14: utils.makeTextStyle(
      params={
        text: 'Go',
        normalColor: color[theme]['长按选中字体颜色'],
        highlightColor: color[theme]['长按非选中字体颜色'],
        fontSize: fontSize['按键前景文字大小'] - 3,
        center: center['功能键前景文字偏移'],
      }
    ),
    enterButtonForegroundStyle9: utils.makeTextStyle(
      params={
        text: 'Done',
        normalColor: color[theme]['长按选中字体颜色'],
        highlightColor: color[theme]['长按非选中字体颜色'],
        fontSize: fontSize['按键前景文字大小'] - 3,
        center: center['功能键前景文字偏移'],
      }
    ),
    enterButtonBlueBackgroundStyle: utils.makeGeometryStyle(
      params={
        buttonStyleType: 'geometry',
        insets: { top: 5, left: 3, bottom: 5, right: 3 },
        normalColor: color[theme]['enter键背景(蓝色)'],
        highlightColor: color[theme]['功能键背景颜色-高亮'],
        cornerRadius: 7,
        normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
        highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
      }
    ),

    ButtonScaleAnimation: animation['26键按键动画'],
  } + symbolCells(theme, ButtonSize);

{
  new(theme): keyboard(theme) + collectionData.symbolicDataSource,
  getKeyboard(theme): keyboard(theme),
}
