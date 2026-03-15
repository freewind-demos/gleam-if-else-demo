# Gleam 条件表达式

## 简介

本 Demo 展示 Gleam 语言中的条件表达式用法。

**重要提示**：Gleam **没有**传统的 `if-else` 表达式！必须使用 `case` 表达式进行条件判断。

## 基本原理

### 为什么 Gleam 没有 if 表达式？

Gleam 设计选择使用 `case` 表达式统一处理所有条件逻辑，这是因为：
- 保持语言简洁统一
- 更好地支持模式匹配
- 强制显式处理所有分支

## 启动和使用

### 运行环境

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 基本 case 表达式

Gleam 使用 `case ... of` 语法进行条件判断：

```gleam
let age = 20
let is_adult = age >= 18

let result = case is_adult {
  True -> "成年人"
  False -> "未成年人"
}
```

### 带守卫条件的 case

使用 `if` 子句添加额外条件：

```gleam
let score = 85

let grade = case score {
  s if s >= 90 -> "A"
  s if s >= 80 -> "B"
  s if s >= 70 -> "C"
  _ -> "D"
}
```

- `s if s >= 90` 意思是"当 s >= 90 时"
- `_` 是通配符，匹配所有其他情况

### 布尔表达式

Gleam 支持标准的布尔运算符：

```gleam
let is_student = True
let has_discount = is_student && age < 25
```

## 关键代码详解

```gleam
import gleam/io
import gleam/int
import gleam/bool

pub fn main() -> Nil {
  // case 条件表达式
  let age = 20
  let is_adult = age >= 18

  let result = case is_adult {
    True -> "成年人"
    False -> "未成年人"
  }
  io.println(result)

  // case 守卫条件
  let score = 85
  let grade = case score {
    s if s >= 90 -> "A"
    s if s >= 80 -> "B"
    s if s >= 70 -> "C"
    _ -> "D"
  }
  io.println("成绩: " <> grade)

  // 布尔表达式
  let is_student = True
  let has_discount = is_student && age < 25
  io.println("折扣: " <> bool.to_string(has_discount))
}
```

## 总结

- Gleam 没有 `if-else` 表达式
- 使用 `case ... of` 进行条件判断
- 使用守卫条件 (`s if 条件`) 实现分支逻辑
- 使用 `_` 作为通配符匹配剩余情况
