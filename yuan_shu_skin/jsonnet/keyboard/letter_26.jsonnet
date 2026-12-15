// 中英文 26 键共用骨架。mode 为 pinyin 或 alphabetic，profile 为高度档。

local animation = import '../lib/animation.libsonnet';
local center = import '../lib/center.libsonnet';
local color = import '../lib/color.libsonnet';
local fontSize = import '../lib/fontSize.libsonnet';
local _hintSymbolsData = import '../lib/hintSymbolsData.libsonnet';
local keyboardLayout = import '../lib/keyboardLayout.libsonnet';
local others = import '../lib/others.libsonnet';
local swipeDataCn = import '../lib/swipeData.libsonnet';
local swipeDataEn = import '../lib/swipeData-en.libsonnet';
local toolbar = import '../lib/toolbar.libsonnet';
local utils = import '../lib/utils.libsonnet';

local hintSymbolsStyles = import '../lib/hintSymbolsStyles.libsonnet';
local swipeStyles = import '../lib/swipeStyles2.libsonnet';

local letterKeys = [
  'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
  'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l', 'm',
  'x', 'c', 'v', 'b', 'n', 'z',
];

local hasSwipeLabel(dir, key) =
  std.objectHas(dir, key) && (
    std.objectHas(std.get(dir[key], 'label', {}), 'text') ||
    std.objectHas(std.get(dir[key], 'label', {}), 'systemImageName')
  );

local keyboard(theme, profile, mode) =
  local swipeData = if mode == 'pinyin' then swipeDataCn else swipeDataEn;
  local swipe_up = std.get(swipeData, 'swipe_up', {});
  local swipe_down = std.get(swipeData, 'swipe_down', {});
  local trackCase = mode == 'alphabetic';
  local bindEnglish = mode == 'alphabetic' && std.objectHas(others, '英文键盘方案');
  local hintSymbolsData =
    if mode == 'pinyin' then _hintSymbolsData.pinyin
    else _hintSymbolsData.pinyin {
      enter+: {
        list: [
          { action: { shortcut: '#换行' }, label: { text: 'Return' }, fontSize: 16 },
        ],
      },
    };
  local metrics = others[profile];
  local buttonSize = keyboardLayout.getButtonSize();
  local language = if mode == 'alphabetic' then 'english' else 'system';

  local letterAction(key) =
    if mode == 'pinyin' then { character: key }
    else { [if bindEnglish then 'character' else 'symbol']: key };

  local createButton(params) =
    local key = params.key;
    local isLetter = std.get(params, 'isLetter', false);
    local withHint = std.get(params, 'hint', false);
    local upperForeground = std.prune([
      key + 'ButtonUppercasedStateForegroundStyle',
      if hasSwipeLabel(swipe_up, key) then key + 'ButtonUpForegroundStyle' else null,
      if hasSwipeLabel(swipe_down, key) then key + 'ButtonDownForegroundStyle' else null,
    ]);
    std.prune({
      size: std.get(params, 'size'),
      backgroundStyle: std.get(
        params,
        'backgroundStyle',
        if isLetter then 'alphabeticBackgroundStyle' else 'systemButtonBackgroundStyle'
      ),
      foregroundStyle: std.get(
        params,
        'foregroundStyle',
        if isLetter then
          std.prune([
            key + 'ButtonForegroundStyle',
            if hasSwipeLabel(swipe_up, key) then key + 'ButtonUpForegroundStyle' else null,
            if hasSwipeLabel(swipe_down, key) then key + 'ButtonDownForegroundStyle' else null,
          ])
        else key + 'ButtonForegroundStyle'
      ),
      [if isLetter && trackCase then 'uppercased']: {
        foregroundStyle: upperForeground,
        action: { [if bindEnglish then 'character' else 'symbol']: std.asciiUpper(key) },
      },
      [if isLetter && trackCase then 'capsLocked']: {
        foregroundStyle: upperForeground,
      },
      [if withHint then 'hintStyle']: key + 'ButtonHintStyle',
      action: std.get(params, 'action', if isLetter then letterAction(key) else null),
      repeatAction: std.get(params, 'repeatAction'),
      [if std.objectHas(swipe_up, key) then 'swipeUpAction']: swipe_up[key].action,
      [if std.objectHas(swipe_down, key) then 'swipeDownAction']: swipe_down[key].action,
      [if std.objectHas(hintSymbolsData, key) then 'hintSymbolsStyle']: key + 'ButtonHintSymbolsStyle',
      animation: ['ButtonScaleAnimation'],
    });

  local hintStyle(key) = {
    backgroundStyle: 'alphabeticHintBackgroundStyle',
    foregroundStyle: key + 'ButtonHintForegroundStyle',
    [if hasSwipeLabel(swipe_up, key) then 'swipeUpForegroundStyle']: key + 'ButtonSwipeUpHintForegroundStyle',
    [if hasSwipeLabel(swipe_down, key) then 'swipeDownForegroundStyle']: key + 'ButtonSwipeDownHintForegroundStyle',
  };

  local hintForeground(key, text) = {
    [key + 'ButtonHintForegroundStyle']: utils.makeTextStyle({
      text: text,
      fontSize: fontSize['划动气泡前景文字大小'],
      normalColor: color[theme]['按下气泡文字颜色'],
      highlightColor: color[theme]['按下气泡文字颜色'],
      center: center['按下气泡文字偏移'],
    }),
  };

  local letterButtons = std.foldl(
    function(acc, key)
      acc + {
        [key + 'Button']: createButton({
          key: key,
          size: buttonSize['普通键size'],
          isLetter: true,
          hint: true,
        }),
        [key + 'ButtonHintStyle']: hintStyle(key),
      } + hintForeground(key, if mode == 'pinyin' then std.asciiUpper(key) else key),
    letterKeys,
    {}
  );

  {
    [if mode == 'pinyin' && std.objectHas(others, '中文键盘方案') then 'rimeSchema']: others['中文键盘方案'],
    [if bindEnglish then 'rimeSchema']: others['英文键盘方案'],
    preeditHeight: metrics['preedit高度'],
    toolbarHeight: metrics['toolbar高度'],
    keyboardHeight: metrics['keyboard高度'],

    shiftButton: if mode == 'pinyin' then createButton({
      key: 'shift',
      action: 'tab',
      size: buttonSize['shift键size'],
      foregroundStyle: 'shiftButtonForegroundStyle',
    }) else createButton({
      key: 'shift',
      action: 'shift',
      size: buttonSize['shift键size'],
      foregroundStyle: 'shiftButtonForegroundStyle',
    }) + {
      uppercased: {
        action: 'shift',
        foregroundStyle: 'shiftButtonUppercasedForegroundStyle',
      },
      capsLocked: {
        foregroundStyle: 'shiftButtonCapsLockedForegroundStyle',
      },
    },
    shiftButtonForegroundStyle: if mode == 'pinyin' then utils.makeTextStyle({
      text: 'TAB',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'],
      center: center['功能键前景文字偏移'] { y: 0.5 },
    }) else utils.makeSystemImageStyle({
      systemImageName: 'shift',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'],
    }),
    [if trackCase then 'shiftButtonUppercasedForegroundStyle']: utils.makeSystemImageStyle({
      systemImageName: 'shift.fill',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'],
    }),
    [if trackCase then 'shiftButtonCapsLockedForegroundStyle']: utils.makeSystemImageStyle({
      systemImageName: 'capslock.fill',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'],
    }),

    '^_^Button': createButton({
      key: '^_^',
      size: buttonSize['普通键size'],
      action: { symbol: '^_^' },
      backgroundStyle: 'alphabeticBackgroundStyle',
      foregroundStyle: '^_^ButtonForegroundStyle',
      hint: true,
    }),
    '^_^ButtonHintStyle': hintStyle('^_^'),
    '^_^ButtonForegroundStyle': utils.makeTextStyle({
      text: '^_^',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'] { y: 0.5 },
    }),

    backspaceButton: createButton({
      key: 'backspace',
      size: buttonSize['backspace键size'],
      action: 'backspace',
      repeatAction: 'backspace',
      foregroundStyle: 'backspaceButtonForegroundStyle',
    }),
    backspaceButtonForegroundStyle: utils.makeSystemImageStyle({
      systemImageName: 'delete.left',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'],
    }),

    '123Button': createButton({
      key: '123',
      size: buttonSize['123键size'],
      action: { keyboardType: 'symbolic' },
      foregroundStyle: '123ButtonForegroundStyle',
    }) + {
      preediting: {
        swipeDownAction: { shortcut: '#重输' },
      },
    },
    '123ButtonForegroundStyle': utils.makeTextStyle({
      text: '123',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'] { y: 0.5 },
    }),

    spaceButton: createButton({
      key: 'space',
      size: buttonSize['space键size'],
      backgroundStyle: 'alphabeticBackgroundStyle',
      foregroundStyle: [
        'spaceButtonForegroundStyle',
        'spaceButtonLabelForegroundStyle',
      ],
      action: 'space',
    }) + {
      preediting: {
        foregroundStyle: 'spaceCommitForegroundStyle',
      },
    },
    spaceButtonForegroundStyle: utils.makeTextStyle({
      text: '',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),
    spaceButtonLabelForegroundStyle: utils.makeTextStyle({
      text: if mode == 'pinyin' then '$rimeSchemaName' else 'ENGLISH',
      fontSize: 11,
      center: { x: 0.5, y: 0.5 },
      normalColor: color[theme]['划动字符颜色'],
      highlightColor: color[theme]['划动字符颜色'],
    }),
    spaceCommitForegroundStyle: utils.makeTextStyle({
      text: '上屏',
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      fontSize: fontSize['按键前景文字大小'] - 3,
      center: center['功能键前景文字偏移'],
    }),

    enterButton: createButton({
      key: 'enter',
      size: buttonSize['enter键size'],
      action: 'enter',
      foregroundStyle: 'enterButtonForegroundStyle0',
    }) + {
      states: utils.enterStates(language),
    },

    alphabeticBackgroundStyle: utils.makeGeometryStyle({
      insets: { top: 5, left: 3, bottom: 5, right: 3 },
      normalColor: color[theme]['字母键背景颜色-普通'],
      highlightColor: color[theme]['字母键背景颜色-高亮'],
      cornerRadius: 9,
    }),
    systemButtonBackgroundStyle: utils.makeGeometryStyle({
      insets: { top: 5, left: 3, bottom: 6, right: 3 },
      normalColor: color[theme]['功能键背景颜色-普通'],
      highlightColor: color[theme]['功能键背景颜色-高亮'],
      cornerRadius: 9,
    }),
    alphabeticHintBackgroundStyle: utils.hintBackground(theme),
    alphabeticHintSymbolsBackgroundStyle: hintSymbolsStyles.holdBackground(theme),
    alphabeticHintSymbolsSelectedStyle: hintSymbolsStyles.holdSelected(theme),
    ButtonScaleAnimation: animation['26键按键动画'],
  } + letterButtons + hintForeground('^_^', '^_^') + utils.enterChrome(theme, language);

{
  new(theme, profile, mode):
    keyboard(theme, profile, mode) +
    keyboardLayout.getPinyinLayout(theme, profile) +
    swipeStyles.makeSwipeStyles(theme, {
      swipe_up: (if mode == 'pinyin' then swipeDataCn else swipeDataEn).swipe_up,
      swipe_down: (if mode == 'pinyin' then swipeDataCn else swipeDataEn).swipe_down,
      type: 'pinyin',
    }) +
    hintSymbolsStyles.getStyle(
      theme,
      if mode == 'pinyin' then _hintSymbolsData.pinyin
      else _hintSymbolsData.pinyin {
        enter+: {
          list: [
            { action: { shortcut: '#换行' }, label: { text: 'Return' }, fontSize: 16 },
          ],
        },
      }
    ) +
    toolbar.getToolBar(theme) +
    utils.genLetterForegrounds(theme, if mode == 'pinyin' then 'upper' else 'lower'),
}
