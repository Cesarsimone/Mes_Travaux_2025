*** Settings ***
Documentation    Suite de tests pour l'execution de scripts Robots 
Library    SeleniumLibrary
Resource    ../Ressources/Keywords/Keywords.robot
# mes hooks globaux
Suite Setup    Login    ${vURL}    ${vBrowser}    ${vUserName}    ${vPassword} 
Suite Teardown    Logout




*** Variables ***
${vURL}  http://localhost:8081
${vUsername}  6363824 
${vPassword}  Lemalien@237 
${vBrowser}  edge
${vProjectName}  ProjetRobotTest227
${vProjectDesc}  Description 
${vProjectKey}   test0011256
${vSiteProjet}   ProjetRobotTestSite.com
${vTimeout}   10s
    
*** Test Cases *** 
Test case 1
   Supprimer Projet    ${vProjectKey}   ${vProjectName}
   Creer projet    ${vProjectName}    ${vProjectDesc}    ${vProjectKey}    ${vSiteProjet}
*** Keywords ***
#Suppresion projet existant
Supprimer Projet
    [Arguments]    ${vProjectKey}  ${vProjectName}  
    Wait Until Element Is Visible    //*[@id="top-menu"]/ul/li[4]/a 
    Click Element    //*[@id="top-menu"]/ul/li[4]/a
    Click Element    //*[@id="admin-menu"]/ul/li[1]/a
    Input Text    //*[@id="name"]   ${vProjectName}
    Click Element    //*[@id="content"]/form/fieldset/input[2]
    #Wait Until Element Is Visible    //*[@id="content"]/div[2]/table/tbody/tr[3]/td[4]/a[3]
    Click Element    //*[@id="content"]/div[2]/table/tbody/tr/td[4]/a[3]      
    #Wait Until Element Is Visible    //*[@id="content"]/div[2]/table/tbody/tr[3]/td[4]/a[3]
    Input Text    //*[@id="confirm"]   ${vProjectKey}
    Click Element    //*[@id="content"]/form/p/input


