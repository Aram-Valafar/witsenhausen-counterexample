import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3de7b3777b2cf7b1ea7b0cd7af827ae077ac6b7aaaf7a8da7a6f17a4f,
        0xc7a2fc7a0f479ee879cdd79ad2798cb796c8794c8792d0790e078ef678d1278b,
        0x37789657879a785d77841c78269780bf77f1c77d8077bed77a60778da7775c77,
        0x5e47747477309771a47704676eee76d9b76c4e76b06769c4768877674f7661c7,
        0x64ed763c37629e7617d7606075f4875e3375d2275c1575b0c75a077590575806,
        0x7570b756137551e7542d7533e752527516a7508474fa074ec074de274d0774c2,
        0xe74b5874a84749b3748e3748167474c74683745bd744f87443674376742b8741,
        0xfb741417408873fd173f1c73e6873db773d0773c5873bac73b0173a57739af73,
        0x90873863737c07371e7367d735dd7353f734a3734077336d732d47323d731a67,
        0x31117307d72fea72f5972ec872e3972dab72d1d72c9172c0672b7c72af372a6b,
        0x729e47295e728d972855727d272750726cf7264e725cf72550724d272455723d,
        0x97235e722e47226a721f172179721027208c7201671fa171f2d71eba71e4771d,
        0xd571d6371cf371c8371c1471ba571b3771aca71a5d719f2719867191c718b271,
        0x848717df7177771710716a871642715dc7157771512714ae7144a713e7713857,
        0x1323712c17126071200711a071141710e2710837102570fc870f6b70f0f70eb3,
        0x70e5770dfc70da270d4770cee70c9570c3c70be370b8c70b3470add70a8670a3,
        0x0709db7098570930708dc7088870834707e07078d7073b706e97069770646705,
        0xf4705a47055370504704b47046570416703c7703797032b702de702917024470,
        0x1f8701ac7016070114700c97007e700346ffea6ffa06ff566ff0d6fec46fe7c6,
        0xfe336fdeb6fda46fd5c6fd156fcce6fc886fc426fbfc6fbb66fb716fb2c6fae7,
        0x6faa26fa5e6fa1a6f9d66f9936f9506f90d6f8ca6f8886f8466f8046f7c26f78,
        0x16f7406f6ff6f6be6f67e6f63e6f5fe6f5be6f57f6f5406f5016f4c26f4846f4,
        0x466f4086f3ca6f38c6f34f6f3126f2d56f2996f25c6f2206f1e46f1a86f16d6f,
        0x1326f0f66f0bc6f0816f0466f00c6efd26ef986ef5f6ef256eeec6eeb36ee7a6,
        0xee426ee096edd16ed996ed616ed2a6ecf26ecbb6ec846ec4d6ec166ebe06ebaa,
        0x6eb736eb3d6eb086ead26ea9d6ea686ea336e9fe6e9c96e9946e9606e92c6e8f,
        0x86e8c46e8916e85d6e82a6e7f76e7c46e7916e75e6e72c6e6fa6e6c76e6956e6,
        0x646e6326e6006e5cf6e59e6e56d6e53c6e50b6e4db6e4aa6e47a6e44a6e41a6e,
        0x3ea6e3bb6e38b6e35c6e32d6e2fe6e2cf6e2a06e2726e2436e2156e1e76e1b96,
        0xe18b6e15d6e12f6e1026e0d56e0a76e07a6e04e6e0216dff46dfc86df9b6df6f,
        0x6df436df176deeb6dec06de946de696de3d6de126dde76ddbc6dd916dd676dd3,
        0xc6dd126dce86dcbe6dc936dc6a6dc406dc166dbed6dbc36db9a6db716db486db,
        0x1f6daf66dacd6daa56da7d6da546da2c6da046d9dc6d9b46d98c6d9656d93d6d,
        0x9166d8ef6d8c76d8a06d8796d8536d82c6d8056d7df6d7b96d7926d76c6d7466,
        0xd7206d6fa6d6d56d6af6d6896d6646d63f6d61a6d5f46d5d06d5ab6d5866d561,
        0x6d53d6d5186d4f46d4d06d4ab6d4876d4636d4406d41c6d3f86d3d56d3b16d38,
        0xe6d36b6d3486d3246d3026d2df6d2bc6d2996d2776d2546d2326d2106d1ed6d1,
        0xcb6d1a96d1886d1666d1446d1226d1016d0df6d0be6d09d6d07c6d05b6d03a6d,
        0x0196cff86cfd76cfb76cf966cf766cf566cf356cf156cef56ced56ceb56ce956,
        0xce766ce566ce376ce176cdf86cdd86cdb96cd9a6cd7b6cd5c6cd3d6cd1f6cd00,
        0x6cce16ccc36cca46cc866cc686cc496cc2b6cc0d6cbef6cbd26cbb46cb966cb7,
        0x96cb5b6cb3e6cb206cb036cae66cac96caac6ca8f6ca726ca556ca386ca1b6c9,
        0xff6c9e26c9c66c9aa6c98d6c9716c9556c9396c91d6c9016c8e56c8ca6c8ae6c,
        0x8936c8776c85c6c8406c8256c80a6c7ef6c7d46c7b96c79e6c7836c7686c74e6,
        0xc7336c7186c6fe6c6e46c6c96c6af6c6956c67b6c6616c6476c62d6c6136c5f9,
        0x6c5e06c5c66c5ad6c5936c57a6c5606c5476c52e6c5156c4fc6c4e36c4ca6c4b,
        0x16c4986c4806c4676c44f6c4366c41e6c4056c3ed6c3d56c3bd6c3a56c38d6c3,
        0x756c35d6c3456c32d6c3166c2fe6c2e76c2cf6c2b86c2a06c2896c2726c25b6c,
        0x2446c22d6c2166c1ff6c1e86c1d16c1bb6c1a46c18e6c1776c1616c14a6c1346,
        0xc11e6c1086c0f16c0db6c0c56c0b06c09a6c0846c06e6c0596c0436c02d6c018,
        0x6c0036bfed6bfd86bfc36bfae6bf986bf836bf6e6bf5a6bf456bf306bf1b6bf0,
        0x66bef26bedd6bec96beb46bea06be8c6be786be636be4f6be3b6be276be136bd,
        0xff6bdec6bdd86bdc46bdb06bd9d6bd896bd766bd636bd4f6bd3c6bd296bd156b,
        0xd026bcef6bcdc6bcc96bcb76bca46bc916bc7e6bc6c6bc596bc476bc346bc226,
        0xbc0f6bbfd6bbeb6bbd96bbc76bbb46bba26bb916bb7f6bb6d6bb5b6bb496bb38,
        0x6bb266bb156bb036baf26bae06bacf6babe6baac6ba9b6ba8a6ba796ba686ba5,
        0x76ba466ba366ba256ba146ba046b9f36b9e26b9d26b9c16b9b16b9a16b9916b9,
        0x806b9706b9606b9506b9406b9306b9206b9116b9016b8f16b8e16b8d26b8c26b,
        0x8b36b8a36b8946b8856b8756b8666b8576b8486b8396b82a6b81b6b80c6b7fd6,
        0xb7ee6b7e06b7d16b7c26b7b46b7a56b7976b7896b77a6b76c6b75e6b7506b741,
        0x6b7336b7256b7176b7096b6fc6b6ee6b6e06b6d26b6c56b6b76b6aa6b69c6b68,
        0xf6b6816b6746b6676b6596b64c6b63f6b6326b6256b6186b60b6b5fe6b5f26b5,
        0xe56b5d86b5cc6b5bf6b5b26b5a66b59a6b58d6b5816b5756b5686b55c6b5506b,
        0x5446b5386b52c6b5206b5146b5096b4fd6b4f16b4e56b4da6b4ce6b4c36b4b76,
        0xb4ac6b4a16b4966b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4336b428,
        0x6b41d6b4126b4086b3fd6b3f36b3e86b3de6b3d46b3c96b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b36f6b3666b35c6b3526b3496b33f6b3366b32c6b3,
        0x236b31a6b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2736b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1586b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f16b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3ef7b3aa7b3237b25c7b15a7b0267aec27ad367ab8a7a9c17a7e27a5f27a3f,
        0x87a1f479fea79dde79bd3799cb797c5795c4793c8791d478fe778e0078c2178a,
        0x4b7887c786b6784f7783407819177feb77e4c77cb477b247799b778197769e77,
        0x52a773bc77255770f376f9876e4376cf376ba976a6476924767ea766b4765837,
        0x6457763307620c760ee75fd375ebc75daa75c9b75b9075a89759857588575788,
        0x7568e75598754a5753b4752c7751dd750f67501174f3074e5074d7474c9a74bc,
        0x274aed74a1b7494a7487c747b1746e7746207455a74497743d67431674259741,
        0x9d740e47402c73f7673ec273e0f73d5e73caf73c0273b5673aab73a037395b73,
        0x8b5738117376e736cd7362d7358e734f173455733ba7332073288731f17315b7,
        0x30c77303472fa172f1072e8072df272d6472cd772c4c72bc172b3872aaf72a28,
        0x729a17291c7289772814727917270f7268e7260e7258f7251172494724177239,
        0xc72321722a77222e721b57213e720c77205171fdb71f6771ef371e8071e0e71d,
        0x9c71d2b71cbb71c4b71bdc71b6e71b0171a9471a27719bc71951718e67187d71,
        0x814717ab71743716dc716757160f715a971544714e07147c71419713b6713547,
        0x12f27129171230711d07117071111710b27105470ff770f9970f3d70ee170e85,
        0x70e2a70dcf70d7470d1b70cc170c6870c1070bb770b6070b0970ab270a5b70a0,
        0x5709b07095b70906708b27085e7080a707b77076470712706c07066e7061d705,
        0xcc7057c7052b704dc7048c7043d703ef703a07035270305702b77026a7021e70,
        0x1d1701867013a700ef700a4700597000f6ffc56ff7b6ff326fee96fea06fe576,
        0xfe0f6fdc76fd806fd396fcf26fcab6fc656fc1f6fbd96fb936fb4e6fb096fac4,
        0x6fa806fa3c6f9f86f9b56f9716f92e6f8eb6f8a96f8676f8256f7e36f7a16f76,
        0x06f71f6f6de6f69e6f65e6f61e6f5de6f59e6f55f6f5206f4e16f4a36f4656f4,
        0x266f3e96f3ab6f36e6f3306f2f46f2b76f27a6f23e6f2026f1c66f18b6f14f6f,
        0x1146f0d96f09e6f0646f0296efef6efb56ef7c6ef426ef096eed06ee976ee5e6,
        0xee256eded6edb56ed7d6ed456ed0e6ecd76ec9f6ec686ec326ebfb6ebc56eb8e,
        0x6eb586eb236eaed6eab76ea826ea4d6ea186e9e36e9af6e97a6e9466e9126e8d,
        0xe6e8aa6e8776e8436e8106e7dd6e7aa6e7786e7456e7136e6e06e6ae6e67c6e6,
        0x4b6e6196e5e86e5b76e5856e5546e5246e4f36e4c36e4926e4626e4326e4026e,
        0x3d36e3a36e3746e3446e3156e2e66e2b76e2896e25a6e22c6e1fe6e1d06e1a26,
        0xe1746e1466e1196e0eb6e0be6e0916e0646e0376e00a6dfde6dfb16df856df59,
        0x6df2d6df016ded56deaa6de7e6de536de286ddfd6ddd26dda76dd7c6dd526dd2,
        0x76dcfd6dcd36dca86dc7f6dc556dc2b6dc016dbd86dbaf6db856db5c6db336db,
        0x0b6dae26dab96da916da686da406da186d9f06d9c86d9a06d9796d9516d92a6d,
        0x9026d8db6d8b46d88d6d8666d83f6d8196d7f26d7cc6d7a56d77f6d7596d7336,
        0xd70d6d6e76d6c26d69c6d6776d6516d62c6d6076d5e26d5bd6d5986d5746d54f,
        0x6d52a6d5066d4e26d4be6d4996d4756d4526d42e6d40a6d3e66d3c36d3a06d37,
        0xc6d3596d3366d3136d2f06d2cd6d2ab6d2886d2656d2436d2216d1ff6d1dc6d1,
        0xba6d1986d1776d1556d1336d1126d0f06d0cf6d0ad6d08c6d06b6d04a6d0296d,
        0x0086cfe86cfc76cfa76cf866cf666cf456cf256cf056cee56cec56cea56ce866,
        0xce666ce466ce276ce076cde86cdc96cdaa6cd8b6cd6c6cd4d6cd2e6cd0f6ccf1,
        0x6ccd26ccb46cc956cc776cc596cc3a6cc1c6cbfe6cbe16cbc36cba56cb876cb6,
        0xa6cb4c6cb2f6cb126caf46cad76caba6ca9d6ca806ca636ca466ca2a6ca0d6c9,
        0xf16c9d46c9b86c99c6c97f6c9636c9476c92b6c90f6c8f36c8d86c8bc6c8a06c,
        0x8856c8696c84e6c8336c8176c7fc6c7e16c7c66c7ab6c7906c7766c75b6c7406,
        0xc7266c70b6c6f16c6d66c6bc6c6a26c6886c66e6c6546c63a6c6206c6066c5ed,
        0x6c5d36c5b96c5a06c5866c56d6c5546c53b6c5216c5086c4ef6c4d76c4be6c4a,
        0x56c48c6c4736c45b6c4426c42a6c4126c3f96c3e16c3c96c3b16c3996c3816c3,
        0x696c3516c3396c3226c30a6c2f26c2db6c2c36c2ac6c2956c27e6c2666c24f6c,
        0x2386c2216c20a6c1f36c1dd6c1c66c1af6c1996c1826c16c6c1556c13f6c1296,
        0xc1136c0fd6c0e66c0d06c0ba6c0a56c08f6c0796c0636c04e6c0386c0236c00d,
        0x6bff86bfe36bfcd6bfb86bfa36bf8e6bf796bf646bf4f6bf3a6bf266bf116bef,
        0xc6bee86bed36bebf6beaa6be966be826be6d6be596be456be316be1d6be096bd,
        0xf56bde26bdce6bdba6bda76bd936bd806bd6c6bd596bd466bd326bd1f6bd0c6b,
        0xcf96bce66bcd36bcc06bcad6bc9a6bc886bc756bc626bc506bc3d6bc2b6bc196,
        0xbc066bbf46bbe26bbd06bbbe6bbab6bb9a6bb886bb766bb646bb526bb416bb2f,
        0x6bb1d6bb0c6bafa6bae96bad86bac66bab56baa46ba936ba826ba716ba606ba4,
        0xf6ba3e6ba2d6ba1c6ba0c6b9fb6b9eb6b9da6b9ca6b9b96b9a96b9996b9886b9,
        0x786b9686b9586b9486b9386b9286b9186b9096b8f96b8e96b8da6b8ca6b8bb6b,
        0x8ab6b89c6b88c6b87d6b86e6b85f6b8506b8406b8316b8226b8146b8056b7f66,
        0xb7e76b7d86b7ca6b7bb6b7ad6b79e6b7906b7816b7736b7656b7576b7486b73a,
        0x6b72c6b71e6b7106b7036b6f56b6e76b6d96b6cb6b6be6b6b06b6a36b6956b68,
        0x86b67b6b66d6b6606b6536b6466b6396b62c6b61f6b6126b6056b5f86b5eb6b5,
        0xdf6b5d26b5c56b5b96b5ac6b5a06b5936b5876b57b6b56e6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50e6b5036b4f76b4eb6b4e06b4d46b4c96b4bd6b4b26,
        0xb4a66b49b6b4906b4856b47a6b46f6b4636b4596b44e6b4436b4386b42d6b422,
        0x6b4186b40d6b4036b3f86b3ee6b3e36b3d96b3cf6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1e6b3156b30c6b3036b2f96b2f06b2e76b2de6b2d56b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2986b2906b2876b27f6b2776b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2176b20f6b2076b2006b1f86b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cc6b1c56b1be6b1b76b1b06b1a96b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 205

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
        checkHeight grid (reachTick 140 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 205 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 205 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 205 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 205 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 205 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 205 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P205
