import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf479bcf79b9379b4079ad579a57799c37991c7986379799796be795d,
        0x7794e3793e3792d8791c5790aa78f8978e6178d3478c0478ad17899c78864787,
        0x2b785f2784b87837f782467810f77fd977ea477d7177c4177b11779e5778bb77,
        0x7937766f7754c7742d77310771f6770df76fca76eb876daa76c9e76b9576a8f7,
        0x698b7688b7678d7669276599764a3763b0762c0761d2760e675ffd75f1775e33,
        0x75d5175c7275b9575abb759e27590c758387576675696755c9754fd754347536,
        0xc752a6751e3751217506174fa374ee774e2c74d7374cbc74c0774b5374aa1749,
        0xf07494174894747e87473d74694745ed74547744a2743ff7435d742bd7421e74,
        0x180740e37404873fae73f1573e7e73de773d5273cbe73c2b73b9973b0973a797,
        0x39eb7395d738d173846737bb73732736aa736227359c73517734927340f7338c,
        0x7330b7328a7320a7318b7310d7308f7301372f9772f1c72ea272e2972db172d3,
        0x972cc272c4c72bd772b6272aee72a7b72a097299772926728b672846727d7727,
        0x69726fb7268e72622725b67254b724e0724767240d723a57233d722d57226e72,
        0x208721a27213d720d9720757201171fae71f4c71eea71e8971e2871dc871d687,
        0x1d0971caa71c4c71bee71b9171b3471ad871a7c71a21719c67196b71911718b8,
        0x7185f71806717ae71756716ff716a871652715fc715a671551714fc714a77145,
        0x371400713ad7135a71307712b57126471213711c27117171121710d171082710,
        0x3370fe470f9670f4870efa70ead70e6070e1370dc770d7b70d2f70ce470c9970,
        0xc4e70c0470bba70b7070b2770ade70a9570a4d70a05709bd709757092e708e77,
        0x08a07085a70814707ce7078970744706ff706ba7067670632705ee705aa70567,
        0x70524704e17049f7045d7041b703d9703987035670315702d570294702547021,
        0x4701d5701957015670117700d87009a7005c7001e6ffe06ffa26ff656ff286fe,
        0xeb6feae6fe726fe366fdfa6fdbe6fd826fd476fd0c6fcd16fc976fc5c6fc226f,
        0xbe86fbae6fb746fb3b6fb026fac96fa906fa576fa1f6f9e76f9af6f9776f93f6,
        0xf9086f8d16f89a6f8636f82c6f7f66f7bf6f7896f7536f71e6f6e86f6b36f67d,
        0x6f6486f6146f5df6f5aa6f5766f5426f50e6f4da6f4a76f4736f4406f40d6f3d,
        0xa6f3a76f3756f3426f3106f2de6f2ac6f27a6f2496f2176f1e66f1b56f1846f1,
        0x536f1226f0f26f0c26f0916f0616f0316f0026efd26efa36ef746ef446ef156e,
        0xee76eeb86ee896ee5b6ee2d6edff6edd16eda36ed756ed486ed1a6eced6ecc06,
        0xec936ec666ec3a6ec0d6ebe16ebb46eb886eb5c6eb306eb056ead96eaae6ea82,
        0x6ea576ea2c6ea016e9d66e9ab6e9816e9576e92c6e9026e8d86e8ae6e8846e85,
        0xb6e8316e8086e7de6e7b56e78c6e7636e73a6e7126e6e96e6c16e6986e6706e6,
        0x486e6206e5f86e5d06e5a96e5816e55a6e5326e50b6e4e46e4bd6e4966e4706e,
        0x4496e4236e3fc6e3d66e3b06e38a6e3646e33e6e3186e2f36e2cd6e2a86e2826,
        0xe25d6e2386e2136e1ee6e1c96e1a56e1806e15c6e1376e1136e0ef6e0cb6e0a7,
        0x6e0836e05f6e03c6e0186dff56dfd16dfae6df8b6df686df456df226deff6ded,
        0xd6deba6de986de756de536de316de0f6dded6ddcb6dda96dd886dd666dd446dd,
        0x236dd026dce06dcbf6dc9e6dc7d6dc5c6dc3c6dc1b6dbfa6dbda6dbb96db996d,
        0xb796db596db396db196daf96dad96dab96da9a6da7a6da5b6da3b6da1c6d9fd6,
        0xd9de6d9bf6d9a06d9816d9626d9446d9256d9076d8e86d8ca6d8ac6d88d6d86f,
        0x6d8516d8336d8166d7f86d7da6d7bc6d79f6d7826d7646d7476d72a6d70d6d6f,
        0x06d6d36d6b66d6996d67c6d6606d6436d6276d60a6d5ee6d5d26d5b56d5996d5,
        0x7d6d5616d5456d52a6d50e6d4f26d4d76d4bb6d4a06d4856d4696d44e6d4336d,
        0x4186d3fd6d3e26d3c76d3ad6d3926d3776d35d6d3426d3286d30e6d2f36d2d96,
        0xd2bf6d2a56d28b6d2716d2586d23e6d2246d20b6d1f16d1d86d1be6d1a56d18c,
        0x6d1726d1596d1406d1276d10f6d0f66d0dd6d0c46d0ac6d0936d07b6d0626d04,
        0xa6d0326d0196d0016cfe96cfd16cfb96cfa16cf8a6cf726cf5a6cf436cf2b6cf,
        0x146cefc6cee56cece6ceb66ce9f6ce886ce716ce5a6ce436ce2c6ce166cdff6c,
        0xde86cdd26cdbb6cda56cd8f6cd786cd626cd4c6cd366cd206cd0a6ccf46ccde6,
        0xccc86ccb26cc9d6cc876cc726cc5c6cc476cc316cc1c6cc076cbf26cbdc6cbc7,
        0x6cbb26cb9d6cb896cb746cb5f6cb4a6cb366cb216cb0d6caf86cae46cad06cab,
        0xb6caa76ca936ca7f6ca6b6ca576ca436ca2f6ca1b6ca086c9f46c9e06c9cd6c9,
        0xb96c9a66c9926c97f6c96c6c9596c9466c9326c91f6c90c6c8fa6c8e76c8d46c,
        0x8c16c8af6c89c6c8896c8776c8646c8526c8406c82d6c81b6c8096c7f76c7e56,
        0xc7d36c7c16c7af6c79d6c78b6c77a6c7686c7576c7456c7346c7226c7116c6ff,
        0x6c6ee6c6dd6c6cc6c6bb6c6aa6c6996c6886c6776c6666c6556c6456c6346c62,
        0x36c6136c6026c5f26c5e26c5d16c5c16c5b16c5a16c5916c5806c5706c5616c5,
        0x516c5416c5316c5216c5126c5026c4f36c4e36c4d46c4c46c4b56c4a66c4966c,
        0x4876c4786c4696c45a6c44b6c43c6c42d6c41e6c4106c4016c3f26c3e46c3d56,
        0xc3c76c3b86c3aa6c39c6c38d6c37f6c3716c3636c3556c3476c3396c32b6c31d,
        0x6c30f6c3016c2f46c2e66c2d86c2cb6c2bd6c2b06c2a36c2956c2886c27b6c26,
        0xe6c2616c2536c2466c23a6c22d6c2206c2136c2066c1f96c1ed6c1e06c1d46c1,
        0xc76c1bb6c1ae6c1a26c1966c18a6c17d6c1716c1656c1596c14d6c1416c1356c,
        0x12a6c11e6c1126c1066c0fb6c0ef6c0e46c0d86c0cd6c0c16c0b66c0ab6c0a06,
        0xc0956c0896c07e6c0736c0696c05e6c0536c0486c03d6c0336c0286c01d6c013,
        0x6c0086bffe6bff46bfe96bfdf6bfd56bfcb6bfc06bfb66bfac6bfa26bf996bf8,
        0xf6bf856bf7b6bf716bf686bf5e6bf556bf4b6bf426bf386bf2f6bf266bf1c6bf,
        0x136bf0a6bf016bef86beef6bee66bedd6bed46becb6bec36beba6beb16bea96b,
        0xea06be986be906be876be7f6be776be6e6be666be5e6be566be4e6be466be3e6,
        0xbe366be2f6be276be1f6be176be106be086be016bdf96bdf26bdeb6bde36bddc,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda46bd9e6bd976bd906bd8a6bd8,
        0x36bd7d6bd766bd706bd6a6bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd276bd226bd1c6bd176bd116bd0c6bd066bd016bcfb6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc46bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfa79be279bb179b6979b0a79a9679a0d7996f798bf797fd7972b7964a7955,
        0xc794627935c7924d791367901878ef478dc978c9b78b6978a35788fe787c6786,
        0x8d785547841a782e1781a97807277f3d77e0977cd877ba877a7a7794f7782677,
        0x700775dc774bb7739d77282771697705376f4076e3076d2376c1976b1176a0c7,
        0x690a7680b7670e766147651d7642976337762487615b7607175f8975ea475dc1,
        0x75ce175c0375b2775a4e75976758a1757ce756fe7562f7556375498753cf7530,
        0x97524475181750c17500174f4474e8974dcf74d1774c6174bac74af974a48749,
        0x98748ea7483d74792746e9746407459a744f474451743ae7430d7426d741cf74,
        0x1317409573ffb73f6173ec973e3273d9c73d0873c7473be273b5173ac173a327,
        0x39a4739177388b7380073776736ee73666735df73559734d473450733cd7334b,
        0x732ca7324a731ca7314c730ce7305172fd572f5a72edf72e6672ded72d7572cf,
        0xd72c8772c1172b9c72b2872ab472a42729d07295e728ee7287e7280e727a0727,
        0x32726c472658725ec7258072515724ab72442723d97237072309722a27223b72,
        0x1d5721707210b720a77204371fe071f7d71f1b71eb971e5871df871d9871d387,
        0x1cd971c7b71c1d71bbf71b6271b0671aaa71a4e719f3719987193e718e47188b,
        0x71832717da717827172a716d37167d71626715d17157b71526714d27147d7142,
        0xa713d67138371331712de7128d7123b711ea7119971149710f9710a97105a710,
        0x0b70fbd70f6f70f2170ed370e8670e3970ded70da170d5570d0970cbe70c7470,
        0xc2970bdf70b9570b4c70b0270ab970a7170a29709e170999709527090b708c47,
        0x087d70837707f1707ac7076670721706dc706987065470610705cc7058970545,
        0x70503704c07047e7043c703fa703b87037770336702f5702b57027470234701f,
        0x4701b57017670136700f8700b97007b7003d6ffff6ffc16ff846ff466ff096fe,
        0xcd6fe906fe546fe186fddc6fda06fd656fd2a6fcef6fcb46fc796fc3f6fc056f,
        0xbcb6fb916fb586fb1e6fae56faac6fa746fa3b6fa036f9cb6f9936f95b6f9236,
        0xf8ec6f8b56f87e6f8476f8116f7da6f7a46f76e6f7386f7036f6cd6f6986f663,
        0x6f62e6f5f96f5c56f5906f55c6f5286f4f46f4c06f48d6f45a6f4266f3f36f3c,
        0x16f38e6f35b6f3296f2f76f2c56f2936f2616f2306f1ff6f1cd6f19c6f16b6f1,
        0x3b6f10a6f0da6f0a96f0796f0496f01a6efea6efba6ef8b6ef5c6ef2d6eefe6e,
        0xecf6eea16ee726ee446ee166ede86edba6ed8c6ed5f6ed316ed046ecd76ecaa6,
        0xec7d6ec506ec236ebf76ebca6eb9e6eb726eb466eb1a6eaef6eac36ea986ea6d,
        0x6ea416ea166e9ec6e9c16e9966e96c6e9416e9176e8ed6e8c36e8996e86f6e84,
        0x66e81c6e7f36e7ca6e7a16e7786e74f6e7266e6fd6e6d56e6ac6e6846e65c6e6,
        0x346e60c6e5e46e5bc6e5956e56d6e5466e51f6e4f86e4d16e4aa6e4836e45c6e,
        0x4366e40f6e3e96e3c36e39d6e3776e3516e32b6e3056e2e06e2ba6e2956e2706,
        0xe24b6e2266e2016e1dc6e1b76e1926e16e6e14a6e1256e1016e0dd6e0b96e095,
        0x6e0716e04e6e02a6e0066dfe36dfc06df9d6df796df566df346df116deee6dec,
        0xb6dea96de876de646de426de206ddfe6dddc6ddba6dd986dd776dd556dd346dd,
        0x126dcf16dcd06dcaf6dc8e6dc6d6dc4c6dc2b6dc0b6dbea6dbca6dba96db896d,
        0xb696db496db296db096dae96dac96daaa6da8a6da6a6da4b6da2c6da0d6d9ed6,
        0xd9ce6d9af6d9916d9726d9536d9346d9166d8f76d8d96d8bb6d89c6d87e6d860,
        0x6d8426d8246d8076d7e96d7cb6d7ae6d7906d7736d7566d7386d71b6d6fe6d6e,
        0x16d6c46d6a76d68b6d66e6d6516d6356d6186d5fc6d5e06d5c36d5a76d58b6d5,
        0x6f6d5536d5386d51c6d5006d4e56d4c96d4ae6d4926d4776d45c6d4416d4256d,
        0x40a6d3f06d3d56d3ba6d39f6d3856d36a6d3506d3356d31b6d3016d2e66d2cc6,
        0xd2b26d2986d27e6d2646d24b6d2316d2176d1fe6d1e46d1cb6d1b26d1986d17f,
        0x6d1666d14d6d1346d11b6d1026d0e96d0d16d0b86d09f6d0876d06e6d0566d03,
        0xe6d0266d00d6cff56cfdd6cfc56cfad6cf956cf7e6cf666cf4e6cf376cf1f6cf,
        0x086cef16ced96cec26ceab6ce946ce7d6ce666ce4f6ce386ce216ce0a6cdf46c,
        0xddd6cdc76cdb06cd9a6cd836cd6d6cd576cd416cd2b6cd156ccff6cce96ccd36,
        0xccbd6cca86cc926cc7c6cc676cc516cc3c6cc276cc116cbfc6cbe76cbd26cbbd,
        0x6cba86cb936cb7e6cb696cb556cb406cb2b6cb176cb026caee6cada6cac56cab,
        0x16ca9d6ca896ca756ca616ca4d6ca396ca256ca116c9fe6c9ea6c9d76c9c36c9,
        0xb06c99c6c9896c9766c9626c94f6c93c6c9296c9166c9036c8f06c8dd6c8cb6c,
        0x8b86c8a56c8936c8806c86e6c85b6c8496c8376c8246c8126c8006c7ee6c7dc6,
        0xc7ca6c7b86c7a66c7946c7836c7716c75f6c74e6c73c6c72b6c7196c7086c6f7,
        0x6c6e66c6d46c6c36c6b26c6a16c6906c67f6c66f6c65e6c64d6c63c6c62c6c61,
        0xb6c60b6c5fa6c5ea6c5d96c5c96c5b96c5a96c5996c5896c5786c5696c5596c5,
        0x496c5396c5296c51a6c50a6c4fa6c4eb6c4db6c4cc6c4bd6c4ad6c49e6c48f6c,
        0x4806c4706c4616c4526c4436c4356c4266c4176c4086c3fa6c3eb6c3dc6c3ce6,
        0xc3bf6c3b16c3a36c3946c3866c3786c36a6c35c6c34e6c3406c3326c3246c316,
        0x6c3086c2fb6c2ed6c2df6c2d26c2c46c2b76c2a96c29c6c28f6c2816c2746c26,
        0x76c25a6c24d6c2406c2336c2266c2196c20d6c2006c1f36c1e76c1da6c1cd6c1,
        0xc16c1b56c1a86c19c6c1906c1836c1776c16b6c15f6c1536c1476c13b6c12f6c,
        0x1246c1186c10c6c1016c0f56c0e96c0de6c0d36c0c76c0bc6c0b16c0a56c09a6,
        0xc08f6c0846c0796c06e6c0636c0586c04d6c0436c0386c02d6c0236c0186c00e,
        0x6c0036bff96bfee6bfe46bfda6bfd06bfc66bfbb6bfb16bfa76bf9d6bf946bf8,
        0xa6bf806bf766bf6d6bf636bf596bf506bf466bf3d6bf346bf2a6bf216bf186bf,
        0x0f6bf056befc6bef36beea6bee26bed96bed06bec76bebe6beb66bead6bea56b,
        0xe9c6be946be8b6be836be7b6be726be6a6be626be5a6be526be4a6be426be3a6,
        0xbe326be2b6be236be1b6be146be0c6be056bdfd6bdf66bdee6bde76bde06bdd9,
        0x6bdd26bdca6bdc36bdbc6bdb56bdaf6bda86bda16bd9a6bd946bd8d6bd866bd8,
        0x06bd796bd736bd6d6bd666bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd256bd1f6bd196bd146bd0e6bd096bd036bcfe6bcf96bcf46bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccc6bcc76bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 199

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
        checkHeight grid (reachTick 143 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 199 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 199 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 199 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 199 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 199 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 199 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P199
