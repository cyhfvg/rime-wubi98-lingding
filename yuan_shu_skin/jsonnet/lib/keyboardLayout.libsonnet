local color = import 'color.libsonnet';
local keyboardLayout(theme='light') = {
  '竖屏中文26键': {
    keyboardLayout: [
      {
        HStack: {
          subviews: [
            { Cell: 'qButton' },
            { Cell: 'wButton' },
            { Cell: 'eButton' },
            { Cell: 'rButton' },
            { Cell: 'tButton' },
            { Cell: 'yButton' },
            { Cell: 'uButton' },
            { Cell: 'iButton' },
            { Cell: 'oButton' },
            { Cell: 'pButton' },
          ],
        },
      },
      {
        HStack: {
          subviews: [
            { Cell: 'aButton' },
            { Cell: 'sButton' },
            { Cell: 'dButton' },
            { Cell: 'fButton' },
            { Cell: 'gButton' },
            { Cell: 'hButton' },
            { Cell: 'jButton' },
            { Cell: 'kButton' },
            { Cell: 'lButton' },
            { Cell: 'mButton' },
          ],
        },
      },
      {
        HStack: {
          subviews: [
            { Cell: 'shiftButton' },
            // { Cell: 'zButton' },
            { Cell: 'xButton' },
            { Cell: 'cButton' },
            { Cell: 'vButton' },
            { Cell: 'bButton' },
            { Cell: 'nButton' },
            { Cell: '^_^Button' },
            // { Cell: 'mButton' },
            { Cell: 'backspaceButton' },
          ],
        },
      },
      {
        HStack: {
          subviews: [
            // { Cell: 'symbolButton' },
            { Cell: '123Button' },
            { Cell: 'spaceButton' },
            // { Cell: 'spaceRightButton' },
            { Cell: 'zButton' },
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
  },
  '竖屏按键尺寸': {
    '普通键size': { width: '1/10' },
    'shift键size': { width: '1/5' },
    'backspace键size': { width: '1/5' },
    '123键size': { width: '1/5' },
    'space键size': { width: '1/2' },
    'enter键size': { width: '1/5' },
  },
};

{
  // 中英文、横屏和平板共用这一套四行通栏。
  getPinyinLayout(theme, orientation):
    keyboardLayout(theme)['竖屏中文26键'],

  getButtonSize():
    keyboardLayout('light')['竖屏按键尺寸'],
}
