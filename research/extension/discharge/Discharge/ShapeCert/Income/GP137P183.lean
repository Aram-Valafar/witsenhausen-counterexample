import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfd75bf375be475bce75bb275b9075b6875b3a75b0775acd75a8e75a4,
        0xa75a00759b27595e75905758a875846757e075776757087569675620755a6755,
        0x2a754aa75427753a2753197528f7520175172750e17504e74fb874f2174e8974,
        0xdef74d5474cb874c1b74b7c74add74a3e7499d748fc7485a747b874715746727,
        0x45d07452c74489743e674343742a0741fc7415a740b77401573f7373ed173e2f,
        0x73d8e73cee73c4e73bae73b0f73a70739d27393473898737fb7375f736c47362,
        0xa73590734f77345e733c77332f73299732037316e730da7304672fb372f2172e,
        0x9072dff72d6f72ce072c5272bc472b3772aab72a1f729947290a72881727f872,
        0x770726e972662725dd72558724d372450723cd7234b722c972248721c8721497,
        0x20ca7204c71fcf71f5271ed671e5a71de071d6671cec71c7371bfb71b8471b0d,
        0x71a9771a21719ac71938718c471851717de7176c716fb7168a7161a715aa7153,
        0xb714cd7145f713f27138571319712ad71242711d77116d711047109b7103270f,
        0xca70f6370efc70e9670e3070dca70d6670d0170c9d70c3a70bd770b7470b1270,
        0xab170a50709ef7098f70930708d07087270813707b570758706fb7069e706427,
        0x05e77058b70530704d67047c70422703c97037070318702c07026870211701ba,
        0x701637010d700b8700627000d6ffb96ff656ff116febd6fe6a6fe176fdc56fd7,
        0x36fd216fcd06fc7f6fc2e6fbde6fb8e6fb3e6faef6faa06fa516fa036f9b56f9,
        0x676f91a6f8cd6f8806f8346f7e76f79c6f7506f7056f6ba6f6706f6256f5db6f,
        0x5926f5486f4ff6f4b66f46e6f4256f3dd6f3966f34e6f3076f2c06f27a6f2336,
        0xf1ed6f1a86f1626f11d6f0d86f0936f04f6f00a6efc76ef836ef3f6eefc6eeb9,
        0x6ee776ee346edf26edb06ed6e6ed2d6ecec6ecab6ec6a6ec296ebe96eba96eb6,
        0x96eb2a6eaea6eaab6ea6c6ea2e6e9ef6e9b16e9736e9356e8f86e8ba6e87d6e8,
        0x406e8046e7c76e78b6e74f6e7136e6d76e69c6e6606e6256e5eb6e5b06e5766e,
        0x53b6e5016e4c76e48e6e4546e41b6e3e26e3a96e3706e3386e3006e2c76e2906,
        0xe2586e2206e1e96e1b26e17b6e1446e10d6e0d76e0a06e06a6e0346dfff6dfc9,
        0x6df946df5e6df296def46dec06de8b6de576de226ddee6ddba6dd876dd536dd2,
        0x06dcec6dcb96dc876dc546dc216dbef6dbbc6db8a6db586db276daf56dac36da,
        0x926da616da306d9ff6d9ce6d99e6d96d6d93d6d90d6d8dd6d8ad6d87d6d84e6d,
        0x81e6d7ef6d7c06d7916d7626d7336d7056d6d66d6a86d67a6d64c6d61e6d5f06,
        0xd5c36d5956d5686d53b6d50e6d4e16d4b46d4876d45b6d42f6d4026d3d66d3aa,
        0x6d37e6d3536d3276d2fb6d2d06d2a56d27a6d24f6d2246d1f96d1cf6d1a46d17,
        0xa6d1506d1256d0fb6d0d26d0a86d07e6d0556d02b6d0026cfd96cfb06cf876cf,
        0x5e6cf356cf0d6cee46cebc6ce946ce6c6ce446ce1c6cdf46cdcd6cda56cd7e6c,
        0xd566cd2f6cd086cce16ccba6cc936cc6d6cc466cc206cbf96cbd36cbad6cb876,
        0xcb616cb3b6cb156caf06caca6caa56ca806ca5b6ca356ca116c9ec6c9c76c9a2,
        0x6c97e6c9596c9356c9116c8ec6c8c86c8a46c8816c85d6c8396c8166c7f26c7c,
        0xf6c7ab6c7886c7656c7426c71f6c6fc6c6da6c6b76c6956c6726c6506c62e6c6,
        0x0b6c5e96c5c76c5a66c5846c5626c5416c51f6c4fe6c4dc6c4bb6c49a6c4796c,
        0x4586c4376c4166c3f66c3d56c3b56c3946c3746c3546c3336c3136c2f36c2d46,
        0xc2b46c2946c2746c2556c2356c2166c1f76c1d76c1b86c1996c17a6c15b6c13d,
        0x6c11e6c0ff6c0e16c0c26c0a46c0866c0676c0496c02b6c00d6bfef6bfd26bfb,
        0x46bf966bf796bf5b6bf3e6bf206bf036bee66bec96beac6be8f6be726be556be,
        0x386be1c6bdff6bde36bdc66bdaa6bd8e6bd726bd566bd3a6bd1e6bd026bce66b,
        0xcca6bcaf6bc936bc786bc5c6bc416bc266bc0a6bbef6bbd46bbb96bb9e6bb836,
        0xbb696bb4e6bb336bb196bafe6bae46baca6baaf6ba956ba7b6ba616ba476ba2d,
        0x6ba146b9fa6b9e06b9c66b9ad6b9936b97a6b9616b9476b92e6b9156b8fc6b8e,
        0x36b8ca6b8b16b8996b8806b8676b84f6b8366b81e6b8056b7ed6b7d56b7bd6b7,
        0xa56b78d6b7756b75d6b7456b72d6b7156b6fe6b6e66b6cf6b6b76b6a06b6896b,
        0x6716b65a6b6436b62c6b6156b5fe6b5e76b5d06b5ba6b5a36b58d6b5766b5606,
        0xb5496b5336b51d6b5066b4f06b4da6b4c46b4ae6b4986b4826b46d6b4576b441,
        0x6b42c6b4166b4016b3eb6b3d66b3c16b3ac6b3966b3816b36c6b3576b3426b32,
        0xe6b3196b3046b2ef6b2db6b2c66b2b26b29d6b2896b2756b2616b24c6b2386b2,
        0x246b2106b1fc6b1e96b1d56b1c16b1ad6b19a6b1866b1736b15f6b14c6b1386b,
        0x1256b1126b0ff6b0ec6b0d96b0c66b0b36b0a06b08d6b07a6b0686b0556b0426,
        0xb0306b01d6b00b6aff96afe66afd46afc26afb06af9e6af8c6af7a6af686af56,
        0x6af456af336af216af106aefe6aeed6aedb6aeca6aeb86aea76ae966ae856ae7,
        0x46ae636ae526ae416ae306ae1f6ae0e6adfe6aded6addd6adcc6adbc6adab6ad,
        0x9b6ad8b6ad7a6ad6a6ad5a6ad4a6ad3a6ad2a6ad1a6ad0a6acfa6aceb6acdb6a,
        0xccb6acbc6acac6ac9d6ac8d6ac7e6ac6f6ac5f6ac506ac416ac326ac236ac146,
        0xac056abf66abe76abd86abca6abbb6abad6ab9e6ab906ab816ab736ab646ab56,
        0x6ab486ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad86aaca6aabd6aaaf6aaa,
        0x16aa946aa866aa796aa6c6aa5e6aa516aa446aa376aa2a6aa1d6aa106aa036a9,
        0xf66a9e96a9dc6a9d06a9c36a9b66a9aa6a99d6a9916a9846a9786a96c6a9606a,
        0x9536a9476a93b6a92f6a9236a9176a90b6a9006a8f46a8e86a8dc6a8d16a8c56,
        0xa8ba6a8ae6a8a36a8986a88c6a8816a8766a86b6a8606a8556a84a6a83f6a834,
        0x6a8296a81e6a8146a8096a7fe6a7f46a7e96a7df6a7d56a7ca6a7c06a7b66a7a,
        0xc6a7a26a7976a78d6a7846a77a6a7706a7666a75c6a7536a7496a73f6a7366a7,
        0x2c6a7236a7196a7106a7076a6fe6a6f56a6eb6a6e26a6d96a6d06a6c86a6bf6a,
        0x6b66a6ad6a6a46a69c6a6936a68b6a6826a67a6a6716a6696a6616a6596a6516,
        0xa6486a6406a6386a6316a6296a6216a6196a6116a60a6a6026a5fa6a5f36a5ec,
        0x6a5e46a5dd6a5d66a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a59,
        0x06a5896a5826a57c6a5756a56f6a5686a5626a55c6a5556a54f6a5496a5436a5,
        0x3d6a5376a5316a52b6a5256a51f6a51a6a5146a50f6a5096a5036a4fe6a4f96a,
        0x4f36a4ee6a4e96a4e46a4df6a4da6a4d56a4d06a4cb6a4c66a4c16a4bd6a4b86,
        0xa4b36a4af6a4aa6a4a66a4a16a49d6a4996a4956a4916a48c6a4886a4846a481,
        0x6a47d6a4796a4756a4716a46e6a46a6a4676a4636a4606a45c6a4596a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43c6a4396a4366a4346a4316a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bfe75bf875bec75bd975bc075ba175b7c75b5175b2075aea75aae75a6c75a2,
        0x5759d97598875931758d67587775813757ab7573e756ce7565b755e375568754,
        0xea75469753e47535d752d475248751ba75129750977500374f6c74ed574e3c74,
        0xda274d0674c6974bcb74b2d74a8d749ed7494c748aa7480974766746c4746217,
        0x457e744da7443774394742f17424e741ab741087406673fc373f2173e8073ddf,
        0x73d3e73c9d73bfd73b5e73abf73a2173983738e673849737ad7371273677735d,
        0xd73543734aa734127337b732e47324e731b8731247309072ffd72f6a72ed872e,
        0x4772db772d2772c9972c0a72b7d72af072a64729d97294f728c57283c727b472,
        0x72c726a57261f7259a72515724917240e7238c7230a722887220872188721097,
        0x208b7200d71f9071f1471e9871e1d71da271d2971cb071c3771bbf71b4871ad2,
        0x71a5c719e671972718fe7188a71817717a571733716c271652715e2715737150,
        0x47149671428713bb7134f712e3712777120c711a271138710cf7106670ffe70f,
        0x9770f2f70ec970e6370dfd70d9870d3370ccf70c6b70c0870ba670b4370ae270,
        0xa8070a20709bf7095f70900708a170842707e47078770729706cd70670706147,
        0x05b97055e70503704a97044f703f57039c70344702ec702947023c701e57018f,
        0x70138700e27008d700386ffe36ff8f6ff3b6fee76fe946fe416fdee6fd9c6fd4,
        0xa6fcf86fca76fc566fc066fbb66fb666fb166fac76fa786fa2a6f9dc6f98e6f9,
        0x406f8f36f8a66f85a6f80d6f7c26f7766f72b6f6df6f6956f64a6f6006f5b66f,
        0x56d6f5236f4db6f4926f4496f4016f3b96f3726f32b6f2e46f29d6f2576f2106,
        0xf1ca6f1856f13f6f0fa6f0b56f0716f02d6efe86efa56ef616ef1e6eedb6ee98,
        0x6ee556ee136edd16ed8f6ed4e6ed0c6eccb6ec8a6ec4a6ec096ebc96eb896eb4,
        0xa6eb0a6eacb6ea8c6ea4d6ea0e6e9d06e9926e9546e9166e8d96e89c6e85f6e8,
        0x226e7e56e7a96e76d6e7316e6f56e6b96e67e6e6436e6086e5cd6e5936e5586e,
        0x51e6e4e46e4ab6e4716e4386e3fe6e3c56e38d6e3546e31c6e2e36e2ab6e2746,
        0xe23c6e2046e1cd6e1966e15f6e1286e0f26e0bb6e0856e04f6e0196dfe46dfae,
        0x6df796df446df0f6deda6dea56de716de3c6de086ddd46dda16dd6d6dd396dd0,
        0x66dcd36dca06dc6d6dc3a6dc086dbd66dba36db716db3f6db0e6dadc6daab6da,
        0x796da486da176d9e76d9b66d9856d9556d9256d8f56d8c56d8956d8656d8366d,
        0x8076d7d76d7a86d7796d74b6d71c6d6ee6d6bf6d6916d6636d6356d6076d5da6,
        0xd5ac6d57f6d5516d5246d4f76d4ca6d49e6d4716d4456d4186d3ec6d3c06d394,
        0x6d3686d33d6d3116d2e66d2ba6d28f6d2646d2396d20f6d1e46d1b96d18f6d16,
        0x56d13a6d1106d0e76d0bd6d0936d0696d0406d0176cfed6cfc46cf9b6cf736cf,
        0x4a6cf216cef96ced06cea86ce806ce586ce306ce086cde06cdb96cd916cd6a6c,
        0xd436cd1b6ccf46cccd6cca76cc806cc596cc336cc0c6cbe66cbc06cb9a6cb746,
        0xcb4e6cb286cb036cadd6cab86ca926ca6d6ca486ca236c9fe6c9d96c9b56c990,
        0x6c96b6c9476c9236c8fe6c8da6c8b66c8926c86f6c84b6c8276c8046c7e06c7b,
        0xd6c79a6c7776c7546c7316c70e6c6eb6c6c86c6a66c6836c6616c63f6c61d6c5,
        0xfa6c5d86c5b76c5956c5736c5516c5306c50e6c4ed6c4cc6c4ab6c48a6c4696c,
        0x4486c4276c4066c3e56c3c56c3a46c3846c3646c3446c3236c3036c2e36c2c46,
        0xc2a46c2846c2656c2456c2266c2066c1e76c1c86c1a96c18a6c16b6c14c6c12d,
        0x6c10f6c0f06c0d26c0b36c0956c0766c0586c03a6c01c6bffe6bfe06bfc36bfa,
        0x56bf876bf6a6bf4c6bf2f6bf126bef46bed76beba6be9d6be806be646be476be,
        0x2a6be0e6bdf16bdd56bdb86bd9c6bd806bd646bd486bd2c6bd106bcf46bcd86b,
        0xcbc6bca16bc856bc6a6bc4e6bc336bc186bbfd6bbe26bbc76bbac6bb916bb766,
        0xbb5b6bb416bb266bb0c6baf16bad76babd6baa26ba886ba6e6ba546ba3a6ba20,
        0x6ba076b9ed6b9d36b9ba6b9a06b9876b96d6b9546b93b6b9226b9096b8f06b8d,
        0x76b8be6b8a56b88c6b8746b85b6b8426b82a6b8126b7f96b7e16b7c96b7b16b7,
        0x996b7816b7696b7516b7396b7216b70a6b6f26b6da6b6c36b6ac6b6946b67d6b,
        0x6666b64f6b6386b6206b60a6b5f36b5dc6b5c56b5ae6b5986b5816b56b6b5546,
        0xb53e6b5286b5116b4fb6b4e56b4cf6b4b96b4a36b48d6b4786b4626b44c6b436,
        0x6b4216b40b6b3f66b3e16b3cb6b3b66b3a16b38c6b3776b3626b34d6b3386b32,
        0x36b30e6b2fa6b2e56b2d16b2bc6b2a86b2936b27f6b26b6b2576b2426b22e6b2,
        0x1a6b2066b1f26b1df6b1cb6b1b76b1a36b1906b17c6b1696b1556b1426b12f6b,
        0x11c6b1086b0f56b0e26b0cf6b0bc6b0a96b0966b0846b0716b05e6b04c6b0396,
        0xb0276b0146b0026aff06afdd6afcb6afb96afa76af956af836af716af5f6af4d,
        0x6af3c6af2a6af186af076aef56aee46aed26aec16aeb06ae9f6ae8d6ae7c6ae6,
        0xb6ae5a6ae496ae386ae286ae176ae066adf56ade56add46adc46adb36ada36ad,
        0x936ad826ad726ad626ad526ad426ad326ad226ad126ad026acf26ace36acd36a,
        0xcc36acb46aca46ac956ac866ac766ac676ac586ac496ac396ac2a6ac1b6ac0c6,
        0xabfe6abef6abe06abd16abc26abb46aba56ab976ab886ab7a6ab6c6ab5d6ab4f,
        0x6ab416ab336ab256ab176ab096aafb6aaed6aadf6aad16aac36aab66aaa86aa9,
        0xb6aa8d6aa806aa726aa656aa586aa4b6aa3d6aa306aa236aa166aa096a9fc6a9,
        0xef6a9e36a9d66a9c96a9bd6a9b06a9a36a9976a98b6a97e6a9726a9666a9596a,
        0x94d6a9416a9356a9296a91d6a9116a9056a8fa6a8ee6a8e26a8d76a8cb6a8c06,
        0xa8b46a8a96a89d6a8926a8876a87c6a8706a8656a85a6a84f6a8446a8396a82f,
        0x6a8246a8196a80e6a8046a7f96a7ef6a7e46a7da6a7cf6a7c56a7bb6a7b16a7a,
        0x76a79d6a7926a7886a77f6a7756a76b6a7616a7576a74e6a7446a73b6a7316a7,
        0x286a71e6a7156a70c6a7026a6f96a6f06a6e76a6de6a6d56a6cc6a6c36a6ba6a,
        0x6b26a6a96a6a06a6986a68f6a6876a67e6a6766a66d6a6656a65d6a6556a64d6,
        0xa6446a63c6a6346a62d6a6256a61d6a6156a60d6a6066a5fe6a5f76a5ef6a5e8,
        0x6a5e06a5d96a5d26a5cb6a5c46a5bc6a5b56a5ae6a5a76a5a16a59a6a5936a58,
        0xc6a5866a57f6a5786a5726a56b6a5656a55f6a5586a5526a54c6a5466a5406a5,
        0x3a6a5346a52e6a5286a5226a51d6a5176a5116a50c6a5066a5016a4fb6a4f66a,
        0x4f16a4eb6a4e66a4e16a4dc6a4d76a4d26a4cd6a4c86a4c46a4bf6a4ba6a4b66,
        0xa4b16a4ac6a4a86a4a46a49f6a49b6a4976a4936a48e6a48a6a4866a4826a47f,
        0x6a47b6a4776a4736a4706a46c6a4686a4656a4626a45e6a45b6a4586a4546a45,
        0x16a44e6a44b6a4486a4456a4426a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 183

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
        checkHeight grid (reachTick 137 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 183 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 183 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 183 :=
    (Slice.join 140735
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 183 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 183 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 183 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P183
