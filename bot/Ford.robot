*** Settings ***
Library    SeleniumLibrary    timeout=1200s    implicit_wait=5s
Suite Setup    Open Browser    https://reg.up.ac.th/    Chrome
Suite Teardown    Close Browser

*** Variables ***
${USERNAME}    67024975
${PASSWORD}    Ford1048@
${WRONG_PASSWORD}    wrong_password

*** Keywords ***
Input Username
    Input Text    //*[@id="username"]    ${USERNAME}

Input Password
    Input Text    //*[@id="password"]    ${PASSWORD}

Input Wrong Password
    Input Text    //*[@id="password"]    ${WRONG_PASSWORD}

Click Login Button
    Click Button    //*[@id="loginBtn"]

Open Grade Menu
    Click Element    //*[@id="menu-grade"]

Open GPA Page
    Click Element    //*[@id="menu-gpa"]

*** Test Cases ***
F01_1_TC1 Login Success
    Input Username
    Input Password
    Click Login Button
    Page Should Contain    หน้าหลักนิสิต
F01_2_TC2 Login Failed With Wrong Password
    Input Username
    Input Wrong Password
    Click Login Button
    Page Should Contain    รหัสผ่านไม่ถูกต้อง
F02_1_TC1 Calculate GPA Normal
    Input Username
    Input Password
    Click Login Button
    Open GPA Page
    Page Should Contain    GPA
F02_2_TC2 GPA Below Criteria
    Input Username
    Input Password
    Click Login Button
    Open GPA Page
    Page Should Contain    เสี่ยงต่อการรีไทร์
