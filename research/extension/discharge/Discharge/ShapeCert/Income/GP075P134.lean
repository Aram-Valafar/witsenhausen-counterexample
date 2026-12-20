import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P134

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000697fe697f6697ea697da697c4697aa6978b697686974069713696e2696a,
        0xd6967369635695f3695ac6956269514694c26946c69412693b569355692f1692,
        0x896921f691b169141690cd6905768fde68f6268ee468e6468de168d5b68cd468,
        0xc4b68bc068b3268aa368a1368980688ec68857687c0687286868f685f4685596,
        0x84bc6841e68380682e1682406819f680fe6805c67fb967f1667e7267dce67d29,
        0x67c8467bdf67b3a67a94679ee67948678a2677fc67756676b06760967563674b,
        0xd6741767371672cc6722667181670dc6703766f9266eee66e4a66da666d0266c,
        0x5f66bbc66b1a66a77669d66693466893667f366753666b36661366575664d666,
        0x4386639b662fe66261661c56612a6608f65ff465f5a65ec065e2765d8f65cf66,
        0x5c5f65bc865b3165a9b65a0665971658dc65848657b56572265690655fe6556d,
        0x654dc6544c653bc6532d6529e6521065182650f56506964fdd64f5164ec664e3,
        0xc64db264d2864c9f64c1764b8f64b0864a81649fa64974648ef6486a647e6647,
        0x62646de6465b645d964557644d664455643d464354642d564256641d76415964,
        0x0db6405e63fe263f6563ee963e6e63df363d7963cff63c8663c0c63b9463b1c6,
        0x3aa463a2d639b66393f638c963854637df6376a636f6636826360f6359c63529,
        0x634b763445633d463363632f26328263212631a363134630c56305762fe962f7,
        0xc62f0f62ea262e3662dca62d5e62cf362c8862c1e62bb462b4a62ae162a7862a,
        0x0f629a76293f628d86287062809627a36273d626d7626726260c625a86254362,
        0x4df6247b62418623b562352622f06228d6222c621ca6216962108620a8620476,
        0x1fe761f8861f2861ec961e6b61e0c61dae61d5061cf361c9661c3961bdc61b80,
        0x61b2461ac861a6d61a12619b76195c61902618a86184e617f56179c61743616e,
        0xa616926163a615e26158a61533614dc614856142f613d9613836132d612d8612,
        0x826122e611d96118461130610dc610896103560fe260f8f60f3d60eea60e9860,
        0xe4660df460da360d5260d0160cb060c5f60c0f60bbf60b6f60b2060ad060a816,
        0x0a32609e46099560947608f9608ab6085e60810607c3607766072a606dd60691,
        0x60645605f9605ad6056260517604cc6048160437603ec603a2603586030e602c,
        0x56027c60233601ea601a16015860110600c860080600385fff15ffa95ff625ff,
        0x1b5fed55fe8e5fe485fe015fdbb5fd765fd305fceb5fca55fc605fc1b5fbd75f,
        0xb925fb4e5fb0a5fac65fa825fa3e5f9fb5f9b85f9755f9325f8ef5f8ad5f86a5,
        0xf8285f7e65f7a45f7625f7215f6e05f69f5f65e5f61d5f5dc5f59c5f55b5f51b,
        0x5f4db5f49b5f45c5f41c5f3dd5f39e5f35f5f3205f2e15f2a35f2645f2265f1e,
        0x85f1aa5f16d5f12f5f0f25f0b45f0775f03a5effe5efc15ef855ef485ef0c5ee,
        0xd05ee945ee595ee1d5ede25eda65ed6b5ed305ecf65ecbb5ec805ec465ec0c5e,
        0xbd25eb985eb5e5eb245eaeb5eab25ea785ea3f5ea065e9ce5e9955e95d5e9245,
        0xe8ec5e8b45e87c5e8445e80d5e7d55e79e5e7665e72f5e6f85e6c25e68b5e654,
        0x5e61e5e5e85e5b15e57b5e5455e5105e4da5e4a55e46f5e43a5e4055e3d05e39,
        0xb5e3665e3325e2fd5e2c95e2955e2615e22d5e1f95e1c55e1925e15e5e12b5e0,
        0xf85e0c55e0925e05f5e02d5dffa5dfc85df955df635df315deff5decd5de9c5d,
        0xe6a5de395de075ddd65dda55dd745dd435dd125dce25dcb15dc815dc515dc215,
        0xdbf15dbc15db915db615db325db025dad35daa45da755da465da175d9e85d9b9,
        0x5d98b5d95d5d92e5d9005d8d25d8a45d8765d8495d81b5d7ed5d7c05d7935d76,
        0x65d7395d70c5d6df5d6b25d6855d6595d62d5d6005d5d45d5a85d57c5d5505d5,
        0x245d4f95d4cd5d4a25d4775d44b5d4205d3f55d3ca5d3a05d3755d34a5d3205d,
        0x2f55d2cb5d2a15d2775d24d5d2235d1fa5d1d05d1a65d17d5d1545d12a5d1015,
        0xd0d85d0af5d0875d05e5d0355d00d5cfe45cfbc5cf945cf6c5cf445cf1c5cef4,
        0x5cecc5cea55ce7d5ce565ce2f5ce075cde05cdb95cd925cd6c5cd455cd1e5ccf,
        0x85ccd15ccab5cc855cc5f5cc395cc135cbed5cbc75cba25cb7c5cb575cb315cb,
        0x0c5cae75cac25ca9d5ca785ca535ca2f5ca0a5c9e65c9c15c99d5c9795c9555c,
        0x9315c90d5c8e95c8c55c8a15c87e5c85a5c8375c8145c7f15c7ce5c7ab5c7885,
        0xc7655c7425c7205c6fd5c6db5c6b85c6965c6745c6525c6305c60e5c5ec5c5cb,
        0x5c5a95c5875c5665c5455c5235c5025c4e15c4c05c49f5c47f5c45e5c43d5c41,
        0xd5c3fc5c3dc5c3bc5c39c5c37b5c35b5c33c5c31c5c2fc5c2dc5c2bd5c29d5c2,
        0x7e5c25f5c2405c2215c2025c1e35c1c45c1a55c1865c1685c1495c12b5c10d5c,
        0x0ee5c0d05c0b25c0945c0765c0595c03b5c01d5c0005bfe25bfc55bfa85bf8b5,
        0xbf6d5bf505bf345bf175befa5bedd5bec15bea45be885be6c5be4f5be335be17,
        0x5bdfb5bddf5bdc35bda85bd8c5bd715bd555bd3a5bd1e5bd035bce85bccd5bcb,
        0x25bc975bc7c5bc625bc475bc2d5bc125bbf85bbdd5bbc35bba95bb8f5bb755bb,
        0x5b5bb425bb285bb0e5baf55badb5bac25baa95ba905ba765ba5d5ba455ba2c5b,
        0xa135b9fa5b9e25b9c95b9b15b9985b9805b9685b9505b9385b9205b9085b8f05,
        0xb8d95b8c15b8a95b8925b87b5b8635b84c5b8355b81e5b8075b7f05b7da5b7c3,
        0x5b7ac5b7965b77f5b7695b7535b73d5b7265b7105b6fb5b6e55b6cf5b6b95b6a,
        0x45b68e5b6795b6635b64e5b6395b6245b60f5b5fa5b5e55b5d05b5bb5b5a75b5,
        0x925b57e5b5695b5555b5415b52d5b5195b5055b4f15b4dd5b4ca5b4b65b4a25b,
        0x48f5b47c5b4685b4555b4425b42f5b41c5b4095b3f65b3e45b3d15b3be5b3ac5,
        0xb39a5b3875b3755b3635b3515b33f5b32d5b31b5b3095b2f85b2e65b2d55b2c3,
        0x5b2b25b2a15b2905b27f5b26e5b25d5b24c5b23b5b22b5b21a5b20a5b1f95b1e,
        0x95b1d95b1c95b1b95b1a95b1995b1895b1795b16a5b15a5b14b5b13b5b12c5b1,
        0x1d5b10e5b0ff5b0f05b0e15b0d25b0c35b0b55b0a65b0985b0895b07b5b06d5b,
        0x05f5b0515b0435b0355b0275b0195b00c5affe5aff15afe35afd65afc95afbc5,
        0xafaf5afa25af955af885af7c5af6f5af625af565af4a5af3d5af315af255af19,
        0x5af0d5af015aef65aeea5aede5aed35aec85aebc5aeb15aea65ae9b5ae905ae8,
        0x55ae7a5ae705ae655ae5a5ae505ae465ae3b5ae315ae275ae1d5ae135ae095ae,
        0x005adf65adec5ade35adda5add05adc75adbe5adb55adac5ada35ad9a5ad925a,
        0xd895ad815ad785ad705ad685ad605ad585ad505ad485ad405ad385ad315ad295,
        0xad225ad1a5ad135ad0c5ad055acfe5acf75acf05acea5ace35acdc5acd65acd0,
        0x5acc95acc35acbd5acb75acb15acac5aca65aca05ac9b5ac965ac905ac8b5ac8,
        0x65ac815ac7c5ac775ac725ac6e5ac695ac655ac605ac5c5ac585ac545ac505ac,
        0x4c5ac485ac445ac415ac3d5ac3a5ac375ac335ac305ac2d5ac2a5ac275ac255a,
        0xc225ac1f5ac1d5ac1b5ac185ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x697ff697fa697f0697e2697cf697b76979a697796975469729696fa696c76969,
        0x06965469614695cf695876953b694eb694976943f693e46938569323692bd692,
        0x54691e86917969107690926901a68fa068f2368ea468e2268d9e68d1868c8f68,
        0xc0568b7968aeb68a5b689c968936688a26880b68774686db68641685a66850a6,
        0x846d683cf6833068290681f06814e680ac6800a67f6767ec467e2067d7b67cd7,
        0x67c3167b8c67ae767a416799b678f56784f677a9677026765c675b6675106746,
        0xa673c46731e67279671d36712e6708966fe466f4066e9b66df766d5466cb066c,
        0x0d66b6b66ac866a2666985668e366843667a26670266663665c4665256648766,
        0x3e96634c662af6621366177660dc6604165fa765f0d65e7365ddb65d4265caa6,
        0x5c1365b7c65ae665a50659bb6592665892657ff6576b656d965647655b565524,
        0x654946540465374652e565257651c96513c650af6502364f9764f0b64e8164df,
        0x764d6d64ce464c5b64bd364b4b64ac464a3d649b764931648ac64828647a4647,
        0x206469d6461a6459864516644956441464394643146429564216641986411a64,
        0x09d6402063fa363f2763eac63e3163db663d3c63cc263c4963bd063b5863ae06,
        0x3a68639f16397b639046388f63819637a463730636bc63648635d563562634f0,
        0x6347e6340c6339b6332a632ba6324a631da6316b630fc6308e6302062fb262f4,
        0x562ed862e6c62e0062d9462d2962cbe62c5362be962b7f62b1562aac62a43629,
        0xdb629736290b628a46283d627d6627706270a626a46263f625da625756251162,
        0x4ad6244a623e66238362321622be6225c621fb6219962138620d862077620176,
        0x1fb761f5861ef961e9a61e3b61ddd61d7f61d2261cc461c6761c0b61bae61b52,
        0x61af661a9b61a3f619e46198a6192f618d56187b61822617c86176f61716616b,
        0xe616666160e615b66155f61508614b16145a61404613ae6135861302612ad612,
        0x5861203611af6115a61106610b36105f6100c60fb960f6660f1360ec160e6f60,
        0xe1d60dcc60d7a60d2960cd860c8860c3760be760b9760b4760af860aa960a5a6,
        0x0a0b609bc6096e60920608d26088460837607ea6079d6075060703606b76066b,
        0x6061f605d3605886053c604f1604a76045c60411603c76037d60333602ea602a,
        0x0602576020e601c56017d60134600ec600a46005c600145ffcd5ff865ff3f5fe,
        0xf85feb15fe6b5fe245fdde5fd985fd535fd0d5fcc85fc835fc3e5fbf95fbb45f,
        0xb705fb2c5fae85faa45fa605fa1d5f9d95f9965f9535f9105f8ce5f88b5f8495,
        0xf8075f7c55f7835f7425f7005f6bf5f67e5f63d5f5fc5f5bc5f57b5f53b5f4fb,
        0x5f4bb5f47c5f43c5f3fd5f3bd5f37e5f33f5f3015f2c25f2845f2455f2075f1c,
        0x95f18b5f14e5f1105f0d35f0965f0595f01c5efdf5efa35ef665ef2a5eeee5ee,
        0xb25ee765ee3b5edff5edc45ed895ed4e5ed135ecd85ec9e5ec635ec295ebef5e,
        0xbb55eb7b5eb415eb085eace5ea955ea5c5ea235e9ea5e9b15e9795e9405e9085,
        0xe8d05e8985e8605e8285e7f15e7b95e7825e74b5e7145e6dd5e6a65e6705e639,
        0x5e6035e5cc5e5965e5605e52b5e4f55e4bf5e48a5e4555e41f5e3ea5e3b65e38,
        0x15e34c5e3185e2e35e2af5e27b5e2475e2135e1df5e1ac5e1785e1455e1125e0,
        0xde5e0ab5e0795e0465e0135dfe15dfae5df7c5df4a5df185dee65deb45de835d,
        0xe515de205ddef5ddbd5dd8c5dd5c5dd2b5dcfa5dcca5dc995dc695dc395dc095,
        0xdbd95dba95db795db495db1a5daeb5dabb5da8c5da5d5da2e5d9ff5d9d15d9a2,
        0x5d9745d9455d9175d8e95d8bb5d88d5d85f5d8325d8045d7d75d7a95d77c5d74,
        0xf5d7225d6f55d6c85d69c5d66f5d6435d6165d5ea5d5be5d5925d5665d53a5d5,
        0x0f5d4e35d4b85d48c5d4615d4365d40b5d3e05d3b55d38a5d3605d3355d30b5d,
        0x2e05d2b65d28c5d2625d2385d20e5d1e55d1bb5d1925d1685d13f5d1165d0ed5,
        0xd0c45d09b5d0725d04a5d0215cff95cfd05cfa85cf805cf585cf305cf085cee0,
        0x5ceb95ce915ce6a5ce425ce1b5cdf45cdcd5cda65cd7f5cd585cd325cd0b5cce,
        0x55ccbe5cc985cc725cc4c5cc265cc005cbda5cbb45cb8f5cb695cb445cb1f5ca,
        0xf95cad45caaf5ca8a5ca665ca415ca1c5c9f85c9d35c9af5c98b5c9675c9435c,
        0x91f5c8fb5c8d75c8b35c8905c86c5c8495c8255c8025c7df5c7bc5c7995c7765,
        0xc7545c7315c70e5c6ec5c6c95c6a75c6855c6635c6415c61f5c5fd5c5db5c5ba,
        0x5c5985c5775c5555c5345c5135c4f25c4d15c4b05c48f5c46e5c44e5c42d5c40,
        0xd5c3ec5c3cc5c3ac5c38c5c36b5c34c5c32c5c30c5c2ec5c2cd5c2ad5c28e5c2,
        0x6e5c24f5c2305c2115c1f25c1d35c1b45c1965c1775c1595c13a5c11c5c0fd5c,
        0x0df5c0c15c0a35c0855c0675c04a5c02c5c00f5bff15bfd45bfb65bf995bf7c5,
        0xbf5f5bf425bf255bf085beec5becf5beb25be965be7a5be5d5be415be255be09,
        0x5bded5bdd15bdb65bd9a5bd7e5bd635bd475bd2c5bd115bcf65bcdb5bcc05bca,
        0x55bc8a5bc6f5bc545bc3a5bc1f5bc055bbeb5bbd05bbb65bb9c5bb825bb685bb,
        0x4e5bb355bb1b5bb025bae85bacf5bab55ba9c5ba835ba6a5ba515ba385ba1f5b,
        0xa075b9ee5b9d55b9bd5b9a55b98c5b9745b95c5b9445b92c5b9145b8fc5b8e45,
        0xb8cd5b8b55b89e5b8865b86f5b8585b8415b82a5b8135b7fc5b7e55b7ce5b7b8,
        0x5b7a15b78b5b7745b75e5b7485b7325b71b5b7055b6f05b6da5b6c45b6ae5b69,
        0x95b6835b66e5b6595b6435b62e5b6195b6045b5ef5b5da5b5c65b5b15b59d5b5,
        0x885b5745b55f5b54b5b5375b5235b50f5b4fb5b4e75b4d35b4c05b4ac5b4995b,
        0x4855b4725b45f5b44b5b4385b4255b4125b4005b3ed5b3da5b3c85b3b55b3a35,
        0xb3905b37e5b36c5b35a5b3485b3365b3245b3125b3015b2ef5b2de5b2cc5b2bb,
        0x5b2aa5b2985b2875b2765b2655b2555b2445b2335b2225b2125b2025b1f15b1e,
        0x15b1d15b1c15b1b15b1a15b1915b1815b1715b1625b1525b1435b1345b1245b1,
        0x155b1065b0f75b0e85b0d95b0cb5b0bc5b0ad5b09f5b0905b0825b0745b0665b,
        0x0585b04a5b03c5b02e5b0205b0125b0055aff75afea5afdd5afcf5afc25afb55,
        0xafa85af9b5af8f5af825af755af695af5c5af505af445af375af2b5af1f5af13,
        0x5af075aefc5aef05aee45aed95aecd5aec25aeb75aeac5aea05ae955ae8b5ae8,
        0x05ae755ae6a5ae605ae555ae4b5ae415ae365ae2c5ae225ae185ae0e5ae055ad,
        0xfb5adf15ade85adde5add55adcc5adc35adb95adb15ada85ad9f5ad965ad8d5a,
        0xd855ad7c5ad745ad6c5ad645ad5c5ad545ad4c5ad445ad3c5ad345ad2d5ad255,
        0xad1e5ad175ad105ad085ad015acfb5acf45aced5ace65ace05acd95acd35accd,
        0x5acc65acc05acba5acb45acaf5aca95aca35ac9e5ac985ac935ac8e5ac885ac8,
        0x35ac7e5ac7a5ac755ac705ac6b5ac675ac625ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac465ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 134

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
        checkHeight grid (reachTick 75 134) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 134 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 134 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 134 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 75 134 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P134
