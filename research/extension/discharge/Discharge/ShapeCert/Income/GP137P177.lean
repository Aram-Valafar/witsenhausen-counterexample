import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P177

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000743fe743fa743f2743e7743d8743c7743b37439b7438174364743437432,
        0x0742fa742d1742a5742767424574211741db741a27416674128740e8740a5740,
        0x607401973fd073f8473f3773ee773e9673e4373dee73d9873d3f73ce573c8a73,
        0xc2d73bcf73b6f73b0e73aab73a48739e37397d73916738af73846737dc737717,
        0x37067369a7362d735bf73551734e273473734037339273321732b07323e731cc,
        0x7315a730e7730747300172f8e72f1a72ea772e3372dbf72d4b72cd772c6372be,
        0xf72b7b72b0772a9372a1f729ab72937728c37284f727dc72769726f572683726,
        0x107259d7252b724b872446723d572363722f27228172210721a072130720c072,
        0x05071fe171f7271f0471e9571e2771dba71d4c71cdf71c7271c0671b9a71b2f7,
        0x1ac371a58719ee719847191a718b071847717de717767170e716a67163f715d8,
        0x715727150b714a671440713db7137671312712ae7124b711e77118571122710c,
        0x07105e70ffd70f9c70f3b70edb70e7b70e1c70dbd70d5e70d0070ca270c4470b,
        0xe770b8a70b2d70ad170a7570a1a709be7096470909708af70855707fc707a370,
        0x74a706f27069a70642705eb705947053d704e7704917043b703e6703917033c7,
        0x02e87029470240701ed7019a70147700f5700a2700516ffff6ffae6ff5d6ff0d,
        0x6febc6fe6c6fe1d6fdcd6fd7e6fd306fce16fc936fc456fbf86fbaa6fb5d6fb1,
        0x16fac46fa786fa2c6f9e16f9956f94a6f9006f8b56f86b6f8216f7d86f78e6f7,
        0x456f6fc6f6b46f66b6f6236f5dc6f5946f54d6f5066f4bf6f4796f4326f3ec6f,
        0x3a76f3616f31c6f2d76f2926f24e6f2096f1c56f1826f13e6f0fb6f0b86f0756,
        0xf0326eff06efae6ef6c6ef2a6eee96eea86ee676ee266ede56eda56ed656ed25,
        0x6ece56eca66ec676ec286ebe96ebaa6eb6c6eb2e6eaf06eab26ea746ea376e9f,
        0xa6e9bd6e9806e9446e9076e8cb6e88f6e8546e8186e7dd6e7a26e7676e72c6e6,
        0xf16e6b76e67d6e6436e6096e5cf6e5966e55d6e5246e4eb6e4b26e47a6e4416e,
        0x4096e3d16e39a6e3626e32a6e2f36e2bc6e2856e24f6e2186e1e26e1ab6e1756,
        0xe13f6e10a6e0d46e09f6e06a6e0356e0006dfcb6df966df626df2e6defa6dec6,
        0x6de926de5f6de2b6ddf86ddc56dd926dd5f6dd2c6dcfa6dcc86dc956dc636dc3,
        0x26dc006dbce6db9d6db6c6db3a6db096dad96daa86da776da476da176d9e76d9,
        0xb76d9876d9576d9286d8f86d8c96d89a6d86b6d83c6d80d6d7df6d7b06d7826d,
        0x7546d7266d6f86d6ca6d69c6d66f6d6426d6146d5e76d5ba6d58d6d5616d5346,
        0xd5086d4db6d4af6d4836d4576d42b6d4006d3d46d3a96d37d6d3526d3276d2fc,
        0x6d2d16d2a66d27c6d2516d2276d1fd6d1d36d1a96d17f6d1556d12b6d1026d0d,
        0x96d0af6d0866d05d6d0346d00b6cfe36cfba6cf916cf696cf416cf196cef16ce,
        0xc96cea16ce796ce526ce2a6ce036cddb6cdb46cd8d6cd666cd3f6cd196ccf26c,
        0xccc6cca56cc7f6cc596cc326cc0d6cbe76cbc16cb9b6cb766cb506cb2b6cb056,
        0xcae06cabb6ca966ca716ca4d6ca286ca036c9df6c9ba6c9966c9726c94e6c92a,
        0x6c9066c8e26c8bf6c89b6c8776c8546c8316c80e6c7ea6c7c76c7a46c7826c75,
        0xf6c73c6c71a6c6f76c6d56c6b36c6906c66e6c64c6c62a6c6096c5e76c5c56c5,
        0xa46c5826c5616c5406c51e6c4fd6c4dc6c4bb6c49a6c47a6c4596c4386c4186c,
        0x3f76c3d76c3b76c3976c3776c3576c3376c3176c2f76c2d86c2b86c2996c2796,
        0xc25a6c23b6c21c6c1fd6c1de6c1bf6c1a06c1816c1626c1446c1256c1076c0e9,
        0x6c0ca6c0ac6c08e6c0706c0526c0346c0176bff96bfdb6bfbe6bfa06bf836bf6,
        0x66bf496bf2b6bf0e6bef16bed46beb86be9b6be7e6be626be456be296be0c6bd,
        0xf06bdd46bdb86bd9c6bd806bd646bd486bd2c6bd106bcf56bcd96bcbe6bca26b,
        0xc876bc6c6bc506bc356bc1a6bbff6bbe46bbca6bbaf6bb946bb7a6bb5f6bb456,
        0xbb2a6bb106baf66badb6bac16baa76ba8d6ba736ba5a6ba406ba266ba0c6b9f3,
        0x6b9d96b9c06b9a76b98d6b9746b95b6b9426b9296b9106b8f76b8de6b8c66b8a,
        0xd6b8946b87c6b8636b84b6b8336b81a6b8026b7ea6b7d26b7ba6b7a26b78a6b7,
        0x726b75b6b7436b72b6b7146b6fc6b6e56b6ce6b6b66b69f6b6886b6716b65a6b,
        0x6436b62c6b6156b5fe6b5e86b5d16b5ba6b5a46b58d6b5776b5616b54b6b5346,
        0xb51e6b5086b4f26b4dc6b4c66b4b06b49b6b4856b46f6b45a6b4446b42f6b419,
        0x6b4046b3ef6b3da6b3c46b3af6b39a6b3856b3706b35c6b3476b3326b31d6b30,
        0x96b2f46b2e06b2cb6b2b76b2a36b28e6b27a6b2666b2526b23e6b22a6b2166b2,
        0x026b1ef6b1db6b1c76b1b46b1a06b18d6b1796b1666b1536b13f6b12c6b1196b,
        0x1066b0f36b0e06b0cd6b0ba6b0a86b0956b0826b0706b05d6b04b6b0386b0266,
        0xb0136b0016afef6afdd6afcb6afb96afa76af956af836af716af5f6af4e6af3c,
        0x6af2a6af196af076aef66aee56aed36aec26aeb16aea06ae8f6ae7e6ae6d6ae5,
        0xc6ae4b6ae3a6ae296ae196ae086adf76ade76add66adc66adb66ada56ad956ad,
        0x856ad756ad656ad556ad456ad356ad256ad156ad056acf66ace66acd66acc76a,
        0xcb76aca86ac996ac896ac7a6ac6b6ac5c6ac4d6ac3d6ac2e6ac206ac116ac026,
        0xabf36abe46abd66abc76abb86abaa6ab9b6ab8d6ab7f6ab706ab626ab546ab46,
        0x6ab386ab2a6ab1c6ab0e6ab006aaf26aae46aad76aac96aabb6aaae6aaa06aa9,
        0x36aa856aa786aa6b6aa5e6aa506aa436aa366aa296aa1c6aa0f6aa026a9f66a9,
        0xe96a9dc6a9d06a9c36a9b66a9aa6a99d6a9916a9856a9786a96c6a9606a9546a,
        0x9486a93c6a9306a9246a9186a90c6a9006a8f56a8e96a8dd6a8d26a8c66a8bb6,
        0xa8b06a8a46a8996a88e6a8836a8776a86c6a8616a8566a84b6a8416a8366a82b,
        0x6a8206a8166a80b6a8006a7f66a7ec6a7e16a7d76a7cc6a7c26a7b86a7ae6a7a,
        0x46a79a6a7906a7866a77c6a7726a7686a75f6a7556a74b6a7426a7386a72f6a7,
        0x266a71c6a7136a70a6a7006a6f76a6ee6a6e56a6dc6a6d36a6ca6a6c26a6b96a,
        0x6b06a6a86a69f6a6966a68e6a6856a67d6a6756a66c6a6646a65c6a6546a64c6,
        0xa6446a63c6a6346a62c6a6246a61c6a6156a60d6a6056a5fe6a5f66a5ef6a5e8,
        0x6a5e06a5d96a5d26a5cb6a5c36a5bc6a5b56a5ae6a5a76a5a16a59a6a5936a58,
        0xc6a5866a57f6a5796a5726a56c6a5656a55f6a5596a5536a54c6a5466a5406a5,
        0x3a6a5346a52e6a5296a5236a51d6a5176a5126a50c6a5076a5016a4fc6a4f76a,
        0x4f16a4ec6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c46a4c06a4bb6a4b66,
        0xa4b26a4ad6a4a96a4a46a4a06a49c6a4986a4936a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4716a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4416a43e6a43b6a4386a4366a4336a4316a4,
        0x2f6a42c6a42a6a4286a4266a4236a4216a41f6a41e6a41c6a41a6a4186a4166a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x743ff743fc743f6743ec743e0743d0743bd743a77438e7437274353743327430,
        0xd742e5742bb7428e7425e7422b741f6741be741847414774108740c674082740,
        0x3c73ff473faa73f5d73f0f73ebf73e6c73e1873dc373d6b73d1273cb773c5b73,
        0xbfe73b9e73b3e73adc73a7973a15739b07394a738e27387a73811737a67373b7,
        0x36d073663735f67358873519734aa7343a733ca7335a732e9732777320573193,
        0x73121730ae7303b72fc772f5472ee072e6d72df972d8572d1172c9d72c2972bb,
        0x572b4072acc72a58729e472971728fd7288972816727a27272f726bc72649725,
        0xd672564724f17247f7240d7239c7232a722b972249721d872168720f87208872,
        0x01971fa971f3b71ecc71e5e71df071d8371d1671ca971c3c71bd071b6471af97,
        0x1a8e71a23719b97194f718e57187c71813717aa71742716da716727160b715a5,
        0x7153e714d8714737140d713a971344712e07127c71219711b671153710f17108,
        0xf7102e70fcc70f6c70f0b70eab70e4c70dec70d8d70d2f70cd170c7370c1570b,
        0xb870b5b70aff70aa370a47709ec7099170936708dc7088270829707cf7077670,
        0x71e706c67066e70616705bf7056870512704bc7046670410703bb70366703127,
        0x02be7026a70216701c3701707011e700cb70079700286ffd76ff866ff356fee4,
        0x6fe946fe456fdf56fda66fd576fd086fcba6fc6c6fc1e6fbd16fb846fb376fae,
        0xa6fa9e6fa526fa066f9bb6f9706f9256f8da6f8906f8466f7fc6f7b36f76a6f7,
        0x216f6d86f6906f6476f5ff6f5b86f5706f5296f4e26f49c6f4556f40f6f3c96f,
        0x3846f33f6f2f96f2b56f2706f22c6f1e76f1a36f1606f11c6f0d96f0966f0546,
        0xf0116efcf6ef8d6ef4b6ef096eec86ee876ee466ee066edc56ed856ed456ed05,
        0x6ecc66ec866ec476ec086ebc96eb8b6eb4d6eb0f6ead16ea936ea566ea186e9d,
        0xb6e99f6e9626e9266e8e96e8ad6e8716e8366e7fa6e7bf6e7846e7496e70f6e6,
        0xd46e69a6e6606e6266e5ec6e5b36e5796e5406e5076e4cf6e4966e45e6e4256e,
        0x3ed6e3b56e37e6e3466e30f6e2d86e2a16e26a6e2336e1fd6e1c66e1906e15a6,
        0xe1256e0ef6e0ba6e0846e04f6e01a6dfe56dfb16df7c6df486df146dee06deac,
        0x6de786de456de126ddde6ddab6dd786dd466dd136dce16dcaf6dc7c6dc4a6dc1,
        0x96dbe76dbb56db846db536db226daf16dac06da906da5f6da2f6d9ff6d9cf6d9,
        0x9f6d96f6d93f6d9106d8e06d8b16d8826d8536d8256d7f66d7c76d7996d76b6d,
        0x73d6d70f6d6e16d6b36d6866d6586d62b6d5fe6d5d16d5a46d5776d54a6d51e6,
        0xd4f16d4c56d4996d46d6d4416d4156d3ea6d3be6d3936d3686d33c6d3116d2e7,
        0x6d2bc6d2916d2676d23c6d2126d1e86d1be6d1946d16a6d1406d1176d0ed6d0c,
        0x46d09b6d0726d0496d0206cff76cfce6cfa66cf7d6cf556cf2d6cf056cedd6ce,
        0xb56ce8d6ce656ce3e6ce166cdef6cdc86cda16cd7a6cd536cd2c6cd056ccdf6c,
        0xcb86cc926cc6c6cc466cc1f6cbfa6cbd46cbae6cb886cb636cb3d6cb186caf36,
        0xcace6caa96ca846ca5f6ca3a6ca166c9f16c9cd6c9a86c9846c9606c93c6c918,
        0x6c8f46c8d06c8ad6c8896c8666c8426c81f6c7fc6c7d96c7b66c7936c7706c74,
        0xe6c72b6c7086c6e66c6c46c6a16c67f6c65d6c63b6c6196c5f86c5d66c5b46c5,
        0x936c5716c5506c52f6c50e6c4ed6c4cc6c4ab6c48a6c4696c4496c4286c4086c,
        0x3e76c3c76c3a76c3876c3676c3476c3276c3076c2e76c2c86c2a86c2896c26a6,
        0xc24a6c22b6c20c6c1ed6c1ce6c1af6c1906c1726c1536c1356c1166c0f86c0da,
        0x6c0bb6c09d6c07f6c0616c0436c0266c0086bfea6bfcd6bfaf6bf926bf746bf5,
        0x76bf3a6bf1d6bf006bee36bec66bea96be8d6be706be536be376be1a6bdfe6bd,
        0xe26bdc66bdaa6bd8e6bd726bd566bd3a6bd1e6bd026bce76bccb6bcb06bc956b,
        0xc796bc5e6bc436bc286bc0d6bbf26bbd76bbbc6bba26bb876bb6c6bb526bb376,
        0xbb1d6bb036bae96bace6bab46ba9a6ba806ba666ba4d6ba336ba196ba006b9e6,
        0x6b9cd6b9b36b99a6b9816b9686b94f6b9356b91d6b9046b8eb6b8d26b8b96b8a,
        0x16b8886b8706b8576b83f6b8276b80e6b7f66b7de6b7c66b7ae6b7966b77e6b7,
        0x676b74f6b7376b7206b7086b6f16b6d96b6c26b6ab6b6946b67c6b6656b64e6b,
        0x6376b6216b60a6b5f36b5dc6b5c66b5af6b5996b5826b56c6b5566b53f6b5296,
        0xb5136b4fd6b4e76b4d16b4bb6b4a66b4906b47a6b4656b44f6b4396b4246b40f,
        0x6b3f96b3e46b3cf6b3ba6b3a56b3906b37b6b3666b3516b33c6b3286b3136b2f,
        0xf6b2ea6b2d66b2c16b2ad6b2996b2846b2706b25c6b2486b2346b2206b20c6b1,
        0xf96b1e56b1d16b1be6b1aa6b1966b1836b1706b15c6b1496b1366b1236b1106b,
        0x0fc6b0ea6b0d76b0c46b0b16b09e6b08b6b0796b0666b0546b0416b02f6b01d6,
        0xb00a6aff86afe66afd46afc26afb06af9e6af8c6af7a6af686af566af456af33,
        0x6af226af106aeff6aeed6aedc6aecb6aeb96aea86ae976ae866ae756ae646ae5,
        0x36ae436ae326ae216ae106ae006adef6addf6adce6adbe6adae6ad9d6ad8d6ad,
        0x7d6ad6d6ad5d6ad4d6ad3d6ad2d6ad1d6ad0d6acfe6acee6acde6accf6acbf6a,
        0xcb06aca06ac916ac826ac726ac636ac546ac456ac366ac276ac186ac096abfa6,
        0xabec6abdd6abce6abc06abb16aba36ab946ab866ab786ab696ab5b6ab4d6ab3f,
        0x6ab316ab236ab156ab076aaf96aaeb6aadd6aad06aac26aab56aaa76aa9a6aa8,
        0xc6aa7f6aa716aa646aa576aa4a6aa3d6aa306aa236aa166aa096a9fc6a9ef6a9,
        0xe36a9d66a9c96a9bd6a9b06a9a46a9976a98b6a97f6a9726a9666a95a6a94e6a,
        0x9426a9366a92a6a91e6a9126a9066a8fb6a8ef6a8e36a8d86a8cc6a8c16a8b56,
        0xa8aa6a89f6a8936a8886a87d6a8726a8676a85c6a8516a8466a83b6a8306a826,
        0x6a81b6a8106a8066a7fb6a7f16a7e66a7dc6a7d26a7c76a7bd6a7b36a7a96a79,
        0xf6a7956a78b6a7816a7776a76d6a7646a75a6a7506a7476a73d6a7346a72a6a7,
        0x216a7186a70e6a7056a6fc6a6f36a6ea6a6e16a6d86a6cf6a6c66a6bd6a6b56a,
        0x6ac6a6a36a69b6a6926a68a6a6816a6796a6716a6686a6606a6586a6506a6486,
        0xa6406a6386a6306a6286a6206a6196a6116a6096a6026a5fa6a5f36a5eb6a5e4,
        0x6a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a5906a58,
        0x96a5826a57c6a5756a56f6a5696a5626a55c6a5566a54f6a5496a5436a53d6a5,
        0x376a5316a52c6a5266a5206a51a6a5156a50f6a50a6a5046a4ff6a4f96a4f46a,
        0x4ef6a4ea6a4e46a4df6a4da6a4d56a4d06a4cc6a4c76a4c26a4bd6a4b96a4b46,
        0xa4b06a4ab6a4a76a4a26a49e6a49a6a4966a4916a48d6a4896a4856a4816a47e,
        0x6a47a6a4766a4726a46f6a46b6a4686a4646a4616a45d6a45a6a4576a4546a45,
        0x16a44e6a44b6a4486a4456a4426a43f6a43c6a43a6a4376a4356a4326a4306a4,
        0x2d6a42b6a4296a4276a4256a4226a4206a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a4096a4086a4076a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 177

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
        checkHeight grid (reachTick 137 177) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 177 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 177 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 177 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 177 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P177
