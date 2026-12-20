import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfdd7bf767becd7bde77bcc87bb7c7b9ff7b8617b6a47b4cf7b2e67b0f,
        0x17aef27aceb7aae17a8d87a6cf7a4cb7a2ca7a0ce79ed979ced79b0679927797,
        0x5079582793bb791fd7904678e9878cf178b53789bc7882d786a478524783aa78,
        0x236780ca77f6477e0477caa77b5677a08778bf7777c7763e77505773d1772a27,
        0x71787705276f3176e1476cfb76be676ad5769c9768c0767ba766b9765ba764c0,
        0x763c8762d4761e3760f57600975f2175e3c75d5a75c7a75b9d75ac3759eb7591,
        0x57584275772756a4755d87550e7544775381752be751fd7513e7508074fc574f,
        0x0c74e5474d9e74cea74c3874b8874ad974a2c74980748d77482e74787746e274,
        0x63e7459c744fb7445c743be7432174285741eb74153740bb7402573f9073efc7,
        0x3e6973dd873d4873cb973c2b73b9e73b1273a87739fd73975738ed73867737e1,
        0x7375c736d973656735d473553734d373454733d673359732dc73261731e67316,
        0xc730f37307b7300472f8d72f1772ea272e2e72dba72d4772cd572c6472bf372b,
        0x8372b1472aa572a38729ca7295e728f2728877281c727b272749726e07267872,
        0x610725aa72543724de7247872414723b07234c722ea7228772226721c4721647,
        0x2103720a47204571fe671f8871f2a71ecd71e7171e1471db971d5e71d0371ca9,
        0x71c4f71bf671b9d71b4471aec71a9571a3e719e7719917193b718e6718917183,
        0xc717e87179471741716ee7169b71649715f8715a67155571505714b471465714,
        0x15713c67137771329712db7128d71240711f3711a67115a7110e710c27107771,
        0x02c70fe170f9770f4d70f0370eba70e7170e2870de070d9870d5070d0970cc27,
        0x0c7b70c3470bee70ba870b6270b1d70ad870a9370a4e70a0a709c6709827093f,
        0x708fc708b97087670834707f2707b07076e7072d706ec706ab7066b7062a705e,
        0xa705aa7056b7052c704ec704ae7046f70431703f3703b5703777033a702fd702,
        0xc070283702467020a701ce70192701577011b700e0700a57006b700306fff66f,
        0xfbc6ff826ff486ff0f6fed56fe9c6fe646fe2b6fdf26fdba6fd826fd4a6fd136,
        0xfcdb6fca46fc6d6fc366fbff6fbc96fb936fb5d6fb276faf16fabb6fa866fa51,
        0x6fa1c6f9e76f9b26f97e6f94a6f9156f8e26f8ae6f87a6f8476f8146f7e16f7a,
        0xe6f77b6f7486f7166f6e46f6b26f6806f64e6f61c6f5eb6f5ba6f5896f5586f5,
        0x276f4f66f4c66f4966f4666f4366f4066f3d66f3a76f3776f3486f3196f2ea6f,
        0x2bb6f28d6f25e6f2306f2026f1d46f1a66f1786f14a6f11d6f0f06f0c26f0956,
        0xf0686f03c6f00f6efe36efb66ef8a6ef5e6ef326ef066eedb6eeaf6ee846ee58,
        0x6ee2d6ee026edd76edad6ed826ed586ed2d6ed036ecd96ecaf6ec856ec5b6ec3,
        0x26ec086ebdf6ebb66eb8d6eb646eb3b6eb126eae96eac16ea986ea706ea486ea,
        0x206e9f86e9d06e9a96e9816e95a6e9326e90b6e8e46e8bd6e8966e8706e8496e,
        0x8226e7fc6e7d66e7af6e7896e7636e73e6e7186e6f26e6cd6e6a76e6826e65d6,
        0xe6386e6136e5ee6e5c96e5a46e5806e55b6e5376e5136e4ee6e4ca6e4a66e483,
        0x6e45f6e43b6e4186e3f46e3d16e3ae6e38a6e3676e3446e3226e2ff6e2dc6e2b,
        0xa6e2976e2756e2526e2306e20e6e1ec6e1ca6e1a96e1876e1656e1446e1226e1,
        0x016e0e06e0bf6e09e6e07d6e05c6e03b6e01a6dffa6dfd96dfb96df996df786d,
        0xf586df386df186def86ded96deb96de996de7a6de5a6de3b6de1c6ddfd6dddd6,
        0xddbe6dda06dd816dd626dd436dd256dd066dce86dcca6dcab6dc8d6dc6f6dc51,
        0x6dc336dc156dbf86dbda6dbbc6db9f6db816db646db476db2a6db0d6daf06dad,
        0x36dab66da996da7c6da606da436da276da0a6d9ee6d9d26d9b66d9996d97d6d9,
        0x626d9466d92a6d90e6d8f36d8d76d8bc6d8a06d8856d86a6d84f6d8336d8186d,
        0x7fd6d7e36d7c86d7ad6d7926d7786d75d6d7436d7296d70e6d6f46d6da6d6c06,
        0xd6a66d68c6d6726d6586d63f6d6256d60b6d5f26d5d96d5bf6d5a66d58d6d574,
        0x6d55b6d5426d5296d5106d4f76d4de6d4c66d4ad6d4946d47c6d4646d44b6d43,
        0x36d41b6d4036d3eb6d3d36d3bb6d3a36d38b6d3736d35c6d3446d32d6d3156d2,
        0xfe6d2e76d2cf6d2b86d2a16d28a6d2736d25c6d2456d22e6d2186d2016d1ea6d,
        0x1d46d1bd6d1a76d1916d17a6d1646d14e6d1386d1226d10c6d0f66d0e06d0cb6,
        0xd0b56d09f6d08a6d0746d05f6d0496d0346d01f6d0096cff46cfdf6cfca6cfb5,
        0x6cfa06cf8b6cf776cf626cf4d6cf396cf246cf106cefb6cee76ced36cebe6cea,
        0xa6ce966ce826ce6e6ce5a6ce466ce326ce1f6ce0b6cdf76cde46cdd06cdbd6cd,
        0xa96cd966cd836cd6f6cd5c6cd496cd366cd236cd106ccfd6ccea6ccd86ccc56c,
        0xcb26cca06cc8d6cc7b6cc686cc566cc436cc316cc1f6cc0d6cbfb6cbe96cbd76,
        0xcbc56cbb36cba16cb8f6cb7e6cb6c6cb5b6cb496cb386cb266cb156cb046caf2,
        0x6cae16cad06cabf6caae6ca9d6ca8c6ca7b6ca6a6ca5a6ca496ca386ca286ca1,
        0x76ca076c9f66c9e66c9d66c9c56c9b56c9a56c9956c9856c9756c9656c9556c9,
        0x456c9366c9266c9166c9076c8f76c8e86c8d86c8c96c8ba6c8aa6c89b6c88c6c,
        0x87d6c86e6c85f6c8506c8416c8326c8236c8156c8066c7f76c7e96c7da6c7cc6,
        0xc7bd6c7af6c7a16c7926c7846c7766c7686c75a6c74c6c73e6c7306c7226c714,
        0x6c7076c6f96c6eb6c6de6c6d06c6c36c6b56c6a86c69b6c68d6c6806c6736c66,
        0x66c6596c64c6c63f6c6326c6256c6186c60c6c5ff6c5f26c5e66c5d96c5cd6c5,
        0xc06c5b46c5a76c59b6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5236c5176c50c6c5006c4f56c4e96c4de6c4d26c4c76c4bc6c4b06c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44d6c4436c4386c42d6c4236c4186c40e,
        0x6c4036c3f96c3ef6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3806c3776c36d6c3646c35a6c3506c3476c33e6c3346c32b6c3226c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2da6c2d16c2c86c2bf6c2b76c2ae6c2a66c,
        0x29d6c2956c28c6c2846c27c6c2746c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2346c22c6c2246c21c6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1626c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e66c0e16c0dc6c0d76c0d26c0cd6c0c86c0c46c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0756c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bfef7bfaa7bf217be597bd567bc207babb7b92d7b7807b5b67b3d67b1e77afe,
        0xd7adea7abe27a9d87a7cf7a5c97a3c77a1c879fd079ddf79bf679a1379838796,
        0x667949b792d97911f78f6c78dc278c2078a85788f278767785e278465782ee78,
        0x17e7801577eb277d5577bfe77aad779627781c776db775a07746a773387720b7,
        0x70e376fc076ea176d8676c6f76b5d76a4e769437683c76739766397653c76443,
        0x7634d7625a7616b7607e75f9575eae75dca75ce975c0b75b2f75a567597f758a,
        0xb757da7570a7563d75572754aa753e37531f7525d7519d750de7502274f6874e,
        0xaf74df974d4474c9174be074b3074a82749d67492b74882747da747347469074,
        0x5ed7454b744ab7440c7436f742d3742387419f741077407073fda73f4673eb27,
        0x3e2073d9073d0073c7173be473b5773acc73a42739b973931738aa738237379e,
        0x7371a736977361573593735137349473415733977331a7329f73223731a97313,
        0x0730b77303f72fc872f5272edd72e6872df472d8172d0e72c9c72c2b72bbb72b,
        0x4c72add72a6e72a017299472928728bc72851727e77277d72714726ac7264472,
        0x5dd7257672510724ab72446723e27237e7231b722b872256721f572194721337,
        0x20d4720747201571fb771f5971efc71e9f71e4271de671d8b71d3071cd671c7c,
        0x71c2271bc971b7071b1871ac071a6971a12719bc7196671910718bb718667181,
        0x2717be7176b71717716c57167271620715cf7157e7152d714dc7148c7143d713,
        0xed7139f7135071302712b47126671219711cc7118071134710e87109d7105171,
        0x00770fbc70f7270f2870edf70e9670e4d70e0470dbc70d7470d2c70ce570c9e7,
        0x0c5770c1170bcb70b8570b3f70afa70ab570a7070a2c709e8709a4709607091d,
        0x708da708977085570813707d17078f7074e7070c706cb7068b7064a7060a705c,
        0xa7058b7054b7050c704cd7048e7045070412703d470396703587031b702de702,
        0xa17026570228701ec701b07017470139700fe700c3700887004d700136ffd96f,
        0xf9f6ff656ff2b6fef26feb96fe806fe476fe0f6fdd66fd9e6fd666fd2f6fcf76,
        0xfcc06fc886fc526fc1b6fbe46fbae6fb786fb426fb0c6fad66faa16fa6b6fa36,
        0x6fa016f9cd6f9986f9646f9306f8fc6f8c86f8946f8606f82d6f7fa6f7c76f79,
        0x46f7626f72f6f6fd6f6cb6f6996f6676f6356f6046f5d26f5a16f5706f53f6f5,
        0x0f6f4de6f4ae6f47e6f44e6f41e6f3ee6f3be6f38f6f3606f3306f3016f2d36f,
        0x2a46f2756f2476f2196f1eb6f1bd6f18f6f1616f1346f1066f0d96f0ac6f07f6,
        0xf0526f0256eff96efcc6efa06ef746ef486ef1c6eef06eec56ee996ee6e6ee43,
        0x6ee186eded6edc26ed976ed6d6ed426ed186ecee6ecc46ec9a6ec706ec466ec1,
        0xd6ebf46ebca6eba16eb786eb4f6eb266eafe6ead56eaad6ea846ea5c6ea346ea,
        0x0c6e9e46e9bd6e9956e96d6e9466e91f6e8f86e8d16e8aa6e8836e85c6e8366e,
        0x80f6e7e96e7c36e79c6e7766e7506e72b6e7056e6df6e6ba6e6956e66f6e64a6,
        0xe6256e6006e5db6e5b76e5926e56d6e5496e5256e5006e4dc6e4b86e4946e471,
        0x6e44d6e4296e4066e3e26e3bf6e39c6e3796e3566e3336e3106e2ed6e2cb6e2a,
        0x86e2866e2646e2416e21f6e1fd6e1db6e1b96e1986e1766e1556e1336e1126e0,
        0xf06e0cf6e0ae6e08d6e06c6e04b6e02b6e00a6dfea6dfc96dfa96df886df686d,
        0xf486df286df086dee86dec96dea96de896de6a6de4b6de2b6de0c6dded6ddce6,
        0xddaf6dd906dd716dd536dd346dd156dcf76dcd96dcba6dc9c6dc7e6dc606dc42,
        0x6dc246dc066dbe96dbcb6dbae6db906db736db556db386db1b6dafe6dae16dac,
        0x46daa76da8b6da6e6da516da356da186d9fc6d9e06d9c46d9a86d98b6d9706d9,
        0x546d9386d91c6d9006d8e56d8c96d8ae6d8936d8776d85c6d8416d8266d80b6d,
        0x7f06d7d56d7ba6d7a06d7856d76b6d7506d7366d71b6d7016d6e76d6cd6d6b36,
        0xd6996d67f6d6656d64c6d6326d6186d5ff6d5e56d5cc6d5b36d5996d5806d567,
        0x6d54e6d5356d51c6d5036d4eb6d4d26d4b96d4a16d4886d4706d4576d43f6d42,
        0x76d40f6d3f76d3df6d3c76d3af6d3976d37f6d3686d3506d3396d3216d30a6d2,
        0xf26d2db6d2c46d2ad6d2966d27f6d2686d2516d23a6d2236d20c6d1f66d1df6d,
        0x1c96d1b26d19c6d1866d16f6d1596d1436d12d6d1176d1016d0eb6d0d56d0c06,
        0xd0aa6d0946d07f6d0696d0546d03f6d0296d0146cfff6cfea6cfd56cfc06cfab,
        0x6cf966cf816cf6c6cf586cf436cf2e6cf1a6cf056cef16cedd6cec86ceb46cea,
        0x06ce8c6ce786ce646ce506ce3c6ce286ce156ce016cded6cdda6cdc66cdb36cd,
        0xa06cd8c6cd796cd666cd536cd3f6cd2c6cd196cd076ccf46cce16ccce6ccbb6c,
        0xca96cc966cc846cc716cc5f6cc4d6cc3a6cc286cc166cc046cbf26cbe06cbce6,
        0xcbbc6cbaa6cb986cb876cb756cb636cb526cb406cb2f6cb1e6cb0c6cafb6caea,
        0x6cad96cac76cab66caa56ca956ca846ca736ca626ca516ca416ca306ca206ca0,
        0xf6c9ff6c9ee6c9de6c9ce6c9bd6c9ad6c99d6c98d6c97d6c96d6c95d6c94d6c9,
        0x3e6c92e6c91e6c90f6c8ff6c8ef6c8e06c8d16c8c16c8b26c8a36c8946c8846c,
        0x8756c8666c8576c8486c83a6c82b6c81c6c80d6c7ff6c7f06c7e16c7d36c7c46,
        0xc7b66c7a86c7996c78b6c77d6c76f6c7616c7536c7456c7376c7296c71b6c70d,
        0x6c7006c6f26c6e46c6d76c6c96c6bc6c6af6c6a16c6946c6876c67a6c66c6c65,
        0xf6c6526c6456c6386c62b6c61f6c6126c6056c5f96c5ec6c5df6c5d36c5c66c5,
        0xba6c5ae6c5a16c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c5296c,
        0x51d6c5126c5066c4fa6c4ef6c4e36c4d86c4cd6c4c16c4b66c4ab6c4a06c4946,
        0xc4896c47e6c4736c4696c45e6c4536c4486c43d6c4336c4286c41e6c4136c409,
        0x6c3fe6c3f46c3ea6c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x56c37c6c3726c3686c35f6c3556c34c6c3426c3396c3306c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cc6c2c46c2bb6c2b26c2aa6c2a16c,
        0x2996c2916c2886c2806c2786c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1de6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11e6c1186c1126c10d6c1086c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 208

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
        checkHeight grid (reachTick 144 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 208 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 208 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 208 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 208 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 208 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 208 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P208
