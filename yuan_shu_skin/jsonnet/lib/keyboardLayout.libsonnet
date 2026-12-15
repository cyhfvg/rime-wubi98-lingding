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
  '竖屏英文26键': {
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
            { Cell: 'xButton' },
            { Cell: 'cButton' },
            { Cell: 'vButton' },
            { Cell: 'bButton' },
            { Cell: 'nButton' },
            { Cell: '^_^Button' },
            { Cell: 'backspaceButton' },
          ],
        },
      },
      {
        HStack: {
          subviews: [
            { Cell: '123Button' },
            { Cell: 'spaceButton' },
            // { Cell: 'spaceRightButton' },
            // {
            //   "Cell": "EnZhButton"
            // },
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
    '普通键size': {
      width: {
        percentage: 0.1,
      },
    },
    't键size': {
      width: '200/784',
    },
    'y键size': {
      width: '200/784',
    },
    'a键size': {
      width: {
        percentage: 0.15,
      },
    },
    'a键bounds': {
      width: '2/3',
      alignment: 'right',
    },
    'l键size': {
      width: {
        percentage: 0.15,
      },
    },
    'l键bounds': {
      width: '2/3',
      alignment: 'left',
    },
    'shift键size': {
      width: {
        percentage: 0.20,
      },
    },
    'backspace键size': {
      width: {
        percentage: 0.20,
      },
    },
    'symbol键size': {
      width: {
        percentage: 0.15,
      },
    },
    '123键size': {
      width: {
        percentage: 0.2,
      },
    },
    'space键size': {
      width: {
        percentage: 0.5,
      },
    },
    'spaceRight键size': {
      width: {
        percentage: 0.1,
      },
    },
    'enter键size': {
      width: {
        percentage: 0.2,
      },
    },
  },

  'symbolic按键尺寸': {

    '普通键size': {
      width: {
        percentage: 0.1,
      },
    },

    '返回键size': {
      width: {
        percentage: 0.2,
      },
    },

    'shift键size': {
      width: {
        percentage: 0.10,
      },
    },

    'lock键size': {
      width: {
        percentage: 0.10,
      },
    },

    'backspace键size': {
      width: {
        percentage: 0.10,
      },
    },

    'space键size': {
      width: {
        percentage: 0.2,
      },
    },
    'enter键size': {
      width: {
        percentage: 0.2,
      },
    },
  },
};

{
  // 横屏和平板与竖屏同一套四行通栏，键宽用百分比。
  getPinyinLayout(theme, orientation):
    keyboardLayout(theme)['竖屏中文26键'],

  getEnLayout(theme, orientation):
    keyboardLayout(theme)['竖屏英文26键'],

  getButtonSize(theme, orientation):
    keyboardLayout(theme)['竖屏按键尺寸'],

  getSymbolicButtonSize(theme):
    keyboardLayout(theme)['symbolic按键尺寸'],
}
