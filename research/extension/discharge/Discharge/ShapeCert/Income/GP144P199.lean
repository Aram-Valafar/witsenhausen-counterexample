import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf579bd479b9d79b5179af079a7d799f57995d798b3797fa797317965,
        0xc7957a7948d79395792957918d7907f78f6a78e5078d3278c1178aec789c5788,
        0x9c78773786497851e783f3782c9781a07807977f5277e2d77d0977be877ac877,
        0x9aa7788f777767765f7754b774397732a7721d771137700c76f0676e0476d047,
        0x6c0776b0c76a147691e7682b7673a7664c765617647776391762ac761ca760ea,
        0x7600c75f3175e5875d8175cac75bd975b0975a3a7596d758a3757da757147564,
        0xf7558c754cb7540c7534f75293751d9751217506a74fb674f0374e5174da174c,
        0xf374c4674b9a74af074a48749a1748fb74857747b47471374673745d47453674,
        0x49a743ff74366742cd74236741a07410b7407773fe473f5373ec373e3373da57,
        0x3d1873c8c73c0173b7773aee73a65739de73958738d37384f737cc73749736c8,
        0x73647735c773549734cb7344d733d173356732db73261731e873170730f97308,
        0x27300c72f9772f2272eaf72e3c72dc972d5872ce772c7772c0772b9872b2a72a,
        0xbd72a50729e4729787290d728a372839727d072768727007269972632725cc72,
        0x566725017249d72439723d67237372311722af7224e721ed7218d7212e720cf7,
        0x20707201271fb471f5771efb71e9e71e4371de871d8d71d3371cd971c7f71c26,
        0x71bce71b7671b1e71ac771a7071a1a719c47196f7191a718c5718717181d717c,
        0x97177671724716d1716807162e715dd7158c7153c714ec7149c7144d713fe713,
        0xaf7136171313712c6712797122c711df7119371148710fc710b1710667101c70,
        0xfd170f8870f3e70ef570eac70e6370e1b70dd370d8b70d4470cfd70cb670c707,
        0x0c2970be470b9e70b5970b1470acf70a8a70a4670a02709bf7097b70938708f5,
        0x708b3708707082e707ec707ab7076a70729706e8706a77066770627705e7705a,
        0x87056870529704ea704ac7046e7042f703f2703b47037770339702fc702c0702,
        0x83702477020b701cf70193701587011d700e2700a77006d700326fff86ffbe6f,
        0xf856ff4b6ff126fed96fea06fe676fe2f6fdf76fdbf6fd876fd4f6fd176fce06,
        0xfca96fc726fc3c6fc056fbcf6fb986fb636fb2d6faf76fac26fa8d6fa576fa23,
        0x6f9ee6f9b96f9856f9516f91d6f8e96f8b56f8826f84f6f81c6f7e96f7b66f78,
        0x36f7516f71f6f6ec6f6ba6f6896f6576f6266f5f46f5c36f5926f5616f5316f5,
        0x006f4d06f4a06f4706f4406f4106f3e06f3b16f3826f3526f3236f2f56f2c66f,
        0x2976f2696f23b6f20d6f1df6f1b16f1836f1566f1286f0fb6f0ce6f0a16f0746,
        0xf0476f01b6efee6efc26ef966ef6a6ef3e6ef126eee76eebb6ee906ee656ee3a,
        0x6ee0f6ede46edb96ed8f6ed646ed3a6ed106ece66ecbc6ec926ec686ec3f6ec1,
        0x56ebec6ebc36eb9a6eb716eb486eb1f6eaf76eace6eaa66ea7e6ea566ea2e6ea,
        0x066e9de6e9b66e98f6e9686e9406e9196e8f26e8cb6e8a46e87e6e8576e8306e,
        0x80a6e7e46e7be6e7986e7726e74c6e7266e7006e6db6e6b66e6906e66b6e6466,
        0xe6216e5fc6e5d76e5b36e58e6e56a6e5456e5216e4fd6e4d96e4b56e4916e46d,
        0x6e44a6e4266e4036e3e06e3bc6e3996e3766e3536e3306e30e6e2eb6e2c86e2a,
        0x66e2846e2616e23f6e21d6e1fb6e1d96e1b86e1966e1746e1536e1316e1106e0,
        0xef6e0ce6e0ad6e08c6e06b6e04a6e02a6e0096dfe86dfc86dfa86df886df676d,
        0xf476df276df086dee86dec86dea96de896de6a6de4a6de2b6de0c6dded6ddce6,
        0xddaf6dd906dd716dd536dd346dd166dcf76dcd96dcbb6dc9c6dc7e6dc606dc42,
        0x6dc256dc076dbe96dbcc6dbae6db916db736db566db396db1c6daff6dae26dac,
        0x56daa86da8c6da6f6da526da366da1a6d9fd6d9e16d9c56d9a96d98d6d9716d9,
        0x556d9396d91d6d9026d8e66d8cb6d8af6d8946d8796d85e6d8436d8286d80d6d,
        0x7f26d7d76d7bc6d7a26d7876d76d6d7526d7386d71d6d7036d6e96d6cf6d6b56,
        0xd69b6d6816d6676d64e6d6346d61b6d6016d5e86d5ce6d5b56d59c6d5836d569,
        0x6d5506d5386d51f6d5066d4ed6d4d46d4bc6d4a36d48b6d4726d45a6d4426d42,
        0xa6d4126d3f96d3e16d3ca6d3b26d39a6d3826d36b6d3536d33b6d3246d30d6d2,
        0xf56d2de6d2c76d2b06d2996d2826d26b6d2546d23d6d2266d2106d1f96d1e26d,
        0x1cc6d1b56d19f6d1896d1736d15c6d1466d1306d11a6d1046d0ef6d0d96d0c36,
        0xd0ad6d0986d0826d06d6d0576d0426d02d6d0176d0026cfed6cfd86cfc36cfae,
        0x6cf996cf856cf706cf5b6cf476cf326cf1d6cf096cef56cee06cecc6ceb86cea,
        0x46ce906ce7c6ce686ce546ce406ce2c6ce186ce056cdf16cdde6cdca6cdb76cd,
        0xa36cd906cd7d6cd6a6cd566cd436cd306cd1d6cd0a6ccf86cce56ccd26ccbf6c,
        0xcad6cc9a6cc886cc756cc636cc516cc3e6cc2c6cc1a6cc086cbf66cbe46cbd26,
        0xcbc06cbae6cb9c6cb8b6cb796cb676cb566cb446cb336cb226cb106caff6caee,
        0x6cadd6cacc6cabb6caaa6ca996ca886ca776ca666ca556ca456ca346ca246ca1,
        0x36ca036c9f26c9e26c9d26c9c26c9b16c9a16c9916c9816c9716c9616c9526c9,
        0x426c9326c9226c9136c9036c8f46c8e46c8d56c8c56c8b66c8a76c8986c8896c,
        0x8796c86a6c85b6c84c6c83e6c82f6c8206c8116c8036c7f46c7e56c7d76c7c96,
        0xc7ba6c7ac6c79e6c78f6c7816c7736c7656c7576c7496c73b6c72d6c71f6c712,
        0x6c7046c6f66c6e96c6db6c6cd6c6c06c6b36c6a56c6986c68b6c67e6c6706c66,
        0x36c6566c6496c63c6c62f6c6236c6166c6096c5fc6c5f06c5e36c5d76c5ca6c5,
        0xbe6c5b26c5a56c5996c58d6c5816c5746c5686c55c6c5506c5456c5396c52d6c,
        0x5216c5166c50a6c4fe6c4f36c4e76c4dc6c4d06c4c56c4ba6c4af6c4a36c4986,
        0xc48d6c4826c4776c46c6c4616c4576c44c6c4416c4366c42c6c4216c4176c40c,
        0x6c4026c3f86c3ed6c3e36c3d96c3cf6c3c46c3ba6c3b06c3a66c39d6c3936c38,
        0x96c37f6c3756c36c6c3626c3596c34f6c3466c33c6c3336c32a6c3216c3176c3,
        0x0e6c3056c2fc6c2f36c2ea6c2e16c2d86c2d06c2c76c2be6c2b66c2ad6c2a56c,
        0x29c6c2946c28b6c2836c27b6c2736c26a6c2626c25a6c2526c24a6c2426c23b6,
        0xc2336c22b6c2236c21c6c2146c20d6c2056c1fe6c1f66c1ef6c1e86c1e06c1d9,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1af6c1a86c1a26c19b6c1946c18e6c1876c18,
        0x16c17a6c1746c16e6c1676c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12b6c1266c1206c11a6c1156c10f6c10a6c1046c0ff6c0fa6c0f56c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cd6c0c86c0c36c0bf6c0ba6c0b56c0b16,
        0xc0ad6c0a86c0a46c0a06c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfa79be479bb879b7779b2179ab779a39799a9799087985679795796c6795e,
        0xa795037941079314792107910578ff378edc78dbf78ca078b7d78a577892f788,
        0x06786dc785b2784887835d782347810b77fe477ebe77d9a77c7777b5777a3877,
        0x91c77802776ea775d4774c1773b1772a3771977708e76f8876e8476d8376c847,
        0x6b8876a8f76998768a4767b2766c3765d6764eb764037631e7623a761597607a,
        0x75f9e75ec475dec75d1675c4275b7075aa1759d3759087583e75777756b1755e,
        0xd7552b7546b753ad752f0752367517d750c57501074f5c74ea974df874d4974c,
        0x9c74bf074b4574a9c749f47494e748a97480574763746c27462374585744e874,
        0x44c743b27431974281741ea74155740c17402d73f9b73f0a73e7b73dec73d5e7,
        0x3cd273c4673bbb73b3273aa973a227399b73915738917380d7378a7370873687,
        0x7360773588735097348c7340f73393733187329e73225731ac73134730bd7304,
        0x772fd172f5c72ee872e7572e0272d9072d1f72caf72c3f72bd072b6172af372a,
        0x8672a1a729ae72943728d87286e728057279c72734726cc72665725ff7259972,
        0x534724cf7246b72407723a472342722e07227e7221e721bd7215d720fe7209f7,
        0x204171fe371f8671f2971ecc71e7071e1571dba71d6071d0671cac71c5371bfa,
        0x71ba271b4a71af371a9c71a45719ef7199971944718ef7189b71847717f3717a,
        0x07174d716fb716a87165771605715b57156471514714c47147571425713d7713,
        0x887133a712ed7129f7125271206711b97116d71122710d67108b7104170ff670,
        0xfac70f6370f1970ed070e8870e3f70df770daf70d6870d2070cda70c9370c4d7,
        0x0c0670bc170b7b70b3670af170aad70a6870a24709e07099d7095970917708d4,
        0x708917084f7080d707cc7078a7074970708706c7706877064770607705c77058,
        0x8705497050a704cb7048d7044e70410703d370395703587031b702de702a1702,
        0x6570229701ed701b1701767013a700ff700c57008a7004f700156ffdb6ffa16f,
        0xf686ff2f6fef56febc6fe846fe4b6fe136fddb6fda36fd6b6fd336fcfc6fcc56,
        0xfc8e6fc576fc206fbea6fbb46fb7d6fb486fb126fadc6faa76fa726fa3d6fa08,
        0x6f9d46f99f6f96b6f9376f9036f8cf6f89c6f8686f8356f8026f7cf6f79d6f76,
        0xa6f7386f7056f6d36f6a26f6706f63e6f60d6f5dc6f5ab6f57a6f5496f5186f4,
        0xe86f4b86f4886f4586f4286f3f86f3c96f3996f36a6f33b6f30c6f2dd6f2af6f,
        0x2806f2526f2246f1f66f1c86f19a6f16c6f13f6f1126f0e46f0b76f08b6f05e6,
        0xf0316f0056efd86efac6ef806ef546ef286eefd6eed16eea66ee7a6ee4f6ee24,
        0x6edf96edcf6eda46ed796ed4f6ed256ecfb6ecd16eca76ec7d6ec546ec2a6ec0,
        0x16ebd76ebae6eb856eb5c6eb346eb0b6eae36eaba6ea926ea6a6ea426ea1a6e9,
        0xf26e9ca6e9a36e97b6e9546e92d6e9066e8df6e8b86e8916e86a6e8446e81d6e,
        0x7f76e7d16e7ab6e7856e75f6e7396e7136e6ee6e6c86e6a36e67e6e6596e6346,
        0xe60f6e5ea6e5c56e5a06e57c6e5586e5336e50f6e4eb6e4c76e4a36e47f6e45c,
        0x6e4386e4156e3f16e3ce6e3ab6e3886e3656e3426e31f6e2fc6e2da6e2b76e29,
        0x56e2736e2506e22e6e20c6e1ea6e1c86e1a76e1856e1646e1426e1216e1006e0,
        0xde6e0bd6e09c6e07b6e05b6e03a6e0196dff96dfd86dfb86df986df776df576d,
        0xf376df176def86ded86deb86de996de796de5a6de3b6de1b6ddfc6dddd6ddbe6,
        0xdd9f6dd816dd626dd436dd256dd066dce86dcca6dcab6dc8d6dc6f6dc516dc34,
        0x6dc166dbf86dbda6dbbd6db9f6db826db656db486db2a6db0d6daf06dad36dab,
        0x76da9a6da7d6da616da446da286da0b6d9ef6d9d36d9b76d99b6d97f6d9636d9,
        0x476d92b6d9106d8f46d8d96d8bd6d8a26d8876d86b6d8506d8356d81a6d7ff6d,
        0x7e46d7ca6d7af6d7946d77a6d75f6d7456d72b6d7106d6f66d6dc6d6c26d6a86,
        0xd68e6d6746d65b6d6416d6276d60e6d5f46d5db6d5c26d5a86d58f6d5766d55d,
        0x6d5446d52b6d5126d4f96d4e16d4c86d4b06d4976d47f6d4666d44e6d4366d41,
        0xe6d4066d3ed6d3d66d3be6d3a66d38e6d3766d35f6d3476d3306d3186d3016d2,
        0xea6d2d26d2bb6d2a46d28d6d2766d25f6d2486d2326d21b6d2046d1ee6d1d76d,
        0x1c16d1aa6d1946d17e6d1686d1516d13b6d1256d10f6d0f96d0e46d0ce6d0b86,
        0xd0a36d08d6d0786d0626d04d6d0376d0226d00d6cff86cfe36cfce6cfb96cfa4,
        0x6cf8f6cf7a6cf656cf516cf3c6cf286cf136ceff6ceeb6ced66cec26ceae6ce9,
        0xa6ce866ce726ce5e6ce4a6ce366ce226ce0f6cdfb6cde76cdd46cdc06cdad6cd,
        0x9a6cd866cd736cd606cd4d6cd3a6cd276cd146cd016ccee6ccdb6ccc96ccb66c,
        0xca46cc916cc7f6cc6c6cc5a6cc476cc356cc236cc116cbff6cbed6cbdb6cbc96,
        0xcbb76cba56cb946cb826cb706cb5f6cb4d6cb3c6cb2a6cb196cb086caf66cae5,
        0x6cad46cac36cab26caa16ca906ca7f6ca6f6ca5e6ca4d6ca3c6ca2c6ca1b6ca0,
        0xb6c9fb6c9ea6c9da6c9ca6c9b96c9a96c9996c9896c9796c9696c9596c94a6c9,
        0x3a6c92a6c91b6c90b6c8fb6c8ec6c8dc6c8cd6c8be6c8ae6c89f6c8906c8816c,
        0x8726c8636c8546c8456c8366c8276c8196c80a6c7fb6c7ed6c7de6c7d06c7c16,
        0xc7b36c7a56c7966c7886c77a6c76c6c75e6c7506c7426c7346c7266c7186c70b,
        0x6c6fd6c6ef6c6e26c6d46c6c76c6b96c6ac6c69f6c6916c6846c6776c66a6c65,
        0xd6c6506c6436c6366c6296c61c6c6106c6036c5f66c5ea6c5dd6c5d16c5c46c5,
        0xb86c5ab6c59f6c5936c5876c57b6c56e6c5626c5566c54b6c53f6c5336c5276c,
        0x51b6c5106c5046c4f96c4ed6c4e26c4d66c4cb6c4bf6c4b46c4a96c49e6c4936,
        0xc4886c47d6c4726c4676c45c6c4516c4466c43c6c4316c4276c41c6c4126c407,
        0x6c3fd6c3f26c3e86c3de6c3d46c3ca6c3bf6c3b56c3ab6c3a26c3986c38e6c38,
        0x46c37a6c3716c3676c35d6c3546c34a6c3416c3386c32e6c3256c31c6c3136c3,
        0x0a6c3016c2f86c2ef6c2e66c2dd6c2d46c2cb6c2c36c2ba6c2b16c2a96c2a06c,
        0x2986c2906c2876c27f6c2776c26f6c2666c25e6c2566c24e6c2466c23e6c2376,
        0xc22f6c2276c2206c2186c2106c2096c2016c1fa6c1f36c1eb6c1e46c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a56c19e6c1986c1916c18a6c1846c17,
        0xd6c1776c1716c16a6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1286c1236c11d6c1186c1126c10d6c1076c1026c0fc6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0816c07e6c07a,
        0x6c0766c0736c06f6c06b6c0686c0656c0616c05e6c05b6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 199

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
        checkHeight grid (reachTick 144 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 199 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 199 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 199 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 199 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 199 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 199 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P199
