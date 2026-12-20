import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f7793de793b3793777932b792d179265791ec79165790d17903078f8,
        0x478ecc78e0b78d3f78c6c78b9178aaf789c7788d9787e6786ef785f5784f6783,
        0xf5782f3781ee780e877fe077ed877dd077cc877bbf77ab8779b0778aa777a577,
        0x6a07759d7749b7739b7729c7719f770a476faa76eb276dbd76cc876bd676ae67,
        0x69f87690c7682276739766537656f7648d763ad762cf761f3761197604075f6a,
        0x75e9675dc475cf375c2575b5875a8d759c4758fd7583875774756b2755f27553,
        0x475477753bc753027524a75194750df7502c74f7b74ecb74e1c74d6f74cc374c,
        0x1974b7074ac974a237497e748db7483974798746f97465b745be745227448874,
        0x3ef74356742c07422a74195741027407073fde73f4e73ebf73e3173da473d187,
        0x3c8d73c0373b7a73af273a6b739e573960738db73858737d673754736d373654,
        0x735d573557734d97345d733e173366732ec73273731fb731837310c730967302,
        0x172fac72f3872ec572e5272de072d6f72cff72c8f72c2072bb272b4472ad772a,
        0x6a729fe7299372929728bf72855727ec727847271d726b67264f725e97258472,
        0x51f724bb72458723f47239272330722ce7226d7220d721ad7214e720ef720907,
        0x203271fd571f7871f1c71ec071e6471e0971dae71d5471cfa71ca171c4871bf0,
        0x71b9871b4171aea71a9371a3d719e7719917193c718e87189471840717ed7179,
        0xa71747716f5716a37165171600715b07155f7150f714c07147171422713d3713,
        0x8571337712ea7129d7125071203711b77116b71120710d57108a7103f70ff570,
        0xfab70f6270f1970ed070e8770e3f70df770daf70d6870d2170cda70c9470c4d7,
        0x0c0770bc270b7c70b3770af370aae70a6a70a26709e27099f7095c70919708d6,
        0x708947085270810707ce7078d7074c7070b706cb7068a7064a7060b705cb7058,
        0xc7054d7050e704cf704917045370415703d77039a7035c7031f702e3702a6702,
        0x6a7022e701f2701b67017b7014070105700ca7008f700557001b6ffe16ffa76f,
        0xf6e6ff346fefb6fec26fe8a6fe516fe196fde16fda96fd716fd396fd026fccb6,
        0xfc946fc5d6fc276fbf06fbba6fb846fb4e6fb196fae36faae6fa796fa446fa0f,
        0x6f9db6f9a66f9726f93e6f90a6f8d66f8a36f8706f83c6f8096f7d76f7a46f77,
        0x16f73f6f70d6f6db6f6a96f6776f6466f6156f5e36f5b26f5816f5516f5206f4,
        0xf06f4c06f48f6f45f6f4306f4006f3d16f3a16f3726f3436f3146f2e56f2b76f,
        0x2886f25a6f22c6f1fe6f1d06f1a26f1756f1476f11a6f0ed6f0c06f0936f0666,
        0xf03a6f00d6efe16efb56ef886ef5d6ef316ef056eeda6eeae6ee836ee586ee2d,
        0x6ee026edd76edad6ed826ed586ed2d6ed036ecd96ecb06ec866ec5c6ec336ec0,
        0x96ebe06ebb76eb8e6eb656eb3c6eb146eaeb6eac36ea9b6ea736ea4a6ea236e9,
        0xfb6e9d36e9ac6e9846e95d6e9356e90e6e8e76e8c16e89a6e8736e84d6e8266e,
        0x8006e7da6e7b36e78e6e7686e7426e71c6e6f76e6d16e6ac6e6876e6616e63c6,
        0xe6186e5f36e5ce6e5a96e5856e5616e53c6e5186e4f46e4d06e4ac6e4886e465,
        0x6e4416e41e6e3fa6e3d76e3b46e3916e36e6e34b6e3286e3056e2e36e2c06e29,
        0xe6e27c6e2596e2376e2156e1f36e1d16e1b06e18e6e16d6e14b6e12a6e1086e0,
        0xe76e0c66e0a56e0846e0646e0436e0226e0026dfe16dfc16dfa16df806df606d,
        0xf406df206df016dee16dec16dea26de826de636de436de246de056dde66ddc76,
        0xdda86dd896dd6b6dd4c6dd2e6dd0f6dcf16dcd26dcb46dc966dc786dc5a6dc3c,
        0x6dc1e6dc016dbe36dbc66dba86db8b6db6d6db506db336db166daf96dadc6dab,
        0xf6daa36da866da696da4d6da306da146d9f86d9dc6d9bf6d9a36d9876d96b6d9,
        0x506d9346d9186d8fd6d8e16d8c66d8aa6d88f6d8746d8596d83e6d8236d8086d,
        0x7ed6d7d26d7b76d79d6d7826d7686d74d6d7336d7196d6ff6d6e46d6ca6d6b06,
        0xd6976d67d6d6636d6496d6306d6166d5fd6d5e36d5ca6d5b16d5976d57e6d565,
        0x6d54c6d5336d51a6d5026d4e96d4d06d4b86d49f6d4876d46e6d4566d43e6d42,
        0x66d40e6d3f66d3de6d3c66d3ae6d3966d37e6d3676d34f6d3386d3206d3096d2,
        0xf26d2da6d2c36d2ac6d2956d27e6d2676d2506d2396d2236d20c6d1f66d1df6d,
        0x1c96d1b26d19c6d1866d16f6d1596d1436d12d6d1176d1016d0eb6d0d66d0c06,
        0xd0aa6d0956d07f6d06a6d0546d03f6d02a6d0146cfff6cfea6cfd56cfc06cfab,
        0x6cf966cf826cf6d6cf586cf446cf2f6cf1b6cf066cef26cede6cec96ceb56cea,
        0x16ce8d6ce796ce656ce516ce3d6ce2a6ce166ce026cdef6cddb6cdc86cdb46cd,
        0xa16cd8e6cd7a6cd676cd546cd416cd2e6cd1b6cd086ccf56cce36ccd06ccbd6c,
        0xcab6cc986cc866cc736cc616cc4e6cc3c6cc2a6cc186cc066cbf46cbe26cbd06,
        0xcbbe6cbac6cb9a6cb896cb776cb656cb546cb426cb316cb206cb0e6cafd6caec,
        0x6cadb6caca6cab96caa86ca976ca866ca756ca646ca546ca436ca326ca226ca1,
        0x16ca016c9f16c9e06c9d06c9c06c9b06c9a06c9906c9806c9706c9606c9506c9,
        0x406c9306c9216c9116c9026c8f26c8e36c8d36c8c46c8b56c8a56c8966c8876c,
        0x8786c8696c85a6c84b6c83c6c82d6c81f6c8106c8016c7f36c7e46c7d66c7c76,
        0xc7b96c7ab6c79c6c78e6c7806c7726c7646c7566c7486c73a6c72c6c71e6c710,
        0x6c7036c6f56c6e76c6da6c6cc6c6bf6c6b26c6a46c6976c68a6c67c6c66f6c66,
        0x26c6556c6486c63b6c62e6c6226c6156c6086c5fb6c5ef6c5e26c5d66c5c96c5,
        0xbd6c5b16c5a46c5986c58c6c5806c5746c5686c55c6c5506c5446c5386c52c6c,
        0x5206c5156c5096c4fd6c4f26c4e66c4db6c4d06c4c46c4b96c4ae6c4a36c4986,
        0xc48c6c4816c4766c46c6c4616c4566c44b6c4406c4366c42b6c4216c4166c40c,
        0x6c4016c3f76c3ed6c3e26c3d86c3ce6c3c46c3ba6c3b06c3a66c39c6c3926c38,
        0x86c37f6c3756c36b6c3626c3586c34f6c3456c33c6c3336c3296c3206c3176c3,
        0x0e6c3056c2fc6c2f36c2ea6c2e16c2d86c2cf6c2c76c2be6c2b56c2ad6c2a46c,
        0x29c6c2936c28b6c2836c27a6c2726c26a6c2626c25a6c2526c24a6c2426c23a6,
        0xc2326c22b6c2236c21b6c2146c20c6c2056c1fd6c1f66c1ef6c1e76c1e06c1d9,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1af6c1a86c1a16c19b6c1946c18e6c1876c18,
        0x06c17a6c1746c16d6c1676c1616c15b6c1546c14e6c1486c1426c13d6c1376c1,
        0x316c12b6c1256c1206c11a6c1156c10f6c10a6c1046c0ff6c0fa6c0f46c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cd6c0c86c0c36c0be6c0ba6c0b56c0b16,
        0xc0ac6c0a86c0a46c0a06c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c05f6c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fc793ea793c87939579351792fe7929b79229791a97911b7908078fd978f2,
        0x778e6b78da478cd578bfe78b1f78a3a7894f7885e7876a786717857478475783,
        0x737826f7816a7806377f5b77e5377d4b77c4277b3b77a337792c778267772177,
        0x61e7751b7741a7731b7721d771217702676f2d76e3776d4276c4e76b5d76a6e7,
        0x698176896767ad766c6765e0764fd7641c7633d7626076185760ac75fd575f00,
        0x75e2c75d5b75c8b75bbe75af275a28759607589a757d5757137565275592754d,
        0x5754197535e752a6751ef751397508574fd374f2274e7374dc574d1974c6e74b,
        0xc474b1c74a76749d07492c7488a747e874748746aa7460c74570744d57443b74,
        0x3a27430b74275741df7414b740b87402773f9673f0673e7873dea73d5e73cd27,
        0x3c4873bbe73b3673aae73a28739a27391d7389a7381773795737147369373614,
        0x73595735187349b7341f733a473329732b073237731bf73147730d17305b72fe,
        0x672f7272efe72e8b72e1972da872d3772cc772c5772be972b7b72b0d72aa072a,
        0x34729c97295e728f37288a72821727b872750726e9726827261c725b77255272,
        0x4ed7248972426723c372361722ff7229e7223d721dd7217d7211e720bf720617,
        0x200471fa671f4a71eed71e9271e3671ddc71d8171d2771cce71c7571c1c71bc4,
        0x71b6c71b1571abe71a6871a12719bc7196771912718be7186a71816717c37177,
        0x07171e716cc7167a71629715d87158771537714e77149871449713fa713ac713,
        0x5e71310712c37127671229711dd7119171146710fa710af710657101a70fd070,
        0xf8770f3d70ef470eab70e6370e1b70dd370d8c70d4470cfd70cb770c7070c2a7,
        0x0be570b9f70b5a70b1570ad070a8c70a4870a04709c17097d7093a708f7708b5,
        0x7087370831707ef707ae7076c7072c706eb706aa7066a7062a705eb705ab7056,
        0xc7052d704ee704b07047270434703f6703b87037b7033e70301702c470288702,
        0x4c70210701d4701987015d70122700e7700ad70072700386fffe6ffc46ff8a6f,
        0xf516ff186fedf6fea66fe6d6fe356fdfd6fdc56fd8d6fd556fd1e6fce76fcaf6,
        0xfc796fc426fc0b6fbd56fb9f6fb696fb336fafe6fac96fa936fa5e6fa2a6f9f5,
        0x6f9c06f98c6f9586f9246f8f06f8bd6f8896f8566f8236f7f06f7bd6f78b6f75,
        0x86f7266f6f46f6c26f6906f65f6f62d6f5fc6f5cb6f59a6f5696f5386f5086f4,
        0xd86f4a76f4776f4486f4186f3e86f3b96f38a6f35a6f32c6f2fd6f2ce6f2a06f,
        0x2716f2436f2156f1e76f1b96f18b6f15e6f1316f1036f0d66f0a96f07c6f0506,
        0xf0236eff76efcb6ef9e6ef726ef476ef1b6eeef6eec46ee996ee6d6ee426ee17,
        0x6eded6edc26ed976ed6d6ed436ed186ecee6ecc46ec9b6ec716ec476ec1e6ebf,
        0x56ebcc6eba36eb7a6eb516eb286eb006ead76eaaf6ea876ea5e6ea366ea0f6e9,
        0xe76e9bf6e9986e9706e9496e9226e8fb6e8d46e8ad6e8866e8606e8396e8136e,
        0x7ed6e7c76e7a06e77b6e7556e72f6e7096e6e46e6be6e6996e6746e64f6e62a6,
        0xe6056e5e06e5bc6e5976e5736e54e6e52a6e5066e4e26e4be6e49a6e4766e453,
        0x6e42f6e40c6e3e96e3c56e3a26e37f6e35c6e3396e3176e2f46e2d16e2af6e28,
        0xd6e26a6e2486e2266e2046e1e26e1c16e19f6e17d6e15c6e13a6e1196e0f86e0,
        0xd76e0b66e0956e0746e0536e0326e0126dff16dfd16dfb16df906df706df506d,
        0xf306df106def16ded16deb16de926de726de536de346de156ddf66ddd76ddb86,
        0xdd996dd7a6dd5b6dd3d6dd1e6dd006dce26dcc36dca56dc876dc696dc4b6dc2d,
        0x6dc106dbf26dbd46dbb76db996db7c6db5f6db426db256db086daeb6dace6dab,
        0x16da946da786da5b6da3f6da226da066d9ea6d9cd6d9b16d9956d9796d95e6d9,
        0x426d9266d90a6d8ef6d8d36d8b86d89d6d8816d8666d84b6d8306d8156d7fa6d,
        0x7df6d7c56d7aa6d78f6d7756d75b6d7406d7266d70c6d6f16d6d76d6bd6d6a36,
        0xd68a6d6706d6566d63c6d6236d6096d5f06d5d76d5bd6d5a46d58b6d5726d559,
        0x6d5406d5276d50e6d4f56d4dd6d4c46d4ab6d4936d47b6d4626d44a6d4326d41,
        0xa6d4026d3ea6d3d26d3ba6d3a26d38a6d3736d35b6d3436d32c6d3156d2fd6d2,
        0xe66d2cf6d2b86d2a16d28a6d2736d25c6d2456d22e6d2176d2016d1ea6d1d46d,
        0x1bd6d1a76d1916d17a6d1646d14e6d1386d1226d10c6d0f66d0e06d0cb6d0b56,
        0xd09f6d08a6d0746d05f6d04a6d0346d01f6d00a6cff56cfe06cfcb6cfb66cfa1,
        0x6cf8c6cf776cf636cf4e6cf396cf256cf106cefc6cee86ced36cebf6ceab6ce9,
        0x76ce836ce6f6ce5b6ce476ce336ce206ce0c6cdf86cde56cdd16cdbe6cdab6cd,
        0x976cd846cd716cd5e6cd4b6cd376cd246cd126ccff6ccec6ccd96ccc66ccb46c,
        0xca16cc8f6cc7c6cc6a6cc586cc456cc336cc216cc0f6cbfd6cbeb6cbd96cbc76,
        0xcbb56cba36cb916cb806cb6e6cb5d6cb4b6cb3a6cb286cb176cb066caf46cae3,
        0x6cad26cac16cab06ca9f6ca8e6ca7d6ca6d6ca5c6ca4b6ca3b6ca2a6ca1a6ca0,
        0x96c9f96c9e86c9d86c9c86c9b86c9a86c9986c9886c9786c9686c9586c9486c9,
        0x386c9296c9196c9096c8fa6c8ea6c8db6c8cc6c8bc6c8ad6c89e6c88f6c8806c,
        0x8706c8616c8536c8446c8356c8266c8176c8096c7fa6c7eb6c7dd6c7ce6c7c06,
        0xc7b26c7a36c7956c7876c7796c76b6c75d6c74f6c7416c7336c7256c7176c709,
        0x6c6fc6c6ee6c6e16c6d36c6c66c6b86c6ab6c69e6c6906c6836c6766c6696c65,
        0xc6c64f6c6426c6356c6286c61b6c60f6c6026c5f56c5e96c5dc6c5d06c5c36c5,
        0xb76c5aa6c59e6c5926c5866c57a6c56e6c5626c5566c54a6c53e6c5326c5266c,
        0x51b6c50f6c5036c4f86c4ec6c4e16c4d56c4ca6c4bf6c4b36c4a86c49d6c4926,
        0xc4876c47c6c4716c4666c45b6c4516c4466c43b6c4306c4266c41b6c4116c406,
        0x6c3fc6c3f26c3e76c3dd6c3d36c3c96c3bf6c3b56c3ab6c3a16c3976c38d6c38,
        0x36c37a6c3706c3666c35d6c3536c34a6c3416c3376c32e6c3256c31b6c3126c3,
        0x096c3006c2f76c2ee6c2e56c2dc6c2d46c2cb6c2c26c2ba6c2b16c2a86c2a06c,
        0x2986c28f6c2876c27f6c2766c26e6c2666c25e6c2566c24e6c2466c23e6c2366,
        0xc22f6c2276c21f6c2186c2106c2096c2016c1fa6c1f26c1eb6c1e46c1dd6c1d5,
        0x6c1ce6c1c76c1c06c1b96c1b26c1ac6c1a56c19e6c1976c1916c18a6c1846c17,
        0xd6c1776c1706c16a6c1646c15e6c1586c1516c14b6c1456c13f6c13a6c1346c1,
        0x2e6c1286c1236c11d6c1176c1126c10c6c1076c1026c0fc6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c56c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09d6c0996c0956c0916c08d6c0896c0856c0816c07e6c07a,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05b6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 197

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
        checkHeight grid (reachTick 144 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 197 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 197 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 197 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 197 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 197 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 197 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P197
