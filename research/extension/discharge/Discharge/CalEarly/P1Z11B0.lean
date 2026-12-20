import Discharge.CalEarly.P1Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z11B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z11D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7116045697188⟩,⟨false,7117676740341⟩⟩
private def halfA : Iv := ⟨⟨false,3664268897757⟩,⟨false,3664288875233⟩⟩
private def midB : Iv := ⟨⟨false,14574333428539⟩,⟨false,14576023606808⟩⟩
private def halfB : Iv := ⟨⟨false,3794018833588⟩,⟨false,3794057991239⟩⟩
private def midDiff : Iv := ⟨⟨true,7458346866469⟩,⟨true,7458287731347⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704398245636⟩,⟨true,3704367228310⟩⟩,
    ⟨⟨false,128639311995⟩,⟨false,128639358866⟩⟩, ⟨⟨false,428121209⟩,⟨false,428213336⟩⟩,
    ⟨⟨true,20330499⟩,⟨true,20329474⟩⟩, ⟨⟨true,477052⟩,⟨true,476960⟩⟩,
    ⟨⟨false,24018⟩,⟨false,24025⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704365339221⟩,⟨false,3704400148562⟩⟩,
    ⟨⟨false,129381285873⟩,⟨false,129381639866⟩⟩, ⟨⟨false,813162141⟩,⟨false,813241896⟩⟩,
    ⟨⟨true,15774285⟩,⟨true,15773442⟩⟩, ⟨⟨true,770000⟩,⟨true,769944⟩⟩,
    ⟨⟨false,15086⟩,⟨false,15091⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,925079611151⟩,⟨false,925235273787⟩⟩, [
        ⟨⟨false,921299635907⟩,⟨false,921458766022⟩⟩,
        ⟨⟨true,81950095448⟩,⟨true,81902958010⟩⟩, ⟨⟨false,7534333433⟩,⟨false,7543750506⟩⟩,
        ⟨⟨true,715955659⟩,⟨true,714429534⟩⟩, ⟨⟨false,69536351⟩,⟨false,69760211⟩⟩,
        ⟨⟨true,6949802⟩,⟨true,6918672⟩⟩, ⟨⟨false,701103⟩,⟨false,705322⟩⟩,
        ⟨⟨true,72701⟩,⟨true,72123⟩⟩, ⟨⟨false,7499⟩,⟨false,7604⟩⟩, ⟨⟨true,819⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925079611151⟩,⟨false,925235273787⟩⟩,
        ⟨⟨true,82308713012⟩,⟨true,82261269523⟩⟩, ⟨⟨false,7569212570⟩,⟨false,7578695749⟩⟩,
        ⟨⟨true,719437245⟩,⟨true,717900320⟩⟩, ⟨⟨false,69888108⟩,⟨false,70113553⟩⟩,
        ⟨⟨true,6986218⟩,⟨true,6954867⟩⟩, ⟨⟨false,704875⟩,⟨false,709119⟩⟩,
        ⟨⟨true,73104⟩,⟨true,72517⟩⟩, ⟨⟨false,7542⟩,⟨false,7645⟩⟩, ⟨⟨true,825⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1598592610760⟩,⟨false,1598791690190⟩⟩, [
        ⟨⟨false,1594387182772⟩,⟨false,1594589719076⟩⟩,
        ⟨⟨true,103081923396⟩,⟨true,103004541222⟩⟩, ⟨⟨false,8383105689⟩,⟨false,8395907396⟩⟩,
        ⟨⟨true,754148126⟩,⟨true,752359192⟩⟩, ⟨⟨false,71332257⟩,⟨false,71575358⟩⟩,
        ⟨⟨true,7039391⟩,⟨true,7006865⟩⟩, ⟨⟨false,705527⟩,⟨false,709880⟩⟩,
        ⟨⟨true,72960⟩,⟨true,72334⟩⟩, ⟨⟨false,7492⟩,⟨false,7645⟩⟩, ⟨⟨true,851⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598592610760⟩,⟨false,1598791690190⟩⟩,
        ⟨⟨true,103459618837⟩,⟨true,103381858134⟩⟩, ⟨⟨false,8418884868⟩,⟨false,8431759242⟩⟩,
        ⟨⟨true,757674442⟩,⟨true,755874198⟩⟩, ⟨⟨false,71686243⟩,⟨false,71930964⟩⟩,
        ⟨⟨true,7075925⟩,⟨true,7043172⟩⟩, ⟨⟨false,709305⟩,⟨false,713685⟩⟩,
        ⟨⟨true,73364⟩,⟨true,72728⟩⟩, ⟨⟨false,7535⟩,⟨false,7686⟩⟩, ⟨⟨true,857⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037820694551⟩,⟨false,2038058618105⟩⟩, [
        ⟨⟨false,2033398133472⟩,⟨false,2033639577734⟩⟩,
        ⟨⟨true,91419945355⟩,⟨true,91321593718⟩⟩, ⟨⟨false,8816441715⟩,⟨false,8830553238⟩⟩,
        ⟨⟨true,735729983⟩,⟨true,733838555⟩⟩, ⟨⟨false,72174010⟩,⟨false,72424677⟩⟩,
        ⟨⟨true,6999161⟩,⟨true,6966064⟩⟩, ⟨⟨false,707493⟩,⟨false,711922⟩⟩,
        ⟨⟨true,72880⟩,⟨true,72206⟩⟩, ⟨⟨false,7479⟩,⟨false,7680⟩⟩, ⟨⟨true,867⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037820694551⟩,⟨false,2038058618105⟩⟩,
        ⟨⟨true,91788383348⟩,⟨true,91689688568⟩⟩, ⟨⟨false,8852642924⟩,⟨false,8866829090⟩⟩,
        ⟨⟨true,739236111⟩,⟨true,737333212⟩⟩, ⟨⟨false,72528990⟩,⟨false,72781293⟩⟩,
        ⟨⟨true,7035642⟩,⟨true,7002321⟩⟩, ⟨⟨false,711274⟩,⟨false,715728⟩⟩,
        ⟨⟨true,73284⟩,⟨true,72600⟩⟩, ⟨⟨false,7522⟩,⟨false,7721⟩⟩, ⟨⟨true,873⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294394129819⟩,⟨false,2294690951474⟩⟩, [
        ⟨⟨false,2289011529852⟩,⟨false,2289312492822⟩⟩,
        ⟨⟨true,69721759974⟩,⟨true,69608463845⟩⟩, ⟨⟨false,10730820876⟩,⟨false,10746804582⟩⟩,
        ⟨⟨true,560681554⟩,⟨true,558550700⟩⟩, ⟨⟨false,88696930⟩,⟨false,88984536⟩⟩,
        ⟨⟨true,5395865⟩,⟨true,5357405⟩⟩, ⟨⟨false,866740⟩,⟨false,871939⟩⟩,
        ⟨⟨true,56763⟩,⟨true,55958⟩⟩, ⟨⟨false,9121⟩,⟨false,9374⟩⟩, ⟨⟨true,718⟩,⟨true,525⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294394129819⟩,⟨false,2294690951474⟩⟩,
        ⟨⟨true,70002396641⟩,⟨true,69888789737⟩⟩, ⟨⟨false,10775315266⟩,⟨false,10791368618⟩⟩,
        ⟨⟨true,563383120⟩,⟨true,561239885⟩⟩, ⟨⟨false,89131824⟩,⟨false,89421290⟩⟩,
        ⟨⟨true,5424248⟩,⟨true,5385531⟩⟩, ⟨⟨false,871357⟩,⟨false,876585⟩⟩,
        ⟨⟨true,57079⟩,⟨true,56265⟩⟩, ⟨⟨false,9173⟩,⟨false,9424⟩⟩, ⟨⟨true,723⟩,⟨true,527⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1929467014363⟩,⟨false,1930085842949⟩⟩, [
        ⟨⟨false,1921129170475⟩,⟨false,1921744480095⟩⟩,
        ⟨⟨true,176102369978⟩,⟨true,175930027469⟩⟩,
        ⟨⟨false,16623479283⟩,⟨false,16654450168⟩⟩, ⟨⟨true,1618753474⟩,⟨true,1613991735⟩⟩,
        ⟨⟨false,160352886⟩,⟨false,161031693⟩⟩, ⟨⟨true,16333072⟩,⟨true,16240258⟩⟩,
        ⟨⟨false,1671130⟩,⟨false,1683526⟩⟩, ⟨⟨true,175874⟩,⟨true,174219⟩⟩,
        ⟨⟨false,18347⟩,⟨false,18594⟩⟩, ⟨⟨true,1999⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1929467014363⟩,⟨false,1930085842949⟩⟩,
        ⟨⟨true,176913193439⟩,⟨true,176739655300⟩⟩,
        ⟨⟨false,16703926560⟩,⟨false,16735115242⟩⟩, ⟨⟨true,1626935499⟩,⟨true,1622140214⟩⟩,
        ⟨⟨false,161191467⟩,⟨false,161875068⟩⟩, ⟨⟨true,16421171⟩,⟨true,16327699⟩⟩,
        ⟨⟨false,1680347⟩,⟨false,1692833⟩⟩, ⟨⟨true,176863⟩,⟨true,175204⟩⟩,
        ⟨⟨false,18453⟩,⟨false,18698⟩⟩, ⟨⟨true,2012⟩,⟨true,1941⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2806905305179⟩,⟨false,2807760019051⟩⟩, [
        ⟨⟨false,2797937211886⟩,⟨false,2798787396195⟩⟩,
        ⟨⟨true,206068773002⟩,⟨true,205831045457⟩⟩,
        ⟨⟨false,17881118498⟩,⟨false,17918416805⟩⟩, ⟨⟨true,1677169987⟩,⟨true,1671922044⟩⟩,
        ⟨⟨false,163160350⟩,⟨false,163874610⟩⟩, ⟨⟨true,16476168⟩,⟨true,16380808⟩⟩,
        ⟨⟨false,1678311⟩,⟨false,1690920⟩⟩, ⟨⟨true,176284⟩,⟨true,174576⟩⟩,
        ⟨⟨false,18348⟩,⟨false,18643⟩⟩, ⟨⟨true,2031⟩,⟨true,1915⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2806905305179⟩,⟨false,2807760019051⟩⟩,
        ⟨⟨true,206908770192⟩,⟨true,206669708408⟩⟩,
        ⟨⟨false,17962973198⟩,⟨false,18000501462⟩⟩, ⟨⟨true,1685423445⟩,⟨true,1680141010⟩⟩,
        ⟨⟨false,164002540⟩,⟨false,164721668⟩⟩, ⟨⟨true,16564456⟩,⟨true,16468440⟩⟩,
        ⟨⟨false,1687538⟩,⟨false,1700236⟩⟩, ⟨⟨true,177273⟩,⟨true,175561⟩⟩,
        ⟨⟨false,18454⟩,⟨false,18747⟩⟩, ⟨⟨true,2044⟩,⟨true,1925⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3161516076732⟩,⟨false,3162485766872⟩⟩, [
        ⟨⟨false,3152395926906⟩,⟨false,3153361276018⟩⟩,
        ⟨⟨true,197539523199⟩,⟨true,197278447565⟩⟩,
        ⟨⟨false,18184373734⟩,⟨false,18222726914⟩⟩, ⟨⟨true,1664607134⟩,⟨true,1659289823⟩⟩,
        ⟨⟨false,163725166⟩,⟨false,164444471⟩⟩, ⟨⟨true,16449471⟩,⟨true,16353724⟩⟩,
        ⟨⟨false,1679601⟩,⟨false,1692274⟩⟩, ⟨⟨true,176238⟩,⟨true,174482⟩⟩,
        ⟨⟨false,18333⟩,⟨false,18676⟩⟩, ⟨⟨true,2047⟩,⟨true,1883⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3161516076732⟩,⟨false,3162485766872⟩⟩,
        ⟨⟨true,198373207468⟩,⟨true,198110819185⟩⟩,
        ⟨⟨false,18266512519⟩,⟨false,18305095152⟩⟩, ⟨⟨true,1672847188⟩,⟨true,1667495289⟩⟩,
        ⟨⟨false,164568014⟩,⟨false,165292191⟩⟩, ⟨⟨true,16537724⟩,⟨true,16441323⟩⟩,
        ⟨⟨false,1688829⟩,⟨false,1701591⟩⟩, ⟨⟨true,177227⟩,⟨true,175467⟩⟩,
        ⟨⟨false,18439⟩,⟨false,18780⟩⟩, ⟨⟨true,2060⟩,⟨true,1893⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3288875249901⟩,⟨false,3289911634054⟩⟩, [
        ⟨⟨false,3279298614349⟩,⟨false,3280331083413⟩⟩,
        ⟨⟨true,187003625159⟩,⟨true,186734543481⟩⟩,
        ⟨⟨false,19094413373⟩,⟨false,19133974024⟩⟩, ⟨⟨true,1582941681⟩,⟨true,1577488917⟩⟩,
        ⟨⟨false,171313692⟩,⟨false,172049646⟩⟩, ⟨⟨true,15722339⟩,⟨true,15624242⟩⟩,
        ⟨⟨false,1751131⟩,⟨false,1764158⟩⟩, ⟨⟨true,169055⟩,⟨true,167222⟩⟩,
        ⟨⟨false,19049⟩,⟨false,19441⟩⟩, ⟨⟨true,1993⟩,⟨true,1781⟩⟩,
        ⟨⟨false,143⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3288875249901⟩,⟨false,3289911634054⟩⟩,
        ⟨⟨true,187796348435⟩,⟨true,187525960554⟩⟩,
        ⟨⟨false,19180359851⟩,⟨false,19220149372⟩⟩, ⟨⟨true,1590816665⟩,⟨true,1585329341⟩⟩,
        ⟨⟨false,172192464⟩,⟨false,172933337⟩⟩, ⟨⟨true,15806978⟩,⟨true,15708215⟩⟩,
        ⟨⟨false,1760734⟩,⟨false,1773847⟩⟩, ⟨⟨true,170007⟩,⟨true,168167⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19550⟩⟩, ⟨⟨true,2006⟩,⟨true,1791⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,910533066752⟩,⟨true,901943132160⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,910533066752⟩,⟨true,901943132160⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z11B0
