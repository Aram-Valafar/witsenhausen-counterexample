import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793ef793be7936b792f979269791bf790f77901978f2378e1978cfc78bd,
        0x078a967894f787fd786a478543783dd782737810477f9477e2377cb277b3f779,
        0xce77860776f2775877741d772b77715576ff676e9976d4276bec76a9b7694f76,
        0x805766c07657e7644176307761d17609f75f7175e4675d2075bfc75add759c17,
        0x58a875793756827557475469753617525c7515b7505d74f6274e6974d7474c81,
        0x74b9174aa4749b9748d2747ec7470a746297454c7447074397742c0741ec7411,
        0xa7404973f7b73eb073de673d1e73c5873b9473ad273a127395473898737dd737,
        0x247366d735b87350473452733a1732f27324573199730ee7304572f9e72ef872,
        0xe5372db072d0e72c6e72bce72b3072a94729f87295e728c57282e72797727027,
        0x266e725da72548724b872428723997230c7227f721f372169720df7205771fcf,
        0x71f4971ec371e3e71dba71d3771cb571c3471bb471b3471ab671a38719bb7193,
        0xf718c471849717d071757716df71667715f17157b71506714917141e713ab713,
        0x38712c771256711e67117671107710997102b70fbe70f5270ee670e7b70e1170,
        0xda770d3d70cd570c6d70c0570b9e70b3870ad270a6d70a08709a470940708dd7,
        0x087b70819707b770756706f67069670636705d7705797051b704bd7046070403,
        0x703a77034b702f0702957023b701e1701887012f700d67007e700266ffcf6ff7,
        0x86ff226fecc6fe766fe216fdcc6fd786fd246fcd06fc7d6fc2a6fbd76fb856fb,
        0x336fae26fa916fa406f9f06f9a06f9506f9016f8b26f8646f8166f7c86f77a6f,
        0x72d6f6e06f6946f6476f5fc6f5b06f5656f51a6f4cf6f4856f43b6f3f16f3a86,
        0xf35f6f3166f2ce6f2866f23e6f1f66f1af6f1686f1216f0db6f0956f04f6f00a,
        0x6efc46ef7f6ef3a6eef66eeb26ee6e6ee2a6ede76eda46ed616ed1e6ecdc6ec9,
        0xa6ec586ec166ebd56eb946eb536eb126ead26ea926ea526ea126e9d36e9946e9,
        0x556e9166e8d86e8996e85b6e81e6e7e06e7a36e7666e7296e6ec6e6b06e6736e,
        0x6376e5fc6e5c06e5856e5496e50e6e4d46e4996e45f6e4256e3eb6e3b16e3776,
        0xe33e6e3056e2cc6e2936e25b6e2226e1ea6e1b26e17b6e1436e10c6e0d46e09d,
        0x6e0676e0306dff96dfc36df8d6df576df216deec6deb76de816de4c6de176dde,
        0x36ddae6dd7a6dd466dd126dcde6dcaa6dc776dc446dc106dbdd6dbab6db786db,
        0x456db136dae16daaf6da7d6da4b6da1a6d9e96d9b76d9866d9556d9256d8f46d,
        0x8c46d8936d8636d8336d8036d7d46d7a46d7756d7456d7166d6e76d6b86d68a6,
        0xd65b6d62d6d5ff6d5d16d5a36d5756d5476d51a6d4ec6d4bf6d4926d4656d438,
        0x6d40b6d3df6d3b26d3866d35a6d32e6d3026d2d66d2aa6d27f6d2536d2286d1f,
        0xd6d1d26d1a76d17c6d1526d1276d0fd6d0d36d0a86d07e6d0556d02b6d0016cf,
        0xd86cfae6cf856cf5c6cf336cf0a6cee16ceb86ce906ce676ce3f6ce176cdef6c,
        0xdc76cd9f6cd776cd506cd286cd016ccd96ccb26cc8b6cc646cc3d6cc176cbf06,
        0xcbc96cba36cb7d6cb576cb306cb0a6cae56cabf6ca996ca746ca4e6ca296ca04,
        0x6c9df6c9ba6c9956c9706c94b6c9276c9026c8de6c8b96c8956c8716c84d6c82,
        0x96c8056c7e26c7be6c79b6c7776c7546c7316c70e6c6eb6c6c86c6a56c6826c6,
        0x606c63d6c61b6c5f86c5d66c5b46c5926c5706c54e6c52c6c50b6c4e96c4c86c,
        0x4a66c4856c4646c4436c4226c4016c3e06c3bf6c39e6c37e6c35d6c33d6c31d6,
        0xc2fc6c2dc6c2bc6c29c6c27c6c25d6c23d6c21d6c1fe6c1de6c1bf6c1a06c180,
        0x6c1616c1426c1236c1056c0e66c0c76c0a96c08a6c06c6c04d6c02f6c0116bff,
        0x36bfd56bfb76bf996bf7b6bf5e6bf406bf226bf056bee86beca6bead6be906be,
        0x736be566be396be1c6be006bde36bdc66bdaa6bd8e6bd716bd556bd396bd1d6b,
        0xd016bce56bcc96bcad6bc916bc766bc5a6bc3f6bc236bc086bbed6bbd16bbb66,
        0xbb9b6bb806bb656bb4b6bb306bb156bafa6bae06bac66baab6ba916ba776ba5c,
        0x6ba426ba286ba0e6b9f46b9db6b9c16b9a76b98e6b9746b95b6b9416b9286b90,
        0xf6b8f66b8dd6b8c36b8ab6b8926b8796b8606b8476b82f6b8166b7fe6b7e56b7,
        0xcd6b7b56b79d6b7846b76c6b7546b73c6b7256b70d6b6f56b6dd6b6c66b6ae6b,
        0x6976b67f6b6686b6516b63a6b6226b60b6b5f46b5dd6b5c76b5b06b5996b5826,
        0xb56c6b5556b53f6b5286b5126b4fc6b4e56b4cf6b4b96b4a36b48d6b4776b461,
        0x6b44c6b4366b4206b40b6b3f56b3e06b3ca6b3b56b3a06b38b6b3756b3606b34,
        0xb6b3366b3216b30d6b2f86b2e36b2ce6b2ba6b2a56b2916b27c6b2686b2546b2,
        0x406b22b6b2176b2036b1ef6b1db6b1c86b1b46b1a06b18c6b1796b1656b1526b,
        0x13e6b12b6b1176b1046b0f16b0de6b0cb6b0b86b0a56b0926b07f6b06c6b05a6,
        0xb0476b0346b0226b00f6affd6afea6afd86afc66afb46afa26af8f6af7d6af6b,
        0x6af5a6af486af366af246af126af016aeef6aede6aecc6aebb6aeaa6ae986ae8,
        0x76ae766ae656ae546ae436ae326ae216ae106adff6adef6adde6adcd6adbd6ad,
        0xac6ad9c6ad8c6ad7b6ad6b6ad5b6ad4b6ad3b6ad2b6ad1b6ad0b6acfb6aceb6a,
        0xcdb6accb6acbc6acac6ac9d6ac8d6ac7e6ac6e6ac5f6ac506ac416ac316ac226,
        0xac136ac046abf56abe76abd86abc96abba6abac6ab9d6ab8e6ab806ab726ab63,
        0x6ab556ab476ab386ab2a6ab1c6ab0e6ab006aaf26aae46aad66aac96aabb6aaa,
        0xd6aaa06aa926aa846aa776aa6a6aa5c6aa4f6aa426aa356aa276aa1a6aa0d6aa,
        0x006a9f36a9e76a9da6a9cd6a9c06a9b46a9a76a99b6a98e6a9826a9756a9696a,
        0x95d6a9506a9446a9386a92c6a9206a9146a9086a8fc6a8f16a8e56a8d96a8ce6,
        0xa8c26a8b66a8ab6a8a06a8946a8896a87e6a8726a8676a85c6a8516a8466a83b,
        0x6a8306a8266a81b6a8106a8056a7fb6a7f06a7e66a7db6a7d16a7c66a7bc6a7b,
        0x26a7a86a79e6a7946a78a6a7806a7766a76c6a7626a7586a74e6a7456a73b6a7,
        0x326a7286a71f6a7156a70c6a7036a6fa6a6f06a6e76a6de6a6d56a6cc6a6c36a,
        0x6ba6a6b26a6a96a6a06a6986a68f6a6876a67e6a6766a66d6a6656a65d6a6546,
        0xa64c6a6446a63c6a6346a62c6a6246a61d6a6156a60d6a6056a5fe6a5f66a5ef,
        0x6a5e76a5e06a5d96a5d16a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x26a58b6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5216a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4be6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a26a49e6a49a6a4966a4916a48d6a4896a4856a481,
        0x6a47d6a47a6a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f8793d67939479332792b1792147915a7908778f9d78e9d78d8978c6578b3,
        0x2789f1788a57874f785f27848e78326781b97804a77eda77d6877bf677a85779,
        0x15777a77763a774d07736977204770a376f4676dec76c9576b42769f3768a876,
        0x7617661e764de763a27626b761377600775eda75db275c8d75b6c75a4e759347,
        0x581d7570a755fa754ed753e4752de751db750db74fde74ee574dee74cf974c08,
        0x74b1a74a2e749457485e7477a74699745ba744dd744037432b7425574182740b,
        0x173fe273f1573e4a73d8173cbb73bf673b3373a72739b3738f57383a73780736,
        0xc8736127355d734aa733f9733497329b731ee731437309972ff172f4a72ea572,
        0xe0172d5f72cbd72c1e72b7f72ae272a46729ab7291172879727e27274c726b77,
        0x2624725917250072470723e072352722c572239721ae721247209b7201371f8c,
        0x71f0571e8071dfc71d7971cf671c7471bf471b7471af571a77719fa7197d7190,
        0x1718867180c717937171b716a37162c715b671540714cb71457713e471371712,
        0xff7128e7121e711ae7113e710d07106270ff570f8870f1c70eb170e4670ddc70,
        0xd7270d0970ca170c3970bd270b6b70b0570a9f70a3a709d6709727090f708ac7,
        0x084a707e87078670726706c57066670606705a870549704ec7048e70432703d5,
        0x703797031e702c3702687020e701b57015b70103700aa700526fffb6ffa46ff4,
        0xd6fef76fea16fe4b6fdf66fda26fd4d6fcfa6fca66fc536fc006fbae6fb5c6fb,
        0x0b6fab96fa686fa186f9c86f9786f9296f8da6f88b6f83d6f7ef6f7a16f7536f,
        0x7066f6ba6f66d6f6216f5d66f58a6f53f6f4f56f4aa6f4606f4166f3cd6f3836,
        0xf33b6f2f26f2aa6f2626f21a6f1d36f18c6f1456f0fe6f0b86f0726f02c6efe7,
        0x6efa26ef5d6ef186eed46ee906ee4c6ee086edc56ed826ed3f6ecfd6ecbb6ec7,
        0x96ec376ebf66ebb46eb736eb336eaf26eab26ea726ea326e9f36e9b36e9746e9,
        0x356e8f76e8b96e87a6e83c6e7ff6e7c16e7846e7476e70a6e6ce6e6916e6556e,
        0x6196e5de6e5a26e5676e52c6e4f16e4b66e47c6e4426e4086e3ce6e3946e35b6,
        0xe3226e2e96e2b06e2776e23f6e2066e1ce6e1966e15f6e1276e0f06e0b96e082,
        0x6e04b6e0156dfde6dfa86df726df3c6df076ded16de9c6de676de326ddfd6ddc,
        0x86dd946dd606dd2c6dcf86dcc46dc916dc5d6dc2a6dbf76dbc46db916db5f6db,
        0x2c6dafa6dac86da966da646da336da016d9d06d99f6d96e6d93d6d90c6d8dc6d,
        0x8ab6d87b6d84b6d81b6d7eb6d7bc6d78c6d75d6d72e6d6ff6d6d06d6a16d6736,
        0xd6446d6166d5e86d5ba6d58c6d55e6d5306d5036d4d66d4a86d47b6d44e6d422,
        0x6d3f56d3c86d39c6d3706d3446d3186d2ec6d2c06d2956d2696d23e6d2136d1e,
        0x76d1bd6d1926d1676d13c6d1126d0e86d0bd6d0936d0696d0406d0166cfec6cf,
        0xc36cf9a6cf706cf476cf1e6cef56cecd6cea46ce7c6ce536ce2b6ce036cddb6c,
        0xdb36cd8b6cd636cd3c6cd146cced6ccc66cc9f6cc786cc516cc2a6cc036cbdd6,
        0xcbb66cb906cb6a6cb436cb1d6caf86cad26caac6ca866ca616ca3c6ca166c9f1,
        0x6c9cc6c9a76c9826c95d6c9396c9146c8f06c8cb6c8a76c8836c85f6c83b6c81,
        0x76c7f46c7d06c7ac6c7896c7666c7426c71f6c6fc6c6d96c6b66c6946c6716c6,
        0x4e6c62c6c6096c5e76c5c56c5a36c5816c55f6c53d6c51b6c4fa6c4d86c4b76c,
        0x4966c4746c4536c4326c4116c3f06c3cf6c3af6c38e6c36d6c34d6c32d6c30c6,
        0xc2ec6c2cc6c2ac6c28c6c26c6c24d6c22d6c20d6c1ee6c1cf6c1af6c1906c171,
        0x6c1526c1336c1146c0f56c0d66c0b86c0996c07b6c05c6c03e6c0206c0026bfe,
        0x46bfc66bfa86bf8a6bf6c6bf4f6bf316bf146bef66bed96bebc6be9f6be826be,
        0x656be486be2b6be0e6bdf16bdd56bdb86bd9c6bd7f6bd636bd476bd2b6bd0f6b,
        0xcf36bcd76bcbb6bc9f6bc836bc686bc4c6bc316bc156bbfa6bbdf6bbc46bba96,
        0xbb8e6bb736bb586bb3d6bb226bb086baed6bad36bab86ba9e6ba846ba696ba4f,
        0x6ba356ba1b6ba016b9e86b9ce6b9b46b99a6b9816b9676b94e6b9356b91b6b90,
        0x26b8e96b8d06b8b76b89e6b8856b86c6b8546b83b6b8226b80a6b7f26b7d96b7,
        0xc16b7a96b7906b7786b7606b7486b7306b7196b7016b6e96b6d26b6ba6b6a26b,
        0x68b6b6746b65c6b6456b62e6b6176b6006b5e96b5d26b5bb6b5a46b58e6b5776,
        0xb5606b54a6b5336b51d6b5076b4f16b4da6b4c46b4ae6b4986b4826b46c6b457,
        0x6b4416b42b6b4156b4006b3ea6b3d56b3c06b3aa6b3956b3806b36b6b3566b34,
        0x16b32c6b3176b3026b2ed6b2d96b2c46b2b06b29b6b2876b2726b25e6b24a6b2,
        0x356b2216b20d6b1f96b1e56b1d16b1be6b1aa6b1966b1826b16f6b15b6b1486b,
        0x1346b1216b10e6b0fb6b0e76b0d46b0c16b0ae6b09b6b0886b0766b0636b0506,
        0xb03e6b02b6b0186b0066aff46afe16afcf6afbd6afab6af986af866af746af62,
        0x6af516af3f6af2d6af1b6af0a6aef86aee76aed56aec46aeb26aea16ae906ae7,
        0xf6ae6d6ae5c6ae4b6ae3a6ae296ae196ae086adf76ade66add66adc56adb56ad,
        0xa46ad946ad836ad736ad636ad536ad436ad336ad236ad136ad036acf36ace36a,
        0xcd36acc46acb46aca46ac956ac856ac766ac676ac576ac486ac396ac2a6ac1b6,
        0xac0c6abfd6abee6abdf6abd06abc26abb36aba46ab966ab876ab796ab6a6ab5c,
        0x6ab4e6ab3f6ab316ab236ab156ab076aaf96aaeb6aadd6aacf6aac26aab46aaa,
        0x66aa996aa8b6aa7e6aa706aa636aa566aa486aa3b6aa2e6aa216aa146aa076a9,
        0xfa6a9ed6a9e06a9d36a9c76a9ba6a9ad6a9a16a9946a9886a97b6a96f6a9636a,
        0x9576a94a6a93e6a9326a9266a91a6a90e6a9026a8f66a8eb6a8df6a8d36a8c86,
        0xa8bc6a8b16a8a56a89a6a88f6a8836a8786a86d6a8626a8576a84c6a8416a836,
        0x6a82b6a8206a8156a80b6a8006a7f56a7eb6a7e06a7d66a7cc6a7c16a7b76a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75d6a7536a74a6a7406a7366a7,
        0x2d6a7236a71a6a7116a7076a6fe6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b66a6ad6a6a56a69c6a6936a68b6a6826a67a6a6716a6696a6616a6596a6506,
        0xa6486a6406a6386a6306a6286a6206a6196a6116a6096a6026a5fa6a5f36a5eb,
        0x6a5e46a5dc6a5d56a5ce6a5c66a5bf6a5b86a5b16a5aa6a5a36a59c6a5966a58,
        0xf6a5886a5816a57b6a5746a56e6a5676a5616a55b6a5546a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51e6a5196a5136a50d6a5086a5026a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d86a4d36a4cf6a4ca6a4c56a4c06a4bb6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 197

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
        checkHeight grid (reachTick 137 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 197 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 197 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 197 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 197 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 197 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 197 :=
    (Slice.join 140735
        range430_0
        range430_1)

private theorem range530_0 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 137 197 139776 140471 :=
    scanned valid (by decide +kernel)

private theorem range530_1 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 137 197 140472 140799 :=
    scanned valid (by decide +kernel)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 137 197 :=
    (Slice.join 140471
        range530_0
        range530_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P197
