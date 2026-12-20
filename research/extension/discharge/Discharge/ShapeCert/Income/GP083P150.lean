import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P150

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006d7fa6d7e76d7c86d79c6d7646d7216d6d16d6776d6126d5a16d5266d4a,
        0x16d4136d37b6d2da6d2326d1816d0c96d00a6cf436ce776cda66cccf6cbf26cb,
        0x116ca2c6c9436c8566c7666c6746c57e6c4876c38d6c2926c1956c0976bf976b,
        0xe976bd966bc946bb926ba906b98e6b88c6b78a6b6886b5876b4866b3866b2866,
        0xb1876b0896af8d6ae906ad956ac9b6aba26aaaa6a9b36a8be6a7c96a6d66a5e5,
        0x6a4f46a4056a3176a22b6a13f6a05669f6d69e8669da169cbd69bda69af869a1,
        0x86993a6985d69781696a6695cd694f66941f6934a69277691a4690d36900468f,
        0x3568e6868d9d68cd268c0968b4168a7b689b5688f16882f6876d686ac685ed68,
        0x52f68472683b7682fc682436818a680d36801d67f6967eb567e0267d5067ca06,
        0x7bf067b4267a94679e86793d67892677e96774167699675f36754d674a967405,
        0x67362672c16722067180670e16704266fa566f0966e6d66dd266d3866c9f66c0,
        0x766b7066ad966a43669ae6691a66887667f466762666d166640665b166522664,
        0x946640666379662ed66262661d76614e660c46603c65fb465f2c65ea665e2065,
        0xd9b65d1665c9265c0f65b8c65b0a65a8865a076598765907658886580a6578c6,
        0x570e65692656156559a6551f654a46542a653b165338652bf65248651d065159,
        0x650e36506d64ff864f8364f0f64e9c64e2864db664d4364cd264c6064bef64b7,
        0xf64b0f64aa064a31649c264954648e76487a6480d647a164735646c96465e645,
        0xf46458a64520644b76444e643e66437e64316642af64248641e26417c6411664,
        0x0b16404c63fe763f8363f2063ebc63e5963df763d9463d3363cd163c7063c0f6,
        0x3baf63b4f63aef63a9063a31639d26397463916638b86385b637fe637a163745,
        0x636e96368d63632635d76357c63522634c86346e63415633bc633636330a632b,
        0x26325a63202631ab63154630fd630a76305162ffb62fa662f5062efb62ea762e,
        0x5262dfe62daa62d5762d0362cb062c5e62c0b62bb962b6762b1562ac462a7362,
        0xa22629d16298162931628e16289162842627f3627a46275562707626b96266b6,
        0x261d625d06258362536624e96249d6245062405623b96236d62322622d76228c,
        0x62242621f7621ad621636211a620d0620876203e61ff561fad61f6461f1c61ed,
        0x461e8d61e4561dfe61db761d7061d2961ce361c9d61c5761c1161bcb61b8661b,
        0x4061afb61ab761a7261a2e619e9619a5619626191e618da61897618546181161,
        0x7cf6178c6174a61708616c6616846164361601615c06157f6153e614fe614bd6,
        0x147d6143d613fd613bd6137e6133e612ff612c0612816124361204611c661188,
        0x6114a6110c610ce61091610536101660fd960f9c60f6060f2360ee760eab60e6,
        0xf60e3360df760dbc60d8060d4560d0a60ccf60c9560c5a60c2060be660bab60b,
        0x7260b3860afe60ac560a8b60a5260a19609e0609a86096f60937608fe608c660,
        0x88e608576081f607e7607b060779607426070b606d46069d6066760630605fa6,
        0x05c46058e6055860523604ed604b8604836044d60418603e4603af6037a60346,
        0x60312602de602a960276602426020e601db601a760174601416010e600db600a,
        0x96007660044600115ffdf5ffad5ff7b5ff495ff185fee65feb55fe845fe525fe,
        0x215fdf05fdc05fd8f5fd5f5fd2e5fcfe5fcce5fc9e5fc6e5fc3e5fc0e5fbdf5f,
        0xbaf5fb805fb515fb225faf35fac45fa955fa675fa385fa0a5f9dc5f9ad5f97f5,
        0xf9515f9245f8f65f8c95f89b5f86e5f8415f8145f7e75f7ba5f78d5f7605f734,
        0x5f7075f6db5f6af5f6835f6575f62b5f5ff5f5d45f5a85f57d5f5525f5265f4f,
        0xb5f4d05f4a65f47b5f4505f4265f3fb5f3d15f3a75f37d5f3535f3295f2ff5f2,
        0xd55f2ac5f2825f2595f2305f2075f1de5f1b55f18c5f1635f13a5f1125f0e95f,
        0x0c15f0995f0715f0495f0215eff95efd15efaa5ef825ef5b5ef345ef0d5eee55,
        0xeebe5ee985ee715ee4a5ee245edfd5edd75edb05ed8a5ed645ed3e5ed185ecf2,
        0x5eccd5eca75ec825ec5c5ec375ec125ebed5ebc75eba35eb7e5eb595eb345eb1,
        0x05eaeb5eac75eaa35ea7f5ea5b5ea375ea135e9ef5e9cb5e9a85e9845e9615e9,
        0x3d5e91a5e8f75e8d45e8b15e88e5e86b5e8495e8265e8045e7e15e7bf5e79d5e,
        0x77b5e7595e7375e7155e6f35e6d25e6b05e68e5e66d5e64c5e62b5e6095e5e85,
        0xe5c75e5a75e5865e5655e5455e5245e5045e4e35e4c35e4a35e4835e4635e443,
        0x5e4235e4045e3e45e3c55e3a55e3865e3675e3475e3285e3095e2ea5e2cc5e2a,
        0xd5e28e5e2705e2515e2335e2145e1f65e1d85e1ba5e19c5e17e5e1605e1435e1,
        0x255e1075e0ea5e0cd5e0af5e0925e0755e0585e03b5e01e5e0015dfe55dfc85d,
        0xfac5df8f5df735df565df3a5df1e5df025dee65deca5deaf5de935de775de5c5,
        0xde405de255de0a5ddee5ddd35ddb85dd9d5dd835dd685dd4d5dd325dd185dcfd,
        0x5dce35dcc95dcaf5dc945dc7a5dc605dc475dc2d5dc135dbf95dbe05dbc65dba,
        0xd5db945db7a5db615db485db2f5db165dafd5dae55dacc5dab35da9b5da835da,
        0x6a5da525da3a5da225da0a5d9f25d9da5d9c25d9aa5d9935d97b5d9645d94c5d,
        0x9355d91e5d9075d8ef5d8d85d8c25d8ab5d8945d87d5d8675d8505d83a5d8235,
        0xd80d5d7f75d7e15d7cb5d7b55d79f5d7895d7735d75e5d7485d7335d71d5d708,
        0x5d6f35d6de5d6c95d6b45d69f5d68a5d6755d6605d64c5d6375d6235d60e5d5f,
        0xa5d5e65d5d25d5be5d5aa5d5965d5825d56e5d55a5d5475d5335d5205d50c5d4,
        0xf95d4e65d4d35d4c05d4ad5d49a5d4875d4745d4625d44f5d43d5d42a5d4185d,
        0x4065d3f35d3e15d3cf5d3bd5d3ab5d39a5d3885d3765d3655d3535d3425d3305,
        0xd31f5d30e5d2fd5d2ec5d2db5d2ca5d2b95d2a95d2985d2875d2775d2675d256,
        0x5d2465d2365d2265d2165d2065d1f65d1e65d1d75d1c75d1b85d1a85d1995d18,
        0x95d17a5d16b5d15c5d14d5d13e5d12f5d1215d1125d1035d0f55d0e65d0d85d0,
        0xca5d0bc5d0ae5d09f5d0925d0845d0765d0685d05b5d04d5d03f5d0325d0255d,
        0x0185d00a5cffd5cff05cfe35cfd75cfca5cfbd5cfb15cfa45cf985cf8b5cf7f5,
        0xcf735cf675cf5b5cf4f5cf435cf375cf2b5cf205cf145cf095cefd5cef25cee7,
        0x5cedb5ced05cec55ceba5ceb05cea55ce9a5ce905ce855ce7b5ce705ce665ce5,
        0xc5ce525ce485ce3e5ce345ce2a5ce215ce175ce0d5ce045cdfb5cdf15cde85cd,
        0xdf5cdd65cdcd5cdc45cdbb5cdb35cdaa5cda15cd995cd915cd885cd805cd785c,
        0xd705cd685cd605cd585cd515cd495cd415cd3a5cd335cd2b5cd245cd1d5cd165,
        0xcd0f5cd085cd015ccfb5ccf45ccee5cce75cce15ccdb5ccd45ccce5ccc85ccc2,
        0x5ccbd5ccb75ccb15ccac5cca65cca15cc9b5cc965cc915cc8c5cc875cc825cc7,
        0xd5cc795cc745cc6f5cc6b5cc675cc625cc5e5cc5a5cc565cc525cc4e5cc4b5cc,
        0x475cc435cc405cc3d5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6d7fd6d7f06d7d76d7b26d7806d7436d6f96d6a46d6446d5d96d5636d4e36d45,
        0xa6d3c76d32b6d2866d1d96d1256d0696cfa66cedd6ce0e6cd3a6cc606cb816ca,
        0x9e6c9b76c8cc6c7de6c6ec6c5f86c5026c4096c30f6c2136c1156c0166bf166b,
        0xe166bd156bc136bb116ba0f6b90d6b80a6b7086b6076b5066b4056b3056b2066,
        0xb1086b00a6af0e6ae126ad176ac1e6ab256aa2e6a9386a8436a74f6a65d6a56c,
        0x6a47c6a38d6a2a06a1b46a0ca69fe169ef969e1369d2e69c4b69b6969a88699a,
        0x9698cb697ee6971369639695616948a693b4692e06920d6913b6906b68f9c68e,
        0xce68e0268d3768c6d68ba568ade68a186895368890687cd6870c6864c6858e68,
        0x4d068414683596829f681e66812f6807867fc367f0e67e5b67da967cf867c486,
        0x7b9967aeb67a3e67992678e76783d67794676ed67646675a0674fb67456673b3,
        0x6731167270671cf671306709166ff366f5766ebb66e1f66d8566cec66c5366bb,
        0xb66b2466a8e669f966964668d06683d667ab6671966688665f866569664db664,
        0x4d663c066333662a86621d66192661096608065ff865f7065ee965e6365ddd65,
        0xd5865cd465c5065bcd65b4b65ac965a48659c765947658c865849657cb6574d6,
        0x56d065653655d76555c654e165467653ed65374652fb652836520c651956511e,
        0x650a86503364fbe64f4964ed564e6264def64d7c64d0a64c9964c2864bb764b4,
        0x764ad764a68649f96498b6491d648b064843647d76476b646ff6469464629645,
        0xbf64555644eb644826441a643b26434a642e26427b64215641ae64149640e364,
        0x07e6401a63fb563f5163eee63e8b63e2863dc663d6363d0263ca163c4063bdf6,
        0x3b7f63b1f63abf63a6063a01639a363945638e7638896382c637cf6377363717,
        0x636bb6366063604635aa6354f634f56349b63441633e86338f63336632de6328,
        0x66322e631d76318063129630d26307c6302662fd062f7b62f2662ed162e7c62e,
        0x2862dd462d8062d2d62cda62c8762c3462be262b9062b3e62aec62a9b62a4a62,
        0x9f9629a96295962909628b9628696281a627cb6277c6272e626e062692626446,
        0x25f6625a96255c6250f624c3624776242a623df6239362348622fd622b262267,
        0x6221c621d2621886213e620f5620ac620626201a61fd161f8861f4061ef861eb,
        0x061e6961e2161dda61d9361d4d61d0661cc061c7a61c3461bee61ba861b6361b,
        0x1e61ad961a9461a5061a0b619c76198361940618fc618b96187661833617f061,
        0x7ad6176b61729616e7616a56166361622615e1615a06155f6151e614dd6149d6,
        0x145d6141d613dd6139d6135e6131f612e0612a16126261223611e5611a761169,
        0x6112b610ed610af610726103560ff860fbb60f7e60f4160f0560ec960e8d60e5,
        0x160e1560dda60d9e60d6360d2860ced60cb260c7760c3d60c0360bc860b8e60b,
        0x5560b1b60ae160aa860a6f60a36609fd609c46098b609536091a608e2608aa60,
        0x8726083b60803607cc607946075d60726606ef606b9606826064c60615605df6,
        0x05a9605736053d60508604d26049d6046860433603fe603c960395603606032c,
        0x602f8602c3602906025c60228601f5601c16018e6015b60128600f5600c26008,
        0xf6005d6002a5fff85ffc65ff945ff625ff315feff5fece5fe9c5fe6b5fe3a5fe,
        0x095fdd85fda75fd775fd465fd165fce65fcb65fc865fc565fc265fbf65fbc75f,
        0xb985fb685fb395fb0a5fadb5faad5fa7e5fa4f5fa215f9f35f9c45f9965f9685,
        0xf93b5f90d5f8df5f8b25f8845f8575f82a5f7fd5f7d05f7a35f7775f74a5f71e,
        0x5f6f15f6c55f6995f66d5f6415f6155f5ea5f5be5f5935f5675f53c5f5115f4e,
        0x65f4bb5f4905f4655f43b5f4105f3e65f3bc5f3925f3685f33e5f3145f2ea5f2,
        0xc15f2975f26e5f2445f21b5f1f25f1c95f1a05f1775f14f5f1265f0fe5f0d55f,
        0x0ad5f0855f05d5f0355f00d5efe55efbe5ef965ef6f5ef475ef205eef95eed25,
        0xeeab5ee845ee5d5ee375ee105edea5edc35ed9d5ed775ed515ed2b5ed055ece0,
        0x5ecba5ec945ec6f5ec495ec245ebff5ebda5ebb55eb905eb6b5eb475eb225eaf,
        0xe5ead95eab55ea915ea6d5ea495ea255ea015e9dd5e9b95e9965e9725e94f5e9,
        0x2c5e9095e8e65e8c35e8a05e87d5e85a5e8375e8155e7f35e7d05e7ae5e78c5e,
        0x76a5e7485e7265e7045e6e25e6c15e69f5e67e5e65c5e63b5e61a5e5f95e5d85,
        0xe5b75e5965e5765e5555e5345e5145e4f45e4d35e4b35e4935e4735e4535e433,
        0x5e4145e3f45e3d45e3b55e3955e3765e3575e3385e3195e2fa5e2db5e2bc5e29,
        0xd5e27f5e2605e2425e2245e2055e1e75e1c95e1ab5e18d5e16f5e1515e1345e1,
        0x165e0f95e0db5e0be5e0a15e0845e0665e0495e02d5e0105dff35dfd65dfba5d,
        0xf9d5df815df655df485df2c5df105def45ded85debc5dea15de855de6a5de4e5,
        0xde335de175ddfc5dde15ddc65ddab5dd905dd755dd5a5dd405dd255dd0b5dcf0,
        0x5dcd65dcbc5dca15dc875dc6d5dc535dc3a5dc205dc065dbed5dbd35dbba5dba,
        0x05db875db6e5db555db3c5db235db0a5daf15dad85dac05daa75da8f5da765da,
        0x5e5da465da2e5da165d9fe5d9e65d9ce5d9b65d99e5d9875d96f5d9585d9415d,
        0x9295d9125d8fb5d8e45d8cd5d8b65d89f5d8895d8725d85b5d8455d82f5d8185,
        0xd8025d7ec5d7d65d7c05d7aa5d7945d77e5d7695d7535d73e5d7285d7135d6fd,
        0x5d6e85d6d35d6be5d6a95d6945d67f5d66b5d6565d6415d62d5d6185d6045d5f,
        0x05d5dc5d5c85d5b45d5a05d58c5d5785d5645d5515d53d5d52a5d5165d5035d4,
        0xf05d4dc5d4c95d4b65d4a35d4905d47e5d46b5d4585d4465d4335d4215d40f5d,
        0x3fc5d3ea5d3d85d3c65d3b45d3a35d3915d37f5d36d5d35c5d34a5d3395d3285,
        0xd3175d3055d2f45d2e35d2d35d2c25d2b15d2a05d2905d27f5d26f5d25e5d24e,
        0x5d23e5d22e5d21e5d20e5d1fe5d1ee5d1de5d1cf5d1bf5d1b05d1a05d1915d18,
        0x25d1735d1645d1555d1465d1375d1285d1195d10b5d0fc5d0ee5d0df5d0d15d0,
        0xc35d0b55d0a75d0995d08b5d07d5d06f5d0615d0545d0465d0395d02b5d01e5d,
        0x0115d0045cff75cfea5cfdd5cfd05cfc35cfb75cfaa5cf9e5cf915cf855cf795,
        0xcf6d5cf615cf555cf495cf3d5cf315cf255cf1a5cf0e5cf035cef75ceec5cee1,
        0x5ced65cecb5cec05ceb55ceaa5cea05ce955ce8a5ce805ce765ce6b5ce615ce5,
        0x75ce4d5ce435ce395ce2f5ce255ce1c5ce125ce095cdff5cdf65cded5cde45cd,
        0xda5cdd15cdc95cdc05cdb75cdae5cda65cd9d5cd955cd8c5cd845cd7c5cd745c,
        0xd6c5cd645cd5c5cd545cd4d5cd455cd3e5cd365cd2f5cd285cd215cd1a5cd135,
        0xcd0c5cd055ccfe5ccf75ccf15ccea5cce45ccde5ccd85ccd15cccb5ccc55ccbf,
        0x5ccba5ccb45ccae5cca95cca35cc9e5cc995cc945cc8e5cc895cc855cc805cc7,
        0xb5cc765cc725cc6d5cc695cc655cc605cc5c5cc585cc545cc505cc4d5cc495cc,
        0x455cc425cc3e5cc3b5cc385cc355cc325cc2f5cc2c5cc295cc265cc245cc215c,
        0xc1f5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 150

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
        checkHeight grid (reachTick 83 150) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 150 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 150 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 150 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 150 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 150 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P150
