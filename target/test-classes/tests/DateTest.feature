Feature: Kiem thu tu dong Lab 3 voi Karate

  Background:
    # Khai báo đường dẫn tới class Java chứa code
    * def DateUtils = Java.type('utils.DateUtils')

  # --- TEST HÀM DayInMonth ---
  Scenario: Thang 2 nam nhuan (Gia tri bien)
    * def days = DateUtils.DayInMonth(2, 2024)
    * match days == 29

  Scenario: Thang 2 nam thuong
    * def days = DateUtils.DayInMonth(2, 2023)
    * match days == 28

  # --- TEST HÀM CheckDate ---
  # Dùng Scenario Outline để chạy 1 bảng dữ liệu, giống với Data-Driven Testing
  Scenario Outline: Kiem tra su hop le cua ngay thang nam
    * def isValid = DateUtils.CheckDate(<day>, <month>, <year>)
    * match isValid == <expected>

    Examples:
      | day | month | year | expected |
      # Phân vùng hợp lệ
      | 15  | 8     | 2023 | true     |
      | 29  | 2     | 2024 | true     |
      # Phân vùng không hợp lệ (Lỗi tháng, lỗi ngày, biên âm...)
      | 31  | 4     | 2023 | false    |
      | 29  | 2     | 2023 | false    |
      | 0   | 5     | 2023 | false    |
      | 15  | 13    | 2023 | false    |