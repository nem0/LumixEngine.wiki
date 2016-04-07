#How to create a new unit test

1. Open the Visual Studio solution in projects/LumixEngine.sln
2. There is a unit_tests project
3. Create a new cpp file in suitable location and add it to [projects/genie.lua](https://github.com/nem0/LumixEngine/blob/master/projects/genie.lua)
4. Create a function with following prototype:
    ```
    void UT_someTest(const char* params);
    ```
5. fill the function with your tests using macro LUMIX_EXPECT(bool)
6. register the function with following macro:
    ```
    REGISTER_TEST("unit_tests/core/someTest", UT_someTest, "")
    ```

