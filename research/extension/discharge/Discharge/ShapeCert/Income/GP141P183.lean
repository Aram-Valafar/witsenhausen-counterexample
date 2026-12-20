import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfe75bf775bed75bde75bca75bb375b9775b7875b5475b2c75b0075ad,
        0x175a9e75a6775a2c759ee759ac759677591e758d27588475832757dd75785757,
        0x2b756ce7566f7560d755a875541754d97546e754017539375322752b07523c75,
        0x1c775150750d87505e74fe374f6874eeb74e6d74dee74d6f74cee74c6d74beb7,
        0x4b6874ae574a62749de74959748d47484f747ca74744746bf74639745b27452c,
        0x744a6744207439a743147428e7420874182740fc7407773ff273f6c73ee873e6,
        0x373ddf73d5b73cd773c5473bd173b4e73acc73a4a739c873947738c673846737,
        0xc673747736c873649735cb7354d734d073454733d77335c732e073265731eb73,
        0x171730f87307f7300772f8f72f1872ea172e2b72db572d3f72ccb72c5672be37,
        0x2b6f72afc72a8a72a18729a772936728c672856727e7727787270a7269c7262f,
        0x725c272556724ea7247f72414723aa72340722d77226e722057219d72136720c,
        0xf720687200271f9d71f3871ed371e6f71e0b71da771d4571ce271c8071c1f71b,
        0xbd71b5d71afc71a9d71a3d719de7198071922718c4718677180a717ad7175171,
        0x6f57169a7163f715e57158b71531714d87147f71426713ce713767131f712c87,
        0x12717121b711c5711707111a710c6710717101d70fc970f7670f2370ed070e7e,
        0x70e2c70dda70d8970d3870ce770c9770c4770bf770ba870b5970b0a70abc70a6,
        0xe70a20709d37098570939708ec708a07085470808707bd7077270727706dd706,
        0x937064970600705b67056d70525704dc704947044c70405703be703777033070,
        0x2e9702a37025d70217701d27018d7014870103700bf7007b700376fff36ffb06,
        0xff6d6ff2a6fee86fea56fe636fe216fde06fd9e6fd5d6fd1c6fcdb6fc9b6fc5b,
        0x6fc1b6fbdb6fb9b6fb5c6fb1d6fade6fa9f6fa616fa236f9e56f9a76f96a6f92,
        0xc6f8ef6f8b26f8766f8396f7fd6f7c16f7856f7496f70e6f6d36f6986f65d6f6,
        0x226f5e86f5ad6f5736f53a6f5006f4c66f48d6f4546f41b6f3e36f3aa6f3726f,
        0x33a6f3026f2ca6f2936f25b6f2246f1ed6f1b66f1806f1496f1136f0dd6f0a76,
        0xf0716f03b6f0066efd16ef9c6ef676ef326eefd6eec96ee956ee616ee2d6edf9,
        0x6edc66ed926ed5f6ed2c6ecf96ecc66ec946ec616ec2f6ebfd6ebcb6eb996eb6,
        0x86eb366eb056ead46eaa36ea726ea416ea106e9e06e9b06e9806e9506e9206e8,
        0xf06e8c06e8916e8626e8336e8046e7d56e7a66e7786e7496e71b6e6ed6e6bf6e,
        0x6916e6636e6366e6086e5db6e5ae6e5816e5546e5276e4fb6e4ce6e4a26e4756,
        0xe4496e41d6e3f26e3c66e39a6e36f6e3436e3186e2ed6e2c26e2976e26d6e242,
        0x6e2186e1ed6e1c36e1996e16f6e1456e11b6e0f26e0c86e09f6e0766e04d6e02,
        0x46dffb6dfd26dfa96df816df586df306df086dee06deb86de906de686de406de,
        0x196ddf26ddca6dda36dd7c6dd556dd2e6dd076dce16dcba6dc946dc6d6dc476d,
        0xc216dbfb6dbd56dbb06db8a6db646db3f6db196daf46dacf6daaa6da856da606,
        0xda3b6da176d9f26d9ce6d9a96d9856d9616d93d6d9196d8f56d8d26d8ae6d88a,
        0x6d8676d8446d8206d7fd6d7da6d7b76d7946d7716d74f6d72c6d70a6d6e76d6c,
        0x56d6a36d6816d65f6d63d6d61b6d5f96d5d76d5b66d5946d5736d5526d5316d5,
        0x0f6d4ee6d4cd6d4ad6d48c6d46b6d44b6d42a6d40a6d3e96d3c96d3a96d3896d,
        0x3696d3496d3296d30a6d2ea6d2ca6d2ab6d28c6d26c6d24d6d22e6d20f6d1f06,
        0xd1d16d1b26d1946d1756d1576d1386d11a6d0fb6d0dd6d0bf6d0a16d0836d065,
        0x6d0476d02a6d00c6cfef6cfd16cfb46cf966cf796cf5c6cf3f6cf226cf056cee,
        0x86cecb6ceaf6ce926ce756ce596ce3c6ce206ce046cde86cdcc6cdb06cd946cd,
        0x786cd5c6cd406cd256cd096ccee6ccd26ccb76cc9c6cc806cc656cc4a6cc2f6c,
        0xc146cbfa6cbdf6cbc46cba96cb8f6cb746cb5a6cb406cb256cb0b6caf16cad76,
        0xcabd6caa36ca896ca706ca566ca3c6ca236ca096c9f06c9d76c9bd6c9a46c98b,
        0x6c9726c9596c9406c9276c90e6c8f56c8dd6c8c46c8ac6c8936c87b6c8636c84,
        0xa6c8326c81a6c8026c7ea6c7d26c7ba6c7a26c78b6c7736c75b6c7446c72c6c7,
        0x156c6fe6c6e66c6cf6c6b86c6a16c68a6c6736c65c6c6456c62e6c6186c6016c,
        0x5eb6c5d46c5be6c5a76c5916c57b6c5646c54e6c5386c5226c50c6c4f66c4e16,
        0xc4cb6c4b56c4a06c48a6c4746c45f6c44a6c4346c41f6c40a6c3f56c3e06c3cb,
        0x6c3b66c3a16c38c6c3776c3626c34e6c3396c3256c3106c2fc6c2e76c2d36c2b,
        0xf6c2ab6c2976c2836c26f6c25b6c2476c2336c21f6c20b6c1f86c1e46c1d16c1,
        0xbd6c1aa6c1966c1836c1706c15d6c14a6c1376c1236c1116c0fe6c0eb6c0d86c,
        0x0c56c0b36c0a06c08d6c07b6c0696c0566c0446c0326c01f6c00d6bffb6bfe96,
        0xbfd76bfc56bfb36bfa26bf906bf7e6bf6c6bf5b6bf496bf386bf266bf156bf04,
        0x6bef26bee16bed06bebf6beae6be9d6be8c6be7b6be6a6be5a6be496be386be2,
        0x86be176be076bdf66bde66bdd56bdc56bdb56bda56bd956bd856bd756bd656bd,
        0x556bd456bd356bd266bd166bd066bcf76bce76bcd86bcc86bcb96bcaa6bc9a6b,
        0xc8b6bc7c6bc6d6bc5e6bc4f6bc406bc316bc226bc146bc056bbf66bbe86bbd96,
        0xbbcb6bbbc6bbae6bb9f6bb916bb836bb756bb676bb586bb4a6bb3c6bb2f6bb21,
        0x6bb136bb056baf76baea6badc6bacf6bac16bab46baa66ba996ba8c6ba7e6ba7,
        0x16ba646ba576ba4a6ba3d6ba306ba236ba166ba0a6b9fd6b9f06b9e46b9d76b9,
        0xcb6b9be6b9b26b9a56b9996b98d6b9816b9746b9686b95c6b9506b9446b9386b,
        0x92d6b9216b9156b9096b8fe6b8f26b8e76b8db6b8d06b8c46b8b96b8ae6b8a36,
        0xb8976b88c6b8816b8766b86b6b8606b8556b84b6b8406b8356b82b6b8206b815,
        0x6b80b6b8006b7f66b7ec6b7e16b7d76b7cd6b7c36b7b96b7af6b7a56b79b6b79,
        0x16b7876b77d6b7746b76a6b7606b7576b74d6b7446b73a6b7316b7286b71e6b7,
        0x156b70c6b7036b6fa6b6f16b6e86b6df6b6d66b6cd6b6c56b6bc6b6b36b6ab6b,
        0x6a26b69a6b6916b6896b6816b6786b6706b6686b6606b6586b6506b6486b6406,
        0xb6386b6306b6286b6216b6196b6116b60a6b6026b5fb6b5f36b5ec6b5e56b5de,
        0x6b5d66b5cf6b5c86b5c16b5ba6b5b36b5ac6b5a66b59f6b5986b5916b58b6b58,
        0x46b57e6b5776b5716b56b6b5646b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4cf6b4ca6b4c56b4c06b4bc6b4b76b4b36,
        0xb4ae6b4aa6b4a56b4a16b49d6b4996b4956b4906b48c6b4886b4856b4816b47d,
        0x6b4796b4756b4726b46e6b46b6b4676b4646b4606b45d6b45a6b4576b4546b45,
        0x06b44d6b44a6b4486b4456b4426b43f6b43c6b43a6b4376b4356b4326b4306b4,
        0x2e6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bff75bfb75bf275be575bd475bbf75ba575b8775b6675b4075b1675ae975ab,
        0x775a8275a4975a0d759cd7598975942758f8758ab7585b75807757b175758756,
        0xfc7569e7563d755da755757550d754a375437753ca7535a752e9752767520175,
        0x18b751147509b7502174fa574f2974eac74e2d74dae74d2e74cad74c2c74ba97,
        0x4b2774aa374a1f7499b74917748927480c74787747017467b745f57456f744e9,
        0x74463743dd74356742d07424a741c57413f740b97403473faf73f2a73ea573e2,
        0x173d9d73d1973c9573c1273b8f73b0d73a8b73a0973988739077388673806737,
        0x8673707736887360a7358c7350f7349273415733997331e732a373228731ae73,
        0x134730bb7304372fcb72f5372edc72e6672def72d7a72d0572c9072c1c72ba97,
        0x2b3672ac372a51729e07296f728fe7288e7281f727b072741726d372666725f9,
        0x7258c72520724b572449723df723757230b722a272239721d17216a721027209,
        0xc7203571fcf71f6a71f0571ea171e3d71dd971d7671d1371cb171c4f71bee71b,
        0x8d71b2c71acc71a6d71a0e719af71951718f37189571838717db7177f7172371,
        0x6c87166d71612715b87155e71504714ab71452713fa713a27134b712f37129d7,
        0x1246711f07119a71145710f07109b7104770ff370fa070f4c70ef970ea770e55,
        0x70e0370db170d6070d0f70cbf70c6f70c1f70bcf70b8070b3170ae370a9570a4,
        0x7709f9709ac7095f70912708c67087a7082e707e3707987074d70702706b8706,
        0x6e70624705db705927054970500704b87047070429703e17039a703537030c70,
        0x2c6702807023a701f5701af7016a70126700e17009d70059700156ffd26ff8e6,
        0xff4c6ff096fec66fe846fe426fe006fdbf6fd7d6fd3c6fcfc6fcbb6fc7b6fc3b,
        0x6fbfb6fbbb6fb7c6fb3c6fafd6fabf6fa806fa426fa046f9c66f9886f94b6f90,
        0xe6f8d16f8946f8576f81b6f7df6f7a36f7676f72b6f6f06f6b56f67a6f63f6f6,
        0x056f5cb6f5906f5566f51d6f4e36f4aa6f4716f4386f3ff6f3c66f38e6f3566f,
        0x31e6f2e66f2ae6f2776f2406f2086f1d26f19b6f1646f12e6f0f86f0c26f08c6,
        0xf0566f0216efeb6efb66ef816ef4c6ef186eee36eeaf6ee7b6ee476ee136eddf,
        0x6edac6ed796ed456ed136ece06ecad6ec7b6ec486ec166ebe46ebb26eb806eb4,
        0xf6eb1d6eaec6eabb6ea8a6ea596ea296e9f86e9c86e9986e9676e9386e9086e8,
        0xd86e8a96e8796e84a6e81b6e7ec6e7be6e78f6e7606e7326e7046e6d66e6a86e,
        0x67a6e64d6e61f6e5f26e5c46e5976e56a6e53e6e5116e4e46e4b86e48c6e45f6,
        0xe4336e4076e3dc6e3b06e3846e3596e32e6e3036e2d86e2ad6e2826e2576e22d,
        0x6e2026e1d86e1ae6e1846e15a6e1306e1076e0dd6e0b46e08a6e0616e0386e00,
        0xf6dfe66dfbe6df956df6c6df446df1c6def46decc6dea46de7c6de546de2d6de,
        0x056ddde6ddb76dd8f6dd686dd426dd1b6dcf46dccd6dca76dc816dc5a6dc346d,
        0xc0e6dbe86dbc26db9d6db776db526db2c6db076dae26dabc6da976da736da4e6,
        0xda296da046d9e06d9bc6d9976d9736d94f6d92b6d9076d8e36d8c06d89c6d879,
        0x6d8556d8326d80f6d7ec6d7c96d7a66d7836d7606d73d6d71b6d6f86d6d66d6b,
        0x46d6926d6706d64e6d62c6d60a6d5e86d5c76d5a56d5846d5626d5416d5206d4,
        0xff6d4de6d4bd6d49c6d47c6d45b6d43a6d41a6d3fa6d3d96d3b96d3996d3796d,
        0x3596d3396d3196d2fa6d2da6d2bb6d29b6d27c6d25d6d23e6d21f6d2006d1e16,
        0xd1c26d1a36d1846d1666d1476d1296d10b6d0ec6d0ce6d0b06d0926d0746d056,
        0x6d0396d01b6cffd6cfe06cfc26cfa56cf886cf6a6cf4d6cf306cf136cef66ced,
        0xa6cebd6cea06ce846ce676ce4b6ce2e6ce126cdf66cdda6cdbe6cda26cd866cd,
        0x6a6cd4e6cd326cd176ccfb6cce06ccc56cca96cc8e6cc736cc586cc3d6cc226c,
        0xc076cbec6cbd16cbb76cb9c6cb826cb676cb4d6cb336cb186cafe6cae46caca6,
        0xcab06ca966ca7c6ca636ca496ca306ca166c9fd6c9e36c9ca6c9b16c9976c97e,
        0x6c9656c94c6c9336c91b6c9026c8e96c8d16c8b86c89f6c8876c86f6c8566c83,
        0xe6c8266c80e6c7f66c7de6c7c66c7ae6c7966c77f6c7676c7506c7386c7216c7,
        0x096c6f26c6db6c6c46c6ac6c6956c67e6c6676c6516c63a6c6236c60c6c5f66c,
        0x5df6c5c96c5b26c59c6c5866c5706c5596c5436c52d6c5176c5016c4ec6c4d66,
        0xc4c06c4aa6c4956c47f6c46a6c4546c43f6c42a6c4146c3ff6c3ea6c3d56c3c0,
        0x6c3ab6c3966c3826c36d6c3586c3436c32f6c31a6c3066c2f26c2dd6c2c96c2b,
        0x56c2a16c28d6c2796c2656c2516c23d6c2296c2156c2026c1ee6c1da6c1c76c1,
        0xb36c1a06c18d6c1796c1666c1536c1406c12d6c11a6c1076c0f46c0e16c0cf6c,
        0x0bc6c0a96c0976c0846c0726c05f6c04d6c03b6c0286c0166c0046bff26bfe06,
        0xbfce6bfbc6bfaa6bf996bf876bf756bf646bf526bf416bf2f6bf1e6bf0c6befb,
        0x6beea6bed96bec86beb66bea56be956be846be736be626be516be416be306be1,
        0xf6be0f6bdfe6bdee6bdde6bdcd6bdbd6bdad6bd9d6bd8d6bd7d6bd6d6bd5d6bd,
        0x4d6bd3d6bd2d6bd1e6bd0e6bcfe6bcef6bcdf6bcd06bcc16bcb16bca26bc936b,
        0xc846bc756bc656bc566bc486bc396bc2a6bc1b6bc0c6bbfe6bbef6bbe06bbd26,
        0xbbc36bbb56bba76bb986bb8a6bb7c6bb6e6bb606bb516bb436bb366bb286bb1a,
        0x6bb0c6bafe6baf16bae36bad56bac86baba6baad6baa06ba926ba856ba786ba6,
        0xb6ba5e6ba506ba436ba376ba2a6ba1d6ba106ba036b9f76b9ea6b9dd6b9d16b9,
        0xc46b9b86b9ab6b99f6b9936b9876b97a6b96e6b9626b9566b94a6b93e6b9336b,
        0x9276b91b6b90f6b9046b8f86b8ec6b8e16b8d56b8ca6b8bf6b8b36b8a86b89d6,
        0xb8926b8876b87c6b8716b8666b85b6b8506b8456b83b6b8306b8256b81b6b810,
        0x6b8066b7fb6b7f16b7e76b7dc6b7d26b7c86b7be6b7b46b7aa6b7a06b7966b78,
        0xc6b7826b7786b76f6b7656b75c6b7526b7496b73f6b7366b72c6b7236b71a6b7,
        0x116b7076b6fe6b6f56b6ec6b6e36b6db6b6d26b6c96b6c06b6b86b6af6b6a66b,
        0x69e6b6956b68d6b6856b67c6b6746b66c6b6646b65c6b6546b64c6b6446b63c6,
        0xb6346b62c6b6246b61d6b6156b60e6b6066b5ff6b5f76b5f06b5e86b5e16b5da,
        0x6b5d36b5cc6b5c56b5be6b5b76b5b06b5a96b5a26b59b6b5956b58e6b5886b58,
        0x16b57b6b5746b56e6b5676b5616b55b6b5556b54f6b5496b5436b53d6b5376b5,
        0x316b52b6b5256b5206b51a6b5156b50f6b50a6b5046b4ff6b4f96b4f46b4ef6b,
        0x4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c36b4be6b4b96b4b56b4b06,
        0xb4ac6b4a86b4a36b49f6b49b6b4976b4926b48e6b48a6b4866b4836b47f6b47b,
        0x6b4776b4746b4706b46c6b4696b4656b4626b45f6b45b6b4586b4556b4526b44,
        0xf6b44c6b4496b4466b4436b4416b43e6b43b6b4396b4366b4346b4316b42f6b4,
        0x2c6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 183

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
        checkHeight grid (reachTick 141 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 141 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 141 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 183 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 183 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 183 :=
    (Slice.join 144831
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 183 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 183 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 183 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P183
