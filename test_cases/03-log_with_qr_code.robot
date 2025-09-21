*** Settings ***
Library           SeleniumLibrary

Variables         ../variables/setting.py
Resource          ../keywords/default_keywords.robot
Resource          ../keywords/login_keywords.robot

*** Test Cases ***
Verify Login with QR code
    [Documentation]    To verify user can login success with QR code
    [Tags]    login    qrcode    TC_LOGIN_003
    Given Open Lottery plus Website     #mode=incognito
    When Login website with scan QR code



    
