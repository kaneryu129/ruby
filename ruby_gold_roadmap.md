# Ruby Gold 学習ロードマップ

## 前提

- 目標: Ruby Association Certified Ruby Programmer Gold の取得
- 現在地: Ruby Silver は約1年前に取得済み
- 学習期間: 約1か月
- 学習スタイル: 実際にコードを動かす、問題を解く、間違えた理由を言語化する
- 想定ペース: 週3〜4日、1回60〜90分程度

毎日勉強できない前提で、1週間ごとに「必須」と「余裕があれば」を分けます。忙しい週は必須だけを終わらせれば進捗として十分です。

## 全体方針

Ruby Gold は、単なる暗記よりも「Ruby がなぜその挙動になるのか」を問われやすい試験です。特に以下を重視します。

- クラス、モジュール、継承、メソッド探索
- ブロック、Proc、lambda、クロージャ
- 例外処理、ensure、rescue、raise
- Enumerator、Enumerable
- オブジェクトモデル、特異メソッド、特異クラス
- 定数探索、スコープ
- 標準ライブラリの基本
- Silver 範囲の再確認

## 推奨ディレクトリ構成

```text
.
├── ruby_gold_roadmap.md
├── notes/
│   ├── week1.md
│   ├── week2.md
│   ├── week3.md
│   └── mistakes.md
├── code/
│   ├── object_model.rb
│   ├── block_proc_lambda.rb
│   ├── module_method_lookup.rb
│   ├── constants_scope.rb
│   └── enumerable_enum.rb
└── quizzes/
    ├── week1.md
    ├── week2.md
    ├── week3.md
    └── final_review.md
```

## 1週目: Silver 復習と Ruby Gold の土台作り

### 目的

忘れている Silver 範囲を戻しつつ、Gold の中心である Ruby のオブジェクトモデルに入る準備をします。

### 必須タスク

- Ruby の基本文法を軽く復習する
- 配列、Hash、Range、Symbol、String の主要メソッドを確認する
- クラス、インスタンス、インスタンス変数、クラス変数、定数を復習する
- 継承と `super` の挙動をコードで確認する
- `public`、`protected`、`private` の違いを確認する
- 模擬問題または練習問題を20〜30問解く
- 間違えた問題を `notes/mistakes.md` に記録する

### コードで確認するテーマ

```ruby
class Parent
  def greet
    "parent"
  end
end

class Child < Parent
  def greet
    super + " child"
  end
end

p Child.new.greet
```

確認すること:

- `super` に引数を渡さない場合と `super()` の違い
- メソッドの可視性
- クラス変数とクラスインスタンス変数の違い
- `self` がどこで何を指すか

### 余裕があれば

- Ruby 公式リファレンスで `Array`、`Hash`、`Enumerable` を眺める
- Silver レベルの問題を50問程度まとめて解く

### 週末チェック

- `self` の値を説明できる
- `super` と `super()` の違いを説明できる
- `private` メソッドがレシーバ付きで呼べるかどうか説明できる
- 間違えた問題を10個以上記録している

## 2週目: オブジェクトモデル、モジュール、メソッド探索

### 目的

Ruby Gold の重要領域である、メソッド探索、モジュール、特異メソッド、特異クラスを理解します。

### 必須タスク

- `include`、`extend`、`prepend` の違いを確認する
- メソッド探索順を `ancestors` で確認する
- 特異メソッドを定義して挙動を確認する
- クラスメソッドの定義方法を複数パターン試す
- `method_missing` と `respond_to_missing?` の基本を確認する
- 練習問題を30〜50問解く
- 間違えた問題を分類する

### コードで確認するテーマ

```ruby
module A
  def call
    "A"
  end
end

module B
  def call
    "B"
  end
end

class Sample
  include A
  prepend B

  def call
    "Sample"
  end
end

p Sample.ancestors
p Sample.new.call
```

確認すること:

- `include` と `prepend` で探索順がどう変わるか
- `extend` はどのオブジェクトにメソッドを追加するか
- `class << self` の意味
- 特異メソッドがどこに定義されるか

### 余裕があれば

- `Module#included`、`Module#extended`、`Module#prepended` を試す
- `define_method` と通常の `def` のスコープ差を確認する

### 週末チェック

- `include`、`extend`、`prepend` の違いを説明できる
- `ancestors` の結果からメソッド探索順を読める
- 特異メソッドとクラスメソッドの関係を説明できる
- `method_missing` を使うときの注意点を説明できる

## 3週目: ブロック、Proc、lambda、Enumerator、例外

### 目的

Gold で混乱しやすい、ブロック周辺と Enumerator、例外処理を重点的に固めます。

### 必須タスク

- ブロック引数、`yield`、`block_given?` を確認する
- `Proc.new`、`proc`、`lambda` の違いを確認する
- `return`、`break`、引数チェックの違いをコードで確認する
- `Enumerable` と `Enumerator` の関係を確認する
- `each`、`map`、`select`、`inject`、`lazy` を使ってみる
- `begin`、`rescue`、`else`、`ensure` の実行順を確認する
- 練習問題を40〜60問解く

### コードで確認するテーマ

```ruby
def proc_sample
  p = Proc.new { return "from proc" }
  p.call
  "after proc"
end

def lambda_sample
  l = -> { return "from lambda" }
  l.call
  "after lambda"
end

p proc_sample
p lambda_sample
```

確認すること:

- Proc と lambda の `return` の違い
- 引数の数が合わない場合の違い
- `break` を使った場合の違い
- ブロックがクロージャとして外側の変数を参照できること

### 例外処理で確認すること

```ruby
begin
  raise "error"
rescue RuntimeError => e
  p [:rescue, e.message]
else
  p :else
ensure
  p :ensure
end
```

確認すること:

- `else` がいつ実行されるか
- `ensure` がいつ実行されるか
- rescue する例外クラスの範囲
- rescue 修飾子の挙動

### 余裕があれば

- `Fiber` の基本を軽く確認する
- `Enumerator.new` で独自 Enumerator を作る
- `lazy` を使って無限リストを扱う

### 週末チェック

- Proc と lambda の違いを3つ説明できる
- `Enumerable` を使うために必要なメソッドを説明できる
- 例外処理の実行順を説明できる
- Enumerator を返すメソッドの挙動を説明できる

## 4週目: 定数探索、標準ライブラリ、総仕上げ

### 目的

弱点を潰し、試験形式に近い問題演習へ寄せます。新しい知識を増やしすぎず、間違いの再発防止に集中します。

### 必須タスク

- 定数探索と名前空間を確認する
- `autoload`、`require`、`load` の違いを確認する
- 標準ライブラリの頻出項目を確認する
- これまでの `notes/mistakes.md` を復習する
- 模擬問題を本番形式で1〜2回解く
- 正解した問題も、根拠が曖昧なら復習対象にする

### コードで確認するテーマ

```ruby
X = "top"

module M
  X = "module"

  class C
    p X
  end
end
```

確認すること:

- ネストした定数探索
- `::X` と `M::X` の違い
- `class M::C` と `module M; class C; end; end` の違い

### 標準ライブラリの確認候補

- `date`
- `time`
- `json`
- `csv`
- `set`
- `stringio`
- `forwardable`
- `singleton`
- `delegate`
- `fileutils`

すべてを深掘りする必要はありません。代表的な使い方と、問題で問われやすい戻り値やクラス名を確認します。

### 余裕があれば

- Ruby 公式ドキュメントで曖昧なメソッドを確認する
- 過去に間違えた問題だけを解き直す
- 自分で3択問題を作ってみる

### 試験直前チェック

- 間違えた問題をすべて再確認した
- `include`、`extend`、`prepend` の違いを即答できる
- Proc と lambda の違いを即答できる
- 定数探索の問題で探索順を追える
- 例外処理の `else` と `ensure` を説明できる
- `Enumerable` と `Enumerator` の関係を説明できる

## 1か月の進め方

### 標準ペース

週4日学習する場合:

- Day 1: インプット 60分
- Day 2: コード確認 60〜90分
- Day 3: 問題演習 60分
- Day 4: 間違い復習 60分

### 忙しい週の最低ライン

週2日しか学習できない場合:

- Day 1: 重要テーマを1つだけコードで確認
- Day 2: 問題を20問解いて、間違いだけ記録

完璧に消化するより、毎週「コードで確認したこと」と「間違いログ」を残すことを優先します。

## 間違いログの書き方

`notes/mistakes.md` に以下の形式で記録します。

```md
## 2026-05-10

### 問題テーマ

Proc と lambda の return の違い

### 間違えた理由

lambda の return は呼び出し元メソッドから抜けると思っていた。

### 正しい理解

lambda の return は lambda 自身から戻る。Proc の return は定義されたメソッドから戻ろうとする。

### 再確認コード

```ruby
def sample
  l = -> { return :lambda_return }
  l.call
  :method_return
end

p sample
```
```

## 学習時のルール

- 問題を解く前に、必ず予想を書いてから実行する
- 実行結果が予想と違ったら、なぜ違ったかを一文で残す
- 正解しても根拠が曖昧なら復習対象にする
- 1日で詰め込みすぎない
- Ruby の挙動は、暗記よりも小さいコードで確認する

## 最終週の優先順位

試験直前は、新しい範囲を広げすぎず、以下の順で復習します。

1. 間違いログ
2. メソッド探索
3. Proc / lambda / ブロック
4. 定数探索
5. 例外処理
6. Enumerable / Enumerator
7. 標準ライブラリ

## 初日にやること

1. `notes/`、`code/`、`quizzes/` ディレクトリを作る
2. `notes/mistakes.md` を作る
3. Silver 復習問題を20問解く
4. `code/object_model.rb` に `self` と `super` の確認コードを書く
5. 間違えた内容を1つ以上記録する

## ゴール

1か月後に目指す状態:

- Ruby Gold の頻出テーマを一通り説明できる
- コードを見て、実行結果をある程度予測できる
- 間違えた問題の理由を自分の言葉で説明できる
- 本番形式の問題で安定して合格ラインを超えられる

