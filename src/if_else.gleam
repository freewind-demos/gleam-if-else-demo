import gleam/io
import gleam/int
import gleam/bool

pub fn main() -> Nil {
  // Gleam 没有 if 表达式，使用 case
  let age = 20
  let is_adult = age >= 18

  // 使用 case 进行条件判断
  let result = case is_adult {
    True -> "成年人"
    False -> "未成年人"
  }
  io.println(result)

  // case 表达式 with else if 逻辑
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

  io.println("=== Demo 完成 ===")
}
