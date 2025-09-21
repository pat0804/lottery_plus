*** Settings ***
Library            SeleniumLibrary

*** Keywords ***
Login website with input email and password
    [Arguments]    ${email}    ${password}
    Wait Until Element Is visible    xpath://button//div//span[contains(text(), "เข้าสู่ระบบ / สมัครสมาชิก")]    5s
    Element Should Be Visible        xpath://button//div//span[contains(text(), "เข้าสู่ระบบ / สมัครสมาชิก")]
    Click Element                    xpath://button//div//span[contains(text(), "เข้าสู่ระบบ / สมัครสมาชิก")]
    #Email
    Wait Until Element Is Visible    xpath://input[@placeholder="อีเมล"]    5s
    Element Should Be Visible        xpath://input[@placeholder="อีเมล"]
    Input text                       xpath://input[@placeholder="อีเมล"]    ${email}
    #Password
    Wait Until Element Is Visible    xpath://input[@placeholder="รหัสผ่าน"]    5s
    Element Should Be Visible        xpath://input[@placeholder="รหัสผ่าน"]
    Input Text                       xpath://input[@placeholder="รหัสผ่าน"]    ${password}
    #Submit
    Wait Until Element Is Visible    xpath://*[@type="submit" and contains(text(), "เข้าสู่ระบบ")]    5s
    Element Should Be Visible        xpath://*[@type="submit" and contains(text(), "เข้าสู่ระบบ")]
    Click Element                    xpath://*[@type="submit" and contains(text(), "เข้าสู่ระบบ")]

Login website with scan QR code
    Wait Until Element Is visible    xpath://button//div//span[contains(text(), "เข้าสู่ระบบ / สมัครสมาชิก")]   5s
    Element Should Be Visible        xpath://button//div//span[contains(text(), "เข้าสู่ระบบ / สมัครสมาชิก")]
    Click Element                    xpath://button//div//span[contains(text(), "เข้าสู่ระบบ / สมัครสมาชิก")]
    #QR
    Wait Until Element Is Visible    xpath://span[normalize-space()="เข้าสู่ระบบด้วยคิวอาร์โค้ด"]    5s
    Element Should Be Visible        xpath://span[normalize-space()="เข้าสู่ระบบด้วยคิวอาร์โค้ด"]
    Click Element                    xpath://span[normalize-space()="เข้าสู่ระบบด้วยคิวอาร์โค้ด"]
    #Scan
    Wait Until Element Is Visible    xpath://div//h2[normalize-space()="เข้าสู่ระบบด้วยคิวอาร์โค้ด"]    5s
    Element Should Be Visible        xpath://div//h2[normalize-space()="เข้าสู่ระบบด้วยคิวอาร์โค้ด"]
    Click Element                    xpath://div//h2[normalize-space()="เข้าสู่ระบบด้วยคิวอาร์โค้ด"]
    ###Step to scan QR code from line
    Wait Until Element Is Visible    xpath://div[@class="logo-navbar_logo_navbar_big_logo__GAYOF"]        30s  