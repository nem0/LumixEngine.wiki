#How to create a new unit test

1. Open the Visual Studio solution in projects/LumixEngine.sln
2. There is a unit_tests project
3. Create a new cpp file in suitable location and add it to projects/CMakeLists.txt
4. Create a function with following prototype:
    ```
    void UT_someTest(const char* params);
    ```
5. fill the function with your tests
6. register the function with following macro:
    ```
    REGISTER_TEST("unit_tests/core/someTest", UT_someTest, "")
    ```

You can use any of the following macros in your function:
* LUMIX_EXPECT_EQ
* LUMIX_EXPECT_NE
* LUMIX_EXPECT_GT
* LUMIX_EXPECT_LT
* LUMIX_EXPECT_GE
* LUMIX_EXPECT_LE
* LUMIX_EXPECT_CLOSE_EQ
* LUMIX_EXPECT_CLOSE_NE
* LUMIX_EXPECT_TRUE
* LUMIX_EXPECT_FALSE
* LUMIX_EXPECT_NULL
* LUMIX_EXPECT_NOT_NULL