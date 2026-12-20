import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fe763f8763ee763df763cd763b77639d7637f7635d763387630e762e,
        0x1762b17627d762457620a761cc7618a76145760fd760b3760657601575fc175f,
        0x6b75f1375eb875e5b75dfb75d9975d3675cd075c6875bff75b9375b2675ab875,
        0xa47759d675963758ef75879758037578b75712756997561e755a375527754aa7,
        0x542d753af75330752b175232751b275132750b17503074fb074f2e74ead74e2c,
        0x74daa74d2974ca774c2574ba474b2274aa174a207499e7491e7489d7481c7479,
        0xc7471b7469c7461c7459c7451d7449f74420743a274324742a77422a741ad741,
        0x31740b57403a73fbf73f4473eca73e5073dd773d5e73ce573c6d73bf673b7f73,
        0xb0873a9273a1c739a773932738be7384a737d673764736f17367f7360e7359d7,
        0x352c734bc7344d733de7336f733017329373226731ba7314e730e2730777300c,
        0x72fa272f3872ece72e6672dfd72d9572d2e72cc772c6072bfa72b9472b2f72ac,
        0xa72a6672a027299f7293c728d97287772815727b472753726f37269372634725,
        0xd57257672518724ba7245c723ff723a372346722eb7228f72234721da7217f72,
        0x126720cc720737201b71fc271f6a71f1371ebc71e6571e0f71db971d6371d0e7,
        0x1cb971c6471c1071bbc71b6871b1571ac371a7071a1e719cc7197b7192a718d9,
        0x7188871838717e9717997174a716fb716ad7165f71611715c37157671529714d,
        0xd7149071444713f9713ad7136271318712cd7128371239711ef711a67115d711,
        0x14710cc710847103c70ff470fad70f6670f1f70ed970e9270e4c70e0770dc170,
        0xd7c70d3770cf370cae70c6a70c2670be370b9f70b5c70b1970ad770a9470a527,
        0x0a10709ce7098d7094c7090b708ca7088a7084a7080a707ca7078a7074b7070c,
        0x706cd7068f7065070612705d470596705597051c704de704a27046570429703e,
        0xc703b07037570339702fe702c2702877024d70212701d87019d701647012a700,
        0xf0700b77007e700457000c6ffd36ff9b6ff636ff2b6fef36febb6fe846fe4c6f,
        0xe156fdde6fda76fd716fd3b6fd046fcce6fc986fc636fc2d6fbf86fbc36fb8e6,
        0xfb596fb246faf06fabc6fa886fa546fa206f9ec6f9b96f9856f9526f91f6f8ed,
        0x6f8ba6f8876f8556f8236f7f16f7bf6f78d6f75c6f72b6f6f96f6c86f6976f66,
        0x76f6366f6056f5d56f5a56f5756f5456f5156f4e66f4b66f4876f4586f4296f3,
        0xfa6f3cb6f39d6f36f6f3406f3126f2e46f2b66f2896f25b6f22d6f2006f1d36f,
        0x1a66f1796f14c6f1206f0f36f0c76f09b6f06f6f0436f0176efeb6efbf6ef946,
        0xef696ef3d6ef126eee76eebd6ee926ee676ee3d6ee136ede86edbe6ed946ed6b,
        0x6ed416ed176ecee6ecc46ec9b6ec726ec496ec206ebf76ebcf6eba66eb7e6eb5,
        0x66eb2d6eb056eade6eab66ea8e6ea666ea3f6ea186e9f06e9c96e9a26e97b6e9,
        0x546e92e6e9076e8e16e8ba6e8946e86e6e8486e8226e7fc6e7d66e7b06e78b6e,
        0x7666e7406e71b6e6f66e6d16e6ac6e6876e6626e63e6e6196e5f56e5d16e5ac6,
        0xe5886e5646e5416e51d6e4f96e4d56e4b26e48f6e46b6e4486e4256e4026e3df,
        0x6e3bc6e3996e3776e3546e3326e3106e2ed6e2cb6e2a96e2876e2656e2436e22,
        0x26e2006e1df6e1bd6e19c6e17b6e15a6e1386e1186e0f76e0d66e0b56e0956e0,
        0x746e0546e0336e0136dff36dfd36dfb36df936df736df536df346df146def56d,
        0xed56deb66de976de786de586de3a6de1b6ddfc6dddd6ddbe6dda06dd816dd636,
        0xdd456dd266dd086dcea6dccc6dcae6dc916dc736dc556dc386dc1a6dbfd6dbdf,
        0x6dbc26dba56db886db6b6db4e6db316db146daf76dadb6dabe6daa26da856da6,
        0x96da4d6da306da146d9f86d9dc6d9c06d9a56d9896d96d6d9526d9366d91b6d8,
        0xff6d8e46d8c96d8ae6d8936d8786d85d6d8426d8276d80c6d7f26d7d76d7bd6d,
        0x7a26d7886d76e6d7546d7396d71f6d7056d6eb6d6d26d6b86d69e6d6846d66b6,
        0xd6516d6386d61f6d6056d5ec6d5d36d5ba6d5a16d5886d56f6d5566d53d6d525,
        0x6d50c6d4f36d4db6d4c36d4aa6d4926d47a6d4626d44a6d4326d41a6d4026d3e,
        0xa6d3d26d3ba6d3a36d38b6d3746d35c6d3456d32e6d3166d2ff6d2e86d2d16d2,
        0xba6d2a36d28c6d2766d25f6d2486d2326d21b6d2056d1ee6d1d86d1c26d1ab6d,
        0x1956d17f6d1696d1536d13d6d1276d1126d0fc6d0e66d0d16d0bb6d0a66d0906,
        0xd07b6d0666d0506d03b6d0266d0116cffc6cfe76cfd26cfbd6cfa96cf946cf7f,
        0x6cf6b6cf566cf426cf2d6cf196cf056cef16cedc6cec86ceb46cea06ce8c6ce7,
        0x86ce656ce516ce3d6ce2a6ce166ce036cdef6cddc6cdc86cdb56cda26cd8f6cd,
        0x7c6cd686cd556cd436cd306cd1d6cd0a6ccf76cce56ccd26ccc06ccad6cc9b6c,
        0xc886cc766cc646cc516cc3f6cc2d6cc1b6cc096cbf76cbe56cbd46cbc26cbb06,
        0xcb9e6cb8d6cb7b6cb6a6cb586cb476cb366cb246cb136cb026caf16cae06cacf,
        0x6cabe6caad6ca9c6ca8b6ca7b6ca6a6ca596ca496ca386ca286ca186ca076c9f,
        0x76c9e76c9d76c9c66c9b66c9a66c9966c9866c9776c9676c9576c9476c9386c9,
        0x286c9196c9096c8fa6c8ea6c8db6c8cc6c8bc6c8ad6c89e6c88f6c8806c8716c,
        0x8626c8536c8446c8366c8276c8186c80a6c7fb6c7ed6c7de6c7d06c7c26c7b36,
        0xc7a56c7976c7896c77b6c76d6c75f6c7516c7436c7356c7276c71a6c70c6c6fe,
        0x6c6f16c6e36c6d66c6c86c6bb6c6ae6c6a16c6936c6866c6796c66c6c65f6c65,
        0x26c6456c6386c62c6c61f6c6126c6066c5f96c5ed6c5e06c5d46c5c76c5bb6c5,
        0xaf6c5a26c5966c58a6c57e6c5726c5666c55a6c54e6c5426c5376c52b6c51f6c,
        0x5146c5086c4fd6c4f16c4e66c4da6c4cf6c4c46c4b96c4ad6c4a26c4976c48c6,
        0xc4816c4766c46b6c4616c4566c44b6c4416c4366c42b6c4216c4166c40c6c402,
        0x6c3f76c3ed6c3e36c3d96c3cf6c3c56c3bb6c3b16c3a76c39d6c3936c3896c38,
        0x06c3766c36d6c3636c3596c3506c3476c33d6c3346c32b6c3226c3186c30f6c3,
        0x066c2fd6c2f46c2ec6c2e36c2da6c2d16c2c86c2c06c2b76c2af6c2a66c29e6c,
        0x2956c28d6c2856c27d6c2746c26c6c2646c25c6c2546c24c6c2446c23d6c2356,
        0xc22d6c2256c21e6c2166c20f6c2076c2006c1f96c1f16c1ea6c1e36c1dc6c1d5,
        0x6c1cd6c1c76c1c06c1b96c1b26c1ab6c1a46c19e6c1976c1906c18a6c1836c17,
        0xd6c1776c1706c16a6c1646c15e6c1576c1516c14b6c1456c13f6c13a6c1346c1,
        0x2e6c1286c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b46c0af6,
        0xc0ab6c0a76c0a26c09e6c09a6c0966c0926c08e6c08a6c0866c0826c07e6c07a,
        0x6c0776c0736c0706c06c6c0696c0656c0626c05f6c05b6c0586c0556c0526c04,
        0xf6c04c6c0496c0466c0436c0416c03e6c03b6c0396c0366c0346c0316c02f6c0,
        0x2d6c02a6c0286c0266c0246c0226c0206c01e6c01c6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763ff763fb763f3763e7763d6763c2763aa7638e7636e7634b76323762f8762c,
        0x9762977626176227761eb761ab7616876121760d87608c7603d75feb75f9675f,
        0x3f75ee575e8975e2b75dca75d6775d0375c9c75c3375bc975b5c75aef75a7f75,
        0xa0e7599c75929758b47583e757c77574e756d57565b755e075565754e87546b7,
        0x53ed7536f752f175271751f275172750f17507174ff074f6f74eee74e6c74deb,
        0x74d6974ce874c6674be474b6374ae174a60749df7495e748dd7485c747dc7475,
        0xb746db7465b745dc7455d744de7445f743e174363742e574268741eb7416f740,
        0xf37407773ffc73f8173f0773e8d73e1373d9a73d2173ca973c3173bba73b4373,
        0xacd73a57739e17396c738f873884738107379d7372a736b873646735d5735647,
        0x34f47348473415733a673338732ca7325d731f07318373118730ac7304172fd7,
        0x72f6d72f0372e9a72e3172dc972d6172cfa72c9372c2d72bc772b6272afd72a9,
        0x872a34729d07296d7290a728a872846727e57278472723726c37266372604725,
        0xa572547724e97248b7242e723d17237472318722bd7226272207721ac7215272,
        0x0f9720a07204771fee71f9671f3f71ee771e9071e3a71de371d8e71d3871ce37,
        0x1c8e71c3a71be671b9271b3f71aec71a9971a47719f5719a37195271901718b1,
        0x7186071810717c17177171723716d47168671638715ea7159d7155071503714b,
        0x67146a7141e713d3713887133d712f2712a87125e71214711cb7118271139710,
        0xf0710a8710607101870fd170f8970f4270efc70eb570e6f70e2970de470d9f70,
        0xd5a70d1570cd070c8c70c4870c0470bc170b7e70b3b70af870ab570a7370a317,
        0x09ef709ae7096c7092b708eb708aa7086a7082a707ea707aa7076b7072c706ed,
        0x706ae7066f70631705f3705b5705787053a704fd704c070483704477040a703c,
        0xe70392703577031b702e0702a57026a7022f701f5701bb70180701477010d700,
        0xd37009a70061700286ffef6ffb76ff7f6ff476ff0f6fed76fe9f6fe686fe316f,
        0xdfa6fdc36fd8c6fd566fd1f6fce96fcb36fc7e6fc486fc136fbdd6fba86fb736,
        0xfb3f6fb0a6fad66faa26fa6e6fa3a6fa066f9d26f99f6f96c6f9396f9066f8d3,
        0x6f8a16f86e6f83c6f80a6f7d86f7a66f7756f7436f7126f6e16f6b06f67f6f64,
        0xe6f61e6f5ed6f5bd6f58d6f55d6f52d6f4fe6f4ce6f49f6f4706f4406f4126f3,
        0xe36f3b46f3866f3576f3296f2fb6f2cd6f29f6f2726f2446f2176f1ea6f1bc6f,
        0x1906f1636f1366f1096f0dd6f0b16f0856f0586f02d6f0016efd56efaa6ef7e6,
        0xef536ef286eefd6eed26eea76ee7d6ee526ee286edfd6edd36eda96ed7f6ed56,
        0x6ed2c6ed026ecd96ecb06ec876ec5e6ec356ec0c6ebe36ebbb6eb926eb6a6eb4,
        0x26eb196eaf16eaca6eaa26ea7a6ea536ea2b6ea046e9dd6e9b66e98f6e9686e9,
        0x416e91a6e8f46e8cd6e8a76e8816e85b6e8356e80f6e7e96e7c36e79e6e7786e,
        0x7536e72e6e7086e6e36e6be6e69a6e6756e6506e62c6e6076e5e36e5bf6e59a6,
        0xe5766e5526e52f6e50b6e4e76e4c46e4a06e47d6e45a6e4366e4136e3f06e3ce,
        0x6e3ab6e3886e3666e3436e3216e2fe6e2dc6e2ba6e2986e2766e2546e2336e21,
        0x16e1ef6e1ce6e1ad6e18b6e16a6e1496e1286e1076e0e66e0c56e0a56e0846e0,
        0x646e0436e0236e0036dfe36dfc36dfa36df836df636df436df246df046dee56d,
        0xec66dea66de876de686de496de2a6de0b6ddec6ddce6ddaf6dd916dd726dd546,
        0xdd366dd176dcf96dcdb6dcbd6dc9f6dc826dc646dc466dc296dc0b6dbee6dbd1,
        0x6dbb36db966db796db5c6db3f6db226db066dae96dacc6dab06da936da776da5,
        0xb6da3f6da226da066d9ea6d9ce6d9b36d9976d97b6d95f6d9446d9286d90d6d8,
        0xf26d8d66d8bb6d8a06d8856d86a6d84f6d8356d81a6d7ff6d7e56d7ca6d7b06d,
        0x7956d77b6d7616d7466d72c6d7126d6f86d6de6d6c56d6ab6d6916d6786d65e6,
        0xd6456d62b6d6126d5f96d5df6d5c66d5ad6d5946d57b6d5626d54a6d5316d518,
        0x6d5006d4e76d4cf6d4b66d49e6d4866d46e6d4566d43e6d4266d40e6d3f66d3d,
        0xe6d3c66d3af6d3976d3806d3686d3516d3396d3226d30b6d2f46d2dd6d2c66d2,
        0xaf6d2986d2816d26a6d2546d23d6d2266d2106d1f96d1e36d1cd6d1b66d1a06d,
        0x18a6d1746d15e6d1486d1326d11c6d1076d0f16d0db6d0c66d0b06d09b6d0866,
        0xd0706d05b6d0466d0316d01c6d0066cff26cfdd6cfc86cfb36cf9e6cf8a6cf75,
        0x6cf606cf4c6cf386cf236cf0f6cefb6cee66ced26cebe6ceaa6ce966ce826ce6,
        0xf6ce5b6ce476ce336ce206ce0c6cdf96cde56cdd26cdbf6cdab6cd986cd856cd,
        0x726cd5f6cd4c6cd396cd266cd136cd016ccee6ccdb6ccc96ccb66cca46cc916c,
        0xc7f6cc6d6cc5b6cc486cc366cc246cc126cc006cbee6cbdc6cbcb6cbb96cba76,
        0xcb966cb846cb736cb616cb506cb3e6cb2d6cb1c6cb0b6caf96cae86cad76cac6,
        0x6cab66caa56ca946ca836ca726ca626ca516ca416ca306ca206ca0f6c9ff6c9e,
        0xf6c9df6c9ce6c9be6c9ae6c99e6c98e6c97e6c96f6c95f6c94f6c93f6c9306c9,
        0x206c9116c9016c8f26c8e36c8d36c8c46c8b56c8a66c8976c8886c8796c86a6c,
        0x85b6c84c6c83d6c82e6c8206c8116c8036c7f46c7e66c7d76c7c96c7ba6c7ac6,
        0xc79e6c7906c7826c7746c7666c7586c74a6c73c6c72e6c7216c7136c7056c6f8,
        0x6c6ea6c6dd6c6cf6c6c26c6b46c6a76c69a6c68d6c6806c6736c6666c6596c64,
        0xc6c63f6c6326c6256c6196c60c6c5ff6c5f36c5e66c5da6c5cd6c5c16c5b56c5,
        0xa96c59c6c5906c5846c5786c56c6c5606c5546c5486c53d6c5316c5256c5196c,
        0x50e6c5026c4f76c4eb6c4e06c4d56c4c96c4be6c4b36c4a86c49d6c4926c4876,
        0xc47c6c4716c4666c45b6c4516c4466c43b6c4316c4266c41c6c4116c4076c3fd,
        0x6c3f26c3e86c3de6c3d46c3ca6c3c06c3b66c3ac6c3a26c3986c38e6c3856c37,
        0xb6c3716c3686c35e6c3556c34b6c3426c3396c32f6c3266c31d6c3146c30b6c3,
        0x026c2f96c2f06c2e76c2de6c2d66c2cd6c2c46c2bc6c2b36c2aa6c2a26c29a6c,
        0x2916c2896c2816c2796c2706c2686c2606c2586c2506c2486c2416c2396c2316,
        0xc2296c2226c21a6c2136c20b6c2046c1fc6c1f56c1ee6c1e66c1df6c1d86c1d1,
        0x6c1ca6c1c36c1bc6c1b56c1ae6c1a86c1a16c19a6c1946c18d6c1876c1806c17,
        0xa6c1736c16d6c1676c1616c15a6c1546c14e6c1486c1426c13d6c1376c1316c1,
        0x2b6c1256c1206c11a6c1156c10f6c10a6c1056c0ff6c0fa6c0f56c0f06c0eb6c,
        0x0e56c0e06c0dc6c0d76c0d26c0cd6c0c86c0c46c0bf6c0ba6c0b66c0b16c0ad6,
        0xc0a96c0a46c0a06c09c6c0986c0946c0906c08c6c0886c0846c0806c07c6c079,
        0x6c0756c0716c06e6c06a6c0676c0646c0606c05d6c05a6c0576c0536c0506c04,
        0xd6c04b6c0486c0456c0426c03f6c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c0296c0276c0256c0236c0216c01f6c01d6c01b6c01a6c0186c0166c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 185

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
        checkHeight grid (reachTick 144 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 185 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 185 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 185 :=
    (Slice.join 147903
        range331_0
        range331_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 185 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 185 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 185 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P185
