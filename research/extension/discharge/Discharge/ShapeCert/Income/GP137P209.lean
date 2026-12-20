import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3b47c2d47c16c7bf8e7bd507bacf7b80e7b52e7b2367af317ac297a92,
        0x97a6317a3447a06579d9979ade798367959e79317790a478e4278bef789ac787,
        0x79785557833f7813777f3b77d4c77b6a77994777c8776077744f772a2770ff76,
        0xf6476dd276c4876ac67694c767da7666e76509763ab762547610275fb775e707,
        0x5d3075bf575ac07598f758647573c7561a754fc753e2752cd751bc750ae74fa4,
        0x74e9e74d9c74c9d74ba274aaa749b5748c4747d5746ea746017451c744397435,
        0x97427b741a0740c873ff273f1f73e4e73d7f73cb273be873b2073a5a73996738,
        0xd473814737567369a735e07352873471733bd7330a73259731a9730fb7304f72,
        0xfa472efa72e5372dad72d0872c6472bc372b2272a83729e572949728ae728147,
        0x277b726e47264e725b972525724927240172371722e172253721c67213a720af,
        0x7202571f9d71f1571e8e71e0871d8371cff71c7c71bfa71b7871af871a79719f,
        0xa7197c718ff71883718087178e717147169b71623715ac71535714c07144b713,
        0xd671363712f07127e7120d7119c7112c710bc7104e70fe070f7270f0670e9a70,
        0xe2e70dc370d5970cf070c8770c1e70bb670b4f70ae970a8370a1d709b8709547,
        0x08f07088d7082a707c87076670705706a470644705e47058570527704c87046b,
        0x7040e703b170355702f97029e70243701e87018e70135700dc700837002b6ffd,
        0x36ff7c6ff256fecf6fe796fe236fdce6fd796fd246fcd06fc7d6fc296fbd66fb,
        0x846fb326fae06fa8f6fa3e6f9ed6f99d6f94d6f8fd6f8ae6f85f6f8116f7c36f,
        0x7756f7276f6da6f68e6f6416f5f56f5a96f55e6f5136f4c86f47d6f4336f3e96,
        0xf3a06f3566f30d6f2c56f27c6f2346f1ec6f1a56f15e6f1176f0d06f08a6f044,
        0x6effe6efb96ef746ef2f6eeea6eea66ee626ee1e6edda6ed976ed546ed116ecc,
        0xf6ec8c6ec4a6ec096ebc76eb866eb456eb046eac46ea836ea436ea046e9c46e9,
        0x856e9466e9076e8c86e88a6e84c6e80e6e7d06e7936e7566e7196e6dc6e69f6e,
        0x6636e6276e5eb6e5af6e5746e5396e4fe6e4c36e4886e44e6e4136e3d96e3a06,
        0xe3666e32d6e2f36e2ba6e2826e2496e2116e1d86e1a06e1696e1316e0f96e0c2,
        0x6e08b6e0546e01d6dfe76dfb16df7a6df456df0f6ded96dea46de6e6de396de0,
        0x46ddd06dd9b6dd676dd336dcff6dccb6dc976dc646dc306dbfd6dbca6db976db,
        0x646db326db006dacd6da9b6da696da386da066d9d56d9a36d9726d9416d9116d,
        0x8e06d8b06d87f6d84f6d81f6d7ef6d7bf6d7906d7606d7316d7026d6d36d6a46,
        0xd6766d6476d6196d5ea6d5bc6d58e6d5606d5336d5056d4d86d4aa6d47d6d450,
        0x6d4236d3f76d3ca6d39e6d3716d3456d3196d2ed6d2c16d2966d26a6d23f6d21,
        0x46d1e86d1bd6d1926d1686d13d6d1136d0e86d0be6d0946d06a6d0406d0166cf,
        0xed6cfc36cf9a6cf706cf476cf1e6cef56cecc6cea46ce7b6ce536ce2a6ce026c,
        0xdda6cdb26cd8a6cd636cd3b6cd136ccec6ccc56cc9e6cc776cc506cc296cc026,
        0xcbdb6cbb56cb8e6cb686cb426cb1c6caf66cad06caaa6ca856ca5f6ca3a6ca14,
        0x6c9ef6c9ca6c9a56c9806c95b6c9376c9126c8ee6c8c96c8a56c8816c85d6c83,
        0x96c8156c7f16c7cd6c7aa6c7866c7636c7406c71c6c6f96c6d66c6b36c6916c6,
        0x6e6c64b6c6296c6066c5e46c5c26c5a06c57e6c55c6c53a6c5186c4f76c4d56c,
        0x4b46c4926c4716c4506c42f6c40e6c3ed6c3cc6c3ab6c38a6c36a6c3496c3296,
        0xc3096c2e96c2c86c2a86c2886c2696c2496c2296c20a6c1ea6c1cb6c1ab6c18c,
        0x6c16d6c14e6c12f6c1106c0f16c0d26c0b46c0956c0776c0586c03a6c01c6bff,
        0xe6bfe06bfc26bfa46bf866bf686bf4a6bf2d6bf0f6bef26bed56beb76be9a6be,
        0x7d6be606be436be266be096bded6bdd06bdb46bd976bd7b6bd5e6bd426bd266b,
        0xd0a6bcee6bcd26bcb66bc9a6bc7f6bc636bc486bc2c6bc116bbf56bbda6bbbf6,
        0xbba46bb896bb6e6bb536bb386bb1d6bb036bae86bace6bab36ba996ba7f6ba64,
        0x6ba4a6ba306ba166b9fc6b9e26b9c96b9af6b9956b97c6b9626b9496b9306b91,
        0x66b8fd6b8e46b8cb6b8b26b8996b8806b8676b84f6b8366b81d6b8056b7ec6b7,
        0xd46b7bc6b7a36b78b6b7736b75b6b7436b72b6b7136b6fc6b6e46b6cc6b6b56b,
        0x69d6b6866b66e6b6576b6406b6296b6126b5fa6b5e46b5cd6b5b66b59f6b5886,
        0xb5726b55b6b5456b52e6b5186b5016b4eb6b4d56b4bf6b4a96b4936b47d6b467,
        0x6b4516b43b6b4266b4106b3fb6b3e56b3d06b3ba6b3a56b3906b37a6b3656b35,
        0x06b33b6b3266b3126b2fd6b2e86b2d36b2bf6b2aa6b2966b2816b26d6b2586b2,
        0x446b2306b21c6b2086b1f46b1e06b1cc6b1b86b1a46b1916b17d6b1696b1566b,
        0x1426b12f6b11c6b1086b0f56b0e26b0cf6b0bc6b0a96b0966b0836b0706b05e6,
        0xb04b6b0386b0266b0136b0016afee6afdc6afca6afb76afa56af936af816af6f,
        0x6af5d6af4b6af396af286af166af046aef36aee16aed06aebe6aead6ae9c6ae8,
        0xa6ae796ae686ae576ae466ae356ae246ae136ae026adf26ade16add06adc06ad,
        0xaf6ad9f6ad8f6ad7e6ad6e6ad5e6ad4e6ad3d6ad2d6ad1d6ad0d6acfd6acee6a,
        0xcde6acce6acbe6acaf6ac9f6ac906ac806ac716ac626ac526ac436ac346ac256,
        0xac166ac076abf86abe96abda6abcb6abbd6abae6ab9f6ab916ab826ab746ab65,
        0x6ab576ab496ab3b6ab2c6ab1e6ab106ab026aaf46aae66aad86aacb6aabd6aaa,
        0xf6aaa26aa946aa866aa796aa6c6aa5e6aa516aa446aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9dc6a9cf6a9c26a9b56a9a96a99c6a9906a9836a9776a96b6a,
        0x95e6a9526a9466a93a6a92e6a9226a9166a90a6a8fe6a8f26a8e66a8db6a8cf6,
        0xa8c36a8b86a8ac6a8a16a8966a88a6a87f6a8746a8696a85d6a8526a8476a83c,
        0x6a8326a8276a81c6a8116a8076a7fc6a7f16a7e76a7dc6a7d26a7c86a7bd6a7b,
        0x36a7a96a79f6a7956a78b6a7816a7776a76d6a7636a7596a74f6a7466a73c6a7,
        0x336a7296a7206a7166a70d6a7046a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6aa6a6a16a6986a6906a6876a67f6a6766a66e6a6666a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60e6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5cb6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x36a58c6a5856a57f6a5786a5716a56b6a5656a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5116a50b6a5056a5006a4fb6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ac6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4426a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3da7c3437c21e7c0797be6a7bc097b9677b6957b3a97b0aa7ada47aaa07a7a,
        0x47a4b27a1cd79ef879c3479983796e379454791d878f6d78d1378ac97888e786,
        0x6378446782377803577e4077c5877a7c778ab776e57752977376771ce7702f76,
        0xe9976d0b76b8576a077689176722765ba76458762fe761a97605b75f1275dcf7,
        0x5c9175b5975a26758f8757cf756aa7558a7546e7535775243751347502874f21,
        0x74e1c74d1c74c1f74b2574a2f7493c7484c7475f746757458e744aa743c8742e,
        0x97420d741337405c73f8873eb573de673d1873c4d73b8373abc739f773935738,
        0x74737b5736f87363d73584734cc7341773363732b17320073151730a472ff972,
        0xf4f72ea672dff72d5a72cb672c1372b7272ad272a3472997728fb72860727c77,
        0x272f72698726037256f724db72449723b9723297229a7220d72180720f57206a,
        0x71fe171f5871ed171e4b71dc571d4171cbd71c3b71bb971b3871ab871a39719b,
        0xb7193e718c171845717cb71751716d77165f715e771570714fa7148571410713,
        0x9c71329712b771245711d471164710f4710857101770fa970f3c70ecf70e6470,
        0xdf970d8e70d2470cbb70c5270bea70b8370b1c70ab570a50709ea70986709227,
        0x08be7085b707f97079770735706d47067470614705b570556704f77049a7043c,
        0x703df7038370327702cb7027070215701bb7016270108700af700576ffff6ffa,
        0x86ff506fefa6fea46fe4e6fdf86fda36fd4e6fcfa6fca66fc536fc006fbad6fb,
        0x5b6fb096fab76fa666fa156f9c56f9756f9256f8d66f8876f8386f7ea6f79c6f,
        0x74e6f7016f6b46f6676f61b6f5cf6f5836f5386f4ed6f4a26f4586f40e6f3c46,
        0xf37b6f3326f2e96f2a06f2586f2106f1c96f1816f13a6f0f46f0ad6f0676f021,
        0x6efdb6ef966ef516ef0c6eec86ee846ee406edfc6edb96ed756ed326ecf06eca,
        0xd6ec6b6ec296ebe86eba76eb656eb256eae46eaa46ea636ea246e9e46e9a46e9,
        0x656e9266e8e86e8a96e86b6e82d6e7ef6e7b26e7746e7376e6fa6e6be6e6816e,
        0x6456e6096e5cd6e5926e5566e51b6e4e06e4a56e46b6e4316e3f66e3bc6e3836,
        0xe3496e3106e2d76e29e6e2656e22d6e1f46e1bc6e1846e14d6e1156e0de6e0a7,
        0x6e0706e0396e0026dfcc6df966df5f6df2a6def46debe6de896de546de1f6dde,
        0xa6ddb56dd816dd4d6dd196dce56dcb16dc7d6dc4a6dc176dbe36dbb06db7e6db,
        0x4b6db196dae66dab46da826da506da1f6d9ed6d9bc6d98b6d95a6d9296d8f86d,
        0x8c86d8976d8676d8376d8076d7d76d7a86d7786d7496d71a6d6eb6d6bc6d68d6,
        0xd65e6d6306d6016d5d36d5a56d5776d54a6d51c6d4ee6d4c16d4946d4676d43a,
        0x6d40d6d3e06d3b46d3886d35b6d32f6d3036d2d76d2ac6d2806d2546d2296d1f,
        0xe6d1d36d1a86d17d6d1526d1286d0fd6d0d36d0a96d07f6d0556d02b6d0016cf,
        0xd86cfae6cf856cf5c6cf336cf0a6cee16ceb86ce8f6ce676ce3f6ce166cdee6c,
        0xdc66cd9e6cd766cd4f6cd276cd006ccd86ccb16cc8a6cc636cc3c6cc156cbef6,
        0xcbc86cba26cb7b6cb556cb2f6cb096cae36cabd6ca986ca726ca4c6ca276ca02,
        0x6c9dd6c9b86c9936c96e6c9496c9246c9006c8db6c8b76c8936c86f6c84b6c82,
        0x76c8036c7df6c7bc6c7986c7756c7516c72e6c70b6c6e86c6c56c6a26c67f6c6,
        0x5d6c63a6c6186c5f56c5d36c5b16c58f6c56d6c54b6c5296c5076c4e66c4c46c,
        0x4a36c4826c4606c43f6c41e6c3fd6c3dc6c3bb6c39b6c37a6c35a6c3396c3196,
        0xc2f96c2d86c2b86c2986c2796c2596c2396c2196c1fa6c1da6c1bb6c19c6c17d,
        0x6c15d6c13e6c11f6c1016c0e26c0c36c0a46c0866c0676c0496c02b6c00d6bfe,
        0xf6bfd16bfb36bf956bf776bf596bf3c6bf1e6bf016bee36bec66bea96be8c6be,
        0x6f6be526be356be186bdfb6bdde6bdc26bda56bd896bd6d6bd506bd346bd186b,
        0xcfc6bce06bcc46bca86bc8d6bc716bc556bc3a6bc1e6bc036bbe86bbcd6bbb16,
        0xbb966bb7b6bb606bb466bb2b6bb106baf66badb6bac16baa66ba8c6ba726ba57,
        0x6ba3d6ba236ba096b9ef6b9d66b9bc6b9a26b9896b96f6b9566b93c6b9236b90,
        0xa6b8f06b8d76b8be6b8a56b88c6b8746b85b6b8426b82a6b8116b7f96b7e06b7,
        0xc86b7af6b7976b77f6b7676b74f6b7376b71f6b7076b6f06b6d86b6c06b6a96b,
        0x6916b67a6b6636b64b6b6346b61d6b6066b5ef6b5d86b5c16b5aa6b5946b57d6,
        0xb5666b5506b5396b5236b50d6b4f66b4e06b4ca6b4b46b49e6b4886b4726b45c,
        0x6b4466b4316b41b6b4056b3f06b3da6b3c56b3b06b39a6b3856b3706b35b6b34,
        0x66b3316b31c6b3076b2f26b2de6b2c96b2b46b2a06b28b6b2776b2636b24e6b2,
        0x3a6b2266b2126b1fe6b1ea6b1d66b1c26b1ae6b19b6b1876b1736b1606b14c6b,
        0x1396b1256b1126b0ff6b0ec6b0d86b0c56b0b26b09f6b08d6b07a6b0676b0546,
        0xb0426b02f6b01c6b00a6aff76afe56afd36afc06afae6af9c6af8a6af786af66,
        0x6af546af426af316af1f6af0d6aefc6aeea6aed86aec76aeb66aea46ae936ae8,
        0x26ae716ae606ae4e6ae3d6ae2d6ae1c6ae0b6adfa6ade96add96adc86adb86ad,
        0xa76ad976ad866ad766ad666ad566ad456ad356ad256ad156ad056acf66ace66a,
        0xcd66acc66acb76aca76ac986ac886ac796ac696ac5a6ac4b6ac3c6ac2c6ac1d6,
        0xac0e6abff6abf06abe26abd36abc46abb56aba76ab986ab8a6ab7b6ab6d6ab5e,
        0x6ab506ab426ab336ab256ab176ab096aafb6aaed6aadf6aad26aac46aab66aaa,
        0x86aa9b6aa8d6aa806aa726aa656aa586aa4a6aa3d6aa306aa236aa166aa096a9,
        0xfc6a9ef6a9e26a9d56a9c86a9bc6a9af6a9a26a9966a9896a97d6a9716a9646a,
        0x9586a94c6a9406a9346a9286a91c6a9106a9046a8f86a8ec6a8e06a8d56a8c96,
        0xa8be6a8b26a8a76a89b6a8906a8856a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8176a80c6a8016a7f76a7ec6a7e26a7d76a7cd6a7c26a7b86a7a,
        0xe6a7a46a79a6a7906a7866a77c6a7726a7686a75e6a7546a74b6a7416a7376a7,
        0x2e6a7246a71b6a7126a7086a6ff6a6f66a6ed6a6e46a6db6a6d26a6c96a6c06a,
        0x6b76a6ae6a6a56a69d6a6946a68c6a6836a67b6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6126a60a6a6026a5fb6a5f36a5ec,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5896a5826a57b6a5756a56e6a5686a5616a55b6a5556a54f6a5486a5426a5,
        0x3c6a5366a5306a52a6a5256a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f36a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48b6a4876a4836a480,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 209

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
        checkHeight grid (reachTick 137 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 209 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P209
