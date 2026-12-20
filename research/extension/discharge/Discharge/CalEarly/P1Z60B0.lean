import Discharge.CalEarly.P1Z60D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z60B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z60D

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

private def midA : Iv := ⟨⟨false,7396399154832⟩,⟨false,7398029860329⟩⟩
private def halfA : Iv := ⟨⟨false,3667611280724⟩,⟨false,3667631087982⟩⟩
private def midB : Iv := ⟨⟨false,14864677130326⟩,⟨false,14866366642160⟩⟩
private def halfB : Iv := ⟨⟨false,3800666694766⟩,⟨false,3800705693854⟩⟩
private def midDiff : Iv := ⟨⟨true,7468336781834⟩,⟨true,7468277975492⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709795166291⟩,⟨true,3709762145827⟩⟩,
    ⟨⟨false,128646591294⟩,⟨false,128646636742⟩⟩, ⟨⟨false,443920122⟩,⟨false,444012127⟩⟩,
    ⟨⟨true,20157358⟩,⟨true,20156336⟩⟩, ⟨⟨true,491782⟩,⟨true,491690⟩⟩,
    ⟨⟨false,23628⟩,⟨false,23635⟩⟩, ⟨⟨false,537⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709762799620⟩,⟨false,3709794526327⟩⟩,
    ⟨⟨false,129440165092⟩,⟨false,129440515439⟩⟩, ⟨⟨false,826853338⟩,⟨false,826933024⟩⟩,
    ⟨⟨true,15632465⟩,⟨true,15631626⟩⟩, ⟨⟨true,778865⟩,⟨true,778807⟩⟩,
    ⟨⟨false,14848⟩,⟨false,14853⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949691320177⟩,⟨false,949848707272⟩⟩, [
        ⟨⟨false,945803812902⟩,⟨false,945964966965⟩⟩,
        ⟨⟨true,84209773641⟩,⟨true,84158762075⟩⟩, ⟨⟨false,7748228334⟩,⟨false,7758345743⟩⟩,
        ⟨⟨true,736863163⟩,⟨true,735233908⟩⟩, ⟨⟨false,71603939⟩,⟨false,71841828⟩⟩,
        ⟨⟨true,7160849⟩,⟨true,7127884⟩⟩, ⟨⟨false,722593⟩,⟨false,727044⟩⟩,
        ⟨⟨true,74967⟩,⟨true,74351⟩⟩, ⟨⟨false,7731⟩,⟨false,7841⟩⟩, ⟨⟨true,848⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,949691320177⟩,⟨false,949848707272⟩⟩,
        ⟨⟨true,84578850212⟩,⟨true,84527523131⟩⟩, ⟨⟨false,7784146043⟩,⟨false,7794332428⟩⟩,
        ⟨⟨true,740450346⟩,⟨true,738809794⟩⟩, ⟨⟨false,71966490⟩,⟨false,72206042⟩⟩,
        ⟨⟨true,7198398⟩,⟨true,7165201⟩⟩, ⟨⟨false,726479⟩,⟨false,730964⟩⟩,
        ⟨⟨true,75383⟩,⟨true,74759⟩⟩, ⟨⟨false,7777⟩,⟨false,7886⟩⟩, ⟨⟨true,853⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1629439560513⟩,⟨false,1629643576538⟩⟩, [
        ⟨⟨false,1625120880248⟩,⟨false,1625328274471⟩⟩,
        ⟨⟨true,105603262142⟩,⟨true,105519936432⟩⟩, ⟨⟨false,8608737477⟩,⟨false,8622388986⟩⟩,
        ⟨⟨true,775627247⟩,⟨true,773724975⟩⟩, ⟨⟨false,73427685⟩,⟨false,73685499⟩⟩,
        ⟨⟨true,7251900⟩,⟨true,7217493⟩⟩, ⟨⟨false,727093⟩,⟨false,731678⟩⟩,
        ⟨⟨true,75230⟩,⟨true,74564⟩⟩, ⟨⟨false,7724⟩,⟨false,7882⟩⟩, ⟨⟨true,880⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1629439560513⟩,⟨false,1629643576538⟩⟩,
        ⟨⟨true,105991700794⟩,⟨true,105907985552⟩⟩, ⟨⟨false,8645569231⟩,⟨false,8659296476⟩⟩,
        ⟨⟨true,779259886⟩,⟨true,777345794⟩⟩, ⟨⟨false,73792501⟩,⟨false,74052017⟩⟩,
        ⟨⟨true,7289565⟩,⟨true,7254927⟩⟩, ⟨⟨false,730986⟩,⟨false,735605⟩⟩,
        ⟨⟨true,75646⟩,⟨true,74972⟩⟩, ⟨⟨false,7770⟩,⟨false,7927⟩⟩, ⟨⟨true,885⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2065157441219⟩,⟨false,2065402408878⟩⟩, [
        ⟨⟨false,2060624473761⟩,⟨false,2060872909578⟩⟩,
        ⟨⟨true,94076075195⟩,⟨true,93970917582⟩⟩, ⟨⟨false,9036348495⟩,⟨false,9051330286⟩⟩,
        ⟨⟨true,757471445⟩,⟨true,755466062⟩⟩, ⟨⟨false,74256851⟩,⟨false,74522236⟩⟩,
        ⟨⟨true,7212292⟩,⟨true,7177316⟩⟩, ⟨⟨false,729027⟩,⟨false,733688⟩⟩,
        ⟨⟨true,75152⟩,⟨true,74437⟩⟩, ⟨⟨false,7711⟩,⟨false,7917⟩⟩, ⟨⟨true,896⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2065157441219⟩,⟨false,2065402408878⟩⟩,
        ⟨⟨true,94455387641⟩,⟨true,94349875585⟩⟩, ⟨⟨false,9073596005⟩,⟨false,9088655461⟩⟩,
        ⟨⟨true,761084205⟩,⟨true,759066844⟩⟩, ⟨⟨false,74622649⟩,⟨false,74889747⟩⟩,
        ⟨⟨true,7249907⟩,⟨true,7214701⟩⟩, ⟨⟨false,732923⟩,⟨false,737617⟩⟩,
        ⟨⟨true,75568⟩,⟨true,74845⟩⟩, ⟨⟨false,7757⟩,⟨false,7962⟩⟩, ⟨⟨true,901⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315280255760⟩,⟨false,2315584408893⟩⟩, [
        ⟨⟨false,2309813028577⟩,⟨false,2310121301509⟩⟩,
        ⟨⟨true,72943007903⟩,⟨true,72822787511⟩⟩, ⟨⟨false,10899232172⟩,⟨false,10916132531⟩⟩,
        ⟨⟨true,587263114⟩,⟨true,585015340⟩⟩, ⟨⟨false,90312302⟩,⟨false,90614618⟩⟩,
        ⟨⟨true,5655207⟩,⟨true,5614898⟩⟩, ⟨⟨false,883618⟩,⟨false,889041⟩⟩,
        ⟨⟨true,59512⟩,⟨true,58667⟩⟩, ⟨⟨false,9304⟩,⟨false,9561⟩⟩, ⟨⟨true,752⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2315280255760⟩,⟨false,2315584408893⟩⟩,
        ⟨⟨true,73236944229⟩,⟨true,73116401542⟩⟩, ⟨⟨false,10944538402⟩,⟨false,10961511709⟩⟩,
        ⟨⟨true,590094440⟩,⟨true,587833872⟩⟩, ⟨⟨false,90755676⟩,⟨false,91059930⟩⟩,
        ⟨⟨true,5684963⟩,⟨true,5644395⟩⟩, ⟨⟨false,888322⟩,⟨false,893784⟩⟩,
        ⟨⟨true,59843⟩,⟨true,58990⟩⟩, ⟨⟨false,9359⟩,⟨false,9616⟩⟩, ⟨⟨true,756⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1989164997246⟩,⟨false,1989822989724⟩⟩, [
        ⟨⟨false,1980546541989⟩,⟨false,1981200189479⟩⟩,
        ⟨⟨true,181802403662⟩,⟨true,181626924405⟩⟩,
        ⟨⟨false,17183862881⟩,⟨false,17215271076⟩⟩, ⟨⟨true,1675167538⟩,⟨true,1670333039⟩⟩,
        ⟨⟨false,166122504⟩,⟨false,166813182⟩⟩, ⟨⟨true,16934856⟩,⟨true,16840206⟩⟩,
        ⟨⟨false,1734315⟩,⟨false,1746982⟩⟩, ⟨⟨true,182640⟩,⟨true,180945⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19320⟩⟩, ⟨⟨true,2081⟩,⟨true,2010⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1989164997246⟩,⟨false,1989822989724⟩⟩,
        ⟨⟨true,182641536043⟩,⟨true,182464771525⟩⟩,
        ⟨⟨false,17267200535⟩,⟨false,17298837191⟩⟩, ⟨⟨true,1683651507⟩,⟨true,1678782128⟩⟩,
        ⟨⟨false,166992748⟩,⟨false,167688393⟩⟩, ⟨⟨true,17026349⟩,⟨true,16931019⟩⟩,
        ⟨⟨false,1743892⟩,⟨false,1756652⟩⟩, ⟨⟨true,183671⟩,⟨true,181960⟩⟩,
        ⟨⟨false,19179⟩,⟨false,19430⟩⟩, ⟨⟨true,2091⟩,⟨true,2023⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2876523300069⟩,⟨false,2877430100817⟩⟩, [
        ⟨⟨false,2867264096815⟩,⟨false,2868165417909⟩⟩,
        ⟨⟨true,212210661177⟩,⟨true,211970458079⟩⟩,
        ⟨⟨false,18462617239⟩,⟨false,18500337737⟩⟩, ⟨⟨true,1734640845⟩,⟨true,1729318958⟩⟩,
        ⟨⟨false,168984377⟩,⟨false,169710726⟩⟩, ⟨⟨true,17080840⟩,⟨true,16983623⟩⟩,
        ⟨⟨false,1741652⟩,⟨false,1754532⟩⟩, ⟨⟨true,183059⟩,⟨true,181310⟩⟩,
        ⟨⟨false,19070⟩,⟨false,19369⟩⟩, ⟨⟨true,2113⟩,⟨true,1994⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2876523300069⟩,⟨false,2877430100817⟩⟩,
        ⟨⟨true,213079498568⟩,⟨true,212837865962⟩⟩,
        ⟨⟨false,18547389444⟩,⟨false,18585350870⟩⟩, ⟨⟨true,1743197690⟩,⟨true,1737839966⟩⟩,
        ⟨⟨false,169858310⟩,⟨false,170589696⟩⟩, ⟨⟨true,17172530⟩,⟨true,17074630⟩⟩,
        ⟨⟨false,1751240⟩,⟨false,1764213⟩⟩, ⟨⟨true,184091⟩,⟨true,182325⟩⟩,
        ⟨⟨false,19180⟩,⟨false,19479⟩⟩, ⟨⟨true,2123⟩,⟨true,2007⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3228168424786⟩,⟨false,3229193819628⟩⟩, [
        ⟨⟨false,3218759278611⟩,⟨false,3219779360661⟩⟩,
        ⟨⟨true,203785191035⟩,⟨true,203522618686⟩⟩,
        ⟨⟨false,18761696194⟩,⟨false,18800417369⟩⟩, ⟨⟨true,1722261248⟩,⟨true,1716873645⟩⟩,
        ⟨⟨false,169540713⟩,⟨false,170271884⟩⟩, ⟨⟨true,17054553⟩,⟨true,16956958⟩⟩,
        ⟨⟨false,1742921⟩,⟨false,1755864⟩⟩, ⟨⟨true,183013⟩,⟨true,181216⟩⟩,
        ⟨⟨false,19055⟩,⟨false,19402⟩⟩, ⟨⟨true,2129⟩,⟨true,1962⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3228168424786⟩,⟨false,3229193819628⟩⟩,
        ⟨⟨true,204647808517⟩,⟨true,204383827409⟩⟩,
        ⟨⟨false,18846748280⟩,⟨false,18885709690⟩⟩, ⟨⟨true,1730804888⟩,⟨true,1725381364⟩⟩,
        ⟨⟨false,170415292⟩,⟨false,171151509⟩⟩, ⟨⟨true,17146209⟩,⟨true,17047930⟩⟩,
        ⟨⟨false,1752510⟩,⟨false,1765548⟩⟩, ⟨⟨true,184045⟩,⟨true,182231⟩⟩,
        ⟨⟨false,19165⟩,⟨false,19512⟩⟩, ⟨⟨true,2139⟩,⟨true,1975⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3351955150122⟩,⟨false,3353047261716⟩⟩, [
        ⟨⟨false,3342102935959⟩,⟨false,3343190122292⟩⟩,
        ⟨⟨true,193551638166⟩,⟨true,193281649200⟩⟩,
        ⟨⟨false,19645039464⟩,⟨false,19684882385⟩⟩, ⟨⟨true,1643037575⟩,⟨true,1637525010⟩⟩,
        ⟨⟨false,176898917⟩,⟨false,177645357⟩⟩, ⟨⟨true,16349732⟩,⟨true,16249964⟩⟩,
        ⟨⟨false,1812242⟩,⟨false,1825514⟩⟩, ⟨⟨true,176053⟩,⟨true,174183⟩⟩,
        ⟨⟨false,19748⟩,⟨false,20144⟩⟩, ⟨⟨true,2077⟩,⟨true,1862⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3351955150122⟩,⟨false,3353047261716⟩⟩,
        ⟨⟨true,194374521491⟩,⟨true,194103129170⟩⟩,
        ⟨⟨false,19733783424⟩,⟨false,19773866071⟩⟩, ⟨⟨true,1651227372⟩,⟨true,1645678910⟩⟩,
        ⟨⟨false,177808308⟩,⟨false,178559840⟩⟩, ⟨⟨true,16437885⟩,⟨true,16337423⟩⟩,
        ⟨⟨false,1822192⟩,⟨false,1835561⟩⟩, ⟨⟨true,177049⟩,⟨true,175161⟩⟩,
        ⟨⟨false,19862⟩,⟨false,20260⟩⟩, ⟨⟨true,2087⟩,⟨true,1875⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,566935683072⟩,⟨false,575525617664⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,566935683072⟩,⟨false,575525617664⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z60B0
