import Discharge.CalEarly.P1Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z8B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z8D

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

private def midA : Iv := ⟨⟨false,7107899701625⟩,⟨false,7109530788073⟩⟩
private def halfA : Iv := ⟨⟨false,3664173658244⟩,⟨false,3664193657548⟩⟩
private def midB : Iv := ⟨⟨false,14565900732485⟩,⟨false,14567590996259⟩⟩
private def halfB : Iv := ⟨⟨false,3793827372613⟩,⟨false,3793866550642⟩⟩
private def midDiff : Iv := ⟨⟨true,7458060208186⟩,⟨true,7458001030857⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704243233225⟩,⟨true,3704212250740⟩⟩,
    ⟨⟨false,128639115802⟩,⟨false,128639162859⟩⟩, ⟨⟨false,427660579⟩,⟨false,427752720⟩⟩,
    ⟨⟨true,20335488⟩,⟨true,20334463⟩⟩, ⟨⟨true,476619⟩,⟨true,476526⟩⟩,
    ⟨⟨false,24028⟩,⟨false,24036⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704210257557⟩,⟨false,3704245240246⟩⟩,
    ⟨⟨false,129379615077⟩,⟨false,129379969539⟩⟩, ⟨⟨false,812763379⟩,⟨false,812843141⟩⟩,
    ⟨⟨true,15778471⟩,⟨true,15777627⟩⟩, ⟨⟨true,769743⟩,⟨true,769684⟩⟩,
    ⟨⟨false,15093⟩,⟨false,15099⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924375272920⟩,⟨false,924530888728⟩⟩, [
        ⟨⟨false,920596063071⟩,⟨false,920755139859⟩⟩,
        ⟨⟨true,81911213688⟩,⟨true,81864162084⟩⟩, ⟨⟨false,7532810676⟩,⟨false,7542214078⟩⟩,
        ⟨⟨true,715994058⟩,⟨true,714469583⟩⟩, ⟨⟨false,69557576⟩,⟨false,69781272⟩⟩,
        ⟨⟨true,6953587⟩,⟨true,6922469⟩⟩, ⟨⟨false,701657⟩,⟨false,705875⟩⟩,
        ⟨⟨true,72775⟩,⟨true,72195⟩⟩, ⟨⟨false,7510⟩,⟨false,7614⟩⟩, ⟨⟨true,822⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924375272920⟩,⟨false,924530888728⟩⟩,
        ⟨⟨true,82269851231⟩,⟨true,82222493791⟩⟩, ⟨⟨false,7567700473⟩,⟨false,7577169948⟩⟩,
        ⟨⟨true,719477550⟩,⟨true,717942272⟩⟩, ⟨⟨false,69909617⟩,⟨false,70134894⟩⟩,
        ⟨⟨true,6990041⟩,⟨true,6958702⟩⟩, ⟨⟨false,705433⟩,⟨false,709678⟩⟩,
        ⟨⟨true,73178⟩,⟨true,72592⟩⟩, ⟨⟨false,7551⟩,⟨false,7656⟩⟩, ⟨⟨true,826⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1597708427981⟩,⟨false,1597907384955⟩⟩, [
        ⟨⟨false,1593503335412⟩,⟨false,1593705752610⟩⟩,
        ⟨⟨true,103054451442⟩,⟨true,102977199013⟩⟩, ⟨⟨false,8382433016⟩,⟨false,8395219368⟩⟩,
        ⟨⟨true,754242124⟩,⟨true,752454796⟩⟩, ⟨⟨false,71356951⟩,⟨false,71599909⟩⟩,
        ⟨⟨true,7043388⟩,⟨true,7010874⟩⟩, ⟨⟨false,706094⟩,⟨false,710448⟩⟩,
        ⟨⟨true,73035⟩,⟨true,72406⟩⟩, ⟨⟨false,7503⟩,⟨false,7655⟩⟩, ⟨⟨true,854⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597708427981⟩,⟨false,1597907384955⟩⟩,
        ⟨⟨true,103432194686⟩,⟨true,103354563925⟩⟩, ⟨⟨false,8418224600⟩,⟨false,8431083582⟩⟩,
        ⟨⟨true,757770452⟩,⟨true,755971810⟩⟩, ⟨⟨false,71711229⟩,⟨false,71955801⟩⟩,
        ⟨⟨true,7079960⟩,⟨true,7047221⟩⟩, ⟨⟨false,709876⟩,⟨false,714257⟩⟩,
        ⟨⟨true,73438⟩,⟨true,72803⟩⟩, ⟨⟨false,7544⟩,⟨false,7697⟩⟩, ⟨⟨true,858⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037038943520⟩,⟨false,2037276685152⟩⟩, [
        ⟨⟨false,2032616963686⟩,⟨false,2032858228304⟩⟩,
        ⟨⟨true,91400903393⟩,⟨true,91302697542⟩⟩, ⟨⟨false,8815279099⟩,⟨false,8829374833⟩⟩,
        ⟨⟨true,735852919⟩,⟨true,733963200⟩⟩, ⟨⟨false,72196999⟩,⟨false,72447512⟩⟩,
        ⟨⟨true,7003257⟩,⟨true,6970174⟩⟩, ⟨⟨false,708055⟩,⟨false,712483⟩⟩,
        ⟨⟨true,72955⟩,⟨true,72278⟩⟩, ⟨⟨false,7490⟩,⟨false,7690⟩⟩, ⟨⟨true,870⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037038943520⟩,⟨false,2037276685152⟩⟩,
        ⟨⟨true,91769403705⟩,⟨true,91670854889⟩⟩, ⟨⟨false,8851491857⟩,⟨false,8865662198⟩⟩,
        ⟨⟨true,739361109⟩,⟨true,737459912⟩⟩, ⟨⟨false,72552271⟩,⟨false,72804407⟩⟩,
        ⟨⟨true,7039777⟩,⟨true,7006471⟩⟩, ⟨⟨false,711838⟩,⟨false,716295⟩⟩,
        ⟨⟨true,73358⟩,⟨true,72675⟩⟩, ⟨⟨false,7531⟩,⟨false,7732⟩⟩, ⟨⟨true,874⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293802083559⟩,⟨false,2294098716764⟩⟩, [
        ⟨⟨false,2288419917856⟩,⟨false,2288720693982⟩⟩,
        ⟨⟨true,69693247600⟩,⟨true,69580095841⟩⟩, ⟨⟨false,10729955043⟩,⟨false,10745921653⟩⟩,
        ⟨⟨true,560823471⟩,⟨true,558694425⟩⟩, ⟨⟨false,88713990⟩,⟨false,89001432⟩⟩,
        ⟨⟨true,5400923⟩,⟨true,5362480⟩⟩, ⟨⟨false,867169⟩,⟨false,872368⟩⟩,
        ⟨⟨true,56854⟩,⟨true,56047⟩⟩, ⟨⟨false,9129⟩,⟨false,9383⟩⟩, ⟨⟨true,721⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293802083559⟩,⟨false,2294098716764⟩⟩,
        ⟨⟨true,69973956203⟩,⟨true,69860493888⟩⟩, ⟨⟨false,10774457996⟩,⟨false,10790494214⟩⟩,
        ⟨⟨true,563527593⟩,⟨true,561386146⟩⟩, ⟨⟨false,89149108⟩,⟨false,89438396⟩⟩,
        ⟨⟨true,5429353⟩,⟨true,5390654⟩⟩, ⟨⟨false,871788⟩,⟨false,877015⟩⟩,
        ⟨⟨true,57169⟩,⟨true,56358⟩⟩, ⟨⟨false,9181⟩,⟨false,9434⟩⟩, ⟨⟨true,725⟩,⟨true,530⟩⟩,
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
    ⟨true, ⟨⟨false,1927764815165⟩,⟨false,1928382566833⟩⟩, [
        ⟨⟨false,1919439906247⟩,⟨false,1920054176756⟩⟩,
        ⟨⟨true,175886426557⟩,⟨true,175714039678⟩⟩,
        ⟨⟨false,16597655668⟩,⟨false,16628631631⟩⟩, ⟨⟨true,1615749168⟩,⟨true,1610988276⟩⟩,
        ⟨⟨false,160007436⟩,⟨false,160685870⟩⟩, ⟨⟨true,16293401⟩,⟨true,16200676⟩⟩,
        ⟨⟨false,1666597⟩,⟨false,1678980⟩⟩, ⟨⟨true,175354⟩,⟨true,173698⟩⟩,
        ⟨⟨false,18286⟩,⟨false,18534⟩⟩, ⟨⟨true,1993⟩,⟨true,1924⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1927764815165⟩,⟨false,1928382566833⟩⟩,
        ⟨⟨true,176695741222⟩,⟨true,176522162487⟩⟩,
        ⟨⟨false,16677929794⟩,⟨false,16709123082⟩⟩, ⟨⟨true,1623911282⟩,⟨true,1619116910⟩⟩,
        ⟨⟨false,160843746⟩,⟨false,161526961⟩⟩, ⟨⟨true,16381239⟩,⟨true,16287855⟩⟩,
        ⟨⟨false,1675787⟩,⟨false,1688252⟩⟩, ⟨⟨true,176340⟩,⟨true,174678⟩⟩,
        ⟨⟨false,18393⟩,⟨false,18639⟩⟩, ⟨⟨true,2002⟩,⟨true,1935⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2804917706774⟩,⟨false,2805770980683⟩⟩, [
        ⟨⟨false,2795963691380⟩,⟨false,2796812479576⟩⟩,
        ⟨⟨true,205815494934⟩,⟨true,205577643139⟩⟩,
        ⟨⟨false,17853004315⟩,⟨false,17890309044⟩⟩, ⟨⟨true,1674028868⟩,⟨true,1668782045⟩⟩,
        ⟨⟨false,162806813⟩,⟨false,163520663⟩⟩, ⟨⟨true,16436013⟩,⟨true,16340753⟩⟩,
        ⟨⟨false,1673751⟩,⟨false,1686345⟩⟩, ⟨⟨true,175763⟩,⟨true,174052⟩⟩,
        ⟨⟨false,18287⟩,⟨false,18583⟩⟩, ⟨⟨true,2025⟩,⟨true,1908⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2804917706774⟩,⟨false,2805770980683⟩⟩,
        ⟨⟨true,206653914760⟩,⟨true,206414732844⟩⟩,
        ⟨⟨false,17934681825⟩,⟨false,17972216008⟩⟩, ⟨⟨true,1682262168⟩,⟨true,1676980930⟩⟩,
        ⟨⟨false,163646727⟩,⟨false,164365415⟩⟩, ⟨⟨true,16524046⟩,⟨true,16428119⟩⟩,
        ⟨⟨false,1682951⟩,⟨false,1695629⟩⟩, ⟨⟨true,176749⟩,⟨true,175033⟩⟩,
        ⟨⟨false,18394⟩,⟨false,18688⟩⟩, ⟨⟨true,2034⟩,⟨true,1919⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3159614945103⟩,⟨false,3160583092203⟩⟩, [
        ⟨⟨false,3150508569794⟩,⟨false,3151472421619⟩⟩,
        ⟨⟨true,197273240699⟩,⟨true,197011987071⟩⟩,
        ⟨⟨false,18156862352⟩,⟨false,18195225262⟩⟩, ⟨⟨true,1661435026⟩,⟨true,1656118578⟩⟩,
        ⟨⟨false,163373295⟩,⟨false,164092203⟩⟩, ⟨⟨true,16409226⟩,⟨true,16313577⟩⟩,
        ⟨⟨false,1675046⟩,⟨false,1687703⟩⟩, ⟨⟨true,175717⟩,⟨true,173957⟩⟩,
        ⟨⟨false,18272⟩,⟨false,18616⟩⟩, ⟨⟨true,2041⟩,⟨true,1876⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3159614945103⟩,⟨false,3160583092203⟩⟩,
        ⟨⟨true,198105332007⟩,⟨true,197842769905⟩⟩,
        ⟨⟨false,18238824783⟩,⟨false,18277416645⟩⟩, ⟨⟨true,1669654872⟩,⟨true,1664303919⟩⟩,
        ⟨⟨false,164213867⟩,⟨false,164937622⟩⟩, ⟨⟨true,16497225⟩,⟨true,16400909⟩⟩,
        ⟨⟨false,1684248⟩,⟨false,1696988⟩⟩, ⟨⟨true,176703⟩,⟨true,174938⟩⟩,
        ⟨⟨false,18379⟩,⟨false,18721⟩⟩, ⟨⟨true,2050⟩,⟨true,1887⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3287079205968⟩,⟨false,3288114047745⟩⟩, [
        ⟨⟨false,3277515651907⟩,⟨false,3278546626410⟩⟩,
        ⟨⟨true,186724892874⟩,⟨true,186455606260⟩⟩,
        ⟨⟨false,19068279653⟩,⟨false,19107854662⟩⟩, ⟨⟨true,1579620896⟩,⟨true,1574168380⟩⟩,
        ⟨⟨false,170977798⟩,⟨false,171713434⟩⟩, ⟨⟨true,15680371⟩,⟨true,15582357⟩⟩,
        ⟨⟨false,1746765⟩,⟨false,1759778⟩⟩, ⟨⟨true,168513⟩,⟨true,166676⟩⟩,
        ⟨⟨false,18990⟩,⟨false,19384⟩⟩, ⟨⟨true,1987⟩,⟨true,1774⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3287079205968⟩,⟨false,3288114047745⟩⟩,
        ⟨⟨true,187515948438⟩,⟨true,187245359877⟩⟩,
        ⟨⟨false,19154057809⟩,⟨false,19193861187⟩⟩, ⟨⟨true,1587474801⟩,⟨true,1581987813⟩⟩,
        ⟨⟨false,171854388⟩,⟨false,172594920⟩⟩, ⟨⟨true,15764743⟩,⟨true,15666054⟩⟩,
        ⟨⟨false,1756340⟩,⟨false,1769435⟩⟩, ⟨⟨true,169460⟩,⟨true,167619⟩⟩,
        ⟨⟨false,19101⟩,⟨false,19492⟩⟩, ⟨⟨true,1996⟩,⟨true,1785⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,953482739712⟩,⟨true,944892805120⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,953482739712⟩,⟨true,944892805120⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z8B1
