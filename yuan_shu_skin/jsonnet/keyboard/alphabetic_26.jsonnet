local letter = import 'letter_26.jsonnet';

{
  new(theme, profile): letter.new(theme, profile, 'alphabetic'),
}
