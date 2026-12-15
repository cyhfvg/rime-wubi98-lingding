// https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v2/overview/

// quote_keys=false 在大键盘对象上会让 jsonnet 0.22 的 YAML 导出卡住。
local yaml(value) = std.manifestYamlDoc(value, indent_array_in_object=true);

local config = {
  author: 'cyhfvg',
  name: '灵定',
  schemaVersion: 2,
  pinyin: {
    phone: {
      portrait: 'pinyin_26_portrait',
      landscape: 'pinyin_26_landscape',
    },
    pad: {
      portrait: 'pinyin_26_pad_portrait',
      landscape: 'pinyin_26_landscape',
      floating: 'pinyin_26_portrait',
    },
  },
  alphabetic: {
    phone: {
      portrait: 'alphabetic_26_portrait',
      landscape: 'alphabetic_26_landscape',
    },
    pad: {
      portrait: 'alphabetic_26_pad_portrait',
      landscape: 'alphabetic_26_landscape',
      floating: 'alphabetic_26_portrait',
    },
  },
  numeric: {
    phone: {
      portrait: 'numeric_9_portrait',
      landscape: 'numeric_9_landscape',
    },
    pad: {
      portrait: 'numeric_9_pad_portrait',
      landscape: 'numeric_9_landscape',
      floating: 'numeric_9_portrait',
    },
  },
  symbolic: {
    phone: {
      portrait: 'symbolic_portrait',
      landscape: 'symbolic_landscape',
    },
    pad: {
      portrait: 'symbolic_pad_portrait',
      landscape: 'symbolic_landscape',
      floating: 'symbolic_portrait',
    },
  },
};

local pinyin = import 'keyboard/pinyin_26.jsonnet';
local alphabetic = import 'keyboard/alphabetic_26.jsonnet';
local numericPortrait = import 'keyboard/numeric_9_portrait.jsonnet';
local numericLandscape = import 'keyboard/numeric_9_landscape.jsonnet';
local symbolic = import 'keyboard/symbolic_portrait.jsonnet';

local themes = ['light', 'dark'];
local boards = [
  { dir: 'pinyin_26', build: function(theme, profile) pinyin.new(theme, profile) },
  { dir: 'alphabetic_26', build: function(theme, profile) alphabetic.new(theme, profile) },
  { dir: 'numeric_9', build: function(theme, profile) if profile == '横屏' then numericLandscape.new(theme) else numericPortrait.new(theme, profile) },
  { dir: 'symbolic', build: function(theme, profile) symbolic.new(theme, profile) },
];
local variants = [
  { suffix: 'portrait', profile: '竖屏' },
  { suffix: 'landscape', profile: '横屏' },
  { suffix: 'pad_portrait', profile: '平板竖屏' },
];

{
  'config.yaml': std.manifestYamlDoc(config, indent_array_in_object=true, quote_keys=false),
} + std.foldl(
  function(acc, theme)
    std.foldl(
      function(acc2, board)
        std.foldl(
          function(acc3, variant)
            acc3 {
              [theme + '/' + board.dir + '_' + variant.suffix + '.yaml']: yaml(board.build(theme, variant.profile)),
            },
          variants,
          acc2
        ),
      boards,
      acc
    ),
  themes,
  {}
)
