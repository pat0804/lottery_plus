*** Settings ***
Library           SeleniumLibrary

Variables         ../variables/setting.py
Resource          ../keywords/default_keywords.robot
Resource          ../keywords/login_keywords.robot

*** Variables ***
${email}        pattarada@gmail.com  
${password}     AB_123456

*** Test Cases ***
Verify Login with valid email and password
    [Documentation]    To verify user can login success with valid email and password
    [Tags]    login    email    password    TC_LOGIN_002
    Given Open Lottery plus Website     #mode=incognito
    When Login website with input email and password    ${email}     ${password}



    
