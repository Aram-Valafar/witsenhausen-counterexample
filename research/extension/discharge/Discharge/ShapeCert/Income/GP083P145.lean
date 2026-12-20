import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P145

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006c3fc6c3f06c3dc6c3c16c39e6c3736c3416c3076c2c66c27e6c22f6c1d,
        0x96c17d6c11a6c0b06c0416bfcb6bf516bed06be4a6bdc06bd306bc9c6bc036bb,
        0x676bac66ba216b9796b8cd6b81f6b76d6b6b86b6016b5486b48b6b3cd6b30d6b,
        0x24b6b1886b0c36affc6af346ae6c6ada26acd76ac0b6ab3f6aa726a9a46a8d66,
        0xa8086a73a6a66b6a59c6a4ce6a3ff6a3306a2626a1946a0c669ff869f2b69e5e,
        0x69d9169cc569bf969b2e69a646999a698d1698086974069679695b3694ed6942,
        0x869364692a0691dd6911c6905a68f9a68edb68e1c68d5e68ca168be568b2a68a,
        0x70689b6688fe688466878f686d9686246856f684bc6840a68358682a7681f768,
        0x1486809a67fed67f4067e9567dea67d4067c9767bef67b4767aa1679fb679566,
        0x78b26780f6776d676cb6762a6758a674eb6744d673af6731267276671db67140,
        0x670a76700e66f7566ede66e4766db166d1c66c8766bf366b6066ace66a3c669a,
        0xb6691b6688b667fc6676e666e066653665c76653b664b0664266639c66313662,
        0x8b662036617c660f66607065fea65f6665ee265e5e65ddb65d5965cd765c5665,
        0xbd665b5665ad665a57659d96595b658de65861657e56576a656ef65674655fa6,
        0x5581655086548f65418653a065329652b36523d651c865153650de6506a64ff7,
        0x64f8464f1164e9f64e2e64dbc64d4c64cdc64c6c64bfc64b8e64b1f64ab164a4,
        0x4649d76496a648fe6489264826647bb64751646e76467d64613645ab64542644,
        0xda644726440b643a46433d642d7642716420c641a764142640de6407a6401663,
        0xfb363f5063eee63e8c63e2a63dc863d6763d0763ca663c4663be763b8763b286,
        0x3aca63a6b63a0e639b063953638f6638996383d637e1637856372a636ce63674,
        0x63619635bf635656350c634b36345a63401633a963351632f9632a26324b631f,
        0x46319d63147630f16309b6304662ff162f9c62f4762ef362e9f62e4b62df862d,
        0xa462d5262cff62cac62c5a62c0862bb762b6562b1462ac462a7362a23629d362,
        0x98362933628e46289562846627f7627a96275b6270d626bf6267262625625d86,
        0x258b6253f624f3624a76245b6240f623c4623796232e622e4622996224f62205,
        0x621bc6217262129620e0620976204e6200661fbe61f7661f2e61ee661e9f61e5,
        0x861e1161dca61d8461d3d61cf761cb161c6c61c2661be161b9c61b5761b1261a,
        0xce61a8961a4561a01619be6197a61937618f4618b16186e6182b617e9617a761,
        0x76561723616e1616a06165e6161d615dc6159b6155b6151a614da6149a6145a6,
        0x141b613db6139c6135d6131e612df612a06126261223611e5611a76116a6112c,
        0x610ee610b1610746103760ffa60fbe60f8160f4560f0960ecd60e9160e5560e1,
        0xa60dde60da360d6860d2d60cf360cb860c7e60c4360c0960bcf60b9660b5c60b,
        0x2360ae960ab060a7760a3e60a05609cd609946095c60924608ec608b46087c60,
        0x8456080d607d66079f6076860731606fb606c46068e6065760621605eb605b56,
        0x05806054a60515604df604aa60475604406040c603d7603a36036e6033a60306,
        0x602d26029e6026b6023760204601d06019d6016a6013760105600d26009f6006,
        0xd6003b600095ffd75ffa55ff735ff425ff105fedf5feae5fe7c5fe4c5fe1b5fd,
        0xea5fdb95fd895fd585fd285fcf85fcc85fc985fc695fc395fc095fbda5fbab5f,
        0xb7c5fb4d5fb1e5faef5fac05fa925fa635fa355fa075f9d95f9ab5f97d5f94f5,
        0xf9215f8f45f8c65f8995f86c5f83f5f8125f7e55f7b85f78c5f75f5f7335f707,
        0x5f6db5f6af5f6835f6575f62b5f5ff5f5d45f5a95f57d5f5525f5275f4fc5f4d,
        0x15f4a75f47c5f4515f4275f3fd5f3d35f3a95f37f5f3555f32b5f3015f2d85f2,
        0xae5f2855f25c5f2325f2095f1e15f1b85f18f5f1665f13e5f1155f0ed5f0c55f,
        0x09d5f0755f04d5f0255effd5efd65efae5ef875ef605ef385ef115eeea5eec35,
        0xee9d5ee765ee4f5ee295ee025eddc5edb65ed905ed6a5ed445ed1e5ecf85ecd3,
        0x5ecad5ec885ec625ec3d5ec185ebf35ebce5eba95eb845eb605eb3b5eb175eaf,
        0x25eace5eaaa5ea865ea625ea3e5ea1a5e9f65e9d35e9af5e98c5e9695e9455e9,
        0x225e8ff5e8dc5e8b95e8965e8745e8515e82f5e80c5e7ea5e7c85e7a55e7835e,
        0x7615e7405e71e5e6fc5e6da5e6b95e6985e6765e6555e6345e6135e5f25e5d15,
        0xe5b05e58f5e56f5e54e5e52e5e50d5e4ed5e4cd5e4ad5e48d5e46d5e44d5e42d,
        0x5e40e5e3ee5e3cf5e3af5e3905e3715e3525e3335e3145e2f55e2d65e2b75e29,
        0x95e27a5e25c5e23d5e21f5e2015e1e35e1c55e1a75e1895e16b5e14d5e1305e1,
        0x125e0f55e0d85e0ba5e09d5e0805e0635e0465e0295e00d5dff05dfd35dfb75d,
        0xf9a5df7e5df625df465df2a5df0e5def25ded65deba5de9e5de835de675de4c5,
        0xde315de155ddfa5dddf5ddc45dda95dd8e5dd745dd595dd3e5dd245dd095dcef,
        0x5dcd55dcba5dca05dc865dc6c5dc535dc395dc1f5dc055dbec5dbd25dbb95dba,
        0x05db865db6d5db545db3b5db225db0a5daf15dad85dac05daa75da8f5da765da,
        0x5e5da465da2e5da165d9fe5d9e65d9ce5d9b75d99f5d9875d9705d9595d9415d,
        0x92a5d9135d8fc5d8e55d8ce5d8b75d8a05d88a5d8735d85d5d8465d8305d8195,
        0xd8035d7ed5d7d75d7c15d7ab5d7955d7805d76a5d7555d73f5d72a5d7145d6ff,
        0x5d6ea5d6d55d6c05d6ab5d6965d6815d66c5d6585d6435d62f5d61a5d6065d5f,
        0x25d5de5d5ca5d5b65d5a25d58e5d57a5d5665d5535d53f5d52c5d5185d5055d4,
        0xf25d4df5d4cc5d4b95d4a65d4935d4805d46e5d45b5d4485d4365d4245d4115d,
        0x3ff5d3ed5d3db5d3c95d3b75d3a55d3945d3825d3705d35f5d34d5d33c5d32b5,
        0xd31a5d3085d2f75d2e65d2d65d2c55d2b45d2a35d2935d2825d2725d2625d251,
        0x5d2415d2315d2215d2115d2015d1f15d1e25d1d25d1c25d1b35d1a45d1945d18,
        0x55d1765d1675d1585d1495d13a5d12b5d11d5d10e5d0ff5d0f15d0e35d0d45d0,
        0xc65d0b85d0aa5d09c5d08e5d0805d0725d0655d0575d04a5d03c5d02f5d0225d,
        0x0145d0075cffa5cfed5cfe05cfd45cfc75cfba5cfae5cfa15cf955cf885cf7c5,
        0xcf705cf645cf585cf4c5cf405cf345cf295cf1d5cf125cf065cefb5cef05cee4,
        0x5ced95cece5cec35ceb85ceae5cea35ce985ce8e5ce835ce795ce6e5ce645ce5,
        0xa5ce505ce465ce3c5ce325ce295ce1f5ce155ce0c5ce025cdf95cdf05cde75cd,
        0xde5cdd55cdcc5cdc35cdba5cdb15cda95cda05cd985cd8f5cd875cd7f5cd775c,
        0xd6f5cd675cd5f5cd575cd505cd485cd415cd395cd325cd2a5cd235cd1c5cd155,
        0xcd0e5cd075cd015ccfa5ccf35cced5cce75cce05ccda5ccd45ccce5ccc85ccc2,
        0x5ccbc5ccb65ccb15ccab5cca65cca05cc9b5cc965cc915cc8c5cc875cc825cc7,
        0xd5cc785cc745cc6f5cc6b5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4a5cc,
        0x475cc435cc405cc3c5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6c3fe6c3f66c3e66c3cf6c3af6c3886c35a6c3246c2e76c2a26c2566c2046c1a,
        0xb6c14b6c0e56c0786c0066bf8e6bf106be8d6be056bd786bce66bc506bbb56bb,
        0x166ba736b9cd6b9236b8766b7c56b7126b65c6b5a46b4e96b42c6b36d6b2ac6b,
        0x1e96b1256b05f6af986aecf6ae066ad3c6ac706aba46aad86aa0b6a93d6a86f6,
        0xa7a06a6d26a6036a5356a4666a3976a2c96a1fa6a12c6a05e69f9169ec469df7,
        0x69d2b69c5f69b9469ac9699ff699356986c697a4696dc696166954f6948a693c,
        0x5693016923e6917c690bb68ffa68f3a68e7b68dbd68cff68c4368b8768acc68a,
        0x136895a688a1687ea687346867e685c96851568463683b0682ff6824f6819f68,
        0x0f16804367f9667eea67e3f67d9567ceb67c4367b9b67af467a4e679a9679046,
        0x7860677be6771c6767b675da6753b6749c673fe67361672c4672286718d670f3,
        0x6705a66fc166f2a66e9266dfc66d6666cd166c3d66baa66b1766a85669f36696,
        0x3668d366843667b5667276669a6660d66581664f66646b663e166358662cf662,
        0x47661c066139660b36602d65fa865f2465ea065e1d65d9a65d1865c9765c1665,
        0xb9565b1665a9765a186599a6591d658a065823657a76572c656b165637655bd6,
        0x5544654cc65453653dc65365652ee65278652026518d65118650a46503064fbd,
        0x64f4a64ed864e6664df564d8464d1464ca464c3464bc564b5664ae864a7a64a0,
        0xd649a064934648c86485c647f1647866471c646b264648645df645766450e644,
        0xa66443e643d7643706430a642a46423e641d96417464110640ac6404863fe563,
        0xf8263f1f63ebd63e5b63df963d9863d3763cd663c7663c1663bb763b5863af96,
        0x3a9b63a3c639df6398163924638c76386b6380f637b363757636fc636a163646,
        0x635ec6359263539634df634866342d633d56337d63325632cd632766321f631c,
        0x8631726311c630c6630706301b62fc662f7162f1d62ec962e7562e2162dce62d,
        0x7b62d2862cd662c8362c3162be062b8e62b3d62aec62a9b62a4b629fb629ab62,
        0x95b6290b628bc6286d6281f627d06278262734626e6626996264b625fe625b26,
        0x256562519624cd6248162435623ea6239f6235462309622bf622746222a621e0,
        0x621976214d62104620bb620736202a61fe261f9a61f5261f0a61ec361e7b61e3,
        0x461dee61da761d6161d1a61cd461c8f61c4961c0361bbe61b7961b3461af061a,
        0xab61a6761a23619df6199c6195861915618d26188f6184c6180a617c86178561,
        0x74461702616c06167f6163e615fd615bc6157b6153b614fa614ba6147a6143a6,
        0x13fb613bb6137c6133d612fe612c0612816124361204611c6611886114b6110d,
        0x610d061093610566101960fdc60f9f60f6360f2760eeb60eaf60e7360e3860df,
        0xc60dc160d8660d4b60d1060cd560c9b60c6160c2660bec60bb260b7960b3f60b,
        0x0660acd60a9360a5b60a22609e9609b1609786094060908608d0608986086160,
        0x829607f2607bb607846074d60716606df606a9606736063c60606605d06059b6,
        0x05656052f604fa604c5604906045b60426603f1603bd603886035460320602ec,
        0x602b860284602516021d601ea601b760184601516011e600eb600b9600866005,
        0x4600225fff05ffbe5ff8c5ff5a5ff295fef75fec65fe955fe645fe335fe025fd,
        0xd25fda15fd715fd405fd105fce05fcb05fc805fc515fc215fbf25fbc25fb935f,
        0xb645fb355fb065fad75faa95fa7a5fa4c5fa1e5f9f05f9c25f9945f9665f9385,
        0xf90b5f8dd5f8b05f8835f8555f8285f7fc5f7cf5f7a25f7765f7495f71d5f6f1,
        0x5f6c55f6995f66d5f6415f6155f5ea5f5be5f5935f5685f53d5f5125f4e75f4b,
        0xc5f4915f4675f43c5f4125f3e85f3be5f3945f36a5f3405f3165f2ec5f2c35f2,
        0x9a5f2705f2475f21e5f1f55f1cc5f1a35f17b5f1525f12a5f1015f0d95f0b15f,
        0x0895f0615f0395f0115efea5efc25ef9b5ef735ef4c5ef255eefe5eed75eeb05,
        0xee895ee635ee3c5ee165edef5edc95eda35ed7d5ed575ed315ed0b5ece65ecc0,
        0x5ec9a5ec755ec505ec2b5ec065ebe15ebbc5eb975eb725eb4e5eb295eb055eae,
        0x05eabc5ea985ea745ea505ea2c5ea085e9e55e9c15e99e5e97a5e9575e9345e9,
        0x115e8ee5e8cb5e8a85e8855e8625e8405e81d5e7fb5e7d95e7b75e7945e7725e,
        0x7505e72f5e70d5e6eb5e6ca5e6a85e6875e6665e6445e6235e6025e5e15e5c05,
        0xe5a05e57f5e55e5e53e5e51e5e4fd5e4dd5e4bd5e49d5e47d5e45d5e43d5e41e,
        0x5e3fe5e3de5e3bf5e3a05e3805e3615e3425e3235e3045e2e55e2c75e2a85e28,
        0x95e26b5e24c5e22e5e2105e1f25e1d45e1b65e1985e17a5e15c5e13f5e1215e1,
        0x045e0e65e0c95e0ac5e08f5e0725e0555e0385e01b5dffe5dfe25dfc55dfa95d,
        0xf8c5df705df545df385df1c5df005dee45dec85deac5de915de755de5a5de3e5,
        0xde235de085dded5ddd25ddb75dd9c5dd815dd665dd4c5dd315dd175dcfc5dce2,
        0x5dcc85dcad5dc935dc795dc5f5dc465dc2c5dc125dbf95dbdf5dbc65dbac5db9,
        0x35db7a5db615db485db2f5db165dafd5dae55dacc5dab35da9b5da835da6a5da,
        0x525da3a5da225da0a5d9f25d9da5d9c25d9ab5d9935d97c5d9645d94d5d9365d,
        0x91e5d9075d8f05d8d95d8c25d8ac5d8955d87e5d8685d8515d83b5d8255d80e5,
        0xd7f85d7e25d7cc5d7b65d7a05d78b5d7755d75f5d74a5d7345d71f5d70a5d6f4,
        0x5d6df5d6ca5d6b55d6a05d68c5d6775d6625d64e5d6395d6255d6105d5fc5d5e,
        0x85d5d45d5c05d5ac5d5985d5845d5705d55d5d5495d5365d5225d50f5d4fc5d4,
        0xe85d4d55d4c25d4af5d49c5d48a5d4775d4645d4525d43f5d42d5d41a5d4085d,
        0x3f65d3e45d3d25d3c05d3ae5d39c5d38b5d3795d3685d3565d3455d3335d3225,
        0xd3115d3005d2ef5d2de5d2cd5d2bc5d2ac5d29b5d28b5d27a5d26a5d2595d249,
        0x5d2395d2295d2195d2095d1f95d1ea5d1da5d1ca5d1bb5d1ab5d19c5d18d5d17,
        0xd5d16e5d15f5d1505d1415d1335d1245d1155d1075d0f85d0ea5d0db5d0cd5d0,
        0xbf5d0b15d0a35d0955d0875d0795d06c5d05e5d0505d0435d0365d0285d01b5d,
        0x00e5d0015cff45cfe75cfda5cfcd5cfc15cfb45cfa75cf9b5cf8f5cf825cf765,
        0xcf6a5cf5e5cf525cf465cf3a5cf2f5cf235cf175cf0c5cf015cef55ceea5cedf,
        0x5ced45cec95cebe5ceb35cea85ce9e5ce935ce885ce7e5ce745ce695ce5f5ce5,
        0x55ce4b5ce415ce375ce2d5ce245ce1a5ce115ce075cdfe5cdf45cdeb5cde25cd,
        0xd95cdd05cdc75cdbe5cdb65cdad5cda45cd9c5cd945cd8b5cd835cd7b5cd735c,
        0xd6b5cd635cd5b5cd535cd4c5cd445cd3d5cd355cd2e5cd275cd205cd195cd125,
        0xcd0b5cd045ccfd5ccf75ccf05ccea5cce35ccdd5ccd75ccd15cccb5ccc55ccbf,
        0x5ccb95ccb35ccae5cca85cca35cc9e5cc985cc935cc8e5cc895cc845cc7f5cc7,
        0xb5cc765cc715cc6d5cc695cc645cc605cc5c5cc585cc545cc505cc4c5cc495cc,
        0x455cc425cc3e5cc3b5cc385cc345cc315cc2e5cc2c5cc295cc265cc235cc215c,
        0xc1f5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 145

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
        checkHeight grid (reachTick 83 145) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 145 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 145 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 145 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 145 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 145 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P145
