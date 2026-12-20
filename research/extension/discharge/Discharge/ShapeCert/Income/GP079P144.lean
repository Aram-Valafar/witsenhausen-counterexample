import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P144

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006bffb6bfee6bfd76bfb76bf8e6bf5d6bf226bedf6be946be416bde56bd8,
        0x26bd186bca66bc2c6bbac6bb266ba996ba066b96d6b8cf6b82c6b7846b6d66b6,
        0x256b56f6b4b56b3f86b3366b2726b1ab6b0e16b0146af456ae736ada06accb6a,
        0xbf46ab1c6aa426a9676a88b6a7ae6a6d06a5f16a5126a4336a3536a2736a1936,
        0xa0b369fd269ef269e1269d3269c5369b7469a95699b7698d9697fc6971f69643,
        0x695686948d693b4692db692026912b6905468f7e68eaa68dd668d0368c3068b5,
        0xf68a8f689c0688f168824687586868c685c2684f96843068369682a3681dd681,
        0x196805667f9467ed267e1267d5367c9567bd767b1b67a60679a5678ec6783467,
        0x77d676c6676116755d674a9673f76734567294671e5671366708866fdb66f2f6,
        0x6e8466dda66d3166c8866be166b3a66a94669f06694c668a86680666764666c4,
        0x6662466585664e766449663ad6631166276661db66142660a96601165f7a65ee,
        0x465e4e65db965d2565c9165bfe65b6c65adb65a4a659ba6592b6589c6580e657,
        0x81656f565669655de65553654c965440653b76532f652a8652216519b6511565,
        0x0906500c64f8864f0564e8264e0064d7f64cfe64c7e64bfe64b7f64b0064a826,
        0x4a05649886490c64890648146479a6471f646a66462c645b46453b644c46444d,
        0x643d664360642ea64275642006418c64118640a46403263fbf63f4d63edc63e6,
        0xb63dfa63d8a63d1a63cab63c3c63bce63b6063af263a8563a19639ac63941638,
        0xd56386a63800637956372c636c263659635f16358963521634b963452633ec63,
        0x38563320632ba63255631f06318c63128630c46306162ffe62f9b62f3962ed76,
        0x2e7562e1462db362d5362cf362c9362c3362bd462b7562b1762ab962a5b629fd,
        0x629a062943628e76288a6282e627d3627786271c626c2626676260d625b46255,
        0xa62501624a86244f623f76239f62347622f06229962242621eb621956213f620,
        0xe9620946203f61fea61f9561f4161eec61e9961e4561df261d9f61d4c61cf961,
        0xca761c5561c0361bb261b6161b1061abf61a6e61a1e619ce6197e6192f618e06,
        0x189161842617f3617a56175761709616bc6166e61621615d4615886153b614ef,
        0x614a3614576140c613c1613756132b612e0612966124b61201611b86116e6112,
        0x5610dc610936104a6100260fb960f7160f2960ee260e9a60e5360e0c60dc560d,
        0x7f60d3860cf260cac60c6660c2060bdb60b9660b5160b0c60ac760a8360a3e60,
        0x9fa609b6609736092f608ec608a96086660823607e06079e6075c6071a606d86,
        0x06966065560613605d2605916055160510604d06048f6044f6040f603d060390,
        0x6035160311602d2602936025560216601d86019a6015c6011e600e0600a26006,
        0x5600285ffeb5ffae5ff715ff355fef85febc5fe805fe445fe085fdcd5fd915fd,
        0x565fd1b5fce05fca55fc6a5fc305fbf55fbbb5fb815fb475fb0d5fad45fa9a5f,
        0xa615fa285f9ef5f9b65f97d5f9445f90c5f8d45f89b5f8635f82c5f7f45f7bc5,
        0xf7855f74e5f7165f6df5f6a95f6725f63b5f6055f5cf5f5985f5625f52c5f4f7,
        0x5f4c15f48c5f4565f4215f3ec5f3b75f3825f34e5f3195f2e55f2b05f27c5f24,
        0x85f2145f1e15f1ad5f17a5f1465f1135f0e05f0ad5f07a5f0475f0155efe25ef,
        0xb05ef7e5ef4c5ef1a5eee85eeb65ee855ee535ee225edf15edc05ed8f5ed5e5e,
        0xd2d5ecfd5eccc5ec9c5ec6c5ec3b5ec0b5ebdc5ebac5eb7c5eb4d5eb1d5eaee5,
        0xeabf5ea905ea615ea325ea045e9d55e9a75e9785e94a5e91c5e8ee5e8c05e892,
        0x5e8655e8375e80a5e7dd5e7af5e7825e7555e7295e6fc5e6cf5e6a35e6765e64,
        0xa5e61e5e5f25e5c65e59a5e56e5e5435e5175e4ec5e4c15e4955e46a5e43f5e4,
        0x145e3ea5e3bf5e3955e36a5e3405e3165e2eb5e2c15e2985e26e5e2445e21b5e,
        0x1f15e1c85e19e5e1755e14c5e1235e0fa5e0d25e0a95e0805e0585e0305e0075,
        0xdfdf5dfb75df8f5df685df405df185def15dec95dea25de7b5de545de2d5de06,
        0x5dddf5ddb85dd925dd6b5dd455dd1e5dcf85dcd25dcac5dc865dc605dc3a5dc1,
        0x55dbef5dbca5dba45db7f5db5a5db355db105daeb5dac65daa25da7d5da595da,
        0x345da105d9ec5d9c85d9a45d9805d95c5d9385d9155d8f15d8ce5d8aa5d8875d,
        0x8645d8415d81e5d7fb5d7d85d7b65d7935d7705d74e5d72c5d7095d6e75d6c55,
        0xd6a35d6815d6605d63e5d61c5d5fb5d5d95d5b85d5975d5765d5555d5345d513,
        0x5d4f25d4d15d4b15d4905d4705d4505d42f5d40f5d3ef5d3cf5d3af5d38f5d37,
        0x05d3505d3315d3115d2f25d2d35d2b35d2945d2755d2565d2385d2195d1fa5d1,
        0xdc5d1bd5d19f5d1805d1625d1445d1265d1085d0ea5d0cc5d0af5d0915d0745d,
        0x0565d0395d01b5cffe5cfe15cfc45cfa75cf8a5cf6e5cf515cf345cf185cefb5,
        0xcedf5cec35cea75ce8b5ce6f5ce535ce375ce1b5ce005cde45cdc95cdad5cd92,
        0x5cd775cd5b5cd405cd255cd0b5ccf05ccd55ccba5cca05cc855cc6b5cc515cc3,
        0x65cc1c5cc025cbe85cbce5cbb45cb9b5cb815cb685cb4e5cb355cb1b5cb025ca,
        0xe95cad05cab75ca9e5ca855ca6c5ca545ca3b5ca235ca0a5c9f25c9da5c9c25c,
        0x9a95c9915c97a5c9625c94a5c9325c91b5c9035c8ec5c8d45c8bd5c8a65c88f5,
        0xc8785c8615c84a5c8335c81d5c8065c7ef5c7d95c7c35c7ac5c7965c7805c76a,
        0x5c7545c73e5c7285c7135c6fd5c6e75c6d25c6bd5c6a75c6925c67d5c6685c65,
        0x35c63e5c6295c6145c6005c5eb5c5d75c5c25c5ae5c5995c5855c5715c55d5c5,
        0x495c5355c5225c50e5c4fa5c4e75c4d35c4c05c4ad5c4995c4865c4735c4605c,
        0x44d5c43b5c4285c4155c4035c3f05c3de5c3cb5c3b95c3a75c3955c3835c3715,
        0xc35f5c34d5c33c5c32a5c3195c3075c2f65c2e45c2d35c2c25c2b15c2a05c28f,
        0x5c27e5c26e5c25d5c24d5c23c5c22c5c21b5c20b5c1fb5c1eb5c1db5c1cb5c1b,
        0xb5c1ac5c19c5c18c5c17d5c16d5c15e5c14f5c1405c1315c1225c1135c1045c0,
        0xf55c0e65c0d85c0c95c0bb5c0ac5c09e5c0905c0825c0745c0665c0585c04a5c,
        0x03d5c02f5c0215c0145c0075bff95bfec5bfdf5bfd25bfc55bfb85bfab5bf9f5,
        0xbf925bf855bf795bf6d5bf605bf545bf485bf3c5bf305bf245bf185bf0d5bf01,
        0x5bef55beea5bedf5bed35bec85bebd5beb25bea75be9c5be915be865be7c5be7,
        0x15be675be5c5be525be485be3e5be345be2a5be205be165be0d5be035bdf95bd,
        0xf05bde75bddd5bdd45bdcb5bdc25bdb95bdb05bda85bd9f5bd965bd8e5bd855b,
        0xd7d5bd755bd6d5bd655bd5d5bd555bd4d5bd455bd3e5bd365bd2f5bd275bd205,
        0xbd195bd125bd0b5bd045bcfd5bcf65bcef5bce95bce25bcdc5bcd65bccf5bcc9,
        0x5bcc35bcbd5bcb75bcb25bcac5bca65bca15bc9b5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc735bc6f5bc6a5bc665bc625bc5d5bc595bc555bc515bc4d5bc,
        0x4a5bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6bffe6bff56bfe26bfc76bfa26bf756bf3f6bf016beba6be6a6be136bdb46bd4,
        0xd6bcdf6bc696bbec6bb696badf6ba506b9ba6b91e6b87d6b7d86b72d6b67d6b5,
        0xca6b5126b4566b3976b2d46b20e6b1456b07a6afac6aedc6ae096ad356ac5f6a,
        0xb876aaae6a9d46a8f86a81c6a73e6a6606a5816a4a26a3c36a2e36a2036a1226,
        0xa04269f6269e8269da269cc269be369b0469a25699476986a6978d696b1695d5,
        0x694fa69420693476926e69196690bf68fe968f1468e3f68d6c68c9968bc768af,
        0x768a27689586888a687be686f2686276855d68494683cc68306682406817b680,
        0xb767ff467f3367e7267db267cf367c3667b7967abd67a026794967890677d867,
        0x7216766b675b6675026744f6739d672ec6723c6718d670df6703166f8566ed96,
        0x6e2f66d8566cdc66c3466b8d66ae766a426699d668fa66857667b56671466674,
        0x665d46653666498663fb6635e662c3662286618e660f56605d65fc565f2f65e9,
        0x965e0365d6f65cdb65c4865bb565b2365a9265a0265972658e465855657c8657,
        0x3b656af65623655986550e65484653fb65373652eb65264651dd65158650d265,
        0x04e64fca64f4664ec364e4164dbf64d3e64cbe64c3e64bbe64b4064ac164a446,
        0x49c66494a648ce64852647d76475c646e264669645f064577644ff6448864411,
        0x6439b64325642af6423a641c664152640de6406b63ff863f8663f1463ea363e3,
        0x263dc263d5263ce363c7463c0563b9763b2963abc63a4f639e2639766390b638,
        0xa063835637ca63761636f76368e63625635bd63555634ed634866341f633b863,
        0x352632ed6328763222631be6315a630f6630926302f62fcc62f6a62f0862ea66,
        0x2e4562de462d8362d2362cc362c6362c0462ba562b4662ae862a8a62a2c629cf,
        0x6297262915628b86285c62801627a56274a626ef626956263a625e0625876252,
        0xd624d46247c62423623cb623736231c622c46226d62217621c06216a62114620,
        0xbe620696201461fbf61f6b61f1661ec361e6f61e1b61dc861d7561d2361cd061,
        0xc7e61c2c61bdb61b8961b3861ae761a9761a46619f6619a66195761907618b86,
        0x18696181b617cc6177e61730616e26169561648615fb615ae6156161515614c9,
        0x6147d61432613e66139b6135061305612bb6127061226611dc61193611496110,
        0x0610b76106e6102660fdd60f9560f4d60f0560ebe60e7760e2f60de960da260d,
        0x5b60d1560ccf60c8960c4360bfe60bb860b7360b2e60ae960aa560a6160a1c60,
        0x9d860995609516090e608ca608876084460802607bf6077d6073b606f9606b76,
        0x067560634605f3605b26057160530604f0604af6046f6042f603ef603b060370,
        0x60331602f2602b36027460235601f7601b96017b6013d600ff600c1600846004,
        0x6600095ffcc5ff905ff535ff165feda5fe9e5fe625fe265fdea5fdaf5fd735fd,
        0x385fcfd5fcc25fc875fc4d5fc125fbd85fb9e5fb645fb2a5faf05fab75fa7d5f,
        0xa445fa0b5f9d25f9995f9615f9285f8f05f8b85f87f5f8485f8105f7d85f7a15,
        0xf7695f7325f6fb5f6c45f68d5f6575f6205f5ea5f5b35f57d5f5475f5125f4dc,
        0x5f4a65f4715f43c5f4065f3d15f39d5f3685f3335f2ff5f2ca5f2965f2625f22,
        0xe5f1fa5f1c75f1935f1605f12d5f0f95f0c65f0935f0615f02e5effc5efc95ef,
        0x975ef655ef335ef015eecf5ee9d5ee6c5ee3b5ee095edd85eda75ed765ed455e,
        0xd155ece45ecb45ec845ec535ec235ebf45ebc45eb945eb655eb355eb065ead75,
        0xeaa75ea795ea4a5ea1b5e9ec5e9be5e98f5e9615e9335e9055e8d75e8a95e87c,
        0x5e84e5e8215e7f35e7c65e7995e76c5e73f5e7125e6e65e6b95e68d5e6605e63,
        0x45e6085e5dc5e5b05e5845e5585e52d5e5015e4d65e4ab5e4805e4555e42a5e3,
        0xff5e3d45e3aa5e37f5e3555e32b5e3005e2d65e2ac5e2835e2595e22f5e2065e,
        0x1dc5e1b35e18a5e1615e1385e10f5e0e65e0bd5e0955e06c5e0445e01c5dff35,
        0xdfcb5dfa35df7b5df545df2c5df045dedd5deb65de8e5de675de405de195ddf2,
        0x5ddcc5dda55dd7e5dd585dd315dd0b5dce55dcbf5dc995dc735dc4d5dc285dc0,
        0x25dbdc5dbb75db925db6d5db485db225dafe5dad95dab45da8f5da6b5da465da,
        0x225d9fe5d9da5d9b65d9925d96e5d94a5d9265d9035d8df5d8bc5d8995d8755d,
        0x8525d82f5d80c5d7ea5d7c75d7a45d7825d75f5d73d5d71b5d6f85d6d65d6b45,
        0xd6925d6715d64f5d62d5d60c5d5ea5d5c95d5a85d5865d5655d5445d5235d502,
        0x5d4e25d4c15d4a15d4805d4605d43f5d41f5d3ff5d3df5d3bf5d39f5d3805d36,
        0x05d3405d3215d3015d2e25d2c35d2a45d2855d2665d2475d2285d2095d1eb5d1,
        0xcc5d1ae5d1905d1715d1535d1355d1175d0f95d0db5d0be5d0a05d0825d0655d,
        0x0475d02a5d00d5cff05cfd35cfb65cf995cf7c5cf5f5cf435cf265cf0a5ceed5,
        0xced15ceb55ce995ce7d5ce615ce455ce295ce0d5cdf25cdd65cdbb5cd9f5cd84,
        0x5cd695cd4e5cd335cd185ccfd5cce25ccc85ccad5cc935cc785cc5e5cc435cc2,
        0x95cc0f5cbf55cbdb5cbc15cba85cb8e5cb745cb5b5cb415cb285cb0f5caf65ca,
        0xdc5cac35caaa5ca925ca795ca605ca475ca2f5ca165c9fe5c9e65c9ce5c9b65c,
        0x99d5c9865c96e5c9565c93e5c9265c90f5c8f75c8e05c8c95c8b25c89a5c8835,
        0xc86c5c8555c83f5c8285c8115c7fb5c7e45c7ce5c7b75c7a15c78b5c7755c75f,
        0x5c7495c7335c71d5c7085c6f25c6dd5c6c75c6b25c69d5c6875c6725c65d5c64,
        0x85c6335c61f5c60a5c5f55c5e15c5cc5c5b85c5a45c58f5c57b5c5675c5535c5,
        0x3f5c52b5c5185c5045c4f15c4dd5c4ca5c4b65c4a35c4905c47d5c46a5c4575c,
        0x4445c4315c41e5c40c5c3f95c3e75c3d55c3c25c3b05c39e5c38c5c37a5c3685,
        0xc3565c3445c3335c3215c3105c2fe5c2ed5c2dc5c2cb5c2ba5c2a95c2985c287,
        0x5c2765c2655c2555c2445c2345c2245c2135c2035c1f35c1e35c1d35c1c35c1b,
        0x35c1a45c1945c1855c1755c1665c1565c1475c1385c1295c11a5c10b5c0fc5c0,
        0xee5c0df5c0d05c0c25c0b45c0a55c0975c0895c07b5c06d5c05f5c0515c0435c,
        0x0365c0285c01b5c00d5c0005bff35bfe65bfd85bfcb5bfbf5bfb25bfa55bf985,
        0xbf8c5bf7f5bf735bf665bf5a5bf4e5bf425bf365bf2a5bf1e5bf125bf075befb,
        0x5bef05bee45bed95bece5bec25beb75beac5bea15be975be8c5be815be775be6,
        0xc5be625be575be4d5be435be395be2f5be255be1b5be115be085bdfe5bdf55bd,
        0xeb5bde25bdd95bdd05bdc75bdbe5bdb55bdac5bda35bd9b5bd925bd8a5bd815b,
        0xd795bd715bd695bd615bd595bd515bd495bd415bd3a5bd325bd2b5bd245bd1c5,
        0xbd155bd0e5bd075bd005bcf95bcf35bcec5bce65bcdf5bcd95bcd35bccc5bcc6,
        0x5bcc05bcba5bcb55bcaf5bca95bca45bc9e5bc995bc945bc8e5bc895bc845bc7,
        0xf5bc7a5bc765bc715bc6d5bc685bc645bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc415bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 144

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
        checkHeight grid (reachTick 79 144) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 144 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 144 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 144 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 144 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 144 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P144
