import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fd767f3767e2767ca767ac767887675d7672c766f5766b8766757662,
        0xc765de7658a76531764d37646f764087639c7632b762b67623e761c176141760,
        0xbe7603775fae75f2175e9275e0075d6c75cd775c3e75ba575b0975a6b759cd75,
        0x92d7588c757e975746756a2755fd75557754b17540b75364752bc752157516d7,
        0x50c67501e74f7674ecf74e2774d8074cd974c3274b8c74ae674a407499b748f6,
        0x74852747af7470b74669745c77452674485743e574346742a7742097416c740c,
        0xf7403473f9973efe73e6573dcc73d3473c9d73c0673b7173adc73a48739b4739,
        0x2273890737ff7376f736df73651735c373536734aa7341e73393733097328073,
        0x1f873170730e97306372fde72f5972ed572e5272dd072d4e72ccd72c4d72bcd7,
        0x2b4e72ad072a53729d67295a728df72864727ea72771726f8726807260972592,
        0x7251c724a772432723be7234b722d872266721f47218372113720a37203471fc,
        0x571f5771ee971e7d71e1071da571d3971ccf71c6571bfb71b9271b2a71ac271a,
        0x5a719f47198d71927718c27185d717f97179571732716cf7166d7160b715aa71,
        0x549714e87148871429713ca7136b7130d712b071252711f6711997113d710e27,
        0x10877102c70fd270f7970f1f70ec670e6e70e1670dbe70d6770d1070cb970c63,
        0x70c0d70bb870b6370b0f70aba70a6770a13709c07096d7091b708c9708777082,
        0x6707d57078470734706e47069570646705f7705a87055a7050c704be70471704,
        0x24703d87038b70340702f4702a97025e70213701c87017e70135700eb700a270,
        0x059700106ffc86ff806ff386fef16feaa6fe636fe1c6fdd66fd906fd4a6fd046,
        0xfcbf6fc7a6fc356fbf16fbad6fb696fb256fae26fa9e6fa5c6fa196f9d66f994,
        0x6f9526f9116f8cf6f88e6f84d6f80d6f7cc6f78c6f74c6f70c6f6cd6f68d6f64,
        0xe6f6106f5d16f5936f5556f5176f4d96f49b6f45e6f4216f3e46f3a86f36b6f3,
        0x2f6f2f36f2b86f27c6f2416f2066f1cb6f1906f1556f11b6f0e16f0a76f06e6f,
        0x0346effb6efc26ef896ef506ef176eedf6eea76ee6f6ee376ee006edc86ed916,
        0xed5a6ed236eced6ecb66ec806ec4a6ec146ebde6eba96eb736eb3e6eb096ead4,
        0x6ea9f6ea6b6ea366ea026e9ce6e99a6e9676e9336e9006e8cd6e89a6e8676e83,
        0x46e8026e7cf6e79d6e76b6e7396e7076e6d66e6a46e6736e6426e6116e5e06e5,
        0xaf6e57f6e54f6e51e6e4ee6e4be6e48f6e45f6e4306e4006e3d16e3a26e3736e,
        0x3446e3166e2e76e2b96e28b6e25d6e22f6e2016e1d46e1a66e1796e14c6e11f6,
        0xe0f26e0c56e0986e06c6e03f6e0136dfe76dfbb6df8f6df636df386df0c6dee1,
        0x6deb66de8a6de5f6de356de0a6dddf6ddb56dd8b6dd606dd366dd0c6dce26dcb,
        0x96dc8f6dc666dc3c6dc136dbea6dbc16db986db6f6db476db1e6daf66dacd6da,
        0xa56da7d6da556da2d6da056d9de6d9b66d98f6d9686d9416d9196d8f36d8cc6d,
        0x8a56d87e6d8586d8316d80b6d7e56d7bf6d7996d7736d74d6d7286d7026d6dd6,
        0xd6b76d6926d66d6d6486d6236d5fe6d5da6d5b56d5906d56c6d5486d5246d4ff,
        0x6d4db6d4b86d4946d4706d44c6d4296d4066d3e26d3bf6d39c6d3796d3566d33,
        0x36d3106d2ee6d2cb6d2a96d2876d2646d2426d2206d1fe6d1dc6d1ba6d1996d1,
        0x776d1566d1346d1136d0f26d0d06d0af6d08e6d06e6d04d6d02c6d00c6cfeb6c,
        0xfcb6cfaa6cf8a6cf6a6cf4a6cf2a6cf0a6ceea6ceca6ceab6ce8b6ce6c6ce4c6,
        0xce2d6ce0e6cdef6cdd06cdb16cd926cd736cd546cd366cd176ccf96ccda6ccbc,
        0x6cc9e6cc806cc616cc446cc266cc086cbea6cbcc6cbaf6cb916cb746cb576cb3,
        0x96cb1c6caff6cae26cac56caa86ca8c6ca6f6ca526ca366ca196c9fd6c9e06c9,
        0xc46c9a86c98c6c9706c9546c9386c91c6c9016c8e56c8ca6c8ae6c8936c8776c,
        0x85c6c8416c8266c80b6c7f06c7d56c7ba6c79f6c7856c76a6c7506c7356c71b6,
        0xc7006c6e66c6cc6c6b26c6986c67e6c6646c64a6c6306c6176c5fd6c5e46c5ca,
        0x6c5b16c5986c57e6c5656c54c6c5336c51a6c5016c4e86c4cf6c4b76c49e6c48,
        0x66c46d6c4556c43c6c4246c40c6c3f46c3db6c3c36c3ab6c3946c37c6c3646c3,
        0x4c6c3356c31d6c3066c2ee6c2d76c2c06c2a86c2916c27a6c2636c24c6c2356c,
        0x21e6c2076c1f16c1da6c1c46c1ad6c1976c1806c16a6c1546c13d6c1276c1116,
        0xc0fb6c0e56c0cf6c0b96c0a46c08e6c0786c0636c04d6c0386c0226c00d6bff8,
        0x6bfe36bfcd6bfb86bfa36bf8e6bf796bf656bf506bf3b6bf266bf126befd6bee,
        0x96bed46bec06beac6be986be836be6f6be5b6be476be336be1f6be0c6bdf86bd,
        0xe46bdd06bdbd6bda96bd966bd826bd6f6bd5c6bd496bd356bd226bd0f6bcfc6b,
        0xce96bcd66bcc46bcb16bc9e6bc8b6bc796bc666bc546bc416bc2f6bc1d6bc0b6,
        0xbbf86bbe66bbd46bbc26bbb06bb9e6bb8c6bb7b6bb696bb576bb466bb346bb23,
        0x6bb116bb006baee6badd6bacc6babb6baaa6ba986ba876ba766ba666ba556ba4,
        0x46ba336ba236ba126ba016b9f16b9e06b9d06b9c06b9af6b99f6b98f6b97f6b9,
        0x6f6b95f6b94f6b93f6b92f6b91f6b9106b9006b8f06b8e16b8d16b8c26b8b26b,
        0x8a36b8946b8846b8756b8666b8576b8486b8396b82a6b81b6b80c6b7fd6b7ef6,
        0xb7e06b7d16b7c36b7b46b7a66b7986b7896b77b6b76d6b75f6b7506b7426b734,
        0x6b7266b7186b70b6b6fd6b6ef6b6e16b6d46b6c66b6b96b6ab6b69e6b6906b68,
        0x36b6766b6686b65b6b64e6b6416b6346b6276b61a6b60d6b6006b5f46b5e76b5,
        0xda6b5ce6b5c16b5b56b5a86b59c6b5906b5836b5776b56b6b55f6b5536b5476b,
        0x53b6b52f6b5236b5176b50b6b5006b4f46b4e86b4dd6b4d16b4c66b4bb6b4af6,
        0xb4a46b4996b48e6b4826b4776b46c6b4616b4566b44b6b4416b4366b42b6b421,
        0x6b4166b40b6b4016b3f66b3ec6b3e26b3d76b3cd6b3c36b3b96b3af6b3a56b39,
        0xb6b3916b3876b37d6b3736b3696b3606b3566b34d6b3436b33a6b3306b3276b3,
        0x1e6b3146b30b6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2bb6b2b26b,
        0x2a96b2a16b2986b2906b2876b27f6b2776b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21f6b2176b20f6b2086b2006b1f96b1f16b1ea6b1e3,
        0x6b1db6b1d46b1cd6b1c66b1bf6b1b86b1b16b1aa6b1a36b19c6b1966b18f6b18,
        0x86b1826b17b6b1756b16e6b1686b1626b15b6b1556b14f6b1496b1436b13d6b1,
        0x376b1316b12b6b1266b1206b11a6b1156b10f6b10a6b1046b0ff6b0f96b0f46b,
        0x0ef6b0ea6b0e56b0e06b0db6b0d66b0d16b0cc6b0c76b0c26b0be6b0b96b0b56,
        0xb0b06b0ac6b0a76b0a36b09e6b09a6b0966b0926b08e6b08a6b0866b0826b07e,
        0x6b07a6b0776b0736b06f6b06c6b0686b0656b0616b05e6b05b6b0586b0546b05,
        0x16b04e6b04b6b0486b0456b0436b0406b03d6b03a6b0386b0356b0336b0306b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fe767f8767ea767d6767bb7679a767737674576711766d776696766507660,
        0x5765b47655d76501764a17643c763d276363762f07627a761ff76181760ff760,
        0x7a75ff275f6775ed975e4975db675d2175c8a75bf175b5675aba75a1c7597c75,
        0x8dc7583a75797756f37564f755aa755047545d753b77531075268751c1751197,
        0x507174fca74f2274e7b74dd374d2c74c8574bdf74b3874a93749ed74948748a4,
        0x748007475d746ba7461874576744d57443574395742f674258741ba7411d7408,
        0x173fe673f4b73eb173e1873d8073ce873c5173bbb73b2673a91739fe7396b738,
        0xd973847737b773727736987360a7357c734f073464733d97334e732c57323c73,
        0x1b47312d730a67302072f9b72f1772e9372e1172d8f72d0d72c8d72c0d72b8e7,
        0x2b0f72a9172a14729987291c728a172827727ad72734726bc72644725cd72557,
        0x724e17246c723f872384723117229f7222d721bb7214b720da7206b71ffc71f8,
        0xe71f2071eb371e4671dda71d6f71d0471c9971c3071bc671b5e71af671a8e71a,
        0x27719c07195a718f5718907182b717c771763717007169e7163c715da7157971,
        0x518714b871459713f97139b7133c712de7128171224711c77116b71110710b47,
        0x105a70fff70fa570f4c70ef370e9a70e4270dea70d9270d3b70ce470c8e70c38,
        0x70be370b8e70b3970ae470a9070a3d709e97099770944708f2708a07084f707f,
        0xd707ad7075c7070c706bc7066d7061e705cf7058170533704e5704987044b703,
        0xfe703b2703657031a702ce7028370238701ee701a37015970110700c67007d70,
        0x0356ffec6ffa46ff5c6ff146fecd6fe866fe3f6fdf96fdb36fd6d6fd276fce26,
        0xfc9c6fc586fc136fbcf6fb8b6fb476fb036fac06fa7d6fa3a6f9f86f9b56f973,
        0x6f9326f8f06f8af6f86e6f82d6f7ec6f7ac6f76c6f72c6f6ec6f6ad6f66e6f62,
        0xf6f5f06f5b26f5746f5366f4f86f4ba6f47d6f4406f4036f3c66f38a6f34d6f3,
        0x116f2d56f29a6f25e6f2236f1e86f1ad6f1736f1386f0fe6f0c46f08a6f0516f,
        0x0176efde6efa56ef6c6ef346eefb6eec36ee8b6ee536ee1b6ede46edad6ed766,
        0xed3f6ed086ecd16ec9b6ec656ec2f6ebf96ebc36eb8e6eb596eb236eaee6eaba,
        0x6ea856ea516ea1c6e9e86e9b46e9806e94d6e9196e8e66e8b36e8806e84d6e81,
        0xb6e7e86e7b66e7846e7526e7206e6ee6e6bd6e68c6e65a6e6296e5f86e5c86e5,
        0x976e5676e5366e5066e4d66e4a66e4776e4476e4186e3e96e3ba6e38b6e35c6e,
        0x32d6e2ff6e2d06e2a26e2746e2466e2186e1ea6e1bd6e18f6e1626e1356e1086,
        0xe0db6e0ae6e0826e0556e0296dffd6dfd16dfa56df796df4d6df226def66decb,
        0x6dea06de756de4a6de1f6ddf56ddca6dda06dd756dd4b6dd216dcf76dcce6dca,
        0x46dc7a6dc516dc286dbfe6dbd56dbac6db846db5b6db326db0a6dae16dab96da,
        0x916da696da416da196d9f26d9ca6d9a36d97b6d9546d92d6d9066d8df6d8b86d,
        0x8926d86b6d8456d81e6d7f86d7d26d7ac6d7866d7606d73a6d7156d6ef6d6ca6,
        0xd6a56d6806d65b6d6366d6116d5ec6d5c76d5a36d57e6d55a6d5366d5126d4ed,
        0x6d4ca6d4a66d4826d45e6d43b6d4176d3f46d3d16d3ad6d38a6d3676d3456d32,
        0x26d2ff6d2dd6d2ba6d2986d2756d2536d2316d20f6d1ed6d1cb6d1aa6d1886d1,
        0x666d1456d1246d1026d0e16d0c06d09f6d07e6d05d6d03c6d01c6cffb6cfdb6c,
        0xfba6cf9a6cf7a6cf5a6cf3a6cf1a6cefa6ceda6ceba6ce9b6ce7b6ce5c6ce3d6,
        0xce1d6cdfe6cddf6cdc06cda16cd826cd646cd456cd266cd086cce96cccb6ccad,
        0x6cc8f6cc706cc526cc356cc176cbf96cbdb6cbbe6cba06cb836cb656cb486cb2,
        0xb6cb0e6caf16cad46cab76ca9a6ca7d6ca616ca446ca276ca0b6c9ef6c9d26c9,
        0xb66c99a6c97e6c9626c9466c92a6c90f6c8f36c8d76c8bc6c8a06c8856c86a6c,
        0x84e6c8336c8186c7fd6c7e26c7c76c7ad6c7926c7776c75d6c7426c7286c70e6,
        0xc6f36c6d96c6bf6c6a56c68b6c6716c6576c63d6c6246c60a6c5f06c5d76c5be,
        0x6c5a46c58b6c5726c5596c53f6c5266c50d6c4f56c4dc6c4c36c4aa6c4926c47,
        0x96c4616c4486c4306c4186c4006c3e86c3cf6c3b76c3a06c3886c3706c3586c3,
        0x406c3296c3116c2fa6c2e36c2cb6c2b46c29d6c2866c26f6c2576c2416c22a6c,
        0x2136c1fc6c1e56c1cf6c1b86c1a26c18b6c1756c15f6c1486c1326c11c6c1066,
        0xc0f06c0da6c0c46c0af6c0996c0836c06e6c0586c0426c02d6c0186c0026bfed,
        0x6bfd86bfc36bfae6bf996bf846bf6f6bf5a6bf456bf316bf1c6bf086bef36bed,
        0xf6beca6beb66bea26be8d6be796be656be516be3d6be296be156be026bdee6bd,
        0xda6bdc76bdb36bda06bd8c6bd796bd656bd526bd3f6bd2c6bd196bd066bcf36b,
        0xce06bccd6bcba6bca76bc956bc826bc706bc5d6bc4b6bc386bc266bc146bc016,
        0xbbef6bbdd6bbcb6bbb96bba76bb956bb846bb726bb606bb4e6bb3d6bb2b6bb1a,
        0x6bb086baf76bae66bad46bac36bab26baa16ba906ba7f6ba6e6ba5d6ba4c6ba3,
        0xc6ba2b6ba1a6ba0a6b9f96b9e96b9d86b9c86b9b86b9a76b9976b9876b9776b9,
        0x676b9576b9476b9376b9276b9176b9086b8f86b8e86b8d96b8c96b8ba6b8ab6b,
        0x89b6b88c6b87d6b86e6b85e6b84f6b8406b8316b8226b8146b8056b7f66b7e76,
        0xb7d96b7ca6b7bc6b7ad6b79f6b7906b7826b7746b7666b7576b7496b73b6b72d,
        0x6b71f6b7126b7046b6f66b6e86b6da6b6cd6b6bf6b6b26b6a46b6976b68a6b67,
        0xc6b66f6b6626b6556b6486b63b6b62e6b6216b6146b6076b5fa6b5ed6b5e16b5,
        0xd46b5c86b5bb6b5af6b5a26b5966b5896b57d6b5716b5656b5596b54d6b5416b,
        0x5356b5296b51d6b5116b5066b4fa6b4ee6b4e36b4d76b4cc6b4c06b4b56b4aa6,
        0xb49e6b4936b4886b47d6b4726b4676b45c6b4516b4466b43b6b4316b4266b41b,
        0x6b4116b4066b3fc6b3f16b3e76b3dc6b3d26b3c86b3be6b3b46b3aa6b3a06b39,
        0x66b38c6b3826b3786b36e6b3656b35b6b3516b3486b33e6b3356b32c6b3226b3,
        0x196b3106b3076b2fd6b2f46b2eb6b2e26b2d96b2d16b2c86b2bf6b2b66b2ae6b,
        0x2a56b29c6b2946b28c6b2836b27b6b2726b26a6b2626b25a6b2526b24a6b2426,
        0xb23a6b2326b22a6b2226b21b6b2136b20c6b2046b1fc6b1f56b1ee6b1e66b1df,
        0x6b1d86b1d16b1c96b1c26b1bb6b1b46b1ad6b1a76b1a06b1996b1926b18c6b18,
        0x56b17f6b1786b1726b16b6b1656b15f6b1586b1526b14c6b1466b1406b13a6b1,
        0x346b12e6b1296b1236b11d6b1176b1126b10c6b1076b1016b0fc6b0f76b0f26b,
        0x0ec6b0e76b0e26b0dd6b0d86b0d36b0ce6b0c96b0c56b0c06b0bb6b0b76b0b26,
        0xb0ae6b0a96b0a56b0a16b09c6b0986b0946b0906b08c6b0886b0846b0806b07c,
        0x6b0796b0756b0716b06e6b06a6b0676b0636b0606b05c6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03e6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0286b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 186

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
        checkHeight grid (reachTick 140 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 186 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 186 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 186 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 186 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 186 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 186 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P186
