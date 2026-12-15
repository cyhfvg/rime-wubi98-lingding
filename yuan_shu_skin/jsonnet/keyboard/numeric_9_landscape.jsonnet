// 数字九键-横屏
// 左半沿用竖屏数字键盘, 右半是分类符号.

local collectionData = import '../lib/collectionData.libsonnet';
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
              HStack: {
                style: 'HStackStyle1',
                subviews: [
                  { Cell: 'categoryCollection' },
                  { Cell: 'descriptionCollection' },
                ],
              },
            },
            {
              HStack: {
                style: 'HStackStyle2',
                subviews: [
                  { Cell: 'symbol_return_Button' },
                  { Cell: 'pageUpButton' },
                  { Cell: 'pageDownButton' },
                  { Cell: 'lock_Button' },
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
    HStackStyle1: {
      size: {
        height: '227/281',
      },
    },
    HStackStyle2: {
      size: {
        height: '54/281',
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

    collection+: {
      size: {
        height: '4/4',
      },
    },

    categoryCollection: {
      type: 'classifiedSymbols',
      dataSource: 'category',
      cellStyle: 'categoryCollectionCellStyle',
      backgroundStyle: 'collectionBackgroundStyle',
      maximumRow: 5,
      size: {
        width: '1/5',
      },
    },
    categoryCollectionCellStyle: {
      backgroundStyle: 'collectionCellBackgroundStyle',
      foregroundStyle: 'categoryCollectionCellForegroundStyle',
    },
    categoryCollectionCellForegroundStyle: {
      buttonStyleType: 'text',
      normalColor: color[theme]['collection前景颜色'],
      fontSize: fontSize['符号键盘左侧collection前景字体大小'],
      fontWeight: 0,
    },

    descriptionCollection: {
      type: 'subClassifiedSymbols',
      displaySeparatorLine: true,
      maximumRow: 6,
      maximumColumn: 6,
      cellStyle: 'descriptionCollectionCellStyle',
      backgroundStyle: 'collectionBackgroundStyle',
      size: {
        width: '4/5',
      },
    },
    descriptionCollectionCellStyle: {
      backgroundStyle: 'collectionCellBackgroundStyle',
      foregroundStyle: 'descriptionCollectionCellForegroundStyle',
    },
    descriptionCollectionCellForegroundStyle: {
      buttonStyleType: 'text',
      normalColor: color[theme]['collection前景颜色'],
      fontSize: fontSize['符号键盘右侧collection前景字体大小'],
      fontWeight: 0,
    },

    pageUpButton: createButton(params={
      key: 'pageUp',
      isNumber: false,
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'pageUpButtonForegroundStyle',
      action: { shortcut: '#subCollectionPageUp' },
      size: { width: '1/5' },
    }),
    pageUpButtonForegroundStyle: landText(theme, '↑', 5),
    pageDownButton: createButton(params={
      key: 'pageDown',
      isNumber: false,
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'pageDownButtonForegroundStyle',
      action: { shortcut: '#subCollectionPageDown' },
      size: { width: '1/5' },
    }),
    pageDownButtonForegroundStyle: landText(theme, '↓', 5),

    // 底栏五键等分. 竖屏尺寸是按符号页整行算的.
    symbol_return_Button+: {
      size: { width: '1/5' },
    },
    lock_Button+: {
      size: { width: '1/5' },
    },
    symbolbackspaceButton+: {
      size: { width: '1/5' },
    },
  };

{
  new(theme):
    numeric_9_portrit.keyboard(theme) +
    symbolic_portrait.legacy(theme) +
    collectionData.symbolicDataSource +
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
