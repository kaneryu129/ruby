# Week 1 Notes

## 今週のテーマ

- Silver 復習
- `self`
- `super`
- メソッド可視性
- クラス変数とクラスインスタンス変数

## 学習メモ

## 2026-05-12: Day 1

### 今日のゴール

- Ruby のオブジェクトモデルを思い出す
- `self` が場所によって変わることを確認する
- `super` と `super()` の違いをコードで確認する
- 予想と実行結果が違った箇所を `notes/mistakes.md` に記録する

### 進め方

1. `ruby code/object_model.rb` を実行する
2. 各セクションの出力を読む前に、結果を予想する
3. 予想と違った出力にコメントを追加する
4. 間違えた内容を `notes/mistakes.md` に記録する

## 今日動かしたコード

- `code/object_model.rb`

## わかったこと

- `class` の直下に書いた処理は、クラス定義を読んだ時点で実行される。
- `SelfSample.new("ruby")` はインスタンスを生成して、`sample` に代入している。
- `sample.instance_method_self` は、`sample` にインスタンスメソッドを呼ばせている。

### 復習用: `self`

```text
class の直下の self
=> クラス自身
=> SelfSample

インスタンスメソッド内の self
=> そのメソッドを呼んだインスタンス
=> 今回は sample と同じオブジェクト

クラスメソッド内の self
=> クラス自身
=> SelfSample
```

`sample` は変数名なので、`puts self` の結果に `sample` とは表示されない。  
表示されるのは、`#<SelfSample:0x...>` のようなオブジェクトのデフォルト表現。

### 復習用: `super` と `super()`

- `super`
  - 親クラスの同名メソッドを呼ぶ
  - 現在のメソッドに渡された引数を、そのまま親へ渡す

- `super()`
  - 親クラスの同名メソッドを呼ぶ
  - 引数なしで親へ渡す

#### 今回の例

```ruby
ChildWithImplicitSuper.new.greet("Ruby")
```

`super` が `"Ruby"` を親の `greet` に渡す。

```text
Hello, Ruby
```

```ruby
ChildWithExplicitSuper.new.greet("Ruby")
```

`super()` は引数なしで親の `greet` を呼ぶ。

```text
Hello, anonymous
```

#### 補足

```ruby
def greet(name = "anonymous")
```

これは条件ではなく、引数のデフォルト値。  
引数が渡されなかったときに `"anonymous"` が使われる。

```ruby
def greet(_name)
```

`_name` は普通の引数。  
先頭の `_` は「受け取るけど使わない」という目印。

## 次回確認すること

- 
