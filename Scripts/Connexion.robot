*** Settings ***
Documentation    Suite de tests pour l'execution de scripts Robots 
Library    SeleniumLibrary
Resource    ../Ressources/Keywords/Keywords.robot



*** Variables ***
${vURL}  http://localhost:8081
${vUsername}  6363824 
${vPassword}  Lemalien@237 
${vBrowser}  edge
${vProjectName}  ProjetRobotTest227
${vProjectDesc}  Description 
${vProjectKey}   test0011256
${vSiteProjet}   ProjetRobotTestSite.com
    
*** Test Cases *** 

# ma premiere connexion 
#Connexion    
# Etape 1 : Ouvrir le navigateur et aller sur la page de connexion
#   Open Browser    ${vURL}/login    ${vBrowser}
#    Maximize Browser Window
# Etape 2 : Saisir les informations de connexion et se connecter  
#    Input Text    //*[@id="username"]    ${vUsername}
#    Input Text   //*[@id="password"]    ${vPassword}   
#    Click Element  //*[@id="login-submit"]  



#Suppresion projet existant
Supprimer Projet
   
    Login    ${vURL}    ${vBrowser}    ${vUserName}    ${vPassword}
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
    Logout

