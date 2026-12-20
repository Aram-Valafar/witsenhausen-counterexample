import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffc75ff275fe075fc875fa875f8275f5575f2275ee875ea875e6275e1,
        0x675dc475d6c75d0f75cac75c4575bd875b6775af275a78759fa75979758f3758,
        0x6a757de7574f756bd7562875590754f77545b753bd7531e7527c751d97513475,
        0x08e74fe874f4074e9774ded74d4374c9874bec74b4074a94749e77493b7488d7,
        0x47e17473474687745db7452e74482743d67432b74280741d57412b7408173fd8,
        0x73f2f73e8773de073d3973c9373bee73b4973aa573a027395f738bd7381c7377,
        0xc736dc7363e735a07350273466733cb7333073296731fd73165730cd7303672f,
        0xa172f0c72e7872de472d5272cc072c2f72b9f72b1072a81729f472967728db72,
        0x850727c57273b726b37262a725a37251d72497724127238d7230a72287722057,
        0x218472103720837200471f8671f0871e8b71e0f71d9371d1871c9e71c2471bab,
        0x71b3371abb71a45719ce71959718e47186f717fc7178871716716a471633715c,
        0x271552714e37147471405713987132b712be71252711e77117c71111710a8710,
        0x3e70fd670f6d70f0670e9f70e3870dd270d6c70d0770ca370c3f70bdb70b7870,
        0xb1670ab370a52709f17099070930708d07087170812707b470756706f87069b7,
        0x063f705e2705877052b704d0704767041c703c27036970310702b87026070208,
        0x701b17015a70104700ae70058700036ffae6ff596ff056feb16fe5e6fe0b6fdb,
        0x86fd666fd146fcc26fc716fc206fbd06fb7f6fb2f6fae06fa916fa426f9f36f9,
        0xa56f9576f90a6f8bc6f86f6f8236f7d66f78a6f73f6f6f36f6a86f65e6f6136f,
        0x5c96f57f6f5366f4ec6f4a36f45b6f4126f3ca6f3826f33b6f2f36f2ac6f2666,
        0xf21f6f1d96f1936f14e6f1086f0c36f07e6f03a6eff56efb16ef6e6ef2a6eee7,
        0x6eea46ee616ee1e6eddc6ed9a6ed586ed176ecd66ec946ec546ec136ebd36eb9,
        0x36eb536eb136ead46ea946ea556ea176e9d86e99a6e95c6e91e6e8e06e8a36e8,
        0x666e8296e7ec6e7af6e7736e7376e6fb6e6bf6e6846e6496e60e6e5d36e5986e,
        0x55d6e5236e4e96e4af6e4766e43c6e4036e3ca6e3916e3586e3206e2e76e2af6,
        0xe2776e23f6e2086e1d06e1996e1626e12b6e0f56e0be6e0886e0526e01c6dfe6,
        0x6dfb06df7b6df466df106dedc6dea76de726de3e6de0a6ddd56dda26dd6e6dd3,
        0xa6dd076dcd46dca16dc6e6dc3b6dc086dbd66dba46db716db3f6db0e6dadc6da,
        0xaa6da796da486da176d9e66d9b56d9856d9546d9246d8f46d8c46d8946d8646d,
        0x8356d8056d7d66d7a76d7786d7496d71a6d6ec6d6bd6d68f6d6616d6336d6056,
        0xd5d86d5aa6d57d6d54f6d5226d4f56d4c86d49b6d46f6d4426d4166d3ea6d3bd,
        0x6d3926d3666d33a6d30e6d2e36d2b86d28c6d2616d2366d20b6d1e16d1b66d18,
        0xc6d1616d1376d10d6d0e36d0b96d0906d0666d03c6d0136cfea6cfc16cf986cf,
        0x6f6cf466cf1d6cef56cecc6cea46ce7c6ce546ce2c6ce046cddc6cdb56cd8d6c,
        0xd666cd3e6cd176ccf06ccc96cca26cc7b6cc556cc2e6cc086cbe26cbbb6cb956,
        0xcb6f6cb496cb246cafe6cad86cab36ca8e6ca686ca436ca1e6c9f96c9d46c9b0,
        0x6c98b6c9666c9426c91e6c8f96c8d56c8b16c88d6c8696c8466c8226c7fe6c7d,
        0xb6c7b86c7946c7716c74e6c72b6c7086c6e66c6c36c6a06c67e6c65b6c6396c6,
        0x176c5f56c5d36c5b16c58f6c56d6c54c6c52a6c5096c4e76c4c66c4a56c4846c,
        0x4636c4426c4216c4006c3e06c3bf6c39f6c37e6c35e6c33e6c31e6c2fd6c2de6,
        0xc2be6c29e6c27e6c25f6c23f6c2206c2006c1e16c1c26c1a36c1846c1656c146,
        0x6c1276c1086c0ea6c0cb6c0ad6c08f6c0706c0526c0346c0166bff86bfda6bfb,
        0xc6bf9f6bf816bf646bf466bf296bf0b6beee6bed16beb46be976be7a6be5d6be,
        0x406be246be076bdeb6bdce6bdb26bd966bd796bd5d6bd416bd256bd096bced6b,
        0xcd26bcb66bc9a6bc7f6bc636bc486bc2d6bc126bbf66bbdb6bbc06bba56bb8a6,
        0xbb706bb556bb3a6bb206bb056baeb6bad06bab66ba9c6ba826ba686ba4e6ba34,
        0x6ba1a6ba006b9e66b9cd6b9b36b99a6b9806b9676b94e6b9346b91b6b9026b8e,
        0x96b8d06b8b76b89e6b8866b86d6b8546b83c6b8236b80b6b7f36b7da6b7c26b7,
        0xaa6b7926b77a6b7626b74a6b7326b71b6b7036b6eb6b6d46b6bc6b6a56b68e6b,
        0x6766b65f6b6486b6316b61a6b6036b5ec6b5d56b5bf6b5a86b5916b57b6b5646,
        0xb54e6b5376b5216b50b6b4f56b4df6b4c96b4b36b49d6b4876b4716b45b6b446,
        0x6b4306b41b6b4056b3f06b3da6b3c56b3b06b39b6b3856b3706b35b6b3476b33,
        0x26b31d6b3086b2f36b2df6b2ca6b2b66b2a16b28d6b2796b2646b2506b23c6b2,
        0x286b2146b2006b1ec6b1d86b1c56b1b16b19d6b18a6b1766b1636b14f6b13c6b,
        0x1296b1156b1026b0ef6b0dc6b0c96b0b66b0a36b0906b07e6b06b6b0586b0466,
        0xb0336b0216b00e6affc6afea6afd76afc56afb36afa16af8f6af7d6af6b6af59,
        0x6af476af366af246af126af016aeef6aede6aecd6aebb6aeaa6ae996ae886ae7,
        0x66ae656ae546ae436ae336ae226ae116ae006adf06addf6adce6adbe6adae6ad,
        0x9d6ad8d6ad7d6ad6c6ad5c6ad4c6ad3c6ad2c6ad1c6ad0c6acfd6aced6acdd6a,
        0xccd6acbe6acae6ac9f6ac8f6ac806ac716ac616ac526ac436ac346ac256ac166,
        0xac076abf86abe96abda6abcc6abbd6abae6aba06ab916ab836ab756ab666ab58,
        0x6ab4a6ab3b6ab2d6ab1f6ab116ab036aaf56aae86aada6aacc6aabe6aab16aaa,
        0x36aa966aa886aa7b6aa6d6aa606aa536aa456aa386aa2b6aa1e6aa116aa046a9,
        0xf76a9ea6a9de6a9d16a9c46a9b86a9ab6a99f6a9926a9866a9796a96d6a9616a,
        0x9556a9486a93c6a9306a9246a9186a90d6a9016a8f56a8e96a8de6a8d26a8c66,
        0xa8bb6a8af6a8a46a8996a88d6a8826a8776a86c6a8616a8566a84b6a8406a835,
        0x6a82a6a81f6a8156a80a6a7ff6a7f56a7ea6a7e06a7d66a7cb6a7c16a7b76a7a,
        0xd6a7a26a7986a78e6a7846a77a6a7716a7676a75d6a7536a74a6a7406a7376a7,
        0x2d6a7246a71a6a7116a7086a6fe6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b76a6ae6a6a56a69c6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a61a6a6126a60a6a6036a5fb6a5f36a5ec,
        0x6a5e56a5dd6a5d66a5cf6a5c86a5c06a5b96a5b26a5ab6a5a46a59e6a5976a59,
        0x06a5896a5836a57c6a5756a56f6a5696a5626a55c6a5566a54f6a5496a5436a5,
        0x3d6a5376a5316a52b6a5266a5206a51a6a5146a50f6a5096a5046a4fe6a4f96a,
        0x4f46a4ee6a4e96a4e46a4df6a4da6a4d56a4d06a4cb6a4c66a4c16a4bd6a4b86,
        0xa4b36a4af6a4aa6a4a66a4a26a49d6a4996a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4756a4726a46e6a46a6a4676a4636a4606a45d6a4596a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43c6a4396a4366a4346a4316a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffe75ff775fe975fd475fb875f9575f6c75f3c75f0575ec875e8575e3c75de,
        0xd75d9875d3d75cdd75c7875c0e75ba075b2c75ab575a39759b975936758ae758,
        0x24757967570675672755dc75543754a97540c7536d752cc7522a75186750e175,
        0x03b74f9374eeb74e4174d9774ced74c4174b9674ae974a3d74990748e4748377,
        0x478a746dd7463074584744d87442c74380742d57422a74180740d67402c73f83,
        0x73edb73e3373d8c73ce673c4073b9b73af773a53739b07390e7386c737cc7372,
        0xc7368d735ee73551734b4734187337d732e373249731b0731197308172feb72f,
        0x5672ec172e2e72d9b72d0972c7772be772b5772ac872a3a729ad729217289572,
        0x80a72780726f77266e725e672560724d972454723cf7234b722c872246721c47,
        0x2143720c37204371fc571f4771ec971e4d71dd171d5571cdb71c6171be871b6f,
        0x71af771a8071a09719937191e718a971835717c27174f716dd7166b715fa7158,
        0xa7151a714ab7143c713ce71361712f4712887121c711b171146710dc71073710,
        0x0a70fa170f3a70ed270e6b70e0570d9f70d3a70cd570c7170c0d70baa70b4770,
        0xae470a8370a21709c07096070900708a070841707e37078470727706ca7066d7,
        0x0610705b470559704fe704a370449703ef703967033d702e47028c70234701dd,
        0x701867012f700d9700837002d6ffd86ff846ff2f6fedb6fe886fe346fde26fd8,
        0xf6fd3d6fceb6fc9a6fc496fbf86fba76fb576fb086fab86fa696fa1a6f9cc6f9,
        0x7e6f9306f8e36f8966f8496f7fd6f7b06f7656f7196f6ce6f6836f6386f5ee6f,
        0x5a46f55a6f5116f4c86f47f6f4366f3ee6f3a66f35e6f3176f2d06f2896f2426,
        0xf1fc6f1b66f1706f12b6f0e66f0a16f05c6f0186efd36ef8f6ef4c6ef086eec5,
        0x6ee826ee406edfd6edbb6ed796ed386ecf66ecb56ec746ec336ebf36ebb36eb7,
        0x36eb336eaf36eab46ea756ea366e9f76e9b96e97b6e93d6e8ff6e8c26e8846e8,
        0x476e80a6e7ce6e7916e7556e7196e6dd6e6a26e6666e62b6e5f06e5b56e57b6e,
        0x5406e5066e4cc6e4926e4596e41f6e3e66e3ad6e3746e33c6e3036e2cb6e2936,
        0xe25b6e2236e1ec6e1b56e17e6e1476e1106e0d96e0a36e06d6e0376e0016dfcb,
        0x6df956df606df2b6def66dec16de8c6de586de246ddef6ddbc6dd886dd546dd2,
        0x16dced6dcba6dc876dc546dc226dbef6dbbd6db8a6db586db276daf56dac36da,
        0x926da616da2f6d9fe6d9ce6d99d6d96c6d93c6d90c6d8dc6d8ac6d87c6d84c6d,
        0x81d6d7ee6d7be6d78f6d7616d7326d7036d6d56d6a66d6786d64a6d61c6d5ee6,
        0xd5c16d5936d5666d5396d50c6d4df6d4b26d4856d4586d42c6d4006d3d46d3a7,
        0x6d37c6d3506d3246d2f96d2cd6d2a26d2776d24c6d2216d1f66d1cb6d1a16d17,
        0x76d14c6d1226d0f86d0ce6d0a46d07b6d0516d0286cffe6cfd56cfac6cf836cf,
        0x5a6cf326cf096cee16ceb86ce906ce686ce406ce186cdf06cdc86cda16cd796c,
        0xd526cd2b6cd046ccdd6ccb66cc8f6cc686cc426cc1b6cbf56cbce6cba86cb826,
        0xcb5c6cb366cb116caeb6cac66caa06ca7b6ca566ca316ca0c6c9e76c9c26c99d,
        0x6c9796c9546c9306c90b6c8e76c8c36c89f6c87b6c8586c8346c8106c7ed6c7c,
        0x96c7a66c7836c7606c73d6c71a6c6f76c6d46c6b26c68f6c66d6c64a6c6286c6,
        0x066c5e46c5c26c5a06c57e6c55d6c53b6c5196c4f86c4d76c4b56c4946c4736c,
        0x4526c4316c4116c3f06c3cf6c3af6c38e6c36e6c34e6c32e6c30d6c2ed6c2ce6,
        0xc2ae6c28e6c26e6c24f6c22f6c2106c1f16c1d16c1b26c1936c1746c1556c137,
        0x6c1186c0f96c0db6c0bc6c09e6c07f6c0616c0436c0256c0076bfe96bfcb6bfa,
        0xe6bf906bf726bf556bf376bf1a6befd6bee06bec26bea56be896be6c6be4f6be,
        0x326be166bdf96bddc6bdc06bda46bd876bd6b6bd4f6bd336bd176bcfb6bce06b,
        0xcc46bca86bc8d6bc716bc566bc3a6bc1f6bc046bbe96bbce6bbb36bb986bb7d6,
        0xbb626bb486bb2d6bb126baf86bade6bac36baa96ba8f6ba756ba5b6ba416ba27,
        0x6ba0d6b9f36b9da6b9c06b9a66b98d6b9746b95a6b9416b9286b90f6b8f66b8d,
        0xd6b8c46b8ab6b8926b8796b8616b8486b8306b8176b7ff6b7e76b7ce6b7b66b7,
        0x9e6b7866b76e6b7566b73e6b7276b70f6b6f76b6e06b6c86b6b16b6996b6826b,
        0x66b6b6546b63d6b6266b60f6b5f86b5e16b5ca6b5b36b59d6b5866b5706b5596,
        0xb5436b52c6b5166b5006b4ea6b4d46b4be6b4a86b4926b47c6b4666b4516b43b,
        0x6b4256b4106b3fa6b3e56b3d06b3ba6b3a56b3906b37b6b3666b3516b33c6b32,
        0x76b3136b2fe6b2e96b2d56b2c06b2ac6b2976b2836b26f6b25a6b2466b2326b2,
        0x1e6b20a6b1f66b1e26b1ce6b1bb6b1a76b1936b1806b16c6b1596b1466b1326b,
        0x11f6b10c6b0f96b0e66b0d26b0c06b0ad6b09a6b0876b0746b0626b04f6b03c6,
        0xb02a6b0176b0056aff36afe06afce6afbc6afaa6af986af866af746af626af50,
        0x6af3f6af2d6af1b6af0a6aef86aee76aed56aec46aeb36aea16ae906ae7f6ae6,
        0xe6ae5d6ae4c6ae3b6ae2a6ae196ae096adf86ade76add76adc66adb66ada56ad,
        0x956ad856ad756ad646ad546ad446ad346ad246ad146ad046acf56ace56acd56a,
        0xcc66acb66aca76ac976ac886ac786ac696ac5a6ac4b6ac3b6ac2c6ac1d6ac0e6,
        0xabff6abf16abe26abd36abc46abb66aba76ab996ab8a6ab7c6ab6d6ab5f6ab51,
        0x6ab436ab346ab266ab186ab0a6aafc6aaee6aae16aad36aac56aab76aaaa6aa9,
        0xc6aa8f6aa816aa746aa676aa596aa4c6aa3f6aa326aa256aa186aa0b6a9fe6a9,
        0xf16a9e46a9d76a9cb6a9be6a9b16a9a56a9986a98c6a9806a9736a9676a95b6a,
        0x94f6a9426a9366a92a6a91e6a9126a9076a8fb6a8ef6a8e36a8d86a8cc6a8c16,
        0xa8b56a8aa6a89e6a8936a8886a87d6a8716a8666a85b6a8506a8456a83a6a830,
        0x6a8256a81a6a80f6a8056a7fa6a7f06a7e56a7db6a7d06a7c66a7bc6a7b26a7a,
        0x76a79d6a7936a7896a77f6a7756a76c6a7626a7586a74e6a7456a73b6a7326a7,
        0x286a71f6a7166a70c6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a6bb6a,
        0x6b26a6a96a6a16a6986a6906a6876a67f6a6766a66e6a6666a65d6a6556a64d6,
        0xa6456a63d6a6356a62d6a6256a61d6a6166a60e6a6066a5ff6a5f76a5f06a5e8,
        0x6a5e16a5da6a5d26a5cb6a5c46a5bd6a5b66a5af6a5a86a5a16a59a6a5936a58,
        0xd6a5866a57f6a5796a5726a56c6a5656a55f6a5596a5536a54c6a5466a5406a5,
        0x3a6a5346a52e6a5286a5236a51d6a5176a5126a50c6a5066a5016a4fc6a4f66a,
        0x4f16a4ec6a4e76a4e16a4dc6a4d76a4d26a4cd6a4c96a4c46a4bf6a4ba6a4b66,
        0xa4b16a4ad6a4a86a4a46a49f6a49b6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4776a4736a4706a46c6a4696a4656a4626a45e6a45b6a4586a4546a45,
        0x16a44e6a44b6a4486a4456a4426a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 184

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
        checkHeight grid (reachTick 137 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 184 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 184 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 184 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P184
