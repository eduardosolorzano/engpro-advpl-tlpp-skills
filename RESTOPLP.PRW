#include "protheus.ch"
#include "tbiconn.ch"
#include "totvs.ch"

/*/
______________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-------------------------------------------------------------------------+¦¦
¦¦¦Programa  ¦ RESROPL    ¦ Autor ¦ Wagner Gomes   ¦ Data  ¦ 16/04/2024		¦¦¦
¦¦+----------+--------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Executa integração cooperador logístico						¦¦¦
¦¦+----------+--------------------------------------------------------------¦¦¦
¦¦¦Alteração ¦ 																¦¦¦
¦¦+----------+--------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Exclusivo AFIP												¦¦¦
¦¦+----------+--------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
User Function RestOPLP(cResource,cPostParms)

Local cURI          := AllTrim(GetMv("ES_OPLURL")) // http://restdev.fulltimelogistica.com.br:8082/rest/WSAFIP
Local oRest         := FwRest():New(cURI)
Local cUserId       := AllTrim(GetMv("ES_OPLUSR")) // integracao.afip
Local cPassword     := AllTrim(GetMv("ES_OPLPSW")) // %totvs.fulltime@2025%
Local ctenantid     := AllTrim(GetMv("ES_OPLTID")) // 01,010201
//Local cGetParms     := "action=ADD"
Local nTimeOut      := GetMv("ES_OPLTOUT")          // 180
Local aHeader       := {}
Local cHeaderPost   := ""
Local cRetorno      := ""
Local lRetorno      := .F.
Local oObjJson      := Nil
Local cResult       := ""
Local aResult       := {}

Private EOL         := Chr(13 )+Chr(10)

If ValType(oRest) == "O"

    AAdd(aHeader, "tenantid: "+ctenantid)
    AAdd(aHeader, "Accept-Charset: utf-8")
    AAdd(aHeader, "Content-Type: application/json")
    AAdd(aHeader, "Authorization: Basic "+Encode64(cUserId+":"+cPassword))
        
    cRetorno := HttpPost(cURI+cResource, , cPostParms, nTimeOut, aHeader, @cHeaderPost)
    
    If ValType(cRetorno) == "C"

        If FWJsonDeserialize(cRetorno, @oObjJson)
        
            If at("CODE",Upper(cRetorno)) == 0 .and. at("MESSAGE",Upper(cRetorno)) == 0 
            
                cStatus := oOBJJSON:STATUSINTEGRACAO
                cCdMsg  := oOBJJSON:CODIGOMENSAGEM
                cDscMsg := FwNoAccent(DecodeUTF8(oOBJJSON:DESCRICAOMENSAGEM))
                cLog    := FwNoAccent(DecodeUTF8(oOBJJSON:LOG))
                
                cResult := "Status: "+cStatus+EOL
                cResult += "CdMensagem: "+cCdMsg+"-"+cDscMsg+EOL
                cResult += "Obs.: "+cLog
        
                aadd(aResult,{"Status da Integracao: ",cStatus})
                aadd(aResult,{"Mensagem: ",cCdMsg+"-"+cDscMsg})
                aadd(aResult,{"Obs.: ",cLog})
        
                If cStatus <> "ERRO"
                    lRetorno := .T.
                EndIf
        
            ElseIf at("CODE",Upper(cRetorno)) > 0
        
                    cCdMsg  := Alltrim(Str(oOBJJSON:CODE))
                    cDscMsg := oOBJJSON:MESSAGE
                    cStatus := "ERRO"
                    cResult := "Status: "+cStatus+EOL
                    cResult += "CdMensagem: "+cCdMsg+"-"+cDscMsg+EOL
                    cResult += "Obs.: "

                    aadd(aResult,{"Status da Integracao:",cStatus})
                    aadd(aResult,{"Mensagem:",cCdMsg+"-"+cDscMsg})
                    aadd(aResult,{"Obs.: "," "})

            ElseIf at("MESSAGE",Upper(cRetorno)) > 0

                    cCdMsg  := "FALHA"
                    cDscMsg := oOBJJSON:MESSAGE
                    cStatus := "ERRO"
                    cResult := "Status: "+cStatus+EOL
                    cResult += "CdMensagem: "+cCdMsg+"-"+cDscMsg+EOL
                    
                    aadd(aResult,{"Status da Integracao:",cStatus})
                    aadd(aResult,{"Mensagem:",cCdMsg+"-"+cDscMsg})
                    aadd(aResult,{"Obs.: "," "})
                
            Else
                
                    cResult := "Status: FALHA"+EOL
                    cResult += "CdMensagem: FALHA-"+cRetorno+EOL
                    cResult += "Obs.: "

                    aadd(aResult,{"Status da Integracao:","FALHA"})
                    aadd(aResult,{"Mensagem: FALHA-",cRetorno})
                    aadd(aResult,{"Obs.: "," "})

            EndIf
        
        Else
            cResult := "Status: FALHA"+EOL
            cResult += "CdMensagem: FALHA-"+cRetorno+EOL
            cResult += "Obs.: "

            aadd(aResult,{"Status da Integracao:","FALHA"})
            aadd(aResult,{"Mensagem: FALHA-",cRetorno})
            aadd(aResult,{"Obs.: "," "})

        Endif
    
    Else
        
        cResult := "Status: INDEFINIDO"+EOL
        cResult += "CdMensagem: 0-Indefinido"+EOL
        cResult += "Obs.: Nao houve Retorno da API"

        aadd(aResult,{"Status da Integracao:","INDEFINIDO"})
        aadd(aResult,{"Mensagem:","0-Indefinido"})
        aadd(aResult,{"Obs.: ","Nao houve Retorno da API"})

    EndIF

Endif

Return({lRetorno,cResult,aResult})
