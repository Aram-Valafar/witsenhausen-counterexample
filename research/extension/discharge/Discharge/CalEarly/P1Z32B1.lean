import Discharge.CalEarly.P1Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z32B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z32D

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

private def midA : Iv := ⟨⟨false,7252930609670⟩,⟨false,7256191232884⟩⟩
private def halfA : Iv := ⟨⟨false,3665885148437⟩,⟨false,3665924365860⟩⟩
private def midB : Iv := ⟨⟨false,14716066266761⟩,⟨false,14719443736249⟩⟩
private def halfB : Iv := ⟨⟨false,3797250508650⟩,⟨false,3797328137508⟩⟩
private def midDiff : Iv := ⟨⟨true,7463252503367⟩,⟨true,7463135657089⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707049438670⟩,⟨true,3706986735138⟩⟩,
    ⟨⟨false,128642736467⟩,⟨false,128642824083⟩⟩, ⟨⟨false,435848397⟩,⟨false,436032121⟩⟩,
    ⟨⟨true,20246297⟩,⟨true,20244270⟩⟩, ⟨⟨true,484375⟩,⟨true,484199⟩⟩,
    ⟨⟨false,23827⟩,⟨false,23835⟩⟩, ⟨⟨false,530⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706985977850⟩,⟨false,3707050251279⟩⟩,
    ⟨⟨false,129409698676⟩,⟨false,129410390886⟩⟩, ⟨⟨false,819854869⟩,⟨false,820014083⟩⟩,
    ⟨⟨true,15704489⟩,⟨true,15702833⟩⟩, ⟨⟨true,774385⟩,⟨true,774277⟩⟩,
    ⟨⟨false,14967⟩,⟨false,14974⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,937005152824⟩,⟨false,937306031201⟩⟩, [
        ⟨⟨false,933168383004⟩,⟨false,933474576143⟩⟩,
        ⟨⟨true,83110719845⟩,⟨true,83022119544⟩⟩, ⟨⟨false,7642656026⟩,⟨false,7658345850⟩⟩,
        ⟨⟨true,727502602⟩,⟨true,725157855⟩⟩, ⟨⟨false,70620192⟩,⟨false,70944944⟩⟩,
        ⟨⟨true,7073283⟩,⟨true,7030028⟩⟩, ⟨⟨false,712706⟩,⟨false,718366⟩⟩,
        ⟨⟨true,74099⟩,⟨true,73342⟩⟩, ⟨⟨false,7627⟩,⟨false,7754⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,937005152824⟩,⟨false,937306031201⟩⟩,
        ⟨⟨true,83474900382⟩,⟨true,83386034805⟩⟩, ⟨⟨false,7678100022⟩,⟨false,7693863562⟩⟩,
        ⟨⟨true,731043997⟩,⟨true,728686570⟩⟩, ⟨⟨false,70977976⟩,⟨false,71304619⟩⟩,
        ⟨⟨true,7110375⟩,⟨true,7066861⟩⟩, ⟨⟨false,716547⟩,⟨false,722240⟩⟩,
        ⟨⟨true,74508⟩,⟨true,73744⟩⟩, ⟨⟨false,7672⟩,⟨false,7797⟩⟩, ⟨⟨true,841⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1613551336021⟩,⟨false,1613933479181⟩⟩, [
        ⟨⟨false,1609285122210⟩,⟨false,1609672953950⟩⟩,
        ⟨⟨true,104409643480⟩,⟨true,104269354449⟩⟩, ⟨⟨false,8498354206⟩,⟨false,8518763049⟩⟩,
        ⟨⟨true,766122354⟩,⟨true,763434015⟩⟩, ⟨⟨false,72434011⟩,⟨false,72782859⟩⟩,
        ⟨⟨true,7164109⟩,⟨true,7119171⟩⟩, ⟨⟨false,717183⟩,⟨false,722992⟩⟩,
        ⟨⟨true,74361⟩,⟨true,73555⟩⟩, ⟨⟨false,7620⟩,⟨false,7795⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1613551336021⟩,⟨false,1613933479181⟩⟩,
        ⟨⟨true,104793090685⟩,⟨true,104652473422⟩⟩, ⟨⟨false,8534708325⟩,⟨false,8555197642⟩⟩,
        ⟨⟨true,769709042⟩,⟨true,767007475⟩⟩, ⟨⟨false,72794051⟩,⟨false,73144832⟩⟩,
        ⟨⟨true,7201321⟩,⟨true,7156118⟩⟩, ⟨⟨false,721030⟩,⟨false,726872⟩⟩,
        ⟨⟨true,74770⟩,⟨true,73957⟩⟩, ⟨⟨false,7665⟩,⟨false,7838⟩⟩, ⟨⟨true,873⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2051041467360⟩,⟨false,2051483888144⟩⟩, [
        ⟨⟨false,2046559864911⟩,⟨false,2047008358783⟩⟩,
        ⟨⟨true,92839252401⟩,⟨true,92664555213⟩⟩, ⟨⟨false,8927537378⟩,⟨false,8949947379⟩⟩,
        ⟨⟨true,747907497⟩,⟨true,745078846⟩⟩, ⟨⟨false,73265374⟩,⟨false,73623900⟩⟩,
        ⟨⟨true,7124428⟩,⟨true,7078795⟩⟩, ⟨⟨false,719120⟩,⟨false,725011⟩⟩,
        ⟨⟨true,74283⟩,⟨true,73428⟩⟩, ⟨⟨false,7607⟩,⟨false,7830⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2051041467360⟩,⟨false,2051483888144⟩⟩,
        ⟨⟨true,93213531863⟩,⟨true,93038546943⟩⟩, ⟨⟨false,8964308854⟩,⟨false,8986801310⟩⟩,
        ⟨⟨true,751474247⟩,⟨true,748632193⟩⟩, ⟨⟨false,73626396⟩,⟨false,73986870⟩⟩,
        ⟨⟨true,7161590⟩,⟨true,7115691⟩⟩, ⟨⟨false,722970⟩,⟨false,728894⟩⟩,
        ⟨⟨true,74691⟩,⟨true,73829⟩⟩, ⟨⟨false,7652⟩,⟨false,7873⟩⟩, ⟨⟨true,889⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2304408893464⟩,⟨false,2304947858578⟩⟩, [
        ⟨⟨false,2298980688748⟩,⟨false,2299526811459⟩⟩,
        ⟨⟨true,71436298513⟩,⟨true,71236185328⟩⟩, ⟨⟨false,10813881558⟩,⟨false,10839690551⟩⟩,
        ⟨⟨true,575587761⟩,⟨true,572330888⟩⟩, ⟨⟨false,89516574⟩,⟨false,89934141⟩⟩,
        ⟨⟨true,5548743⟩,⟨true,5495208⟩⟩, ⟨⟨false,875512⟩,⟨false,882460⟩⟩,
        ⟨⟨true,58465⟩,⟨true,57447⟩⟩, ⟨⟨false,9216⟩,⟨false,9495⟩⟩, ⟨⟨true,738⟩,⟨true,540⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2304408893464⟩,⟨false,2304947858578⟩⟩,
        ⟨⟨true,71724091094⟩,⟨true,71523734623⟩⟩, ⟨⟨false,10858814769⟩,⟨false,10884702753⟩⟩,
        ⟨⟨true,578363296⟩,⟨true,575091833⟩⟩, ⟨⟨false,89956123⟩,⟨false,90375911⟩⟩,
        ⟨⟨true,5577954⟩,⟨true,5524116⟩⟩, ⟨⟨false,880179⟩,⟨false,887169⟩⟩,
        ⟨⟨true,58789⟩,⟨true,57763⟩⟩, ⟨⟨false,9271⟩,⟨false,9548⟩⟩, ⟨⟨true,742⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1958339247213⟩,⟨false,1959329977983⟩⟩, [
        ⟨⟨false,1949870896929⟩,⟨false,1950861179732⟩⟩,
        ⟨⟨true,178836520408⟩,⟨true,178573465023⟩⟩,
        ⟨⟨false,16873965676⟩,⟨false,16918588417⟩⟩, ⟨⟨true,1644888900⟩,⟨true,1638325520⟩⟩,
        ⟨⟨false,162765532⟩,⟨false,163669580⟩⟩, ⟨⟨true,16603715⟩,⟨true,16483466⟩⟩,
        ⟨⟨false,1695978⟩,⟨false,1711673⟩⟩, ⟨⟨true,178836⟩,⟨true,176786⟩⟩,
        ⟨⟨false,18614⟩,⟨false,18908⟩⟩, ⟨⟨true,2037⟩,⟨true,1961⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1958339247213⟩,⟨false,1959329977983⟩⟩,
        ⟨⟨true,179659974658⟩,⟨true,179395760290⟩⟩,
        ⟨⟨false,16955668170⟩,⟨false,17000530063⟩⟩, ⟨⟨true,1653202037⟩,⟨true,1646600491⟩⟩,
        ⟨⟨false,163617038⟩,⟨false,164526599⟩⟩, ⟨⟨true,16693251⟩,⟨true,16572238⟩⟩,
        ⟨⟨false,1705332⟩,⟨false,1721133⟩⟩, ⟨⟨true,179839⟩,⟨true,177782⟩⟩,
        ⟨⟨false,18720⟩,⟨false,19016⟩⟩, ⟨⟨true,2047⟩,⟨true,1972⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2840596986302⟩,⟨false,2841888024988⟩⟩, [
        ⟨⟨false,2831494152659⟩,⟨false,2832784469745⟩⟩,
        ⟨⟨true,208994774407⟩,⟨true,208639196781⟩⟩,
        ⟨⟨false,18138426783⟩,⟨false,18191187148⟩⟩, ⟨⟨true,1703714578⟩,⟨true,1696551543⟩⟩,
        ⟨⟨false,165586078⟩,⟨false,166532546⟩⟩, ⟨⟨true,16747815⟩,⟨true,16624603⟩⟩,
        ⟨⟨false,1703187⟩,⟨false,1719117⟩⟩, ⟨⟨true,179250⟩,⟨true,177144⟩⟩,
        ⟨⟨false,18615⟩,⟨false,18957⟩⟩, ⟨⟨true,2069⟩,⟨true,1945⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2840596986302⟩,⟨false,2841888024988⟩⟩,
        ⟨⟨true,209847572307⟩,⟨true,209490709800⟩⟩,
        ⟨⟨false,18221544854⟩,⟨false,18274556795⟩⟩, ⟨⟨true,1712099567⟩,⟨true,1704897372⟩⟩,
        ⟨⟨false,166441213⟩,⟨false,167393266⟩⟩, ⟨⟨true,16837544⟩,⟨true,16713564⟩⟩,
        ⟨⟨false,1712551⟩,⟨false,1728588⟩⟩, ⟨⟨true,180253⟩,⟨true,178140⟩⟩,
        ⟨⟨false,18721⟩,⟨false,19065⟩⟩, ⟨⟨true,2079⟩,⟨true,1956⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3193740033684⟩,⟨false,3195165060087⟩⟩, [
        ⟨⟨false,3184485706430⟩,⟨false,3185910418600⟩⟩,
        ⟨⟨true,200506836943⟩,⟨true,200117786430⟩⟩,
        ⟨⟨false,18440097227⟩,⟨false,18494393881⟩⟩, ⟨⟨true,1691216797⟩,⟨true,1683959157⟩⟩,
        ⟨⟨false,166148111⟩,⟨false,167101007⟩⟩, ⟨⟨true,16721242⟩,⟨true,16597564⟩⟩,
        ⟨⟨false,1704471⟩,⟨false,1720470⟩⟩, ⟨⟨true,179204⟩,⟨true,177050⟩⟩,
        ⟨⟨false,18600⟩,⟨false,18990⟩⟩, ⟨⟨true,2085⟩,⟨true,1913⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3193740033684⟩,⟨false,3195165060087⟩⟩,
        ⟨⟨true,201353346489⟩,⟨true,200963036048⟩⟩,
        ⟨⟨false,18523498418⟩,⟨false,18578045979⟩⟩, ⟨⟨true,1699588425⟩,⟨true,1692291527⟩⟩,
        ⟨⟨false,167003902⟩,⟨false,167962389⟩⟩, ⟨⟨true,16810935⟩,⟨true,16686492⟩⟩,
        ⟨⟨false,1713837⟩,⟨false,1729942⟩⟩, ⟨⟨true,180207⟩,⟨true,178046⟩⟩,
        ⟨⟨false,18706⟩,⟨false,19098⟩⟩, ⟨⟨true,2095⟩,⟨true,1924⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3319323439054⟩,⟨false,3320835946450⟩⟩, [
        ⟨⟨false,3309618708302⟩,⟨false,3311131523796⟩⟩,
        ⟨⟨true,190117761506⟩,⟨true,189715626500⟩⟩,
        ⟨⟨false,19337445163⟩,⟨false,19393661620⟩⟩, ⟨⟨true,1610690055⟩,⟨true,1603210174⟩⟩,
        ⟨⟨false,173631134⟩,⟨false,174610652⟩⟩, ⟨⟨true,16004158⟩,⟨true,15877001⟩⟩,
        ⟨⟨false,1775023⟩,⟨false,1791503⟩⟩, ⟨⟨true,172118⟩,⟨true,169874⟩⟩,
        ⟨⟨false,19307⟩,⟨false,19748⟩⟩, ⟨⟨true,2032⟩,⟨true,1812⟩⟩,
        ⟨⟨false,147⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3319323439054⟩,⟨false,3320835946450⟩⟩,
        ⟨⟨true,190923856724⟩,⟨true,190520472641⟩⟩,
        ⟨⟨false,19424603296⟩,⟨false,19481070829⟩⟩, ⟨⟨true,1618701448⟩,⟨true,1611182172⟩⟩,
        ⟨⟨false,174522375⟩,⟨false,175507562⟩⟩, ⟨⟨true,16090282⟩,⟨true,15962346⟩⟩,
        ⟨⟨false,1784754⟩,⟨false,1801344⟩⟩, ⟨⟨true,173083⟩,⟨true,170831⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19859⟩⟩, ⟨⟨true,2041⟩,⟨true,1822⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,188978561024⟩,⟨true,171798691840⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,188978561024⟩,⟨true,171798691840⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z32B1
