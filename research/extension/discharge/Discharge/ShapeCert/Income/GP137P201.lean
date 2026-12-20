import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3e57a3937a30d7a2547a16d7a06079f2779dd179c5c79acf7992d7977,
        0xd795be793f6792257905278e7b78ca578ace788f9787277855b78392781cd780,
        0x0e77e5577ca277af57794e777ae7761477481772f47716e76fed76e7376d0076,
        0xb9176a29768c67676976612764c0763747622c760e975fac75e7275d3e75c0e7,
        0x5ae3759bc7589a7577b756607554975436753277521c751147500f74f0e74e10,
        0x74d1674c1e74b2a74a397494a7485f7477674690745ad744cc743ee743127423,
        0x9741637408e73fbc73eec73e1f73d5473c8a73bc373afe73a3b7397a738ba737,
        0xfd7374273688735d07351a73466733b37330273252731a5730f87304e72fa472,
        0xefd72e5672db272d0e72c6c72bcc72b2d72a8f729f272957728bc728247278c7,
        0x26f672660725cc72539724a87241772387722f97226c721df72154720ca72040,
        0x71fb871f3171eab71e2571da171d1d71c9b71c1971b9871b1871a9971a1b7199,
        0xe71921718a57182b717b071737716bf71647715d07155a714e471470713fc713,
        0x8871316712a471233711c271152710e3710757100770f9a70f2d70ec170e5670,
        0xdeb70d8170d1870caf70c4770bdf70b7870b1170aab70a46709e17097d709197,
        0x08b670853707f1707907072f706ce7066e7060e705af70551704f37049570438,
        0x703db7037f70323702c87026d70213701b97015f70106700ae700566fffe6ffa,
        0x66ff506fef96fea36fe4d6fdf86fda36fd4f6fcfb6fca76fc546fc016fbae6fb,
        0x5c6fb0a6fab96fa686fa176f9c76f9776f9286f8d86f88a6f83b6f7ed6f79f6f,
        0x7516f7046f6b76f66b6f61f6f5d36f5876f53c6f4f16f4a76f45d6f4136f3c96,
        0xf3806f3376f2ee6f2a66f25e6f2166f1ce6f1876f1406f0f96f0b36f06d6f027,
        0x6efe26ef9c6ef576ef136eece6ee8a6ee466ee036edbf6ed7c6ed396ecf76ecb,
        0x56ec736ec316ebef6ebae6eb6d6eb2c6eaec6eaab6ea6b6ea2b6e9ec6e9ac6e9,
        0x6d6e92e6e8f06e8b16e8736e8356e7f76e7ba6e77d6e7406e7036e6c66e68a6e,
        0x64e6e6126e5d66e59a6e55f6e5246e4e96e4ae6e4746e4396e3ff6e3c66e38c6,
        0xe3526e3196e2e06e2a76e26f6e2366e1fe6e1c66e18e6e1566e11f6e0e76e0b0,
        0x6e0796e0426e00c6dfd56df9f6df696df336defe6dec86de936de5e6de296ddf,
        0x46ddbf6dd8b6dd576dd226dcef6dcbb6dc876dc546dc216dbed6dbbb6db886db,
        0x556db236daf06dabe6da8c6da5b6da296d9f86d9c66d9956d9646d9336d9036d,
        0x8d26d8a26d8716d8416d8116d7e26d7b26d7826d7536d7246d6f56d6c66d6976,
        0xd6696d63a6d60c6d5de6d5b06d5826d5546d5266d4f96d4cc6d49e6d4716d444,
        0x6d4186d3eb6d3be6d3926d3666d33a6d30e6d2e26d2b66d28a6d25f6d2346d20,
        0x86d1dd6d1b26d1886d15d6d1326d1086d0de6d0b36d0896d05f6d0366d00c6cf,
        0xe26cfb96cf8f6cf666cf3d6cf146ceeb6cec36ce9a6ce716ce496ce216cdf96c,
        0xdd16cda96cd816cd596cd326cd0a6cce36ccbc6cc946cc6d6cc476cc206cbf96,
        0xcbd36cbac6cb866cb5f6cb396cb136caed6cac86caa26ca7c6ca576ca316ca0c,
        0x6c9e76c9c26c99d6c9786c9536c92f6c90a6c8e66c8c16c89d6c8796c8556c83,
        0x16c80d6c7e96c7c66c7a26c77f6c75c6c7386c7156c6f26c6cf6c6ac6c68a6c6,
        0x676c6446c6226c6006c5dd6c5bb6c5996c5776c5556c5336c5126c4f06c4ce6c,
        0x4ad6c48c6c46a6c4496c4286c4076c3e66c3c66c3a56c3846c3646c3436c3236,
        0xc3036c2e26c2c26c2a26c2826c2636c2436c2236c2046c1e46c1c56c1a66c186,
        0x6c1676c1486c1296c10a6c0ec6c0cd6c0ae6c0906c0716c0536c0356c0166bff,
        0x86bfda6bfbc6bf9e6bf816bf636bf456bf286bf0a6beed6bed06beb26be956be,
        0x786be5b6be3e6be216be056bde86bdcb6bdaf6bd926bd766bd5a6bd3e6bd216b,
        0xd056bce96bccd6bcb26bc966bc7a6bc5f6bc436bc286bc0c6bbf16bbd66bbbb6,
        0xbba06bb856bb6a6bb4f6bb346bb196baff6bae46baca6baaf6ba956ba7b6ba61,
        0x6ba466ba2c6ba126b9f86b9df6b9c56b9ab6b9926b9786b95f6b9456b92c6b91,
        0x36b8f96b8e06b8c76b8ae6b8956b87c6b8646b84b6b8326b81a6b8016b7e96b7,
        0xd16b7b86b7a06b7886b7706b7586b7406b7286b7106b6f86b6e16b6c96b6b16b,
        0x69a6b6836b66b6b6546b63d6b6266b60e6b5f76b5e16b5ca6b5b36b59c6b5856,
        0xb56f6b5586b5426b52b6b5156b4ff6b4e86b4d26b4bc6b4a66b4906b47a6b464,
        0x6b44e6b4396b4236b40d6b3f86b3e26b3cd6b3b86b3a26b38d6b3786b3636b34,
        0xe6b3396b3246b30f6b2fa6b2e66b2d16b2bc6b2a86b2936b27f6b26a6b2566b2,
        0x426b22e6b21a6b2066b1f26b1de6b1ca6b1b66b1a26b18f6b17b6b1676b1546b,
        0x1406b12d6b11a6b1066b0f36b0e06b0cd6b0ba6b0a76b0946b0816b06e6b05c6,
        0xb0496b0366b0246b0116afff6afec6afda6afc86afb66afa36af916af7f6af6d,
        0x6af5b6af496af386af266af146af036aef16aee06aece6aebd6aeab6ae9a6ae8,
        0x96ae786ae666ae556ae446ae336ae236ae126ae016adf06ade06adcf6adbe6ad,
        0xae6ad9d6ad8d6ad7d6ad6c6ad5c6ad4c6ad3c6ad2c6ad1c6ad0c6acfc6acec6a,
        0xcdd6accd6acbd6acae6ac9e6ac8f6ac7f6ac706ac606ac516ac426ac336ac246,
        0xac156ac066abf76abe86abd96abca6abbb6abad6ab9e6ab906ab816ab736ab64,
        0x6ab566ab486ab396ab2b6ab1d6ab0f6ab016aaf36aae56aad76aaca6aabc6aaa,
        0xe6aaa16aa936aa856aa786aa6b6aa5d6aa506aa436aa356aa286aa1b6aa0e6aa,
        0x016a9f46a9e76a9db6a9ce6a9c16a9b56a9a86a99b6a98f6a9826a9766a96a6a,
        0x95d6a9516a9456a9396a92d6a9216a9156a9096a8fd6a8f16a8e66a8da6a8ce6,
        0xa8c36a8b76a8ac6a8a06a8956a88a6a87e6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8266a81b6a8116a8066a7fb6a7f16a7e66a7dc6a7d16a7c76a7bd6a7b,
        0x26a7a86a79e6a7946a78a6a7806a7766a76c6a7626a7596a74f6a7456a73c6a7,
        0x326a7296a71f6a7166a70c6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6a96a6a16a6986a68f6a6876a67e6a6766a66e6a6656a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60d6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x26a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f27a3bc7a3507a2b07a1e07a0e579fc279e7a79d1479b93799fb798527969,
        0xb794d77930a7913878f6378d8d78bb6789e07880d7863e78473782ac780ea77f,
        0x2f77d7977bc977a1f7787b776df77549773b97722f770ac76f2e76db776c4676,
        0xadb7697676816766bc7656876418762ce761897604975f0e75dd775ca575b777,
        0x5a4e7592a75809756ec755d4754bf753ae752a0751977509174f8e74e8e74d92,
        0x74c9974ba374ab1749c1748d4747ea747027461e7453c7445c74380742a5741c,
        0xd740f87402573f5473e8573db973cee73c2673b6073a9c739da7391a7385b737,
        0x9f736e47362c73575734bf7340c7335a732aa731fb7314e730a372ff972f5072,
        0xea972e0472d6072cbd72c1c72b7c72add72a40729a47290972870727d8727417,
        0x26ab7261672583724f07245f723cf72340722b272225721997210f7208571ffc,
        0x71f7471eee71e6871de371d5f71cdc71c5a71bd871b5871ad971a5a719dc7195,
        0xf718e371868717ed71774716fb716837160b715957151f714aa71435713c2713,
        0x4f712dd7126b711fa7118a7111b710ac7103e70fd070f6370ef770e8b70e2170,
        0xdb670d4c70ce370c7b70c1370bab70b4570ade70a7970a14709af7094b708e87,
        0x088570822707c07075f706fe7069e7063e705df7058070521704c47046670409,
        0x703ad70351702f57029a70240701e67018c70133700da700827002a6ffd26ff7,
        0xb6ff246fece6fe786fe236fdce6fd796fd256fcd16fc7d6fc2a6fbd86fb856fb,
        0x336fae26fa906fa406f9ef6f99f6f94f6f9006f8b16f8626f8146f7c66f7786f,
        0x72b6f6de6f6916f6456f5f96f5ad6f5626f5176f4cc6f4826f4386f3ee6f3a46,
        0xf35b6f3126f2ca6f2826f23a6f1f26f1ab6f1636f11d6f0d66f0906f04a6f004,
        0x6efbf6ef7a6ef356eef16eeac6ee686ee246ede16ed9e6ed5b6ed186ecd66ec9,
        0x46ec526ec106ebcf6eb8d6eb4c6eb0c6eacb6ea8b6ea4b6ea0b6e9cc6e98d6e9,
        0x4e6e90f6e8d06e8926e8546e8166e7d96e79b6e75e6e7216e6e46e6a86e66c6e,
        0x6306e5f46e5b86e57d6e5416e5066e4cc6e4916e4576e41c6e3e26e3a96e36f6,
        0xe3366e2fd6e2c46e28b6e2526e21a6e1e26e1aa6e1726e13a6e1036e0cc6e095,
        0x6e05e6e0276dff16dfba6df846df4e6df186dee36dead6de786de436de0e6ddd,
        0xa6dda56dd716dd3c6dd086dcd56dca16dc6d6dc3a6dc076dbd46dba16db6e6db,
        0x3c6db0a6dad76daa56da736da426da106d9df6d9ae6d97d6d94c6d91b6d8ea6d,
        0x8ba6d8896d8596d8296d7f96d7ca6d79a6d76b6d73b6d70c6d6dd6d6af6d6806,
        0xd6516d6236d5f56d5c76d5996d56b6d53d6d5106d4e26d4b56d4886d45b6d42e,
        0x6d4016d3d56d3a86d37c6d3506d3246d2f86d2cc6d2a06d2756d2496d21e6d1f,
        0x36d1c86d19d6d1726d1486d11d6d0f36d0c86d09e6d0746d04a6d0216cff76cf,
        0xce6cfa46cf7b6cf526cf296cf006ced76ceae6ce866ce5d6ce356ce0d6cde56c,
        0xdbd6cd956cd6d6cd456cd1e6ccf66cccf6cca86cc816cc5a6cc336cc0c6cbe66,
        0xcbbf6cb996cb736cb4c6cb266cb006cadb6cab56ca8f6ca6a6ca446ca1f6c9fa,
        0x6c9d46c9af6c98b6c9666c9416c91c6c8f86c8d46c8af6c88b6c8676c8436c81,
        0xf6c7fb6c7d86c7b46c7916c76d6c74a6c7276c7046c6e16c6be6c69b6c6786c6,
        0x566c6336c6116c5ee6c5cc6c5aa6c5886c5666c5446c5226c5016c4df6c4be6c,
        0x49c6c47b6c45a6c4396c4186c3f76c3d66c3b56c3946c3746c3536c3336c3136,
        0xc2f36c2d26c2b26c2926c2736c2536c2336c2146c1f46c1d56c1b56c1966c177,
        0x6c1586c1396c11a6c0fb6c0dc6c0be6c09f6c0806c0626c0446c0266c0076bfe,
        0x96bfcb6bfad6bf906bf726bf546bf366bf196befc6bede6bec16bea46be876be,
        0x6a6be4d6be306be136bdf66bdda6bdbd6bda16bd846bd686bd4c6bd2f6bd136b,
        0xcf76bcdb6bcc06bca46bc886bc6c6bc516bc356bc1a6bbff6bbe36bbc86bbad6,
        0xbb926bb776bb5c6bb416bb276bb0c6baf16bad76babc6baa26ba886ba6e6ba53,
        0x6ba396ba1f6ba056b9ec6b9d26b9b86b99e6b9856b96b6b9526b9386b91f6b90,
        0x66b8ed6b8d46b8bb6b8a26b8896b8706b8576b83f6b8266b80e6b7f56b7dd6b7,
        0xc46b7ac6b7946b77c6b7646b74c6b7346b71c6b7046b6ec6b6d56b6bd6b6a66b,
        0x68e6b6776b6606b6486b6316b61a6b6036b5ec6b5d56b5be6b5a76b5916b57a6,
        0xb5636b54d6b5366b5206b50a6b4f36b4dd6b4c76b4b16b49b6b4856b46f6b459,
        0x6b4446b42e6b4186b4036b3ed6b3d86b3c26b3ad6b3986b3836b36d6b3586b34,
        0x36b32e6b31a6b3056b2f06b2db6b2c76b2b26b29e6b2896b2756b2606b24c6b2,
        0x386b2246b2106b1fc6b1e86b1d46b1c06b1ac6b1986b1856b1716b15e6b14a6b,
        0x1376b1236b1106b0fd6b0ea6b0d66b0c36b0b06b09d6b08b6b0786b0656b0526,
        0xb0406b02d6b01a6b0086aff66afe36afd16afbf6afac6af9a6af886af766af64,
        0x6af526af416af2f6af1d6af0b6aefa6aee86aed76aec56aeb46aea36ae916ae8,
        0x06ae6f6ae5e6ae4d6ae3c6ae2b6ae1a6ae096adf96ade86add76adc76adb66ad,
        0xa66ad956ad856ad756ad646ad546ad446ad346ad246ad146ad046acf46ace46a,
        0xcd56acc56acb56aca66ac966ac876ac776ac686ac596ac4a6ac3a6ac2b6ac1c6,
        0xac0d6abfe6abef6abe06abd26abc36abb46aba66ab976ab886ab7a6ab6c6ab5d,
        0x6ab4f6ab416ab326ab246ab166ab086aafa6aaec6aade6aad16aac36aab56aaa,
        0x76aa9a6aa8c6aa7f6aa716aa646aa576aa496aa3c6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e16a9d46a9c86a9bb6a9ae6a9a26a9956a9896a97c6a9706a9646a,
        0x9576a94b6a93f6a9336a9276a91b6a90f6a9036a8f76a8eb6a8e06a8d46a8c86,
        0xa8bd6a8b16a8a66a89b6a88f6a8846a8796a86e6a8626a8576a84c6a8416a836,
        0x6a82c6a8216a8166a80b6a8016a7f66a7ec6a7e16a7d76a7cc6a7c26a7b86a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75e6a7546a74a6a7416a7376a7,
        0x2d6a7246a71b6a7116a7086a6ff6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b66a6ae6a6a56a69c6a6946a68b6a6836a67a6a6726a6696a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fa6a5f36a5eb,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b86a5b16a5aa6a5a46a59d6a5966a58,
        0xf6a5886a5826a57b6a5756a56e6a5686a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bb6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 201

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
        checkHeight grid (reachTick 137 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 201 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 201 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 201 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 201 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 201 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 201 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P201
