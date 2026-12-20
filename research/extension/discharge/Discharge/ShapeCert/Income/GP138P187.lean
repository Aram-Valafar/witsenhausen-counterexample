import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfb76bee76bd776bb776b8f76b5e76b2476ae276a9876a46769ec7698,
        0xb76923768b47683e767c276740766b97662c765997650376468763c876324762,
        0x7d761d3761257607575fc175f0c75e5475d9b75cdf75c2375b6475aa5759e475,
        0x923758617579e756db756177555475490753cc753097524575182750bf74ffc7,
        0x4f3a74e7874db874cf774c3774b7874aba749fd7494074884747ca7471074657,
        0x7459e744e7744317437c742c87421574163740b27400273f5373ea573df973d4,
        0xd73ca273bf973b5073aa973a027395d738b97381573773736d27363273593734,
        0xf573458733bc7332173287731ee73156730bf7302972f9472f0072e6d72dda72,
        0xd4972cb972c2972b9b72b0d72a80729f57296a728e072856727ce72747726c07,
        0x263a725b572531724ae7242b723aa72329722a872229721aa7212d720af72033,
        0x71fb871f3d71ec271e4971dd071d5871ce171c6a71bf471b7f71b0a71a9671a2,
        0x3719b17193f718cd7185c717ec7177d7170e716a071632715c571559714ed714,
        0x8271417713ad71343712da712727120a711a37113c710d6710707100b70fa670,
        0xf4270ede70e7b70e1870db670d5570cf370c9370c3270bd370b7470b1570ab67,
        0x0a59709fb7099e70942708e67088a7082f707d47077a70720706c77066e70615,
        0x705bd705657050e704b7704607040a703b47035f7030a702b5702617020d701b,
        0xa7016770114700c2700707001e6ffcd6ff7c6ff2b6fedb6fe8b6fe3b6fdec6fd,
        0x9d6fd4f6fd016fcb36fc656fc186fbcb6fb7f6fb336fae76fa9b6fa506fa056f,
        0x9ba6f9706f9266f8dc6f8936f8496f8016f7b86f7706f7286f6e06f6996f6526,
        0xf60b6f5c46f57e6f5386f4f26f4ad6f4686f4236f3de6f39a6f3566f3126f2ce,
        0x6f28b6f2486f2056f1c26f1806f13e6f0fc6f0bb6f0796f0386eff76efb76ef7,
        0x66ef366eef66eeb76ee776ee386edf96edba6ed7c6ed3e6ed006ecc26ec846ec,
        0x476ec0a6ebcd6eb906eb536eb176eadb6ea9f6ea646ea286e9ed6e9b26e9776e,
        0x93c6e9026e8c86e88e6e8546e81a6e7e16e7a86e76f6e7366e6fd6e6c56e68d6,
        0xe6546e61d6e5e56e5ad6e5766e53f6e5086e4d16e49b6e4646e42e6e3f86e3c2,
        0x6e38d6e3576e3226e2ed6e2b86e2836e24e6e21a6e1e56e1b16e17d6e14a6e11,
        0x66e0e26e0af6e07c6e0496e0166dfe46dfb16df7f6df4d6df1b6dee96deb76de,
        0x866de546de236ddf26ddc16dd906dd606dd2f6dcff6dccf6dc9f6dc6f6dc3f6d,
        0xc106dbe06dbb16db826db536db246daf66dac76da996da6a6da3c6da0e6d9e06,
        0xd9b36d9856d9586d92a6d8fd6d8d06d8a36d8776d84a6d81e6d7f16d7c56d799,
        0x6d76d6d7416d7156d6ea6d6be6d6936d6686d63d6d6126d5e76d5bd6d5926d56,
        0x86d53d6d5136d4e96d4bf6d4956d46c6d4426d4196d3ef6d3c66d39d6d3746d3,
        0x4b6d3226d2fa6d2d16d2a96d2816d2596d2316d2096d1e16d1b96d1926d16a6d,
        0x1436d11b6d0f46d0cd6d0a66d0806d0596d0326d00c6cfe66cfbf6cf996cf736,
        0xcf4d6cf276cf026cedc6ceb76ce916ce6c6ce476ce226cdfd6cdd86cdb36cd8e,
        0x6cd6a6cd456cd216ccfd6ccd86ccb46cc906cc6c6cc496cc256cc016cbde6cbb,
        0xb6cb976cb746cb516cb2e6cb0b6cae86cac66caa36ca816ca5e6ca3c6ca1a6c9,
        0xf86c9d66c9b46c9926c9706c94e6c92d6c90b6c8ea6c8c96c8a76c8866c8656c,
        0x8446c8236c8036c7e26c7c16c7a16c7816c7606c7406c7206c7006c6e06c6c06,
        0xc6a06c6816c6616c6416c6226c6036c5e36c5c46c5a56c5866c5676c5486c52a,
        0x6c50b6c4ec6c4ce6c4af6c4916c4736c4546c4366c4186c3fa6c3dd6c3bf6c3a,
        0x16c3836c3666c3486c32b6c30e6c2f16c2d36c2b66c2996c27c6c2606c2436c2,
        0x266c20a6c1ed6c1d16c1b46c1986c17c6c1606c1446c1286c10c6c0f06c0d46c,
        0x0b96c09d6c0816c0666c04b6c02f6c0146bff96bfde6bfc36bfa86bf8d6bf726,
        0xbf586bf3d6bf226bf086beee6bed36beb96be9f6be856be6b6be516be376be1d,
        0x6be036bde96bdd06bdb66bd9d6bd836bd6a6bd516bd376bd1e6bd056bcec6bcd,
        0x36bcba6bca26bc896bc706bc586bc3f6bc276bc0e6bbf66bbde6bbc56bbad6bb,
        0x956bb7d6bb656bb4e6bb366bb1e6bb066baef6bad76bac06baa86ba916ba7a6b,
        0xa636ba4c6ba356ba1e6ba076b9f06b9d96b9c26b9ac6b9956b97e6b9686b9526,
        0xb93b6b9256b90f6b8f96b8e26b8cc6b8b66b8a16b88b6b8756b85f6b84a6b834,
        0x6b81e6b8096b7f46b7de6b7c96b7b46b79f6b78a6b7756b7606b74b6b7366b72,
        0x16b70c6b6f86b6e36b6cf6b6ba6b6a66b6916b67d6b6696b6556b6406b62c6b6,
        0x186b6046b5f16b5dd6b5c96b5b56b5a26b58e6b57b6b5676b5546b5406b52d6b,
        0x51a6b5076b4f46b4e16b4ce6b4bb6b4a86b4956b4826b4706b45d6b44a6b4386,
        0xb4256b4136b4016b3ee6b3dc6b3ca6b3b86b3a66b3946b3826b3706b35e6b34c,
        0x6b33b6b3296b3176b3066b2f46b2e36b2d26b2c06b2af6b29e6b28d6b27c6b26,
        0xb6b25a6b2496b2386b2276b2166b2066b1f56b1e46b1d46b1c36b1b36b1a36b1,
        0x926b1826b1726b1626b1526b1426b1326b1226b1126b1026b0f26b0e36b0d36b,
        0x0c36b0b46b0a46b0956b0866b0766b0676b0586b0496b03a6b02a6b01b6b00d6,
        0xaffe6afef6afe06afd16afc36afb46afa66af976af896af7a6af6c6af5e6af4f,
        0x6af416af336af256af176af096aefb6aeed6aee06aed26aec46aeb66aea96ae9,
        0xb6ae8e6ae806ae736ae666ae596ae4b6ae3e6ae316ae246ae176ae0a6adfd6ad,
        0xf06ade46add76adca6adbe6adb16ada46ad986ad8c6ad7f6ad736ad676ad5b6a,
        0xd4e6ad426ad366ad2a6ad1e6ad126ad076acfb6acef6ace36acd86accc6acc16,
        0xacb56acaa6ac9f6ac936ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1b6ac106ac056abfb6abf06abe66abdb6abd16abc76abbc6abb26aba,
        0x86ab9e6ab946ab8a6ab806ab766ab6c6ab636ab596ab4f6ab466ab3c6ab336ab,
        0x296ab206ab176ab0d6ab046aafb6aaf26aae96aae06aad76aace6aac56aabc6a,
        0xab36aaab6aaa26aa996aa916aa886aa806aa776aa6f6aa676aa5f6aa566aa4e6,
        0xaa466aa3e6aa366aa2e6aa276aa1f6aa176aa0f6aa086aa006a9f96a9f16a9ea,
        0x6a9e26a9db6a9d46a9cd6a9c56a9be6a9b76a9b06a9a96a9a26a99c6a9956a98,
        0xe6a9876a9816a97a6a9746a96d6a9676a9616a95a6a9546a94e6a9486a9426a9,
        0x3c6a9366a9306a92a6a9246a91e6a9196a9136a90d6a9086a9026a8fd6a8f86a,
        0x8f26a8ed6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c56a8c06a8bc6a8b76,
        0xa8b36a8ae6a8aa6a8a56a8a16a89d6a8986a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8786a8756a8716a86d6a86a6a8666a8636a85f6a85c6a8596a8566a85,
        0x36a84f6a84c6a8496a8466a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfe76bf576be276bc776ba376b7676b4176b0376abd76a6f76a19769bc7695,
        0x7768eb768797680076781766fc76672765e27654e764b57641776376762d0762,
        0x287617c760cc7601b75f6675eb075df775d3d75c8175bc375b0475a447598375,
        0x8c1757ff7573c75679755b5754f27542e7536a752a6751e3751207505d74f9b7,
        0x4ed974e1874d5774c9774bd774b1974a5b7499e748e2748277476c746b3745fa,
        0x745427448c743d6743227426e741bc7410a7405a73faa73efc73e4f73da273cf,
        0x773c4d73ba473afc73a55739af7390a73867737c47372273682735e273544734,
        0xa67340a7336e732d47323a731a27310a7307472fde72f4972eb672e2372d9172,
        0xd0172c7172be272b5472ac772a3a729af729247289b728127278a727037267d7,
        0x25f872573724ef7246c723ea72369722e872269721ea7216b720ee7207171ff5,
        0x71f7a71eff71e8671e0c71d9471d1c71ca571c2f71bb971b4571ad071a5d719e,
        0xa71977719067189571824717b571745716d771669715fc7158f71523714b7714,
        0x4c713e2713787130f712a67123e711d67116f71109710a37103d70fd870f7470,
        0xf1070eac70e4a70de770d8570d2470cc370c6270c0370ba370b4470ae570a877,
        0x0a2a709cd7097070914708b87085d70802707a77074d706f37069a70641705e9,
        0x7059170539704e27048b70435703df7038a70334702e07028b70237701e37019,
        0x07013d700eb70098700476fff56ffa46ff536ff036feb36fe636fe146fdc56fd,
        0x766fd286fcda6fc8c6fc3f6fbf26fba56fb596fb0d6fac16fa756fa2a6f9df6f,
        0x9956f94b6f9016f8b76f86e6f8256f7dc6f7946f74c6f7046f6bc6f6756f62e6,
        0xf5e76f5a16f55b6f5156f4cf6f48a6f4456f4006f3bc6f3786f3346f2f06f2ac,
        0x6f2696f2266f1e46f1a16f15f6f11d6f0db6f09a6f0596f0186efd76ef966ef5,
        0x66ef166eed66ee976ee586ee196edda6ed9b6ed5d6ed1f6ece16eca36ec656ec,
        0x286ebeb6ebae6eb726eb356eaf96eabd6ea816ea466ea0a6e9cf6e9946e95a6e,
        0x91f6e8e56e8ab6e8716e8376e7fe6e7c46e78b6e7526e7196e6e16e6a96e6706,
        0xe6386e6016e5c96e5926e55a6e5236e4ed6e4b66e47f6e4496e4136e3dd6e3a7,
        0x6e3726e33c6e3076e2d26e29d6e2686e2346e2006e1cb6e1976e1636e1306e0f,
        0xc6e0c96e0966e0636e0306dffd6dfca6df986df666df346df026ded06de9e6de,
        0x6d6de3c6de0b6ddda6dda96dd786dd486dd176dce76dcb76dc876dc576dc286d,
        0xbf86dbc96db9a6db6b6db3c6db0d6dade6dab06da816da536da256d9f76d9ca6,
        0xd99c6d96e6d9416d9146d8e76d8ba6d88d6d8606d8346d8076d7db6d7af6d783,
        0x6d7576d72b6d7006d6d46d6a96d67e6d6526d6276d5fd6d5d26d5a76d57d6d55,
        0x26d5286d4fe6d4d46d4aa6d4806d4576d42d6d4046d3db6d3b26d3896d3606d3,
        0x376d30e6d2e66d2bd6d2956d26d6d2456d21d6d1f56d1cd6d1a56d17e6d1566d,
        0x12f6d1086d0e16d0ba6d0936d06c6d0466d01f6cff96cfd26cfac6cf866cf606,
        0xcf3a6cf146ceef6cec96cea46ce7e6ce596ce346ce0f6cdea6cdc56cda16cd7c,
        0x6cd576cd336cd0f6ccea6ccc66cca26cc7e6cc5b6cc376cc136cbf06cbcc6cba,
        0x96cb866cb636cb406cb1d6cafa6cad76cab46ca926ca6f6ca4d6ca2b6ca096c9,
        0xe76c9c56c9a36c9816c95f6c93e6c91c6c8fb6c8d96c8b86c8976c8766c8556c,
        0x8346c8136c7f26c7d26c7b16c7916c7706c7506c7306c7106c6f06c6d06c6b06,
        0xc6906c6716c6516c6326c6126c5f36c5d46c5b56c5966c5776c5586c5396c51a,
        0x6c4fc6c4dd6c4be6c4a06c4826c4646c4456c4276c4096c3eb6c3ce6c3b06c39,
        0x26c3756c3576c33a6c31c6c2ff6c2e26c2c56c2a86c28b6c26e6c2516c2356c2,
        0x186c1fb6c1df6c1c36c1a66c18a6c16e6c1526c1366c11a6c0fe6c0e26c0c66c,
        0x0ab6c08f6c0746c0586c03d6c0226c0076bfeb6bfd06bfb56bf9b6bf806bf656,
        0xbf4a6bf306bf156befb6bee06bec66beac6be926be786be5e6be446be2a6be10,
        0x6bdf66bddc6bdc36bda96bd906bd776bd5d6bd446bd2b6bd126bcf96bce06bcc,
        0x76bcae6bc956bc7c6bc646bc4b6bc336bc1a6bc026bbea6bbd26bbb96bba16bb,
        0x896bb716bb596bb426bb2a6bb126bafb6bae36bacc6bab46ba9d6ba866ba6e6b,
        0xa576ba406ba296ba126b9fb6b9e46b9ce6b9b76b9a06b98a6b9736b95d6b9466,
        0xb9306b91a6b9046b8ed6b8d76b8c16b8ac6b8966b8806b86a6b8546b83f6b829,
        0x6b8146b7fe6b7e96b7d46b7be6b7a96b7946b77f6b76a6b7556b7406b72b6b71,
        0x76b7026b6ed6b6d96b6c46b6b06b69b6b6876b6736b65f6b64b6b6366b6226b6,
        0x0e6b5fb6b5e76b5d36b5bf6b5ac6b5986b5846b5716b55d6b54a6b5376b5246b,
        0x5106b4fd6b4ea6b4d76b4c46b4b16b49e6b48c6b4796b4666b4546b4416b42f6,
        0xb41c6b40a6b3f86b3e56b3d36b3c16b3af6b39d6b38b6b3796b3676b3556b344,
        0x6b3326b3206b30f6b2fd6b2ec6b2da6b2c96b2b86b2a66b2956b2846b2736b26,
        0x26b2516b2406b22f6b21f6b20e6b1fd6b1ed6b1dc6b1cc6b1bb6b1ab6b19a6b1,
        0x8a6b17a6b16a6b15a6b14a6b13a6b12a6b11a6b10a6b0fa6b0ea6b0db6b0cb6b,
        0x0bc6b0ac6b09d6b08d6b07e6b06f6b05f6b0506b0416b0326b0236b0146b0056,
        0xaff66afe76afd96afca6afbb6afad6af9e6af906af816af736af656af576af48,
        0x6af3a6af2c6af1e6af106af026aef46aee66aed96aecb6aebd6aeb06aea26ae9,
        0x56ae876ae7a6ae6c6ae5f6ae526ae456ae386ae2b6ae1e6ae116ae046adf76ad,
        0xea6addd6add16adc46adb76adab6ad9e6ad926ad856ad796ad6d6ad616ad546a,
        0xd486ad3c6ad306ad246ad186ad0d6ad016acf56ace96acde6acd26acc76acbb6,
        0xacb06aca46ac996ac8e6ac826ac776ac6c6ac616ac566ac4b6ac406ac356ac2b,
        0x6ac206ac156ac0b6ac006abf56abeb6abe16abd66abcc6abc26abb76abad6aba,
        0x36ab996ab8f6ab856ab7b6ab716ab686ab5e6ab546ab4b6ab416ab376ab2e6ab,
        0x256ab1b6ab126ab096aaff6aaf66aaed6aae46aadb6aad26aac96aac06aab86a,
        0xaaf6aaa66aa9e6aa956aa8d6aa846aa7c6aa736aa6b6aa636aa5b6aa526aa4a6,
        0xaa426aa3a6aa326aa2a6aa236aa1b6aa136aa0c6aa046a9fc6a9f56a9ed6a9e6,
        0x6a9df6a9d76a9d06a9c96a9c26a9bb6a9b46a9ad6a9a66a99f6a9986a9916a98,
        0xb6a9846a97e6a9776a9716a96a6a9646a95d6a9576a9516a94b6a9456a93f6a9,
        0x396a9336a92d6a9276a9216a91c6a9166a9106a90b6a9056a9006a8fa6a8f56a,
        0x8f06a8eb6a8e56a8e06a8db6a8d66a8d16a8cc6a8c86a8c36a8be6a8b96a8b56,
        0xa8b06a8ac6a8a76a8a36a89f6a89a6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83d6a83a6a8376a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 187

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
        checkHeight grid (reachTick 138 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 187 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 187 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 187 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 187 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 187 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 187 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P187
