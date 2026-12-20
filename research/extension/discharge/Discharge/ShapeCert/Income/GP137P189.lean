import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fa773e7773c77739b7736377320772d07727677210771a077126770a,
        0x37701676f8176ee376e3e76d9276ce076c2776b6876aa5769dd769107683f767,
        0x6b76693765b9764dc763fd7631d7623a761577607275f8e75ea775dc175cdb75,
        0xbf475b0d75a27759417585b7577775693755b0754cd753ec7530b7522c7514e7,
        0x507174f9574ebb74de274d0a74c3474b5e74a8b749b9748e8748197474b7467f,
        0x745b4744eb744237435c74297741d4741127405173f9273ed573e1873d5e73ca,
        0x473bec73b3673a81739cd7391a73869737ba7370b7365e735b2735087345f733,
        0xb7733107326b731c6731237308272fe172f4272ea372e0672d6a72ccf72c3672,
        0xb9d72b0572a6f729da72945728b2728207278e726fe7266f725e072553724c77,
        0x243b723b1723277229e72217721907210a720857200171f7d71efb71e7971df8,
        0x71d7871cf971c7a71bfd71b8071b0471a8971a0e719947191b718a37182b717b,
        0x47173e716c971654715e07156c714fa7148771416713a571335712c671257711,
        0xe97117b7110e710a27103670fcb70f6070ef670e8d70e2470dbc70d5470ced70,
        0xc8670c2070bbb70b5670af170a8d70a2a709c77096470903708a170840707e07,
        0x078070721706c27066370605705a87054b704ee7049270436703db7038070326,
        0x702cc7027270219701c07016870110700b9700627000b6ffb56ff5f6ff0a6feb,
        0x56fe606fe0c6fdb86fd656fd116fcbf6fc6c6fc1a6fbc96fb776fb276fad66fa,
        0x866fa366f9e66f9976f9486f8fa6f8ac6f85e6f8116f7c36f7776f72a6f6de6f,
        0x6926f6466f5fb6f5b06f5666f51b6f4d26f4886f43e6f3f56f3ad6f3646f31c6,
        0xf2d46f28c6f2456f1fe6f1b76f1716f12b6f0e56f09f6f05a6f0156efd06ef8b,
        0x6ef476ef036eebf6ee7c6ee386edf56edb36ed706ed2e6ecec6ecaa6ec696ec2,
        0x86ebe76eba66eb656eb256eae56eaa56ea666ea266e9e76e9a86e96a6e92b6e8,
        0xed6e8af6e8716e8346e7f76e7ba6e77d6e7406e7046e6c86e68c6e6506e6146e,
        0x5d96e59e6e5636e5286e4ee6e4b36e4796e43f6e4056e3cc6e3936e35a6e3216,
        0xe2e86e2af6e2776e23f6e2076e1cf6e1986e1606e1296e0f26e0bb6e0846e04e,
        0x6e0186dfe16dfac6df766df406df0b6ded66dea16de6c6de376de026ddce6dd9,
        0xa6dd666dd326dcfe6dccb6dc976dc646dc316dbfe6dbcc6db996db676db346db,
        0x026dad06da9f6da6d6da3c6da0a6d9d96d9a86d9786d9476d9166d8e66d8b66d,
        0x8866d8566d8266d7f66d7c76d7986d7696d7396d70b6d6dc6d6ad6d67f6d6506,
        0xd6226d5f46d5c66d5996d56b6d53e6d5106d4e36d4b66d4896d45c6d4306d403,
        0x6d3d76d3aa6d37e6d3526d3266d2fb6d2cf6d2a36d2786d24d6d2226d1f76d1c,
        0xc6d1a16d1776d14c6d1226d0f86d0ce6d0a46d07a6d0506d0266cffd6cfd46cf,
        0xaa6cf816cf586cf2f6cf076cede6ceb56ce8d6ce656ce3c6ce146cdec6cdc56c,
        0xd9d6cd756cd4e6cd266ccff6ccd86ccb16cc8a6cc636cc3c6cc166cbef6cbc96,
        0xcba26cb7c6cb566cb306cb0a6cae56cabf6ca996ca746ca4f6ca296ca046c9df,
        0x6c9ba6c9966c9716c94c6c9286c9036c8df6c8bb6c8976c8736c84f6c82b6c80,
        0x76c7e46c7c06c79d6c77a6c7566c7336c7106c6ed6c6cb6c6a86c6856c6636c6,
        0x406c61e6c5fc6c5d96c5b76c5956c5746c5526c5306c50f6c4ed6c4cc6c4aa6c,
        0x4896c4686c4476c4266c4056c3e46c3c46c3a36c3826c3626c3426c3216c3016,
        0xc2e16c2c16c2a16c2826c2626c2426c2236c2036c1e46c1c56c1a56c1866c167,
        0x6c1486c1296c10b6c0ec6c0cd6c0af6c0906c0726c0546c0356c0176bff96bfd,
        0xb6bfbd6bfa06bf826bf646bf476bf296bf0c6beef6bed16beb46be976be7a6be,
        0x5d6be406be246be076bdea6bdce6bdb16bd956bd796bd5c6bd406bd246bd086b,
        0xcec6bcd16bcb56bc996bc7d6bc626bc476bc2b6bc106bbf56bbd96bbbe6bba36,
        0xbb886bb6e6bb536bb386bb1d6bb036bae86bace6bab46ba996ba7f6ba656ba4b,
        0x6ba316ba176b9fd6b9e36b9ca6b9b06b9966b97d6b9646b94a6b9316b9186b8f,
        0xf6b8e56b8cc6b8b46b89b6b8826b8696b8506b8386b81f6b8076b7ef6b7d66b7,
        0xbe6b7a66b78e6b7766b75e6b7466b72e6b7166b6fe6b6e76b6cf6b6b86b6a06b,
        0x6896b6716b65a6b6436b62c6b6156b5fe6b5e76b5d06b5b96b5a36b58c6b5756,
        0xb55f6b5486b5326b51c6b5056b4ef6b4d96b4c36b4ad6b4976b4816b46b6b455,
        0x6b4406b42a6b4156b3ff6b3ea6b3d46b3bf6b3aa6b3946b37f6b36a6b3556b34,
        0x06b32b6b3176b3026b2ed6b2d86b2c46b2af6b29b6b2866b2726b25e6b24a6b2,
        0x356b2216b20d6b1f96b1e56b1d26b1be6b1aa6b1966b1836b16f6b15c6b1486b,
        0x1356b1226b10e6b0fb6b0e86b0d56b0c26b0af6b09c6b0896b0766b0646b0516,
        0xb03e6b02c6b0196b0076aff46afe26afd06afbe6afac6af996af876af756af64,
        0x6af526af406af2e6af1c6af0b6aef96aee86aed66aec56aeb46aea26ae916ae8,
        0x06ae6f6ae5e6ae4d6ae3c6ae2b6ae1a6ae096adf96ade86add76adc76adb66ad,
        0xa66ad956ad856ad756ad656ad546ad446ad346ad246ad146ad056acf56ace56a,
        0xcd56acc66acb66aca66ac976ac886ac786ac696ac5a6ac4a6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd36abc46abb56aba76ab986ab896ab7b6ab6d6ab5e,
        0x6ab506ab426ab346ab256ab176ab096aafb6aaee6aae06aad26aac46aab66aaa,
        0x96aa9b6aa8e6aa806aa736aa656aa586aa4b6aa3e6aa316aa236aa166aa096a9,
        0xfc6a9f06a9e36a9d66a9c96a9bd6a9b06a9a36a9976a98a6a97e6a9726a9656a,
        0x9596a94d6a9416a9356a9296a91d6a9116a9056a8f96a8ed6a8e26a8d66a8ca6,
        0xa8bf6a8b36a8a86a89d6a8916a8866a87b6a8706a8646a8596a84e6a8436a839,
        0x6a82e6a8236a8186a80d6a8036a7f86a7ee6a7e36a7d96a7ce6a7c46a7ba6a7b,
        0x06a7a56a79b6a7916a7876a77d6a7736a76a6a7606a7566a74c6a7436a7396a7,
        0x306a7266a71d6a7136a70a6a7016a6f86a6ef6a6e56a6dc6a6d36a6ca6a6c26a,
        0x6b96a6b06a6a76a69f6a6966a68d6a6856a67c6a6746a66c6a6636a65b6a6536,
        0xa64b6a6436a63b6a6336a62b6a6236a61b6a6146a60c6a6046a5fd6a5f56a5ee,
        0x6a5e66a5df6a5d76a5d06a5c96a5c26a5bb6a5b46a5ad6a5a66a59f6a5986a59,
        0x16a58b6a5846a57d6a5776a5706a56a6a5636a55d6a5576a5506a54a6a5446a5,
        0x3e6a5386a5326a52c6a5266a5216a51b6a5156a5106a50a6a5056a4ff6a4fa6a,
        0x4f46a4ef6a4ea6a4e56a4e06a4da6a4d56a4d16a4cc6a4c76a4c26a4bd6a4b96,
        0xa4b46a4af6a4ab6a4a66a4a26a49e6a4996a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fd773f0773d7773b17737f77341772f8772a377243771d877163770e47705,
        0xc76fcb76f3276e9076de876d3976c8376bc776b0676a4076976768a7767d4766,
        0xfe766267654a7646c7638c762ab761c8760e475fff75f1a75e3375d4d75c6675,
        0xb8075a99759b3758ce757e975704756217553e7545c7537b7529b751bc750df7,
        0x500274f2774e4e74d7574c9e74bc874af474a217495074880747b1746e474619,
        0x7454f74486743bf742f97423574172740b173ff173f3373e7673dba73d0073c4,
        0x873b9173adb73a2673973738c17381173762736b4736087355d734b37340a733,
        0x63732bd7321873175730d27303172f9172ef272e5472db872d1c72c8272be972,
        0xb5172aba72a247298f728fb72868727d772746726b672627725997250d724817,
        0x23f67236c722e37225a721d37214d720c77204271fbf71f3c71eba71e3871db8,
        0x71d3871cb971c3b71bbe71b4271ac671a4b719d171957718df71867717f07177,
        0x9717037168e7161a715a671533714c07144f713de7136d712fd7128e71220711,
        0xb271144710d87106c7100070f9570f2b70ec170e5870df070d8870d2070cb970,
        0xc5370bed70b8870b2370abf70a5b709f87099670933708d27087170810707b07,
        0x0750706f17069270634705d6705797051c704c07046470408703ad70353702f9,
        0x7029f70246701ed701947013c700e47008d700366ffe06ff8a6ff346fedf6fe8,
        0xa6fe366fde26fd8e6fd3b6fce86fc956fc436fbf16fba06fb4f6fafe6faae6fa,
        0x5e6fa0e6f9bf6f9706f9216f8d36f8856f8376f7ea6f79d6f7506f7046f6b86f,
        0x66c6f6216f5d66f58b6f5416f4f66f4ad6f4636f41a6f3d16f3886f3406f2f86,
        0xf2b06f2696f2216f1db6f1946f14e6f1086f0c26f07c6f0376eff26efad6ef69,
        0x6ef256eee16ee9d6ee5a6ee176edd46ed916ed4f6ed0d6eccb6ec896ec486ec0,
        0x76ebc66eb856eb456eb056eac56ea856ea466ea076e9c86e9896e94a6e90c6e8,
        0xce6e8906e8536e8156e7d86e79b6e75e6e7226e6e66e6aa6e66e6e6326e5f76e,
        0x5bb6e5806e5456e50b6e4d06e4966e45c6e4226e3e96e3af6e3766e33d6e3046,
        0xe2cc6e2936e25b6e2236e1eb6e1b36e17c6e1446e10d6e0d66e0a06e0696e033,
        0x6dffd6dfc66df916df5b6df256def06debb6de866de516de1d6dde86ddb46dd8,
        0x06dd4c6dd186dce46dcb16dc7e6dc4b6dc186dbe56dbb26db806db4e6db1b6da,
        0xe96dab86da866da546da236d9f26d9c16d9906d95f6d92f6d8fe6d8ce6d89e6d,
        0x86e6d83e6d80e6d7df6d7af6d7806d7516d7226d6f36d6c56d6966d6686d6396,
        0xd60b6d5dd6d5af6d5826d5546d5276d4fa6d4cc6d49f6d4736d4466d4196d3ed,
        0x6d3c06d3946d3686d33c6d3106d2e56d2b96d28e6d2636d2376d20c6d1e16d1b,
        0x76d18c6d1616d1376d10d6d0e36d0b96d08f6d0656d03b6d0126cfe86cfbf6cf,
        0x966cf6d6cf446cf1b6cef26ceca6cea16ce796ce506ce286ce006cdd86cdb16c,
        0xd896cd616cd3a6cd136cceb6ccc46cc9d6cc766cc506cc296cc026cbdc6cbb66,
        0xcb8f6cb696cb436cb1d6caf86cad26caac6ca876ca616ca3c6ca176c9f26c9cd,
        0x6c9a86c9836c95f6c93a6c9166c8f16c8cd6c8a96c8856c8616c83d6c8196c7f,
        0x66c7d26c7af6c78b6c7686c7456c7226c6ff6c6dc6c6b96c6966c6746c6516c6,
        0x2f6c60d6c5eb6c5c86c5a66c5856c5636c5416c51f6c4fe6c4dc6c4bb6c49a6c,
        0x4786c4576c4366c4156c3f56c3d46c3b36c3936c3726c3526c3326c3116c2f16,
        0xc2d16c2b16c2916c2726c2526c2326c2136c1f46c1d46c1b56c1966c1776c158,
        0x6c1396c11a6c0fb6c0dd6c0be6c0a06c0816c0636c0456c0266c0086bfea6bfc,
        0xc6bfaf6bf916bf736bf566bf386bf1b6befd6bee06bec36bea66be896be6c6be,
        0x4f6be326be156bdf96bddc6bdc06bda36bd876bd6b6bd4e6bd326bd166bcfa6b,
        0xcde6bcc36bca76bc8b6bc706bc546bc396bc1d6bc026bbe76bbcc6bbb16bb966,
        0xbb7b6bb606bb456bb2b6bb106baf66badb6bac16baa66ba8c6ba726ba586ba3e,
        0x6ba246ba0a6b9f06b9d66b9bd6b9a36b98a6b9706b9576b93e6b9246b90b6b8f,
        0x26b8d96b8c06b8a76b88e6b8756b85d6b8446b82c6b8136b7fb6b7e26b7ca6b7,
        0xb26b79a6b7826b76a6b7526b73a6b7226b70a6b6f36b6db6b6c36b6ac6b6946b,
        0x67d6b6666b64f6b6376b6206b6096b5f26b5dc6b5c56b5ae6b5976b5816b56a6,
        0xb5546b53d6b5276b5106b4fa6b4e46b4ce6b4b86b4a26b48c6b4766b4606b44b,
        0x6b4356b41f6b40a6b3f46b3df6b3ca6b3b46b39f6b38a6b3756b3606b34b6b33,
        0x66b3216b30c6b2f76b2e36b2ce6b2ba6b2a56b2916b27c6b2686b2546b2406b2,
        0x2b6b2176b2036b1ef6b1db6b1c86b1b46b1a06b18d6b1796b1656b1526b13f6b,
        0x12b6b1186b1056b0f26b0de6b0cb6b0b86b0a56b0936b0806b06d6b05a6b0486,
        0xb0356b0236b0106affe6afeb6afd96afc76afb56afa36af906af7e6af6d6af5b,
        0x6af496af376af256af146af026aef16aedf6aece6aebc6aeab6ae9a6ae886ae7,
        0x76ae666ae556ae446ae336ae226ae126ae016adf06ade06adcf6adbf6adae6ad,
        0x9e6ad8d6ad7d6ad6d6ad5d6ad4c6ad3c6ad2c6ad1c6ad0c6acfd6aced6acdd6a,
        0xccd6acbe6acae6ac9f6ac8f6ac806ac706ac616ac526ac436ac346ac256ac156,
        0xac076abf86abe96abda6abcb6abbc6abae6ab9f6ab916ab826ab746ab656ab57,
        0x6ab496ab3b6ab2d6ab1e6ab106ab026aaf46aae76aad96aacb6aabd6aab06aaa,
        0x26aa946aa876aa7a6aa6c6aa5f6aa526aa446aa376aa2a6aa1d6aa106aa036a9,
        0xf66a9e96a9dc6a9d06a9c36a9b66a9aa6a99d6a9916a9846a9786a96c6a95f6a,
        0x9536a9476a93b6a92f6a9236a9176a90b6a8ff6a8f36a8e86a8dc6a8d06a8c56,
        0xa8b96a8ae6a8a26a8976a88c6a8806a8756a86a6a85f6a8546a8496a83e6a833,
        0x6a8286a81e6a8136a8086a7fe6a7f36a7e86a7de6a7d46a7c96a7bf6a7b56a7a,
        0xb6a7a06a7966a78c6a7826a7786a76f6a7656a75b6a7516a7486a73e6a7346a7,
        0x2b6a7226a7186a70f6a7056a6fc6a6f36a6ea6a6e16a6d86a6cf6a6c66a6bd6a,
        0x6b46a6ac6a6a36a69a6a6926a6896a6816a6786a6706a6686a65f6a6576a64f6,
        0xa6476a63f6a6376a62f6a6276a61f6a6176a6106a6086a6006a5f96a5f16a5ea,
        0x6a5e26a5db6a5d46a5cd6a5c56a5be6a5b76a5b06a5a96a5a26a59b6a5956a58,
        0xe6a5876a5816a57a6a5736a56d6a5676a5606a55a6a5546a54d6a5476a5416a5,
        0x3b6a5356a52f6a5296a5246a51e6a5186a5126a50d6a5076a5026a4fc6a4f76a,
        0x4f26a4ec6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c46a4c06a4bb6a4b66,
        0xa4b26a4ad6a4a96a4a46a4a06a49c6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4776a4746a4706a46c6a4696a4656a4626a45f6a45b6a4586a4556a45,
        0x26a44e6a44b6a4486a4466a4436a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 189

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
        checkHeight grid (reachTick 137 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 189 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 189 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 189 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 189 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 189 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 189 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P189
