import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7d37c74d7c6747c54d7c3e27c2427c06a7be707bc567ba257b7e47b59,
        0xb7b34d7b0fc7aeac7ac627aa1e7a7e37a5b07a3857a16579f5179d4679b45799,
        0x4f7976479583793ac791de7901b78e6178cb178b097896b787d378644784be78,
        0x33e781c77805677eec77d8877c2c77ad5779857783a776f5775b67747c773467,
        0x7216770eb76fc576ea376d8676c6d76b5876a477693a768317672c7662a7652c,
        0x764327633b76247761567606875f7e75e9675db175ccf75bf075b1475a3a7596,
        0x37588e757bc756ec7561e755537548a753c3752fe7523c7517b750bd7500074f,
        0x4574e8d74dd674d2174c6e74bbc74b0c74a5e749b2749077485e747b67471074,
        0x66b745c87452674486743e77434a742ae742137417a740e17404b73fb573f207,
        0x3e8d73dfb73d6a73cdb73c4c73bbf73b3273aa773a1d739947390c73885737ff,
        0x7377a736f673672735f07356f734ef7346f733f173373732f67327a731ff7318,
        0x57310c730937301c72fa572f2e72eb972e4472dd172d5d72ceb72c7972c0872b,
        0x9872b2972aba72a4c729de72971729057289a7282f727c57275b726f27268a72,
        0x622725bb72555724ef7248a72425723c17235d722fa7229872236721d4721737,
        0x2113720b37205471ff571f9771f3971edc71e7f71e2371dc771d6c71d1171cb6,
        0x71c5c71c0371baa71b5171af971aa271a4a719f47199d71947718f27189d7184,
        0x8717f4717a07174d716fa716a77165571603715b17156071510714bf7146f714,
        0x20713d17138271333712e5712977124a711fd711b07116471118710cc7108171,
        0x03670feb70fa070f5670f0d70ec370e7a70e3170de970da170d5970d1170cca7,
        0x0c8370c3d70bf670bb070b6a70b2570ae070a9b70a5670a12709ce7098a70947,
        0x70903708c07087e7083b707f9707b77077670734706f3706b27067270631705f,
        0x1705b17057270532704f3704b47047670437703f9703bb7037e7034070303702,
        0xc6702897024d70210701d4701987015d70121700e6700ab70070700366fffc6f,
        0xfc16ff876ff4e6ff146fedb6fea26fe696fe306fdf86fdc06fd886fd506fd186,
        0xfce16fca96fc726fc3b6fc056fbce6fb986fb626fb2c6faf66fac06fa8b6fa56,
        0x6fa216f9ec6f9b76f9836f94e6f91a6f8e66f8b26f87f6f84b6f8186f7e56f7b,
        0x26f77f6f74d6f71a6f6e86f6b66f6846f6526f6216f5ef6f5be6f58d6f55c6f5,
        0x2b6f4fa6f4ca6f49a6f46a6f43a6f40a6f3da6f3aa6f37b6f34c6f31d6f2ee6f,
        0x2bf6f2906f2626f2336f2056f1d76f1a96f17c6f14e6f1206f0f36f0c66f0996,
        0xf06c6f03f6f0126efe66efba6ef8d6ef616ef356ef0a6eede6eeb26ee876ee5c,
        0x6ee306ee056eddb6edb06ed856ed5b6ed306ed066ecdc6ecb26ec886ec5e6ec3,
        0x56ec0b6ebe26ebb96eb8f6eb666eb3e6eb156eaec6eac46ea9b6ea736ea4b6ea,
        0x236e9fb6e9d36e9ab6e9846e95c6e9356e90e6e8e76e8c06e8996e8726e84b6e,
        0x8256e7fe6e7d86e7b26e78c6e7666e7406e71a6e6f56e6cf6e6aa6e6846e65f6,
        0xe63a6e6156e5f06e5cb6e5a76e5826e55d6e5396e5156e4f16e4cd6e4a96e485,
        0x6e4616e43d6e41a6e3f66e3d36e3b06e38c6e3696e3466e3246e3016e2de6e2b,
        0xc6e2996e2776e2546e2326e2106e1ee6e1cc6e1ab6e1896e1676e1466e1246e1,
        0x036e0e26e0c16e09f6e07f6e05e6e03d6e01c6dffc6dfdb6dfbb6df9a6df7a6d,
        0xf5a6df3a6df1a6defa6deda6debb6de9b6de7b6de5c6de3d6de1d6ddfe6dddf6,
        0xddc06dda16dd826dd646dd456dd266dd086dce96dccb6dcad6dc8f6dc716dc53,
        0x6dc356dc176dbf96dbdb6dbbe6dba06db836db666db486db2b6db0e6daf16dad,
        0x46dab76da9a6da7e6da616da446da286da0c6d9ef6d9d36d9b76d99b6d97f6d9,
        0x636d9476d92b6d9106d8f46d8d86d8bd6d8a26d8866d86b6d8506d8356d81a6d,
        0x7ff6d7e46d7c96d7ae6d7946d7796d75f6d7446d72a6d70f6d6f56d6db6d6c16,
        0xd6a76d68d6d6736d65a6d6406d6266d60d6d5f36d5da6d5c06d5a76d58e6d575,
        0x6d55c6d5436d52a6d5116d4f86d4df6d4c76d4ae6d4956d47d6d4656d44c6d43,
        0x46d41c6d4046d3ec6d3d46d3bc6d3a46d38c6d3746d35d6d3456d32e6d3166d2,
        0xff6d2e86d2d06d2b96d2a26d28b6d2746d25d6d2466d22f6d2196d2026d1eb6d,
        0x1d56d1be6d1a86d1926d17b6d1656d14f6d1396d1236d10d6d0f76d0e16d0cb6,
        0xd0b66d0a06d08a6d0756d05f6d04a6d0356d01f6d00a6cff56cfe06cfcb6cfb6,
        0x6cfa16cf8c6cf776cf636cf4e6cf396cf256cf106cefc6cee76ced36cebf6cea,
        0xb6ce976ce836ce6f6ce5b6ce476ce336ce1f6ce0b6cdf86cde46cdd16cdbd6cd,
        0xaa6cd966cd836cd706cd5d6cd4a6cd376cd246cd116ccfe6cceb6ccd86ccc56c,
        0xcb36cca06cc8e6cc7b6cc696cc566cc446cc326cc206cc0d6cbfb6cbe96cbd76,
        0xcbc56cbb46cba26cb906cb7e6cb6d6cb5b6cb4a6cb386cb276cb156cb046caf3,
        0x6cae26cad06cabf6caae6ca9d6ca8d6ca7c6ca6b6ca5a6ca496ca396ca286ca1,
        0x86ca076c9f76c9e66c9d66c9c66c9b66c9a66c9956c9856c9756c9666c9566c9,
        0x466c9366c9266c9176c9076c8f86c8e86c8d96c8c96c8ba6c8ab6c89b6c88c6c,
        0x87d6c86e6c85f6c8506c8416c8326c8246c8156c8066c7f86c7e96c7da6c7cc6,
        0xc7be6c7af6c7a16c7936c7846c7766c7686c75a6c74c6c73e6c7306c7226c715,
        0x6c7076c6f96c6ec6c6de6c6d06c6c36c6b66c6a86c69b6c68e6c6806c6736c66,
        0x66c6596c64c6c63f6c6326c6256c6196c60c6c5ff6c5f26c5e66c5d96c5cd6c5,
        0xc06c5b46c5a86c59b6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5236c5186c50c6c5006c4f56c4e96c4de6c4d26c4c76c4bc6c4b16c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44e6c4436c4386c42e6c4236c4186c40e,
        0x6c4046c3f96c3ef6c3e56c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3816c3776c36d6c3646c35a6c3516c3476c33e6c3346c32b6c3226c3196c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e36c2da6c2d16c2c86c2bf6c2b76c2ae6c2a66c,
        0x29d6c2956c28c6c2846c27c6c2746c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2346c22c6c2246c21d6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1626c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x326c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e66c0e16c0dc6c0d76c0d26c0cd6c0c86c0c46c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0846c0806c07c,
        0x6c0786c0756c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0216c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7e97c7907c6e07c5df7c4957c30f7c1527bf697bd5e7bb397b8ff7b6ba7b46,
        0xf7b21f7afce7ad827ab3b7a8fc7a6c47a4957a2707a05779e4779c4179a46798,
        0x567967079494792c2790fa78f3b78d8678bda78a377889c787097857f783fc78,
        0x2807810c77f9f77e3877cd877b7f77a2b778de777967765477517773e0772ad7,
        0x717f7705776f3376e1376cf876be176ace769bf768b5767ae766aa765aa764ae,
        0x763b5762c0761cd760de75ff275f0975e2375d4075c5f75b8175aa6759ce758f,
        0x8758247575375684755b8754ee75426753607529c751db7511b7505e74fa274e,
        0xe974e3174d7b74cc774c1474b6474ab574a077495c748b27480974763746bd74,
        0x61974577744d67443674398742fc74260741c67412d7409673fff73f6a73ed77,
        0x3e4473db373d2273c9373c0573b7873aed73a62739d873950738c873841737bc,
        0x73737736b473631735af7352f734af73430733b273334732b87323d731c27314,
        0x8730cf7305772fe072f6972ef472e7f72e0a72d9772d2472cb272c4172bd072b,
        0x6072af172a8372a15729a87293b728d072864727fa7279072727726be7265672,
        0x5ef7258872522724bc72457723f37238f7232b722c97226672205721a4721437,
        0x20e3720837202471fc671f6871f0a71ead71e5171df571d9971d3e71ce371c89,
        0x71c3071bd671b7e71b2571acd71a7671a1f719c8719727191d718c7718727181,
        0xe717ca7177671723716d07167e7162c715da7158971538714e77149771447713,
        0xf8713a97135a7130c712be7127071223711d67118a7113e710f2710a67105b71,
        0x01070fc670f7b70f3170ee870e9f70e5670e0d70dc570d7d70d3570cee70ca77,
        0x0c6070c1970bd370b8d70b4870b0270abd70a7870a34709f0709ac7096870925,
        0x708e27089f7085c7081a707d8707967075570714706d3706927065170611705d,
        0x1705917055270513704d4704957045670418703da7039c7035f70321702e4702,
        0xa77026b7022e701f2701b67017b7013f70104700c97008e70053700196ffde6f,
        0xfa46ff6b6ff316fef86febe6fe856fe4d6fe146fddc6fda46fd6c6fd346fcfc6,
        0xfcc56fc8e6fc576fc206fbe96fbb36fb7d6fb476fb116fadb6faa66fa706fa3b,
        0x6fa066f9d16f99d6f9686f9346f9006f8cc6f8996f8656f8326f7fe6f7cb6f79,
        0x96f7666f7336f7016f6cf6f69d6f66b6f6396f6086f5d76f5a56f5746f5436f5,
        0x136f4e26f4b26f4826f4526f4226f3f26f3c26f3936f3636f3346f3056f2d66f,
        0x2a86f2796f24b6f21c6f1ee6f1c06f1926f1656f1376f10a6f0dc6f0af6f0826,
        0xf0556f0296effc6efd06efa36ef776ef4b6ef1f6eef46eec86ee9d6ee716ee46,
        0x6ee1b6edf06edc56ed9a6ed706ed456ed1b6ecf16ecc76ec9d6ec736ec496ec2,
        0x06ebf66ebcd6eba46eb7b6eb526eb296eb006ead86eaaf6ea876ea5f6ea376ea,
        0x0f6e9e76e9bf6e9986e9706e9496e9216e8fa6e8d36e8ac6e8856e85f6e8386e,
        0x8126e7eb6e7c56e79f6e7796e7536e72d6e7076e6e26e6bc6e6976e6726e64c6,
        0xe6276e6026e5de6e5b96e5946e5706e54b6e5276e5036e4df6e4bb6e4976e473,
        0x6e44f6e42b6e4086e3e56e3c16e39e6e37b6e3586e3356e3126e2ef6e2cd6e2a,
        0xa6e2886e2666e2436e2216e1ff6e1dd6e1bb6e19a6e1786e1566e1356e1146e0,
        0xf26e0d16e0b06e08f6e06e6e04d6e02d6e00c6dfeb6dfcb6dfaa6df8a6df6a6d,
        0xf4a6df2a6df0a6deea6deca6deab6de8b6de6c6de4c6de2d6de0e6ddef6ddd06,
        0xddb16dd926dd736dd546dd366dd176dcf96dcda6dcbc6dc9e6dc806dc626dc44,
        0x6dc266dc086dbea6dbcd6dbaf6db926db746db576db3a6db1d6daff6dae26dac,
        0x66daa96da8c6da6f6da536da366da1a6d9fd6d9e16d9c56d9a96d98d6d9716d9,
        0x556d9396d91d6d9026d8e66d8cb6d8af6d8946d8796d85d6d8426d8276d80c6d,
        0x7f16d7d66d7bc6d7a16d7866d76c6d7516d7376d71d6d7026d6e86d6ce6d6b46,
        0xd69a6d6806d6666d64d6d6336d6196d6006d5e66d5cd6d5b46d59a6d5816d568,
        0x6d54f6d5366d51d6d5046d4ec6d4d36d4ba6d4a26d4896d4716d4586d4406d42,
        0x86d4106d3f86d3e06d3c86d3b06d3986d3806d3696d3516d3396d3226d30b6d2,
        0xf36d2dc6d2c56d2ae6d2966d27f6d2686d2526d23b6d2246d20d6d1f76d1e06d,
        0x1ca6d1b36d19d6d1866d1706d15a6d1446d12e6d1186d1026d0ec6d0d66d0c06,
        0xd0ab6d0956d0806d06a6d0556d03f6d02a6d0156d0006cfea6cfd56cfc06cfab,
        0x6cf976cf826cf6d6cf586cf446cf2f6cf1b6cf066cef26cedd6cec96ceb56cea,
        0x16ce8d6ce796ce656ce516ce3d6ce296ce156ce026cdee6cdda6cdc76cdb36cd,
        0xa06cd8d6cd7a6cd666cd536cd406cd2d6cd1a6cd076ccf46cce16cccf6ccbc6c,
        0xca96cc976cc846cc726cc5f6cc4d6cc3b6cc296cc166cc046cbf26cbe06cbce6,
        0xcbbc6cbab6cb996cb876cb756cb646cb526cb416cb2f6cb1e6cb0d6cafb6caea,
        0x6cad96cac86cab76caa66ca956ca846ca736ca636ca526ca416ca316ca206ca0,
        0xf6c9ff6c9ef6c9de6c9ce6c9be6c9ae6c99e6c98d6c97d6c96e6c95e6c94e6c9,
        0x3e6c92e6c91f6c90f6c8ff6c8f06c8e06c8d16c8c26c8b26c8a36c8946c8856c,
        0x8766c8676c8586c8496c83a6c82b6c81c6c80e6c7ff6c7f06c7e26c7d36c7c56,
        0xc7b66c7a86c79a6c78b6c77d6c76f6c7616c7536c7456c7376c7296c71b6c70e,
        0x6c7006c6f26c6e56c6d76c6ca6c6bc6c6af6c6a16c6946c6876c67a6c66d6c66,
        0x06c6536c6466c6396c62c6c61f6c6126c6056c5f96c5ec6c5e06c5d36c5c76c5,
        0xba6c5ae6c5a26c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c5296c,
        0x51e6c5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c16c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43e6c4336c4286c41e6c4136c409,
        0x6c3fe6c3f46c3ea6c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x66c37c6c3726c3686c35f6c3556c34c6c3426c3396c3306c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cd6c2c46c2bb6c2b36c2aa6c2a16c,
        0x2996c2916c2886c2806c2786c2706c2676c25f6c2576c24f6c2476c23f6c2386,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1de6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11e6c1186c1126c10d6c1086c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b46c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 210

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
        checkHeight grid (reachTick 144 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 210 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 210 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 210 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 210 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 210 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 210 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P210
