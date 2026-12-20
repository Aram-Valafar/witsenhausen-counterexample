import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P146

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006c7fc6c7ef6c7d96c7bb6c7946c7666c72f6c6f06c6a96c65a6c6036c5a,
        0x66c5416c4d56c4626c3e96c36a6c2e56c2596c1c86c1326c0976bff76bf536be,
        0xaa6bdfd6bd4c6bc976bbdf6bb246ba666b9a56b8e16b81c6b7536b6896b5bd6b,
        0x4ef6b4206b34f6b27d6b1aa6b0d66b0016af2c6ae556ad7f6aca76abd06aaf86,
        0xaa206a9486a8706a7986a6c06a5e86a5116a43a6a3636a28d6a1b76a0e26a00e,
        0x69f3969e6669d9369cc169bf069b1f69a4f69980698b2697e5697186964c6958,
        0x2694b7693ef693266925f69199690d36900f68f4b68e8968dc768d0768c4768b,
        0x8868aca68a0e6895268897687dd687246866c685b5684ff6844968395682e268,
        0x22f6817e680cd6801e67f6f67ec167e1467d6867cbd67c1367b6a67ac167a1a6,
        0x7973678ce6782967785676e26763f6759e674fd6745d673be6732067282671e6,
        0x6714a670af6701566f7b66ee366e4b66db466d1d66c8866bf366b5f66acb66a3,
        0x9669a76691566885667f566766666d76664a665bd66530664a5664196638f663,
        0x056627c661f46616c660e56605e65fd865f5365ecf65e4a65dc765d4465cc265,
        0xc4065bbf65b3f65abf65a3f659c165943658c565848657cb6574f656d4656596,
        0x55df65565654eb65473653fa653836530b652956521e651a965133650bf6504a,
        0x64fd764f6364ef164e7e64e0c64d9b64d2a64cba64c4a64bda64b6b64afc64a8,
        0xe64a20649b364946648da6486e64802647976472c646c264658645ee64585645,
        0x1d644b46444c643e56437e64317642b16424b641e5641806411b640b76405363,
        0xfef63f8c63f2963ec663e6463e0263da163d4063cdf63c7e63c1e63bbf63b5f6,
        0x3b0063aa163a43639e5639876392a638cd6387063814637b86375c63700636a5,
        0x6364b635f0635966353c634e26348963430633d86337f63327632cf632786322,
        0x1631ca631736311d630c7630716301c62fc762f7262f1d62ec962e7562e2162d,
        0xce62d7b62d2862cd562c8262c3062bde62b8d62b3b62aea62a9962a49629f962,
        0x9a86295962909628ba6286b6281c627cd6277f62731626e36269562648625fb6,
        0x25ae6256162515624c96247d62431623e66239a6234f62304622ba6226f62225,
        0x621db6219262148620ff620b66206d6202561fdc61f9461f4c61f0461ebd61e7,
        0x561e2e61de761da161d5a61d1461cce61c8861c4261bfd61bb861b7261b2e61a,
        0xe961aa461a6061a1c619d861994619516190e618cb618886184561802617c061,
        0x77e6173c616fa616b86167761636615f5615b46157361532614f2614b2614726,
        0x1432613f2613b36137461335612f6612b7612786123a611fb611bd6117f61142,
        0x61104610c7610896104c6100f60fd360f9660f5a60f1d60ee160ea560e6a60e2,
        0xe60df360db760d7c60d4160d0660ccc60c9160c5760c1d60be360ba960b6f60b,
        0x3560afc60ac360a8960a5060a18609df609a66096e60936608fe608c66088e60,
        0x8566081f607e7607b060779607426070c606d56069e6066860632605fc605c66,
        0x05906055a60525604ef604ba60485604506041b603e7603b26037e6034960315,
        0x602e1602ad6027a6024660212601df601ac601796014660113600e0600ae6007,
        0xb60049600175ffe55ffb35ff815ff4f5ff1e5feec5febb5fe8a5fe595fe285fd,
        0xf75fdc65fd965fd655fd355fd055fcd55fca55fc755fc455fc165fbe65fbb75f,
        0xb885fb595fb2a5fafb5facc5fa9e5fa6f5fa415fa125f9e45f9b65f9885f95b5,
        0xf92d5f8ff5f8d25f8a45f8775f84a5f81d5f7f05f7c35f7975f76a5f73e5f711,
        0x5f6e55f6b95f68d5f6615f6365f60a5f5de5f5b35f5885f55c5f5315f5065f4d,
        0xb5f4b15f4865f45b5f4315f4075f3dc5f3b25f3885f35e5f3345f30b5f2e15f2,
        0xb85f28e5f2655f23c5f2135f1ea5f1c15f1985f16f5f1475f11e5f0f65f0ce5f,
        0x0a55f07d5f0555f02e5f0065efde5efb75ef8f5ef685ef415ef1a5eef25eecc5,
        0xeea55ee7e5ee575ee315ee0a5ede45edbe5ed985ed715ed4c5ed265ed005ecda,
        0x5ecb55ec8f5ec6a5ec455ec1f5ebfa5ebd55ebb05eb8c5eb675eb425eb1e5eaf,
        0x95ead55eab15ea8d5ea695ea455ea215e9fd5e9d95e9b65e9925e96f5e94c5e9,
        0x295e9065e8e25e8c05e89d5e87a5e8575e8355e8125e7f05e7ce5e7ac5e7895e,
        0x7675e7465e7245e7025e6e05e6bf5e69d5e67c5e65b5e6395e6185e5f75e5d65,
        0xe5b65e5955e5745e5545e5335e5135e4f35e4d25e4b25e4925e4725e4525e433,
        0x5e4135e3f35e3d45e3b45e3955e3765e3575e3385e3195e2fa5e2db5e2bc5e29,
        0xd5e27f5e2605e2425e2245e2055e1e75e1c95e1ab5e18d5e1705e1525e1345e1,
        0x175e0f95e0dc5e0bf5e0a25e0845e0675e04a5e02e5e0115dff45dfd85dfbb5d,
        0xf9f5df825df665df4a5df2e5df125def65deda5debe5dea25de875de6b5de505,
        0xde345de195ddfe5dde35ddc85ddad5dd925dd775dd5c5dd425dd275dd0d5dcf2,
        0x5dcd85dcbe5dca45dc8a5dc705dc565dc3c5dc225dc095dbef5dbd65dbbc5dba,
        0x35db8a5db705db575db3e5db255db0d5daf45dadb5dac35daaa5da925da795da,
        0x615da495da315da195da015d9e95d9d15d9b95d9a25d98a5d9735d95b5d9445d,
        0x92d5d9155d8fe5d8e75d8d05d8ba5d8a35d88c5d8755d85f5d8495d8325d81c5,
        0xd8065d7ef5d7d95d7c35d7ae5d7985d7825d76c5d7575d7415d72c5d7165d701,
        0x5d6ec5d6d75d6c25d6ad5d6985d6835d66e5d65a5d6455d6315d61c5d6085d5f,
        0x45d5e05d5cc5d5b85d5a45d5905d57c5d5685d5555d5415d52e5d51a5d5075d4,
        0xf45d4e05d4cd5d4ba5d4a75d4955d4825d46f5d45d5d44a5d4385d4255d4135d,
        0x4015d3ef5d3dc5d3ca5d3b95d3a75d3955d3835d3725d3605d34f5d33d5d32c5,
        0xd31b5d30a5d2f95d2e85d2d75d2c65d2b55d2a55d2945d2845d2735d2635d252,
        0x5d2425d2325d2225d2125d2025d1f35d1e35d1d35d1c45d1b45d1a55d1955d18,
        0x65d1775d1685d1595d14a5d13b5d12c5d11e5d10f5d1005d0f25d0e35d0d55d0,
        0xc75d0b95d0ab5d09d5d08f5d0815d0735d0665d0585d04a5d03d5d0305d0225d,
        0x0155d0085cffb5cfee5cfe15cfd45cfc85cfbb5cfae5cfa25cf955cf895cf7d5,
        0xcf715cf655cf595cf4d5cf415cf355cf295cf1e5cf125cf075cefb5cef05cee5,
        0x5ceda5cecf5cec45ceb95ceae5cea35ce995ce8e5ce845ce795ce6f5ce655ce5,
        0xb5ce505ce465ce3d5ce335ce295ce1f5ce165ce0c5ce035cdf95cdf05cde75cd,
        0xde5cdd55cdcc5cdc35cdba5cdb25cda95cda05cd985cd905cd875cd7f5cd775c,
        0xd6f5cd675cd5f5cd585cd505cd485cd415cd395cd325cd2b5cd245cd1c5cd155,
        0xcd0e5cd085cd015ccfa5ccf45cced5cce75cce05ccda5ccd45ccce5ccc85ccc2,
        0x5ccbc5ccb65ccb15ccab5cca65cca05cc9b5cc965cc915cc8c5cc875cc825cc7,
        0xd5cc785cc745cc6f5cc6b5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4a5cc,
        0x475cc435cc405cc3c5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6c7fe6c7f56c7e46c7ca6c7a86c77d6c74a6c70f6c6cc6c6816c62f6c5d56c57,
        0x36c50b6c49c6c4266c3a96c3276c29f6c2116c17d6c0e56c0476bfa56befe6be,
        0x536bda46bcf16bc3b6bb816bac56ba056b9436b87e6b7b76b6ee6b6236b5566b,
        0x4876b3b76b2e66b2136b1406b06b6af966aec06ade96ad126ac3b6ab636aa8b6,
        0xa9b36a8db6a8036a72b6a6546a57c6a4a56a3ce6a2f86a2226a14c6a07769fa3,
        0x69ecf69dfc69d2a69c5869b8769ab7699e7699196984b6977e696b2695e76951,
        0xc694536938a692c2691fc691366907168fad68eea68e2868d6768ca668be768b,
        0x2968a6c689af688f46883968780686c76861068559684a4683ef6833b6828868,
        0x1d6681256807567fc667f1867e6a67dbe67d1367c6867bbe67b1567a6d679c66,
        0x79206787b677d66773367690675ee6754d674ad6740d6736f672d16723467198,
        0x670fc6706266fc866f2f66e9766dff66d6866cd266c3d66ba966b1566a82669e,
        0xf6695e668cd6683d667ad6671e666906660366576664ea6645f663d46634a662,
        0xc166238661b066128660a16601b65f9665f1165e8c65e0965d8565d0365c8165,
        0xc0065b7f65aff65a7f65a00659816590465886658096578d65711656966561c6,
        0x55a265528654af65436653be65347652d065259651e36516e650f96508565011,
        0x64f9d64f2a64eb764e4564dd464d6364cf264c8264c1264ba264b3464ac564a5,
        0x7649ea6497d64910648a464838647cc64761646f76468d64623645ba64551644,
        0xe86448064419643b16434a642e46427e64218641b36414e640e9640856402163,
        0xfbd63f5a63ef763e9563e3363dd163d7063d0f63cae63c4e63bee63b8f63b306,
        0x3ad163a7263a14639b663958638fb6389e63842637e66378a6372e636d363678,
        0x6361d635c3635696350f634b66345d63404633ab63353632fb632a46324c631f,
        0x56319f63148630f26309c6304762ff162f9c62f4862ef362e9f62e4b62df762d,
        0xa462d5162cfe62cac62c5962c0762bb662b6462b1362ac262a7162a21629d062,
        0x98162931628e16289262843627f5627a6627586270a626bc6266f62621625d46,
        0x25886253b624ef624a3624576240b623c0623756232a622df622956224a62200,
        0x621b76216d62124620da62092620496200061fb861f7061f2861ee161e9961e5,
        0x261e0b61dc461d7d61d3761cf161cab61c6561c2061bda61b9561b5061b0b61a,
        0xc761a8261a3e619fa619b6619736192f618ec618a96186661824617e16179f61,
        0x75d6171b616d9616986165661615615d4615936155361512614d261492614526,
        0x1412613d3613936135461315612d661297612596121b611dc6119e6116161123,
        0x610e5610a86106b6102e60ff160fb460f7860f3c60eff60ec360e8760e4c60e1,
        0x060dd560d9a60d5f60d2460ce960cae60c7460c3a60c0060bc660b8c60b5260b,
        0x1960adf60aa660a6d60a34609fb609c36098a609526091a608e2608aa6087260,
        0x83b60803607cc607956075e60727606f0606ba606836064d60617605e1605ab6,
        0x0575605406050a604d5604a06046b6043660401603cc60398603636032f602fb,
        0x602c760293602606022c601f9601c5601926015f6012c600fa600c7600946006,
        0x2600305fffe5ffcc5ff9a5ff685ff375ff055fed45fea25fe715fe405fe105fd,
        0xdf5fdae5fd7e5fd4d5fd1d5fced5fcbd5fc8d5fc5d5fc2e5fbfe5fbcf5fb9f5f,
        0xb705fb415fb125fae45fab55fa865fa585fa2a5f9fb5f9cd5f99f5f9715f9445,
        0xf9165f8e95f8bb5f88e5f8615f8345f8075f7da5f7ad5f7815f7545f7285f6fb,
        0x5f6cf5f6a35f6775f64b5f6205f5f45f5c95f59d5f5725f5475f51c5f4f15f4c,
        0x65f49b5f4715f4465f41c5f3f15f3c75f39d5f3735f3495f31f5f2f65f2cc5f2,
        0xa35f2795f2505f2275f1fe5f1d55f1ac5f1845f15b5f1325f10a5f0e25f0ba5f,
        0x0915f0695f0425f01a5eff25efca5efa35ef7c5ef545ef2d5ef065eedf5eeb85,
        0xee915ee6b5ee445ee1e5edf75edd15edab5ed855ed5f5ed395ed135eced5ecc7,
        0x5eca25ec7d5ec575ec325ec0d5ebe85ebc35eb9e5eb795eb555eb305eb0c5eae,
        0x75eac35ea9f5ea7b5ea575ea335ea0f5e9eb5e9c85e9a45e9815e95d5e93a5e9,
        0x175e8f45e8d15e8ae5e88b5e8695e8465e8245e8015e7df5e7bd5e79a5e7785e,
        0x7565e7355e7135e6f15e6d05e6ae5e68d5e66b5e64a5e6295e6085e5e75e5c65,
        0xe5a55e5855e5645e5435e5235e5035e4e25e4c25e4a25e4825e4625e4425e423,
        0x5e4035e3e45e3c45e3a55e3855e3665e3475e3285e3095e2ea5e2cb5e2ad5e28,
        0xe5e2705e2515e2335e2155e1f65e1d85e1ba5e19c5e17f5e1615e1435e1265e1,
        0x085e0eb5e0cd5e0b05e0935e0765e0595e03c5e01f5e0025dfe65dfc95dfad5d,
        0xf905df745df585df3c5df205df045dee85decc5deb05de945de795de5d5de425,
        0xde275de0b5ddf05ddd55ddba5dd9f5dd855dd6a5dd4f5dd355dd1a5dd005dce5,
        0x5dccb5dcb15dc975dc7d5dc635dc495dc2f5dc155dbfc5dbe25dbc95dbb05db9,
        0x65db7d5db645db4b5db325db195db005dae85dacf5dab65da9e5da855da6d5da,
        0x555da3d5da255da0d5d9f55d9dd5d9c55d9ad5d9965d97e5d9675d94f5d9385d,
        0x9215d90a5d8f35d8dc5d8c55d8ae5d8975d8815d86a5d8545d83d5d8275d8115,
        0xd7fb5d7e45d7ce5d7b85d7a35d78d5d7775d7625d74c5d7375d7215d70c5d6f7,
        0x5d6e15d6cc5d6b75d6a25d68e5d6795d6645d6505d63b5d6275d6125d5fe5d5e,
        0xa5d5d65d5c25d5ae5d59a5d5865d5725d55e5d54b5d5375d5245d5115d4fd5d4,
        0xea5d4d75d4c45d4b15d49e5d48b5d4795d4665d4535d4415d42e5d41c5d40a5d,
        0x3f85d3e55d3d35d3c25d3b05d39e5d38c5d37b5d3695d3575d3465d3355d3235,
        0xd3125d3015d2f05d2df5d2ce5d2be5d2ad5d29c5d28c5d27b5d26b5d25b5d24a,
        0x5d23a5d22a5d21a5d20a5d1fa5d1eb5d1db5d1cb5d1bc5d1ac5d19d5d18e5d17,
        0xf5d16f5d1605d1515d1425d1345d1255d1165d1085d0f95d0eb5d0dc5d0ce5d0,
        0xc05d0b25d0a45d0965d0885d07a5d06c5d05f5d0515d0445d0365d0295d01c5d,
        0x00f5d0015cff45cfe85cfdb5cfce5cfc15cfb55cfa85cf9c5cf8f5cf835cf775,
        0xcf6b5cf5f5cf535cf475cf3b5cf2f5cf245cf185cf0c5cf015cef65ceea5cedf,
        0x5ced45cec95cebe5ceb35cea95ce9e5ce935ce895ce7e5ce745ce6a5ce605ce5,
        0x55ce4b5ce415ce385ce2e5ce245ce1a5ce115ce075cdfe5cdf55cdec5cde25cd,
        0xd95cdd05cdc75cdbf5cdb65cdad5cda55cd9c5cd945cd8c5cd835cd7b5cd735c,
        0xd6b5cd635cd5b5cd545cd4c5cd455cd3d5cd365cd2e5cd275cd205cd195cd125,
        0xcd0b5cd045ccfe5ccf75ccf05ccea5cce45ccdd5ccd75ccd15cccb5ccc55ccbf,
        0x5ccb95ccb45ccae5cca85cca35cc9e5cc985cc935cc8e5cc895cc845cc7f5cc7,
        0xb5cc765cc715cc6d5cc695cc645cc605cc5c5cc585cc545cc505cc4c5cc495cc,
        0x455cc425cc3e5cc3b5cc385cc345cc315cc2e5cc2c5cc295cc265cc235cc215c,
        0xc1f5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 146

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
        checkHeight grid (reachTick 83 146) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 146 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 146 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 146 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 146 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 146 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P146
