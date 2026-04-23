# Unit Test Skill

Write GoogleTest unit tests that are fast, isolated, readable, and thorough.

## When to Use

- After implementing any public function or class
- When fixing a bug — write the failing test first, then the fix
- When adding a mock for an external dependency

---

## Test Structure

### File Layout

- One test file per source file: `my_feature.cc` → `my_feature_test.cc`.
- Place test files in `tests/unit/`.
- Register in `tests/unit/CMakeLists.txt`:
  ```cmake
  AddUnitTest(my_feature_test my_feature_test.cc)
  target_link_libraries(my_feature_test PRIVATE my_lib)
  ```
  Use `AddMockUnitTest()` when the test file uses GMock.

### Naming

```
TEST(SuiteName, MethodName_Scenario_ExpectedResult)
```

Examples:
```cpp
TEST(Calculator, Add_PositiveNumbers_ReturnsSum)
TEST(Calculator, Divide_ByZero_ReturnsError)
TEST(Parser, Parse_EmptyInput_ReturnsEmptyVector)
```

### Arrange – Act – Assert

Every test follows this pattern:
```cpp
TEST(MyClass, Method_Scenario_Expected) {
    // Arrange
    MyClass obj(initial_value);

    // Act
    const auto result = obj.Method(input);

    // Assert
    EXPECT_EQ(result, expected_value);
}
```

---

## GTest Macros

| Macro                          | Use                                           |
|--------------------------------|-----------------------------------------------|
| `EXPECT_EQ(a, b)`             | Non-fatal equality check                      |
| `EXPECT_NE(a, b)`             | Non-fatal inequality check                    |
| `EXPECT_TRUE(cond)`           | Non-fatal boolean check                       |
| `EXPECT_THAT(val, matcher)`   | Non-fatal matcher check (use with GMock)      |
| `ASSERT_EQ(a, b)`             | Fatal equality — stops the test on failure    |
| `ASSERT_TRUE(cond)`           | Fatal boolean — stops the test on failure     |
| `EXPECT_THROW(expr, ExcType)` | Verify an exception is thrown                 |
| `EXPECT_NO_THROW(expr)`       | Verify no exception is thrown                 |

Use `EXPECT_*` by default. Use `ASSERT_*` only when continuing after a failure
would crash or produce misleading results.

### Test Fixtures

Use `TEST_F` when multiple tests share setup or teardown:
```cpp
class MyFixture : public ::testing::Test {
 protected:
    void SetUp() override { /* runs before each test */ }
    void TearDown() override { /* runs after each test */ }

    MyClass obj_;
};

TEST_F(MyFixture, Method_Scenario_Expected) {
    EXPECT_EQ(obj_.Method(), expected);
}
```

---

## GMock

Use GMock to replace external dependencies (I/O, network, time, file system)
with controllable fakes. Do not mock internal logic — only boundaries.

```cpp
class MockDatabase : public DatabaseInterface {
 public:
    MOCK_METHOD(bool, Connect, (std::string_view host), (override));
    MOCK_METHOD(std::vector<Row>, Query, (std::string_view sql), (override));
};

TEST_F(ServiceTest, Query_OnSuccess_ReturnsParsedRows) {
    MockDatabase db;
    EXPECT_CALL(db, Connect("localhost")).WillOnce(Return(true));
    EXPECT_CALL(db, Query(_)).WillOnce(Return(fake_rows));

    Service svc(&db);
    EXPECT_EQ(svc.FetchUsers(), expected_users);
}
```

---

## Coverage Requirements

Every public function must have tests covering:

1. **Happy path** — correct inputs produce the expected output.
2. **Boundary values** — empty, zero, maximum, minimum.
3. **Error / failure path** — bad input, unavailable dependency, overflow.

---

## Rules

- Tests must be independent — no test may depend on the execution order of
  another test or shared mutable global state.
- Each test verifies one logical behaviour (one reason to fail).
- Test code follows the same Google C++ style as production code.
- Tests must run in under 1 second each; anything slower needs a justification
  comment.
- Never disable a test with `DISABLED_` prefix unless a tracking issue is
  opened and linked in a comment.
