import Discharge.CalEarly.P1Z74D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z74B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z74D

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

private def midA : Iv := ⟨⟨false,7443693125678⟩,⟨false,7445324082240⟩⟩
private def halfA : Iv := ⟨⟨false,3668187459580⟩,⟨false,3668207393398⟩⟩
private def midB : Iv := ⟨⟨false,14913679878054⟩,⟨false,14915369885331⟩⟩
private def halfB : Iv := ⟨⟨false,3801799292791⟩,⟨false,3801838409697⟩⟩
private def midDiff : Iv := ⟨⟨true,7470045803093⟩,⟨true,7469986752373⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710717507541⟩,⟨true,3710683820793⟩⟩,
    ⟨⟨false,128647922884⟩,⟨false,128647969384⟩⟩, ⟨⟨false,446574861⟩,⟨false,446666956⟩⟩,
    ⟨⟨true,20127892⟩,⟨true,20126869⟩⟩, ⟨⟨true,494232⟩,⟨true,494140⟩⟩,
    ⟨⟨false,23562⟩,⟨false,23569⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710684739612⟩,⟨false,3710716602545⟩⟩,
    ⟨⟨false,129450362329⟩,⟨false,129450715384⟩⟩, ⟨⟨false,829156823⟩,⟨false,829236561⟩⟩,
    ⟨⟨true,15608976⟩,⟨true,15608133⟩⟩, ⟨⟨true,780356⟩,⟨true,780299⟩⟩,
    ⟨⟨false,14809⟩,⟨false,14814⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953915254545⟩,⟨false,954073032105⟩⟩, [
        ⟨⟨false,950006836893⟩,⟨false,950168396085⟩⟩,
        ⟨⟨true,84625295998⟩,⟨true,84573315901⟩⟩, ⟨⟨false,7789835694⟩,⟨false,7800128953⟩⟩,
        ⟨⟨true,741137001⟩,⟨true,739481905⟩⟩, ⟨⟨false,72044570⟩,⟨false,72285974⟩⟩,
        ⟨⟨true,7207663⟩,⟨true,7174240⟩⟩, ⟨⟨false,727526⟩,⟨false,732041⟩⟩,
        ⟨⟨true,75508⟩,⟨true,74882⟩⟩, ⟨⟨false,7793⟩,⟨false,7903⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,953915254545⟩,⟨false,954073032105⟩⟩,
        ⟨⟨true,84996509226⟩,⟨true,84944212882⟩⟩, ⟨⟨false,7825974941⟩,⟨false,7836337736⟩⟩,
        ⟨⟨true,744747601⟩,⟨true,743081091⟩⟩, ⟨⟨false,72409605⟩,⟨false,72652693⟩⟩,
        ⟨⟨true,7245487⟩,⟨true,7211819⟩⟩, ⟨⟨false,731445⟩,⟨false,735988⟩⟩,
        ⟨⟨true,75924⟩,⟨true,75295⟩⟩, ⟨⟨false,7834⟩,⟨false,7945⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1634724202236⟩,⟨false,1634929227465⟩⟩, [
        ⟨⟨false,1630382986593⟩,⟨false,1630591398425⟩⟩,
        ⟨⟨true,106083135692⟩,⟨true,105998282264⟩⟩, ⟨⟨false,8653578616⟩,⟨false,8667446315⟩⟩,
        ⟨⟨true,780074251⟩,⟨true,778143300⟩⟩, ⟨⟨false,73877516⟩,⟨false,74139040⟩⟩,
        ⟨⟨true,7299229⟩,⟨true,7264355⟩⟩, ⟨⟨false,732054⟩,⟨false,736705⟩⟩,
        ⟨⟨true,75772⟩,⟨true,75097⟩⟩, ⟨⟨false,7786⟩,⟨false,7944⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1634724202236⟩,⟨false,1634929227465⟩⟩,
        ⟨⟨true,106473796992⟩,⟨true,106388553194⟩⟩, ⟨⟨false,8690636541⟩,⟨false,8704580576⟩⟩,
        ⟨⟨true,783730565⟩,⟨true,781787669⟩⟩, ⟨⟨false,74244831⟩,⟨false,74508076⟩⟩,
        ⟨⟨true,7337176⟩,⟨true,7302048⟩⟩, ⟨⟨false,735980⟩,⟨false,740658⟩⟩,
        ⟨⟨true,76189⟩,⟨true,75510⟩⟩, ⟨⟨false,7827⟩,⟨false,7986⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2069852803360⟩,⟨false,2070099149712⟩⟩, [
        ⟨⟨false,2065298109066⟩,⟨false,2065547939168⟩⟩,
        ⟨⟨true,94591194081⟩,⟨true,94484234363⟩⟩, ⟨⟨false,9079561441⟩,⟨false,9094769355⟩⟩,
        ⟨⟨true,761999563⟩,⟨true,759965128⟩⟩, ⟨⟨false,74702473⟩,⟨false,74971578⟩⟩,
        ⟨⟨true,7259848⟩,⟨true,7224403⟩⟩, ⟨⟨false,733977⟩,⟨false,738702⟩⟩,
        ⟨⟨true,75694⟩,⟨true,74971⟩⟩, ⟨⟨false,7773⟩,⟨false,7979⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2069852803360⟩,⟨false,2070099149712⟩⟩,
        ⟨⟨true,94972769677⟩,⟨true,94865454662⟩⟩, ⟨⟨false,9117033028⟩,⟨false,9132319188⟩⟩,
        ⟨⟨true,765636112⟩,⟨true,763589573⟩⟩, ⟨⟨false,75070762⟩,⟨false,75341599⟩⟩,
        ⟨⟨true,7297745⟩,⟨true,7262045⟩⟩, ⟨⟨false,737905⟩,⟨false,742658⟩⟩,
        ⟨⟨true,76111⟩,⟨true,75384⟩⟩, ⟨⟨false,7814⟩,⟨false,8021⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318902281692⟩,⟨false,2319207878524⟩⟩, [
        ⟨⟨false,2313418218350⟩,⟨false,2313727961577⟩⟩,
        ⟨⟨true,73559267122⟩,⟨true,73437150722⟩⟩, ⟨⟨false,10932667444⟩,⟨false,10949813271⟩⟩,
        ⟨⟨true,592756630⟩,⟨true,590477781⟩⟩, ⟨⟨false,90660637⟩,⟨false,90966848⟩⟩,
        ⟨⟨true,5712751⟩,⟨true,5671961⟩⟩, ⟨⟨false,887523⟩,⟨false,893016⟩⟩,
        ⟨⟨true,60165⟩,⟨true,59314⟩⟩, ⟨⟨false,9354⟩,⟨false,9612⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2318902281692⟩,⟨false,2319207878524⟩⟩,
        ⟨⟨true,73855949920⟩,⟨true,73733510615⟩⟩, ⟨⟨false,10978148994⟩,⟨false,10995368405⟩⟩,
        ⟨⟨true,595616750⟩,⟨true,593324981⟩⟩, ⟨⟨false,91105980⟩,⟨false,91414145⟩⟩,
        ⟨⟨true,5742850⟩,⟨true,5701768⟩⟩, ⟨⟨false,892255⟩,⟨false,897779⟩⟩,
        ⟨⟨true,60498⟩,⟨true,59641⟩⟩, ⟨⟨false,9402⟩,⟨false,9663⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1999452961334⟩,⟨false,2000118042078⟩⟩, [
        ⟨⟨false,1990791285381⟩,⟨false,1991451986621⟩⟩,
        ⟨⟨true,182729192420⟩,⟨true,182551963770⟩⟩,
        ⟨⟨false,17269993787⟩,⟨false,17301688826⟩⟩, ⟨⟨true,1683434649⟩,⟨true,1678559037⟩⟩,
        ⟨⟨false,166924428⟩,⟨false,167620642⟩⟩, ⟨⟨true,17015047⟩,⟨true,16919671⟩⟩,
        ⟨⟨false,1742291⟩,⟨false,1755051⟩⟩, ⟨⟨true,183459⟩,⟨true,181754⟩⟩,
        ⟨⟨false,19152⟩,⟨false,19404⟩⟩, ⟨⟨true,2088⟩,⟨true,2021⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1999452961334⟩,⟨false,2000118042078⟩⟩,
        ⟨⟨true,183572463005⟩,⟨true,183393939229⟩⟩,
        ⟨⟨false,17353733949⟩,⟨false,17385659133⟩⟩, ⟨⟨true,1691958760⟩,⟨true,1687048016⟩⟩,
        ⟨⟨false,167798677⟩,⟨false,168499894⟩⟩, ⟨⟨true,17106948⟩,⟨true,17010890⟩⟩,
        ⟨⟨false,1751911⟩,⟨false,1764762⟩⟩, ⟨⟨true,184495⟩,⟨true,182778⟩⟩,
        ⟨⟨false,19261⟩,⟨false,19515⟩⟩, ⟨⟨true,2100⟩,⟨true,2032⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2888503617991⟩,⟨false,2889419781231⟩⟩, [
        ⟨⟨false,2879200270231⟩,⟨false,2880110916434⟩⟩,
        ⟨⟨true,213187515604⟩,⟨true,212945148089⟩⟩,
        ⟨⟨false,18550582917⟩,⟨false,18588620479⟩⟩, ⟨⟨true,1742978310⟩,⟨true,1737613336⟩⟩,
        ⟨⟨false,169788714⟩,⟨false,170520724⟩⟩, ⟨⟨true,17161108⟩,⟨true,17063161⟩⟩,
        ⟨⟨false,1749627⟩,⟨false,1762601⟩⟩, ⟨⟨true,183878⟩,⟨true,182119⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19453⟩⟩, ⟨⟨true,2120⟩,⟨true,2005⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2888503617991⟩,⟨false,2889419781231⟩⟩,
        ⟨⟨true,214060526107⟩,⟨true,213816718793⟩⟩,
        ⟨⟨false,18635758850⟩,⟨false,18674039058⟩⟩, ⟨⟨true,1751575336⟩,⟨true,1746174273⟩⟩,
        ⟨⟨false,170666653⟩,⟨false,171403734⟩⟩, ⟨⟨true,17253206⟩,⟨true,17154575⟩⟩,
        ⟨⟨false,1759259⟩,⟨false,1772322⟩⟩, ⟨⟨true,184914⟩,⟨true,183143⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19564⟩⟩, ⟨⟨true,2132⟩,⟨true,2016⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3239650403940⟩,⟨false,3240685788077⟩⟩, [
        ⟨⟨false,3230197220301⟩,⟨false,3231227256304⟩⟩,
        ⟨⟨true,204769389355⟩,⟨true,204504608053⟩⟩,
        ⟨⟨false,18849444972⟩,⟨false,18888484737⟩⟩, ⟨⟨true,1730603703⟩,⟨true,1725172998⟩⟩,
        ⟨⟨false,170345051⟩,⟨false,171081881⟩⟩, ⟨⟨true,17134806⟩,⟨true,17036482⟩⟩,
        ⟨⟨false,1750896⟩,⟨false,1763936⟩⟩, ⟨⟨true,183832⟩,⟨true,182025⟩⟩,
        ⟨⟨false,19138⟩,⟨false,19486⟩⟩, ⟨⟨true,2136⟩,⟨true,1973⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3239650403940⟩,⟨false,3240685788077⟩⟩,
        ⟨⟨true,205636182452⟩,⟨true,205369982073⟩⟩,
        ⟨⟨false,18934900789⟩,⟨false,18974182508⟩⟩, ⟨⟨true,1739187513⟩,⟨true,1733720641⟩⟩,
        ⟨⟨false,171223638⟩,⟨false,171965546⟩⟩, ⟨⟨true,17226873⟩,⟨true,17127865⟩⟩,
        ⟨⟨false,1760530⟩,⟨false,1773658⟩⟩, ⟨⟨true,184868⟩,⟨true,183049⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19597⟩⟩, ⟨⟨true,2148⟩,⟨true,1984⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3362842888917⟩,⟨false,3363945006087⟩⟩, [
        ⟨⟨false,3352948567636⟩,⟨false,3354045724053⟩⟩,
        ⟨⟨true,194582596858⟩,⟨true,194310419778⟩⟩,
        ⟨⟨false,19728935654⟩,⟨false,19769095868⟩⟩, ⟨⟨true,1651709957⟩,⟨true,1646154324⟩⟩,
        ⟨⟨false,177674062⟩,⟨false,178426146⟩⟩, ⟨⟨true,16432637⟩,⟨true,16332148⟩⟩,
        ⟨⟨false,1819974⟩,⟨false,1833340⟩⟩, ⟨⟨true,176895⟩,⟨true,175014⟩⟩,
        ⟨⟨false,19828⟩,⟨false,20227⟩⟩, ⟨⟨true,2085⟩,⟨true,1873⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3362842888917⟩,⟨false,3363945006087⟩⟩,
        ⟨⟨true,195409820651⟩,⟨true,195136230802⟩⟩,
        ⟨⟨false,19818068707⟩,⟨false,19858470378⟩⟩, ⟨⟨true,1659941255⟩,⟨true,1654349482⟩⟩,
        ⟨⟨false,178587340⟩,⟨false,179344540⟩⟩, ⟨⟨true,16521212⟩,⟨true,16420028⟩⟩,
        ⟨⟨false,1829969⟩,⟨false,1843422⟩⟩, ⟨⟨true,177893⟩,⟨true,176000⟩⟩,
        ⟨⟨false,19941⟩,⟨false,20342⟩⟩, ⟨⟨true,2096⟩,⟨true,1884⟩⟩,
        ⟨⟨false,152⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,816043786240⟩,⟨false,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,816043786240⟩,⟨false,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z74B1
