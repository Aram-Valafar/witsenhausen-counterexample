import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfda7bf687beaf7bdb27bc797bb107b9737b7b57b5d77b3e07b1d77afc,
        0x37ada67ab847a95e7a73c7a51c7a3037a0ee79edf79cd879adb798e6796f8795,
        0x147933a7916778f9e78ddd78c2578a76788d0787317859b7840b782837810477,
        0xf8a77e1877cac77b47779e8778907773d775f0774a9773677722b770f376fc07,
        0x6e9376d6a76c4676b2676a0a768f3767df766d0765c4764bd763b9762b8761bb,
        0x760c175fcb75ed875de875cfb75c1175b2a75a457596475885757a9756d0755f,
        0x9755247545275382752b5751ea751217505a74f9574ed374e1274d5474c9774b,
        0xdd74b2474a6d749b87490474853747a3746f5746487459d744f47444c743a674,
        0x3017425d741bc7411b7407c73fde73f4273ea773e0d73d7573cde73c4873bb37,
        0x3b2073a8d739fc7396c738de73850737c373738736ad736247359b735147348d,
        0x7340873384733007327e731fc7317b730fc7307d72fff72f8272f0672e8a72e1,
        0x072d9672d1d72ca572c2e72bb772b4172acc72a58729e572972729007288f728,
        0x1e727ae7273f726d172663725f6725897251d724b272448723de723747230c72,
        0x2a47223c721d57216f72109720a47204071fdc71f7871f1671eb371e5271df07,
        0x1d9071d2f71cd071c7171c1271bb471b5671af971a9d71a40719e57198a7192f,
        0x718d57187b71821717c97177071718716c17166971613715bc7156771511714b,
        0xc7146871414713c07136c71319712c77127571223711d17118071130710df710,
        0x907104070ff170fa270f5470f0570eb870e6a70e1d70dd170d8470d3870cec70,
        0xca170c5670c0b70bc170b7770b2d70ae470a9b70a5270a09709c170979709327,
        0x08eb708a47085d70817707d17078b7074570700706bb7067770632705ee705aa,
        0x7056770524704e17049e7045b70419703d7703967035470313702d2702927025,
        0x170211701d1701917015270113700d47009570057700196ffdb6ff9d6ff5f6ff,
        0x226fee56fea86fe6c6fe2f6fdf36fdb76fd7c6fd406fd056fcca6fc8f6fc546f,
        0xc1a6fbe06fba66fb6c6fb336faf96fac06fa876fa4e6fa166f9dd6f9a56f96d6,
        0xf9366f8fe6f8c76f8906f8596f8226f7eb6f7b56f77f6f7496f7136f6dd6f6a8,
        0x6f6726f63d6f6086f5d46f59f6f56b6f5366f5026f4ce6f49b6f4676f4346f40,
        0x16f3ce6f39b6f3686f3366f3036f2d16f29f6f26d6f23c6f20a6f1d96f1a86f1,
        0x776f1466f1156f0e46f0b46f0846f0546f0246eff46efc46ef956ef666ef366e,
        0xf076eed86eeaa6ee7b6ee4d6ee1e6edf06edc26ed946ed676ed396ed0c6ecde6,
        0xecb16ec846ec576ec2b6ebfe6ebd26eba56eb796eb4d6eb216eaf56eaca6ea9e,
        0x6ea736ea486ea1d6e9f26e9c76e99c6e9716e9476e91d6e8f26e8c86e89e6e87,
        0x46e84b6e8216e7f86e7ce6e7a56e77c6e7536e72a6e7026e6d96e6b06e6886e6,
        0x606e6386e6106e5e86e5c06e5986e5716e5496e5226e4fb6e4d46e4ad6e4866e,
        0x45f6e4396e4126e3ec6e3c56e39f6e3796e3536e32d6e3086e2e26e2bc6e2976,
        0xe2726e24d6e2276e2026e1de6e1b96e1946e1706e14b6e1276e1026e0de6e0ba,
        0x6e0966e0726e04f6e02b6e0076dfe46dfc16df9d6df7a6df576df346df116dee,
        0xf6decc6dea96de876de656de426de206ddfe6dddc6ddba6dd986dd776dd556dd,
        0x346dd126dcf16dcd06dcae6dc8d6dc6c6dc4c6dc2b6dc0a6dbea6dbc96dba96d,
        0xb886db686db486db286db086dae86dac86daa96da896da696da4a6da2b6da0b6,
        0xd9ec6d9cd6d9ae6d98f6d9706d9526d9336d9146d8f66d8d76d8b96d89b6d87d,
        0x6d85f6d8416d8236d8056d7e76d7c96d7ac6d78e6d7716d7546d7366d7196d6f,
        0xc6d6df6d6c26d6a56d6886d66c6d64f6d6326d6166d5fa6d5dd6d5c16d5a56d5,
        0x896d56d6d5516d5356d5196d4fe6d4e26d4c66d4ab6d48f6d4746d4596d43e6d,
        0x4236d4086d3ed6d3d26d3b76d39c6d3826d3676d34d6d3326d3186d2fd6d2e36,
        0xd2c96d2af6d2956d27b6d2616d2476d22e6d2146d1fa6d1e16d1c86d1ae6d195,
        0x6d17c6d1636d1496d1306d1186d0ff6d0e66d0cd6d0b46d09c6d0836d06b6d05,
        0x26d03a6d0226d00a6cff26cfda6cfc26cfaa6cf926cf7a6cf626cf4b6cf336cf,
        0x1c6cf046ceed6ced56cebe6cea76ce906ce796ce626ce4b6ce346ce1d6ce066c,
        0xdf06cdd96cdc36cdac6cd966cd7f6cd696cd536cd3d6cd276cd116ccfb6cce56,
        0xcccf6ccb96cca36cc8e6cc786cc636cc4d6cc386cc226cc0d6cbf86cbe36cbce,
        0x6cbb96cba46cb8f6cb7a6cb656cb506cb3c6cb276cb136cafe6caea6cad56cac,
        0x16caad6ca996ca856ca706ca5c6ca496ca356ca216ca0d6c9f96c9e66c9d26c9,
        0xbf6c9ab6c9986c9846c9716c95e6c94b6c9386c9256c9126c8ff6c8ec6c8d96c,
        0x8c66c8b36c8a16c88e6c87c6c8696c8576c8446c8326c8206c80e6c7fb6c7e96,
        0xc7d76c7c56c7b46c7a26c7906c77e6c76c6c75b6c7496c7386c7266c7156c704,
        0x6c6f26c6e16c6d06c6bf6c6ae6c69d6c68c6c67b6c66a6c6596c6486c6386c62,
        0x76c6176c6066c5f66c5e56c5d56c5c56c5b46c5a46c5946c5846c5746c5646c5,
        0x546c5446c5346c5256c5156c5056c4f66c4e66c4d76c4c76c4b86c4a96c4996c,
        0x48a6c47b6c46c6c45d6c44e6c43f6c4306c4216c4136c4046c3f56c3e76c3d86,
        0xc3c96c3bb6c3ad6c39e6c3906c3826c3746c3656c3576c3496c33b6c32d6c320,
        0x6c3126c3046c2f66c2e96c2db6c2cd6c2c06c2b26c2a56c2986c28a6c27d6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2156c2086c1fc6c1ef6c1e26c1d66c1,
        0xc96c1bd6c1b06c1a46c1986c18b6c17f6c1736c1676c15b6c14f6c1436c1376c,
        0x12b6c1206c1146c1086c0fd6c0f16c0e56c0da6c0cf6c0c36c0b86c0ad6c0a16,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c0496c03f6c0346c0296c01f6c014,
        0x6c00a6bfff6bff56bfeb6bfe06bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7c6bf736bf696bf5f6bf566bf4c6bf436bf396bf306bf276bf1d6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becc6bec46bebb6beb26beaa6b,
        0xea16be996be906be886be806be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdcf6bdc86bdc06bdba6bdb36bdac6bda56bd9e6bd976bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bfed7bfa17bf0b7be307bd147bbc37ba3f7b8917b6c27b4d87b2d77b0c97aeb,
        0x07ac907aa6c7a8497a6287a40b7a1f479fe279dd779bd6799dd797eb79603794,
        0x237924d7908078ebb78cfe78b4b789a1787fe78663784d078345781c17804577,
        0xecf77d6077bf877a967793b777e5776957754b77407772c87718e7705976f287,
        0x6dfd76cd776bb576a977697d768687675676649765407643a76337762397613d,
        0x7604575f5075e5f75d7075c8575b9c75ab7759d4758f4758167573c756637558,
        0xe754ba753ea7531b7524f75185750bd74ff774f3474e7274db374cf574c3a74b,
        0x8074ac874a127495e748ab747fa7474b7469e745f2745487449f743f87435374,
        0x2af7420c7416b740cb7402d73f9073ef473e5a73dc173d2973c9373bfd73b697,
        0x3ad673a45739b47392573896738097377d736f273668735df73557734d07344a,
        0x733c673342732bf7323d731bc7313b730bc7303e72fc072f4372ec872e4d72dd,
        0x372d5972ce172c6972bf272b7c72b0772a9272a1e729ab72939728c772856727,
        0xe672777727087269a7262c725bf72553724e87247d72413723a972340722d872,
        0x27072209721a27213c720d7720727200e71faa71f4771ee471e8271e2171dc07,
        0x1d5f71d0071ca071c4171be371b8571b2871acb71a6e71a12719b77195c71902,
        0x718a87184e717f57179c71744716ec716957163e715e8715917153c714e77149,
        0x27143d713ea7139671343712f07129e7124c711fa711a97115871107710b7710,
        0x687101870fc970f7b70f2c70ede70e9170e4470df770daa70d5e70d1270cc770,
        0xc7c70c3170be670b9c70b5270b0870abf70a7670a2e709e57099d709567090e7,
        0x08c7708807083a707f4707ae7076870723706de706997065470610705cc70589,
        0x7054570502704bf7047d7043a703f8703b67037570334702f3702b2702717023,
        0x1701f1701b17017270132700f3700b570076700386fffa6ffbc6ff7e6ff416ff,
        0x046fec76fe8a6fe4e6fe116fdd56fd996fd5e6fd226fce76fcac6fc726fc376f,
        0xbfd6fbc36fb896fb4f6fb166fadd6faa46fa6b6fa326f9fa6f9c16f9896f9516,
        0xf91a6f8e26f8ab6f8746f83d6f8066f7d06f79a6f7646f72e6f6f86f6c26f68d,
        0x6f6586f6236f5ee6f5b96f5856f5506f51c6f4e86f4b56f4816f44e6f41a6f3e,
        0x76f3b46f3826f34f6f31d6f2ea6f2b86f2866f2556f2236f1f16f1c06f18f6f1,
        0x5e6f12d6f0fd6f0cc6f09c6f06c6f03c6f00c6efdc6efad6ef7d6ef4e6ef1f6e,
        0xef06eec16ee926ee646ee366ee076edd96edab6ed7e6ed506ed226ecf56ecc86,
        0xec9b6ec6e6ec416ec146ebe86ebbb6eb8f6eb636eb376eb0b6eae06eab46ea89,
        0x6ea5d6ea326ea076e9dc6e9b16e9876e95c6e9326e9076e8dd6e8b36e8896e86,
        0x06e8366e80c6e7e36e7ba6e7916e7686e73f6e7166e6ed6e6c56e69c6e6746e6,
        0x4c6e6246e5fc6e5d46e5ac6e5856e55d6e5366e50f6e4e76e4c06e4996e4736e,
        0x44c6e4256e3ff6e3d96e3b26e38c6e3666e3406e31a6e2f56e2cf6e2aa6e2846,
        0xe25f6e23a6e2156e1f06e1cb6e1a66e1826e15d6e1396e1156e0f06e0cc6e0a8,
        0x6e0846e0606e03d6e0196dff66dfd26dfaf6df8c6df696df466df236df006ded,
        0xd6debb6de986de766de536de316de0f6dded6ddcb6dda96dd886dd666dd446dd,
        0x236dd016dce06dcbf6dc9e6dc7d6dc5c6dc3b6dc1a6dbfa6dbd96dbb96db986d,
        0xb786db586db386db186daf86dad86dab86da996da796da5a6da3a6da1b6d9fc6,
        0xd9dd6d9be6d99f6d9806d9616d9426d9246d9056d8e76d8c86d8aa6d88c6d86e,
        0x6d8506d8326d8146d7f66d7d86d7bb6d79d6d7806d7626d7456d7286d70b6d6e,
        0xd6d6d06d6b46d6976d67a6d65d6d6416d6246d6086d5eb6d5cf6d5b36d5976d5,
        0x7b6d55f6d5436d5276d50b6d4f06d4d46d4b96d49d6d4826d4676d44b6d4306d,
        0x4156d3fa6d3df6d3c46d3aa6d38f6d3746d35a6d33f6d3256d30b6d2f06d2d66,
        0xd2bc6d2a26d2886d26e6d2546d23b6d2216d2076d1ee6d1d46d1bb6d1a26d188,
        0x6d16f6d1566d13d6d1246d10b6d0f26d0d96d0c16d0a86d0906d0776d05f6d04,
        0x66d02e6d0166cffe6cfe66cfce6cfb66cf9e6cf866cf6e6cf566cf3f6cf276cf,
        0x106cef86cee16ceca6ceb36ce9b6ce846ce6d6ce566ce3f6ce296ce126cdfb6c,
        0xde46cdce6cdb76cda16cd8b6cd746cd5e6cd486cd326cd1c6cd066ccf06ccda6,
        0xccc46ccae6cc996cc836cc6d6cc586cc426cc2d6cc186cc036cbed6cbd86cbc3,
        0x6cbae6cb996cb846cb706cb5b6cb466cb316cb1d6cb086caf46cae06cacb6cab,
        0x76caa36ca8f6ca7b6ca666ca536ca3f6ca2b6ca176ca036c9f06c9dc6c9c86c9,
        0xb56c9a16c98e6c97b6c9676c9546c9416c92e6c91b6c9086c8f56c8e26c8cf6c,
        0x8bd6c8aa6c8976c8856c8726c8606c84e6c83b6c8296c8176c8056c7f26c7e06,
        0xc7ce6c7bc6c7ab6c7996c7876c7756c7646c7526c7416c72f6c71e6c70c6c6fb,
        0x6c6ea6c6d86c6c76c6b66c6a56c6946c6836c6726c6626c6516c6406c62f6c61,
        0xf6c60e6c5fe6c5ed6c5dd6c5cd6c5bc6c5ac6c59c6c58c6c57c6c56c6c55c6c5,
        0x4c6c53c6c52d6c51d6c50d6c4fe6c4ee6c4df6c4cf6c4c06c4b06c4a16c4926c,
        0x4836c4746c4646c4556c4466c4386c4296c41a6c40b6c3fc6c3ee6c3df6c3d16,
        0xc3c26c3b46c3a56c3976c3896c37b6c36c6c35e6c3506c3426c3346c3266c319,
        0x6c30b6c2fd6c2ef6c2e26c2d46c2c76c2b96c2ac6c29e6c2916c2846c2776c26,
        0x96c25c6c24f6c2426c2356c2286c21c6c20f6c2026c1f56c1e96c1dc6c1d06c1,
        0xc36c1b76c1aa6c19e6c1926c1856c1796c16d6c1616c1556c1496c13d6c1316c,
        0x1256c11a6c10e6c1026c0f76c0eb6c0e06c0d46c0c96c0bd6c0b26c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c0396c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe56bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf776bf6e6bf646bf5b6bf516bf476bf3e6bf356bf2b6bf226bf196bf,
        0x106bf076befd6bef46beeb6bee36beda6bed16bec86bebf6beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf66bdef6bde86bde16bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x06bd7a6bd746bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce46bcdf6bcda6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 208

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
        checkHeight grid (reachTick 143 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 208 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 208 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 208 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 208 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 208 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 208 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P208
