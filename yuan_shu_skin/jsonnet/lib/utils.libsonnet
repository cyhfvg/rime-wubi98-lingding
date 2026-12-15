local center = import 'center.libsonnet';
local color = import 'color.libsonnet';
local fontSize = import 'fontSize.libsonnet';

// key: 按键名, a-z, shift, space....
// contentMode: center, scaleAspectFill 更多类型见文档
// normalFile、highlightFile

// 单个生成函数
// local makeImageStyle(contentMode, normalFile, highlightFile, normalImage, highlightImage, center, insets) = {
//   [if contentMode != null then 'contentMode']: contentMode,
//   buttonStyleType: 'fileImage',
//   normalImage: {
//     file: normalFile,
//     image: normalImage,
//   },
//   highlightImage: {
//     file: highlightFile,
//     image: highlightImage,
//   },
//   [if insets != {} then 'insets']: insets,
//   [if center != {} then 'center']: center,
// };

// local makeTextStyle(text, fontSize, normalColor, highlightColor, center) = {
//   buttonStyleType: 'text',
//   text: text,
//   fontSize: fontSize,
//   normalColor: normalColor,
//   highlightColor: highlightColor,
//   [if center != {} then 'center']: center,
// };

local makeTextStyle(params={}) =
  std.prune({
    buttonStyleType: 'text',
    text: std.get(params, 'text'),
    fontSize: std.get(params, 'fontSize'),
    normalColor: std.get(params, 'normalColor'),
    highlightColor: std.get(params, 'highlightColor'),
    center: std.get(params, 'center'),
    fontWeight: std.get(params, 'fontWeight'),
  });

local makeSystemImageStyle(params={}) =
  std.prune({
    buttonStyleType: 'systemImage',
    insets: std.get(params, 'insets'),
    center: std.get(params, 'center'),
    systemImageName: std.get(params, 'systemImageName'),
    contentMode: std.get(params, 'contentMode'),
    fontSize: std.get(params, 'fontSize'),
    fontWeight: std.get(params, 'fontWeight'),
    normalColor: std.get(params, 'normalColor'),
    highlightColor: std.get(params, 'highlightColor'),
  });

  local makeGeometryStyle(params = {}) =
    std.prune({
      buttonStyleType: 'geometry',
      insets: std.get(params, 'insets'),
      normalColor: std.get(params, 'normalColor'),
      highlightColor: std.get(params, 'highlightColor'),
      colorLocation: std.get(params, 'colorLocation'),
      colorStartPoint: std.get(params, 'colorStartPoint'),
      colorEndPoint: std.get(params, 'colorEndPoint'),
      colorGradientType: std.get(params, 'colorGradientType'),
      cornerRadius: std.get(params, 'cornerRadius'),
      borderSize: std.get(params, 'borderSize'),
      borderColor: std.get(params, 'borderColor'),
      normalLowerEdgeColor: std.get(params, 'normalLowerEdgeColor'),
      highlightLowerEdgeColor: std.get(params, 'highlightLowerEdgeColor'),
      normalShadowColor: std.get(params, 'normalShadowColor'),
      highlightShadowColor: std.get(params, 'highlightShadowColor'),
      shadowOpacity: std.get(params, 'shadowOpacity'),
      shadowRadius: std.get(params, 'shadowRadius'),
      shadowOffset: std.get(params, 'shadowOffset'),
    });

local makeAssetImageStyle(params = {}) =
  std.prune({
    buttonStyleType: 'assetImage',
    insets: std.get(params, 'insets'),
    assetImageName: std.get(params, 'assetImageName'),
    contentMode: std.get(params, 'contentMode'),
    normalColor: std.get(params, 'normalColor'),
    highlightColor: std.get(params, 'highlightColor'),
  });


// 按键前景批量生成
local keyMap = {
  q: 'Q',
  w: 'W',
  e: 'E',
  r: 'R',
  t: 'T',
  y: 'Y',
  u: 'U',
  i: 'I',
  o: 'O',
  p: 'P',
  a: 'A',
  s: 'S',
  d: 'D',
  f: 'F',
  g: 'G',
  h: 'H',
  j: 'J',
  k: 'K',
  l: 'L',
  z: 'Z',
  x: 'X',
  c: 'C',
  v: 'V',
  b: 'B',
  n: 'N',
  m: 'M',
};

local genNumberStyles(theme) = {
  ['number' + num + 'ButtonForegroundStyle']: makeTextStyle(
    params = {
      text: std.toString(num),
      fontSize: fontSize['数字键盘数字前景字体大小'],
      normalColor: color[theme]['按键前景颜色'],
      highlightColor: color[theme]['按键前景颜色'],
      center: center['数字键盘数字前景偏移'],
    },
  )
  for num in std.range(0, 9)
};

local genLetterForegrounds(theme, face) =
  {
    [keyName + 'ButtonForegroundStyle']: makeTextStyle(
      params={
        text: if face == 'upper' then keyMap[keyName] else std.asciiLower(keyMap[keyName]),
        fontSize: fontSize['按键前景文字大小'],
        normalColor: color[theme]['按键前景颜色'],
        highlightColor: color[theme]['按键前景颜色'],
        center: center['26键中文前景偏移'],
      },
    )
    for keyName in std.objectFields(keyMap)
  } + (
    if face == 'lower' then {
      [keyName + 'ButtonUppercasedStateForegroundStyle']: makeTextStyle(
        params={
          text: keyMap[keyName],
          fontSize: fontSize['按键前景文字大小'],
          normalColor: color[theme]['按键前景颜色'],
          highlightColor: color[theme]['按键前景颜色'],
          center: center['26键中文前景偏移'],
        },
      )
      for keyName in std.objectFields(keyMap)
    } else {}
  );

local enterLabel(theme, text, emphasized) = makeTextStyle(
  params={
    text: text,
    normalColor: if emphasized then color[theme]['长按选中字体颜色'] else color[theme]['按键前景颜色'],
    highlightColor: if emphasized then color[theme]['长按选中字体颜色'] else color[theme]['按键前景颜色'],
    fontSize: fontSize['按键前景文字大小'] - 3,
    center: center['功能键前景文字偏移'],
  }
);

local englishReturn = [
  { id: 1, text: 'Go' },
  { id: 2, text: 'Google' },
  { id: 3, text: 'Join' },
  { id: 4, text: 'Next' },
  { id: 5, text: 'Route' },
  { id: 6, text: 'Search' },
  { id: 7, text: 'Send' },
  { id: 8, text: 'Yahoo' },
  { id: 9, text: 'Done' },
  { id: 10, text: 'Emergency' },
  { id: 11, text: 'Continue' },
];

local emphasizedReturnTypes = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];

local enterChrome(theme, language) =
  {
    enterButtonBlueBackgroundStyle: makeGeometryStyle(
      params={
        buttonStyleType: 'geometry',
        insets: { top: 5, left: 3, bottom: 5, right: 3 },
        normalColor: color[theme]['enter键背景(蓝色)'],
        highlightColor: color[theme]['回车按下颜色'],
        cornerRadius: 9,
      }
    ),
    enterButtonForegroundStyle0: enterLabel(
      theme,
      if language == 'english' then 'Return' else '$returnKeyType',
      false
    ),
  } + (
    if language == 'english' then {
      ['enterButtonForegroundStyle' + std.toString(item.id)]: enterLabel(theme, item.text, true)
      for item in englishReturn
    } else {
      enterButtonForegroundStyleEmphasized: enterLabel(theme, '$returnKeyType', true),
    }
  );

local enterStates(language) =
  if language == 'english' then [
    {
      when: { returnKeyType: [item.id] },
      backgroundStyle: 'enterButtonBlueBackgroundStyle',
      foregroundStyle: 'enterButtonForegroundStyle' + std.toString(item.id),
    }
    for item in englishReturn
  ] else [
    {
      when: { returnKeyType: emphasizedReturnTypes },
      backgroundStyle: 'enterButtonBlueBackgroundStyle',
      foregroundStyle: 'enterButtonForegroundStyleEmphasized',
    },
  ];

local hintBackground(theme) = makeGeometryStyle(
  params={
    normalColor: color[theme]['气泡背景颜色'],
    highlightColor: color[theme]['气泡高亮颜色'],
    cornerRadius: 7,
    normalShadowColor: color[theme]['长按背景阴影颜色'],
    highlightShadowColor: color[theme]['长按背景阴影颜色'],
    shadowRadius: 6,
    shadowOffset: { x: 0, y: 5 },
    shadowOpacity: 1,
  }
);

{
  makeTextStyle: makeTextStyle,
  makeSystemImageStyle: makeSystemImageStyle,
  makeGeometryStyle: makeGeometryStyle,
  makeAssetImageStyle: makeAssetImageStyle,

  genLetterForegrounds: genLetterForegrounds,
  genNumberStyles: genNumberStyles,
  enterChrome: enterChrome,
  enterStates: enterStates,
  hintBackground: hintBackground,
}
