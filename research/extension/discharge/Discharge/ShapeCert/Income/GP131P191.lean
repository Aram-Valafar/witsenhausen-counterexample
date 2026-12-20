import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bf277bc977b8477b2577aad77a1e77975778b9777e8777047760f7750,
        0xc773fb772dd771b37708276f4776e0776cc176b7576a26768d5767827662c764,
        0xd6763817622b760d775f8375e3175ce175b9375a47758ff757b7756747553375,
        0x3f5752bb751837504e74f1c74def74cc474b9c74a7774956748387471d746057,
        0x44f0743de742d0741c4740bb73fb673eb373db373cb673bbb73ac4739cf738dc,
        0x737ed736ff736157352d734477336373283731a4730c772fed72f1572e4072d6,
        0xc72c9a72bcb72afd72a3272968728a1727db727177265572595724d672419723,
        0x5e722a5721ed721377208371fd071f1e71e6e71dc071d1371c6871bbe71b1571,
        0xa6e719c87192471881717df7173e7169f7160171564714c87142e71395712fd7,
        0x1266711d07113b710a87101570f8470ef470e6470dd670d4970cbc70c3170ba7,
        0x70b1d70a9570a0d70987709017087c707f870775706f370672705f170572704f,
        0x370475703f87037b70300702857020b7019270119700a17002a6ffb46ff3e6fe,
        0xc96fe556fde16fd6e6fcfc6fc8b6fc1a6fba96fb3a6facb6fa5d6f9ef6f9826f,
        0x9156f8a96f83e6f7d36f7696f7006f6976f62f6f5c76f55f6f4f96f4936f42d6,
        0xf3c86f3636f2ff6f29c6f2396f1d66f1746f1136f0b26f0516eff16ef926ef33,
        0x6eed46ee766ee196edbb6ed5f6ed026eca76ec4b6ebf06eb966eb3c6eae26ea8,
        0x96ea306e9d86e97f6e9286e8d16e87a6e8246e7ce6e7786e7236e6ce6e67a6e6,
        0x266e5d26e57f6e52c6e4d96e4876e4356e3e46e3936e3426e2f16e2a16e2526e,
        0x2026e1b36e1656e1166e0c86e07a6e02d6dfe06df936df476defb6deaf6de636,
        0xde186ddcd6dd836dd396dcef6dca56dc5c6dc136dbca6db816db396daf16daaa,
        0x6da626da1b6d9d56d98e6d9486d9026d8bc6d8776d8326d7ed6d7a86d7646d72,
        0x06d6dc6d6986d6556d6126d5cf6d58d6d54a6d5086d4c76d4856d4446d4036d3,
        0xc26d3816d3416d3016d2c16d2816d2416d2026d1c36d1856d1466d1086d0ca6d,
        0x08c6d04e6d0116cfd36cf966cf5a6cf1d6cee16cea46ce696ce2d6cdf16cdb66,
        0xcd7b6cd406cd056cccb6cc906cc566cc1c6cbe36cba96cb706cb376cafe6cac5,
        0x6ca8c6ca546ca1c6c9e46c9ac6c9746c93d6c9066c8cf6c8986c8616c82a6c7f,
        0x46c7be6c7886c7526c71c6c6e76c6b26c67c6c6476c6136c5de6c5aa6c5756c5,
        0x416c50d6c4d96c4a66c4726c43f6c40c6c3d96c3a66c3736c3416c30f6c2dc6c,
        0x2aa6c2786c2476c2156c1e46c1b26c1816c1506c1206c0ef6c0be6c08e6c05e6,
        0xc02e6bffe6bfce6bf9f6bf6f6bf406bf116bee26beb36be846be556be276bdf8,
        0x6bdca6bd9c6bd6e6bd406bd136bce56bcb86bc8b6bc5d6bc306bc046bbd76bba,
        0xa6bb7e6bb526bb256baf96bacd6baa26ba766ba4a6ba1f6b9f46b9c86b99d6b9,
        0x736b9486b91d6b8f36b8c86b89e6b8746b84a6b8206b7f66b7cc6b7a36b7796b,
        0x7506b7266b6fd6b6d46b6ac6b6836b65a6b6326b6096b5e16b5b96b5916b5696,
        0xb5416b5196b4f26b4ca6b4a36b47b6b4546b42d6b4066b3df6b3b96b3926b36c,
        0x6b3456b31f6b2f96b2d36b2ad6b2876b2616b23b6b2166b1f06b1cb6b1a66b18,
        0x16b15c6b1376b1126b0ed6b0c86b0a46b07f6b05b6b0376b0136afef6afcb6af,
        0xa76af836af606af3c6af196aef56aed26aeaf6ae8c6ae696ae466ae236ae016a,
        0xdde6adbc6ad996ad776ad556ad336ad116acef6accd6acab6ac8a6ac686ac476,
        0xac256ac046abe36abc26aba16ab806ab5f6ab3e6ab1e6aafd6aadd6aabc6aa9c,
        0x6aa7c6aa5c6aa3c6aa1c6a9fc6a9dc6a9bc6a99d6a97d6a95e6a93e6a91f6a90,
        0x06a8e16a8c26a8a36a8846a8656a8476a8286a80a6a7eb6a7cd6a7af6a7916a7,
        0x726a7546a7376a7196a6fb6a6dd6a6c06a6a26a6856a6676a64a6a62d6a6106a,
        0x5f36a5d66a5b96a59c6a57f6a5636a5466a52a6a50d6a4f16a4d56a4b86a49c6,
        0xa4806a4646a4486a42d6a4116a3f56a3da6a3be6a3a36a3876a36c6a3516a336,
        0x6a31b6a3006a2e56a2ca6a2af6a2956a27a6a2606a2456a22b6a2106a1f66a1d,
        0xc6a1c26a1a86a18e6a1746a15a6a1416a1276a10d6a0f46a0da6a0c16a0a86a0,
        0x8e6a0756a05c6a0436a02a6a01169ff869fe069fc769fae69f9669f7d69f6569,
        0xf4d69f3469f1c69f0469eec69ed469ebc69ea469e8c69e7569e5d69e4669e2e6,
        0x9e1769dff69de869dd169db969da269d8b69d7469d5d69d4769d3069d1969d02,
        0x69cec69cd569cbf69ca869c9269c7c69c6669c4f69c3969c2369c0d69bf869be,
        0x269bcc69bb669ba169b8b69b7669b6069b4b69b3669b2069b0b69af669ae169a,
        0xcc69ab769aa269a8d69a7969a6469a4f69a3b69a2669a12699fe699e9699d569,
        0x9c1699ad6999969985699716995d6994969936699226990e698fb698e7698d46,
        0x98c0698ad6989a6988769873698606984d6983a698286981569802697ef697dd,
        0x697ca697b7697a569793697806976e6975c6974a69737697256971369701696f,
        0x0696de696cc696ba696a96969769686696746966369651696406962f6961e696,
        0x0c695fb695ea695da695c9695b8695a769596695866957569565695546954469,
        0x533695236951369503694f2694e2694d2694c2694b2694a36949369483694736,
        0x9464694546944569435694266941769407693f8693e9693da693cb693bc693ad,
        0x6939e6938f693806937269363693546934669337693296931b6930c692fe692f,
        0x0692e2692d4692c6692b8692aa6929c6928e692806927369265692576924a692,
        0x3c6922f692226921469207691fa691ed691e0691d3691c6691b9691ac6919f69,
        0x19269186691796916c6916069153691476913b6912e69122691166910a690fe6,
        0x90f2690e6690da690ce690c2690b6690ab6909f69093690886907c6907169066,
        0x6905a6904f69044690396902e69023690186900d6900268ff768fec68fe268fd,
        0x768fcc68fc268fb768fad68fa368f9868f8e68f8468f7a68f7068f6668f5c68f,
        0x5268f4868f3e68f3468f2b68f2168f1768f0e68f0468efb68ef268ee868edf68,
        0xed668ecd68ec468ebb68eb268ea968ea068e9768e8e68e8668e7d68e7468e6c6,
        0x8e6368e5b68e5368e4a68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e02,
        0x68dfa68df368deb68de468ddc68dd568dcd68dc668dbf68db768db068da968da,
        0x268d9b68d9468d8d68d8668d8068d7968d7268d6c68d6568d5f68d5868d5268d,
        0x4b68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d0f68d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbc68cb768cb268cad68ca968ca468ca068c9c68c9768c9368c8f68c8b68c86,
        0x68c8268c7e68c7b68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bf977bdd77ba677b5577ae977a65779c9779177785077776776897758d7748,
        0x37736b772477711976fe376ea676d6276c1976acc7697c7682a766d576580764,
        0x2a762d47617f7602b75ed875d8775c3875aec759a17585a75714755d27549375,
        0x3567521d750e774fb474e8474d5874c2e74b08749e5748c6747a974690745797,
        0x446674356742497413f7403873f3373e3273d3373c3873b3f73a487395573864,
        0x7377573689735a0734b9733d4732f273213731357305a72f8172eaa72dd572d0,
        0x372c3272b6472a97729cd729047283d72778726b5725f47253572477723bb723,
        0x017224972192720dc7202971f7671ec671e1771d6971cbd71c1271b6971ac171,
        0xa1b71976718d27182f7178e716ee71650715b2715167147b713e171348712b17,
        0x121b71185710f17105e70fcc70f3b70eac70e1d70d8f70d0270c7670bec70b62,
        0x70ad970a51709ca70944708be7083a707b770734706b270631705b170532704b,
        0x470436703b97033d702c270248701ce70155700dd700656ffef6ff796ff036fe,
        0x8f6fe1b6fda86fd356fcc36fc526fbe16fb716fb026fa946fa266f9b86f94b6f,
        0x8df6f8746f8096f79e6f7346f6cb6f6636f5fa6f5936f52c6f4c66f4606f3fa6,
        0xf3966f3316f2cd6f26a6f2086f1a56f1446f0e26f0826f0216efc26ef626ef03,
        0x6eea56ee476edea6ed8d6ed306ecd46ec796ec1e6ebc36eb696eb0f6eab56ea5,
        0xc6ea046e9ab6e9546e8fc6e8a56e84f6e7f96e7a36e74d6e6f86e6a46e6506e5,
        0xfc6e5a86e5556e5026e4b06e45e6e40c6e3bb6e36a6e31a6e2c96e2796e22a6e,
        0x1db6e18c6e13d6e0ef6e0a16e0546e0066dfba6df6d6df216ded56de896de3e6,
        0xddf36dda86dd5e6dd146dcca6dc806dc376dbee6dba66db5d6db156dace6da86,
        0x6da3f6d9f86d9b16d96b6d9256d8df6d89a6d8546d80f6d7cb6d7866d7426d6f,
        0xe6d6ba6d6776d6346d5f16d5ae6d56c6d5296d4e76d4a66d4646d4236d3e26d3,
        0xa16d3616d3216d2e16d2a16d2616d2226d1e36d1a46d1656d1276d0e96d0ab6d,
        0x06d6d02f6cff26cfb56cf786cf3b6ceff6cec26ce866ce4b6ce0f6cdd46cd986,
        0xcd5d6cd226cce86ccad6cc736cc396cbff6cbc66cb8c6cb536cb1a6cae16caa9,
        0x6ca706ca386ca006c9c86c9906c9596c9216c8ea6c8b36c87c6c8466c80f6c7d,
        0x96c7a36c76d6c7376c7026c6cc6c6976c6626c62d6c5f86c5c46c58f6c55b6c5,
        0x276c4f36c4c06c48c6c4596c4256c3f26c3bf6c38d6c35a6c3286c2f56c2c36c,
        0x2916c2606c22e6c1fc6c1cb6c19a6c1696c1386c1076c0d76c0a66c0766c0466,
        0xc0166bfe66bfb66bf876bf576bf286bef96beca6be9b6be6c6be3e6be106bde1,
        0x6bdb36bd856bd576bd2a6bcfc6bccf6bca16bc746bc476bc1a6bbed6bbc16bb9,
        0x46bb686bb3b6bb0f6bae36bab76ba8c6ba606ba356ba096b9de6b9b36b9886b9,
        0x5d6b9326b9086b8dd6b8b36b8896b85f6b8356b80b6b7e16b7b76b78e6b7646b,
        0x73b6b7126b6e96b6c06b6976b66e6b6466b61d6b5f56b5cd6b5a56b57d6b5556,
        0xb52d6b5056b4de6b4b66b48f6b4686b4416b41a6b3f36b3cc6b3a56b37f6b358,
        0x6b3326b30c6b2e66b2c06b29a6b2746b24e6b2296b2036b1de6b1b86b1936b16,
        0xe6b1496b1246b0ff6b0db6b0b66b0926b06d6b0496b0256b0016afdd6afb96af,
        0x956af716af4e6af2a6af076aee46aec16ae9d6ae7a6ae586ae356ae126adef6a,
        0xdcd6adaa6ad886ad666ad446ad226ad006acde6acbc6ac9a6ac796ac576ac366,
        0xac156abf36abd26abb16ab906ab6f6ab4f6ab2e6ab0d6aaed6aacc6aaac6aa8c,
        0x6aa6c6aa4c6aa2c6aa0c6a9ec6a9cc6a9ac6a98d6a96d6a94e6a92f6a9106a8f,
        0x06a8d16a8b26a8946a8756a8566a8376a8196a7fa6a7dc6a7be6a7a06a7816a7,
        0x636a7456a7286a70a6a6ec6a6ce6a6b16a6936a6766a6596a63b6a61e6a6016a,
        0x5e46a5c76a5aa6a58e6a5716a5546a5386a51b6a4ff6a4e36a4c66a4aa6a48e6,
        0xa4726a4566a43b6a41f6a4036a3e76a3cc6a3b06a3956a37a6a35f6a3436a328,
        0x6a30d6a2f26a2d86a2bd6a2a26a2876a26d6a2526a2386a21e6a2036a1e96a1c,
        0xf6a1b56a19b6a1816a1676a14d6a1346a11a6a1016a0e76a0ce6a0b46a09b6a0,
        0x826a0696a0506a0376a01e6a00569fec69fd369fbb69fa269f8a69f7169f5969,
        0xf4169f2869f1069ef869ee069ec869eb069e9869e8169e6969e5169e3a69e226,
        0x9e0b69df469ddc69dc569dae69d9769d8069d6969d5269d3b69d2469d0e69cf7,
        0x69ce069cca69cb469c9d69c8769c7169c5b69c4469c2e69c1869c0369bed69bd,
        0x769bc169bac69b9669b8069b6b69b5669b4069b2b69b1669b0169aec69ad769a,
        0xc269aad69a9869a8369a6e69a5a69a4569a3169a1c69a08699f4699df699cb69,
        0x9b7699a36998f6997b69967699536993f6992c6991869904698f1698dd698ca6,
        0x98b7698a3698906987d6986a6985769844698316981e6980b697f9697e6697d3,
        0x697c1697ae6979c69789697776976569753697406972e6971c6970a696f8696e,
        0x7696d5696c3696b1696a06968e6967d6966b6965a69649696376962669615696,
        0x04695f3695e2695d1695c0695af6959f6958e6957d6956d6955c6954c6953b69,
        0x52b6951b6950b694fa694ea694da694ca694ba694ab6949b6948b6947b6946c6,
        0x945c6944d6943d6942e6941e6940f69400693f1693e1693d2693c3693b4693a5,
        0x6939769388693796936a6935c6934d6933f69330693226931369305692f7692e,
        0x9692db692cd692bf692b1692a36929569287692796926c6925e6925169243692,
        0x36692286921b6920e69200691f3691e6691d9691cc691bf691b2691a56919969,
        0x18c6917f69173691666915a6914d6914169134691286911c6911069104690f86,
        0x90ec690e0690d4690c8690bc690b1690a5690996908e69082690776906b69060,
        0x690556904a6903e69033690286901d690126900768ffd68ff268fe768fdc68fd,
        0x268fc768fbd68fb268fa868f9e68f9368f8968f7f68f7568f6b68f6168f5768f,
        0x4d68f4368f3968f3068f2668f1c68f1368f0968f0068ef668eed68ee468edb68,
        0xed168ec868ebf68eb668ead68ea468e9c68e9368e8a68e8168e7968e7068e686,
        0x8e5f68e5768e4f68e4668e3e68e3668e2e68e2668e1e68e1668e0e68e0668dfe,
        0x68df768def68de768de068dd868dd168dca68dc268dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7c68d7668d6f68d6868d6268d5b68d5568d4f68d,
        0x4868d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0d68d0768d0168,
        0xcfc68cf668cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8868c84,
        0x68c8068c7c68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4868c4568c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 191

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
        checkHeight grid (reachTick 131 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 191 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 191 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 191 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 191 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 191 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 191 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P191
