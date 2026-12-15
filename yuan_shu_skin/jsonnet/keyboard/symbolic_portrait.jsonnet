// 符号页。行列和键宽与中文 26 键相同，字符见 swipeData-symbol.libsonnet。
//

local animation = import '../lib/animation.libsonnet';
local center = import '../lib/center.libsonnet';
local collectionData = import '../lib/collectionData.libsonnet';
local color = import '../lib/color.libsonnet';
local fontSize = import '../lib/fontSize.libsonnet';
local keyboardLayout = import '../lib/keyboardLayout.libsonnet';
local others = import '../lib/others.libsonnet';
local specs = import '../lib/swipeData-symbol.libsonnet';
local utils = import '../lib/utils.libsonnet';

local swipeStyles = import '../lib/swipeStyles2.libsonnet';

local swipeMap(dir) =
  std.foldl(
    function(acc, id)
      local spec = specs[id];
      if std.objectHas(spec, dir) then
        acc + {
          [id]: std.prune({
            action: { symbol: spec[dir].symbol },
            label: { text: spec[dir].text },
            fontSize: std.get(spec[dir], 'fontSize'),
          }),
        }
      else acc,
    std.objectFields(specs),
    {},
  );

local swipe_up = swipeMap('up');
local swipe_down = swipeMap('down');

local symbolText(theme, text, delta) = utils.makeTextStyle(params={
  text: text,
  normalColor: color[theme]['按键前景颜色'],
  highlightColor: color[theme]['按键前景颜色'],
  fontSize: fontSize['按键前景文字大小'] - delta,
  center: center['功能键前景文字偏移'],
});

local symbolButtons(theme, buttonSize) =
  std.foldl(
    function(acc, id)
      local spec = specs[id];
      acc + {
        [id + 'Button']: std.prune({
          size: std.get(buttonSize, '普通键size'),
          bounds: if id == 't' || id == 'y' then std.get(buttonSize, id + '键bounds') else null,
          backgroundStyle: 'alphabeticBackgroundStyle',
          foregroundStyle: std.prune([
            id + 'ButtonForegroundStyle',
            if std.objectHas(swipe_up, id) then id + 'ButtonUpForegroundStyle' else null,
            if std.objectHas(swipe_down, id) then id + 'ButtonDownForegroundStyle' else null,
          ]),
          action: { symbol: spec.symbol },
          swipeUpAction: if std.objectHas(swipe_up, id) then swipe_up[id].action else null,
          swipeDownAction: if std.objectHas(swipe_down, id) then swipe_down[id].action else null,
          animation: ['ButtonScaleAnimation'],
        }),
        [id + 'ButtonForegroundStyle']: utils.makeTextStyle(params={
          text: spec.text,
          normalColor: color[theme]['按键前景颜色'],
          highlightColor: color[theme]['按键前景颜色'],
          fontSize: fontSize['按键前景文字大小'],
          center: center['26键中文前景偏移'],
        }),
      },
    std.objectFields(specs),
    {},
  );

// 数字横屏右侧仍引用这三枚键，和符号页自己的格子分开，避免互相改尺寸。
local legacyChrome(theme) = {
  symbol_return_Button: {
    size: { width: { percentage: 0.2 } },
    backgroundStyle: 'systemButtonBackgroundStyle',
    foregroundStyle: 'symbolreturnButtonForegroundStyle',
    action: 'returnLastKeyboard',
    animation: ['ButtonScaleAnimation'],
  },
  // 不设 center，和原先数字横屏底栏的 Back 对齐。
  symbolreturnButtonForegroundStyle: utils.makeTextStyle(params={
    text: 'Back',
    normalColor: color[theme]['按键前景颜色'],
    highlightColor: color[theme]['按键前景颜色'],
    fontSize: fontSize['按键前景文字大小'] - 3,
  }),

  lock_Button: {
    size: { width: { percentage: 0.1 } },
    backgroundStyle: 'systemButtonBackgroundStyle',
    foregroundStyle: 'unlock_ButtonForegroundStyle',
    action: 'symbolicKeyboardLockStateToggle',
    animation: ['ButtonScaleAnimation'],
    states: [
      {
        when: { symbolicKeyboardLocked: true },
        foregroundStyle: 'lock_ButtonForegroundStyle',
      },
    ],
  },
  lock_ButtonForegroundStyle: utils.makeSystemImageStyle(params={
    systemImageName: 'lock',
    normalColor: color[theme]['按键前景颜色'],
    highlightColor: color[theme]['按键前景颜色'],
    fontSize: fontSize['按键前景sf符号大小'],
    center: { y: 0.53 },
  }),
  unlock_ButtonForegroundStyle: utils.makeSystemImageStyle(params={
    systemImageName: 'lock.open',
    normalColor: color[theme]['按键前景颜色'],
    highlightColor: color[theme]['按键前景颜色'],
    fontSize: fontSize['按键前景sf符号大小'],
    center: { y: 0.53 },
  }),

  symbolbackspaceButton: {
    size: { width: { percentage: 0.1 } },
    backgroundStyle: 'systemButtonBackgroundStyle',
    foregroundStyle: 'symbolbackspaceButtonForegroundStyle',
    action: 'backspace',
    repeatAction: 'backspace',
    animation: ['ButtonScaleAnimation'],
  },
  symbolbackspaceButtonForegroundStyle: utils.makeSystemImageStyle(params={
    systemImageName: 'delete.left',
    normalColor: color[theme]['按键前景颜色'],
    highlightColor: color[theme]['按键前景颜色'],
    fontSize: fontSize['数字键盘数字前景字体大小'] - 3,
    center: { y: 0.53 },
  }),
};

local keyboard(theme, orientation) =
  local ButtonSize = keyboardLayout.getButtonSize(theme, orientation);
  local side = if orientation == 'portrait' then '竖屏' else '横屏';
  {
    keyboardHeight: others[side]['键盘总高度'],

    shiftButton: {
      size: std.get(ButtonSize, 'shift键size'),
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'unlock_ButtonForegroundStyle',
      action: 'symbolicKeyboardLockStateToggle',
      animation: ['ButtonScaleAnimation'],
      states: [
        {
          when: { symbolicKeyboardLocked: true },
          foregroundStyle: 'lock_ButtonForegroundStyle',
        },
      ],
    },

    backspaceButton: {
      size: ButtonSize['backspace键size'],
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'backspaceButtonForegroundStyle',
      action: 'backspace',
      repeatAction: 'backspace',
      animation: ['ButtonScaleAnimation'],
    },
    backspaceButtonForegroundStyle: utils.makeSystemImageStyle(params={
      systemImageName: 'delete.left',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'],
      targetScale: 0.7,
    }),

    '123Button': {
      size: ButtonSize['123键size'],
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: '123ButtonForegroundStyle',
      action: 'returnLastKeyboard',
      animation: ['ButtonScaleAnimation'],
    },
    '123ButtonForegroundStyle': symbolText(theme, 'Back', 3),

    spaceButton: {
      size: ButtonSize['space键size'],
      backgroundStyle: 'alphabeticBackgroundStyle',
      foregroundStyle: [
        'spaceButtonForegroundStyle',
        'spaceButtonForegroundStyle2',
      ],
      action: 'space',
      animation: ['ButtonScaleAnimation'],
    },
    spaceButtonForegroundStyle: utils.makeTextStyle(params={
      text: 'space',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),
    spaceButtonForegroundStyle2: utils.makeTextStyle({
      text: 'char',
      fontSize: 8,
      center: { x: 0.17, y: 0.2 },
      normalColor: color[theme]['划动字符颜色'],
      highlightColor: color[theme]['划动字符颜色'],
    }),

    enterButton: {
      size: ButtonSize['enter键size'],
      backgroundStyle: 'systemButtonBackgroundStyle',
      foregroundStyle: 'enterButtonForegroundStyle0',
      action: 'enter',
      animation: ['ButtonScaleAnimation'],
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
    enterButtonForegroundStyle0: symbolText(theme, 'Return', 3),
    enterButtonForegroundStyle6: utils.makeTextStyle(params={
      text: 'Search',
      normalColor: color[theme]['长按选中字体颜色'],
      highlightColor: color[theme]['长按非选中字体颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),
    enterButtonForegroundStyle7: utils.makeTextStyle(params={
      text: 'Send',
      normalColor: color[theme]['长按选中字体颜色'],
      highlightColor: color[theme]['长按非选中字体颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),
    enterButtonForegroundStyle14: utils.makeTextStyle(params={
      text: 'Go',
      normalColor: color[theme]['长按选中字体颜色'],
      highlightColor: color[theme]['长按非选中字体颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),
    enterButtonForegroundStyle9: utils.makeTextStyle(params={
      text: 'Done',
      normalColor: color[theme]['长按选中字体颜色'],
      highlightColor: color[theme]['长按非选中字体颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),
    enterButtonBlueBackgroundStyle: utils.makeGeometryStyle(params={
      buttonStyleType: 'geometry',
      insets: { top: 5, left: 3, bottom: 5, right: 3 },
      normalColor: color[theme]['enter键背景(蓝色)'],
      highlightColor: color[theme]['功能键背景颜色-高亮'],
      cornerRadius: 7,
      normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
      highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
    }),

    alphabeticBackgroundStyle: utils.makeGeometryStyle(params={
      insets: { top: 5, left: 3, bottom: 5, right: 3 },
      normalColor: color[theme]['字母键背景颜色-普通'],
      highlightColor: color[theme]['字母键背景颜色-高亮'],
      cornerRadius: 7,
      normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
      highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
    }),
    systemButtonBackgroundStyle: utils.makeGeometryStyle(params={
      insets: { top: 4, left: 3, bottom: 4, right: 3 },
      normalColor: color[theme]['功能键背景颜色-普通'],
      highlightColor: color[theme]['功能键背景颜色-高亮'],
      cornerRadius: 7,
      normalLowerEdgeColor: color[theme]['底边缘颜色-普通'],
      highlightLowerEdgeColor: color[theme]['底边缘颜色-高亮'],
    }),
    ButtonScaleAnimation: animation['26键按键动画'],
  } + symbolButtons(theme, ButtonSize) + legacyChrome(theme);

{
  new(theme, orientation='portrait'):
    keyboard(theme, orientation) +
    keyboardLayout.getPinyinLayout(theme, orientation) +
    swipeStyles.makeSwipeStyles(theme, {
      swipe_up: swipe_up,
      swipe_down: swipe_down,
      type: 'pinyin',
    }) +
    collectionData.symbolicDataSource,
  getKeyboard(theme): keyboard(theme, 'portrait'),
  legacy(theme): legacyChrome(theme) + collectionData.symbolicDataSource,
}
