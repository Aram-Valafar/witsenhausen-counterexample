import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P123

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066bff66bfe66bfb66bf666bf166beb66be366bda66bd066bc566bb966ba,
        0xb66b9d66b8d66b7c66b6a66b5766b4366b2d66b1766aff66ae766acd66ab266a,
        0x9766a7a66a5c66a3d66a1d669fc669da669b8669946696f6694966922668fb66,
        0x8d2668a96687e6685366827667fa667cc6679d6676e6673e6670c666da666a86,
        0x6674666406660b665d56659e665676652f664f6664bd66483664486640d663d1,
        0x663956635766319662db6629c6625d6621c661dc6619b6615966117660d46609,
        0x16604d6600965fc465f7f65f3a65ef465ead65e6665e1f65dd865d9065d4765c,
        0xff65cb665c6c65c2265bd865b8e65b4365af865aad65a6165a15659c96597d65,
        0x930658e36589665849657fb657ae6576065711656c36567565626655d7655886,
        0x5539654e96549a6544a653fa653aa6535a6530a652ba6526965219651c865178,
        0x65127650d6650856503464fe364f9264f4164ef064e9f64e4d64dfc64dab64d5,
        0x964d0864cb664c6564c1464bc264b7164b1f64ace64a7c64a2b649d964988649,
        0x37648e56489464843647f1647a06474f646fe646ad6465c6460b645ba6456964,
        0x518644c76447764426643d56438564334642e46429464243641f3641a3641536,
        0x4103640b3640646401463fc463f7563f2663ed663e8763e3863de963d9a63d4b,
        0x63cfd63cae63c6063c1163bc363b7563b2763ad963a8b63a3d639f0639a26395,
        0x563908638bb6386e63821637d4637876373b636ef636a2636566360a635be635,
        0x7263527634db6349063445633fa633af6336463319632cf632846323a631f063,
        0x1a56315c63112630c86307f6303562fec62fa362f5a62f1162ec862e8062e376,
        0x2def62da762d5f62d1762ccf62c8862c4062bf962bb262b6b62b2462add62a96,
        0x62a5062a09629c36297d62937628f1628ac6286662821627dc62796627516270,
        0xd626c8626836263f625fb625b7625736252f624eb624a86246462421623de623,
        0x9b6235862315622d2622906224e6220b621c9621886214662104620c36208162,
        0x04061fff61fbe61f7d61f3d61efc61ebc61e7b61e3b61dfb61dbb61d7c61d3c6,
        0x1cfd61cbd61c7e61c3f61c0061bc261b8361b4461b0661ac861a8a61a4c61a0e,
        0x619d0619936195561918618db6189e6186161824617e7617ab6176e61732616f,
        0x6616ba6167e6164261607615cb61590615556151a614df614a4614696142f613,
        0xf4613ba61380613456130c612d2612986125e61225611ec611b2611796114061,
        0x108610cf610966105e6102660fed60fb560f7d60f4560f0e60ed660e9f60e676,
        0x0e3060df960dc260d8b60d5460d1e60ce760cb160c7b60c4460c0e60bd860ba3,
        0x60b6d60b3760b0260acd60a9760a6260a2d609f8609c46098f6095b60926608f,
        0x2608be6088a6085660822607ee607bb607876075460720606ed606ba60687606,
        0x5460622605ef605bd6058a6055860526604f4604c2604906045e6042d603fb60,
        0x3ca60399603686033760306602d5602a4602736024360213601e2601b2601826,
        0x015260122600f2600c3600936006460034600055ffd65ffa75ff785ff495ff1b,
        0x5feec5febd5fe8f5fe615fe335fe045fdd65fda95fd7b5fd4d5fd1f5fcf25fcc,
        0x55fc975fc6a5fc3d5fc105fbe35fbb65fb8a5fb5d5fb315fb045fad85faac5fa,
        0x805fa545fa285f9fc5f9d15f9a55f9795f94e5f9235f8f85f8cc5f8a15f8775f,
        0x84c5f8215f7f65f7cc5f7a15f7775f74d5f7235f6f95f6cf5f6a55f67b5f6515,
        0xf6285f5fe5f5d55f5ac5f5835f5595f5305f5085f4df5f4b65f48d5f4655f43c,
        0x5f4145f3ec5f3c45f39c5f3745f34c5f3245f2fc5f2d55f2ad5f2865f25e5f23,
        0x75f2105f1e95f1c25f19b5f1745f14d5f1275f1005f0da5f0b35f08d5f0675f0,
        0x415f01b5eff55efcf5efa95ef845ef5e5ef395ef135eeee5eec95eea45ee7f5e,
        0xe5a5ee355ee105edeb5edc75eda25ed7e5ed595ed355ed115eced5ecc95eca55,
        0xec815ec5d5ec3a5ec165ebf35ebcf5ebac5eb895eb665eb425eb1f5eafd5eada,
        0x5eab75ea945ea725ea4f5ea2d5ea0b5e9e85e9c65e9a45e9825e9605e93e5e91,
        0xd5e8fb5e8da5e8b85e8975e8755e8545e8335e8125e7f15e7d05e7af5e78e5e7,
        0x6e5e74d5e72d5e70c5e6ec5e6cc5e6ab5e68b5e66b5e64b5e62b5e60c5e5ec5e,
        0x5cc5e5ad5e58d5e56e5e54f5e52f5e5105e4f15e4d25e4b35e4955e4765e4575,
        0xe4395e41a5e3fc5e3dd5e3bf5e3a15e3835e3655e3475e3295e30b5e2ed5e2d0,
        0x5e2b25e2955e2775e25a5e23d5e21f5e2025e1e55e1c85e1ac5e18f5e1725e15,
        0x55e1395e11c5e1005e0e45e0c75e0ab5e08f5e0735e0575e03b5e0205e0045df,
        0xe85dfcd5dfb15df965df7a5df5f5df445df295df0e5def35ded85debd5dea25d,
        0xe885de6d5de535de385de1e5de045dde95ddcf5ddb55dd9b5dd815dd685dd4e5,
        0xdd345dd1b5dd015dce85dcce5dcb55dc9c5dc835dc6a5dc515dc385dc1f5dc06,
        0x5dbed5dbd55dbbc5dba45db8b5db735db5b5db425db2a5db125dafa5dae25dac,
        0xb5dab35da9b5da845da6c5da555da3d5da265da0f5d9f85d9e15d9ca5d9b35d9,
        0x9c5d9855d96e5d9585d9415d92b5d9145d8fe5d8e85d8d15d8bb5d8a55d88f5d,
        0x8795d8645d84e5d8385d8225d80d5d7f75d7e25d7cd5d7b85d7a25d78d5d7785,
        0xd7635d74e5d73a5d7255d7105d6fc5d6e75d6d35d6be5d6aa5d6965d6825d66e,
        0x5d65a5d6465d6325d61e5d60a5d5f75d5e35d5d05d5bc5d5a95d5965d5825d56,
        0xf5d55c5d5495d5365d5235d5115d4fe5d4eb5d4d95d4c65d4b45d4a25d48f5d4,
        0x7d5d46b5d4595d4475d4355d4235d4125d4005d3ee5d3dd5d3cb5d3ba5d3a95d,
        0x3975d3865d3755d3645d3535d3425d3325d3215d3105d3005d2ef5d2df5d2ce5,
        0xd2be5d2ae5d29e5d28e5d27e5d26e5d25e5d24e5d23e5d22f5d21f5d2105d200,
        0x5d1f15d1e25d1d25d1c35d1b45d1a55d1965d1885d1795d16a5d15c5d14d5d13,
        0xf5d1305d1225d1145d1065d0f75d0e95d0db5d0ce5d0c05d0b25d0a45d0975d0,
        0x895d07c5d06f5d0615d0545d0475d03a5d02d5d0205d0135d0075cffa5cfed5c,
        0xfe15cfd45cfc85cfbc5cfaf5cfa35cf975cf8b5cf7f5cf735cf685cf5c5cf505,
        0xcf455cf395cf2e5cf235cf175cf0c5cf015cef65ceeb5cee05ced55cecb5cec0,
        0x5ceb55ceab5cea15ce965ce8c5ce825ce785ce6e5ce645ce5a5ce505ce465ce3,
        0xd5ce335ce2a5ce205ce175ce0e5ce045cdfb5cdf25cde95cde05cdd85cdcf5cd,
        0xc65cdbe5cdb55cdad5cda45cd9c5cd945cd8c5cd845cd7c5cd745cd6c5cd655c,
        0xd5d5cd555cd4e5cd475cd3f5cd385cd315cd2a5cd235cd1c5cd155cd0e5cd085,
        0xcd015ccfb5ccf45ccee5cce85cce15ccdb5ccd55cccf5ccca5ccc45ccbe5ccb8,
        0x5ccb35ccad5cca85cca35cc9e5cc985cc935cc8e5cc8a5cc855cc805cc7b5cc7,
        0x75cc725cc6e5cc6a5cc665cc615cc5d5cc595cc565cc525cc4e5cc4a5cc475cc,
        0x435cc405cc3d5cc3a5cc365cc335cc305cc2e5cc2b5cc285cc255cc235cc215c,
        0xc1e5cc1c5cc1a5cc185cc165cc145cc125cc105cc0f5cc0d5cc0b5cc0a5cc095,
        0xcc085cc065cc055cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66c0066bff66bfc66bf966bf466bee66be766bdf66bd566bcb66bbf66bb266ba,
        0x466b9566b8466b7366b6066b4d66b3866b2266b0b66af366ada66ac066aa566a,
        0x8866a6b66a4d66a2d66a0d669eb669c9669a6669816695c669366690f668e766,
        0x8be66894668696683d66811667e3667b5667866675666725666f3666c16668e6,
        0x665a66625665f0665ba665836654b66513664da664a0664666642b663ef663b3,
        0x6637666338662fa662bc6627c6623c661fc661bb6617a66138660f5660b26606,
        0xf6602b65fe765fa265f5c65f1765ed065e8a65e4365dfb65db465d6b65d2365c,
        0xda65c9165c4765bfd65bb365b6865b1e65ad365a8765a3b659ef659a36595765,
        0x90a658bd6587065822657d46578765739656ea6569c6564d655fe655af655606,
        0x5511654c16547265422653d26538265332652e26529165241651f1651a06514f,
        0x650fe650ae6505d6500c64fbb64f6964f1864ec764e7664e2564dd364d8264d3,
        0x064cdf64c8e64c3c64beb64b9964b4864af664aa564a5464a02649b16495f649,
        0x0e648bd6486b6481a647c96477864726646d56468464633645e2645916454064,
        0x4f06449f6444e643fe643ad6435c6430c642bc6426b6421b641cb6417b6412b6,
        0x40db6408b6403c63fec63f9d63f4d63efe63eaf63e6063e1063dc263d7363d24,
        0x63cd563c8763c3863bea63b9c63b4e63b0063ab263a6463a17639c96397c6392,
        0xe638e16389463847637fa637ae6376163715636c86367c63630635e463598635,
        0x4d63501634b66346a6341f633d4633896333e632f4632a96325f63215631ca63,
        0x18063137630ed630a36305a6301162fc762f7e62f3562eed62ea462e5b62e136,
        0x2dcb62d8362d3b62cf362cab62c6462c1c62bd562b8e62b4762b0062aba62a73,
        0x62a2d629e6629a06295a62914628ce6288962843627fe627b9627746272f626e,
        0xa626a6626616261d625d962595625516250d624c96248662442623ff623bc623,
        0x7962336622f4622b16226f6222d621ea621a86216762125620e3620a26206162,
        0x02061fdf61f9e61f5d61f1c61edc61e9c61e5b61e1b61ddb61d9c61d5c61d1c6,
        0x1cdd61c9e61c5f61c2061be161ba261b6461b2561ae761aa961a6b61a2d619ef,
        0x619b16197461936618f9618bc6187f6184261806617c96178d6175061714616d,
        0x86169c6166061625615e9615ae6157261537614fc614c1614866144c61411613,
        0xd76139d6136261328612ef612b56127b6124261208611cf611966115d6112461,
        0x0eb610b36107a610426100960fd160f9960f6160f2a60ef260eba60e8360e4c6,
        0x0e1460ddd60da760d7060d3960d0260ccc60c9660c5f60c2960bf360bbd60b88,
        0x60b5260b1d60ae760ab260a7d60a4860a13609de609a960975609406090c608d,
        0x8608a4608706083c60808607d4607a16076d6073a60707606d4606a16066e606,
        0x3b60608605d6605a4605716053f6050d604db604a9604776044660414603e360,
        0x3b1603806034f6031e602ed602bc6028c6025b6022b601fa601ca6019a6016a6,
        0x013a6010a600db600ab6007b6004c6001d5ffee5ffbe5ff905ff615ff325ff03,
        0x5fed55fea65fe785fe4a5fe1b5fded5fdbf5fd925fd645fd365fd095fcdb5fca,
        0xe5fc815fc545fc275fbfa5fbcd5fba05fb735fb475fb1b5faee5fac25fa965fa,
        0x6a5fa3e5fa125f9e65f9bb5f98f5f9645f9385f90d5f8e25f8b75f88c5f8615f,
        0x8365f80c5f7e15f7b75f78c5f7625f7385f70e5f6e45f6ba5f6905f6665f63d5,
        0xf6135f5ea5f5c05f5975f56e5f5455f51c5f4f35f4ca5f4a25f4795f4515f428,
        0x5f4005f3d85f3b05f3885f3605f3385f3105f2e85f2c15f2995f2725f24b5f22,
        0x35f1fc5f1d55f1ae5f1875f1615f13a5f1135f0ed5f0c75f0a05f07a5f0545f0,
        0x2e5f0085efe25efbc5ef965ef715ef4b5ef265ef015eedb5eeb65ee915ee6c5e,
        0xe475ee225edfe5edd95edb45ed905ed6c5ed475ed235ecff5ecdb5ecb75ec935,
        0xec6f5ec4c5ec285ec045ebe15ebbe5eb9a5eb775eb545eb315eb0e5eaeb5eac8,
        0x5eaa65ea835ea615ea3e5ea1c5e9fa5e9d75e9b55e9935e9715e94f5e92e5e90,
        0xc5e8ea5e8c95e8a75e8865e8655e8445e8225e8015e7e05e7c05e79f5e77e5e7,
        0x5d5e73d5e71c5e6fc5e6dc5e6bb5e69b5e67b5e65b5e63b5e61c5e5fc5e5dc5e,
        0x5bd5e59d5e57e5e55e5e53f5e5205e5015e4e25e4c35e4a45e4855e4675e4485,
        0xe4295e40b5e3ec5e3ce5e3b05e3925e3745e3565e3385e31a5e2fc5e2df5e2c1,
        0x5e2a35e2865e2695e24b5e22e5e2115e1f45e1d75e1ba5e19d5e1805e1645e14,
        0x75e12b5e10e5e0f25e0d65e0b95e09d5e0815e0655e0495e02d5e0125dff65df,
        0xda5dfbf5dfa35df885df6d5df525df365df1b5df005dee55decb5deb05de955d,
        0xe7b5de605de465de2b5de115ddf75dddc5ddc25dda85dd8e5dd755dd5b5dd415,
        0xdd275dd0e5dcf45dcdb5dcc25dca85dc8f5dc765dc5d5dc445dc2b5dc125dbfa,
        0x5dbe15dbc85dbb05db975db7f5db675db4f5db365db1e5db065daee5dad75dab,
        0xf5daa75da8f5da785da605da495da325da1a5da035d9ec5d9d55d9be5d9a75d9,
        0x905d97a5d9635d94c5d9365d91f5d9095d8f35d8dd5d8c65d8b05d89a5d8845d,
        0x86e5d8595d8435d82d5d8185d8025d7ed5d7d75d7c25d7ad5d7985d7835d76e5,
        0xd7595d7445d72f5d71b5d7065d6f15d6dd5d6c95d6b45d6a05d68c5d6785d664,
        0x5d6505d63c5d6285d6145d6005d5ed5d5d95d5c65d5b35d59f5d58c5d5795d56,
        0x65d5535d5405d52d5d51a5d5075d4f55d4e25d4d05d4bd5d4ab5d4985d4865d4,
        0x745d4625d4505d43e5d42c5d41a5d4095d3f75d3e65d3d45d3c35d3b15d3a05d,
        0x38f5d37e5d36d5d35c5d34b5d33a5d3295d3185d3085d2f75d2e75d2d65d2c65,
        0xd2b65d2a65d2965d2865d2765d2665d2565d2465d2365d2275d2175d2085d1f9,
        0x5d1e95d1da5d1cb5d1bc5d1ad5d19e5d18f5d1805d1725d1635d1545d1465d13,
        0x75d1295d11b5d10d5d0fe5d0f05d0e25d0d55d0c75d0b95d0ab5d09e5d0905d0,
        0x835d0755d0685d05b5d04e5d0415d0345d0275d01a5d00d5d0005cff45cfe75c,
        0xfdb5cfce5cfc25cfb65cfa95cf9d5cf915cf855cf795cf6e5cf625cf565cf4b5,
        0xcf3f5cf345cf285cf1d5cf125cf075cefc5cef15cee65cedb5ced05cec55cebb,
        0x5ceb05cea65ce9b5ce915ce875ce7d5ce735ce695ce5f5ce555ce4b5ce415ce3,
        0x85ce2e5ce255ce1b5ce125ce095ce005cdf75cdee5cde55cddc5cdd35cdcb5cd,
        0xc25cdb95cdb15cda95cda05cd985cd905cd885cd805cd785cd705cd695cd615c,
        0xd595cd525cd4a5cd435cd3c5cd355cd2d5cd265cd1f5cd195cd125cd0b5cd045,
        0xccfe5ccf75ccf15cceb5cce55ccde5ccd85ccd25cccc5ccc75ccc15ccbb5ccb6,
        0x5ccb05ccab5cca55cca05cc9b5cc965cc915cc8c5cc875cc825cc7e5cc795cc7,
        0x55cc705cc6c5cc685cc635cc5f5cc5b5cc575cc545cc505cc4c5cc495cc455cc,
        0x425cc3e5cc3b5cc385cc355cc325cc2f5cc2c5cc295cc275cc245cc225cc1f5c,
        0xc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095cc085,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 123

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
        checkHeight grid (reachTick 83 123) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 123 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 123 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 123 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 123 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 123 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P123
