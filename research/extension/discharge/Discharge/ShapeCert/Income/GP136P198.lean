import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797eb797ae79748796bb7960a7953a794477933a79212790d478f8178e2,
        0x078cb078b33789ac7881e7868b784f47835b781bf7802377e8977cf077b58779,
        0xc377832776a47751a77394772127709576f1d76da976c3b76ad07696b7680b76,
        0x6af7655976406762b9761707602c75eec75db175c7a75b4775a18758ee757c77,
        0x56a5755867546c7535475241751317502474f1b74e1674d1474c1474b1874a1f,
        0x749297483674746746597456e74486743a1742be741de741017402573f4d73e7,
        0x673da273cd073c0073b3373a677399e738d7738117374e7368d735cd7350f734,
        0x547339a732e17322b73176730c37301172f6172eb372e0672d5b72cb172c0972,
        0xb6272abc72a1872976728d57283572796726f97265d725c27252872490723f97,
        0x2363722ce7223b721a8721177208671ff771f6971edc71e5071dc571d3b71cb2,
        0x71c2a71ba371b1d71a9771a13719907190d7188c7180b7178b7170c7168e7161,
        0x171595715197149e71424713ab71332712bb71244711ce71158710e37106f70f,
        0xfc70f8970f1770ea670e3670dc670d5770ce870c7a70c0d70ba070b3470ac970,
        0xa5e709f47098a70921708b970851707ea707837071d706b870653705ee7058a7,
        0x0527704c470462704007039f7033e702de7027e7021f701c07016270104700a7,
        0x7004a6ffee6ff926ff366fedb6fe816fe276fdcd6fd746fd1b6fcc26fc6b6fc1,
        0x36fbbc6fb656fb0f6fab96fa646fa0f6f9ba6f9666f9126f8be6f86b6f8186f7,
        0xc66f7746f7226f6d16f6806f6306f5e06f5906f5406f4f16f4a36f4546f4066f,
        0x3b86f36b6f31e6f2d16f2856f2396f1ed6f1a26f1566f10c6f0c16f0776f02d6,
        0xefe46ef9a6ef516ef096eec06ee786ee316ede96eda26ed5b6ed156ecce6ec88,
        0x6ec426ebfd6ebb86eb736eb2e6eaea6eaa66ea626ea1e6e9db6e9986e9556e91,
        0x36e8d06e88e6e84c6e80b6e7ca6e7896e7486e7076e6c76e6876e6476e6076e5,
        0xc86e5896e54a6e50b6e4cd6e48f6e4516e4136e3d56e3986e35b6e31e6e2e26e,
        0x2a56e2696e22d6e1f16e1b66e17a6e13f6e1046e0ca6e08f6e0556e01b6dfe16,
        0xdfa76df6e6df346defb6dec26de896de516de196dde16dda96dd716dd396dd02,
        0x6dccb6dc946dc5d6dc266dbf06dbba6db836db4e6db186dae26daad6da786da4,
        0x36da0e6d9d96d9a56d9706d93c6d9086d8d46d8a16d86d6d83a6d8076d7d46d7,
        0xa16d76e6d73c6d70a6d6d76d6a56d6746d6426d6106d5df6d5ae6d57d6d54c6d,
        0x51b6d4ea6d4ba6d48a6d4596d4296d3fa6d3ca6d39a6d36b6d33c6d30d6d2de6,
        0xd2af6d2806d2526d2236d1f56d1c76d1996d16b6d13d6d1106d0e26d0b56d088,
        0x6d05b6d02e6d0016cfd56cfa86cf7c6cf506cf246cef86cecc6cea06ce756ce4,
        0x96ce1e6cdf36cdc86cd9d6cd726cd486cd1d6ccf36ccc86cc9e6cc746cc4a6cc,
        0x216cbf76cbcd6cba46cb7b6cb516cb286caff6cad76caae6ca856ca5d6ca356c,
        0xa0c6c9e46c9bc6c9946c96d6c9456c91d6c8f66c8cf6c8a76c8806c8596c8326,
        0xc80c6c7e56c7be6c7986c7726c74c6c7256c6ff6c6da6c6b46c68e6c6686c643,
        0x6c61e6c5f86c5d36c5ae6c5896c5646c5406c51b6c4f76c4d26c4ae6c48a6c46,
        0x56c4416c41e6c3fa6c3d66c3b26c38f6c36b6c3486c3256c3026c2df6c2bc6c2,
        0x996c2766c2546c2316c20f6c1ec6c1ca6c1a86c1866c1646c1426c1206c0fe6c,
        0x0dd6c0bb6c09a6c0786c0576c0366c0156bff46bfd36bfb26bf926bf716bf516,
        0xbf306bf106bef06becf6beaf6be8f6be6f6be506be306be106bdf16bdd16bdb2,
        0x6bd936bd736bd546bd356bd166bcf76bcd96bcba6bc9b6bc7d6bc5e6bc406bc2,
        0x26bc036bbe56bbc76bba96bb8b6bb6e6bb506bb326bb156baf76bada6babd6ba,
        0x9f6ba826ba656ba486ba2b6ba0e6b9f26b9d56b9b86b99c6b97f6b9636b9476b,
        0x92b6b90e6b8f26b8d66b8bb6b89f6b8836b8676b84c6b8306b8156b7f96b7de6,
        0xb7c36b7a86b78d6b7726b7576b73c6b7216b7066b6ec6b6d16b6b76b69c6b682,
        0x6b6686b64e6b6336b6196b5ff6b5e66b5cc6b5b26b5986b57f6b5656b54c6b53,
        0x26b5196b5006b4e66b4cd6b4b46b49b6b4826b46a6b4516b4386b41f6b4076b3,
        0xee6b3d66b3be6b3a56b38d6b3756b35d6b3456b32d6b3156b2fd6b2e56b2ce6b,
        0x2b66b29f6b2876b2706b2586b2416b22a6b2136b1fc6b1e56b1ce6b1b76b1a06,
        0xb1896b1726b15c6b1456b12f6b1186b1026b0ec6b0d56b0bf6b0a96b0936b07d,
        0x6b0676b0516b03c6b0266b0106affb6afe56afd06afba6afa56af906af7a6af6,
        0x56af506af3b6af266af116aefc6aee76aed36aebe6aea96ae956ae806ae6c6ae,
        0x586ae436ae2f6ae1b6ae076adf36addf6adcb6adb76ada36ad906ad7c6ad686a,
        0xd556ad416ad2e6ad1a6ad076acf46ace16accd6acba6aca76ac946ac816ac6f6,
        0xac5c6ac496ac366ac246ac116abff6abec6abda6abc86abb56aba36ab916ab7f,
        0x6ab6d6ab5b6ab496ab376ab256ab146ab026aaf06aadf6aacd6aabc6aaaa6aa9,
        0x96aa886aa766aa656aa546aa436aa326aa216aa106aa006a9ef6a9de6a9cd6a9,
        0xbd6a9ac6a99c6a98b6a97b6a96b6a95a6a94a6a93a6a92a6a91a6a90a6a8fa6a,
        0x8ea6a8da6a8cb6a8bb6a8ab6a89c6a88c6a87d6a86d6a85e6a84f6a83f6a8306,
        0xa8216a8126a8036a7f46a7e56a7d66a7c76a7b96a7aa6a79b6a78d6a77e6a770,
        0x6a7616a7536a7456a7366a7286a71a6a70c6a6fe6a6f06a6e26a6d46a6c66a6b,
        0x96a6ab6a69d6a6906a6826a6756a6676a65a6a64c6a63f6a6326a6256a6186a6,
        0x0b6a5fe6a5f16a5e46a5d76a5ca6a5bd6a5b16a5a46a5986a58b6a57f6a5726a,
        0x5666a5596a54d6a5416a5356a5296a51d6a5116a5056a4f96a4ed6a4e16a4d66,
        0xa4ca6a4be6a4b36a4a76a49c6a4916a4856a47a6a46f6a4646a4596a44d6a442,
        0x6a4386a42d6a4226a4176a40c6a4026a3f76a3ec6a3e26a3d76a3cd6a3c36a3b,
        0x86a3ae6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3546a34a6a3416a3,
        0x376a32e6a3246a31b6a3116a3086a2ff6a2f56a2ec6a2e36a2da6a2d16a2c86a,
        0x2bf6a2b66a2ad6a2a56a29c6a2936a28b6a2826a27a6a2716a2696a2616a2586,
        0xa2506a2486a2406a2386a2306a2286a2206a2186a2116a2096a2016a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d46a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1876a1816a17a6a1746a16d6a1676a1606a15a6a1546a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10c6a1076a1016a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dc6a0d76a0d26a0cd6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ac6a0a86a0a46a09f6a09b6a0976a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f6797cc7977b7970179662795a2794c0793bf792a5791727902978ecf78d6,
        0x678bef78a6d788e378752785bd784257828a780ee77f5477dba77c2277a8b778,
        0xf977769775dd77455772d17715276fd776e6176cf076b8476a1c768b97675b76,
        0x602764ae7635e76213760cc75f8b75e4d75d1475bdf75aae7598275859757357,
        0x5614754f8753df752ca751b8750aa74f9f74e9874d9474c9374b9574a9b749a3,
        0x748af747bd746cf745e3744f9744137432f7424d7416f7409273fb873ee173e0,
        0xb73d3873c6873b9973acc73a027393a73874737af736ed7362c7356e734b1733,
        0xf67333d73286731d07311c7306972fb972f0a72e5c72db072d0572c5d72bb572,
        0xb0f72a6a729c77292572884727e572747726aa7260f72575724dc72444723ae7,
        0x231872284721f17215f720ce7203f71fb071f2271e9671e0a71d8071cf671c6e,
        0x71be671b6071ada71a55719d17194e718cc7184b717cb7174c716cd7164f715d,
        0x371557714db71461713e77136e712f67127f71208711937111d710a97103570f,
        0xc270f5070edf70e6e70dfe70d8e70d1f70cb170c4370bd670b6a70afe70a9370,
        0xa29709bf70956708ed708857081d707b770750706ea7068570620705bc705597,
        0x04f67049370431703cf7036e7030e702ae7024f701f07019170133700d570078,
        0x7001c6ffc06ff646ff096feae6fe546fdfa6fda06fd476fcef6fc966fc3f6fbe,
        0x76fb906fb3a6fae46fa8e6fa396f9e46f9906f93c6f8e86f8956f8426f7ef6f7,
        0x9d6f74b6f6fa6f6a96f6586f6086f5b86f5686f5196f4ca6f47b6f42d6f3df6f,
        0x3926f3446f2f76f2ab6f25f6f2136f1c76f17c6f1316f0e66f09c6f0526f0086,
        0xefbf6ef766ef2d6eee56ee9c6ee546ee0d6edc66ed7f6ed386ecf16ecab6ec65,
        0x6ec206ebda6eb956eb506eb0c6eac86ea846ea406e9fd6e9b96e9766e9346e8f,
        0x16e8af6e86d6e82c6e7ea6e7a96e7686e7276e6e76e6a76e6676e6276e5e86e5,
        0xa86e5696e52b6e4ec6e4ae6e4706e4326e3f46e3b76e37a6e33d6e3006e2c36e,
        0x2876e24b6e20f6e1d36e1986e15d6e1226e0e76e0ac6e0726e0386dffe6dfc46,
        0xdf8a6df516df186dedf6dea66de6d6de356ddfd6ddc56dd8d6dd556dd1e6dce6,
        0x6dcaf6dc786dc426dc0b6dbd56db9e6db686db336dafd6dac86da926da5d6da2,
        0x86d9f46d9bf6d98b6d9566d9226d8ee6d8bb6d8876d8546d8206d7ed6d7ba6d7,
        0x886d7556d7236d6f06d6be6d68c6d65b6d6296d5f86d5c66d5956d5646d5336d,
        0x5036d4d26d4a26d4726d4416d4126d3e26d3b26d3836d3536d3246d2f56d2c66,
        0xd2976d2696d23a6d20c6d1de6d1b06d1826d1546d1276d0f96d0cc6d09f6d071,
        0x6d0456d0186cfeb6cfbf6cf926cf666cf3a6cf0e6cee26ceb66ce8b6ce5f6ce3,
        0x46ce086cddd6cdb26cd886cd5d6cd326cd086ccdd6ccb36cc896cc5f6cc356cc,
        0x0c6cbe26cbb96cb8f6cb666cb3d6cb146caeb6cac26ca9a6ca716ca496ca206c,
        0x9f86c9d06c9a86c9806c9596c9316c90a6c8e26c8bb6c8946c86d6c8466c81f6,
        0xc7f86c7d26c7ab6c7856c75f6c7386c7126c6ec6c6c76c6a16c67b6c6566c630,
        0x6c60b6c5e66c5c16c59c6c5776c5526c52d6c5096c4e46c4c06c49c6c4786c45,
        0x36c42f6c40c6c3e86c3c46c3a16c37d6c35a6c3366c3136c2f06c2cd6c2aa6c2,
        0x886c2656c2426c2206c1fd6c1db6c1b96c1976c1756c1536c1316c10f6c0ee6c,
        0x0cc6c0aa6c0896c0686c0476c0266c0056bfe46bfc36bfa26bf816bf616bf406,
        0xbf206bf006bedf6bebf6be9f6be7f6be606be406be206be006bde16bdc26bda2,
        0x6bd836bd646bd456bd266bd076bce86bcc96bcab6bc8c6bc6e6bc4f6bc316bc1,
        0x36bbf46bbd66bbb86bb9a6bb7d6bb5f6bb416bb246bb066bae96bacb6baae6ba,
        0x916ba746ba576ba3a6ba1d6ba006b9e36b9c76b9aa6b98e6b9716b9556b9396b,
        0x91d6b9006b8e46b8c86b8ad6b8916b8756b85a6b83e6b8226b8076b7ec6b7d06,
        0xb7b56b79a6b77f6b7646b7496b72f6b7146b6f96b6df6b6c46b6aa6b68f6b675,
        0x6b65b6b6416b6266b60c6b5f26b5d96b5bf6b5a56b58b6b5726b5586b53f6b52,
        0x66b50c6b4f36b4da6b4c16b4a86b48f6b4766b45d6b4446b42c6b4136b3fb6b3,
        0xe26b3ca6b3b16b3996b3816b3696b3516b3396b3216b3096b2f16b2da6b2c26b,
        0x2aa6b2936b27b6b2646b24d6b2356b21e6b2076b1f06b1d96b1c26b1ab6b1956,
        0xb17e6b1676b1516b13a6b1246b10d6b0f76b0e16b0ca6b0b46b09e6b0886b072,
        0x6b05c6b0466b0316b01b6b0056aff06afda6afc56afaf6af9a6af856af706af5,
        0xb6af466af316af1c6af076aef26aedd6aec86aeb46ae9f6ae8b6ae766ae626ae,
        0x4e6ae396ae256ae116adfd6ade96add56adc16adad6ad996ad866ad726ad5e6a,
        0xd4b6ad376ad246ad116acfd6acea6acd76acc46acb16ac9e6ac8b6ac786ac656,
        0xac526ac406ac2d6ac1a6ac086abf56abe36abd16abbe6abac6ab9a6ab886ab76,
        0x6ab646ab526ab406ab2e6ab1c6ab0b6aaf96aae76aad66aac46aab36aaa26aa9,
        0x06aa7f6aa6e6aa5d6aa4c6aa3b6aa2a6aa196aa086a9f76a9e66a9d66a9c56a9,
        0xb56a9a46a9946a9836a9736a9636a9526a9426a9326a9226a9126a9026a8f26a,
        0x8e26a8d36a8c36a8b36a8a46a8946a8846a8756a8666a8566a8476a8386a8296,
        0xa81a6a80b6a7fc6a7ed6a7de6a7cf6a7c06a7b16a7a36a7946a7866a7776a769,
        0x6a75a6a74c6a73e6a72f6a7216a7136a7056a6f76a6e96a6db6a6cd6a6bf6a6b,
        0x26a6a46a6966a6896a67b6a66e6a6606a6536a6466a6396a62b6a61e6a6116a6,
        0x046a5f76a5ea6a5dd6a5d16a5c46a5b76a5aa6a59e6a5916a5856a5786a56c6a,
        0x5606a5536a5476a53b6a52f6a5236a5176a50b6a4ff6a4f36a4e76a4dc6a4d06,
        0xa4c46a4b96a4ad6a4a26a4966a48b6a4806a4746a4696a45e6a4536a4486a43d,
        0x6a4326a4276a41c6a4126a4076a3fc6a3f26a3e76a3dd6a3d26a3c86a3bd6a3b,
        0x36a3a96a39f6a3956a38b6a3816a3776a36d6a3636a3596a34f6a3466a33c6a3,
        0x326a3296a31f6a3166a30d6a3036a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2a96a2a06a2986a28f6a2876a27e6a2766a26d6a2656a25d6a2546,
        0xa24c6a2446a23c6a2346a22c6a2246a21c6a2146a20d6a2056a1fd6a1f66a1ee,
        0x6a1e76a1df6a1d86a1d16a1ca6a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x26a18b6a1846a17d6a1776a1706a16a6a1636a15d6a1576a1506a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 198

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
        checkHeight grid (reachTick 136 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 198 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 198 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 198 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 198 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 198 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 198 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P198
