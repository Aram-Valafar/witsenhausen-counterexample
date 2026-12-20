import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783ee783ba78363782eb78253781a0780cd77fe377ee177dca77c9f77b6,
        0x577a1c778c577764775fc7748b773167719c7701f76ea076d2176ba176a21768,
        0xa276726765ab76433762bd7614a75fdc75e7175d0975ba675a45758ea7579275,
        0x63e754ef753a37525b7511874fd974e9e74d6674c3374b03749d7748b07478b7,
        0x466a7454d744347431e7420b740fc73ff073ee773de173cdf73be073ae3739e9,
        0x738f3737ff7370e7361f735347344a73364732807319e730bf72fe272f0872e3,
        0x072d5a72c8672bb472ae572a187294c72883727bb726f67263372571724b1723,
        0xf3723377227c721c37210c7205671fa371ef071e4071d9171ce371c3771b8c71,
        0xae371a3b71994718ef7184b717a97170871668715ca7152d71491713f67135c7,
        0x12c47122c71196711017106e70fdb70f4970eb970e2970d9a70d0d70c8070bf5,
        0x70b6a70ae170a58709d17094a708c47083f707bb70738706b670635705b47053,
        0x5704b670438703ba7033e702c270248701cd70154700dc700646ffed6ff766ff,
        0x016fe8c6fe176fda46fd316fcbf6fc4d6fbdd6fb6c6fafd6fa8e6fa206f9b26f,
        0x9456f8d96f86d6f8026f7976f72d6f6c46f65b6f5f26f58b6f5236f4bd6f4576,
        0xf3f16f38c6f3286f2c46f2606f1fe6f19b6f1396f0d86f0776f0176efb76ef57,
        0x6eef86ee9a6ee3c6edde6ed816ed256ecc96ec6d6ec126ebb76eb5c6eb026eaa,
        0x96ea506e9f76e99f6e9476e8ef6e8986e8426e7ec6e7966e7406e6eb6e6966e6,
        0x426e5ee6e59b6e5486e4f56e4a26e4506e3ff6e3ad6e35c6e30c6e2bb6e26b6e,
        0x21c6e1cd6e17e6e12f6e0e16e0936e0456dff86dfab6df5e6df126dec66de7b6,
        0xde2f6dde46dd996dd4f6dd056dcbb6dc726dc286dbdf6db976db4e6db066dabf,
        0x6da776da306d9e96d9a26d95c6d9166d8d06d88a6d8456d8006d7bb6d7776d73,
        0x36d6ef6d6ab6d6676d6246d5e16d59f6d55c6d51a6d4d86d4966d4556d4146d3,
        0xd36d3926d3516d3116d2d16d2916d2526d2126d1d36d1946d1566d1176d0d96d,
        0x09b6d05d6d0206cfe36cfa56cf696cf2c6ceef6ceb36ce776ce3b6ce006cdc46,
        0xcd896cd4e6cd136ccd96cc9e6cc646cc2a6cbf06cbb66cb7d6cb446cb0b6cad2,
        0x6ca996ca616ca296c9f06c9b96c9816c9496c9126c8db6c8a46c86d6c8366c80,
        0x06c7ca6c7946c75e6c7286c6f26c6bd6c6886c6536c61e6c5e96c5b56c5806c5,
        0x4c6c5186c4e46c4b16c47d6c44a6c4166c3e36c3b16c37e6c34b6c3196c2e76c,
        0x2b46c2836c2516c21f6c1ee6c1bc6c18b6c15a6c1296c0f96c0c86c0986c0676,
        0xc0376c0076bfd76bfa86bf786bf496bf1a6beea6bebc6be8d6be5e6be2f6be01,
        0x6bdd36bda56bd776bd496bd1b6bcee6bcc06bc936bc666bc396bc0c6bbdf6bbb,
        0x26bb866bb5a6bb2d6bb016bad56baa96ba7e6ba526ba276b9fb6b9d06b9a56b9,
        0x7a6b94f6b9246b8fa6b8cf6b8a56b87b6b8516b8276b7fd6b7d36b7a96b7806b,
        0x7576b72d6b7046b6db6b6b26b68a6b6616b6386b6106b5e76b5bf6b5976b56f6,
        0xb5476b5206b4f86b4d06b4a96b4826b45a6b4336b40c6b3e66b3bf6b3986b372,
        0x6b34b6b3256b2ff6b2d86b2b26b28d6b2676b2416b21b6b1f66b1d16b1ab6b18,
        0x66b1616b13c6b1176b0f26b0ce6b0a96b0856b0606b03c6b0186aff46afd06af,
        0xac6af886af656af416af1e6aefa6aed76aeb46ae916ae6e6ae4b6ae286ae066a,
        0xde36adc06ad9e6ad7c6ad596ad376ad156acf36acd26acb06ac8e6ac6d6ac4b6,
        0xac2a6ac086abe76abc66aba56ab846ab636ab426ab226ab016aae16aac06aaa0,
        0x6aa806aa606aa406aa206aa006a9e06a9c06a9a16a9816a9626a9426a9236a90,
        0x46a8e56a8c66a8a76a8886a8696a84a6a82c6a80d6a7ef6a7d16a7b26a7946a7,
        0x766a7586a73a6a71c6a6fe6a6e16a6c36a6a66a6886a66b6a64d6a6306a6136a,
        0x5f66a5d96a5bc6a59f6a5836a5666a5496a52d6a5106a4f46a4d86a4bc6a49f6,
        0xa4836a4676a44c6a4306a4146a3f86a3dd6a3c16a3a66a38a6a36f6a3546a339,
        0x6a31e6a3036a2e86a2cd6a2b26a2976a27d6a2626a2486a22d6a2136a1f96a1d,
        0xf6a1c56a1ab6a1916a1776a15d6a1436a1296a1106a0f66a0dd6a0c36a0aa6a0,
        0x916a0786a05f6a0466a02d6a01469ffb69fe269fc969fb169f9869f8069f6769,
        0xf4f69f3769f1e69f0669eee69ed669ebe69ea669e8f69e7769e5f69e4869e306,
        0x9e1969e0169dea69dd369dbb69da469d8d69d7669d5f69d4969d3269d1b69d04,
        0x69cee69cd769cc169caa69c9469c7e69c6769c5169c3b69c2569c0f69bf969be,
        0x469bce69bb869ba369b8d69b7769b6269b4d69b3769b2269b0d69af869ae369a,
        0xce69ab969aa469a8f69a7a69a6669a5169a3d69a2869a14699ff699eb699d769,
        0x9c3699ae6999a69986699726995f6994b699376992369910698fc698e9698d56,
        0x98c2698ae6989b6988869875698626984f6983c698296981669803697f1697de,
        0x697cb697b9697a669794697816976f6975d6974b69739697276971569703696f,
        0x1696df696cd696bb696aa696986968769675696646965269641696306961f696,
        0x0e695fd695ec695db695ca695b9695a869597695876957669566695556954569,
        0x534695246951469504694f3694e3694d3694c3694b3694a46949469484694746,
        0x9465694556944669436694276941769408693f9693ea693db693cc693bd693ae,
        0x6939f693906938169372693646935569347693386932a6931b6930d692ff692f,
        0x1692e2692d4692c6692b8692aa6929d6928f692816927369266692586924a692,
        0x3d69230692226921569208691fa691ed691e0691d3691c6691b9691ac691a069,
        0x193691866917a6916d6916069154691486913b6912f69123691166910a690fe6,
        0x90f2690e6690da690ce690c3690b7690ab6909f69094690886907d6907169066,
        0x6905b6905069044690396902e69023690186900d6900268ff868fed68fe268fd,
        0x768fcd68fc268fb868fad68fa368f9968f8e68f8468f7a68f7068f6668f5c68f,
        0x5268f4868f3e68f3568f2b68f2168f1868f0e68f0568efb68ef268ee968edf68,
        0xed668ecd68ec468ebb68eb268ea968ea068e9768e8f68e8668e7d68e7568e6c6,
        0x8e6468e5b68e5368e4b68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e02,
        0x68dfb68df368deb68de468ddc68dd568dcd68dc668dbf68db868db068da968da,
        0x268d9b68d9468d8d68d8768d8068d7968d7268d6c68d6568d5f68d5868d5268d,
        0x4c68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbc68cb768cb268cae68ca968ca468ca068c9c68c9768c9368c8f68c8b68c86,
        0x68c8268c7e68c7b68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783f7783d47838e783277829f781f9781367805777f6177e5477d3377c0077ab,
        0xf7796f77813776ae77541773cf77257770dc76f5d76dde76c5f76adf7695f767,
        0xe276666764ed76376762027609175f2475dbb75c5675af4759967583c756e675,
        0x59575447752fe751b87507774f3a74e0174ccb74b9a74a6c749427481c746fa7,
        0x45db744c0743a874293741837407573f6a73e6373d5f73c5e73b6073a657396d,
        0x738787378673696735a9734be733d7732f17320e7312e7305072f7572e9b72dc,
        0x472cef72c1d72b4c72a7e729b1728e77281f7275872694725d17251072452723,
        0x94722d97221f72167720b171ffc71f4971e9871de871d3971c8c71be171b3771,
        0xa8e719e7719417189d717fa71758716b8716197157b714de71443713a9713107,
        0x1278711e17114c710b77102470f9270f0170e7070de170d5370cc670c3a70baf,
        0x70b2670a9c70a147098d7090770882707fd7077a706f770675705f470574704f,
        0x570476703f97037c70300702857020a70191701187009f700286ffb16ff3b6fe,
        0xc66fe516fddd6fd6a6fcf86fc866fc156fba46fb346fac56fa576f9e96f97b6f,
        0x90f6f8a36f8376f7cc6f7626f6f86f68f6f6266f5be6f5576f4f06f48a6f4246,
        0xf3bf6f35a6f2f66f2926f22f6f1cc6f16a6f1096f0a76f0476efe76ef876ef28,
        0x6eec96ee6b6ee0d6edb06ed536ecf76ec9b6ec3f6ebe46eb8a6eb2f6ead66ea7,
        0xc6ea236e9cb6e9736e91b6e8c46e86d6e8176e7c16e76b6e7166e6c16e66c6e6,
        0x186e5c46e5716e51e6e4cb6e4796e4276e3d66e3856e3346e2e36e2936e2436e,
        0x1f46e1a56e1566e1086e0ba6e06c6e01f6dfd16df856df386deec6dea06de556,
        0xde0a6ddbf6dd746dd2a6dce06dc966dc4d6dc046dbbb6db736db2a6dae26da9b,
        0x6da536da0c6d9c66d97f6d9396d8f36d8ad6d8686d8236d7de6d7996d7556d71,
        0x16d6cd6d6896d6466d6036d5c06d57d6d53b6d4f96d4b76d4766d4346d3f36d3,
        0xb26d3726d3316d2f16d2b16d2726d2326d1f36d1b46d1756d1376d0f86d0ba6d,
        0x07c6d03f6d0016cfc46cf876cf4a6cf0e6ced16ce956ce596ce1d6cde26cda76,
        0xcd6b6cd306ccf66ccbb6cc816cc476cc0d6cbd36cb9a6cb606cb276caee6cab6,
        0x6ca7d6ca456ca0c6c9d46c99d6c9656c92e6c8f66c8bf6c8886c8526c81b6c7e,
        0x56c7af6c7796c7436c70d6c6d86c6a26c66d6c6386c6046c5cf6c59a6c5666c5,
        0x326c4fe6c4ca6c4976c4636c4306c3fd6c3ca6c3976c3646c3326c3006c2cd6c,
        0x29b6c26a6c2386c2066c1d56c1a46c1736c1426c1116c0e06c0b06c07f6c04f6,
        0xc01f6bfef6bfc06bf906bf606bf316bf026bed36bea46be756be476be186bdea,
        0x6bdbc6bd8e6bd606bd326bd046bcd76bcaa6bc7c6bc4f6bc226bbf56bbc96bb9,
        0xc6bb706bb436bb176baeb6babf6ba936ba686ba3c6ba116b9e66b9ba6b98f6b9,
        0x656b93a6b90f6b8e56b8ba6b8906b8666b83c6b8126b7e86b7be6b7956b76b6b,
        0x7426b7196b6f06b6c76b69e6b6756b64d6b6246b5fc6b5d36b5ab6b5836b55b6,
        0xb5336b50c6b4e46b4bd6b4956b46e6b4476b4206b3f96b3d26b3ab6b3856b35e,
        0x6b3386b3126b2eb6b2c56b29f6b27a6b2546b22e6b2096b1e36b1be6b1996b17,
        0x46b14f6b12a6b1056b0e06b0bc6b0976b0736b04e6b02a6b0066afe26afbe6af,
        0x9a6af776af536af2f6af0c6aee96aec66aea26ae7f6ae5c6ae3a6ae176adf46a,
        0xdd26adaf6ad8d6ad6b6ad486ad266ad046ace26acc16ac9f6ac7d6ac5c6ac3a6,
        0xac196abf86abd76abb66ab956ab746ab536ab326ab126aaf16aad16aab06aa90,
        0x6aa706aa506aa306aa106a9f06a9d06a9b06a9916a9716a9526a9336a9136a8f,
        0x46a8d56a8b66a8976a8796a85a6a83b6a81d6a7fe6a7e06a7c16a7a36a7856a7,
        0x676a7496a72b6a70d6a6f06a6d26a6b46a6976a6796a65c6a63f6a6226a6056a,
        0x5e86a5cb6a5ae6a5916a5746a5586a53b6a51f6a5026a4e66a4ca6a4ad6a4916,
        0xa4756a4596a43e6a4226a4066a3ea6a3cf6a3b36a3986a37d6a3616a3466a32b,
        0x6a3106a2f56a2da6a2c06a2a56a28a6a2706a2556a23b6a2206a2066a1ec6a1d,
        0x26a1b86a19e6a1846a16a6a1506a1366a11d6a1036a0ea6a0d06a0b76a09d6a0,
        0x846a06b6a0526a0396a0206a00769fee69fd669fbd69fa469f8c69f7469f5b69,
        0xf4369f2b69f1269efa69ee269eca69eb269e9b69e8369e6b69e5369e3c69e246,
        0x9e0d69df669dde69dc769db069d9969d8269d6b69d5469d3d69d2669d1069cf9,
        0x69ce269ccc69cb669c9f69c8969c7369c5c69c4669c3069c1a69c0469bef69bd,
        0x969bc369bad69b9869b8269b6d69b5769b4269b2d69b1769b0269aed69ad869a,
        0xc369aae69a9a69a8569a7069a5b69a4769a3269a1e69a09699f5699e1699cd69,
        0x9b8699a4699906997c6996869955699416992d6991969906698f2698df698cb6,
        0x98b8698a5698926987e6986b6985869845698326981f6980d697fa697e7697d5,
        0x697c2697af6979d6978b69778697666975469742697306971e6970c696fa696e,
        0x8696d6696c4696b3696a16968f6967e6966c6965b6964a696386962769616696,
        0x05695f4695e3695d2695c1695b0695a06958f6957e6956e6955d6954d6953c69,
        0x52c6951c6950c694fb694eb694db694cb694bb694ab6949c6948c6947c6946d6,
        0x945d6944d6943e6942e6941f6941069401693f1693e2693d3693c4693b5693a6,
        0x69397693896937a6936b6935d6934e6933f69331693236931469306692f8692e,
        0xa692db692cd692bf692b1692a369296692886927a6926c6925f6925169244692,
        0x36692296921c6920e69201691f4691e7691da691cd691c0691b3691a66919969,
        0x18d6918069173691676915a6914e6914169135691296911d6911069104690f86,
        0x90ec690e0690d4690c8690bd690b1690a56909a6908e69083690776906c69060,
        0x690556904a6903f69034690296901e690136900868ffd68ff268fe768fdd68fd,
        0x268fc868fbd68fb368fa868f9e68f9468f8968f7f68f7568f6b68f6168f5768f,
        0x4d68f4368f3a68f3068f2668f1d68f1368f0968f0068ef768eed68ee468edb68,
        0xed268ec968ebf68eb668ead68ea568e9c68e9368e8a68e8268e7968e7068e686,
        0x8e5f68e5768e4f68e4668e3e68e3668e2e68e2668e1e68e1668e0e68e0668dff,
        0x68df768def68de868de068dd968dd168dca68dc268dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7c68d7668d6f68d6868d6268d5c68d5568d4f68d,
        0x4868d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0d68d0768d0168,
        0xcfc68cf668cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8968c84,
        0x68c8068c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 193

private def matrix : ℕ → ℕ → ℕ
    | 0, 0 => eval% (column (codes grid (probes heights) 0 0) - 1)
    | 1, 0 => eval% (column (codes grid (probes heights) 1 0) - 1)
    | 1, 1 => eval% (column (codes grid (probes heights) 1 1) - 1)
    | 2, 0 => eval% (column (codes grid (probes heights) 2 0) - 1)
    | 2, 1 => eval% (column (codes grid (probes heights) 2 1) - 1)
    | 2, 2 => eval% (column (codes grid (probes heights) 2 2) - 1)
    | 3, 0 => eval% (column (codes grid (probes heights) 3 0) - 1)
    | 3, 1 => eval% (column (codes grid (probes heights) 3 1) - 1)
    | 3, 2 => eval% (column (codes grid (probes heights) 3 2) - 1)
    | 3, 3 => eval% (column (codes grid (probes heights) 3 3) - 1)
    | 4, 0 => eval% (column (codes grid (probes heights) 4 0) - 1)
    | 4, 1 => eval% (column (codes grid (probes heights) 4 1) - 1)
    | 4, 2 => eval% (column (codes grid (probes heights) 4 2) - 1)
    | 4, 3 => eval% (column (codes grid (probes heights) 4 3) - 1)
    | 4, 4 => eval% (column (codes grid (probes heights) 4 4) - 1)
    | 5, 0 => eval% (column (codes grid (probes heights) 5 0) - 1)
    | 5, 1 => eval% (column (codes grid (probes heights) 5 1) - 1)
    | 5, 2 => eval% (column (codes grid (probes heights) 5 2) - 1)
    | 5, 3 => eval% (column (codes grid (probes heights) 5 3) - 1)
    | 5, 4 => eval% (column (codes grid (probes heights) 5 4) - 1)
    | 5, 5 => eval% (column (codes grid (probes heights) 5 5) - 1)
    | _, _ => 0

private def raw := totalPlane (fun i => variance grid i (probes middles i)) 10 0

private def speedTable : Plane := ⟨
    ⟨eval% raw.c.a,eval% raw.c.b,eval% raw.c.c,eval% raw.c.d⟩,
    ⟨eval% raw.x.a,eval% raw.x.b,eval% raw.x.c,eval% raw.x.d⟩,
    ⟨eval% raw.y.a,eval% raw.y.b,eval% raw.y.c,eval% raw.y.d⟩⟩

def ledger : Ledger := ⟨matrix,speedTable⟩

private theorem heights_ok :
        checkHeight grid (reachTick 131 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 193 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 193 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 193 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 193 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 193 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 193 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P193
