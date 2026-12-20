import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fd753f5753e7753d4753bc7539e7537b7535375326752f4752bd7528,
        0x175240751fb751b17516375111750ba750607500274fa074f3b74ed274e6674d,
        0xf674d8474d0f74c9774c1d74ba074b2074a9f74a1b749967490e74885747fb74,
        0x76e746e174652745c2745307449e7440b74377742e27424c741b67411f740887,
        0x3ff073f5873ec073e2873d8f73cf673c5d73bc573b2c73a93739fa73962738c9,
        0x7383173799737027366a735d37353c734a6734107337b732e673251731bd7312,
        0x9730967300372f7172ee072e4f72dbe72d2e72c9f72c1072b8272af472a67729,
        0xdb7294f728c47283a727b0727277269e726167258f7250872482723fd7237872,
        0x2f472271721ee7216c720ea7206971fe971f6971eea71e6c71dee71d7171cf47,
        0x1c7871bfd71b8371b0871a8f71a167199e71926718af71839717c37174e716d9,
        0x71665715f27157f7150d7149b7142a713b971349712d97126a711fc7118e7112,
        0x1710b47104870fdc70f7170f0670e9c70e3270dc970d6070cf870c9170c2970b,
        0xc370b5d70af770a9270a2d709c970965709027089f7083d707db707797071870,
        0x6b870658705f8705997053a704dc7047e70421703c4703677030b702af702547,
        0x01f97019e70144700ea70091700386ffdf6ff876ff306fed86fe816fe2b6fdd4,
        0x6fd7e6fd296fcd46fc7f6fc2b6fbd66fb836fb2f6fadc6fa8a6fa386f9e66f99,
        0x46f9436f8f26f8a16f8516f8016f7b26f7626f7136f6c56f6766f6286f5db6f5,
        0x8d6f5406f4f46f4a76f45b6f40f6f3c46f3796f32e6f2e36f2996f24f6f2056f,
        0x1bc6f1736f12a6f0e16f0996f0516f0096efc26ef7a6ef346eeed6eea66ee606,
        0xee1a6edd56ed906ed4b6ed066ecc16ec7d6ec396ebf56ebb26eb6e6eb2b6eae8,
        0x6eaa66ea646ea216e9e06e99e6e95d6e91c6e8db6e89a6e85a6e81a6e7da6e79,
        0xa6e75a6e71b6e6dc6e69d6e65f6e6206e5e26e5a46e5666e5296e4ec6e4af6e4,
        0x726e4356e3f96e3bc6e3806e3456e3096e2cd6e2926e2576e21c6e1e26e1a76e,
        0x16d6e1336e0f96e0c06e0866e04d6e0146dfdb6dfa26df6a6df326def96dec26,
        0xde8a6de526de1b6dde46ddad6dd766dd3f6dd096dcd26dc9c6dc666dc306dbfb,
        0x6dbc56db906db5b6db266daf16dabd6da886da546da206d9ec6d9b86d9856d95,
        0x16d91e6d8eb6d8b86d8856d8526d8206d7ee6d7bb6d7896d7586d7266d6f46d6,
        0xc36d6926d6616d6306d5ff6d5ce6d59e6d56d6d53d6d50d6d4dd6d4ad6d47e6d,
        0x44e6d41f6d3f06d3c16d3926d3636d3346d3066d2d86d2a96d27b6d24d6d21f6,
        0xd1f26d1c46d1976d16a6d13d6d1106d0e36d0b66d0896d05d6d0316d0046cfd8,
        0x6cfac6cf816cf556cf296cefe6ced26cea76ce7c6ce516ce266cdfc6cdd16cda,
        0x76cd7c6cd526cd286ccfe6ccd46ccab6cc816cc586cc2e6cc056cbdc6cbb36cb,
        0x8a6cb616cb396cb106cae86cabf6ca976ca6f6ca476ca1f6c9f76c9d06c9a86c,
        0x9816c9596c9326c90b6c8e46c8bd6c8976c8706c8496c8236c7fd6c7d66c7b06,
        0xc78a6c7646c73f6c7196c6f36c6ce6c6a86c6836c65e6c6396c6146c5ef6c5ca,
        0x6c5a66c5816c55c6c5386c5146c4f06c4cc6c4a86c4846c4606c43c6c4196c3f,
        0x56c3d26c3af6c38b6c3686c3456c3226c3006c2dd6c2ba6c2986c2756c2536c2,
        0x316c20f6c1ec6c1cb6c1a96c1876c1656c1446c1226c1016c0df6c0be6c09d6c,
        0x07c6c05b6c03a6c0196bff96bfd86bfb76bf976bf776bf566bf366bf166bef66,
        0xbed66beb66be976be776be576be386be186bdf96bdda6bdbb6bd9c6bd7d6bd5e,
        0x6bd3f6bd206bd026bce36bcc46bca66bc886bc696bc4b6bc2d6bc0f6bbf16bbd,
        0x36bbb66bb986bb7a6bb5d6bb3f6bb226bb056bae86baca6baad6ba906ba746ba,
        0x576ba3a6ba1d6ba016b9e46b9c86b9ac6b98f6b9736b9576b93b6b91f6b9036b,
        0x8e76b8cb6b8b06b8946b8796b85d6b8426b8276b80b6b7f06b7d56b7ba6b79f6,
        0xb7846b7696b74f6b7346b71a6b6ff6b6e56b6ca6b6b06b6966b67c6b6626b648,
        0x6b62e6b6146b5fa6b5e06b5c76b5ad6b5946b57a6b5616b5486b52e6b5156b4f,
        0xc6b4e36b4ca6b4b16b4986b4806b4676b44e6b4366b41d6b4056b3ed6b3d46b3,
        0xbc6b3a46b38c6b3746b35c6b3446b32c6b3156b2fd6b2e56b2ce6b2b66b29f6b,
        0x2886b2706b2596b2426b22b6b2146b1fd6b1e66b1cf6b1b96b1a26b18b6b1756,
        0xb15e6b1486b1316b11b6b1056b0ef6b0d96b0c36b0ad6b0976b0816b06b6b055,
        0x6b0406b02a6b0146afff6afea6afd46afbf6afaa6af946af7f6af6a6af556af4,
        0x06af2c6af176af026aeed6aed96aec46aeb06ae9b6ae876ae726ae5e6ae4a6ae,
        0x366ae226ae0e6adfa6ade66add26adbe6adab6ad976ad836ad706ad5c6ad496a,
        0xd366ad226ad0f6acfc6ace96acd66acc36acb06ac9d6ac8a6ac776ac646ac526,
        0xac3f6ac2d6ac1a6ac086abf56abe36abd16abbf6abad6ab9a6ab886ab766ab65,
        0x6ab536ab416ab2f6ab1e6ab0c6aafa6aae96aad76aac66aab56aaa36aa926aa8,
        0x16aa706aa5f6aa4e6aa3d6aa2c6aa1b6aa0a6a9fa6a9e96a9d86a9c86a9b76a9,
        0xa76a9976a9866a9766a9666a9566a9466a9366a9266a9166a9066a8f66a8e66a,
        0x8d66a8c76a8b76a8a86a8986a8896a8796a86a6a85b6a84c6a83c6a82d6a81e6,
        0xa80f6a8006a7f16a7e36a7d46a7c56a7b66a7a86a7996a78b6a77c6a76e6a760,
        0x6a7516a7436a7356a7276a7196a70b6a6fd6a6ef6a6e16a6d36a6c56a6b86a6a,
        0xa6a69c6a68f6a6816a6746a6676a6596a64c6a63f6a6326a6256a6186a60b6a5,
        0xfe6a5f16a5e46a5d76a5ca6a5be6a5b16a5a56a5986a58c6a57f6a5736a5676a,
        0x55a6a54e6a5426a5366a52a6a51e6a5126a5066a4fa6a4ee6a4e36a4d76a4cb6,
        0xa4c06a4b46a4a96a49e6a4926a4876a47c6a4716a4656a45a6a44f6a4446a439,
        0x6a42f6a4246a4196a40e6a4046a3f96a3ef6a3e46a3da6a3cf6a3c56a3bb6a3b,
        0x06a3a66a39c6a3926a3886a37e6a3746a36a6a3616a3576a34d6a3446a33a6a3,
        0x306a3276a31e6a3146a30b6a3026a2f86a2ef6a2e66a2dd6a2d46a2cb6a2c26a,
        0x2b96a2b16a2a86a29f6a2976a28e6a2866a27d6a2756a26c6a2646a25c6a2546,
        0xa24b6a2436a23b6a2336a22b6a2246a21c6a2146a20c6a2056a1fd6a1f66a1ee,
        0x6a1e76a1df6a1d86a1d16a1c96a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x26a18b6a1846a17e6a1776a1716a16a6a1646a15d6a1576a1516a14b6a1456a1,
        0x3e6a1386a1336a12d6a1276a1216a11b6a1166a1106a10a6a1056a0ff6a0fa6a,
        0x0f56a0ef6a0ea6a0e56a0e06a0db6a0d66a0d16a0cc6a0c76a0c26a0bd6a0b96,
        0xa0b46a0b06a0ab6a0a76a0a26a09e6a09a6a0956a0916a08d6a0896a0856a081,
        0x6a07d6a0796a0766a0726a06e6a06b6a0676a0646a0606a05d6a05a6a0566a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753f9753ee753de753c8753ad7538d753677533d7530d752d87529f7526,
        0x07521e751d67518a7513a750e57508d7503174fd174f6d74f0674e9c74e2e74d,
        0xbd74d4a74cd374c5a74bde74b6074ae074a5d749d974952748ca74840747b474,
        0x727746997460974579744e774454743c07432c74297742017416a740d37403c7,
        0x3fa473f0c73e7473ddb73d4273caa73c1173b7873adf73a46739ae739157387d,
        0x737e57374d736b67361e73587734f17345b733c5733307329b7320773173730d,
        0xf7304c72fba72f2872e9772e0672d7672ce672c5772bc972b3b72aae72a21729,
        0x957290a7287f727f57276b726e27265a725d27254b724c57243f723ba7233672,
        0x2b27222f721ac7212b720a97202971fa971f2971eab71e2d71daf71d3271cb67,
        0x1c3b71bc071b4571acc71a52719da71962718eb71874717fe71788717137169f,
        0x7162b715b871546714d371462713f17138171311712a271233711c571157710e,
        0xa7107e7101270fa670f3b70ed170e6770dfd70d9570d2c70cc470c5d70bf670b,
        0x9070b2a70ac470a5f709fb7099770933708d07086e7080c707aa70749706e870,
        0x68870628705c97056a7050b704ad7044f703f27039570339702dd70281702267,
        0x01cb7017170117700be700647000c6ffb36ff5b6ff046fead6fe566fdff6fda9,
        0x6fd546fcfe6fca96fc556fc006fbad6fb596fb066fab36fa616fa0e6f9bd6f96,
        0xb6f91a6f8c96f8796f8296f7d96f78a6f73b6f6ec6f69e6f64f6f6026f5b46f5,
        0x676f51a6f4cd6f4816f4356f3ea6f39e6f3536f3086f2be6f2746f22a6f1e06f,
        0x1976f14e6f1056f0bd6f0756f02d6efe56ef9e6ef576ef106eeca6ee836ee3d6,
        0xedf86edb26ed6d6ed286ece36ec9f6ec5b6ec176ebd36eb906eb4d6eb0a6eac7,
        0x6ea856ea426ea016e9bf6e97d6e93c6e8fb6e8ba6e87a6e83a6e7fa6e7ba6e77,
        0xa6e73b6e6fc6e6bd6e67e6e63f6e6016e5c36e5856e5486e50a6e4cd6e4906e4,
        0x536e4176e3da6e39e6e3626e3276e2eb6e2b06e2756e23a6e1ff6e1c56e18a6e,
        0x1506e1166e0dc6e0a36e06a6e0306dff76dfbf6df866df4e6df166dedd6dea66,
        0xde6e6de366ddff6ddc86dd916dd5a6dd246dced6dcb76dc816dc4b6dc166dbe0,
        0x6dbab6db766db406db0c6dad76daa26da6e6da3a6da066d9d26d99e6d96b6d93,
        0x76d9046d8d16d89e6d86c6d8396d8076d7d46d7a26d7706d73f6d70d6d6dc6d6,
        0xaa6d6796d6486d6176d5e66d5b66d5856d5556d5256d4f56d4c56d4966d4666d,
        0x4376d4076d3d86d3a96d37a6d34c6d31d6d2ef6d2c06d2926d2646d2366d2096,
        0xd1db6d1ae6d1806d1536d1266d0f96d0cc6d0a06d0736d0476d01a6cfee6cfc2,
        0x6cf966cf6b6cf3f6cf146cee86cebd6ce926ce676ce3c6ce116cde76cdbc6cd9,
        0x26cd676cd3d6cd136cce96ccc06cc966cc6c6cc436cc1a6cbf06cbc76cb9e6cb,
        0x766cb4d6cb246cafc6cad36caab6ca836ca5b6ca336ca0b6c9e36c9bc6c9946c,
        0x96d6c9466c91f6c8f86c8d16c8aa6c8836c85d6c8366c8106c7e96c7c36c79d6,
        0xc7776c7516c72c6c7066c6e06c6bb6c6966c6706c64b6c6266c6016c5dd6c5b8,
        0x6c5936c56f6c54a6c5266c5026c4de6c4ba6c4966c4726c44e6c42b6c4076c3e,
        0x46c3c06c39d6c37a6c3576c3346c3116c2ee6c2cc6c2a96c2866c2646c2426c2,
        0x206c1fe6c1db6c1ba6c1986c1766c1546c1336c1116c0f06c0cf6c0ad6c08c6c,
        0x06b6c04a6c02a6c0096bfe86bfc86bfa76bf876bf666bf466bf266bf066bee66,
        0xbec66bea66be876be676be486be286be096bde96bdca6bdab6bd8c6bd6d6bd4e,
        0x6bd306bd116bcf26bcd46bcb56bc976bc796bc5a6bc3c6bc1e6bc006bbe26bbc,
        0x56bba76bb896bb6c6bb4e6bb316bb136baf66bad96babc6ba9f6ba826ba656ba,
        0x486ba2c6ba0f6b9f36b9d66b9ba6b99d6b9816b9656b9496b92d6b9116b8f56b,
        0x8d96b8be6b8a26b8866b86b6b8506b8346b8196b7fe6b7e36b7c86b7ad6b7926,
        0xb7776b75c6b7416b7276b70c6b6f26b6d76b6bd6b6a36b6896b66f6b6556b63b,
        0x6b6216b6076b5ed6b5d46b5ba6b5a06b5876b56e6b5546b53b6b5226b5096b4f,
        0x06b4d76b4be6b4a56b48c6b4736b45b6b4426b42a6b4116b3f96b3e16b3c86b3,
        0xb06b3986b3806b3686b3506b3386b3216b3096b2f16b2da6b2c26b2ab6b2936b,
        0x27c6b2656b24e6b2376b21f6b2086b1f26b1db6b1c46b1ad6b1976b1806b1696,
        0xb1536b13d6b1266b1106b0fa6b0e46b0ce6b0b86b0a26b08c6b0766b0606b04a,
        0x6b0356b01f6b00a6aff46afdf6afca6afb46af9f6af8a6af756af606af4b6af3,
        0x66af216af0c6aef86aee36aece6aeba6aea56ae916ae7d6ae686ae546ae406ae,
        0x2c6ae186ae046adf06addc6adc86adb46ada16ad8d6ad7a6ad666ad536ad3f6a,
        0xd2c6ad196ad056acf26acdf6accc6acb96aca66ac936ac816ac6e6ac5b6ac496,
        0xac366ac236ac116abff6abec6abda6abc86abb66aba36ab916ab7f6ab6e6ab5c,
        0x6ab4a6ab386ab266ab156ab036aaf26aae06aacf6aabd6aaac6aa9b6aa8a6aa7,
        0x86aa676aa566aa456aa346aa246aa136aa026a9f16a9e16a9d06a9c06a9af6a9,
        0x9f6a98e6a97e6a96e6a95e6a94e6a93e6a92e6a91e6a90e6a8fe6a8ee6a8de6a,
        0x8cf6a8bf6a8af6a8a06a8906a8816a8726a8626a8536a8446a8356a8266a8176,
        0xa8086a7f96a7ea6a7db6a7cc6a7be6a7af6a7a16a7926a7836a7756a7676a758,
        0x6a74a6a73c6a72e6a7206a7126a7046a6f66a6e86a6da6a6cc6a6be6a6b16a6a,
        0x36a6966a6886a67b6a66d6a6606a6536a6456a6386a62b6a61e6a6116a6046a5,
        0xf76a5ea6a5dd6a5d16a5c46a5b76a5ab6a59e6a5926a5856a5796a56d6a5606a,
        0x5546a5486a53c6a5306a5246a5186a50c6a5006a4f46a4e96a4dd6a4d16a4c66,
        0xa4ba6a4af6a4a36a4986a48d6a4816a4766a46b6a4606a4556a44a6a43f6a434,
        0x6a4296a41e6a4146a4096a3fe6a3f46a3e96a3df6a3d46a3ca6a3c06a3b66a3a,
        0xb6a3a16a3976a38d6a3836a3796a36f6a3666a35c6a3526a3486a33f6a3356a3,
        0x2c6a3226a3196a3106a3066a2fd6a2f46a2eb6a2e26a2d96a2d06a2c76a2be6a,
        0x2b56a2ac6a2a46a29b6a2926a28a6a2816a2796a2716a2686a2606a2586a2506,
        0xa2476a23f6a2376a22f6a2286a2206a2186a2106a2096a2016a1f96a1f26a1ea,
        0x6a1e36a1dc6a1d46a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a1956a18,
        0xe6a1886a1816a17a6a1746a16d6a1676a1616a15a6a1546a14e6a1486a1426a1,
        0x3b6a1356a1306a12a6a1246a11e6a1186a1136a10d6a1086a1026a0fd6a0f76a,
        0x0f26a0ed6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c56a0c06a0bb6a0b66,
        0xa0b26a0ad6a0a96a0a46a0a06a09c6a0986a0936a08f6a08b6a0876a0836a07f,
        0x6a07b6a0786a0746a0706a06d6a0696a0656a0626a05f6a05b6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03d6a03b6a0386a0356a0336a0306a0,
        0x2e6a02c6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 181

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
        checkHeight grid (reachTick 136 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 181 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 181 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 181 :=
    (Slice.join 139711
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 181 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 181 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 181 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P181
