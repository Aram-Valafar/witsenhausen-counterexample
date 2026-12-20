import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fe757f8757ed757de757cb757b5757997577a757577573075705756d,
        0x7756a57566f75635755f8755b7755737552c754e27549475444753f17539b753,
        0x42752e67528875228751c575160750f9750907502574fb874f4974ed874e6674,
        0xdf274d7d74d0774c8f74c1674b9c74b2074aa474a27749a874929748aa748297,
        0x47a874726746a4746217459e7451b74497744137438e7430a74285742007417b,
        0x740f67407173fec73f6773ee273e5d73dd873d5373cce73c4a73bc673b4273ab,
        0xe73a3a739b773934738b27382f737ad7372c736aa7362a735a973529734a9734,
        0x2a733ab7332c732ae73231731b373137730ba7303e72fc372f4872ece72e5472,
        0xdda72d6172ce972c7172bf972b8272b0b72a9572a20729ab72936728c27284e7,
        0x27db72769726f77268572614725a372533724c372454723e6723777230a7229d,
        0x72230721c472158720ed720827201871fae71f4471edb71e7371e0b71da471d3,
        0xd71cd671c7071c0a71ba571b4071adc71a7871a15719b27194f718ed7188c718,
        0x2a717ca7176971709716aa7164b715ec7158e71530714d37147671419713bd71,
        0x36171306712ab71250711f67119c71143710ea710917103970fe170f8970f327,
        0x0edb70e8570e2f70dd970d8470d2f70cda70c8670c3270bde70b8b70b3870ae6,
        0x70a9470a42709f07099f7094e708fe708ae7085e7080e707bf7077070721706d,
        0x37068570638705ea7059d7055170504704b87046c70421703d67038b70340702,
        0xf6702ac7026270219701cf701877013e700f6700ae700667001e6ffd76ff906f,
        0xf496ff036febd6fe776fe316fdec6fda76fd626fd1d6fcd96fc956fc516fc0e6,
        0xfbca6fb876fb446fb026fabf6fa7d6fa3c6f9fa6f9b96f9776f9366f8f66f8b5,
        0x6f8756f8356f7f56f7b66f7776f7376f6f96f6ba6f67c6f63d6f5ff6f5c26f58,
        0x46f5476f50a6f4cd6f4906f4536f4176f3db6f39f6f3646f3286f2ed6f2b26f2,
        0x776f23c6f2026f1c86f18e6f1546f11a6f0e16f0a76f06e6f0356effd6efc46e,
        0xf8c6ef546ef1c6eee46eeac6ee756ee3e6ee076edd06ed996ed636ed2c6ecf66,
        0xecc06ec8a6ec556ec1f6ebea6ebb56eb806eb4b6eb176eae26eaae6ea7a6ea46,
        0x6ea126e9df6e9ab6e9786e9456e9126e8df6e8ac6e87a6e8476e8156e7e36e7b,
        0x16e7806e74e6e71d6e6ec6e6ba6e68a6e6596e6286e5f86e5c76e5976e5676e5,
        0x376e5076e4d86e4a86e4796e44a6e41b6e3ec6e3bd6e38f6e3606e3326e3046e,
        0x2d66e2a86e27a6e24c6e21f6e1f16e1c46e1976e16a6e13d6e1106e0e46e0b76,
        0xe08b6e05f6e0336e0076dfdb6dfb06df846df596df2d6df026ded76deac6de81,
        0x6de576de2c6de026ddd86ddad6dd836dd596dd306dd066dcdc6dcb36dc8a6dc6,
        0x06dc376dc0e6dbe66dbbd6db946db6c6db436db1b6daf36dacb6daa36da7b6da,
        0x536da2c6da046d9dd6d9b66d98e6d9676d9416d91a6d8f36d8cc6d8a66d87f6d,
        0x8596d8336d80d6d7e76d7c16d79b6d7766d7506d72b6d7056d6e06d6bb6d6966,
        0xd6716d64c6d6286d6036d5de6d5ba6d5966d5716d54d6d5296d5056d4e26d4be,
        0x6d49a6d4776d4536d4306d40d6d3ea6d3c66d3a46d3816d35e6d33b6d3196d2f,
        0x66d2d46d2b26d28f6d26d6d24b6d2296d2076d1e66d1c46d1a36d1816d1606d1,
        0x3e6d11d6d0fc6d0db6d0ba6d0996d0796d0586d0376d0176cff76cfd66cfb66c,
        0xf966cf766cf566cf366cf166cef76ced76ceb76ce986ce796ce596ce3a6ce1b6,
        0xcdfc6cddd6cdbe6cd9f6cd816cd626cd446cd256cd076cce86ccca6ccac6cc8e,
        0x6cc706cc526cc346cc176cbf96cbdc6cbbe6cba16cb836cb666cb496cb2c6cb0,
        0xf6caf26cad56cab86ca9c6ca7f6ca626ca466ca2a6ca0d6c9f16c9d56c9b96c9,
        0x9d6c9816c9656c9496c92d6c9126c8f66c8db6c8bf6c8a46c8896c86e6c8526c,
        0x8376c81c6c8016c7e76c7cc6c7b16c7976c77c6c7626c7476c72d6c7136c6f86,
        0xc6de6c6c46c6aa6c6906c6776c65d6c6436c6296c6106c5f66c5dd6c5c46c5aa,
        0x6c5916c5786c55f6c5466c52d6c5146c4fb6c4e36c4ca6c4b16c4996c4806c46,
        0x86c4506c4376c41f6c4076c3ef6c3d76c3bf6c3a76c3906c3786c3606c3496c3,
        0x316c31a6c3026c2eb6c2d46c2bc6c2a56c28e6c2776c2606c2496c2326c21c6c,
        0x2056c1ee6c1d86c1c16c1ab6c1946c17e6c1686c1526c13c6c1266c1106c0fa6,
        0xc0e46c0ce6c0b86c0a26c08d6c0776c0626c04c6c0376c0226c00c6bff76bfe2,
        0x6bfcd6bfb86bfa36bf8e6bf796bf656bf506bf3b6bf276bf126befe6bee96bed,
        0x56bec16beac6be986be846be706be5c6be486be346be206be0d6bdf96bde56bd,
        0xd26bdbe6bdab6bd976bd846bd716bd5d6bd4a6bd376bd246bd116bcfe6bceb6b,
        0xcd86bcc66bcb36bca06bc8e6bc7b6bc696bc566bc446bc326bc1f6bc0d6bbfb6,
        0xbbe96bbd76bbc56bbb36bba16bb8f6bb7e6bb6c6bb5a6bb496bb376bb266bb14,
        0x6bb036baf26bae06bacf6babe6baad6ba9c6ba8b6ba7a6ba696ba586ba486ba3,
        0x76ba266ba166ba056b9f56b9e46b9d46b9c46b9b36b9a36b9936b9836b9736b9,
        0x636b9536b9436b9336b9246b9146b9046b8f56b8e56b8d66b8c66b8b76b8a76b,
        0x8986b8896b87a6b86b6b85c6b84c6b83e6b82f6b8206b8116b8026b7f46b7e56,
        0xb7d66b7c86b7b96b7ab6b79d6b78e6b7806b7726b7646b7556b7476b7396b72b,
        0x6b71e6b7106b7026b6f46b6e76b6d96b6cb6b6be6b6b06b6a36b6966b6886b67,
        0xb6b66e6b6616b6536b6466b6396b62c6b6206b6136b6066b5f96b5ed6b5e06b5,
        0xd36b5c76b5ba6b5ae6b5a16b5956b5896b57d6b5716b5646b5586b54c6b5406b,
        0x5346b5296b51d6b5116b5056b4fa6b4ee6b4e36b4d76b4cc6b4c06b4b56b4aa6,
        0xb49e6b4936b4886b47d6b4726b4676b45c6b4516b4466b43c6b4316b4266b41c,
        0x6b4116b4076b3fc6b3f26b3e76b3dd6b3d36b3c96b3be6b3b46b3aa6b3a06b39,
        0x66b38d6b3836b3796b36f6b3656b35c6b3526b3496b33f6b3366b32c6b3236b3,
        0x1a6b3116b3086b2fe6b2f56b2ec6b2e36b2db6b2d26b2c96b2c06b2b76b2af6b,
        0x2a66b29e6b2956b28d6b2846b27c6b2746b26c6b2636b25b6b2536b24b6b2436,
        0xb23b6b2336b22c6b2246b21c6b2156b20d6b2056b1fe6b1f66b1ef6b1e86b1e0,
        0x6b1d96b1d26b1cb6b1c46b1bd6b1b66b1af6b1a86b1a16b19b6b1946b18d6b18,
        0x76b1806b17a6b1736b16d6b1666b1606b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1246b11f6b1196b1136b10e6b1086b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b46,
        0xb0af6b0ab6b0a66b0a26b09e6b09a6b0956b0916b08d6b0896b0856b0816b07e,
        0x6b07a6b0766b0726b06f6b06b6b0686b0646b0616b05e6b05a6b0576b0546b05,
        0x16b04e6b04b6b0486b0456b0426b0406b03d6b03a6b0386b0356b0336b0306b0,
        0x2e6b02c6b0296b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757fb757f2757e6757d5757c0757a77578a75769757447571b756ee756b,
        0xe7568a7565275616755d7755957555075507754bb7546c7541a753c67536e753,
        0x14752b775258751f7751937512c750c47505a74fee74f8074f1074e9f74e2c74,
        0xdb874d4274ccb74c5274bd874b5e74ae274a65749e774969748e974869747e87,
        0x4767746e574663745e07455c744d974455743d07434c742c774242741bd74138,
        0x740b37402e73fa973f2473e9f73e1a73d9573d1073c8c73c0873b8473b0073a7,
        0xc739f973976738f373870737ee7376c736eb7366a735e973569734e973469733,
        0xea7336b732ed7326f731f273175730f87307c7300172f8572f0b72e9072e1772,
        0xd9d72d2572cac72c3572bbd72b4772ad072a5a729e572970728fc72888728157,
        0x27a27272f726be7264c725db7256b724fb7248c7241d723ae72340722d372266,
        0x721fa7218e72122720b77204d71fe271f7971f1071ea771e3f71dd771d7071d0,
        0x971ca371c3d71bd871b7371b0e71aaa71a46719e3719817191e718bc7185b717,
        0xfa7179971739716da7167a7161b715bd7155f71501714a471447713eb7138f71,
        0x333712d87127d71223711c97116f71116710bd710657100d70fb570f5d70f077,
        0x0eb070e5a70e0470dae70d5970d0470cb070c5c70c0870bb570b6270b0f70abd,
        0x70a6b70a19709c87097770926708d67088670836707e67079770749706fa706a,
        0xc7065e70611705c4705777052a704de7049270446703fb703b0703657031b702,
        0xd1702877023d701f4701ab701627011a700d27008a700426fffb6ffb46ff6d6f,
        0xf266fee06fe9a6fe546fe0f6fdc96fd846fd406fcfb6fcb76fc736fc2f6fbec6,
        0xfba96fb666fb236fae16fa9e6fa5c6fa1b6f9d96f9986f9576f9166f8d56f895,
        0x6f8556f8156f7d66f7966f7576f7186f6d96f69b6f65c6f61e6f5e06f5a36f56,
        0x56f5286f4eb6f4ae6f4726f4356f3f96f3bd6f3816f3466f30b6f2cf6f2946f2,
        0x5a6f21f6f1e56f1ab6f1716f1376f0fd6f0c46f08b6f0526f0196efe06efa86e,
        0xf706ef386ef006eec86ee916ee596ee226edeb6edb46ed7e6ed476ed116ecdb6,
        0xeca56ec706ec3a6ec056ebcf6eb9a6eb666eb316eafc6eac86ea946ea606ea2c,
        0x6e9f86e9c56e9916e95e6e92b6e8f86e8c66e8936e8616e82e6e7fc6e7ca6e79,
        0x96e7676e7356e7046e6d36e6a26e6716e6406e6106e5df6e5af6e57f6e54f6e5,
        0x1f6e4f06e4c06e4916e4616e4326e4036e3d56e3a66e3776e3496e31b6e2ed6e,
        0x2bf6e2916e2636e2356e2086e1db6e1ae6e1806e1546e1276e0fa6e0ce6e0a16,
        0xe0756e0496e01d6dff16dfc56df9a6df6e6df436df186deed6dec26de976de6c,
        0x6de426de176dded6ddc36dd986dd6e6dd456dd1b6dcf16dcc86dc9e6dc756dc4,
        0xc6dc236dbfa6dbd16dba96db806db576db2f6db076dadf6dab76da8f6da676da,
        0x406da186d9f16d9c96d9a26d97b6d9546d92d6d9066d8e06d8b96d8936d86c6d,
        0x8466d8206d7fa6d7d46d7ae6d7896d7636d73d6d7186d6f36d6ce6d6a86d6846,
        0xd65f6d63a6d6156d5f16d5cc6d5a86d5846d55f6d53b6d5176d4f36d4d06d4ac,
        0x6d4886d4656d4426d41e6d3fb6d3d86d3b56d3926d36f6d34d6d32a6d3076d2e,
        0x56d2c36d2a06d27e6d25c6d23a6d2186d1f76d1d56d1b36d1926d1706d14f6d1,
        0x2e6d10d6d0ec6d0cb6d0aa6d0896d0686d0486d0276d0076cfe66cfc66cfa66c,
        0xf866cf666cf466cf266cf066cee76cec76cea86ce886ce696ce4a6ce2b6ce0b6,
        0xcdec6cdce6cdaf6cd906cd716cd536cd346cd166ccf86ccd96ccbb6cc9d6cc7f,
        0x6cc616cc436cc266cc086cbea6cbcd6cbaf6cb926cb756cb586cb3a6cb1d6cb0,
        0x06cae36cac76caaa6ca8d6ca716ca546ca386ca1b6c9ff6c9e36c9c76c9ab6c9,
        0x8f6c9736c9576c93b6c9206c9046c8e86c8cd6c8b26c8966c87b6c8606c8456c,
        0x82a6c80f6c7f46c7d96c7bf6c7a46c7896c76f6c7546c73a6c7206c7056c6eb6,
        0xc6d16c6b76c69d6c6836c66a6c6506c6366c61d6c6036c5ea6c5d06c5b76c59e,
        0x6c5856c56c6c5526c53a6c5216c5086c4ef6c4d66c4be6c4a56c48d6c4746c45,
        0xc6c4446c42b6c4136c3fb6c3e36c3cb6c3b36c39b6c3846c36c6c3546c33d6c3,
        0x256c30e6c2f66c2df6c2c86c2b16c29a6c2836c26c6c2556c23e6c2276c2106c,
        0x1fa6c1e36c1cd6c1b66c1a06c1896c1736c15d6c1476c1316c11b6c1056c0ef6,
        0xc0d96c0c36c0ad6c0986c0826c06d6c0576c0426c02c6c0176c0026bfed6bfd8,
        0x6bfc26bfad6bf996bf846bf6f6bf5a6bf456bf316bf1c6bf086bef36bedf6bec,
        0xb6beb66bea26be8e6be7a6be666be526be3e6be2a6be166be036bdef6bddb6bd,
        0xc86bdb46bda16bd8e6bd7a6bd676bd546bd416bd2e6bd1b6bd086bcf56bce26b,
        0xccf6bcbc6bcaa6bc976bc846bc726bc5f6bc4d6bc3b6bc286bc166bc046bbf26,
        0xbbe06bbce6bbbc6bbaa6bb986bb866bb756bb636bb516bb406bb2e6bb1d6bb0c,
        0x6bafa6bae96bad86bac76bab56baa46ba936ba826ba726ba616ba506ba3f6ba2,
        0xf6ba1e6ba0d6b9fd6b9ec6b9dc6b9cc6b9bb6b9ab6b99b6b98b6b97b6b96b6b9,
        0x5b6b94b6b93b6b92b6b91c6b90c6b8fc6b8ed6b8dd6b8ce6b8be6b8af6b8a06b,
        0x8906b8816b8726b8636b8546b8456b8366b8276b8186b80a6b7fb6b7ec6b7de6,
        0xb7cf6b7c16b7b26b7a46b7956b7876b7796b76b6b75d6b74e6b7406b7326b725,
        0x6b7176b7096b6fb6b6ed6b6e06b6d26b6c56b6b76b6aa6b69c6b68f6b6826b67,
        0x46b6676b65a6b64d6b6406b6336b6266b6196b60c6b6006b5f36b5e66b5da6b5,
        0xcd6b5c16b5b46b5a86b59b6b58f6b5836b5776b56a6b55e6b5526b5466b53a6b,
        0x52f6b5236b5176b50b6b5006b4f46b4e86b4dd6b4d16b4c66b4bb6b4af6b4a46,
        0xb4996b48e6b4836b4776b46c6b4626b4576b44c6b4416b4366b42c6b4216b416,
        0x6b40c6b4016b3f76b3ed6b3e26b3d86b3ce6b3c46b3b96b3af6b3a56b39b6b39,
        0x16b3886b37e6b3746b36a6b3616b3576b34e6b3446b33b6b3316b3286b31f6b3,
        0x156b30c6b3036b2fa6b2f16b2e86b2df6b2d66b2cd6b2c46b2bc6b2b36b2aa6b,
        0x2a26b2996b2916b2896b2806b2786b2706b2676b25f6b2576b24f6b2476b23f6,
        0xb2376b2306b2286b2206b2186b2116b2096b2026b1fa6b1f36b1eb6b1e46b1dd,
        0x6b1d66b1ce6b1c76b1c06b1b96b1b26b1ac6b1a56b19e6b1976b1906b18a6b18,
        0x36b17d6b1766b1706b16a6b1636b15d6b1576b1516b14b6b1456b13f6b1396b1,
        0x336b12d6b1276b1216b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b0f06b,
        0x0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c96b0c46b0bf6b0bb6b0b66b0b16,
        0xb0ad6b0a96b0a46b0a06b09c6b0976b0936b08f6b08b6b0876b0836b0806b07c,
        0x6b0786b0746b0716b06d6b06a6b0666b0636b05f6b05c6b0596b0566b0526b04,
        0xf6b04c6b0496b0476b0446b0416b03e6b03c6b0396b0366b0346b0316b02f6b0,
        0x2d6b02a6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 182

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
        checkHeight grid (reachTick 140 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 140 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 140 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 182 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 182 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 182 :=
    (Slice.join 143807
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 182 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 182 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 182 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P182
