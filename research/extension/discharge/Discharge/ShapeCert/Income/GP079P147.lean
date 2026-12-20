import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P147

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006cbfa6cbe86cbca6cba06cb6a6cb2a6cadd6ca866ca246c9b76c9416c8c,
        0x16c8376c7a46c7096c6656c5ba6c5086c44e6c38d6c2c76c1fb6c12a6c0526bf,
        0x776be976bdb46bccc6bbe16baf36ba036b9106b81a6b7246b62a6b5306b4356b,
        0x3376b23a6b13c6b03d6af3d6ae3e6ad3e6ac3e6ab3f6aa406a9406a8426a7446,
        0xa6466a5496a44e6a3526a2586a15e6a06669f6f69e7869d8369c8f69b9c69aaa,
        0x699b9698ca697dc696ef69603695196943069348692626917d6909968fb668ed,
        0x568df568d1768c3a68b5e68a84689ab688d3687fc687276865368580684af683,
        0xdf683116824368177680ac67fe267f1a67e5267d8c67cc867c0467b4267a8067,
        0x9c0679016784467787676cb6761167558674a0673e9673336727e671ca671176,
        0x706566fb566f0566e5666da966cfc66c5066ba566afc66a53669ab669046685e,
        0x667b96671566672665cf6652e6648d663ee6634f662b16621466177660dc6604,
        0x165fa765f0e65e7665ddf65d4865cb265c1d65b8965af565a63659d06593f658,
        0xaf6581f6578f6570165673655e66555a654ce65443653b96532f652a66521e65,
        0x1966510f650896500364f7e64ef964e7564df264d6f64ced64c6c64beb64b6b6,
        0x4aeb64a6c649ed6496f648f264875647f86477d64701646876460c645936451a,
        0x644a164429643b16433a642c46424e641d864163640ef6407b6400763f9463f2,
        0x163eaf63e3d63dcc63d5b63ceb63c7b63c0c63b9d63b2e63ac063a52639e5639,
        0x786390c638a063835637ca6375f636f56368b63621635b863550634e76348063,
        0x418633b16334a632e46327e63219631b46314f630ea630866302362fc062f5d6,
        0x2efa62e9862e3662dd462d7362d1262cb262c5262bf262b9362b3462ad562a76,
        0x62a18629bb6295d62900628a362847627eb6278f62733626d86267d62623625c,
        0x86256e62515624bb6246262409623b16235962301622a962252621fb621a4621,
        0x4e620f8620a26204c61ff761fa261f4d61ef961ea461e5061dfd61da961d5661,
        0xd0361cb161c5e61c0c61bba61b6961b1761ac661a7661a25619d561985619356,
        0x18e56189661847617f8617a96175b6170d616bf6167161624615d76158a6153d,
        0x614f1614a5614596140d613c1613766132b612e0612956124b61201611b76116,
        0xd61123610da610916104860fff60fb760f6e60f2660edf60e9760e4f60e0860d,
        0xc160d7a60d3460ced60ca760c6160c1b60bd660b9060b4b60b0660ac160a7c60,
        0xa38609f4609b06096c60928608e5608a16085e6081b607d86079660753607116,
        0x06cf6068d6064c6060a605c9605886054760506604c6604856044560405603c5,
        0x603866034660307602c7602886024a6020b601cc6018e6015060112600d46009,
        0x6600596001c5ffde5ffa15ff655ff285feeb5feaf5fe735fe375fdfb5fdbf5fd,
        0x845fd485fd0d5fcd25fc975fc5c5fc225fbe75fbad5fb735fb395faff5fac55f,
        0xa8b5fa525fa195f9e05f9a75f96e5f9355f8fd5f8c45f88c5f8545f81c5f7e45,
        0xf7ad5f7755f73e5f7065f6cf5f6985f6625f62b5f5f55f5be5f5885f5525f51c,
        0x5f4e65f4b05f47b5f4455f4105f3db5f3a65f3715f33c5f3085f2d35f29f5f26,
        0xb5f2375f2035f1cf5f19b5f1685f1345f1015f0ce5f09b5f0685f0355f0035ef,
        0xd05ef9e5ef6c5ef395ef085eed65eea45ee725ee415ee0f5edde5edad5ed7c5e,
        0xd4b5ed1a5ecea5ecb95ec895ec595ec295ebf95ebc95eb995eb695eb3a5eb0a5,
        0xeadb5eaac5ea7d5ea4e5ea1f5e9f05e9c25e9935e9655e9375e9095e8db5e8ad,
        0x5e87f5e8515e8245e7f65e7c95e79c5e76f5e7425e7155e6e85e6bb5e68f5e66,
        0x25e6365e60a5e5de5e5b25e5865e55a5e52f5e5035e4d85e4ac5e4815e4565e4,
        0x2b5e4005e3d65e3ab5e3805e3565e32c5e3015e2d75e2ad5e2835e25a5e2305e,
        0x2065e1dd5e1b35e18a5e1615e1385e10f5e0e65e0bd5e0955e06c5e0445e01b5,
        0xdff35dfcb5dfa35df7b5df535df2b5df045dedc5deb55de8d5de665de3f5de18,
        0x5ddf15ddca5dda45dd7d5dd575dd305dd0a5dce45dcbd5dc975dc715dc4c5dc2,
        0x65dc005dbdb5dbb55db905db6b5db465db205dafc5dad75dab25da8d5da695da,
        0x445da205d9fc5d9d75d9b35d98f5d96b5d9485d9245d9005d8dd5d8b95d8965d,
        0x8735d84f5d82c5d8095d7e75d7c45d7a15d77f5d75c5d73a5d7175d6f55d6d35,
        0xd6b15d68f5d66d5d64b5d62a5d6085d5e75d5c55d5a45d5835d5625d5415d520,
        0x5d4ff5d4de5d4bd5d49d5d47c5d45c5d43c5d41b5d3fb5d3db5d3bb5d39b5d37,
        0xb5d35c5d33c5d31d5d2fd5d2de5d2bf5d2a05d2805d2615d2435d2245d2055d1,
        0xe65d1c85d1a95d18b5d16d5d14f5d1305d1125d0f45d0d75d0b95d09b5d07e5d,
        0x0605d0435d0255d0085cfeb5cfce5cfb15cf945cf775cf5a5cf3e5cf215cf055,
        0xcee85cecc5ceb05ce945ce785ce5c5ce405ce245ce085cded5cdd15cdb65cd9a,
        0x5cd7f5cd645cd495cd2e5cd135ccf85ccdd5ccc25cca85cc8d5cc735cc585cc3,
        0xe5cc245cc0a5cbf05cbd65cbbc5cba25cb885cb6f5cb555cb3c5cb225cb095ca,
        0xf05cad75cabe5caa55ca8c5ca735ca5b5ca425ca295ca115c9f95c9e05c9c85c,
        0x9b05c9985c9805c9685c9505c9385c9215c9095c8f25c8da5c8c35c8ac5c8955,
        0xc87e5c8675c8505c8395c8225c80c5c7f55c7de5c7c85c7b25c79b5c7855c76f,
        0x5c7595c7435c72d5c7185c7025c6ec5c6d75c6c15c6ac5c6975c6825c66d5c65,
        0x75c6435c62e5c6195c6045c5f05c5db5c5c75c5b25c59e5c58a5c5765c5615c5,
        0x4d5c53a5c5265c5125c4fe5c4eb5c4d75c4c45c4b15c49d5c48a5c4775c4645c,
        0x4515c43e5c42b5c4195c4065c3f45c3e15c3cf5c3bd5c3aa5c3985c3865c3745,
        0xc3625c3515c33f5c32d5c31c5c30a5c2f95c2e85c2d65c2c55c2b45c2a35c292,
        0x5c2815c2715c2605c24f5c23f5c22e5c21e5c20e5c1fe5c1ee5c1de5c1ce5c1b,
        0xe5c1ae5c19e5c18f5c17f5c1705c1605c1515c1425c1335c1245c1155c1065c0,
        0xf75c0e95c0da5c0cb5c0bd5c0af5c0a05c0925c0845c0765c0685c05a5c04c5c,
        0x03e5c0315c0235c0165c0085bffb5bfee5bfe15bfd45bfc75bfba5bfad5bfa05,
        0xbf945bf875bf7a5bf6e5bf625bf565bf495bf3d5bf315bf255bf1a5bf0e5bf02,
        0x5bef75beeb5bee05bed45bec95bebe5beb35bea85be9d5be925be885be7d5be7,
        0x25be685be5e5be535be495be3f5be355be2b5be215be175be0d5be045bdfa5bd,
        0xf15bde75bdde5bdd55bdcc5bdc35bdba5bdb15bda85bda05bd975bd8e5bd865b,
        0xd7e5bd755bd6d5bd655bd5d5bd555bd4d5bd465bd3e5bd375bd2f5bd285bd205,
        0xbd195bd125bd0b5bd045bcfd5bcf75bcf05bce95bce35bcdc5bcd65bcd05bcca,
        0x5bcc45bcbe5bcb85bcb25bcac5bca75bca15bc9c5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc745bc6f5bc6a5bc665bc625bc5d5bc595bc555bc515bc4d5bc,
        0x4a5bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6cbfd6cbf16cbd96cbb56cb856cb4a6cb036cab16ca556c9ee6c97c6c9006c87,
        0xc6c7ee6c7566c6b76c60f6c5616c4ab6c3ed6c32a6c2616c1926c0bd6bfe46bf,
        0x076be256bd3f6bc566bb696ba7a6b9896b8946b79e6b6a66b5ac6b4b26b3b56b,
        0x2b86b1ba6b0bb6afbc6aebd6adbd6acbe6abbe6aabe6a9bf6a8c16a7c26a6c46,
        0xa5c76a4cb6a3cf6a2d46a1db6a0e269fea69ef369dfd69d0869c1569b2269a31,
        0x699416985269765696786958d694a4693bb692d4691ef6910a6902768f4568e6,
        0x568d8668ca868bcb68af068a176893e6886768791686bd685e96851768447683,
        0x78682a9681dd681116804767f7e67eb667def67d2a67c6667ba267ae167a2067,
        0x960678a2677e5677296766e675b4674fb674446738d672d86722367170670be6,
        0x700d66f5c66ead66dff66d5266ca666bfa66b5066aa7669ff66957668b16680b,
        0x66767666c3666206657e664dd6643d6639e6630066262661c5661296608e65ff,
        0x465f5b65ec265e2a65d9365cfd65c6865bd365b3f65aac65a1965988658f7658,
        0x66657d765748656ba6562d655a06551465489653fe65374652eb65262651da65,
        0x152650cc6504664fc064f3b64eb764e3464db164d2e64cac64c2b64bab64b2b6,
        0x4aab64a2c649ae64930648b364836647ba6473f646c464649645d064556644dd,
        0x64465643ed64376642ff64289642136419e64129640b46404163fcd63f5a63ee,
        0x863e7663e0563d9463d2363cb363c4363bd463b6563af763a8963a1c639af639,
        0x42638d66386a637ff637946372a636c063656635ed635846351c634b36344c63,
        0x3e56337e63317632b16324b631e6631816311d630b86305562ff162f8e62f2b6,
        0x2ec962e6762e0562da462d4362ce262c8262c2262bc262b6362b0462aa662a47,
        0x629e96298c6292e628d26287562819627bd6276162706626ab62650625f56259,
        0xb62541624e86248f62436623dd623856232d622d56227e62226621d062179621,
        0x23620cd620776202161fcc61f7761f2361ece61e7a61e2661dd361d8061d2d61,
        0xcda61c8761c3561be361b9261b4061aef61a9e61a4d619fd619ad6195d6190d6,
        0x18be6186e6181f617d16178261734616e6616986164b615fd615b06156461517,
        0x614cb6147f61433613e76139c6135061305612bb6127061226611dc611926114,
        0x8610ff610b56106c6102460fdb60f9360f4a60f0260ebb60e7360e2c60de560d,
        0x9e60d5760d1060cca60c8460c3e60bf860bb360b6d60b2860ae360a9f60a5a60,
        0xa16609d26098e6094a60906608c3608806083d607fa607b76077560732606f06,
        0x06ae6066d6062b605ea605a96056760527604e6604a66046560425603e5603a5,
        0x6036660326602e7602a8602696022a601ec601ad6016f60131600f3600b56007,
        0x86003a5fffd5ffc05ff835ff465ff0a5fecd5fe915fe555fe195fddd5fda15fd,
        0x665fd2b5fcef5fcb45fc7a5fc3f5fc045fbca5fb905fb565fb1c5fae25faa85f,
        0xa6f5fa355f9fc5f9c35f98a5f9525f9195f8e05f8a85f8705f8385f8005f7c85,
        0xf7915f7595f7225f6eb5f6b45f67d5f6465f6105f5d95f5a35f56d5f5375f501,
        0x5f4cb5f4965f4605f42b5f3f65f3c05f38c5f3575f3225f2ee5f2b95f2855f25,
        0x15f21d5f1e95f1b55f1825f14e5f11b5f0e85f0b45f0825f04f5f01c5efe95ef,
        0xb75ef855ef535ef205eeef5eebd5ee8b5ee5a5ee285edf75edc65ed955ed645e,
        0xd335ed025ecd25eca15ec715ec415ec115ebe15ebb15eb815eb515eb225eaf35,
        0xeac35ea945ea655ea365ea085e9d95e9aa5e97c5e94e5e9205e8f25e8c45e896,
        0x5e8685e83a5e80d5e7e05e7b25e7855e7585e72b5e6fe5e6d25e6a55e6795e64,
        0xc5e6205e5f45e5c85e59c5e5705e5455e5195e4ed5e4c25e4975e46c5e4415e4,
        0x165e3eb5e3c05e3965e36b5e3415e3165e2ec5e2c25e2985e26e5e2455e21b5e,
        0x1f15e1c85e19f5e1755e14c5e1235e0fa5e0d25e0a95e0805e0585e02f5e0075,
        0xdfdf5dfb75df8f5df675df3f5df185def05dec95dea15de7a5de535de2c5de05,
        0x5ddde5ddb75dd905dd6a5dd435dd1d5dcf75dcd05dcaa5dc845dc5f5dc395dc1,
        0x35dbed5dbc85dba35db7d5db585db335db0e5dae95dac45daa05da7b5da565da,
        0x325da0e5d9e95d9c55d9a15d97d5d9595d9365d9125d8ee5d8cb5d8a85d8845d,
        0x8615d83e5d81b5d7f85d7d55d7b25d7905d76d5d74b5d7285d7065d6e45d6c25,
        0xd6a05d67e5d65c5d63b5d6195d5f75d5d65d5b55d5935d5725d5515d5305d50f,
        0x5d4ee5d4ce5d4ad5d48c5d46c5d44c5d42b5d40b5d3eb5d3cb5d3ab5d38b5d36,
        0xc5d34c5d32c5d30d5d2ee5d2ce5d2af5d2905d2715d2525d2335d2145d1f65d1,
        0xd75d1b95d19a5d17c5d15e5d13f5d1215d1035d0e65d0c85d0aa5d08c5d06f5d,
        0x0515d0345d0175cff95cfdc5cfbf5cfa25cf865cf695cf4c5cf2f5cf135cef75,
        0xceda5cebe5cea25ce865ce6a5ce4e5ce325ce165cdfa5cddf5cdc35cda85cd8d,
        0x5cd715cd565cd3b5cd205cd055ccea5ccd05ccb55cc9a5cc805cc665cc4b5cc3,
        0x15cc175cbfd5cbe35cbc95cbaf5cb955cb7c5cb625cb495cb2f5cb165cafd5ca,
        0xe35caca5cab15ca985ca805ca675ca4e5ca365ca1d5ca055c9ec5c9d45c9bc5c,
        0x9a45c98c5c9745c95c5c9445c92d5c9155c8fe5c8e65c8cf5c8b75c8a05c8895,
        0xc8725c85b5c8445c82e5c8175c8005c7ea5c7d35c7bd5c7a75c7905c77a5c764,
        0x5c74e5c7385c7235c70d5c6f75c6e25c6cc5c6b75c6a15c68c5c6775c6625c64,
        0xd5c6385c6235c60f5c5fa5c5e55c5d15c5bc5c5a85c5945c5805c56b5c5575c5,
        0x445c5305c51c5c5085c4f55c4e15c4ce5c4ba5c4a75c4945c4815c46e5c45b5c,
        0x4485c4355c4225c40f5c3fd5c3ea5c3d85c3c65c3b35c3a15c38f5c37d5c36b5,
        0xc35a5c3485c3365c3245c3135c3025c2f05c2df5c2ce5c2bd5c2ac5c29b5c28a,
        0x5c2795c2685c2585c2475c2375c2265c2165c2065c1f65c1e65c1d65c1c65c1b,
        0x65c1a65c1975c1875c1785c1685c1595c14a5c13a5c12b5c11c5c10d5c0ff5c0,
        0xf05c0e15c0d35c0c45c0b65c0a75c0995c08b5c07d5c06f5c0615c0535c0455c,
        0x0385c02a5c01c5c00f5c0025bff45bfe75bfda5bfcd5bfc05bfb35bfa75bf9a5,
        0xbf8d5bf815bf745bf685bf5c5bf4f5bf435bf375bf2b5bf205bf145bf085befc,
        0x5bef15bee55beda5becf5bec45beb95beae5bea35be985be8d5be825be785be6,
        0xd5be635be585be4e5be445be3a5be305be265be1c5be125be095bdff5bdf65bd,
        0xec5bde35bdda5bdd05bdc75bdbe5bdb55bdad5bda45bd9b5bd935bd8a5bd825b,
        0xd7a5bd715bd695bd615bd595bd515bd4a5bd425bd3a5bd335bd2b5bd245bd1d5,
        0xbd165bd0f5bd085bd015bcfa5bcf35bced5bce65bce05bcd95bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bca95bca45bc9e5bc995bc945bc8f5bc895bc845bc8,
        0x05bc7b5bc765bc715bc6d5bc685bc645bc605bc5b5bc575bc535bc4f5bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 147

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
        checkHeight grid (reachTick 79 147) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 147 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 147 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 147 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P147
