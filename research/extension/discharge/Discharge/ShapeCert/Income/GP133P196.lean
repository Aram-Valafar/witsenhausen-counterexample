import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078feb78fac78f4378eb378dfe78d2878c2f78b1c789ed788a87874e785e,
        0x47846c782e77815877fc377e2777c8977ae877944777a1776007745f772c0771,
        0x2576f8d76df976c6876adc76954767d176653764d976366761f57608b75f2675,
        0xdc575c6975b12759c0758727572a755e5754a57536a752337510074fd174ea67,
        0x4d8074c5d74b3f74a247490d747f9746e9745dc744d3743cd742ca741cb740cf,
        0x73fd573edf73deb73cfb73c0d73b2273a3a739547387173790736b2735d6734f,
        0xd73426733517327f731ae730e07301472f4a72e8272dbc72cf872c3672b7672a,
        0xb7729fb7294072887727cf7271a72666725b37250372454723a6722fa7224f72,
        0x1a6720fe7205871fb371f1071e6e71dcd71d2d71c8f71bf271b5771abc71a237,
        0x198b718f47185e717ca71736716a47161371583714f471466713d97134d712c2,
        0x71238711af71127710a07101a70f9470f1070e8d70e0a70d8870d0870c8870c0,
        0x970b8b70b0d70a9170a157099a70920708a67082d707b67073e706c870652705,
        0xdd70569704f570483704107039f7032e702be7024e701e070171701047009770,
        0x02b6ffbf6ff546fee96fe7f6fe166fdad6fd456fcdd6fc766fc106fbaa6fb456,
        0xfae06fa7c6fa186f9b56f9526f8f06f88e6f82d6f7cc6f76c6f70c6f6ad6f64e,
        0x6f5f06f5926f5356f4d86f47c6f4206f3c56f36a6f30f6f2b56f25b6f2026f1a,
        0x96f1516f0f96f0a16f04a6eff36ef9d6ef476eef16ee9c6ee476edf36ed9f6ed,
        0x4b6ecf86eca56ec536ec016ebaf6eb5d6eb0c6eabc6ea6b6ea1b6e9cc6e97d6e,
        0x92e6e8df6e8916e8436e7f56e7a86e75b6e70f6e6c26e6766e62b6e5df6e5946,
        0xe54a6e4ff6e4b56e46b6e4226e3d96e3906e3476e2ff6e2b76e26f6e2286e1e1,
        0x6e19a6e1536e10d6e0c76e0816e03c6dff76dfb26df6d6df296dee56dea16de5,
        0xd6de1a6ddd76dd946dd516dd0f6dccd6dc8b6dc496dc086dbc76db866db456db,
        0x056dac56da856da456da066d9c76d9886d9496d90b6d8cc6d88e6d8506d8136d,
        0x7d56d7986d75b6d71f6d6e26d6a66d66a6d62e6d5f26d5b76d57b6d5406d5056,
        0xd4cb6d4906d4566d41c6d3e26d3a96d36f6d3366d2fd6d2c46d28b6d2536d21b,
        0x6d1e26d1ab6d1736d13b6d1046d0cd6d0966d05f6d0286cff26cfbc6cf866cf5,
        0x06cf1a6cee56ceaf6ce7a6ce456ce106cddb6cda76cd736cd3e6cd0a6ccd76cc,
        0xa36cc6f6cc3c6cc096cbd66cba36cb706cb3e6cb0b6cad96caa76ca756ca446c,
        0xa126c9e16c9af6c97e6c94d6c91c6c8ec6c8bb6c88b6c85b6c82b6c7fb6c7cb6,
        0xc79b6c76c6c73d6c70d6c6de6c6af6c6816c6526c6246c5f56c5c76c5996c56b,
        0x6c53d6c5106c4e26c4b56c4886c45b6c42e6c4016c3d46c3a86c37b6c34f6c32,
        0x36c2f76c2cb6c29f6c2736c2486c21d6c1f16c1c66c19b6c1706c1466c11b6c0,
        0xf06c0c66c09c6c0726c0486c01e6bff46bfca6bfa16bf776bf4e6bf256befc6b,
        0xed36beaa6be826be596be306be086bde06bdb86bd906bd686bd406bd186bcf16,
        0xbcc96bca26bc7b6bc546bc2d6bc066bbdf6bbb96bb926bb6c6bb456bb1f6baf9,
        0x6bad36baad6ba876ba616ba3c6ba166b9f16b9cc6b9a76b9816b95d6b9386b91,
        0x36b8ee6b8ca6b8a56b8816b85d6b8386b8146b7f06b7cd6b7a96b7856b7626b7,
        0x3e6b71b6b6f86b6d46b6b16b68e6b66c6b6496b6266b6046b5e16b5bf6b59c6b,
        0x57a6b5586b5366b5146b4f26b4d16b4af6b48d6b46c6b44a6b4296b4086b3e76,
        0xb3c66b3a56b3846b3636b3436b3226b3026b2e16b2c16b2a16b2816b2616b241,
        0x6b2216b2016b1e16b1c26b1a26b1836b1646b1446b1256b1066b0e76b0c86b0a,
        0x96b08b6b06c6b04d6b02f6b0106aff26afd46afb66af986af7a6af5c6af3e6af,
        0x206af026aee56aec76aeaa6ae8d6ae6f6ae526ae356ae186adfb6adde6adc16a,
        0xda56ad886ad6b6ad4f6ad326ad166acfa6acde6acc26aca66ac8a6ac6e6ac526,
        0xac366ac1b6abff6abe46abc86abad6ab926ab766ab5b6ab406ab256ab0a6aaf0,
        0x6aad56aaba6aaa06aa856aa6b6aa506aa366aa1c6aa016a9e76a9cd6a9b36a99,
        0xa6a9806a9666a94c6a9336a9196a9006a8e66a8cd6a8b46a89b6a8826a8696a8,
        0x506a8376a81e6a8056a7ed6a7d46a7bb6a7a36a78b6a7726a75a6a7426a72a6a,
        0x7126a6fa6a6e26a6ca6a6b26a69a6a6836a66b6a6546a63c6a6256a60e6a5f66,
        0xa5df6a5c86a5b16a59a6a5836a56c6a5556a53f6a5286a5116a4fb6a4e46a4ce,
        0x6a4b86a4a16a48b6a4756a45f6a4496a4336a41d6a4076a3f26a3dc6a3c66a3b,
        0x16a39b6a3866a3716a35b6a3466a3316a31c6a3076a2f26a2dd6a2c86a2b36a2,
        0x9e6a28a6a2756a2616a24c6a2386a2236a20f6a1fb6a1e66a1d26a1be6a1aa6a,
        0x1966a1836a16f6a15b6a1476a1346a1206a10d6a0f96a0e66a0d26a0bf6a0ac6,
        0xa0996a0866a0736a0606a04d6a03a6a0276a0146a00269fef69fdd69fca69fb8,
        0x69fa569f9369f8169f6f69f5c69f4a69f3869f2669f1469f0369ef169edf69ec,
        0xd69ebc69eaa69e9969e8769e7669e6569e5369e4269e3169e2069e0f69dfe69d,
        0xed69ddc69dcb69dbb69daa69d9969d8969d7869d6869d5869d4769d3769d2769,
        0xd1769d0669cf669ce669cd669cc769cb769ca769c9769c8869c7869c6869c596,
        0x9c4a69c3a69c2b69c1c69c0c69bfd69bee69bdf69bd069bc169bb269ba469b95,
        0x69b8669b7769b6969b5a69b4c69b3d69b2f69b2169b1369b0469af669ae869ad,
        0xa69acc69abe69ab069aa269a9569a8769a7969a6c69a5e69a5169a4369a3669a,
        0x2969a1b69a0e69a01699f4699e7699da699cd699c0699b3699a76999a6998d69,
        0x98169974699686995b6994f69943699366992a6991e6991269906698fa698ee6,
        0x98e2698d6698ca698bf698b3698a76989c69890698856987a6986e6986369858,
        0x6984d69841698366982b69820698166980b69800697f5697eb697e0697d5697c,
        0xb697c0697b6697ac697a1697976978d69783697796976f697656975b69751697,
        0x476973e697346972a69721697176970e69704696fb696f2696e8696df696d669,
        0x6cd696c4696bb696b2696a9696a0696986968f696866967e696756966d696646,
        0x965c696546964b696436963b696336962b696236961b696136960b69604695fc,
        0x695f4695ed695e5695de695d6695cf695c8695c0695b9695b2695ab695a46959,
        0xd695966958f69588695826957b695746956e69567695616955a695546954e695,
        0x47695416953b695356952f69529695236951d69517695126950c695066950169,
        0x4fb694f6694f1694eb694e6694e1694dc694d7694d2694cd694c8694c3694be6,
        0x94b9694b4694b0694ab694a7694a26949e6949a69495694916948d6948969485,
        0x694816947d6947969475694716946e6946a6946769463694606945c694596945,
        0x6694526944f6944c694496944669443694406943e6943b694386943669433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941369411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ff578fcb78f7778efb78e5878d9278cab78ba478a8378949787f9786977852,
        0x6783a77821d7808b77ef377d5677bb677a1377870776ce7752d7738e771f0770,
        0x5776ec176d2e76ba076a167689076710765947641e762ac7613e75fd775e7375,
        0xd1575bbc75a6775917757cc756867554475406752cd751987506774f3b74e127,
        0x4cee74bcd74ab074997748827477074661745577444f7434b7424a7414c74051,
        0x73f5973e6473d7273c8373b9773aad739c6738e2738007372073643735697349,
        0x1733bb732e773216731477307972fae72ee572e1e72d5972c9672bd572b1672a,
        0x587299d728e37282b72774726bf7260c7255b724ab723fc7234f722a4721fa72,
        0x152720ab7200571f6171ebe71e1d71d7d71cde71c4071ba471b0971a6f719d77,
        0x193f718a97181471780716ed7165b715cb7153b714ac7141f71392713077127c,
        0x711f37116b710e37105c70fd770f5270ece70e4b70dc970d4870cc870c4870bc,
        0x970b4c70acf70a52709d77095d708e37086a707f17077a707037068d70618705,
        0xa37052f704bc70449703d870366702f67028670217701a87013a700cd700616f,
        0xff56ff896ff1e6feb46fe4a6fde16fd796fd116fcaa6fc436fbdd6fb776fb126,
        0xfaae6fa4a6f9e66f9836f9216f8bf6f85d6f7fc6f79c6f73c6f6dd6f67e6f61f,
        0x6f5c16f5646f5076f4aa6f44e6f3f26f3976f33c6f2e26f2886f22e6f1d56f17,
        0xd6f1246f0cd6f0756f01e6efc86ef726ef1c6eec76ee726ee1d6edc96ed756ed,
        0x226eccf6ec7c6ec2a6ebd86eb866eb356eae46ea936ea436e9f46e9a46e9556e,
        0x9066e8b86e86a6e81c6e7cf6e7826e7356e6e86e69c6e6506e6056e5ba6e56f6,
        0xe5246e4da6e4906e4476e3fd6e3b46e36c6e3236e2db6e2936e24c6e2046e1bd,
        0x6e1776e1306e0ea6e0a46e05e6e0196dfd46df8f6df4b6df076dec36de7f6de3,
        0xb6ddf86ddb56dd726dd306dcee6dcac6dc6a6dc296dbe76dba66db666db256da,
        0xe56daa56da656da266d9e66d9a76d9686d92a6d8eb6d8ad6d86f6d8326d7f46d,
        0x7b76d77a6d73d6d7006d6c46d6886d64c6d6106d5d46d5996d55e6d5236d4e86,
        0xd4ad6d4736d4396d3ff6d3c56d38c6d3526d3196d2e06d2a86d26f6d2376d1fe,
        0x6d1c66d18f6d1576d1206d0e86d0b16d07a6d0446d00d6cfd76cfa16cf6b6cf3,
        0x56ceff6ceca6ce956ce5f6ce2a6cdf66cdc16cd8d6cd586cd246ccf06ccbd6cc,
        0x896cc566cc226cbef6cbbc6cb8a6cb576cb256caf26cac06ca8e6ca5c6ca2b6c,
        0x9f96c9c86c9976c9666c9356c9046c8d46c8a36c8736c8436c8136c7e36c7b36,
        0xc7846c7546c7256c6f66c6c76c6986c6696c63b6c60c6c5de6c5b06c5826c554,
        0x6c5276c4f96c4cc6c49e6c4716c4446c4176c3eb6c3be6c3916c3656c3396c30,
        0xd6c2e16c2b56c2896c25e6c2326c2076c1dc6c1b16c1866c15b6c1306c1066c0,
        0xdb6c0b16c0876c05d6c0336c0096bfdf6bfb66bf8c6bf636bf3a6bf106bee76b,
        0xebf6be966be6d6be456be1c6bdf46bdcc6bda46bd7c6bd546bd2c6bd056bcdd6,
        0xbcb66bc8f6bc676bc406bc196bbf36bbcc6bba56bb7f6bb586bb326bb0c6bae6,
        0x6bac06ba9a6ba746ba4f6ba296ba046b9de6b9b96b9946b96f6b94a6b9256b90,
        0x16b8dc6b8b76b8936b86f6b84b6b8266b8026b7df6b7bb6b7976b7736b7506b7,
        0x2d6b7096b6e66b6c36b6a06b67d6b65a6b6376b6156b5f26b5d06b5ad6b58b6b,
        0x5696b5476b5256b5036b4e16b4c06b49e6b47d6b45b6b43a6b4196b3f76b3d66,
        0xb3b56b3956b3746b3536b3326b3126b2f26b2d16b2b16b2916b2716b2516b231,
        0x6b2116b1f16b1d26b1b26b1936b1736b1546b1356b1166b0f76b0d86b0b96b09,
        0xa6b07b6b05d6b03e6b0206b0016afe36afc56afa76af896af6b6af4d6af2f6af,
        0x116aef46aed66aeb96ae9b6ae7e6ae616ae436ae266ae096adec6add06adb36a,
        0xd966ad7a6ad5d6ad416ad246ad086acec6acd06acb46ac986ac7c6ac606ac446,
        0xac286ac0d6abf16abd66abba6ab9f6ab846ab696ab4e6ab336ab186aafd6aae2,
        0x6aac76aaad6aa926aa786aa5d6aa436aa296aa0f6a9f46a9da6a9c06a9a66a98,
        0xd6a9736a9596a9406a9266a90d6a8f36a8da6a8c16a8a76a88e6a8756a85c6a8,
        0x436a82a6a8126a7f96a7e06a7c86a7af6a7976a77e6a7666a74e6a7366a71e6a,
        0x7066a6ee6a6d66a6be6a6a66a68f6a6776a65f6a6486a6316a6196a6026a5eb6,
        0xa5d46a5bc6a5a56a58e6a5786a5616a54a6a5336a51d6a5066a4f06a4d96a4c3,
        0x6a4ad6a4966a4806a46a6a4546a43e6a4286a4126a3fd6a3e76a3d16a3bc6a3a,
        0x66a3916a37b6a3666a3516a33b6a3266a3116a2fc6a2e76a2d26a2bd6a2a96a2,
        0x946a27f6a26b6a2566a2426a22d6a2196a2056a1f16a1dc6a1c86a1b46a1a06a,
        0x18c6a1796a1656a1516a13d6a12a6a1166a1036a0ef6a0dc6a0c96a0b66a0a26,
        0xa08f6a07c6a0696a0566a0436a0316a01e6a00b69ff869fe669fd369fc169fae,
        0x69f9c69f8a69f7869f6569f5369f4169f2f69f1d69f0c69efa69ee869ed669ec,
        0x569eb369ea269e9069e7f69e6d69e5c69e4b69e3a69e2969e1869e0769df669d,
        0xe569dd469dc369db269da269d9169d8169d7069d6069d4f69d3f69d2f69d1f69,
        0xd0e69cfe69cee69cde69cce69cbf69caf69c9f69c8f69c8069c7069c6169c516,
        0x9c4269c3269c2369c1469c0569bf669be769bd869bc969bba69bab69b9c69b8d,
        0x69b7f69b7069b6269b5369b4569b3669b2869b1a69b0b69afd69aef69ae169ad,
        0x369ac569ab769aa969a9c69a8e69a8069a7369a6569a5869a4a69a3d69a2f69a,
        0x2269a1569a08699fb699ee699e1699d4699c7699ba699ad699a0699946998769,
        0x97a6996e6996169955699496993c6993069924699186990c69900698f4698e86,
        0x98dc698d0698c5698b9698ad698a2698966988b6987f69874698696985d69852,
        0x698476983c69831698266981b6981069805697fb697f0697e5697db697d0697c,
        0x6697bb697b1697a76979c69792697886977e697746976a69760697566974c697,
        0x42697396972f697256971c697126970969700696f6696ed696e4696db696d169,
        0x6c8696bf696b6696ae696a56969c696936968b69682696796967169668696606,
        0x96586964f696476963f696376962f696276961f696176960f6960769600695f8,
        0x695f0695e9695e1695da695d3695cb695c4695bd695b5695ae695a7695a06959,
        0x9695936958c695856957e69578695716956a695646955d69557695516954a695,
        0x446953e69538695326952c69526695206951a695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e3694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69497694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945a694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 196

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
        checkHeight grid (reachTick 133 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 196 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 196 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 196 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 196 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 196 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 196 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P196
