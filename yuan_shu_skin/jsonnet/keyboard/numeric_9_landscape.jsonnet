// 数字九键-横屏
// 左半沿用竖屏数字键盘, 右半是常用字符和光标.

local numeric_9_portrit = import 'numeric_9_portrait.jsonnet';
local symbolic_portrait = import 'symbolic_portrait.jsonnet';

local color = import '../lib/color.libsonnet';
local fontSize = import '../lib/fontSize.libsonnet';
local _hintSymbolsData = import '../lib/hintSymbolsData.libsonnet';
local others = import '../lib/others.libsonnet';
local swipeData = import '../lib/swipeData.libsonnet';
local toolbar = import '../lib/toolbar.libsonnet';
local utils = import '../lib/utils.libsonnet';

local hintSymbolsStyles = import '../lib/hintSymbolsStyles.libsonnet';
local swipeStyles = import '../lib/swipeStyles2.libsonnet';

local swipe_up = std.get(swipeData, 'number_swipe_up', {});
local swipe_down = std.get(swipeData, 'number_swipe_down', {});
local hintSymbolsData = std.get(_hintSymbolsData, 'number', {});

local createButton(params={}) =
  local isNumber = std.get(params, 'isNumber', true);
  std.prune({
    size: std.get(params, 'size'),
    bounds: std.get(params, 'bounds'),
    backgroundStyle: if isNumber then 'numberButtonBackgroundStyle' else std.get(params, 'backgroundStyle', 'systemButtonBackgroundStyle'),
    foregroundStyle:
      if isNumber then
        std.prune([
          'number' + params.key + 'ButtonForegroundStyle',
          if std.objectHas(swipe_up, params.key) then 'number' + params.key + 'ButtonUpForegroundStyle' else null,
          if std.objectHas(swipe_down, params.key) then 'number' + params.key + 'ButtonDownForegroundStyle' else null,
        ])
      else
        std.get(params, 'foregroundStyle', params.key + 'ButtonForegroundStyle'),

    action: std.get(params, 'action', { character: params.key }),
    repeatAction: std.get(params, 'repeatAction'),

    [if std.objectHas(swipe_up, params.key) then 'swipeUpAction']: swipe_up[params.key].action,
    [if std.objectHas(swipe_down, params.key) then 'swipeDownAction']: swipe_down[params.key].action,
    [if std.objectHas(hintSymbolsData, 'number' + params.key) then 'hintSymbolsStyle']: params.key + 'ButtonHintSymbolsStyle',

    animation: [
      'ButtonScaleAnimation',
    ],
  });

local landText(theme, text, delta) = utils.makeTextStyle(params={
  text: text,
  normalColor: color[theme]['按键前景颜色'],
  highlightColor: color[theme]['按键前景颜色'],
  fontSize: fontSize['按键前景文字大小'] - delta,
});

// zhLabel/enLabel 只影响键面. 提交仍用 zh/en.
local landSpecs = [
  { id: 'landSymComma', zh: '，', en: ',' },
  { id: 'landSymPeriod', zh: '。', en: '.' },
  { id: 'landSymQuestion', zh: '？', en: '?' },
  { id: 'landSymExclaim', zh: '！', en: '!' },
  { id: 'landSymDun', zh: '、', en: '\\' },
  { id: 'landSymColon', zh: '：', en: ':' },
  { id: 'landSymSemicolon', zh: '；', en: ';' },
  { id: 'landSymOpenQuote', zh: '“', en: '"' },
  { id: 'landSymCloseQuote', zh: '”', en: "'" },
  { id: 'landSymEllipsis', zh: '……', en: '^', zhLabel: '…', enLabel: '^' },
  { id: 'landSymLParen', zh: '（', en: '(' },
  { id: 'landSymRParen', zh: '）', en: ')' },
  { id: 'landSymLBook', zh: '《', en: '<' },
  { id: 'landSymRBook', zh: '》', en: '>' },
  { id: 'landSymYuan', zh: '￥', en: '$' },
  { id: 'landSymAt', zh: '@', en: '@' },
  { id: 'landSymHash', zh: '#', en: '#' },
  { id: 'landSymPercent', zh: '%', en: '%' },
  { id: 'landSymStar', zh: '*', en: '*' },
  { id: 'landSymSlash', zh: '/', en: '/' },
];

local landSymbolCells(theme) =
  std.foldl(
    function(acc, spec)
      local zhLabel = std.get(spec, 'zhLabel', spec.zh);
      local enLabel = std.get(spec, 'enLabel', spec.en);
      local changed = spec.zh != spec.en;
      acc + {
        [spec.id + 'Button']: createButton(params={
          key: spec.id,
          isNumber: false,
          backgroundStyle: 'symbolicBackgroundStyle',
          foregroundStyle: spec.id + 'ForegroundStyle',
          action: { symbol: spec.zh },
          size: { width: { percentage: 0.2 } },
        }) + (
          if changed then {
            states: [
              {
                when: { skinState: 'symbolLang' },
                action: { symbol: spec.en },
                foregroundStyle: spec.id + 'EnForegroundStyle',
              },
            ],
          } else {}
        ),
        [spec.id + 'ForegroundStyle']: landText(theme, zhLabel, 3),
        [if changed then spec.id + 'EnForegroundStyle']: landText(theme, enLabel, 3),
      },
    landSpecs,
    {}
  );

local fnButton(theme, id, action, text) = {
  [id]: createButton(params={
    key: id,
    isNumber: false,
    backgroundStyle: 'systemButtonBackgroundStyle',
    foregroundStyle: id + 'ForegroundStyle',
    action: action,
    size: { width: { percentage: 1 / 7 } },
  }),
  [id + 'ForegroundStyle']: landText(theme, text, 5),
};

local keyboard(theme) =
  {
    [if std.objectHas(others, '中文键盘方案') then 'rimeSchema']: others['中文键盘方案'],
    preeditHeight: others['横屏']['preedit高度'],
    toolbarHeight: others['横屏']['toolbar高度'],
    keyboardHeight: others['横屏']['keyboard高度'],

    keyboardLayout: [
      {
        VStack: {
          style: 'columnStyle1',
          subviews: [
            {
              VStack: {
                style: 'VStackStyle1',
                subviews: [
                  { Cell: 'collection' },
                  { Cell: 'symbolButton' },
                ],
              },
            },
            {
              VStack: {
                style: 'VStackStyle2',
                subviews: [
                  { Cell: 'number1Button' },
                  { Cell: 'number4Button' },
                  { Cell: 'number7Button' },
                  { Cell: 'returnButton' },
                ],
              },
            },
            {
              VStack: {
                style: 'VStackStyle2',
                subviews: [
                  { Cell: 'number2Button' },
                  { Cell: 'number5Button' },
                  { Cell: 'number8Button' },
                  { Cell: 'number0Button' },
                ],
              },
            },
            {
              VStack: {
                style: 'VStackStyle2',
                subviews: [
                  { Cell: 'number3Button' },
                  { Cell: 'number6Button' },
                  { Cell: 'number9Button' },
                  { Cell: 'spaceButton' },
                ],
              },
            },
            {
              VStack: {
                style: 'VStackStyle1',
                subviews: [
                  { Cell: 'backspaceButton' },
                  { Cell: 'periodButton' },
                  { Cell: 'equalButton' },
                  { Cell: 'enterButton' },
                ],
              },
            },
          ],
        },
      },
      {
        VStack: {
          style: 'columnStyle2',
        },
      },
      {
        VStack: {
          style: 'columnStyle3',
          subviews: [
            {
              VStack: {
                style: 'landSymbolGridStyle',
                subviews: [
                  {
                    HStack: {
                      subviews: [
                        { Cell: 'landSymCommaButton' },
                        { Cell: 'landSymPeriodButton' },
                        { Cell: 'landSymQuestionButton' },
                        { Cell: 'landSymExclaimButton' },
                        { Cell: 'landSymDunButton' },
                      ],
                    },
                  },
                  {
                    HStack: {
                      subviews: [
                        { Cell: 'landSymColonButton' },
                        { Cell: 'landSymSemicolonButton' },
                        { Cell: 'landSymOpenQuoteButton' },
                        { Cell: 'landSymCloseQuoteButton' },
                        { Cell: 'landSymEllipsisButton' },
                      ],
                    },
                  },
                  {
                    HStack: {
                      subviews: [
                        { Cell: 'landSymLParenButton' },
                        { Cell: 'landSymRParenButton' },
                        { Cell: 'landSymLBookButton' },
                        { Cell: 'landSymRBookButton' },
                        { Cell: 'landSymYuanButton' },
                      ],
                    },
                  },
                  {
                    HStack: {
                      subviews: [
                        { Cell: 'landSymAtButton' },
                        { Cell: 'landSymHashButton' },
                        { Cell: 'landSymPercentButton' },
                        { Cell: 'landSymStarButton' },
                        { Cell: 'landSymSlashButton' },
                      ],
                    },
                  },
                ],
              },
            },
            {
              HStack: {
                style: 'landSymbolFnStyle',
                subviews: [
                  { Cell: 'landSymbolLangButton' },
                  { Cell: 'landCursorLeftButton' },
                  { Cell: 'landCursorRightButton' },
                  { Cell: 'landLineHeadButton' },
                  { Cell: 'landLineTailButton' },
                  { Cell: 'landBackButton' },
                  { Cell: 'symbolbackspaceButton' },
                ],
              },
            },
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
    columnStyle1: {
      size: {
        width: '9/20',
      },
    },
    columnStyle2: {
      size: {
        width: '2/20',
      },
    },
    columnStyle3: {
      size: {
        width: '9/20',
      },
    },
    landSymbolGridStyle: {
      size: {
        height: '3/4',
      },
    },
    landSymbolFnStyle: {
      size: {
        height: '1/4',
      },
    },
    VStackStyle1: {
      size: {
        width: '29/183',
      },
    },
    VStackStyle2: {
      size: {
        width: '125/549',
      },
    },

    // 横屏 symbolic 就是本页, #+= 不能再切回 symbolic.
    symbolButton+: {
      action: 'returnPrimaryKeyboard',
    },
    symbolButtonForegroundStyle: landText(theme, '拼音', 3),

    landSymbolLangButton: createButton(params={
      key: 'landSymbolLang',
      isNumber: false,
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'landSymbolLangButtonForegroundStyle',
      action: { toggleSkinState: 'symbolLang' },
      size: { width: { percentage: 1 / 7 } },
    }) + {
      states: [
        {
          when: { skinState: 'symbolLang' },
          foregroundStyle: 'landSymbolLangButtonEnForegroundStyle',
        },
      ],
    },
    landSymbolLangButtonForegroundStyle: landText(theme, '中符', 5),
    landSymbolLangButtonEnForegroundStyle: landText(theme, '英符', 5),
    // 与底栏其余键等分. 竖屏符号页里这个键原来是 10% 宽.
    symbolbackspaceButton+: {
      size: { width: { percentage: 1 / 7 } },
    },
  } + landSymbolCells(theme)
  + fnButton(theme, 'landCursorLeftButton', 'moveCursorBackward', '←')
  + fnButton(theme, 'landCursorRightButton', 'moveCursorForward', '→')
  + fnButton(theme, 'landLineHeadButton', { shortcut: '#行首' }, '行首')
  + fnButton(theme, 'landLineTailButton', { shortcut: '#行尾' }, '行尾')
  + fnButton(theme, 'landBackButton', 'returnLastKeyboard', '返回');

{
  new(theme):
    numeric_9_portrit.keyboard(theme) +
    symbolic_portrait.new(theme) +
    keyboard(theme) +
    swipeStyles.makeSwipeStyles(theme, {
      swipe_up: swipe_up,
      swipe_down: swipe_down,
      type: 'number',
    }) +
    hintSymbolsStyles.getStyle(theme, hintSymbolsData) +
    toolbar.getToolBar(theme) +
    utils.genNumberStyles(theme),
}
