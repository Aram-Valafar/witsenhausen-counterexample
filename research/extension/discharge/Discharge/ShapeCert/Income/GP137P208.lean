import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfbd7bef87bdba7bc107ba0d7b7cb7b5487b2a47afe57ad157aa3d7a76,
        0x97a4987a1ce79f0e79c5f799bc7972b794a77923378fcf78d7c78b3778900786,
        0xd8784be782b1780b277ebd77cd677afa7792977763775a8773f47724c770ac76,
        0xf1576d8776c0076a817690a7679b76631764cf763737621e760ce75f8575e407,
        0x5d0275bc975a95759657583b75715755f4754d7753bf752ab7519a7508e74f85,
        0x74e8074d7f74c8174b8674a8f7499b748aa747bc746d1745e974504744227434,
        0x2742657418b740b373fde73f0b73e3a73d6c73ca073bd673b0e73a4973985738,
        0xc473804737477368b735d17351973463733ae732fc7324b7319b730ee7304172,
        0xf9772eee72e4672da072cfc72c5972bb772b1772a78729da7293e728a3728097,
        0x2771726da72644725af7251b72489723f872367722d87224a721bd72132720a7,
        0x7201d71f9471f0d71e8671e0071d7b71cf771c7471bf271b7171af171a71719f,
        0x371975718f87187c71801717877170d716957161d715a67152f714b971445713,
        0xd07135d712ea71278712077119671126710b77104870fda70f6d70f0070e9470,
        0xe2970dbe70d5470ceb70c8270c1970bb270b4a70ae470a7e70a18709b47094f7,
        0x08eb7088870826707c37076270701706a070640705e07058170523704c570467,
        0x7040a703ad70351702f57029a7023f701e57018b70131700d870080700286ffd,
        0x06ff796ff226fecb6fe756fe206fdca6fd766fd216fccd6fc7a6fc266fbd36fb,
        0x816fb2f6fadd6fa8c6fa3b6f9ea6f99a6f94a6f8fb6f8ab6f85d6f80e6f7c06f,
        0x7726f7256f6d86f68b6f63e6f5f26f5a76f55b6f5106f4c56f47b6f4316f3e76,
        0xf39d6f3546f30b6f2c26f27a6f2326f1ea6f1a36f15c6f1156f0ce6f0886f042,
        0x6effc6efb76ef716ef2d6eee86eea46ee606ee1c6edd86ed956ed526ed0f6ecc,
        0xd6ec8a6ec486ec076ebc56eb846eb436eb026eac26ea826ea426ea026e9c26e9,
        0x836e9446e9056e8c76e8886e84a6e80c6e7cf6e7916e7546e7176e6da6e69e6e,
        0x6616e6256e5e96e5ae6e5726e5376e4fc6e4c16e4876e44c6e4126e3d86e39e6,
        0xe3656e32b6e2f26e2b96e2806e2486e20f6e1d76e19f6e1676e12f6e0f86e0c1,
        0x6e08a6e0536e01c6dfe66dfaf6df796df436df0d6ded86dea26de6d6de386de0,
        0x36ddce6dd9a6dd666dd316dcfd6dcca6dc966dc626dc2f6dbfc6dbc96db966db,
        0x636db316dafe6dacc6da9a6da686da376da056d9d46d9a26d9716d9406d9106d,
        0x8df6d8ae6d87e6d84e6d81e6d7ee6d7be6d78f6d75f6d7306d7016d6d26d6a36,
        0xd6756d6466d6186d5e96d5bb6d58d6d55f6d5326d5046d4d76d4aa6d47c6d44f,
        0x6d4236d3f66d3c96d39d6d3706d3446d3186d2ec6d2c16d2956d2696d23e6d21,
        0x36d1e86d1bd6d1926d1676d13c6d1126d0e76d0bd6d0936d0696d03f6d0156cf,
        0xec6cfc26cf996cf706cf466cf1d6cef46cecc6cea36ce7a6ce526ce2a6ce026c,
        0xdd96cdb16cd8a6cd626cd3a6cd136cceb6ccc46cc9d6cc766cc4f6cc286cc016,
        0xcbdb6cbb46cb8e6cb686cb416cb1b6caf56cacf6caaa6ca846ca5f6ca396ca14,
        0x6c9ef6c9c96c9a46c9806c95b6c9366c9126c8ed6c8c96c8a46c8806c85c6c83,
        0x86c8146c7f06c7cd6c7a96c7866c7626c73f6c71c6c6f96c6d66c6b36c6906c6,
        0x6d6c64b6c6286c6066c5e46c5c16c59f6c57d6c55b6c5396c5186c4f66c4d56c,
        0x4b36c4926c4706c44f6c42e6c40d6c3ec6c3cb6c3ab6c38a6c3696c3496c3296,
        0xc3086c2e86c2c86c2a86c2886c2686c2486c2296c2096c1ea6c1ca6c1ab6c18c,
        0x6c16d6c14d6c12e6c1106c0f16c0d26c0b36c0956c0766c0586c03a6c01b6bff,
        0xd6bfdf6bfc16bfa36bf856bf686bf4a6bf2c6bf0f6bef26bed46beb76be9a6be,
        0x7d6be606be436be266be096bdec6bdd06bdb36bd976bd7a6bd5e6bd426bd266b,
        0xd0a6bcee6bcd26bcb66bc9a6bc7e6bc636bc476bc2c6bc106bbf56bbda6bbbf6,
        0xbba46bb896bb6e6bb536bb386bb1d6bb036bae86bacd6bab36ba996ba7e6ba64,
        0x6ba4a6ba306ba166b9fc6b9e26b9c86b9af6b9956b97c6b9626b9496b92f6b91,
        0x66b8fd6b8e46b8cb6b8b26b8996b8806b8676b84e6b8366b81d6b8046b7ec6b7,
        0xd46b7bb6b7a36b78b6b7736b75b6b7436b72b6b7136b6fb6b6e46b6cc6b6b46b,
        0x69d6b6856b66e6b6576b6406b6286b6116b5fa6b5e36b5cc6b5b66b59f6b5886,
        0xb5716b55b6b5446b52e6b5176b5016b4eb6b4d56b4bf6b4a96b4936b47d6b467,
        0x6b4516b43b6b4256b4106b3fa6b3e56b3cf6b3ba6b3a56b38f6b37a6b3656b35,
        0x06b33b6b3266b3116b2fd6b2e86b2d36b2be6b2aa6b2956b2816b26d6b2586b2,
        0x446b2306b21c6b2086b1f46b1e06b1cc6b1b86b1a46b1916b17d6b1696b1566b,
        0x1426b12f6b11c6b1086b0f56b0e26b0cf6b0bc6b0a96b0966b0836b0706b05d6,
        0xb04b6b0386b0256b0136b0006afee6afdc6afc96afb76afa56af936af816af6f,
        0x6af5d6af4b6af396af286af166af046aef36aee16aed06aebe6aead6ae9c6ae8,
        0xa6ae796ae686ae576ae466ae356ae246ae136ae026adf26ade16add06adc06ad,
        0xaf6ad9f6ad8e6ad7e6ad6e6ad5e6ad4d6ad3d6ad2d6ad1d6ad0d6acfd6acee6a,
        0xcde6acce6acbe6acaf6ac9f6ac906ac806ac716ac626ac526ac436ac346ac256,
        0xac166ac076abf86abe96abda6abcb6abbd6abae6ab9f6ab916ab826ab746ab65,
        0x6ab576ab496ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad86aacb6aabd6aaa,
        0xf6aaa16aa946aa866aa796aa6b6aa5e6aa516aa446aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9db6a9cf6a9c26a9b56a9a96a99c6a9906a9836a9776a96a6a,
        0x95e6a9526a9466a93a6a92e6a9226a9166a90a6a8fe6a8f26a8e66a8db6a8cf6,
        0xa8c36a8b86a8ac6a8a16a8956a88a6a87f6a8746a8696a85d6a8526a8476a83c,
        0x6a8326a8276a81c6a8116a8066a7fc6a7f16a7e76a7dc6a7d26a7c86a7bd6a7b,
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
        0x7bfde7bf5a7be577bce27bb0b7b8e77b6837b3ef7b13d7ae757aba17a8cb7a5f,
        0x87a32b7a06679daf79b067986d795e379367790fb78ea178c5578a17787e7785,
        0xc7783b4781ae77fb477dc677be477a0f7784377682774cb7731e7717a76fde76,
        0xe4c76cc176b3f769c476850766e47657e7641f762c7761747602875ee175da07,
        0x5c6475b2d759fc758cf757a775684755657544a7533475221751137500874f02,
        0x74dfe74cff74c0274b0a74a147492274832747467465d7457674492743b2742d,
        0x3741f87411f7404873f7473ea273dd373d0573c3a73b7273aab739e673924738,
        0x63737a5736e87362d73574734bd7340873355732a3731f3731447309772fec72,
        0xf4272e9a72df372d4e72caa72c0872b6772ac772a297298c728f072856727bd7,
        0x27257268e725f972565724d272440723af72320722917220472177720ec72062,
        0x71fd871f5071ec971e4371dbd71d3971cb671c3371bb171b3171ab171a32719b,
        0x471937718ba7183f717c47174a716d171659715e17156a714f47147f7140a713,
        0x9771323712b17123f711ce7115e710ee7107f7101170fa470f3770eca70e5f70,
        0xdf470d8970d1f70cb670c4d70be570b7e70b1770ab170a4b709e6709817091d7,
        0x08ba70857707f47079270731706d07067070610705b170552704f37049670438,
        0x703db7037f70323702c77026c70212701b87015e70105700ac700546fffc6ffa,
        0x46ff4d6fef66fea06fe4a6fdf56fda06fd4b6fcf76fca36fc506fbfd6fbaa6fb,
        0x586fb066fab46fa636fa126f9c26f9726f9226f8d36f8846f8356f7e76f7996f,
        0x74b6f6fe6f6b16f6656f6186f5cc6f5816f5356f4eb6f4a06f4566f40c6f3c26,
        0xf3786f32f6f2e76f29e6f2566f20e6f1c66f17f6f1386f0f16f0ab6f0656f01f,
        0x6efd96ef946ef4f6ef0a6eec66ee826ee3e6edfa6edb76ed736ed306ecee6eca,
        0xc6ec696ec286ebe66eba56eb636eb236eae26eaa26ea626ea226e9e26e9a36e9,
        0x636e9256e8e66e8a76e8696e82b6e7ed6e7b06e7736e7356e6f96e6bc6e6806e,
        0x6436e6076e5cc6e5906e5556e5196e4df6e4a46e4696e42f6e3f56e3bb6e3816,
        0xe3486e30e6e2d56e29d6e2646e22b6e1f36e1bb6e1836e14b6e1146e0dc6e0a5,
        0x6e06e6e0376e0016dfca6df946df5e6df286def36debd6de886de536de1e6dde,
        0x96ddb46dd806dd4b6dd176dce36dcb06dc7c6dc496dc156dbe26dbaf6db7d6db,
        0x4a6db186dae56dab36da816da4f6da1e6d9ec6d9bb6d98a6d9596d9286d8f76d,
        0x8c76d8966d8666d8366d8066d7d66d7a76d7776d7486d7196d6ea6d6bb6d68c6,
        0xd65d6d62f6d6006d5d26d5a46d5766d5496d51b6d4ee6d4c06d4936d4666d439,
        0x6d40c6d3e06d3b36d3876d35a6d32e6d3026d2d66d2ab6d27f6d2546d2286d1f,
        0xd6d1d26d1a76d17c6d1526d1276d0fd6d0d26d0a86d07e6d0546d02a6d0016cf,
        0xd76cfae6cf846cf5b6cf326cf096cee06ceb76ce8f6ce666ce3e6ce166cded6c,
        0xdc56cd9e6cd766cd4e6cd266ccff6ccd86ccb06cc896cc626cc3b6cc156cbee6,
        0xcbc76cba16cb7b6cb546cb2e6cb086cae26cabd6ca976ca716ca4c6ca266ca01,
        0x6c9dc6c9b76c9926c96d6c9486c9246c8ff6c8db6c8b66c8926c86e6c84a6c82,
        0x66c8026c7df6c7bb6c7976c7746c7516c72d6c70a6c6e76c6c46c6a26c67f6c6,
        0x5c6c63a6c6176c5f56c5d36c5b06c58e6c56c6c54a6c5296c5076c4e56c4c46c,
        0x4a26c4816c4606c43f6c41e6c3fd6c3dc6c3bb6c39a6c37a6c3596c3396c3186,
        0xc2f86c2d86c2b86c2986c2786c2586c2396c2196c1f96c1da6c1bb6c19b6c17c,
        0x6c15d6c13e6c11f6c1006c0e16c0c36c0a46c0866c0676c0496c02a6c00c6bfe,
        0xe6bfd06bfb26bf946bf776bf596bf3b6bf1e6bf006bee36bec66bea86be8b6be,
        0x6e6be516be346be176bdfb6bdde6bdc16bda56bd896bd6c6bd506bd346bd186b,
        0xcfc6bce06bcc46bca86bc8c6bc716bc556bc396bc1e6bc036bbe76bbcc6bbb16,
        0xbb966bb7b6bb606bb456bb2b6bb106baf56badb6bac06baa66ba8c6ba716ba57,
        0x6ba3d6ba236ba096b9ef6b9d56b9bc6b9a26b9886b96f6b9556b93c6b9236b90,
        0x96b8f06b8d76b8be6b8a56b88c6b8736b85b6b8426b8296b8116b7f86b7e06b7,
        0xc76b7af6b7976b77f6b7676b74f6b7376b71f6b7076b6ef6b6d86b6c06b6a96b,
        0x6916b67a6b6626b64b6b6346b61d6b6066b5ef6b5d86b5c16b5aa6b5936b57d6,
        0xb5666b5506b5396b5236b50c6b4f66b4e06b4ca6b4b46b49e6b4886b4726b45c,
        0x6b4466b4306b41b6b4056b3f06b3da6b3c56b3af6b39a6b3856b3706b35b6b34,
        0x66b3316b31c6b3076b2f26b2dd6b2c96b2b46b2a06b28b6b2776b2626b24e6b2,
        0x3a6b2266b2126b1fe6b1ea6b1d66b1c26b1ae6b19a6b1876b1736b1606b14c6b,
        0x1396b1256b1126b0ff6b0eb6b0d86b0c56b0b26b09f6b08c6b07a6b0676b0546,
        0xb0416b02f6b01c6b00a6aff76afe56afd36afc06afae6af9c6af8a6af786af66,
        0x6af546af426af306af1f6af0d6aefb6aeea6aed86aec76aeb56aea46ae936ae8,
        0x26ae716ae5f6ae4e6ae3d6ae2c6ae1c6ae0b6adfa6ade96add96adc86adb86ad,
        0xa76ad976ad866ad766ad666ad556ad456ad356ad256ad156ad056acf56ace66a,
        0xcd66acc66acb76aca76ac976ac886ac796ac696ac5a6ac4b6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd36abc46abb56aba76ab986ab896ab7b6ab6d6ab5e,
        0x6ab506ab426ab336ab256ab176ab096aafb6aaed6aadf6aad16aac46aab66aaa,
        0x86aa9b6aa8d6aa806aa726aa656aa576aa4a6aa3d6aa306aa236aa166aa096a9,
        0xfc6a9ef6a9e26a9d56a9c86a9bc6a9af6a9a26a9966a9896a97d6a9716a9646a,
        0x9586a94c6a9406a9346a9286a91c6a9106a9046a8f86a8ec6a8e06a8d56a8c96,
        0xa8be6a8b26a8a76a89b6a8906a8856a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8176a80c6a8016a7f76a7ec6a7e26a7d76a7cd6a7c26a7b86a7a,
        0xe6a7a46a79a6a7906a7866a77c6a7726a7686a75e6a7546a74b6a7416a7376a7,
        0x2e6a7246a71b6a7126a7086a6ff6a6f66a6ed6a6e46a6da6a6d16a6c96a6c06a,
        0x6b76a6ae6a6a56a69d6a6946a68b6a6836a67b6a6726a66a6a6616a6596a6516,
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

private def grid := tile 137 208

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
        checkHeight grid (reachTick 137 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 208 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P208
