import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fb787ea787cf787aa7877a78740786fc786ae78657785f67858d7851,
        0xc784a278421783987830878272781d6781347808d77fe177f3177e7c77dc377d,
        0x0677c4777b8577ac0779f87792f7786477797776c9775fb7752a7745a7738977,
        0x2b7771e5771137704176f6f76e9e76dcd76cfc76c2c76b5c76a8d769bf768f27,
        0x68257675a76690765c6764fe7643676370762ab761e7761257606375fa375ee4,
        0x75e2675d6a75cae75bf475b3b75a84759ce7591975865757b37570275652755a,
        0x3754f5754497539e752f57524c751a5750ff7505a74fb674f1474e7274dd274d,
        0x3374c9574bf974b5d74ac274a2974991748f974863747ce7473a746a77461574,
        0x583744f374464743d674349742bd74232741a77411e740967400e73f8873f027,
        0x3e7d73df973d7673cf473c7273bf273b7273af373a75739f87397b7390073885,
        0x7380a7379173718736a173629735b37353d734c873454733e07336d732fb7328,
        0x973219731a873139730ca7305c72fee72f8172f1472ea972e3e72dd372d6972d,
        0x0072c9772c2f72bc772b6072afa72a9472a2e729ca72965729017289e7283c72,
        0x7d97277872717726b672656725f67259772539724db7247d72420723c3723677,
        0x230b722b072255721fa721a072147720ee720957203d71fe571f8e71f3771ee1,
        0x71e8a71e3571ddf71d8b71d3671ce271c8e71c3b71be871b9671b4471af271aa,
        0x071a4f719ff719ae7195e7190f718c07187171822717d47178671739716ec716,
        0x9f7165371607715bb7156f71524714d97148f71445713fb713b1713687131f71,
        0x2d77128e71246711ff711b77117071129710e37109c710567101170fcb70f867,
        0x0f4170efd70eb970e7570e3170ded70daa70d6770d2570ce270ca070c5e70c1d,
        0x70bdb70b9a70b5970b1970ad870a9870a5870a19709d97099a7095b7091d708d,
        0xe708a07086270824707e7707a97076c70730706f3706b77067a7063f70603705,
        0xc77058c7055170516704db704a1704677042d703f3703b970380703477030e70,
        0x2d57029c702647022c701f4701bc701847014d70116700df700a8700717003b7,
        0x00056ffce6ff996ff636ff2d6fef86fec36fe8e6fe596fe246fdf06fdbc6fd87,
        0x6fd546fd206fcec6fcb96fc856fc526fc1f6fbed6fbba6fb886fb556fb236faf,
        0x16fac06fa8e6fa5d6fa2b6f9fa6f9c96f9996f9686f9376f9076f8d76f8a76f8,
        0x776f8476f8186f7e86f7b96f78a6f75b6f72c6f6fd6f6cf6f6a16f6726f6446f,
        0x6166f5e96f5bb6f58d6f5606f5336f5066f4d96f4ac6f47f6f4536f4266f3fa6,
        0xf3ce6f3a26f3766f34a6f31f6f2f36f2c86f29d6f2716f2476f21c6f1f16f1c6,
        0x6f19c6f1726f1486f11e6f0f46f0ca6f0a06f0776f04d6f0246effb6efd26efa,
        0x96ef806ef576ef2f6ef066eede6eeb66ee8d6ee656ee3e6ee166edee6edc76ed,
        0x9f6ed786ed516ed2a6ed036ecdc6ecb56ec8f6ec686ec426ec1b6ebf56ebcf6e,
        0xba96eb836eb5e6eb386eb136eaed6eac86eaa36ea7e6ea596ea346ea0f6e9ea6,
        0xe9c66e9a16e97d6e9596e9346e9106e8ec6e8c96e8a56e8816e85e6e83a6e817,
        0x6e7f46e7d06e7ad6e78a6e7686e7456e7226e7006e6dd6e6bb6e6986e6766e65,
        0x46e6326e6106e5ef6e5cd6e5ab6e58a6e5686e5476e5266e5056e4e46e4c36e4,
        0xa26e4816e4606e4406e41f6e3ff6e3de6e3be6e39e6e37e6e35e6e33e6e31e6e,
        0x2ff6e2df6e2bf6e2a06e2816e2616e2426e2236e2046e1e56e1c66e1a76e1896,
        0xe16a6e14c6e12d6e10f6e0f16e0d26e0b46e0966e0786e05a6e03d6e01f6e001,
        0x6dfe46dfc66dfa96df8c6df6f6df516df346df176defa6dede6dec16dea46de8,
        0x86de6b6de4f6de326de166ddfa6ddde6ddc26dda66dd8a6dd6e6dd526dd376dd,
        0x1b6dd006dce46dcc96dcae6dc926dc776dc5c6dc416dc266dc0c6dbf16dbd66d,
        0xbbb6dba16db866db6c6db526db386db1d6db036dae96dacf6dab56da9b6da826,
        0xda686da4e6da356da1b6da026d9e96d9cf6d9b66d99d6d9846d96b6d9526d939,
        0x6d9216d9086d8ef6d8d76d8be6d8a66d88d6d8756d85d6d8456d82d6d8146d7f,
        0xd6d7e56d7cd6d7b56d79d6d7866d76e6d7576d73f6d7286d7106d6f96d6e26d6,
        0xcb6d6b46d69d6d6866d66f6d6586d6426d62b6d6146d5fe6d5e76d5d16d5bb6d,
        0x5a46d58e6d5786d5626d54c6d5366d5206d50a6d4f46d4df6d4c96d4b36d49e6,
        0xd4886d4736d45e6d4486d4336d41e6d4096d3f46d3df6d3ca6d3b56d3a06d38c,
        0x6d3776d3626d34e6d3396d3256d3106d2fc6d2e86d2d46d2c06d2ab6d2976d28,
        0x36d2706d25c6d2486d2346d2216d20d6d1f96d1e66d1d36d1bf6d1ac6d1996d1,
        0x856d1726d15f6d14c6d1396d1266d1136d1016d0ee6d0db6d0c96d0b66d0a36d,
        0x0916d07f6d06c6d05a6d0486d0366d0236d0116cfff6cfed6cfdc6cfca6cfb86,
        0xcfa66cf956cf836cf716cf606cf4e6cf3d6cf2c6cf1b6cf096cef86cee76ced6,
        0x6cec56ceb46cea36ce926ce816ce716ce606ce4f6ce3f6ce2e6ce1e6ce0e6cdf,
        0xd6cded6cddd6cdcc6cdbc6cdac6cd9c6cd8c6cd7c6cd6d6cd5d6cd4d6cd3d6cd,
        0x2e6cd1e6cd0e6ccff6ccf06cce06ccd16ccc26ccb26cca36cc946cc856cc766c,
        0xc676cc586cc496cc3a6cc2c6cc1d6cc0e6cc006cbf16cbe36cbd46cbc66cbb86,
        0xcba96cb9b6cb8d6cb7f6cb716cb636cb556cb476cb396cb2b6cb1e6cb106cb02,
        0x6caf56cae76cada6cacc6cabf6cab16caa46ca976ca8a6ca7d6ca706ca626ca5,
        0x66ca496ca3c6ca2f6ca226ca156ca096c9fc6c9f06c9e36c9d76c9ca6c9be6c9,
        0xb26c9a56c9996c98d6c9816c9756c9696c95d6c9516c9456c9396c92d6c9226c,
        0x9166c90b6c8ff6c8f46c8e86c8dd6c8d16c8c66c8bb6c8b06c8a56c8996c88e6,
        0xc8836c8786c86e6c8636c8586c84d6c8436c8386c82d6c8236c8186c80e6c804,
        0x6c7f96c7ef6c7e56c7db6c7d06c7c66c7bc6c7b26c7a86c79f6c7956c78b6c78,
        0x16c7786c76e6c7646c75b6c7526c7486c73f6c7356c72c6c7236c71a6c7116c7,
        0x086c6ff6c6f66c6ed6c6e46c6db6c6d26c6ca6c6c16c6b86c6b06c6a76c69f6c,
        0x6976c68e6c6866c67e6c6756c66d6c6656c65d6c6556c64d6c6456c63e6c6366,
        0xc62e6c6266c61f6c6176c6106c6086c6016c5f96c5f26c5eb6c5e46c5dc6c5d5,
        0x6c5ce6c5c76c5c06c5b96c5b26c5ac6c5a56c59e6c5986c5916c58a6c5846c57,
        0xe6c5776c5716c56a6c5646c55e6c5586c5526c54c6c5466c5406c53a6c5346c5,
        0x2e6c5296c5236c51e6c5186c5126c50d6c5086c5026c4fd6c4f86c4f36c4ed6c,
        0x4e86c4e36c4de6c4d96c4d56c4d06c4cb6c4c66c4c26c4bd6c4b86c4b46c4b06,
        0xc4ab6c4a76c4a36c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47e6c47b,
        0x6c4776c4736c4706c46c6c4696c4656c4626c45f6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fd787f2787dd787bd787927875d7871e786d57868278626785c178554784d,
        0xf78461783dc78350782bd7822478185780e07803677f8877ed677e1f77d6477c,
        0xa677be577b2277a5b77993778c9777fd777307766177592774c1773f07731f77,
        0x24d7717b770a976fd776f0676e3576d6476c9376bc376af476a26769587688b7,
        0x67bf766f47662a765617649a763d37630d7624976185760c37600375f4375e85,
        0x75dc775d0b75c5175b9775adf75a2875973758be7580b7575a756a9755fa7554,
        0xc7549f753f475349752a0751f875152750ac7500874f6574ec374e2274d8274c,
        0xe474c4774baa74b0f74a75749dc74945748ae7481874783746f07465d745cc74,
        0x53b744ac7441d7438f7430374277741ec74163740da7405273fcb73f4473ebf7,
        0x3e3b73db773d3573cb373c3273bb273b3273ab473a36739b97393d738c273847,
        0x737ce73755736dc73665735ee73578735027348e7341a733a773334732c27325,
        0x1731e07317073101730937302572fb772f4b72ede72e7372e0872d9e72d3472c,
        0xcb72c6372bfb72b9372b2d72ac672a61729fc7299772933728d07286d7280a72,
        0x7a972747726e67268672626725c77256872509724ac7244e723f172395723397,
        0x22dd7228272228721cd721747211a720c1720697201171fba71f6271f0c71eb5,
        0x71e5f71e0a71db571d6071d0c71cb871c6571c1271bbf71b6c71b1b71ac971a7,
        0x871a27719d67198671937718e7718987184a717fb717ad7176071712716c5716,
        0x797162d715e1715957154a714ff714b47146a71420713d67138d71344712fb71,
        0x2b27126a71222711db711947114d71106710bf710797103470fee70fa970f647,
        0x0f1f70edb70e9770e5370e0f70dcc70d8970d4670d0370cc170c7f70c3d70bfc,
        0x70bbb70b7a70b3970af870ab870a7870a38709f9709ba7097b7093c708fd708b,
        0xf708817084370805707c87078b7074e70711706d5706987065c70621705e5705,
        0xaa7056e70533704f9704be704847044a70410703d67039d703637032a702f170,
        0x2b9702807024870210701d8701a07016970131700fa700c37008d70056700206,
        0xffe96ffb36ff7e6ff486ff136fedd6fea86fe736fe3f6fe0a6fdd66fda16fd6d,
        0x6fd3a6fd066fcd26fc9f6fc6c6fc396fc066fbd36fba16fb6f6fb3c6fb0a6fad,
        0x96faa76fa756fa446fa136f9e26f9b16f9806f9506f91f6f8ef6f8bf6f88f6f8,
        0x5f6f8306f8006f7d16f7a16f7726f7446f7156f6e66f6b86f6896f65b6f62d6f,
        0x5ff6f5d26f5a46f5776f5496f51c6f4ef6f4c26f4956f4696f43c6f4106f3e46,
        0xf3b86f38c6f3606f3346f3096f2dd6f2b26f2876f25c6f2316f2066f1dc6f1b1,
        0x6f1876f15d6f1336f1096f0df6f0b56f08b6f0626f0386f00f6efe66efbd6ef9,
        0x46ef6b6ef436ef1a6eef26eeca6eea16ee796ee516ee2a6ee026edda6edb36ed,
        0x8c6ed646ed3d6ed166ecef6ecc96eca26ec7b6ec556ec2f6ec086ebe26ebbc6e,
        0xb966eb716eb4b6eb256eb006eada6eab56ea906ea6b6ea466ea216e9fd6e9d86,
        0xe9b36e98f6e96b6e9466e9226e8fe6e8da6e8b76e8936e86f6e84c6e8286e805,
        0x6e7e26e7bf6e79c6e7796e7566e7336e7116e6ee6e6cc6e6aa6e6876e6656e64,
        0x36e6216e5ff6e5de6e5bc6e59a6e5796e5586e5366e5156e4f46e4d36e4b26e4,
        0x916e4716e4506e42f6e40f6e3ef6e3ce6e3ae6e38e6e36e6e34e6e32e6e30e6e,
        0x2ef6e2cf6e2b06e2906e2716e2526e2336e2136e1f46e1d66e1b76e1986e1796,
        0xe15b6e13c6e11e6e1006e0e16e0c36e0a56e0876e0696e04c6e02e6e0106dff3,
        0x6dfd56dfb86df9a6df7d6df606df436df266df096deec6decf6deb36de966de7,
        0x96de5d6de416de246de086ddec6ddd06ddb46dd986dd7c6dd606dd456dd296dd,
        0x0d6dcf26dcd76dcbb6dca06dc856dc6a6dc4f6dc346dc196dbfe6dbe36dbc96d,
        0xbae6db946db796db5f6db456db2a6db106daf66dadc6dac26daa86da8f6da756,
        0xda5b6da426da286da0f6d9f56d9dc6d9c36d9aa6d9916d9786d95f6d9466d92d,
        0x6d9146d8fc6d8e36d8ca6d8b26d8996d8816d8696d8516d8396d8206d8086d7f,
        0x16d7d96d7c16d7a96d7916d77a6d7626d74b6d7336d71c6d7056d6ee6d6d66d6,
        0xbf6d6a86d6916d67b6d6646d64d6d6366d6206d6096d5f36d5dc6d5c66d5af6d,
        0x5996d5836d56d6d5576d5416d52b6d5156d4ff6d4ea6d4d46d4be6d4a96d4936,
        0xd47e6d4686d4536d43e6d4296d4136d3fe6d3e96d3d46d3c06d3ab6d3966d381,
        0x6d36d6d3586d3436d32f6d31b6d3066d2f26d2de6d2ca6d2b56d2a16d28d6d27,
        0xa6d2666d2526d23e6d22a6d2176d2036d1f06d1dc6d1c96d1b56d1a26d18f6d1,
        0x7c6d1696d1566d1436d1306d11d6d10a6d0f76d0e56d0d26d0bf6d0ad6d09a6d,
        0x0886d0756d0636d0516d03f6d02d6d01a6d0086cff66cfe56cfd36cfc16cfaf6,
        0xcf9d6cf8c6cf7a6cf696cf576cf466cf346cf236cf126cf016cef06cede6cecd,
        0x6cebc6ceac6ce9b6ce8a6ce796ce686ce586ce476ce376ce266ce166ce056cdf,
        0x56cde56cdd56cdc46cdb46cda46cd946cd846cd746cd656cd556cd456cd356cd,
        0x266cd166cd076ccf76cce86ccd96ccc96ccba6ccab6cc9c6cc8d6cc7e6cc6f6c,
        0xc606cc516cc426cc336cc246cc166cc076cbf96cbea6cbdc6cbcd6cbbf6cbb16,
        0xcba26cb946cb866cb786cb6a6cb5c6cb4e6cb406cb326cb246cb176cb096cafb,
        0x6caee6cae06cad36cac56cab86caab6ca9e6ca906ca836ca766ca696ca5c6ca4,
        0xf6ca426ca356ca296ca1c6ca0f6ca026c9f66c9e96c9dd6c9d06c9c46c9b86c9,
        0xab6c99f6c9936c9876c97b6c96f6c9636c9576c94b6c93f6c9336c9286c91c6c,
        0x9106c9056c8f96c8ee6c8e26c8d76c8cc6c8c06c8b56c8aa6c89f6c8946c8896,
        0xc87e6c8736c8686c85d6c8536c8486c83d6c8336c8286c81e6c8136c8096c7fe,
        0x6c7f46c7ea6c7e06c7d66c7cb6c7c16c7b76c7ad6c7a46c79a6c7906c7866c77,
        0xc6c7736c7696c7606c7566c74d6c7436c73a6c7316c7286c71e6c7156c70c6c7,
        0x036c6fa6c6f16c6e86c6e06c6d76c6ce6c6c56c6bd6c6b46c6ac6c6a36c69b6c,
        0x6926c68a6c6826c67a6c6716c6696c6616c6596c6516c6496c6416c63a6c6326,
        0xc62a6c6236c61b6c6136c60c6c6046c5fd6c5f66c5ee6c5e76c5e06c5d96c5d2,
        0x6c5cb6c5c46c5bd6c5b66c5af6c5a86c5a26c59b6c5946c58e6c5876c5816c57,
        0xa6c5746c56e6c5676c5616c55b6c5556c54f6c5496c5436c53d6c5376c5316c5,
        0x2c6c5266c5206c51b6c5156c5106c50a6c5056c5006c4fa6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4cd6c4c96c4c46c4bf6c4bb6c4b66c4b26c4ad6,
        0xc4a96c4a56c4a06c49c6c4986c4946c4906c48c6c4886c4846c4806c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4606c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c43f6c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 194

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
        checkHeight grid (reachTick 145 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 194 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 194 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 194 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 194 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 194 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 194 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P194
