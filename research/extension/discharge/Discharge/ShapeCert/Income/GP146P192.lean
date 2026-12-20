import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffc77ff177fdd77fc377fa077f7777f4677f0e77ecf77e8977e3d77de,
        0xa77d9177d3277ccd77c6377bf377b7f77b0577a8777a047797e778f477865777,
        0xd37773f776a77760c7756e774ce7742c77389772e37723b77192770e87703c76,
        0xf8f76ee276e3376d8476cd476c2476b7476ac376a1276961768af767fe7674d7,
        0x669c765ec7653c7648c763dc7632d7627f761d1761247607775fcb75f1f75e75,
        0x75dcb75d2175c7975bd175b2a75a84759df7593b75897757f475753756b27561,
        0x275572754d4754377539a752ff75264751cb751327509a7500374f6c74ed774e,
        0x4374daf74d1d74c8b74bfa74b6a74adb74a4d749c074934748a87481d7479374,
        0x70a74682745fb74574744ee74469743e574362742df7425e741dd7415d740dd7,
        0x405e73fe173f6373ee773e6b73df073d7673cfd73c8473c0c73b9473b1e73aa7,
        0x73a32739be7394a738d673863737f1737807370f7369f73630735c173553734e,
        0x5734787340c733a073335732ca73260731f67318d73125730bd7305672fef72f,
        0x8972f2472ebf72e5a72df672d9272d3072ccd72c6b72c0a72ba972b4872ae872,
        0xa8972a2a729cb7296d72910728b272856727fa7279e72743726e87268d726337,
        0x25da7258172528724d07247872421723ca723737231d722c7722727221d721c8,
        0x7217472120720cd7207a7202771fd571f8371f3171ee071e8f71e3f71def71d9,
        0xf71d5071d0171cb271c6471c1671bc871b7b71b2e71ae171a9571a49719fd719,
        0xb2719677191c718d2718887183e717f5717ac717637171a716d27168a7164371,
        0x5fb715b47156d71527714e17149b7145571410713cb7138671342712fd712b97,
        0x127671232711ef711ac7116a71127710e5710a3710627102070fdf70f9e70f5e,
        0x70f1d70edd70e9d70e5e70e1e70ddf70da070d6270d2370ce570ca770c6970c2,
        0xc70bef70bb270b7570b3870afc70ac070a8470a4870a0c709d1709967095b709,
        0x20708e6708ac7087270838707fe707c57078c707537071a706e1706a97067070,
        0x63870601705c9705927055a70523704ec704b67047f7044970413703dd703a77,
        0x03717033c70307702d27029d7026870234701ff701cb701977016470130700fc,
        0x700c97009670063700306fffe6ffcb6ff996ff676ff356ff036fed16fea06fe6,
        0xf6fe3d6fe0c6fddc6fdab6fd7a6fd4a6fd1a6fcea6fcba6fc8a6fc5a6fc2b6fb,
        0xfc6fbcc6fb9d6fb6f6fb406fb116fae36fab56fa866fa586fa2b6f9fd6f9cf6f,
        0x9a26f9756f9476f91a6f8ed6f8c16f8946f8686f83b6f80f6f7e36f7b76f78b6,
        0xf7606f7346f7096f6de6f6b26f6876f65d6f6326f6076f5dd6f5b26f5886f55e,
        0x6f5346f50a6f4e16f4b76f48d6f4646f43b6f4126f3e96f3c06f3976f36f6f34,
        0x66f31e6f2f56f2cd6f2a56f27d6f2556f22e6f2066f1df6f1b76f1906f1696f1,
        0x426f11b6f0f46f0ce6f0a76f0816f05a6f0346f00e6efe86efc26ef9c6ef776e,
        0xf516ef2c6ef066eee16eebc6ee976ee726ee4d6ee286ee046eddf6edbb6ed966,
        0xed726ed4e6ed2a6ed066ece26ecbf6ec9b6ec786ec546ec316ec0e6ebeb6ebc8,
        0x6eba56eb826eb5f6eb3d6eb1a6eaf86ead56eab36ea916ea6f6ea4d6ea2b6ea0,
        0x96e9e86e9c66e9a56e9836e9626e9416e9206e8ff6e8de6e8bd6e89c6e87c6e8,
        0x5b6e83a6e81a6e7fa6e7da6e7b96e7996e77a6e75a6e73a6e71a6e6fb6e6db6e,
        0x6bc6e69c6e67d6e65e6e63f6e6206e6016e5e26e5c36e5a56e5866e5686e5496,
        0xe52b6e50d6e4ef6e4d16e4b36e4956e4776e4596e43b6e41e6e4006e3e36e3c6,
        0x6e3a86e38b6e36e6e3516e3346e3176e2fa6e2de6e2c16e2a46e2886e26c6e24,
        0xf6e2336e2176e1fb6e1df6e1c36e1a76e18b6e16f6e1546e1386e11d6e1016e0,
        0xe66e0cb6e0b06e0956e0796e05e6e0446e0296e00e6dff36dfd96dfbe6dfa46d,
        0xf896df6f6df556df3b6df216df076deed6ded36deb96de9f6de866de6c6de526,
        0xde396de206de066dded6ddd46ddbb6dda26dd896dd706dd576dd3e6dd256dd0d,
        0x6dcf46dcdc6dcc36dcab6dc936dc7a6dc626dc4a6dc326dc1a6dc026dbeb6dbd,
        0x36dbbb6dba36db8c6db746db5d6db466db2e6db176db006dae96dad26dabb6da,
        0xa46da8d6da766da5f6da496da326da1c6da056d9ef6d9d86d9c26d9ac6d9966d,
        0x9806d96a6d9546d93e6d9286d9126d8fc6d8e76d8d16d8bc6d8a66d8916d87b6,
        0xd8666d8516d83c6d8276d8126d7fd6d7e86d7d36d7be6d7a96d7956d7806d76b,
        0x6d7576d7426d72e6d71a6d7066d6f16d6dd6d6c96d6b56d6a16d68d6d6796d66,
        0x66d6526d63e6d62b6d6176d6036d5f06d5dd6d5c96d5b66d5a36d5906d57d6d5,
        0x6a6d5576d5446d5316d51e6d50b6d4f86d4e66d4d36d4c16d4ae6d49c6d4896d,
        0x4776d4656d4536d4416d42f6d41d6d40b6d3f96d3e76d3d56d3c36d3b26d3a06,
        0xd38e6d37d6d36b6d35a6d3496d3376d3266d3156d3046d2f36d2e26d2d16d2c0,
        0x6d2af6d29e6d28d6d27d6d26c6d25b6d24b6d23a6d22a6d21a6d2096d1f96d1e,
        0x96d1d96d1c96d1b86d1a86d1996d1896d1796d1696d1596d14a6d13a6d12a6d1,
        0x1b6d10b6d0fc6d0ed6d0dd6d0ce6d0bf6d0b06d0a16d0926d0836d0746d0656d,
        0x0566d0476d0386d02a6d01b6d00d6cffe6cff06cfe16cfd36cfc46cfb66cfa86,
        0xcf9a6cf8c6cf7e6cf706cf626cf546cf466cf386cf2a6cf1d6cf0f6cf026cef4,
        0x6cee66ced96cecc6cebe6ceb16cea46ce976ce8a6ce7c6ce6f6ce626ce566ce4,
        0x96ce3c6ce2f6ce226ce166ce096cdfd6cdf06cde46cdd76cdcb6cdbe6cdb26cd,
        0xa66cd9a6cd8e6cd826cd766cd6a6cd5e6cd526cd466cd3a6cd2f6cd236cd176c,
        0xd0c6cd006ccf56ccea6ccde6ccd36ccc86ccbc6ccb16cca66cc9b6cc906cc856,
        0xcc7a6cc6f6cc656cc5a6cc4f6cc456cc3a6cc2f6cc256cc1a6cc106cc066cbfb,
        0x6cbf16cbe76cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb976cb8e6cb846cb7,
        0xa6cb716cb676cb5e6cb546cb4b6cb416cb386cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca9a6c,
        0xa916ca896ca816ca796ca716ca686ca606ca586ca516ca496ca416ca396ca316,
        0xca2a6ca226ca1a6ca136ca0c6ca046c9fd6c9f56c9ee6c9e76c9e06c9d96c9d2,
        0x6c9cb6c9c46c9bd6c9b66c9af6c9a86c9a26c99b6c9946c98e6c9876c9816c97,
        0xb6c9746c96e6c9686c9616c95b6c9556c94f6c9496c9436c93d6c9386c9326c9,
        0x2c6c9266c9216c91b6c9166c9106c90b6c9066c9006c8fb6c8f66c8f16c8ec6c,
        0x8e66c8e26c8dd6c8d86c8d36c8ce6c8c96c8c56c8c06c8bc6c8b76c8b36c8ae6,
        0xc8aa6c8a56c8a16c89d6c8996c8956c8916c88d6c8896c8856c8816c87d6c87a,
        0x6c8766c8726c86f6c86b6c8686c8656c8616c85e6c85b6c8586c8546c8516c84,
        0xe6c84b6c8496c8466c8436c8406c83e6c83b6c8386c8366c8336c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffe77ff677fe777fd077fb177f8c77f5e77f2a77eef77eac77e6377e1377db,
        0xe77d6277d0077c9877c2b77bb977b4277ac677a45779c177939778ac7781c777,
        0x89776f277659775bd7751e7747d773da773357728f771e67713c7709276fe576,
        0xf3876e8a76ddb76d2c76c7c76bcc76b1b76a6a769b97690876856767a5766f47,
        0x664476593764e37643476384762d6762277617a760cd7602075f7575eca75e1f,
        0x75d7675ccd75c2575b7d75ad775a317598c758e875845757a37570275661755c,
        0x27552375485753e87534c752b1752177517e750e57504e74fb774f2274e8d74d,
        0xf974d6674cd474c4374bb274b2374a9474a067497a748ee74862747d87474f74,
        0x6c67463e745b774531744ac74427743a3743217429e7421d7419c7411d7409e7,
        0x401f73fa273f2573ea973e2e73db373d3973cc073c4873bd073b5973ae273a6d,
        0x739f873983739107389d7382a737b973748736d773667735f87358a7351c734a,
        0xe73442733d67336a732ff732957322b731c273159730f17308a7302372fbc72f,
        0x5672ef172e8c72e2872dc472d6172cfe72c9c72c3a72bd972b7872b1872ab872,
        0xa59729fa7299c7293e728e17288472828727cc7277072715726ba72660726067,
        0x25ad72554724fc724a47244c723f57239e72348722f27229c72247721f27219e,
        0x7214a720f6720a37205071ffe71fac71f5a71f0971eb871e6771e1771dc771d7,
        0x771d2871cd971c8b71c3d71bef71ba271b5471b0871abb71a6f71a23719d8719,
        0x8d71942718f7718ad7186371819717d0717877173f716f6716ae716667161f71,
        0x5d8715917154a71504714be7147871433713ed713a8713647131f712db712987,
        0x125471211711ce7118b7114871106710c471082710417100070fbf70f7e70f3e,
        0x70efd70ebd70e7e70e3e70dff70dc070d8170d4270d0470cc670c8870c4b70c0,
        0xd70bd070b9370b5670b1a70ade70aa270a6670a2a709ef709b3709787093e709,
        0x03708c97088f708557081b707e1707a87076f70736706fd706c57068d7065470,
        0x61d705e5705ad705767053f70508704d17049a704647042e703f8703c27038c7,
        0x035770321702ec702b7702837024e7021a701e5701b17017d7014a70116700e3,
        0x700b07007c7004a700176ffe46ffb26ff806ff4e6ff1c6feea6feb96fe876fe5,
        0x66fe256fdf46fdc36fd936fd626fd326fd026fcd26fca26fc726fc436fc136fb,
        0xe46fbb56fb866fb576fb286fafa6facc6fa9d6fa6f6fa416fa146f9e66f9b86f,
        0x98b6f95e6f9316f9046f8d76f8aa6f87e6f8526f8256f7f96f7cd6f7a16f7766,
        0xf74a6f71f6f6f36f6c86f69d6f6726f6476f61d6f5f26f5c86f59d6f5736f549,
        0x6f51f6f4f56f4cc6f4a26f4796f44f6f4266f3fd6f3d46f3ab6f3836f35a6f33,
        0x26f3096f2e16f2b96f2916f2696f2426f21a6f1f26f1cb6f1a46f17d6f1556f1,
        0x2f6f1086f0e16f0ba6f0946f06d6f0476f0216effb6efd56efaf6ef896ef646e,
        0xf3e6ef196eef46eece6eea96ee846ee5f6ee3b6ee166edf16edcd6eda96ed846,
        0xed606ed3c6ed186ecf46ecd16ecad6ec896ec666ec436ec1f6ebfc6ebd96ebb6,
        0x6eb936eb716eb4e6eb2b6eb096eae66eac46eaa26ea806ea5e6ea3c6ea1a6e9f,
        0x96e9d76e9b56e9946e9736e9516e9306e90f6e8ee6e8cd6e8ad6e88c6e86b6e8,
        0x4b6e82a6e80a6e7ea6e7ca6e7a96e7896e76a6e74a6e72a6e70a6e6eb6e6cb6e,
        0x6ac6e68d6e66e6e64e6e62f6e6106e5f26e5d36e5b46e5956e5776e5596e53a6,
        0xe51c6e4fe6e4e06e4c26e4a46e4866e4686e44a6e42d6e40f6e3f26e3d46e3b7,
        0x6e39a6e37d6e35f6e3426e3266e3096e2ec6e2cf6e2b36e2966e27a6e25d6e24,
        0x16e2256e2096e1ed6e1d16e1b56e1996e17d6e1626e1466e12b6e10f6e0f46e0,
        0xd86e0bd6e0a26e0876e06c6e0516e0366e01b6e0016dfe66dfcc6dfb16df976d,
        0xf7c6df626df486df2e6df146defa6dee06dec66deac6de926de796de5f6de466,
        0xde2c6de136ddfa6dde06ddc76ddae6dd956dd7c6dd636dd4b6dd326dd196dd01,
        0x6dce86dcd06dcb76dc9f6dc876dc6e6dc566dc3e6dc266dc0e6dbf66dbdf6dbc,
        0x76dbaf6db986db806db696db516db3a6db236db0b6daf46dadd6dac66daaf6da,
        0x986da826da6b6da546da3d6da276da106d9fa6d9e46d9cd6d9b76d9a16d98b6d,
        0x9756d95f6d9496d9336d91d6d9076d8f26d8dc6d8c66d8b16d89b6d8866d8716,
        0xd85c6d8466d8316d81c6d8076d7f26d7dd6d7c86d7b46d79f6d78a6d7766d761,
        0x6d74d6d7386d7246d7106d6fb6d6e76d6d36d6bf6d6ab6d6976d6836d66f6d65,
        0xc6d6486d6346d6216d60d6d5fa6d5e66d5d36d5c06d5ac6d5996d5866d5736d5,
        0x606d54d6d53a6d5276d5156d5026d4ef6d4dd6d4ca6d4b86d4a56d4936d4806d,
        0x46e6d45c6d44a6d4386d4266d4146d4026d3f06d3de6d3cc6d3ba6d3a96d3976,
        0xd3866d3746d3636d3516d3406d32f6d31d6d30c6d2fb6d2ea6d2d96d2c86d2b7,
        0x6d2a66d2966d2856d2746d2646d2536d2436d2326d2226d2116d2016d1f16d1e,
        0x16d1d16d1c06d1b06d1a06d1916d1816d1716d1616d1516d1426d1326d1236d1,
        0x136d1046d0f46d0e56d0d66d0c66d0b76d0a86d0996d08a6d07b6d06c6d05d6d,
        0x04f6d0406d0316d0226d0146d0056cff76cfe86cfda6cfcc6cfbd6cfaf6cfa16,
        0xcf936cf856cf776cf696cf5b6cf4d6cf3f6cf316cf246cf166cf086cefb6ceed,
        0x6cee06ced26cec56ceb86ceaa6ce9d6ce906ce836ce766ce696ce5c6ce4f6ce4,
        0x26ce356ce296ce1c6ce0f6ce036cdf66cdea6cddd6cdd16cdc56cdb86cdac6cd,
        0xa06cd946cd886cd7c6cd706cd646cd586cd4c6cd406cd356cd296cd1d6cd126c,
        0xd066ccfb6ccef6cce46ccd96cccd6ccc26ccb76ccac6cca16cc966cc8b6cc806,
        0xcc756cc6a6cc5f6cc556cc4a6cc3f6cc356cc2a6cc206cc156cc0b6cc016cbf6,
        0x6cbec6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9c6cb926cb896cb7f6cb7,
        0x56cb6c6cb626cb596cb506cb466cb3d6cb346cb2a6cb216cb186cb0f6cb066ca,
        0xfd6caf46caeb6cae26cada6cad16cac86cac06cab76caaf6caa66ca9e6ca956c,
        0xa8d6ca856ca7d6ca756ca6c6ca646ca5c6ca546ca4d6ca456ca3d6ca356ca2e6,
        0xca266ca1e6ca176ca0f6ca086ca006c9f96c9f26c9eb6c9e36c9dc6c9d56c9ce,
        0x6c9c76c9c06c9b96c9b26c9ac6c9a56c99e6c9986c9916c98b6c9846c97e6c97,
        0x76c9716c96b6c9656c95e6c9586c9526c94c6c9466c9406c93b6c9356c92f6c9,
        0x296c9246c91e6c9196c9136c90e6c9086c9036c8fe6c8f86c8f36c8ee6c8e96c,
        0x8e46c8df6c8da6c8d56c8d06c8cc6c8c76c8c26c8be6c8b96c8b56c8b06c8ac6,
        0xc8a86c8a36c89f6c89b6c8976c8936c88f6c88b6c8876c8836c87f6c87c6c878,
        0x6c8746c8716c86d6c86a6c8666c8636c8606c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 192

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
        checkHeight grid (reachTick 146 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 192 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 192 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 192 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 192 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 192 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 192 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P192
