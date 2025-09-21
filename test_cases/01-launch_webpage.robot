*** Settings ***
Library           SeleniumLibrary

Variables         ../variables/setting.py
Resource          ../keywords/default_keywords.robot
Resource          ../keywords/login_keywords.robot

*** Test Cases ***
Verify Launch webpage
    [Documentation]    To verify user open website success
    [Tags]    webpage    TC_LOGIN_001    test
    Given Open Lottery plus Website     #mode=incognito
    When Login website with scan QR code



    
