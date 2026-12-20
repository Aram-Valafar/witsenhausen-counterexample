import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P175

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073bff73bfa73bf373bea73bdd73bce73bbc73ba873b9173b7773b5a73b3,
        0xb73b1a73af573acf73aa673a7a73a4c73a1c739ea739b57397e739457390a738,
        0xcc7388d7384c73809737c47377d73734736ea7369e7365073601735b07355e73,
        0x50a734b57345f73407733ae73354732f97329d7323f731e17318273121730c07,
        0x305e72ffb72f9772f3372ece72e6872e0272d9b72d3372ccb72c6372bfa72b90,
        0x72b2672abc72a52729e77297c72910728a472839727cc72760726f4726877261,
        0xb725ae72541724d472467723fa7238d72320722b372246721da7216d72100720,
        0x937202771fbb71f4e71ee271e7671e0b71d9f71d3371cc871c5d71bf271b8871,
        0xb1d71ab371a49719df719767190c718a37183b717d27176a717027169a716337,
        0x15cc71565714ff7149871432713cd71367713027129e71239711d5711727110e,
        0x710ab7104870fe670f8370f2270ec070e5f70dfe70d9d70d3d70cdd70c7e70c1,
        0xe70bc070b6170b0370aa570a47709ea7098d70930708d4708787081c707c1707,
        0x667070b706b170657705fd705a47054b704f27049a70442703ea703937033b70,
        0x2e57028e70238701e27018d70137700e27008e700396ffe56ff926ff3e6feeb6,
        0xfe986fe466fdf46fda26fd506fcff6fcae6fc5d6fc0d6fbbd6fb6d6fb1d6face,
        0x6fa7f6fa316f9e26f9946f9466f8f96f8ab6f85e6f8126f7c56f7796f72d6f6e,
        0x26f6966f64b6f6006f5b66f56c6f5226f4d86f48e6f4456f3fc6f3b36f36b6f3,
        0x236f2db6f2936f24c6f2046f1be6f1776f1306f0ea6f0a46f05f6f0196efd46e,
        0xf8f6ef4a6ef066eec16ee7d6ee396edf66edb36ed6f6ed2d6ecea6eca76ec656,
        0xec236ebe26eba06eb5f6eb1e6eadd6ea9c6ea5c6ea1b6e9db6e99c6e95c6e91d,
        0x6e8de6e89f6e8606e8216e7e36e7a56e7676e7296e6ec6e6af6e6716e6356e5f,
        0x86e5bb6e57f6e5436e5076e4cb6e4906e4546e4196e3de6e3a46e3696e32f6e2,
        0xf46e2ba6e2816e2476e20d6e1d46e19b6e1626e1296e0f16e0b96e0806e0486e,
        0x0116dfd96dfa16df6a6df336defc6dec56de8e6de586de226ddec6ddb66dd806,
        0xdd4a6dd156dcdf6dcaa6dc756dc416dc0c6dbd76dba36db6f6db3b6db076dad3,
        0x6daa06da6c6da396da066d9d36d9a06d96e6d93b6d9096d8d76d8a56d8736d84,
        0x16d8106d7de6d7ad6d77c6d74b6d71a6d6e96d6b96d6886d6586d6286d5f86d5,
        0xc86d5996d5696d53a6d50a6d4db6d4ac6d47d6d44f6d4206d3f26d3c36d3956d,
        0x3676d3396d30b6d2de6d2b06d2836d2556d2286d1fb6d1ce6d1a26d1756d1486,
        0xd11c6d0f06d0c46d0986d06c6d0406d0146cfe96cfbe6cf926cf676cf3c6cf11,
        0x6cee66cebc6ce916ce676ce3d6ce126cde86cdbe6cd956cd6b6cd416cd186cce,
        0xe6ccc56cc9c6cc736cc4a6cc216cbf96cbd06cba86cb7f6cb576cb2f6cb076ca,
        0xdf6cab76ca8f6ca686ca406ca196c9f26c9cb6c9a46c97d6c9566c92f6c9096c,
        0x8e26c8bc6c8956c86f6c8496c8236c7fd6c7d76c7b26c78c6c7676c7416c71c6,
        0xc6f76c6d26c6ad6c6886c6636c63f6c61a6c5f56c5d16c5ad6c5896c5656c541,
        0x6c51d6c4f96c4d56c4b26c48e6c46b6c4476c4246c4016c3de6c3bb6c3986c37,
        0x56c3536c3306c30e6c2eb6c2c96c2a76c2856c2636c2416c21f6c1fd6c1db6c1,
        0xba6c1986c1776c1566c1346c1136c0f26c0d16c0b06c0906c06f6c04e6c02e6c,
        0x00d6bfed6bfcd6bfac6bf8c6bf6c6bf4c6bf2d6bf0d6beed6bece6beae6be8f6,
        0xbe6f6be506be316be126bdf36bdd46bdb56bd966bd786bd596bd3a6bd1c6bcfe,
        0x6bcdf6bcc16bca36bc856bc676bc496bc2b6bc0e6bbf06bbd26bbb56bb976bb7,
        0xa6bb5d6bb406bb236bb056bae96bacc6baaf6ba926ba766ba596ba3c6ba206ba,
        0x046b9e76b9cb6b9af6b9936b9776b95b6b93f6b9246b9086b8ec6b8d16b8b56b,
        0x89a6b87f6b8636b8486b82d6b8126b7f76b7dc6b7c26b7a76b78c6b7726b7576,
        0xb73d6b7226b7086b6ee6b6d36b6b96b69f6b6856b66c6b6526b6386b61e6b605,
        0x6b5eb6b5d26b5b86b59f6b5866b56c6b5536b53a6b5216b5086b4f06b4d76b4b,
        0xe6b4a56b48d6b4746b45c6b4436b42b6b4136b3fb6b3e36b3ca6b3b26b39b6b3,
        0x836b36b6b3536b33b6b3246b30c6b2f56b2dd6b2c66b2af6b2986b2816b2696b,
        0x2526b23b6b2256b20e6b1f76b1e06b1ca6b1b36b19d6b1866b1706b1596b1436,
        0xb12d6b1176b1016b0eb6b0d56b0bf6b0a96b0936b07e6b0686b0526b03d6b027,
        0x6b0126affd6afe76afd26afbd6afa86af936af7e6af696af546af406af2b6af1,
        0x66af026aeed6aed96aec46aeb06ae9b6ae876ae736ae5f6ae4b6ae376ae236ae,
        0x0f6adfb6ade76add46adc06adac6ad996ad856ad726ad5f6ad4b6ad386ad256a,
        0xd126acff6acec6acd96acc66acb36aca06ac8e6ac7b6ac686ac566ac436ac316,
        0xac1e6ac0c6abfa6abe86abd66abc36abb16ab9f6ab8e6ab7c6ab6a6ab586ab46,
        0x6ab356ab236ab126ab006aaef6aadd6aacc6aabb6aaaa6aa996aa876aa766aa6,
        0x56aa556aa446aa336aa226aa116aa016a9f06a9e06a9cf6a9bf6a9ae6a99e6a9,
        0x8e6a97e6a96e6a95e6a94e6a93e6a92e6a91e6a90e6a8fe6a8ee6a8df6a8cf6a,
        0x8c06a8b06a8a16a8916a8826a8736a8646a8546a8456a8366a8276a8186a8096,
        0xa7fb6a7ec6a7dd6a7ce6a7c06a7b16a7a36a7946a7866a7786a7696a75b6a74d,
        0x6a73f6a7316a7236a7156a7076a6f96a6eb6a6dd6a6d06a6c26a6b46a6a76a69,
        0x96a68c6a67e6a6716a6646a6576a6496a63c6a62f6a6226a6156a6086a5fb6a5,
        0xef6a5e26a5d56a5c96a5bc6a5af6a5a36a5976a58a6a57e6a5726a5656a5596a,
        0x54d6a5416a5356a5296a51d6a5116a5056a4fa6a4ee6a4e26a4d76a4cb6a4c06,
        0xa4b46a4a96a49e6a4926a4876a47c6a4716a4666a45b6a4506a4456a43a6a42f,
        0x6a4246a41a6a40f6a4046a3fa6a3ef6a3e56a3db6a3d06a3c66a3bc6a3b26a3a,
        0x76a39d6a3936a3896a3806a3766a36c6a3626a3586a34f6a3456a33c6a3326a3,
        0x296a31f6a3166a30d6a3046a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a2bc6a,
        0x2b36a2aa6a2a26a2996a2906a2886a2806a2776a26f6a2676a25e6a2566a24e6,
        0xa2466a23e6a2366a22e6a2266a21f6a2176a20f6a2076a2006a1f86a1f16a1e9,
        0x6a1e26a1db6a1d46a1cc6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a1956a18,
        0xe6a1876a1816a17a6a1746a16d6a1676a1606a15a6a1546a14e6a1486a1426a1,
        0x3c6a1366a1306a12a6a1246a11e6a1196a1136a10d6a1086a1026a0fd6a0f86a,
        0x0f26a0ed6a0e86a0e36a0de6a0d96a0d46a0cf6a0ca6a0c56a0c06a0bc6a0b76,
        0xa0b36a0ae6a0aa6a0a56a0a16a09c6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0446a0416a03e6a03b6a0396a0366a0346a0316a0,
        0x2f6a02c6a02a6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0136a0126a0106a00f6a00e6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73bff73bfd73bf773bef73be373bd673bc573bb273b9c73b8473b6873b4b73b2,
        0xa73b0773ae273aba73a9073a6373a3473a03739cf739997396173927738eb738,
        0xad7386d7382a737e6737a0737587370f736c47367773629735d9735877353473,
        0x4e07348a73433733db7338173327732cb7326e73210731b173151730f17308f7,
        0x302c72fc972f6572f0072e9b72e3572dce72d6772cff72c9772c2e72bc572b5b,
        0x72af172a8772a1c729b172946728da7286e72802727967272a726bd72651725e,
        0x4725777250a7249d72430723c372357722ea7227d72210721a372136720ca720,
        0x5d71ff171f8471f1871eac71e4071dd571d6971cfe71c9371c2871bbd71b5271,
        0xae871a7e71a14719aa71941718d87186f718067179e71736716ce71667715ff7,
        0x159871532714cb71465714007139a71335712d07126b71207711a371140710dc,
        0x710797101770fb470f5270ef170e8f70e2e70dce70d6d70d0d70cad70c4e70be,
        0xf70b9070b3270ad470a7670a18709bb7095e70902708a67084a707ef70793707,
        0x39706de706847062a705d1705777051f704c67046e70416703be703677031070,
        0x2b9702637020d701b7701627010d700b8700637000f6ffbb6ff686ff156fec26,
        0xfe6f6fe1d6fdcb6fd796fd286fcd66fc866fc356fbe56fb956fb456faf66faa7,
        0x6fa586fa096f9bb6f96d6f91f6f8d26f8856f8386f7eb6f79f6f7536f7076f6b,
        0xc6f6716f6266f5db6f5916f5466f4fd6f4b36f46a6f4216f3d86f38f6f3476f2,
        0xff6f2b76f26f6f2286f1e16f19a6f1546f10d6f0c76f0816f03c6eff66efb16e,
        0xf6c6ef286eee36ee9f6ee5b6ee186edd46ed916ed4e6ed0b6ecc96ec866ec446,
        0xec026ebc16eb7f6eb3e6eafd6eabc6ea7c6ea3b6e9fb6e9bb6e97c6e93c6e8fd,
        0x6e8be6e87f6e8416e8026e7c46e7866e7486e70b6e6cd6e6906e6536e6166e5d,
        0xa6e59d6e5616e5256e4e96e4ad6e4726e4376e3fc6e3c16e3866e34c6e3116e2,
        0xd76e29d6e2646e22a6e1f16e1b86e17f6e1466e10d6e0d56e09c6e0646e02c6d,
        0xff56dfbd6df866df4e6df176dee06deaa6de736de3d6de076ddd16dd9b6dd656,
        0xdd2f6dcfa6dcc56dc906dc5b6dc266dbf26dbbd6db896db556db216daed6daba,
        0x6da866da536da206d9ed6d9ba6d9876d9556d9226d8f06d8be6d88c6d85a6d82,
        0x96d7f76d7c66d7946d7636d7336d7026d6d16d6a16d6706d6406d6106d5e06d5,
        0xb06d5816d5516d5226d4f36d4c46d4956d4666d4376d4096d3da6d3ac6d37e6d,
        0x3506d3226d2f46d2c76d2996d26c6d23f6d2126d1e56d1b86d18b6d15f6d1326,
        0xd1066d0da6d0ae6d0826d0566d02a6cfff6cfd36cfa86cf7d6cf526cf276cefc,
        0x6ced16cea76ce7c6ce526ce276cdfd6cdd36cda96cd806cd566cd2c6cd036ccd,
        0xa6ccb16cc876cc5f6cc366cc0d6cbe46cbbc6cb936cb6b6cb436cb1b6caf36ca,
        0xcb6caa36ca7c6ca546ca2d6ca056c9de6c9b76c9906c9696c9436c91c6c8f56c,
        0x8cf6c8a96c8826c85c6c8366c8106c7ea6c7c56c79f6c7796c7546c72f6c7096,
        0xc6e46c6bf6c69a6c6766c6516c62c6c6086c5e36c5bf6c59b6c5776c5536c52f,
        0x6c50b6c4e76c4c36c4a06c47c6c4596c4366c4126c3ef6c3cc6c3aa6c3876c36,
        0x46c3416c31f6c2fc6c2da6c2b86c2966c2746c2526c2306c20e6c1ec6c1cb6c1,
        0xa96c1886c1666c1456c1246c1036c0e26c0c16c0a06c07f6c05f6c03e6c01d6b,
        0xffd6bfdd6bfbd6bf9c6bf7c6bf5c6bf3d6bf1d6befd6bedd6bebe6be9e6be7f6,
        0xbe606be406be216be026bde36bdc46bda66bd876bd686bd4a6bd2b6bd0d6bcee,
        0x6bcd06bcb26bc946bc766bc586bc3a6bc1c6bbff6bbe16bbc46bba66bb896bb6,
        0xb6bb4e6bb316bb146baf76bada6babd6baa16ba846ba676ba4b6ba2e6ba126b9,
        0xf66b9d96b9bd6b9a16b9856b9696b94d6b9316b9166b8fa6b8df6b8c36b8a86b,
        0x88c6b8716b8566b83b6b8206b8056b7ea6b7cf6b7b46b7996b77f6b7646b74a6,
        0xb72f6b7156b6fb6b6e16b6c66b6ac6b6926b6786b65f6b6456b62b6b6116b5f8,
        0x6b5de6b5c56b5ac6b5926b5796b5606b5476b52e6b5156b4fc6b4e36b4ca6b4b,
        0x26b4996b4806b4686b4506b4376b41f6b4076b3ef6b3d66b3be6b3a66b38f6b3,
        0x776b35f6b3476b3306b3186b3016b2e96b2d26b2bb6b2a36b28c6b2756b25e6b,
        0x2476b2306b2196b2026b1ec6b1d56b1be6b1a86b1916b17b6b1656b14e6b1386,
        0xb1226b10c6b0f66b0e06b0ca6b0b46b09e6b0896b0736b05d6b0486b0326b01d,
        0x6b0076aff26afdd6afc86afb36af9e6af896af746af5f6af4a6af356af206af0,
        0xc6aef76aee36aece6aeba6aea66ae916ae7d6ae696ae556ae416ae2d6ae196ae,
        0x056adf16adde6adca6adb66ada36ad8f6ad7c6ad686ad556ad426ad2f6ad1b6a,
        0xd086acf56ace26accf6acbd6acaa6ac976ac846ac726ac5f6ac4d6ac3a6ac286,
        0xac156ac036abf16abdf6abcc6abba6aba86ab966ab856ab736ab616ab4f6ab3e,
        0x6ab2c6ab1a6ab096aaf76aae66aad56aac36aab26aaa16aa906aa7f6aa6e6aa5,
        0xd6aa4c6aa3b6aa2b6aa1a6aa096a9f96a9e86a9d76a9c76a9b76a9a66a9966a9,
        0x866a9766a9666a9566a9466a9366a9266a9166a9066a8f66a8e76a8d76a8c76a,
        0x8b86a8a96a8996a88a6a87a6a86b6a85c6a84d6a83e6a82f6a8206a8116a8026,
        0xa7f36a7e56a7d66a7c76a7b96a7aa6a79c6a78d6a77f6a7706a7626a7546a746,
        0x6a7386a72a6a71c6a70e6a7006a6f26a6e46a6d66a6c96a6bb6a6ae6a6a06a69,
        0x36a6856a6786a66a6a65d6a6506a6436a6366a6296a61c6a60f6a6026a5f56a5,
        0xe86a5dc6a5cf6a5c26a5b66a5a96a59d6a5906a5846a5786a56b6a55f6a5536a,
        0x5476a53b6a52f6a5236a5176a50b6a5006a4f46a4e86a4dd6a4d16a4c56a4ba6,
        0xa4af6a4a36a4986a48d6a4816a4766a46b6a4606a4556a44a6a43f6a4356a42a,
        0x6a41f6a4146a40a6a3ff6a3f56a3ea6a3e06a3d56a3cb6a3c16a3b76a3ad6a3a,
        0x26a3986a38e6a3846a37b6a3716a3676a35d6a3546a34a6a3406a3376a32d6a3,
        0x246a31b6a3116a3086a2ff6a2f66a2ed6a2e46a2db6a2d26a2c96a2c06a2b76a,
        0x2af6a2a66a29d6a2956a28c6a2846a27b6a2736a26b6a2626a25a6a2526a24a6,
        0xa2426a23a6a2326a22a6a2226a21b6a2136a20b6a2046a1fc6a1f56a1ed6a1e6,
        0x6a1de6a1d76a1d06a1c96a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a1916a18,
        0xb6a1846a17d6a1776a1706a16a6a1646a15d6a1576a1516a14b6a1456a13f6a1,
        0x396a1336a12d6a1276a1216a11b6a1166a1106a10b6a1056a1006a0fa6a0f56a,
        0x0f06a0eb6a0e56a0e06a0db6a0d66a0d16a0cc6a0c86a0c36a0be6a0b96a0b56,
        0xa0b06a0ac6a0a76a0a36a09f6a09a6a0966a0926a08e6a08a6a0866a0826a07e,
        0x6a07a6a0766a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a0546a05,
        0x16a04e6a04b6a0486a0456a0426a03f6a03d6a03a6a0376a0356a0326a0306a0,
        0x2e6a02b6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0176a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0086a0076a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 175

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
        checkHeight grid (reachTick 136 175) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 175 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 175 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 175 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 175 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P175
