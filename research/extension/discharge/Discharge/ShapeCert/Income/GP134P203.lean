import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abd27ab487aa687a9397a7c37a6167a4307a22779ffd79dbb79b677990,
        0xc796ab79447791e378f8778d2f78ae17889b7865d7842b7820477fe777dd477b,
        0xcd779d1777de775f777418772457707b76ebb76d0376b56769af768127667d76,
        0x4ef76369761ea7607375f0275d9875c3475ad77597f7582e756e27559c7545a7,
        0x531f751e8750b674f8874e6074d3c74c1b74b00749e8748d5747c5746b9745b1,
        0x744ac743ab742ad741b2740ba73fc673ed573de773cfc73c1373b2e73a4b7396,
        0xa7388d737b2736d9736037352f7345d7338e732c1731f67312d7306672fa272e,
        0xdf72e1e72d6072ca372be872b2e72a77729c17290d7285b727aa726fb7264e72,
        0x5a2724f87244f723a8723027225d721ba721197207871fd971f3c71e9f71e047,
        0x1d6a71cd271c3a71ba471b0f71a7b719e971957718c771837717a97171c71690,
        0x716047157a714f171469713e27135b712d671252711ce7114c710ca7104970fc,
        0x970f4a70ecc70e4f70dd270d5770cdc70c6270be870b7070af870a8170a0b709,
        0x9570920708ac70839707c670754706e370672706027059370525704b77044970,
        0x3dd70370703057029a70230701c67015d700f57008d700266ffbf6ff596fef36,
        0xfe8e6fe2a6fdc66fd626fcff6fc9d6fc3b6fbda6fb796fb196fab96fa5a6f9fb,
        0x6f99c6f93e6f8e16f8846f8286f7cc6f7706f7156f6ba6f6606f6066f5ad6f55,
        0x46f4fc6f4a46f44c6f3f56f39e6f3486f2f26f29c6f2476f1f26f19e6f14a6f0,
        0xf66f0a36f0506effe6efab6ef5a6ef086eeb76ee676ee166edc76ed776ed286e,
        0xcd96ec8a6ec3c6ebee6eba16eb546eb076eaba6ea6e6ea226e9d76e98b6e9406,
        0xe8f66e8ab6e8616e8186e7ce6e7856e73d6e6f46e6ac6e6646e61c6e5d56e58e,
        0x6e5476e5016e4bb6e4756e42f6e3ea6e3a56e3606e31b6e2d76e2936e24f6e20,
        0xc6e1c96e1866e1436e1006e0be6e07c6e03b6dff96dfb86df776df366def66de,
        0xb66de766de366ddf66ddb76dd786dd396dcfb6dcbc6dc7e6dc406dc026dbc56d,
        0xb886db4b6db0e6dad16da956da596da1d6d9e16d9a66d96a6d92f6d8f46d8ba6,
        0xd87f6d8456d80b6d7d16d7976d75e6d7246d6eb6d6b36d67a6d6416d6096d5d1,
        0x6d5996d5616d52a6d4f26d4bb6d4846d44d6d4176d3e06d3aa6d3746d33e6d30,
        0x86d2d36d29d6d2686d2336d1fe6d1ca6d1956d1616d12d6d0f96d0c56d0916d0,
        0x5e6d02a6cff76cfc46cf916cf5f6cf2c6cefa6cec86ce966ce646ce326ce006c,
        0xdcf6cd9e6cd6d6cd3c6cd0b6ccda6ccaa6cc7a6cc496cc196cbe96cbba6cb8a6,
        0xcb5b6cb2b6cafc6cacd6ca9e6ca706ca416ca136c9e46c9b66c9886c95a6c92d,
        0x6c8ff6c8d16c8a46c8776c84a6c81d6c7f06c7c46c7976c76b6c73e6c7126c6e,
        0x66c6ba6c68f6c6636c6386c60c6c5e16c5b66c58b6c5606c5366c50b6c4e16c4,
        0xb66c48c6c4626c4386c40e6c3e46c3bb6c3916c3686c33f6c3166c2ed6c2c46c,
        0x29b6c2726c24a6c2216c1f96c1d16c1a96c1816c1596c1316c10a6c0e26c0bb6,
        0xc0946c06d6c0466c01f6bff86bfd16bfaa6bf846bf5e6bf376bf116beeb6bec5,
        0x6be9f6be7a6be546be2e6be096bde46bdbe6bd996bd746bd4f6bd2b6bd066bce,
        0x16bcbd6bc986bc746bc506bc2c6bc086bbe46bbc06bb9c6bb796bb556bb326bb,
        0x0f6baec6bac86baa56ba836ba606ba3d6ba1a6b9f86b9d56b9b36b9916b96f6b,
        0x94d6b92b6b9096b8e76b8c56b8a46b8826b8616b8406b81e6b7fd6b7dc6b7bb6,
        0xb79a6b77a6b7596b7386b7186b6f86b6d76b6b76b6976b6776b6576b6376b617,
        0x6b5f86b5d86b5b86b5996b57a6b55a6b53b6b51c6b4fd6b4de6b4bf6b4a06b48,
        0x26b4636b4456b4266b4086b3ea6b3cb6b3ad6b38f6b3716b3536b3366b3186b2,
        0xfa6b2dd6b2bf6b2a26b2856b2686b24a6b22d6b2106b1f46b1d76b1ba6b19d6b,
        0x1816b1646b1486b12b6b10f6b0f36b0d76b0bb6b09f6b0836b0676b04c6b0306,
        0xb0146aff96afdd6afc26afa76af8c6af706af556af3a6af1f6af056aeea6aecf,
        0x6aeb56ae9a6ae806ae656ae4b6ae316ae166adfc6ade26adc86adaf6ad956ad7,
        0xb6ad616ad486ad2e6ad156acfb6ace26acc96acb06ac976ac7e6ac656ac4c6ac,
        0x336ac1a6ac016abe96abd06abb86ab9f6ab876ab6f6ab576ab3e6ab266ab0e6a,
        0xaf66aadf6aac76aaaf6aa976aa806aa686aa516aa396aa226aa0b6a9f46a9dd6,
        0xa9c56a9ae6a9986a9816a96a6a9536a93d6a9266a90f6a8f96a8e26a8cc6a8b6,
        0x6a8a06a88a6a8736a85d6a8476a8326a81c6a8066a7f06a7db6a7c56a7b06a79,
        0xa6a7856a76f6a75a6a7456a7306a71b6a7066a6f16a6dc6a6c76a6b26a69e6a6,
        0x896a6756a6606a64c6a6376a6236a60f6a5fb6a5e66a5d26a5be6a5aa6a5966a,
        0x5836a56f6a55b6a5486a5346a5206a50d6a4fa6a4e66a4d36a4c06a4ad6a4996,
        0xa4866a4736a4616a44e6a43b6a4286a4156a4036a3f06a3de6a3cb6a3b96a3a7,
        0x6a3946a3826a3706a35e6a34c6a33a6a3286a3166a3046a2f36a2e16a2cf6a2b,
        0xe6a2ac6a29b6a2896a2786a2676a2556a2446a2336a2226a2116a2006a1ef6a1,
        0xdf6a1ce6a1bd6a1ac6a19c6a18b6a17b6a16a6a15a6a14a6a13a6a1296a1196a,
        0x1096a0f96a0e96a0d96a0c96a0ba6a0aa6a09a6a08b6a07b6a06b6a05c6a04d6,
        0xa03d6a02e6a01f6a0106a00069ff169fe269fd369fc569fb669fa769f9869f8a,
        0x69f7b69f6c69f5e69f4f69f4169f3369f2469f1669f0869efa69eec69ede69ed,
        0x069ec269eb469ea669e9969e8b69e7d69e7069e6269e5569e4769e3a69e2d69e,
        0x2069e1269e0569df869deb69dde69dd169dc469db869dab69d9e69d9269d8569,
        0xd7969d6c69d6069d5369d4769d3b69d2f69d2269d1669d0a69cfe69cf269ce76,
        0x9cdb69ccf69cc369cb869cac69ca169c9569c8a69c7e69c7369c6869c5c69c51,
        0x69c4669c3b69c3069c2569c1a69c0f69c0569bfa69bef69be569bda69bd069bc,
        0x569bbb69bb069ba669b9c69b9269b8869b7e69b7469b6a69b6069b5669b4c69b,
        0x4269b3969b2f69b2569b1c69b1269b0969b0069af669aed69ae469adb69ad269,
        0xac969ac069ab769aae69aa569a9c69a9469a8b69a8269a7a69a7169a6969a616,
        0x9a5869a5069a4869a4069a3869a3069a2869a2069a1869a1069a0869a01699f9,
        0x699f1699ea699e2699db699d3699cc699c5699be699b6699af699a8699a16999,
        0xa699946998d699866997f69979699726996b699656995f69958699526994c699,
        0x456993f69939699336992d69927699216991c69916699106990b69905698ff69,
        0x8fa698f5698ef698ea698e5698df698da698d5698d0698cb698c6698c2698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abe97ab8d7aad87a9cf7a87c7a6ea7a5207a3277a10d79ed779c8b79a34797d,
        0x6795737930f790af78e5578c03789b9787777853f78313780f177ed977ccc77a,
        0xcb778d4776e7775047732b7715d76f9876ddc76c2a76a80768de76745765b476,
        0x42a762a87612c75fb875e4b75ce575b8475a29758d5757877563d754fa753bb7,
        0x52827514e7501e74ef374dcc74caa74b8d74a737495d7484c7473e746347452d,
        0x7442a7432b7422e741357404073f4d73e5d73d7173c8773ba073abb739da738f,
        0xb7381e737457366d73598734c5733f5733277325b73191730c97300472f4072e,
        0x7e72dbf72d0172c4572b8b72ad272a1c72967728b47280272753726a4725f872,
        0x54d724a3723fb72354722af7220c72169720c87202971f8a71eed71e5271db77,
        0x1d1e71c8671bef71b5a71ac571a32719a07190f7187f717f071762716d57164a,
        0x715bf71535714ad714257139e7131971294712107118d7110b7108a7100970f8,
        0xa70f0b70e8d70e1070d9470d1970c9f70c2570bac70b3470abc70a46709d0709,
        0x5b708e670872707ff7078d7071b706aa7063a705cb7055c704ed704807041370,
        0x3a67033b702cf70265701fb7019270129700c1700596fff26ff8c6ff266fec16,
        0xfe5c6fdf86fd946fd316fcce6fc6c6fc0a6fba96fb496fae96fa896fa2a6f9cb,
        0x6f96d6f9106f8b26f8566f7fa6f79e6f7426f6e86f68d6f6336f5da6f5806f52,
        0x86f4d06f4786f4206f3c96f3736f31d6f2c76f2716f21c6f1c86f1746f1206f0,
        0xcc6f0796f0276efd46ef836ef316eee06ee8f6ee3f6edee6ed9f6ed4f6ed006e,
        0xcb26ec636ec156ebc76eb7a6eb2d6eae06ea946ea486e9fc6e9b16e9666e91b6,
        0xe8d16e8866e83d6e7f36e7aa6e7616e7186e6d06e6886e6406e5f96e5b16e56b,
        0x6e5246e4de6e4986e4526e40c6e3c76e3826e33e6e2f96e2b56e2716e22e6e1e,
        0xa6e1a76e1646e1226e0df6e09d6e05b6e01a6dfd96df976df576df166ded66de,
        0x966de566de166ddd76dd976dd596dd1a6dcdb6dc9d6dc5f6dc216dbe46dba66d,
        0xb696db2c6daf06dab36da776da3b6d9ff6d9c36d9886d94d6d9126d8d76d89c6,
        0xd8626d8286d7ee6d7b46d77a6d7416d7086d6cf6d6966d65e6d6256d5ed6d5b5,
        0x6d57d6d5456d50e6d4d76d4a06d4696d4326d3fb6d3c56d38f6d3596d3236d2e,
        0xd6d2b86d2836d24e6d2196d1e46d1af6d17b6d1476d1136d0df6d0ab6d0776d0,
        0x446d0116cfde6cfab6cf786cf456cf136cee16ceaf6ce7d6ce4b6ce196cde86c,
        0xdb66cd856cd546cd236ccf36ccc26cc926cc616cc316cc016cbd26cba26cb726,
        0xcb436cb146cae56cab66ca876ca586ca2a6c9fb6c9cd6c99f6c9716c9436c916,
        0x6c8e86c8bb6c88e6c8606c8336c8076c7da6c7ad6c7816c7556c7286c6fc6c6d,
        0x06c6a56c6796c64d6c6226c5f76c5cc6c5a16c5766c54b6c5206c4f66c4cb6c4,
        0xa16c4776c44d6c4236c3f96c3d06c3a66c37d6c3536c32a6c3016c2d86c2af6c,
        0x2876c25e6c2366c20d6c1e56c1bd6c1956c16d6c1456c11e6c0f66c0cf6c0a76,
        0xc0806c0596c0326c00b6bfe46bfbe6bf976bf716bf4a6bf246befe6bed86beb2,
        0x6be8c6be676be416be1c6bdf66bdd16bdac6bd876bd626bd3d6bd186bcf46bcc,
        0xf6bcab6bc866bc626bc3e6bc1a6bbf66bbd26bbae6bb8b6bb676bb446bb206ba,
        0xfd6bada6bab76ba946ba716ba4e6ba2c6ba096b9e76b9c46b9a26b9806b95e6b,
        0x93c6b91a6b8f86b8d66b8b56b8936b8726b8506b82f6b80e6b7ed6b7cc6b7ab6,
        0xb78a6b7696b7496b7286b7086b6e76b6c76b6a76b6876b6676b6476b6276b607,
        0x6b5e86b5c86b5a96b5896b56a6b54b6b52c6b50c6b4ed6b4cf6b4b06b4916b47,
        0x26b4546b4356b4176b3f96b3da6b3bc6b39e6b3806b3626b3456b3276b3096b2,
        0xec6b2ce6b2b16b2936b2766b2596b23c6b21f6b2026b1e56b1c86b1ac6b18f6b,
        0x1726b1566b13a6b11d6b1016b0e56b0c96b0ad6b0916b0756b0596b03e6b0226,
        0xb0076afeb6afd06afb46af996af7e6af636af486af2d6af126aef76aedd6aec2,
        0x6aea76ae8d6ae726ae586ae3e6ae246ae096adef6add56adbb6ada26ad886ad6,
        0xe6ad556ad3b6ad216ad086acef6acd56acbc6aca36ac8a6ac716ac586ac3f6ac,
        0x266ac0e6abf56abdd6abc46abac6ab936ab7b6ab636ab4a6ab326ab1a6ab026a,
        0xaea6aad36aabb6aaa36aa8c6aa746aa5d6aa456aa2e6aa166a9ff6a9e86a9d16,
        0xa9ba6a9a36a98c6a9756a95f6a9486a9316a91b6a9046a8ee6a8d76a8c16a8ab,
        0x6a8956a87e6a8686a8526a83d6a8276a8116a7fb6a7e66a7d06a7ba6a7a56a78,
        0xf6a77a6a7656a7506a73a6a7256a7106a6fb6a6e66a6d26a6bd6a6a86a6936a6,
        0x7f6a66a6a6566a6416a62d6a6196a6056a5f06a5dc6a5c86a5b46a5a06a58d6a,
        0x5796a5656a5516a53e6a52a6a5176a5036a4f06a4dd6a4c96a4b66a4a36a4906,
        0xa47d6a46a6a4576a4446a4316a41f6a40c6a3fa6a3e76a3d56a3c26a3b06a39d,
        0x6a38b6a3796a3676a3556a3436a3316a31f6a30d6a2fb6a2ea6a2d86a2c66a2b,
        0x56a2a36a2926a2816a26f6a25e6a24d6a23c6a22b6a21a6a2096a1f86a1e76a1,
        0xd66a1c56a1b56a1a46a1946a1836a1736a1626a1526a1426a1316a1216a1116a,
        0x1016a0f16a0e16a0d16a0c16a0b26a0a26a0926a0836a0736a0646a0546a0456,
        0xa0366a0266a0176a00869ff969fea69fdb69fcc69fbd69fae69fa069f9169f82,
        0x69f7469f6569f5769f4869f3a69f2c69f1d69f0f69f0169ef369ee569ed769ec,
        0x969ebb69ead69ea069e9269e8469e7769e6969e5c69e4e69e4169e3369e2669e,
        0x1969e0c69dff69df269de569dd869dcb69dbe69db169da569d9869d8b69d7f69,
        0xd7269d6669d5969d4d69d4169d3569d2969d1c69d1069d0469cf869cec69ce16,
        0x9cd569cc969cbd69cb269ca669c9b69c8f69c8469c7969c6d69c6269c5769c4c,
        0x69c4169c3669c2b69c2069c1569c0a69bff69bf569bea69bdf69bd569bca69bc,
        0x069bb669bab69ba169b9769b8d69b8369b7969b6f69b6569b5b69b5169b4769b,
        0x3e69b3469b2a69b2169b1769b0e69b0469afb69af269ae969adf69ad669acd69,
        0xac469abb69ab269aaa69aa169a9869a8f69a8769a7e69a7669a6d69a6569a5c6,
        0x9a5469a4c69a4469a3c69a3469a2c69a2469a1c69a1469a0c69a04699fd699f5,
        0x699ed699e6699df699d7699d0699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699836997c699756996f69968699626995b699556994f69949699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ed698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ad698a8698a46989f6989b69897698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 203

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
        checkHeight grid (reachTick 134 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 203 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 203 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 203 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 203 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 203 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P203
