*** Settings ***
Library            SeleniumLibrary
Variables          ../variables/setting.py

*** Keywords ***
Open Lottery plus Website
    [Arguments]    ${mode}=${EMPTY}
    IF  "${mode}" == "${EMPTY}"
        IF  ${DEBUG_MODE}
            Open Browser       url=${BASE_URL}      browser=${BROWSER}    options=add_experimental_option("detach", True);add_experimental_option("excludeSwitches", ["enable-logging"])
        ELSE
            Open Browser       url=${BASE_URL}      browser=${BROWSER}    options=add_argument("--headless=new");add_experimental_option("excludeSwitches", ["enable-logging"])
        END
        Maximize Browser Window
        # Accept Cookies If Present
    END
    IF  "${mode}" == "incognito"
        ###Open via incognito for solve chrome alert change password
        IF  ${DEBUG_MODE}
            Open Browser    url=${BASE_URL}    browser=${BROWSER}    options=add_experimental_option("detach", True);add_experimental_option("excludeSwitches", ["enable-logging"]);add_argument("--incognito")
        ELSE
            Open Browser    url=${BASE_URL}    browser=${BROWSER}    options=add_argument("--headless=new");add_experimental_option("excludeSwitches", ["enable-logging"]);add_argument("--incognito")
        END
        Maximize Browser Window
        # Accept Cookies If Present
    END

# Accept Cookies If Present
#     Wait Until Element Is Visible    xpath://button[.//span[contains(text(), "ยอมรับทั้งหมด")]]     5s
#     ${exists}=    Run Keyword And Return Status    Element Should Be Visible    xpath://button[.//span[contains(text(), "ยอมรับทั้งหมด")]]
#     Run Keyword If    ${exists}    Click Element    xpath://button[.//span[contains(text(), "ยอมรับทั้งหมด")]]
