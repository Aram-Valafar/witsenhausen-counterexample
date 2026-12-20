import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P138

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006a7fd6a7f26a7e16a7ca6a7ab6a7876a75b6a72a6a6f16a6b36a66e6a62,
        0x46a5d46a57e6a5226a4c16a45a6a3ef6a37e6a3086a28e6a2106a18d6a1056a0,
        0x7a69feb69f5969ec269e2969d8c69cec69c4969ba469afc69a51699a4698f569,
        0x84469791696dd696266956e694b5693fa6933e69281691c3691046904468f836,
        0x8ec268e0068d3e68c7b68bb868af568a316896d688a9687e5687216865d68599,
        0x684d5684126834e6828b681c8681056804367f8167ec067dff67d3e67c7e67bb,
        0xe67aff67a4167982678c5678086774c67690675d56751b67461673a8672f0672,
        0x3867181670cb6701566f6166eac66df966d4666c9466be366b3366a83669d466,
        0x92566878667cb6671f66674665c96651f66476663ce663266627f661d9661346,
        0x608f65feb65f4865ea665e0465d6365cc265c2365b8465ae665a48659ac6590f,
        0x65874657da65740656a66560e65576654de65448653b26531d65288651f46516,
        0x1650ce6503c64fab64f1a64e8a64dfb64d6c64cde64c5064bc364b3764aab64a,
        0x20649966490c64882647fa64771646ea64663645dc64557644d16444c643c864,
        0x345642c26423f641bd6413c640bb6403a63fba63f3b63ebc63e3e63dc063d436,
        0x3cc663c4a63bce63b5363ad863a5e639e46396b638f26387a638026378a63713,
        0x6369d63627635b16353c634c863453633e06336c632f96328763215631a36313,
        0x2630c26305162fe262f7262f0362e9562e2662db962d4b62cde62c7262c0562b,
        0x9a62b2e62ac362a59629ee629856291b628b262849627e16277962711626aa62,
        0x643625dd6257762511624ab62446623e26237d62319622b662252621ef6218d6,
        0x212a620c8620676200561fa461f4461ee361e8361e2461dc461d6561d0661ca8,
        0x61c4a61bec61b8f61b3161ad461a7861a1c619c06196461909618ae61853617f,
        0x86179e61744616ea6169161638615df615876152f614d76147f61428613d0613,
        0x7a61323612cd6127761221611cb6117661121610cd610786102460fd060f7c60,
        0xf2960ed660e8360e3060dde60d8b60d3a60ce860c9660c4560bf460ba460b536,
        0x0b0360ab360a6360a14609c46097560926608d86088a6083b607ee607a060752,
        0x60705606b86066b6061f605d2605866053a604ef604a3604586040d603c26037,
        0x86032d602e3602996024f60206601bc601736012a600e16009960051600085ff,
        0xc05ff795ff315feea5fea35fe5c5fe155fdce5fd885fd425fcfc5fcb65fc715f,
        0xc2b5fbe65fba15fb5c5fb175fad35fa8f5fa4b5fa075f9c35f97f5f93c5f8f95,
        0xf8b65f8735f8305f7ee5f7ac5f76a5f7285f6e65f6a45f6635f6225f5e15f5a0,
        0x5f55f5f51e5f4de5f49e5f45e5f41e5f3de5f39f5f35f5f3205f2e15f2a25f26,
        0x35f2255f1e65f1a85f16a5f12c5f0ee5f0b15f0735f0365eff95efbc5ef7f5ef,
        0x435ef065eeca5ee8e5ee525ee165edda5ed9f5ed635ed285eced5ecb25ec775e,
        0xc3c5ec025ebc75eb8d5eb535eb195eae05eaa65ea6c5ea335e9fa5e9c15e9885,
        0xe94f5e9175e8de5e8a65e86e5e8365e7fe5e7c65e78e5e7575e7205e6e85e6b1,
        0x5e67a5e6445e60d5e5d65e5a05e56a5e5345e4fe5e4c85e4925e45d5e4275e3f,
        0x25e3bd5e3885e3535e31e5e2e95e2b55e2805e24c5e2185e1e45e1b05e17c5e1,
        0x495e1155e0e25e0af5e07c5e0495e0165dfe35dfb15df7e5df4c5df195dee75d,
        0xeb55de845de525de205ddef5ddbd5dd8c5dd5b5dd2a5dcf95dcc85dc985dc675,
        0xdc375dc075dbd65dba65db765db475db175dae75dab85da895da595da2a5d9fb,
        0x5d9cc5d99e5d96f5d9415d9125d8e45d8b65d8885d85a5d82c5d7fe5d7d15d7a,
        0x35d7765d7485d71b5d6ee5d6c15d6945d6685d63b5d60f5d5e25d5b65d58a5d5,
        0x5e5d5325d5065d4da5d4af5d4835d4585d42c5d4015d3d65d3ab5d3805d3555d,
        0x32b5d3005d2d65d2ac5d2815d2575d22d5d2035d1d95d1b05d1865d15d5d1335,
        0xd10a5d0e15d0b85d08f5d0665d03d5d0145cfec5cfc35cf9b5cf735cf4b5cf23,
        0x5cefb5ced35ceab5ce835ce5c5ce345ce0d5cde65cdbf5cd985cd715cd4a5cd2,
        0x35ccfc5ccd65ccaf5cc895cc635cc3d5cc175cbf15cbcb5cba55cb7f5cb5a5cb,
        0x345cb0f5caea5cac45ca9f5ca7a5ca555ca315ca0c5c9e75c9c35c99e5c97a5c,
        0x9565c9325c90e5c8ea5c8c65c8a25c87e5c85b5c8375c8145c7f15c7ce5c7aa5,
        0xc7875c7655c7425c71f5c6fc5c6da5c6b75c6955c6735c6515c62f5c60d5c5eb,
        0x5c5c95c5a75c5865c5645c5435c5215c5005c4df5c4be5c49d5c47c5c45b5c43,
        0xa5c41a5c3f95c3d95c3b95c3985c3785c3585c3385c3185c2f85c2d95c2b95c2,
        0x995c27a5c25b5c23b5c21c5c1fd5c1de5c1bf5c1a05c1825c1635c1445c1265c,
        0x1085c0e95c0cb5c0ad5c08f5c0715c0535c0355c0185bffa5bfdd5bfbf5bfa25,
        0xbf855bf675bf4a5bf2d5bf115bef45bed75beba5be9e5be815be655be495be2c,
        0x5be105bdf45bdd85bdbc5bda15bd855bd695bd4e5bd325bd175bcfc5bce15bcc,
        0x65bcab5bc905bc755bc5a5bc3f5bc255bc0a5bbf05bbd65bbbb5bba15bb875bb,
        0x6d5bb535bb395bb205bb065baed5bad35baba5baa05ba875ba6e5ba555ba3c5b,
        0xa235ba0a5b9f25b9d95b9c05b9a85b9905b9775b95f5b9475b92f5b9175b8ff5,
        0xb8e75b8d05b8b85b8a05b8895b8725b85a5b8435b82c5b8155b7fe5b7e75b7d0,
        0x5b7ba5b7a35b78c5b7765b7605b7495b7335b71d5b7075b6f15b6db5b6c55b6b,
        0x05b69a5b6845b66f5b65a5b6445b62f5b61a5b6055b5f05b5db5b5c65b5b25b5,
        0x9d5b5885b5745b5605b54b5b5375b5235b50f5b4fb5b4e75b4d35b4c05b4ac5b,
        0x4985b4855b4725b45e5b44b5b4385b4255b4125b3ff5b3ec5b3da5b3c75b3b45,
        0xb3a25b3905b37d5b36b5b3595b3475b3355b3235b3115b3005b2ee5b2dc5b2cb,
        0x5b2ba5b2a85b2975b2865b2755b2645b2535b2425b2325b2215b2105b2005b1f,
        0x05b1df5b1cf5b1bf5b1af5b19f5b18f5b17f5b1705b1605b1505b1415b1325b1,
        0x225b1135b1045b0f55b0e65b0d75b0c85b0ba5b0ab5b09d5b08e5b0805b0725b,
        0x0635b0555b0475b0395b02b5b01e5b0105b0025aff55afe85afda5afcd5afc05,
        0xafb35afa65af995af8c5af7f5af735af665af5a5af4d5af415af355af295af1c,
        0x5af115af055aef95aeed5aee25aed65aecb5aebf5aeb45aea95ae9e5ae935ae8,
        0x85ae7d5ae725ae685ae5d5ae535ae485ae3e5ae345ae295ae1f5ae155ae0c5ae,
        0x025adf85adef5ade55addc5add25adc95adc05adb75adae5ada55ad9c5ad935a,
        0xd8b5ad825ad7a5ad715ad695ad615ad595ad515ad495ad415ad3a5ad325ad2a5,
        0xad235ad1c5ad145ad0d5ad065acff5acf85acf15aceb5ace45acdd5acd75acd1,
        0x5acca5acc45acbe5acb85acb25acac5aca75aca15ac9c5ac965ac915ac8c5ac8,
        0x65ac815ac7c5ac785ac735ac6e5ac6a5ac655ac615ac5c5ac585ac545ac505ac,
        0x4c5ac485ac455ac415ac3e5ac3a5ac375ac345ac305ac2d5ac2a5ac285ac255a,
        0xc225ac205ac1d5ac1b5ac185ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6a7fe6a7f86a7ea6a7d66a7bb6a7996a7716a7426a70d6a6d26a6916a6496a5f,
        0xc6a5a96a5506a4f16a48d6a4246a3b66a3436a2cb6a24f6a1ce6a1496a0c06a0,
        0x3369fa269f0d69e7569dda69d3c69c9a69bf669b4f69aa6699fa6994c6989c69,
        0x7ea6973769681695ca69511694576939c692df6922269163690a468fe368f226,
        0x8e6168d9f68cdc68c1968b5668a92689cf6890b6884768783686bf685fb68537,
        0x68473683af682ec6822968166680a467fe267f2067e5f67d9e67cdd67c1e67b5,
        0xe67a9f679e16792367866677aa676ee6763267578674be674046734c67294671,
        0xdd671266707066fbb66f0666e5266d9f66ced66c3b66b8b66ada66a2b6697c66,
        0x8ce6682166775666c96661e66574664cb664226637a662d36622c66186660e16,
        0x603d65f9965ef765e5565db365d1265c7265bd365b3565a97659fa6595d658c2,
        0x658276578c656f36565a655c16552a65493653fd65367652d26523e651aa6511,
        0x76508564ff464f6364ed264e4264db364d2564c9764c0a64b7d64af164a66649,
        0xdb64950648c76483e647b56472d646a66461f64599645146448f6440a6438664,
        0x30364280641fe6417c640fb6407a63ffa63f7b63efc63e7d63dff63d8163d046,
        0x3c8863c0c63b9063b1563a9b63a21639a76392e638b66383d637c66374f636d8,
        0x63662635ec63577635026348d63419633a663333632c06324e631dc6316b630f,
        0xa630896301962faa62f3a62ecc62e5d62def62d8262d1562ca862c3b62bcf62b,
        0x6462af962a8e62a23629b962950628e66287e62815627ad62745626de6267762,
        0x610625aa62544624de6247962414623af6234b622e76228462221621be6215b6,
        0x20f9620976203661fd561f7461f1361eb361e5361df461d9561d3661cd761c79,
        0x61c1b61bbd61b6061b0361aa661a4a619ee6199261936618db6188061825617c,
        0xb6177161717616be616656160c615b36155b61503614ab61453613fc613a5613,
        0x4e612f8612a26124c611f6611a16114c610f7610a26104e60ffa60fa660f5260,
        0xeff60eac60e5960e0760db560d6260d1160cbf60c6e60c1d60bcc60b7b60b2b6,
        0x0adb60a8b60a3b609ec6099d6094e608ff608b16086260814607c7607796072c,
        0x606df6069260645605f9605ac6056060515604c96047e60432603e86039d6035,
        0x260308602be602746022a601e1601986014f60106600bd600756002c5ffe45ff,
        0x9d5ff555ff0e5fec65fe7f5fe385fdf25fdab5fd655fd1f5fcd95fc935fc4e5f,
        0xc095fbc35fb7e5fb3a5faf55fab15fa6d5fa295f9e55f9a15f95e5f91a5f8d75,
        0xf8945f8525f80f5f7cd5f78b5f7495f7075f6c55f6845f6425f6015f5c05f57f,
        0x5f53f5f4fe5f4be5f47e5f43e5f3fe5f3be5f37f5f3405f3005f2c15f2835f24,
        0x45f2065f1c75f1895f14b5f10d5f0d05f0925f0555f0185efdb5ef9e5ef615ef,
        0x245eee85eeac5ee705ee345edf85edbc5ed815ed455ed0a5eccf5ec945ec5a5e,
        0xc1f5ebe55ebaa5eb705eb365eafc5eac35ea895ea505ea175e9dd5e9a45e96c5,
        0xe9335e8fa5e8c25e88a5e8525e81a5e7e25e7aa5e7735e73b5e7045e6cd5e696,
        0x5e65f5e6285e5f25e5bb5e5855e54f5e5195e4e35e4ad5e4775e4425e40c5e3d,
        0x75e3a25e36d5e3385e3045e2cf5e29b5e2665e2325e1fe5e1ca5e1965e1635e1,
        0x2f5e0fc5e0c85e0955e0625e02f5dffc5dfca5df975df655df335df005dece5d,
        0xe9c5de6b5de395de075ddd65dda55dd745dd435dd125dce15dcb05dc7f5dc4f5,
        0xdc1f5dbee5dbbe5db8e5db5f5db2f5daff5dad05daa05da715da425da135d9e4,
        0x5d9b55d9865d9585d9295d8fb5d8cd5d89f5d8715d8435d8155d7e75d7ba5d78,
        0xc5d75f5d7325d7055d6d85d6ab5d67e5d6515d6255d5f85d5cc5d5a05d5745d5,
        0x485d51c5d4f05d4c45d4995d46d5d4425d4175d3ec5d3c15d3965d36b5d3405d,
        0x3165d2eb5d2c15d2965d26c5d2425d2185d1ee5d1c55d19b5d1715d1485d11f5,
        0xd0f55d0cc5d0a35d07a5d0515d0295d0005cfd85cfaf5cf875cf5f5cf375cf0f,
        0x5cee75cebf5ce975ce705ce485ce215cdf95cdd25cdab5cd845cd5d5cd365cd1,
        0x05cce95ccc35cc9c5cc765cc505cc2a5cc045cbde5cbb85cb925cb6c5cb475cb,
        0x215cafc5cad75cab25ca8d5ca685ca435ca1e5c9fa5c9d55c9b15c98c5c9685c,
        0x9445c9205c8fc5c8d85c8b45c8905c86d5c8495c8265c8025c7df5c7bc5c7995,
        0xc7765c7535c7305c70e5c6eb5c6c95c6a65c6845c6625c6405c61e5c5fc5c5da,
        0x5c5b85c5965c5755c5535c5325c5115c4ef5c4ce5c4ad5c48c5c46c5c44b5c42,
        0xa5c40a5c3e95c3c95c3a85c3885c3685c3485c3285c3085c2e85c2c95c2a95c2,
        0x8a5c26a5c24b5c22c5c20d5c1ee5c1cf5c1b05c1915c1725c1545c1355c1175c,
        0x0f85c0da5c0bc5c09e5c0805c0625c0445c0275c0095bfeb5bfce5bfb15bf935,
        0xbf765bf595bf3c5bf1f5bf025bee55bec95beac5be905be735be575be3b5be1e,
        0x5be025bde65bdca5bdaf5bd935bd775bd5c5bd405bd255bd0a5bcee5bcd35bcb,
        0x85bc9d5bc825bc675bc4d5bc325bc185bbfd5bbe35bbc95bbae5bb945bb7a5bb,
        0x605bb465bb2d5bb135baf95bae05bac65baad5ba945ba7b5ba615ba485ba305b,
        0xa175b9fe5b9e55b9cd5b9b45b99c5b9835b96b5b9535b93b5b9235b90b5b8f35,
        0xb8db5b8c45b8ac5b8955b87d5b8665b84f5b8375b8205b8095b7f25b7dc5b7c5,
        0x5b7ae5b7985b7815b76b5b7545b73e5b7285b7125b6fc5b6e65b6d05b6ba5b6a,
        0x55b68f5b67a5b6645b64f5b63a5b6255b60f5b5fa5b5e65b5d15b5bc5b5a75b5,
        0x935b57e5b56a5b5555b5415b52d5b5195b5055b4f15b4dd5b4c95b4b65b4a25b,
        0x48f5b47b5b4685b4555b4425b42e5b41b5b4095b3f65b3e35b3d05b3be5b3ab5,
        0xb3995b3865b3745b3625b3505b33e5b32c5b31a5b3085b2f75b2e55b2d45b2c2,
        0x5b2b15b2a05b28e5b27d5b26c5b25b5b24b5b23a5b2295b2195b2085b1f85b1e,
        0x75b1d75b1c75b1b75b1a75b1975b1875b1775b1685b1585b1495b1395b12a5b1,
        0x1b5b10c5b0fc5b0ed5b0df5b0d05b0c15b0b25b0a45b0955b0875b0795b06a5b,
        0x05c5b04e5b0405b0325b0255b0175b0095affc5afee5afe15afd45afc65afb95,
        0xafac5af9f5af925af865af795af6c5af605af535af475af3b5af2f5af235af17,
        0x5af0b5aeff5aef35aee75aedc5aed05aec55aeba5aeae5aea35ae985ae8d5ae8,
        0x25ae785ae6d5ae625ae585ae4d5ae435ae395ae2f5ae245ae1a5ae115ae075ad,
        0xfd5adf35adea5ade05add75adce5adc45adbb5adb25ada95ada15ad985ad8f5a,
        0xd875ad7e5ad765ad6d5ad655ad5d5ad555ad4d5ad455ad3d5ad365ad2e5ad275,
        0xad1f5ad185ad115ad0a5ad025acfc5acf55acee5ace75ace15acda5acd45accd,
        0x5acc75acc15acbb5acb55acaf5acaa5aca45ac9e5ac995ac935ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac705ac6c5ac675ac635ac5f5ac5a5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 138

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
        checkHeight grid (reachTick 75 138) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 138 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 138 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 138 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P138
