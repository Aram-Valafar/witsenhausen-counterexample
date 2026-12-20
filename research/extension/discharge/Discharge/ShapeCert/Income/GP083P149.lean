import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P149

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006d3fa6d3e96d3cd6d3a56d3726d3356d2ec6d29a6d23d6d1d66d1656d0e,
        0xc6d0696cfde6cf4a6ceaf6ce0b6cd626ccb16cbf96cb3c6ca796c9b16c8e46c8,
        0x126c73c6c6626c5856c4a36c3bf6c2d96c1f06c1046c0176bf276be376bd456b,
        0xc516bb5d6ba686b9726b87c6b7866b68f6b5986b4a16b3aa6b2b46b1be6b0c86,
        0xafd26aede6adea6acf66ac046ab126aa216a9316a8426a7556a6686a57c6a491,
        0x6a3a76a2bf6a1d76a0f16a00c69f2869e4669d6469c8469ba669ac8699ec6991,
        0x1698376975e69687695b1694dc69409693376926569196690c868ffa68f2e68e,
        0x6468d9a68cd268c0b68b4568a80689bd688fa6883968779686bb685fd6854068,
        0x485683cb683126825a681a3680ed6803867f8467ed267e2067d6f67cc067c116,
        0x7b6467ab767a0c67961678b86780f67768676c16761b67576674d2674306738d,
        0x672ec6724c671ad6710e6707166fd466f3866e9d66e0266d6966cd066c3966ba,
        0x266b0b66a76669e16694e668ba66828667966670666676665e666558664ca664,
        0x3d663b066324662996620f66185660fc6607465fec65f6565ede65e5965dd365,
        0xd4f65ccb65c4865bc565b4365ac265a41659c165941658c265844657c6657496,
        0x56cc65650655d465559654df65465653ec65373652fa652836520b651956511e,
        0x650a96503364fbf64f4b64ed764e6464df164d7f64d0d64c9c64c2b64bba64b4,
        0xb64adb64a6c649fe6499064922648b564848647dc64770647056469a6462f645,
        0xc56455b644f26448964421643b964351642ea642836421c641b664151640eb64,
        0x0876402263fbe63f5a63ef763e9463e3163dcf63d6d63d0b63caa63c4963be96,
        0x3b8963b2963aca63a6b63a0c639ae6394f638f26389463837637db6377e63722,
        0x636c76366b63610635b56355b63501634a76344d633f46339b63343632ea6329,
        0x26323b631e36318c63136630df630896303362fdd62f8862f3362ede62e8a62e,
        0x3562de162d8e62d3a62ce762c9462c4262bf062b9e62b4c62afa62aa962a5862,
        0xa07629b76296762917628c76287862828627da6278b6273c626ee626a0626536,
        0x2605625b86256b6251e624d26248562439623ed623a2623576230b622c162276,
        0x6222c621e1621976214e62104620bb620726202961fe061f9861f5061f0861ec,
        0x061e7861e3161dea61da361d5c61d1561ccf61c8961c4361bfd61bb861b7361b,
        0x2d61ae961aa461a5f61a1b619d7619936194f6190c618c961885618426180061,
        0x7bd6177b61739616f7616b56167361632615f0615af6156e6152e614ed614ad6,
        0x146d6142d613ed613ad6136e6132f612ef612b16127261233611f5611b761178,
        0x6113b610fd610bf61082610456100860fcb60f8e60f5160f1560ed960e9d60e6,
        0x160e2560de960dae60d7360d3860cfd60cc260c8760c4d60c1260bd860b9e60b,
        0x6460b2b60af160ab860a7f60a4560a0d609d46099b609636092a608f2608ba60,
        0x8826084a60813607db607a46076d60736606ff606c8606926065b60625605ef6,
        0x05b9605836054d60518604e2604ad60478604436040e603d9603a4603706033b,
        0x60307602d36029f6026b6023860204601d16019d6016a6013760104600d16009,
        0xf6006c6003a600085ffd65ffa45ff725ff405ff0e5fedd5feac5fe7a5fe495fe,
        0x185fde75fdb75fd865fd565fd255fcf55fcc55fc955fc655fc355fc065fbd65f,
        0xba75fb775fb485fb195faea5fabc5fa8d5fa5e5fa305fa025f9d35f9a55f9775,
        0xf94a5f91c5f8ee5f8c15f8935f8665f8395f80c5f7df5f7b25f7855f7595f72c,
        0x5f7005f6d45f6a85f67c5f6505f6245f5f85f5cd5f5a15f5765f54b5f51f5f4f,
        0x45f4c95f49f5f4745f4495f41f5f3f55f3ca5f3a05f3765f34c5f3225f2f85f2,
        0xcf5f2a55f27c5f2535f2295f2005f1d75f1ae5f1865f15d5f1345f10c5f0e35f,
        0x0bb5f0935f06b5f0435f01b5eff35efcc5efa45ef7d5ef555ef2e5ef075eee05,
        0xeeb95ee925ee6b5ee455ee1e5edf85edd15edab5ed855ed5f5ed395ed135eced,
        0x5ecc75eca25ec7c5ec575ec325ec0d5ebe75ebc25eb9e5eb795eb545eb2f5eb0,
        0xb5eae75eac25ea9e5ea7a5ea565ea325ea0e5e9ea5e9c75e9a35e9805e95c5e9,
        0x395e9165e8f35e8d05e8ad5e88a5e8675e8445e8225e7ff5e7dd5e7bb5e7995e,
        0x7775e7555e7335e7115e6ef5e6cd5e6ac5e68a5e6695e6485e6275e6065e5e55,
        0xe5c45e5a35e5825e5615e5415e5205e5005e4e05e4c05e49f5e47f5e45f5e440,
        0x5e4205e4005e3e15e3c15e3a25e3825e3635e3445e3255e3065e2e75e2c85e2a,
        0x95e28b5e26c5e24e5e22f5e2115e1f35e1d55e1b75e1995e17b5e15d5e1405e1,
        0x225e1045e0e75e0ca5e0ac5e08f5e0725e0555e0385e01b5dfff5dfe25dfc55d,
        0xfa95df8c5df705df545df385df1b5deff5dee45dec85deac5de905de755de595,
        0xde3e5de225de075ddec5ddd15ddb65dd9b5dd805dd655dd4b5dd305dd155dcfb,
        0x5dce15dcc65dcac5dc925dc785dc5e5dc445dc2a5dc115dbf75dbde5dbc45dba,
        0xb5db915db785db5f5db465db2d5db145dafb5dae35daca5dab15da995da815da,
        0x685da505da385da205da085d9f05d9d85d9c05d9a85d9915d9795d9625d94a5d,
        0x9335d91c5d9055d8ee5d8d75d8c05d8a95d8925d87c5d8655d84f5d8385d8225,
        0xd80c5d7f55d7df5d7c95d7b35d79d5d7885d7725d75c5d7475d7315d71c5d707,
        0x5d6f15d6dc5d6c75d6b25d69d5d6885d6745d65f5d64a5d6365d6215d60d5d5f,
        0x95d5e45d5d05d5bc5d5a85d5945d5815d56d5d5595d5465d5325d51f5d50b5d4,
        0xf85d4e55d4d25d4bf5d4ac5d4995d4865d4735d4615d44e5d43c5d4295d4175d,
        0x4055d3f25d3e05d3ce5d3bc5d3aa5d3995d3875d3755d3645d3525d3415d3305,
        0xd31e5d30d5d2fc5d2eb5d2da5d2c95d2b85d2a85d2975d2875d2765d2665d255,
        0x5d2455d2355d2255d2155d2055d1f55d1e65d1d65d1c65d1b75d1a75d1985d18,
        0x95d1795d16a5d15b5d14c5d13d5d12f5d1205d1115d1035d0f45d0e65d0d75d0,
        0xc95d0bb5d0ad5d09f5d0915d0835d0755d0685d05a5d04c5d03f5d0325d0245d,
        0x0175d00a5cffd5cff05cfe35cfd65cfc95cfbd5cfb05cfa45cf975cf8b5cf7e5,
        0xcf725cf665cf5a5cf4e5cf425cf375cf2b5cf1f5cf145cf085cefd5cef15cee6,
        0x5cedb5ced05cec55ceba5ceaf5cea55ce9a5ce8f5ce855ce7a5ce705ce665ce5,
        0xc5ce515ce475ce3e5ce345ce2a5ce205ce175ce0d5ce045cdfa5cdf15cde85cd,
        0xdf5cdd65cdcd5cdc45cdbb5cdb25cdaa5cda15cd995cd905cd885cd805cd785c,
        0xd705cd685cd605cd585cd505cd495cd415cd3a5cd335cd2b5cd245cd1d5cd165,
        0xcd0f5cd085cd015ccfb5ccf45ccee5cce75cce15ccda5ccd45ccce5ccc85ccc2,
        0x5ccbc5ccb75ccb15ccab5cca65cca15cc9b5cc965cc915cc8c5cc875cc825cc7,
        0xd5cc795cc745cc6f5cc6b5cc675cc625cc5e5cc5a5cc565cc525cc4e5cc4b5cc,
        0x475cc435cc405cc3d5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6d3fd6d3f26d3db6d3b96d38b6d3536d3106d2c36d26b6d2096d19d6d1286d0a,
        0xa6d0236cf946cefc6ce5d6cdb66cd096cc556cb9a6cada6ca156c94a6c87a6c7,
        0xa76c6cf6c5f36c5136c4316c34b6c2646c1796c08d6bf9f6beae6bdbd6bcca6b,
        0xbd66bae26b9ec6b8f66b8006b7096b6136b51c6b4256b32e6b2386b1426b04c6,
        0xaf576ae636ad706ac7d6ab8a6aa996a9a96a8b96a7cb6a6dd6a5f16a5066a41b,
        0x6a3326a24a6a1646a07e69f9a69eb669dd469cf469c1469b3669a596997e698a,
        0x3697ca696f26961b69546694726939f692ce691fd6912e6906068f9468ec968d,
        0xfe68d3668c6e68ba768ae268a1e6895b68899687d96871a6865b6859e684e268,
        0x4276836e682b5681fe681476809267fde67f2b67e7867dc767d1767c6867bba6,
        0x7b0d67a61679b66790c67863677bb677146766e675c96752467481673de6733d,
        0x6729c671fc6715d670bf6702266f8666eea66e4f66db666d1d66c8466bed66b5,
        0x666ac166a2c669976690466871667df6674e666bd6662e6659f6651066483663,
        0xf66636a662de66254661ca66140660b86602f65fa865f2165e9b65e1665d9165,
        0xd0d65c8965c0665b8465b0265a8165a0165981659026588365805657876570a6,
        0x568e65612655976551c654a265428653af65336652be65247651d065159650e3,
        0x6506e64ff964f8564f1164e9d64e2a64db864d4664cd464c6364bf364b8264b1,
        0x364aa464a35649c764959648eb6487e64812647a66473a646cf64664645fa645,
        0x9064527644be64455643ed643856431d642b664250641e9641836411e640b964,
        0x05463ff063f8c63f2863ec563e6263e0063d9e63d3c63cdb63c7a63c1963bb96,
        0x3b5963af963a9a63a3b639dd6397e63921638c36386663809637ac63750636f4,
        0x636996363e635e3635886352e634d46347a63421633c86336f63317632be6326,
        0x76320f631b8631616310a630b46305e6300862fb362f5d62f0862eb462e5f62e,
        0x0b62db862d6462d1162cbe62c6b62c1962bc762b7562b2362ad262a8162a3062,
        0x9df6298f6293f628ef6289f6285062801627b26276462715626c7626796262c6,
        0x25de6259162544624f8624ab6245f62413623c86237c62331622e66229b62251,
        0x62206621bc6217262129620df620966204d6200461fbc61f7461f2b61ee461e9,
        0xc61e5461e0d61dc661d7f61d3961cf261cac61c6661c2061bdb61b9561b5061b,
        0x0b61ac661a8261a3d619f9619b5619716192e618ea618a76186461821617de61,
        0x79c6175a61718616d6616946165261611615d06158f6154e6150d614cd6148d6,
        0x144d6140d613cd6138e6134e6130f612d0612916125261214611d66119761159,
        0x6111c610de610a1610636102660fe960fac60f7060f3360ef760ebb60e7f60e4,
        0x360e0760dcc60d9060d5560d1a60cdf60ca560c6a60c3060bf560bbb60b8160b,
        0x4860b0e60ad460a9b60a6260a29609f0609b76097f609466090e608d66089e60,
        0x8666082f607f7607c060788607516071a606e4606ad60676606406060a605d46,
        0x059e6056860532604fd604c7604926045d60428603f3603bf6038a6035660321,
        0x602ed602b960285602516021e601ea601b760184601516011e600eb600b86008,
        0x660053600215ffef5ffbd5ff8b5ff595ff275fef65fec45fe935fe625fe315fe,
        0x005fdcf5fd9e5fd6e5fd3d5fd0d5fcdd5fcad5fc7d5fc4d5fc1d5fbee5fbbe5f,
        0xb8f5fb605fb315fb025fad35faa45fa765fa475fa195f9eb5f9bc5f98e5f9605,
        0xf9335f9055f8d75f8aa5f87d5f84f5f8225f7f55f7c95f79c5f76f5f7435f716,
        0x5f6ea5f6be5f6925f6665f63a5f60e5f5e25f5b75f58b5f5605f5355f50a5f4d,
        0xf5f4b45f4895f45f5f4345f40a5f3df5f3b55f38b5f3615f3375f30d5f2e45f2,
        0xba5f2915f2675f23e5f2155f1ec5f1c35f19a5f1715f1495f1205f0f85f0cf5f,
        0x0a75f07f5f0575f02f5f0075efe05efb85ef905ef695ef425ef1a5eef35eecc5,
        0xeea55ee7f5ee585ee315ee0b5ede45edbe5ed985ed725ed4c5ed265ed005ecda,
        0x5ecb55ec8f5ec6a5ec445ec1f5ebfa5ebd55ebb05eb8b5eb665eb425eb1d5eaf,
        0x95ead45eab05ea8c5ea685ea445ea205e9fc5e9d85e9b55e9915e96e5e94b5e9,
        0x275e9045e8e15e8be5e89b5e8785e8565e8335e8115e7ee5e7cc5e7aa5e7885e,
        0x7665e7445e7225e7005e6de5e6bd5e69b5e67a5e6585e6375e6165e5f55e5d45,
        0xe5b35e5925e5725e5515e5315e5105e4f05e4d05e4af5e48f5e46f5e44f5e430,
        0x5e4105e3f05e3d15e3b15e3925e3735e3535e3345e3155e2f65e2d85e2b95e29,
        0xa5e27c5e25d5e23f5e2205e2025e1e45e1c65e1a85e18a5e16c5e14e5e1315e1,
        0x135e0f65e0d85e0bb5e09e5e0815e0645e0475e02a5e00d5dff05dfd45dfb75d,
        0xf9b5df7e5df625df465df295df0d5def15ded65deba5de9e5de825de675de4b5,
        0xde305de155ddfa5ddde5ddc35dda85dd8d5dd735dd585dd3d5dd235dd085dcee,
        0x5dcd45dcb95dc9f5dc855dc6b5dc515dc375dc1e5dc045dbea5dbd15dbb75db9,
        0xe5db855db6c5db535db3a5db215db085daef5dad65dabe5daa55da8d5da745da,
        0x5c5da445da2c5da145d9fc5d9e45d9cc5d9b45d99d5d9855d96e5d9565d93f5d,
        0x9285d9105d8f95d8e25d8cb5d8b45d89e5d8875d8705d85a5d8435d82d5d8175,
        0xd8005d7ea5d7d45d7be5d7a85d7935d77d5d7675d7525d73c5d7275d7115d6fc,
        0x5d6e75d6d25d6bd5d6a85d6935d67e5d6695d6555d6405d62c5d6175d6035d5e,
        0xf5d5da5d5c65d5b25d59e5d58a5d5775d5635d54f5d53c5d5285d5155d5025d4,
        0xee5d4db5d4c85d4b55d4a25d48f5d47d5d46a5d4575d4455d4325d4205d40e5d,
        0x3fb5d3e95d3d75d3c55d3b35d3a15d3905d37e5d36c5d35b5d34a5d3385d3275,
        0xd3165d3055d2f45d2e35d2d25d2c15d2b05d29f5d28f5d27e5d26e5d25e5d24d,
        0x5d23d5d22d5d21d5d20d5d1fd5d1ed5d1de5d1ce5d1bf5d1af5d1a05d1905d18,
        0x15d1725d1635d1545d1455d1365d1275d1195d10a5d0fb5d0ed5d0df5d0d05d0,
        0xc25d0b45d0a65d0985d08a5d07c5d06e5d0615d0535d0465d0385d02b5d01e5d,
        0x0105d0035cff65cfe95cfdc5cfd05cfc35cfb65cfaa5cf9d5cf915cf855cf785,
        0xcf6c5cf605cf545cf485cf3c5cf315cf255cf195cf0e5cf025cef75ceec5cee1,
        0x5ced65cecb5cec05ceb55ceaa5ce9f5ce955ce8a5ce805ce755ce6b5ce615ce5,
        0x75ce4c5ce435ce395ce2f5ce255ce1b5ce125ce085cdff5cdf65cdec5cde35cd,
        0xda5cdd15cdc85cdbf5cdb75cdae5cda65cd9d5cd955cd8c5cd845cd7c5cd745c,
        0xd6c5cd645cd5c5cd545cd4d5cd455cd3e5cd365cd2f5cd285cd205cd195cd125,
        0xcd0c5cd055ccfe5ccf75ccf15ccea5cce45ccde5ccd75ccd15cccb5ccc55ccbf,
        0x5ccba5ccb45ccae5cca95cca35cc9e5cc995cc935cc8e5cc895cc845cc805cc7,
        0xb5cc765cc725cc6d5cc695cc645cc605cc5c5cc585cc545cc505cc4c5cc495cc,
        0x455cc425cc3e5cc3b5cc385cc355cc315cc2f5cc2c5cc295cc265cc245cc215c,
        0xc1f5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 149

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
        checkHeight grid (reachTick 83 149) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 149 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 149 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 149 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 149 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 149 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P149
