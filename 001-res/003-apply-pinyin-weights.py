#!/usr/bin/env python3
"""用拼音词频重写五笔主词库权重，并修正少量词条。

同一词取多音里的最大权重。拼音库没有的单字写 1，没有的词语写 500。
25 个一级简码只在「字 + 一码」那一条上加 10000000，不加到全码。
词条顺序保持不变。
"""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PINYIN = ROOT / "pinyin_simp.dict.yaml"
GB = ROOT / "wubi98_gb2312.dict.yaml"
CI = ROOT / "wubi98_ci.dict.yaml"
MAIN = ROOT / "wubi98.dict.yaml"

LEVEL1 = {
    ("工", "a"), ("了", "b"), ("以", "c"), ("在", "d"), ("有", "e"),
    ("地", "f"), ("一", "g"), ("上", "h"), ("不", "i"), ("是", "j"),
    ("中", "k"), ("国", "l"), ("同", "m"), ("民", "n"), ("为", "o"),
    ("这", "p"), ("我", "q"), ("的", "r"), ("要", "s"), ("和", "t"),
    ("产", "u"), ("发", "v"), ("人", "w"), ("经", "x"), ("主", "y"),
}
LEVEL1_BONUS = 10_000_000

MISSING_CHAR = 1
MISSING_WORD = 500

ENCODER_OLD = (
    "    - length_in_range: [4, 10]  # 对于四至十字词\n"
    '      formula: "AaBaCaZa"       # 取第一字首码，第二字尾码、第三字首码、最后一字尾码'
)
ENCODER_NEW = (
    "    - length_in_range: [4, 30]  # 对于四字及以上的词，上限三十字\n"
    '      formula: "AaBaCaZa"       # 取第一字首码、第二字首码、第三字首码、末字首码'
)

GB_NOTE_OLD = 'note: "wubi98单字非gb2312码表,由至善词库中移除gb2312而来，作为额外外挂词库动态开启使用"'
GB_NOTE_NEW = 'note: "wubi98 GB2312 6763字主词库"'

GB_HEADER_OLD = "# wubi98 GB2312 6763字码表；权重统一为10010；"
GB_HEADER_NEW = "# wubi98 GB2312 6763字码表；权重取自拼音词频，一级简码另加 10000000；"


def load_freq(path: Path) -> dict[str, int]:
    text = path.read_text(encoding="utf-8")
    body = text.split("\n...\n", 1)[1]
    freq: dict[str, int] = {}
    for line in body.splitlines():
        if not line or line.startswith("#") or "\t" not in line:
            continue
        parts = line.split("\t")
        if len(parts) < 3:
            continue
        word, weight = parts[0], parts[2]
        try:
            value = int(float(weight))
        except ValueError:
            continue
        prev = freq.get(word)
        if prev is None or value > prev:
            freq[word] = value
    return freq


def weight_for(text: str, code: str, freq: dict[str, int]) -> int:
    if text in freq:
        weight = freq[text]
    elif len(text) == 1:
        weight = MISSING_CHAR
    else:
        weight = MISSING_WORD
    if (text, code) in LEVEL1:
        weight += LEVEL1_BONUS
    return weight


def rewrite_entries(path: Path, freq: dict[str, int], extra_lines: list[str] | None = None) -> None:
    original = path.read_text(encoding="utf-8")
    original = original.replace(ENCODER_OLD, ENCODER_NEW)
    original = original.replace(GB_NOTE_OLD, GB_NOTE_NEW)
    original = original.replace(GB_HEADER_OLD, GB_HEADER_NEW)

    out: list[str] = []
    seen_add = set()
    for line in original.splitlines(keepends=True):
        stripped = line.rstrip("\n")
        if "\t" not in stripped or stripped.startswith("#"):
            out.append(line)
            continue
        parts = stripped.split("\t")
        text, code = parts[0], parts[1]
        if text == "对不对" and code == "cfdc":
            continue
        if text in ("不是", "不要"):
            seen_add.add(text)
        weight = str(weight_for(text, code, freq))
        if len(parts) >= 3:
            parts[2] = weight
        else:
            parts.append(weight)
        newline = "\n" if line.endswith("\n") else ""
        out.append("\t".join(parts) + newline)

    if extra_lines:
        if out and not out[-1].endswith("\n"):
            out[-1] = out[-1] + "\n"
        for text, code in extra_lines:
            if text in seen_add:
                continue
            out.append(f"{text}\t{code}\t{weight_for(text, code, freq)}\n")

    path.write_text("".join(out), encoding="utf-8")


def patch_encoder(path: Path) -> None:
    text = path.read_text(encoding="utf-8")
    path.write_text(text.replace(ENCODER_OLD, ENCODER_NEW), encoding="utf-8")


def main() -> None:
    freq = load_freq(PINYIN)
    rewrite_entries(GB, freq)
    rewrite_entries(CI, freq, extra_lines=[("不是", "dijg"), ("不要", "disv")])
    patch_encoder(MAIN)


if __name__ == "__main__":
    main()
