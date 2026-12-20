import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbb17dac87d9537d7657d5167d2877cfb77cccc7c9cb7c6c07c3b47c0b,
        0x47bdbd7bad37b7f87b5327b27d7afdd7ad4e7aad07a8667a60e7a3c67a18c79f,
        0x6479d4b79b3f79942797517956d79396791ca7900878e5378ca578b037896a78,
        0x7d978651784d178359781e97808177f1f77dc377c6f77b21779d877896777597,
        0x7622774f0773c37729b771787705976f3f76e2976d1876c0b76b02769fc768fa,
        0x767fc767027660a7651776426763397624f761687608375fa275ec375de875d0,
        0xe75c3875b6475a92759c3758f67582c757647569e755da75518754597539b752,
        0xdf752267516e750b87500474f5274ea174df274d4574c9a74bf074b4874aa174,
        0x9fc74958748b67481674776746d97463c745a1745077446f743d874342742ad7,
        0x421a74187740f67406773fd873f4a73ebe73e3373da873d1f73c9773c1073b8a,
        0x73b0573a80739fd7397b738fa7387a737fa7377c736fe73681736067358b7351,
        0x0734977341f733a773330732ba73245731d07315c730e9730777300672f9572f,
        0x2572eb572e4772dd972d6b72cff72c9372c2872bbd72b5372ae972a8172a1972,
        0x9b17294a728e47287e72819727b472750726ed7268a72628725c672565725047,
        0x24a472444723e57238772329722cb7226e72212721b67215a720ff720a47204a,
        0x71ff071f9771f3e71ee671e8e71e3771de071d8971d3371cde71c8871c3371bd,
        0xf71b8b71b3771ae471a9171a3f719ed7199b7194a718f9718a97185971809717,
        0xba7176b7171c716ce7168071633715e5715997154c71500714b4714697141e71,
        0x3d3713887133e712f4712ab7126271219711d07118871140710f9710b17106a7,
        0x102470fdd70f9770f5170f0c70ec770e8270e3d70df970db570d7170d2d70cea,
        0x70ca770c6470c2270be070b9e70b5c70b1b70ada70a9970a5870a18709d87099,
        0x87095870919708da7089b7085c7081e707e0707a27076470727706e9706ac706,
        0x7070633705f7705bb7057f7054370508704cd70492704577041d703e2703a870,
        0x36e70335702fb702c2702897025070217701df701a77016f70137700ff700c87,
        0x009170059700236ffec6ffb56ff7f6ff496ff136fedd6fea86fe736fe3d6fe08,
        0x6fdd46fd9f6fd6b6fd366fd026fcce6fc9b6fc676fc346fc006fbcd6fb9a6fb6,
        0x86fb356fb036fad16fa9f6fa6d6fa3b6fa0a6f9d86f9a76f9766f9456f9146f8,
        0xe46f8b36f8836f8536f8236f7f36f7c46f7946f7656f7366f7076f6d86f6a96f,
        0x67a6f64c6f61e6f5f06f5c26f5946f5666f5386f50b6f4de6f4b16f4846f4576,
        0xf42a6f3fe6f3d16f3a56f3796f34d6f3216f2f56f2c96f29e6f2736f2476f21c,
        0x6f1f16f1c66f19c6f1716f1476f11c6f0f26f0c86f09e6f0756f04b6f0216eff,
        0x86efcf6efa56ef7c6ef536ef2b6ef026eed96eeb16ee896ee616ee386ee106ed,
        0xe96edc16ed996ed726ed4a6ed236ecfc6ecd56ecae6ec876ec616ec3a6ec146e,
        0xbed6ebc76eba16eb7b6eb556eb2f6eb096eae46eabe6ea996ea746ea4f6ea2a6,
        0xea056e9e06e9bb6e9966e9726e94e6e9296e9056e8e16e8bd6e8996e8756e852,
        0x6e82e6e80b6e7e76e7c46e7a16e77e6e75b6e7386e7156e6f26e6d06e6ad6e68,
        0xb6e6686e6466e6246e6026e5e06e5be6e59d6e57b6e55a6e5386e5176e4f66e4,
        0xd46e4b36e4926e4716e4516e4306e40f6e3ef6e3ce6e3ae6e38e6e36e6e34e6e,
        0x32e6e30e6e2ee6e2ce6e2af6e28f6e2706e2506e2316e2126e1f36e1d46e1b56,
        0xe1966e1776e1586e13a6e11b6e0fd6e0de6e0c06e0a26e0846e0666e0486e02a,
        0x6e00c6dfef6dfd16dfb46df966df796df5c6df3e6df216df046dee76deca6dea,
        0xe6de916de746de586de3b6de1f6de036dde66ddca6ddae6dd926dd766dd5a6dd,
        0x3e6dd236dd076dcec6dcd06dcb56dc996dc7e6dc636dc486dc2d6dc126dbf76d,
        0xbdc6dbc16dba76db8c6db726db576db3d6db236db086daee6dad46daba6daa06,
        0xda866da6d6da536da396da206da066d9ed6d9d36d9ba6d9a16d9886d96f6d956,
        0x6d93d6d9246d90b6d8f26d8da6d8c16d8a86d8906d8786d85f6d8476d82f6d81,
        0x76d7ff6d7e76d7cf6d7b76d79f6d7876d7706d7586d7416d7296d7126d6fa6d6,
        0xe36d6cc6d6b56d69e6d6876d6706d6596d6426d62c6d6156d5fe6d5e86d5d16d,
        0x5bb6d5a46d58e6d5786d5626d54c6d5366d5206d50a6d4f46d4de6d4c86d4b36,
        0xd49d6d4886d4726d45d6d4476d4326d41d6d4086d3f36d3de6d3c96d3b46d39f,
        0x6d38a6d3756d3616d34c6d3376d3236d30f6d2fa6d2e66d2d26d2bd6d2a96d29,
        0x56d2816d26d6d2596d2466d2326d21e6d20a6d1f76d1e36d1d06d1bc6d1a96d1,
        0x966d1826d16f6d15c6d1496d1366d1236d1106d0fd6d0eb6d0d86d0c56d0b36d,
        0x0a06d08e6d07b6d0696d0566d0446d0326d0206d00e6cffc6cfea6cfd86cfc66,
        0xcfb46cfa26cf916cf7f6cf6d6cf5c6cf4a6cf396cf286cf166cf056cef46cee3,
        0x6ced26cec16ceb06ce9f6ce8e6ce7d6ce6c6ce5b6ce4b6ce3a6ce2a6ce196ce0,
        0x96cdf86cde86cdd86cdc86cdb76cda76cd976cd876cd776cd676cd586cd486cd,
        0x386cd286cd196cd096ccfa6ccea6ccdb6cccc6ccbc6ccad6cc9e6cc8f6cc806c,
        0xc716cc626cc536cc446cc356cc266cc186cc096cbfa6cbec6cbdd6cbcf6cbc06,
        0xcbb26cba46cb966cb876cb796cb6b6cb5d6cb4f6cb416cb336cb266cb186cb0a,
        0x6cafc6caef6cae16cad46cac66cab96caac6ca9e6ca916ca846ca776ca6a6ca5,
        0xd6ca506ca436ca366ca296ca1c6ca0f6ca036c9f66c9ea6c9dd6c9d16c9c46c9,
        0xb86c9ab6c99f6c9936c9876c97b6c96f6c9636c9576c94b6c93f6c9336c9276c,
        0x91c6c9106c9046c8f96c8ed6c8e26c8d76c8cb6c8c06c8b56c8aa6c89e6c8936,
        0xc8886c87d6c8726c8686c85d6c8526c8476c83d6c8326c8276c81d6c8126c808,
        0x6c7fe6c7f36c7e96c7df6c7d56c7ca6c7c06c7b66c7ac6c7a36c7996c78f6c78,
        0x56c77b6c7726c7686c75f6c7556c74c6c7426c7396c7306c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cd6c6c46c6bb6c6b36c6aa6c6a26c,
        0x6996c6916c6896c6806c6786c6706c6686c6606c6586c6506c6486c6406c6386,
        0xc6306c6296c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e66c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5866c57,
        0xf6c5796c5726c56c6c5666c5606c5596c5536c54d6c5476c5416c53b6c5366c5,
        0x306c52a6c5246c51f6c5196c5146c50e6c5096c5036c4fe6c4f96c4f46c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4936c48e6c48b6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4566c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dbd87db3b7da0b7d8587d6387d3c77d1167ce387cb427c83c7c5317c22b7bf2,
        0xf7bc3f7b95d7b68d7b3d07b1267ae8f7ac087a9957a7347a4e47a2a47a07379e,
        0x5379c4179a3d798467965c7947e792ad790e678f2b78d7978bd278a347889f78,
        0x7137858f784137829f7813377fce77e6f77d1777bc677a7b77936777f6776bc7,
        0x7587774587732e77208770e776fcb76eb376da076c9076b8576a7e7697a7687a,
        0x7677e76685765907649e763af762c3761da760f57601275f3275e5575d7a75ca,
        0x275bcd75afa75a2a7595c75891757c7757007563b75579754b8753f97533d752,
        0x82751c9751137505e74faa74ef974e4974d9b74cef74c4574b9c74af474a4e74,
        0x9aa7490774866747c6747277468a745ee74554744bb744237438c742f7742637,
        0x41d07413f740ae7401f73f9173f0473e7873ded73d6373cdb73c5373bcc73b47,
        0x73ac273a3f739bc7393a738b97383a737bb7373d736bf73643735c87354d734d,
        0x47345b733e37336b732f57327f7320a7319673123730b07303e72fcd72f5d72e,
        0xed72e7e72e1072da272d3572cc972c5d72bf272b8872b1e72ab572a4c729e572,
        0x97d72917728b17284b727e7727827271f726bb72659725f77259572534724d47,
        0x247472415723b672358722fa7229d72240721e3721887212c720d1720777201d,
        0x71fc471f6b71f1271eba71e6271e0b71db471d5e71d0871cb371c5e71c0971bb,
        0x571b6171b0e71abb71a6871a16719c47197371922718d17188171831717e1717,
        0x9271743716f5716a7716597160c715bf7157271526714da7148e71443713f871,
        0x3ad7136371319712d0712867123d711f5711ac711647111c710d57108e710477,
        0x100070fba70f7470f2f70ee970ea470e5f70e1b70dd770d9370d4f70d0c70cc8,
        0x70c8670c4370c0170bbf70b7d70b3b70afa70ab970a7870a38709f8709b87097,
        0x870938708f9708ba7087b7083d707ff707c1707837074570708706cb7068e706,
        0x5170615705d97059d7056170526704ea704af704747043a703ff703c57038b70,
        0x35170318702df702a57026c70234701fb701c37018b701537011b700e3700ac7,
        0x00757003e700076ffd16ff9a6ff646ff2e6fef86fec36fe8d6fe586fe236fdee,
        0x6fdb96fd856fd506fd1c6fce86fcb46fc816fc4d6fc1a6fbe76fbb46fb816fb4,
        0xe6fb1c6faea6fab86fa866fa546fa226f9f16f9c06f98e6f95d6f92d6f8fc6f8,
        0xcc6f89b6f86b6f83b6f80b6f7db6f7ac6f77c6f74d6f71e6f6ef6f6c06f6926f,
        0x6636f6356f6076f5d96f5ab6f57d6f54f6f5226f4f46f4c76f49a6f46d6f4406,
        0xf4146f3e76f3bb6f38f6f3636f3376f30b6f2df6f2b46f2886f25d6f2326f207,
        0x6f1dc6f1b16f1866f15c6f1326f1076f0dd6f0b36f0896f0606f0366f00d6efe,
        0x36efba6ef916ef686ef3f6ef166eeee6eec56ee9d6ee756ee4c6ee246edfd6ed,
        0xd56edad6ed866ed5e6ed376ed106ece86ecc26ec9b6ec746ec4d6ec276ec006e,
        0xbda6ebb46eb8e6eb686eb426eb1c6eaf76ead16eaac6ea866ea616ea3c6ea176,
        0xe9f26e9cd6e9a96e9846e9606e93b6e9176e8f36e8cf6e8ab6e8876e8636e840,
        0x6e81c6e7f96e7d66e7b26e78f6e76c6e7496e7266e7046e6e16e6be6e69c6e67,
        0xa6e6576e6356e6136e5f16e5cf6e5ae6e58c6e56a6e5496e5276e5066e4e56e4,
        0xc46e4a36e4826e4616e4406e4206e3ff6e3df6e3be6e39e6e37e6e35e6e33e6e,
        0x31e6e2fe6e2de6e2be6e29f6e27f6e2606e2416e2216e2026e1e36e1c46e1a56,
        0xe1866e1686e1496e12a6e10c6e0ee6e0cf6e0b16e0936e0756e0576e0396e01b,
        0x6dffe6dfe06dfc26dfa56df886df6a6df4d6df306df136def66ded96debc6de9,
        0xf6de836de666de496de2d6de116ddf46ddd86ddbc6dda06dd846dd686dd4c6dd,
        0x316dd156dcf96dcde6dcc26dca76dc8c6dc716dc556dc3a6dc1f6dc046dbea6d,
        0xbcf6dbb46db996db7f6db646db4a6db306db156dafb6dae16dac76daad6da936,
        0xda796da606da466da2c6da136d9f96d9e06d9c76d9ad6d9946d97b6d9626d949,
        0x6d9306d9176d8ff6d8e66d8cd6d8b56d89c6d8846d86b6d8536d83b6d8236d80,
        0xb6d7f36d7db6d7c36d7ab6d7936d77c6d7646d74c6d7356d71d6d7066d6ef6d6,
        0xd86d6c06d6a96d6926d67b6d6646d64e6d6376d6206d60a6d5f36d5dc6d5c66d,
        0x5b06d5996d5836d56d6d5576d5416d52b6d5156d4ff6d4e96d4d36d4be6d4a86,
        0xd4926d47d6d4676d4526d43d6d4286d4126d3fd6d3e86d3d36d3be6d3a96d394,
        0x6d3806d36b6d3566d3426d32d6d3196d3046d2f06d2dc6d2c86d2b36d29f6d28,
        0xb6d2776d2636d24f6d23c6d2286d2146d2016d1ed6d1da6d1c66d1b36d19f6d1,
        0x8c6d1796d1666d1536d1406d12d6d11a6d1076d0f46d0e16d0cf6d0bc6d0a96d,
        0x0976d0846d0726d0606d04d6d03b6d0296d0176d0056cff36cfe16cfcf6cfbd6,
        0xcfab6cf996cf886cf766cf656cf536cf426cf306cf1f6cf0e6cefc6ceeb6ceda,
        0x6cec96ceb86cea76ce966ce856ce756ce646ce536ce436ce326ce216ce116ce0,
        0x16cdf06cde06cdd06cdc06cdaf6cd9f6cd8f6cd7f6cd6f6cd606cd506cd406cd,
        0x306cd216cd116cd026ccf26cce36ccd36ccc46ccb56cca56cc966cc876cc786c,
        0xc696cc5a6cc4b6cc3c6cc2e6cc1f6cc106cc026cbf36cbe46cbd66cbc86cbb96,
        0xcbab6cb9d6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1f6cb116cb03,
        0x6caf66cae86cada6cacd6cac06cab26caa56ca986ca8a6ca7d6ca706ca636ca5,
        0x66ca496ca3c6ca2f6ca236ca166ca096c9fc6c9f06c9e36c9d76c9ca6c9be6c9,
        0xb26c9a56c9996c98d6c9816c9756c9696c95d6c9516c9456c9396c92d6c9226c,
        0x9166c90a6c8ff6c8f36c8e86c8dc6c8d16c8c66c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84d6c8426c8376c82d6c8226c8186c80d6c803,
        0x6c7f86c7ee6c7e46c7da6c7d06c7c56c7bb6c7b16c7a76c79e6c7946c78a6c78,
        0x06c7776c76d6c7636c75a6c7506c7476c73e6c7346c72b6c7226c7196c70f6c7,
        0x066c6fd6c6f46c6eb6c6e36c6da6c6d16c6c86c6c06c6b76c6ae6c6a66c69e6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62d6c6256c61d6c6166c60e6c6076c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b16c5aa6c5a36c59d6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4916c48d6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4686c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 215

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
        checkHeight grid (reachTick 145 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 215 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 215 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 215 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 215 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P215
