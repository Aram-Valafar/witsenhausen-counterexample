import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfc76bf176bde76bc476ba276b7a76b4976b1276ad576a9076a45769f,
        0x47699c7693f768db7687376804767927671a7669d7661c765977650e76481763,
        0xf17635d762c67622d76191760f27605175fae75f0975e6275db975d1075c6575,
        0xbb875b0b75a5c759ad758fd7584d7579c756eb7563a75588754d675425753737,
        0x52c1752107515f750ae74ffd74f4d74e9d74dee74d3f74c9174be474b3774a8b,
        0x749df749347488a747e0747377468f745e8745427449c743f874354742b17420,
        0xf7416d740cd7402d73f8f73ef173e5473db873d1d73c8273be973b5073ab973a,
        0x227398c738f773863737d07373d736ac7361b7358b734fd7346e733e17335573,
        0x2c97323e731b47312b730a37301b72f9572f0f72e8a72e0572d8272cff72c7d7,
        0x2bfc72b7b72afb72a7c729fe7298172904728887280c72792727187269e72626,
        0x725ae72537724c07244a723d572360722ec72279722077219472123720b27204,
        0x271fd371f6471ef571e8871e1b71dae71d4271cd771c6c71c0171b9871b2f71a,
        0xc671a5e719f67198f71929718c37185e717f97179471730716cd7166a7160871,
        0x5a671545714e47148371423713c47136571306712a87124b711ed71191711347,
        0x10d97107d7102270fc870f6e70f1470ebb70e6270e0970db170d5a70d0270cac,
        0x70c5570bff70baa70b5470aff70aab70a5770a03709b07095d7090a708b87086,
        0x670815707c47077370722706d27068270633705e47059570547704f9704ab704,
        0x5e70410703c4703777032b702df7029470249701fe701b3701697011f700d570,
        0x08c700436fffa6ffb26ff6a6ff226feda6fe936fe4c6fe056fdbf6fd796fd336,
        0xfced6fca86fc636fc1e6fbd96fb956fb516fb0d6faca6fa866fa436fa016f9be,
        0x6f97c6f93a6f8f86f8b76f8766f8356f7f46f7b36f7736f7336f6f36f6b46f67,
        0x46f6356f5f66f5b86f5796f53b6f4fd6f4c06f4826f4456f4086f3cb6f38e6f3,
        0x526f3166f2da6f29e6f2626f2276f1ec6f1b16f1766f13c6f1016f0c76f08d6f,
        0x0546f01a6efe16efa86ef6f6ef366eefd6eec56ee8d6ee556ee1d6ede66edae6,
        0xed776ed406ed096ecd26ec9c6ec666ec306ebfa6ebc46eb8e6eb596eb246eaef,
        0x6eaba6ea856ea516ea1c6e9e86e9b46e9806e94c6e9196e8e66e8b26e87f6e84,
        0xc6e81a6e7e76e7b56e7836e7516e71f6e6ed6e6bb6e68a6e6596e6286e5f76e5,
        0xc66e5956e5656e5346e5046e4d46e4a46e4756e4456e4156e3e66e3b76e3886e,
        0x3596e32a6e2fc6e2cd6e29f6e2716e2436e2156e1e76e1ba6e18c6e15f6e1326,
        0xe1056e0d86e0ab6e07e6e0526e0256dff96dfcd6dfa16df756df4a6df1e6def3,
        0x6dec76de9c6de716de466de1b6ddf06ddc66dd9b6dd716dd476dd1d6dcf36dcc,
        0x96dc9f6dc766dc4c6dc236dbfa6dbd16dba86db7f6db566db2e6db056dadd6da,
        0xb46da8c6da646da3c6da146d9ed6d9c56d99e6d9766d94f6d9286d9016d8da6d,
        0x8b36d88c6d8666d83f6d8196d7f36d7cd6d7a76d7816d75b6d7356d70f6d6ea6,
        0xd6c46d69f6d67a6d6556d6306d60b6d5e66d5c26d59d6d5796d5546d5306d50c,
        0x6d4e86d4c46d4a06d47c6d4586d4356d4116d3ee6d3cb6d3a86d3846d3616d33,
        0xf6d31c6d2f96d2d66d2b46d2926d26f6d24d6d22b6d2096d1e76d1c56d1a36d1,
        0x826d1606d13f6d11d6d0fc6d0db6d0ba6d0996d0786d0576d0366d0156cff56c,
        0xfd46cfb46cf946cf736cf536cf336cf136cef36ced46ceb46ce946ce756ce556,
        0xce366ce176cdf86cdd96cdb96cd9b6cd7c6cd5d6cd3e6cd206cd016cce36ccc4,
        0x6cca66cc886cc6a6cc4c6cc2e6cc106cbf26cbd56cbb76cb996cb7c6cb5f6cb4,
        0x16cb246cb076caea6cacd6cab06ca936ca766ca5a6ca3d6ca216ca046c9e86c9,
        0xcc6c9af6c9936c9776c95b6c93f6c9246c9086c8ec6c8d16c8b56c89a6c87e6c,
        0x8636c8486c82d6c8116c7f66c7dc6c7c16c7a66c78b6c7716c7566c73b6c7216,
        0xc7076c6ec6c6d26c6b86c69e6c6846c66a6c6506c6376c61d6c6036c5ea6c5d0,
        0x6c5b76c59d6c5846c56b6c5526c5396c5206c5076c4ee6c4d56c4bc6c4a46c48,
        0xb6c4726c45a6c4426c4296c4116c3f96c3e16c3c96c3b16c3996c3816c3696c3,
        0x516c33a6c3226c30b6c2f36c2dc6c2c46c2ad6c2966c27f6c2686c2516c23a6c,
        0x2236c20c6c1f56c1df6c1c86c1b26c19b6c1856c16e6c1586c1426c12c6c1156,
        0xc0ff6c0e96c0d46c0be6c0a86c0926c07d6c0676c0516c03c6c0266c0116bffc,
        0x6bfe76bfd16bfbc6bfa76bf926bf7d6bf686bf546bf3f6bf2a6bf166bf016bee,
        0xd6bed86bec46beaf6be9b6be876be736be5f6be4b6be376be236be0f6bdfb6bd,
        0xe86bdd46bdc06bdad6bd996bd866bd726bd5f6bd4c6bd396bd266bd126bcff6b,
        0xcec6bcda6bcc76bcb46bca16bc8f6bc7c6bc696bc576bc446bc326bc206bc0d6,
        0xbbfb6bbe96bbd76bbc56bbb36bba16bb8f6bb7d6bb6c6bb5a6bb486bb376bb25,
        0x6bb146bb026baf16bae06bace6babd6baac6ba9b6ba8a6ba796ba686ba576ba4,
        0x66ba366ba256ba146ba046b9f36b9e36b9d26b9c26b9b26b9a16b9916b9816b9,
        0x716b9616b9516b9416b9316b9216b9126b9026b8f26b8e36b8d36b8c46b8b46b,
        0x8a56b8966b8866b8776b8686b8596b84a6b83b6b82c6b81d6b80e6b7ff6b7f16,
        0xb7e26b7d36b7c56b7b66b7a86b7996b78b6b77d6b76e6b7606b7526b7446b736,
        0x6b7286b71a6b70c6b6fe6b6f16b6e36b6d56b6c86b6ba6b6ad6b69f6b6926b68,
        0x46b6776b66a6b65d6b6506b6426b6356b6286b61c6b60f6b6026b5f56b5e86b5,
        0xdc6b5cf6b5c36b5b66b5aa6b59d6b5916b5856b5786b56c6b5606b5546b5486b,
        0x53c6b5306b5246b5186b50d6b5016b4f56b4ea6b4de6b4d26b4c76b4bc6b4b06,
        0xb4a56b49a6b48f6b4836b4786b46d6b4626b4576b44c6b4426b4376b42c6b421,
        0x6b4176b40c6b4026b3f76b3ed6b3e26b3d86b3ce6b3c46b3ba6b3af6b3a56b39,
        0xb6b3916b3886b37e6b3746b36a6b3616b3576b34d6b3446b33a6b3316b3286b3,
        0x1e6b3156b30c6b3036b2f96b2f06b2e76b2de6b2d66b2cd6b2c46b2bb6b2b36b,
        0x2aa6b2a16b2996b2906b2886b27f6b2776b26f6b2676b25e6b2566b24e6b2466,
        0xb23e6b2366b22f6b2276b21f6b2176b2106b2086b2016b1f96b1f26b1ea6b1e3,
        0x6b1dc6b1d56b1cd6b1c66b1bf6b1b86b1b16b1aa6b1a46b19d6b1966b18f6b18,
        0x96b1826b17c6b1756b16f6b1686b1626b15c6b1566b14f6b1496b1436b13d6b1,
        0x376b1316b12c6b1266b1206b11a6b1156b10f6b10a6b1046b0ff6b0fa6b0f46b,
        0x0ef6b0ea6b0e56b0e06b0db6b0d66b0d16b0cc6b0c76b0c36b0be6b0b96b0b56,
        0xb0b06b0ac6b0a76b0a36b09f6b09a6b0966b0926b08e6b08a6b0866b0826b07e,
        0x6b07a6b0776b0736b06f6b06c6b0686b0656b0626b05e6b05b6b0586b0546b05,
        0x16b04e6b04b6b0486b0456b0436b0406b03d6b03b6b0386b0356b0336b0306b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfe76bf776be776bd176bb376b8e76b6176b2e76af476ab276a6a76a1c769c,
        0x87696d7690d768a77683b767cb76755766db7665c765d976552764c776438763,
        0xa77631276279761de76141760a175fff75f5b75eb575e0d75d6475cba75c0e75,
        0xb6175ab375a0475955758a5757f47574375692755e17552f7547d753cb7531a7,
        0x5268751b7751067505574fa574ef574e4574d9674ce874c3a74b8d74ae074a34,
        0x74989748de748357478b746e37463c74595744ef7444a743a6743027425f741b,
        0xe7411d7407d73fde73f3f73ea273e0673d6a73ccf73c3573b9c73b0473a6d739,
        0xd773941738ad7381973786736f473663735d373544734b5734277339b7330f73,
        0x283731f973170730e77305f72fd872f5272ecc72e4772dc372d4072cbe72c3c7,
        0x2bbb72b3b72abc72a3d729bf72942728c67284a727cf72754726db72662725ea,
        0x72572724fb724857240f7239b72326722b372240721cd7215c720eb7207a7200,
        0xa71f9b71f2c71ebe71e5171de471d7871d0c71ca171c3671bcc71b6371afa71a,
        0x9271a2a719c37195c718f6718907182b717c671762716ff7169b71639715d771,
        0x57571514714b371453713f37139471335712d7712797121c711bf71162711067,
        0x10ab7105070ff570f9a70f4170ee770e8e70e3570ddd70d8570d2e70cd770c80,
        0x70c2a70bd470b7f70b2a70ad570a8170a2d709d97098670934708e17088f7083,
        0xd707ec7079b7074a706fa706aa7065b7060b705bc7056e70520704d270484704,
        0x37703ea7039d7035170305702ba7026e70223701d97018e70144700fa700b170,
        0x0687001f6ffd66ff8e6ff466fefe6feb76fe6f6fe286fde26fd9c6fd566fd106,
        0xfcca6fc856fc406fbfb6fbb76fb736fb2f6faeb6faa86fa656fa226f9df6f99d,
        0x6f95b6f9196f8d86f8966f8556f8146f7d46f7936f7536f7136f6d36f6946f65,
        0x56f6166f5d76f5996f55a6f51c6f4de6f4a16f4636f4266f3e96f3ad6f3706f3,
        0x346f2f86f2bc6f2806f2456f2096f1ce6f1936f1596f11e6f0e46f0aa6f0706f,
        0x0376effd6efc46ef8b6ef526ef1a6eee16eea96ee716ee396ee016edca6ed936,
        0xed5b6ed246ecee6ecb76ec816ec4b6ec156ebdf6eba96eb746eb3e6eb096ead4,
        0x6ea9f6ea6b6ea366ea026e9ce6e99a6e9666e9336e8ff6e8cc6e8996e8666e83,
        0x36e8006e7ce6e79c6e76a6e7386e7066e6d46e6a36e6716e6406e60f6e5de6e5,
        0xae6e57d6e54d6e51c6e4ec6e4bc6e48c6e45d6e42d6e3fe6e3cf6e39f6e3716e,
        0x3426e3136e2e56e2b66e2886e25a6e22c6e1fe6e1d06e1a36e1766e1486e11b6,
        0xe0ee6e0c16e0956e0686e03c6e00f6dfe36dfb76df8b6df5f6df346df086dedd,
        0x6deb26de866de5b6de316de066dddb6ddb16dd866dd5c6dd326dd086dcde6dcb,
        0x46dc8b6dc616dc386dc0e6dbe56dbbc6db936db6a6db426db196daf16dac86da,
        0xa06da786da506da286da006d9d96d9b16d98a6d9636d93b6d9146d8ed6d8c66d,
        0x8a06d8796d8536d82c6d8066d7e06d7ba6d7946d76e6d7486d7226d6fd6d6d76,
        0xd6b26d68d6d6676d6426d61d6d5f96d5d46d5af6d58b6d5666d5426d51e6d4fa,
        0x6d4d66d4b26d48e6d46a6d4476d4236d4006d3dc6d3b96d3966d3736d3506d32,
        0xd6d30a6d2e86d2c56d2a36d2806d25e6d23c6d21a6d1f86d1d66d1b46d1926d1,
        0x716d14f6d12e6d10d6d0eb6d0ca6d0a96d0886d0676d0466d0266d0056cfe56c,
        0xfc46cfa46cf846cf636cf436cf236cf036cee46cec46cea46ce856ce656ce466,
        0xce266ce076cde86cdc96cdaa6cd8b6cd6c6cd4e6cd2f6cd106ccf26ccd46ccb5,
        0x6cc976cc796cc5b6cc3d6cc1f6cc016cbe36cbc66cba86cb8b6cb6d6cb506cb3,
        0x36cb166caf86cadb6cabe6caa26ca856ca686ca4b6ca2f6ca126c9f66c9da6c9,
        0xbe6c9a16c9856c9696c94d6c9316c9166c8fa6c8de6c8c36c8a76c88c6c8716c,
        0x8556c83a6c81f6c8046c7e96c7ce6c7b36c7996c77e6c7636c7496c72e6c7146,
        0xc6fa6c6df6c6c56c6ab6c6916c6776c65d6c6436c62a6c6106c5f66c5dd6c5c3,
        0x6c5aa6c5916c5776c55e6c5456c52c6c5136c4fa6c4e16c4c96c4b06c4976c47,
        0xf6c4666c44e6c4356c41d6c4056c3ed6c3d56c3bd6c3a56c38d6c3756c35d6c3,
        0x466c32e6c3166c2ff6c2e76c2d06c2b96c2a26c28a6c2736c25c6c2456c22e6c,
        0x2186c2016c1ea6c1d36c1bd6c1a66c1906c1796c1636c14d6c1376c1216c10a6,
        0xc0f46c0df6c0c96c0b36c09d6c0876c0726c05c6c0476c0316c01c6c0066bff1,
        0x6bfdc6bfc76bfb26bf9d6bf886bf736bf5e6bf496bf356bf206bf0b6bef76bee,
        0x26bece6beba6bea56be916be7d6be696be556be416be2d6be196be056bdf16bd,
        0xde6bdca6bdb66bda36bd8f6bd7c6bd696bd556bd426bd2f6bd1c6bd096bcf66b,
        0xce36bcd06bcbd6bcab6bc986bc856bc736bc606bc4e6bc3b6bc296bc176bc046,
        0xbbf26bbe06bbce6bbbc6bbaa6bb986bb866bb746bb636bb516bb3f6bb2e6bb1c,
        0x6bb0b6bafa6bae86bad76bac66bab56baa36ba926ba816ba716ba606ba4f6ba3,
        0xe6ba2d6ba1d6ba0c6b9fb6b9eb6b9db6b9ca6b9ba6b9aa6b9996b9896b9796b9,
        0x696b9596b9496b9396b9296b91a6b90a6b8fa6b8ea6b8db6b8cb6b8bc6b8ad6b,
        0x89d6b88e6b87f6b86f6b8606b8516b8426b8336b8246b8156b8076b7f86b7e96,
        0xb7db6b7cc6b7bd6b7af6b7a16b7926b7846b7766b7676b7596b74b6b73d6b72f,
        0x6b7216b7136b7056b6f76b6ea6b6dc6b6ce6b6c16b6b36b6a66b6986b68b6b67,
        0xe6b6706b6636b6566b6496b63c6b62f6b6226b6156b6086b5fb6b5ef6b5e26b5,
        0xd56b5c96b5bc6b5b06b5a36b5976b58b6b57e6b5726b5666b55a6b54e6b5426b,
        0x5366b52a6b51e6b5126b5076b4fb6b4ef6b4e46b4d86b4cd6b4c16b4b66b4ab6,
        0xb49f6b4946b4896b47e6b4736b4686b45d6b4526b4476b43c6b4316b4276b41c,
        0x6b4126b4076b3fd6b3f26b3e86b3dd6b3d36b3c96b3bf6b3b56b3aa6b3a06b39,
        0x66b38d6b3836b3796b36f6b3656b35c6b3526b3496b33f6b3366b32c6b3236b3,
        0x1a6b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2c06b2b76b2ae6b,
        0x2a66b29d6b2956b28c6b2846b27b6b2736b26b6b2636b25a6b2526b24a6b2426,
        0xb23a6b2336b22b6b2236b21b6b2146b20c6b2046b1fd6b1f56b1ee6b1e76b1df,
        0x6b1d86b1d16b1ca6b1c36b1bc6b1b56b1ae6b1a76b1a06b1996b1936b18c6b18,
        0x56b17f6b1786b1726b16b6b1656b15f6b1596b1526b14c6b1466b1406b13a6b1,
        0x346b12f6b1296b1236b11d6b1186b1126b10d6b1076b1026b0fc6b0f76b0f26b,
        0x0ed6b0e76b0e26b0dd6b0d86b0d36b0ce6b0ca6b0c56b0c06b0bc6b0b76b0b26,
        0xb0ae6b0a96b0a56b0a16b09d6b0986b0946b0906b08c6b0886b0846b0806b07c,
        0x6b0796b0756b0716b06e6b06a6b0676b0636b0606b05d6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0286b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 187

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
        checkHeight grid (reachTick 140 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 187 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 187 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 187 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 187 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 187 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 187 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P187
