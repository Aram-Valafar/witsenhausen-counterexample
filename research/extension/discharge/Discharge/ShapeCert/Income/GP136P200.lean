import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fe679f9779f1579e6279d8279c7c79b4d79a00798957971279579793d,
        0x27921d7905d78e9578cc978afa7892b7875a7858b783bf781f77803377e7277c,
        0xb777b0277952777a87760377466772ce7713d76fb276e2e76cae76b35769c276,
        0x855766ee7658c76430762d9761887603b75ef475db175c7475b3b75a07758d77,
        0x57ac7568575562754437532875212750fe74fef74ee374ddb74cd674bd574ad7,
        0x749dc748e4747ef746fd7460e7452274439743537426f7418e740af73fd373ef,
        0xa73e2273d4e73c7b73bab73add73a11739477387f737ba736f67363473575734,
        0xb7733fb7334173288731d17311c7306972fb872f0872e5972dac72d0172c5872,
        0xbaf72b0872a63729bf7291d7287c727dc7273d726a0726047256a724d0724387,
        0x23a17230b72277721e372151720c07203071fa171f1371e8671dfa71d6f71ce6,
        0x71c5d71bd571b4e71ac871a43719bf7193c718ba71839717b871739716ba7163,
        0xc715bf71543714c87144d713d37135a712e27126a711f47117e7110971094710,
        0x2070fad70f3b70ec970e5870de870d7870d0a70c9b70c2e70bc170b5470ae870,
        0xa7d70a13709a970940708d77086f70807707a07073a706d47066f7060a705a67,
        0x0542704df7047c7041a703b970358702f77029770238701d97017a7011c700bf,
        0x70062700056ffa96ff4d6fef26fe976fe3d6fde36fd896fd306fcd86fc806fc2,
        0x86fbd16fb7a6fb236facd6fa786fa226f9ce6f9796f9256f8d16f87e6f82b6f7,
        0xd96f7876f7356f6e36f6926f6426f5f16f5a16f5526f5036f4b46f4656f4176f,
        0x3c96f37b6f32e6f2e16f2956f2496f1fd6f1b16f1666f11b6f0d06f0866f03c6,
        0xeff26efa96ef606ef176eecf6ee876ee3f6edf76edb06ed696ed226ecdc6ec96,
        0x6ec506ec0a6ebc56eb806eb3b6eaf76eab26ea6f6ea2b6e9e76e9a46e9616e91,
        0xf6e8dc6e89a6e8586e8176e7d56e7946e7536e7136e6d26e6926e6526e6136e5,
        0xd36e5946e5556e5166e4d86e4996e45b6e41e6e3e06e3a36e3656e3296e2ec6e,
        0x2af6e2736e2376e1fb6e1c06e1846e1496e10e6e0d36e0996e05e6e0246dfea6,
        0xdfb06df776df3d6df046decb6de926de5a6de216dde96ddb16dd796dd426dd0a,
        0x6dcd36dc9c6dc656dc2f6dbf86dbc26db8c6db566db206daea6dab56da806da4,
        0xb6da166d9e16d9ac6d9786d9446d9106d8dc6d8a86d8756d8416d80e6d7db6d7,
        0xa86d7766d7436d7116d6de6d6ac6d67a6d6496d6176d5e66d5b46d5836d5526d,
        0x5226d4f16d4c06d4906d4606d4306d4006d3d06d3a16d3716d3426d3136d2e46,
        0xd2b56d2866d2586d2296d1fb6d1cd6d19f6d1716d1436d1166d0e86d0bb6d08e,
        0x6d0616d0346d0076cfda6cfae6cf816cf556cf296cefd6ced16cea66ce7a6ce4,
        0xf6ce236cdf86cdcd6cda26cd776cd4d6cd226ccf86cccd6cca36cc796cc4f6cc,
        0x256cbfc6cbd26cba96cb7f6cb566cb2d6cb046cadb6cab26ca8a6ca616ca396c,
        0xa116c9e96c9c16c9996c9716c9496c9226c8fa6c8d36c8ac6c8846c85d6c8376,
        0xc8106c7e96c7c36c79c6c7766c7506c7296c7036c6dd6c6b86c6926c66c6c647,
        0x6c6226c5fc6c5d76c5b26c58d6c5686c5436c51f6c4fa6c4d66c4b16c48d6c46,
        0x96c4456c4216c3fd6c3d96c3b66c3926c36f6c34c6c3286c3056c2e26c2bf6c2,
        0x9c6c27a6c2576c2346c2126c1ef6c1cd6c1ab6c1896c1676c1456c1236c1016c,
        0x0e06c0be6c09d6c07b6c05a6c0396c0186bff76bfd66bfb56bf956bf746bf536,
        0xbf336bf136bef26bed26beb26be926be726be526be336be136bdf36bdd46bdb5,
        0x6bd956bd766bd576bd386bd196bcfa6bcdb6bcbc6bc9e6bc7f6bc616bc426bc2,
        0x46bc066bbe86bbca6bbac6bb8e6bb706bb526bb356bb176bafa6badc6babf6ba,
        0xa26ba856ba676ba4a6ba2e6ba116b9f46b9d76b9bb6b99e6b9826b9656b9496b,
        0x92d6b9116b8f56b8d96b8bd6b8a16b8856b8696b84e6b8326b8176b7fb6b7e06,
        0xb7c56b7aa6b78f6b7746b7596b73e6b7236b7086b6ee6b6d36b6b96b69e6b684,
        0x6b66a6b64f6b6356b61b6b6016b5e76b5ce6b5b46b59a6b5806b5676b54d6b53,
        0x46b51b6b5016b4e86b4cf6b4b66b49d6b4846b46b6b4526b43a6b4216b4086b3,
        0xf06b3d86b3bf6b3a76b38f6b3766b35e6b3466b32e6b3166b2ff6b2e76b2cf6b,
        0x2b86b2a06b2896b2716b25a6b2426b22b6b2146b1fd6b1e66b1cf6b1b86b1a16,
        0xb18b6b1746b15d6b1476b1306b11a6b1036b0ed6b0d76b0c16b0aa6b0946b07e,
        0x6b0686b0536b03d6b0276b0116affc6afe66afd16afbb6afa66af916af7b6af6,
        0x66af516af3c6af276af126aefd6aee96aed46aebf6aeab6ae966ae826ae6d6ae,
        0x596ae446ae306ae1c6ae086adf46ade06adcc6adb86ada46ad916ad7d6ad696a,
        0xd566ad426ad2f6ad1b6ad086acf56ace16acce6acbb6aca86ac956ac826ac6f6,
        0xac5d6ac4a6ac376ac256ac126ac006abed6abdb6abc86abb66aba46ab926ab80,
        0x6ab6e6ab5c6ab4a6ab386ab266ab146ab036aaf16aadf6aace6aabc6aaab6aa9,
        0xa6aa886aa776aa666aa556aa446aa336aa226aa116aa006a9ef6a9df6a9ce6a9,
        0xbe6a9ad6a99c6a98c6a97c6a96b6a95b6a94b6a93b6a92b6a91b6a90b6a8fb6a,
        0x8eb6a8db6a8cb6a8bc6a8ac6a89c6a88d6a87d6a86e6a85f6a84f6a8406a8316,
        0xa8226a8136a8046a7f56a7e66a7d76a7c86a7b96a7ab6a79c6a78d6a77f6a770,
        0x6a7626a7536a7456a7376a7296a71b6a70c6a6fe6a6f06a6e26a6d56a6c76a6b,
        0x96a6ab6a69e6a6906a6836a6756a6686a65a6a64d6a6406a6326a6256a6186a6,
        0x0b6a5fe6a5f16a5e46a5d76a5cb6a5be6a5b16a5a46a5986a58b6a57f6a5736a,
        0x5666a55a6a54e6a5416a5356a5296a51d6a5116a5056a4f96a4ee6a4e26a4d66,
        0xa4ca6a4bf6a4b36a4a86a49c6a4916a4866a47a6a46f6a4646a4596a44e6a443,
        0x6a4386a42d6a4226a4176a40d6a4026a3f76a3ed6a3e26a3d86a3cd6a3c36a3b,
        0x96a3ae6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3546a34b6a3416a3,
        0x376a32e6a3246a31b6a3116a3086a2ff6a2f66a2ec6a2e36a2da6a2d16a2c86a,
        0x2bf6a2b66a2ae6a2a56a29c6a2946a28b6a2826a27a6a2726a2696a2616a2596,
        0xa2506a2486a2406a2386a2306a2286a2206a2196a2116a2096a2016a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d56a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1876a1816a17a6a1746a16d6a1676a1606a15a6a1546a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10d6a1076a1016a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dd6a0d76a0d26a0ce6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff379fbe79f5579ebb79df179cfe79be379aa579948797d179643794a3792f,
        0x57913a78f7678dac78bdf78a0f7883f7866f784a2782d87811277f4f77d9177b,
        0xda77a277787a776d37753277397772037707576eed76d6c76bef76a7a7690a76,
        0x7a07663b764dc763827622f760e075f9675e5175d1175bd675aa07596e758407,
        0x5717755f2754d2753b57529c751877507674f6874e5e74d5874c5574b5574a58,
        0x7495f74869747757468574598744ad743c5742e0741fe7411e7404173f6673e8,
        0xe73db873ce473c1273b4373a76739ac738e37381c7375873695735d473515734,
        0x587339d732e47322c73177730c27301072f5f72eb072e0372d5672cac72c0372,
        0xb5b72ab572a117296e728cc7282b7278c726ee72652725b77251d72484723ec7,
        0x2356722c17222d7219a721087207871fe871f5a71ecc71e4071db471d2a71ca1,
        0x71c1971b9171b0b71a8671a017197d718fb71879717f871778716f97167b715f,
        0xd71581715057148a71410713977131e712a67122f711b971143710ce7105a70f,
        0xe770f7470f0270e9170e2070db070d4170cd270c6470bf770b8a70b1e70ab370,
        0xa48709de709747090b708a37083b707d47076d70707706a17063c705d8705747,
        0x0511704ae7044b703ea7038870328702c77026870208701a97014b700ed70090,
        0x700336ffd76ff7b6ff1f6fec46fe6a6fe106fdb66fd5d6fd046fcac6fc546fbf,
        0xc6fba56fb4f6faf86faa26fa4d6f9f86f9a36f94f6f8fb6f8a86f8556f8026f7,
        0xb06f75e6f70c6f6bb6f66a6f6196f5c96f5796f52a6f4db6f48c6f43e6f3f06f,
        0x3a26f3556f3086f2bb6f26f6f2236f1d76f18c6f1406f0f66f0ab6f0616f0176,
        0xefce6ef856ef3c6eef36eeab6ee636ee1b6edd46ed8c6ed466ecff6ecb96ec73,
        0x6ec2d6ebe86eba26eb5e6eb196ead56ea906ea4d6ea096e9c66e9836e9406e8f,
        0xe6e8bb6e8796e8376e7f66e7b56e7746e7336e6f26e6b26e6726e6326e5f36e5,
        0xb36e5746e5366e4f76e4b96e47a6e43c6e3ff6e3c16e3846e3476e30a6e2ce6e,
        0x2916e2556e2196e1dd6e1a26e1666e12b6e0f06e0b66e07b6e0416e0076dfcd6,
        0xdf936df5a6df216dee86deaf6de766de3e6de056ddcd6dd956dd5e6dd266dcef,
        0x6dcb86dc816dc4a6dc136dbdd6dba76db716db3b6db056dad06da9a6da656da3,
        0x06d9fb6d9c76d9926d95e6d92a6d8f66d8c26d88e6d85b6d8286d7f56d7c26d7,
        0x8f6d75c6d72a6d6f76d6c56d6936d6626d6306d5fe6d5cd6d59c6d56b6d53a6d,
        0x5096d4d96d4a86d4786d4486d4186d3e86d3b86d3896d35a6d32a6d2fb6d2cc6,
        0xd29e6d26f6d2406d2126d1e46d1b66d1886d15a6d12c6d0ff6d0d16d0a46d077,
        0x6d04a6d01d6cff16cfc46cf986cf6b6cf3f6cf136cee76cebb6ce906ce646ce3,
        0x96ce0e6cde36cdb86cd8d6cd626cd376cd0d6cce26ccb86cc8e6cc646cc3a6cc,
        0x106cbe76cbbd6cb946cb6b6cb426cb196caf06cac76ca9e6ca766ca4d6ca256c,
        0x9fd6c9d56c9ad6c9856c95d6c9356c90e6c8e66c8bf6c8986c8716c84a6c8236,
        0xc7fc6c7d66c7af6c7896c7636c73c6c7166c6f06c6cb6c6a56c67f6c65a6c634,
        0x6c60f6c5ea6c5c56c5a06c57b6c5566c5316c50c6c4e86c4c46c49f6c47b6c45,
        0x76c4336c40f6c3eb6c3c86c3a46c3816c35d6c33a6c3176c2f46c2d16c2ae6c2,
        0x8b6c2686c2466c2236c2016c1de6c1bc6c19a6c1786c1566c1346c1126c0f16c,
        0x0cf6c0ae6c08c6c06b6c04a6c0296c0076bfe76bfc66bfa56bf846bf646bf436,
        0xbf236bf036bee26bec26bea26be826be626be426be236be036bde46bdc46bda5,
        0x6bd866bd666bd476bd286bd096bceb6bccc6bcad6bc8f6bc706bc526bc336bc1,
        0x56bbf76bbd96bbbb6bb9d6bb7f6bb616bb446bb266bb086baeb6bace6bab06ba,
        0x936ba766ba596ba3c6ba1f6ba026b9e66b9c96b9ac6b9906b9736b9576b93b6b,
        0x91f6b9036b8e76b8cb6b8af6b8936b8776b85c6b8406b8256b8096b7ee6b7d26,
        0xb7b76b79c6b7816b7666b74b6b7306b7166b6fb6b6e06b6c66b6ab6b6916b677,
        0x6b65d6b6426b6286b60e6b5f46b5da6b5c16b5a76b58d6b5746b55a6b5416b52,
        0x76b50e6b4f56b4dc6b4c26b4a96b4916b4786b45f6b4466b42d6b4156b3fc6b3,
        0xe46b3cb6b3b36b39b6b3836b36a6b3526b33a6b3226b30b6b2f36b2db6b2c36b,
        0x2ac6b2946b27d6b2656b24e6b2376b2206b2096b1f16b1da6b1c46b1ad6b1966,
        0xb17f6b1686b1526b13b6b1256b10e6b0f86b0e26b0cc6b0b56b09f6b0896b073,
        0x6b05e6b0486b0326b01c6b0076aff16afdb6afc66afb16af9b6af866af716af5,
        0xc6af476af326af1d6af086aef36aede6aeca6aeb56aea06ae8c6ae776ae636ae,
        0x4f6ae3a6ae266ae126adfe6adea6add66adc26adae6ad9a6ad876ad736ad5f6a,
        0xd4c6ad386ad256ad126acfe6aceb6acd86acc56acb26ac9f6ac8c6ac796ac666,
        0xac536ac416ac2e6ac1b6ac096abf66abe46abd26abbf6abad6ab9b6ab896ab77,
        0x6ab656ab536ab416ab2f6ab1d6ab0b6aafa6aae86aad76aac56aab46aaa26aa9,
        0x16aa806aa6f6aa5e6aa4c6aa3b6aa2a6aa1a6aa096a9f86a9e76a9d66a9c66a9,
        0xb56a9a56a9946a9846a9746a9636a9536a9436a9336a9236a9136a9036a8f36a,
        0x8e36a8d36a8c36a8b46a8a46a8956a8856a8766a8666a8576a8486a8386a8296,
        0xa81a6a80b6a7fc6a7ed6a7de6a7cf6a7c16a7b26a7a36a7956a7866a7786a769,
        0x6a75b6a74c6a73e6a7306a7226a7146a7056a6f76a6e96a6dc6a6ce6a6c06a6b,
        0x26a6a46a6976a6896a67c6a66e6a6616a6546a6466a6396a62c6a61f6a6126a6,
        0x056a5f86a5eb6a5de6a5d16a5c46a5b76a5ab6a59e6a5926a5856a5796a56c6a,
        0x5606a5546a5476a53b6a52f6a5236a5176a50b6a4ff6a4f36a4e86a4dc6a4d06,
        0xa4c56a4b96a4ae6a4a26a4976a48b6a4806a4756a46a6a45e6a4536a4486a43d,
        0x6a4326a4276a41d6a4126a4076a3fc6a3f26a3e76a3dd6a3d26a3c86a3be6a3b,
        0x36a3a96a39f6a3956a38b6a3816a3776a36d6a3636a3596a3506a3466a33c6a3,
        0x336a3296a3206a3166a30d6a3036a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2a96a2a16a2986a28f6a2876a27e6a2766a26d6a2656a25d6a2556,
        0xa24c6a2446a23c6a2346a22c6a2246a21c6a2156a20d6a2056a1fe6a1f66a1ee,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x26a18b6a1846a17e6a1776a1706a16a6a1636a15d6a1576a1516a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 200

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
        checkHeight grid (reachTick 136 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 200 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 200 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 200 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 200 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 200 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 200 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P200
