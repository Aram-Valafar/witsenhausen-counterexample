import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007aff17afc27af767af0c7ae857ade77ad2c7ac5d7ab777aa7e7a9737a85,
        0xb7a7347a6017a4c37a37e7a2327a0e179f8a79e3079cd479b7879a1a798bb797,
        0x5d79601794a67934d791f6790a178f5078e0278cb678b6f78a2a788e9787ac78,
        0x6717853b78409782d9781ae7808677f6277e4177d2477c0b77af4779e2778d27,
        0x77c6776bd775b8774b6773b6772ba771c1770cb76fd876ee776dfa76d0f76c27,
        0x76b4176a5e7697e768a0767c5766ec76615765417646f763a0762d2762077613,
        0xe7607775fb275eef75e2d75d6e75cb175bf675b3c75a84759cf7591a75868757,
        0xb7757087565a755ae755047545b753b47530e75269751c7751257508574fe674,
        0xf4974eac74e1274d7874ce074c4974bb374b1f74a8c749f974968748d87484a7,
        0x47bc74730746a47461a745907450874481743fa74375742f17426d741eb74169,
        0x740e97406973fea73f6c73eef73e7373df873d7d73d0473c8b73c1373b9c73b2,
        0x573aaf73a3a739c673953738e07386e737fd7378d7371d736ae7363f735d2735,
        0x65734f87348c73421733b77334d732e47327b73213731ac73145730df7307a73,
        0x01572fb072f4c72ee972e8772e2472dc372d6272d0172ca172c4272be372b847,
        0x2b2672ac972a6c72a0f729b372958728fd728a272848727ef727967273d726e5,
        0x7268d72636725df7258872532724dd7248872433723de7238a72337722e47229,
        0x17223f721ed7219b7214a720f9720a9720597200971fba71f6b71f1d71ece71e,
        0x8171e3371de671d9971d4d71d0171cb571c6a71c1f71bd471b8971b3f71af671,
        0xaac71a6371a1a719d27198a71942718fa718b37186c71825717df71799717537,
        0x170e716c9716847163f715fb715b77157371530714ed714aa7146771425713e2,
        0x713a17135f7131e712dd7129c7125b7121b711db7119b7115c7111c710dd7109,
        0xe710607102270fe370fa670f6870f2b70eee70eb170e7470e3770dfb70dbf70d,
        0x8370d4870d0d70cd270c9770c5c70c2170be770bad70b7370b3a70b0070ac770,
        0xa8e70a5570a1d709e5709ac709747093d70905708ce708977086070829707f27,
        0x07bc70786707507071a706e4706af70679706447060f705db705a6705727053e,
        0x7050a704d6704a27046f7043b70408703d5703a2703707033d7030b702d9702a,
        0x7702757024470212701e1701b07017f7014e7011d700ed700bc7008c7005c700,
        0x2c6fffd6ffcd6ff9e6ff6e6ff3f6ff106fee26feb36fe846fe566fe286fdfa6f,
        0xdcc6fd9e6fd716fd436fd166fce96fcbc6fc8f6fc626fc356fc096fbdc6fbb06,
        0xfb846fb586fb2c6fb016fad56faaa6fa7f6fa536fa286f9fe6f9d36f9a86f97e,
        0x6f9536f9296f8ff6f8d56f8ab6f8826f8586f82f6f8056f7dc6f7b36f78a6f76,
        0x16f7386f7106f6e76f6bf6f6976f66f6f6476f61f6f5f76f5cf6f5a86f5816f5,
        0x596f5326f50b6f4e46f4bd6f4976f4706f4496f4236f3fd6f3d76f3b16f38b6f,
        0x3656f33f6f31a6f2f46f2cf6f2a96f2846f25f6f23a6f2156f1f16f1cc6f1a76,
        0xf1836f15f6f13a6f1166f0f26f0ce6f0ab6f0876f0636f0406f01c6eff96efd6,
        0x6efb36ef906ef6d6ef4a6ef276ef056eee26eec06ee9e6ee7b6ee596ee376ee1,
        0x56edf36edd26edb06ed8f6ed6d6ed4c6ed2a6ed096ece86ecc76eca66ec866ec,
        0x656ec446ec246ec036ebe36ebc36eba26eb826eb626eb426eb236eb036eae36e,
        0xac46eaa46ea856ea666ea466ea276ea086e9e96e9ca6e9ac6e98d6e96e6e9506,
        0xe9316e9136e8f56e8d76e8b96e89b6e87d6e85f6e8416e8236e8066e7e86e7cb,
        0x6e7ad6e7906e7736e7566e7396e71c6e6ff6e6e26e6c56e6a96e68c6e6706e65,
        0x36e6376e61b6e5fe6e5e26e5c66e5aa6e58f6e5736e5576e53b6e5206e5046e4,
        0xe96e4ce6e4b26e4976e47c6e4616e4466e42b6e4106e3f66e3db6e3c06e3a66e,
        0x38b6e3716e3576e33d6e3226e3086e2ee6e2d46e2ba6e2a16e2876e26d6e2546,
        0xe23a6e2216e2076e1ee6e1d56e1bc6e1a36e18a6e1716e1586e13f6e1266e10d,
        0x6e0f56e0dc6e0c46e0ab6e0936e07b6e0636e04a6e0326e01a6e0026dfeb6dfd,
        0x36dfbb6dfa36df8c6df746df5d6df456df2e6df176df006dee86ded16deba6de,
        0xa36de8c6de766de5f6de486de326de1b6de056ddee6ddd86ddc16ddab6dd956d,
        0xd7f6dd696dd536dd3d6dd276dd116dcfb6dce66dcd06dcbb6dca56dc906dc7a6,
        0xdc656dc506dc3b6dc256dc106dbfb6dbe66dbd26dbbd6dba86db936db7f6db6a,
        0x6db566db416db2d6db186db046daf06dadc6dac86dab46daa06da8c6da786da6,
        0x46da506da3d6da296da156da026d9ee6d9db6d9c86d9b46d9a16d98e6d97b6d9,
        0x686d9556d9426d92f6d91c6d9096d8f76d8e46d8d16d8bf6d8ac6d89a6d8886d,
        0x8756d8636d8516d83f6d82d6d81b6d8096d7f76d7e56d7d36d7c16d7b06d79e6,
        0xd78c6d77b6d7696d7586d7476d7356d7246d7136d7026d6f16d6e06d6cf6d6be,
        0x6d6ad6d69c6d68b6d67b6d66a6d6596d6496d6386d6286d6186d6076d5f76d5e,
        0x76d5d76d5c76d5b76d5a76d5976d5876d5776d5676d5576d5486d5386d5286d5,
        0x196d50a6d4fa6d4eb6d4db6d4cc6d4bd6d4ae6d49f6d4906d4816d4726d4636d,
        0x4546d4456d4376d4286d4196d40b6d3fc6d3ee6d3df6d3d16d3c36d3b46d3a66,
        0xd3986d38a6d37c6d36e6d3606d3526d3446d3366d3296d31b6d30d6d3006d2f2,
        0x6d2e56d2d76d2ca6d2bd6d2af6d2a26d2956d2886d27b6d26e6d2616d2546d24,
        0x76d23a6d22d6d2216d2146d2076d1fb6d1ee6d1e26d1d66d1c96d1bd6d1b16d1,
        0xa46d1986d18c6d1806d1746d1686d15c6d1506d1456d1396d12d6d1226d1166d,
        0x10a6d0ff6d0f46d0e86d0dd6d0d16d0c66d0bb6d0b06d0a56d09a6d08f6d0846,
        0xd0796d06e6d0636d0596d04e6d0436d0396d02e6d0246d0196d00f6d0056cffa,
        0x6cff06cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa06cf966cf8c6cf836cf7,
        0x96cf706cf666cf5d6cf536cf4a6cf406cf376cf2e6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee66cedd6ced46cecc6cec36cebb6ceb26ceaa6cea16ce996c,
        0xe916ce886ce806ce786ce706ce686ce606ce586ce506ce486ce406ce386ce316,
        0xce296ce216ce1a6ce126ce0b6ce036cdfc6cdf56cdee6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdaf6cda86cda16cd9a6cd946cd8d6cd876cd806cd7,
        0xa6cd746cd6d6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd316cd,
        0x2c6cd266cd206cd1b6cd156cd106cd0b6cd056cd006ccfb6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd36ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff87afd97af9c7af407aec87ae367ad897acc47abe97aafa7a9f87a8e67a7c,
        0x67a6997a5617a41f7a2d67a1887a03479edb79d8079c2479ac7799687980a796,
        0xad79552793f8792a07914a78ff778ea778d5b78c1178acb78988788497870d78,
        0x5d5784a178370782427811977ff377ed077db177c9677b7e77a6a779597784b7,
        0x77417763a7753677435773377723d771457705076f5f76e7076d8376c9a76bb3,
        0x76acf769ed7690e768327675876680765ab764d876407763387626c761a2760d,
        0xa7601475f5075e8d75dcd75d0f75c5375b9875ae075a2975974758c17580f757,
        0x5f756b17560475559754af7540775360752bb7521875175750d47503574f9774,
        0xefa74e5f74dc574d2c74c9474bfe74b6974ad574a42749b17492074891748037,
        0x4776746ea7465f745d57454c744c47443d743b874333742af7422c741aa74129,
        0x740a97402973fab73f2e73eb173e3573dba73d4073cc773c4f73bd773b6073ae,
        0xa73a7573a007398c73919738a773836737c573755736e573676736087359b735,
        0x2e734c273457733ec7338273318732b073247731e07317973112730ac7304772,
        0xfe272f7e72f1b72eb872e5572df372d9272d3172cd172c7172c1272bb372b557,
        0x2af772a9a72a3e729e1729867292a728d0728757281c727c27276972711726b9,
        0x726617260a725b37255d72507724b27245d72408723b4723617230d722ba7226,
        0x872216721c47217372122720d1720817203171fe271f9271f4471ef571ea771e,
        0x5a71e0c71dc071d7371d2771cdb71c8f71c4471bf971baf71b6471b1a71ad171,
        0xa8871a3f719f6719ae719667191e718d77188f7184971802717bc71776717317,
        0x16eb716a6716617161d715d971595715517150e714cb714887144671403713c1,
        0x713807133e712fd712bc7127b7123b711fb711bb7117b7113c710fd710be7107,
        0xf710417100270fc470f8770f4970f0c70ecf70e9270e5670e1970ddd70da170d,
        0x6670d2a70cef70cb470c7970c3f70c0470bca70b9070b5770b1d70ae470aab70,
        0xa7270a3970a01709c8709907095970921708e9708b27087b708447080d707d77,
        0x07a17076b70735706ff706c9706947065f7062a705f5705c07058c7055870523,
        0x704f0704bc704887045570422703ef703bc703897035670324702f2702c07028,
        0xe7025c7022b701f9701c870197701667013670105700d5700a47007470044700,
        0x146ffe56ffb56ff866ff576ff286fef96feca6fe9c6fe6d6fe3f6fe116fde36f,
        0xdb56fd876fd5a6fd2c6fcff6fcd26fca56fc786fc4c6fc1f6fbf36fbc66fb9a6,
        0xfb6e6fb426fb176faeb6fac06fa946fa696fa3e6fa136f9e86f9be6f9936f969,
        0x6f93e6f9146f8ea6f8c06f8966f86d6f8436f81a6f7f16f7c76f79e6f7766f74,
        0xd6f7246f6fc6f6d36f6ab6f6836f65b6f6336f60b6f5e36f5bc6f5946f56d6f5,
        0x466f51f6f4f86f4d16f4aa6f4836f45d6f4366f4106f3ea6f3c46f39e6f3786f,
        0x3526f32c6f3076f2e16f2bc6f2976f2726f24d6f2286f2036f1de6f1ba6f1956,
        0xf1716f14d6f1286f1046f0e06f0bd6f0996f0756f0526f02e6f00b6efe86efc4,
        0x6efa16ef7e6ef5c6ef396ef166eef46eed16eeaf6ee8c6ee6a6ee486ee266ee0,
        0x46ede36edc16ed9f6ed7e6ed5c6ed3b6ed1a6ecf96ecd86ecb76ec966ec756ec,
        0x546ec346ec136ebf36ebd36ebb36eb926eb726eb526eb336eb136eaf36ead46e,
        0xab46ea956ea756ea566ea376ea186e9f96e9da6e9bb6e99c6e97e6e95f6e9416,
        0xe9226e9046e8e66e8c86e8aa6e88c6e86e6e8506e8326e8146e7f76e7d96e7bc,
        0x6e79f6e7816e7646e7476e72a6e70d6e6f06e6d46e6b76e69a6e67e6e6616e64,
        0x56e6296e60d6e5f06e5d46e5b86e59d6e5816e5656e5496e52e6e5126e4f76e4,
        0xdb6e4c06e4a56e48a6e46f6e4546e4396e41e6e4036e3e86e3ce6e3b36e3996e,
        0x37e6e3646e34a6e32f6e3156e2fb6e2e16e2c76e2ae6e2946e27a6e2606e2476,
        0xe22d6e2146e1fb6e1e16e1c86e1af6e1966e17d6e1646e14b6e1336e11a6e101,
        0x6e0e96e0d06e0b86e09f6e0876e06f6e0576e03e6e0266e00e6dff76dfdf6dfc,
        0x76dfaf6df986df806df696df516df3a6df226df0b6def46dedd6dec66deaf6de,
        0x986de816de6a6de546de3d6de266de106ddf96dde36ddcd6ddb66dda06dd8a6d,
        0xd746dd5e6dd486dd326dd1c6dd066dcf16dcdb6dcc56dcb06dc9a6dc856dc706,
        0xdc5a6dc456dc306dc1b6dc066dbf16dbdc6dbc76dbb26db9e6db896db746db60,
        0x6db4b6db376db236db0e6dafa6dae66dad26dabe6daaa6da966da826da6e6da5,
        0xa6da466da336da1f6da0c6d9f86d9e56d9d16d9be6d9ab6d9986d9846d9716d9,
        0x5e6d94b6d9386d9266d9136d9006d8ed6d8db6d8c86d8b66d8a36d8916d87f6d,
        0x86c6d85a6d8486d8366d8246d8126d8006d7ee6d7dc6d7ca6d7b96d7a76d7956,
        0xd7846d7726d7616d74f6d73e6d72d6d71c6d70a6d6f96d6e86d6d76d6c66d6b5,
        0x6d6a56d6946d6836d6726d6626d6516d6416d6306d6206d60f6d5ff6d5ef6d5d,
        0xf6d5cf6d5bf6d5af6d59f6d58f6d57f6d56f6d55f6d5506d5406d5306d5216d5,
        0x116d5026d4f26d4e36d4d46d4c56d4b56d4a66d4976d4886d4796d46a6d45b6d,
        0x44d6d43e6d42f6d4216d4126d4036d3f56d3e76d3d86d3ca6d3bc6d3ad6d39f6,
        0xd3916d3836d3756d3676d3596d34b6d33d6d3306d3226d3146d3076d2f96d2ec,
        0x6d2de6d2d16d2c36d2b66d2a96d29c6d28e6d2816d2746d2676d25a6d24d6d24,
        0x16d2346d2276d21a6d20e6d2016d1f56d1e86d1dc6d1cf6d1c36d1b76d1ab6d1,
        0x9e6d1926d1866d17a6d16e6d1626d1566d14b6d13f6d1336d1276d11c6d1106d,
        0x1056d0f96d0ee6d0e26d0d76d0cc6d0c16d0b56d0aa6d09f6d0946d0896d07e6,
        0xd0746d0696d05e6d0536d0496d03e6d0336d0296d01e6d0146d00a6cfff6cff5,
        0x6cfeb6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9b6cf916cf886cf7e6cf7,
        0x46cf6b6cf616cf586cf4e6cf456cf3c6cf336cf296cf206cf176cf0e6cf056ce,
        0xfc6cef36ceea6cee26ced96ced06cec76cebf6ceb66ceae6cea56ce9d6ce956c,
        0xe8c6ce846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3c6ce346ce2d6,
        0xce256ce1e6ce166ce0f6ce076ce006cdf86cdf16cdea6cde36cddc6cdd56cdcd,
        0x6cdc76cdc06cdb96cdb26cdab6cda46cd9e6cd976cd916cd8a6cd846cd7d6cd7,
        0x76cd716cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccb6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 204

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
        checkHeight grid (reachTick 147 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 204 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 204 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 204 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 204 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 204 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 204 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P204
