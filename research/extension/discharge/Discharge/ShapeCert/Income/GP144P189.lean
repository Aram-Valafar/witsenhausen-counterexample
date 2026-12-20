import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fd773f3773e3773cc773af7738c7736277332772fd772c1772807723,
        0x9771ed7719b77144770e9770887702476fba76f4d76edb76e6676ded76d7076c,
        0xf076c6d76be776b5e76ad276a44769b4769227688d767f77675f766c67662b76,
        0x58e764f176453763b37631376272761d07612e7608b75fe875f4575ea175dfd7,
        0x5d5975cb575c1275b6e75aca75a2675983758e07583d7579b756f975657755b6,
        0x7551575475753d67533775298751fa7515d750c07502474f8974eee74e5474db,
        0xb74d2374c8b74bf474b5d74ac874a337499f7490b74879747e774756746c5746,
        0x36745a7745197448c743ff74373742e87425e741d57414c740c47403d73fb773,
        0xf3173eac73e2873da473d2173c9f73c1e73b9e73b1e73a9f73a20739a3739267,
        0x38a97382e737b373738736bf73646735ce73556734df73469733f37337e7330a,
        0x7329673223731b17313f730ce7305d72fed72f7e72f0f72ea172e3472dc772d5,
        0xa72cee72c8372c1872bae72b4472adb72a7372a0b729a37293d728d672870728,
        0x0b727a672742726de7267b72618725b672554724f27249272431723d17237272,
        0x313722b472256721f97219c7213f720e3720877202c71fd171f7671f1c71ec37,
        0x1e6971e1171db871d6071d0971cb271c5b71c0571baf71b5971b0471aaf71a5b,
        0x71a07719b3719607190d718ba7186871817717c57177471723716d3716837163,
        0x3715e47159571546714f8714aa7145d7140f713c27137671329712dd71292712,
        0x46711fb711b1711667111c710d2710897104070ff770fae70f6670f1e70ed670,
        0xe8f70e4870e0170dba70d7470d2e70ce870ca370c5d70c1970bd470b8f70b4b7,
        0x0b0870ac470a8170a3e709fb709b87097670934708f2708b17086f7082e707ee,
        0x707ad7076d7072d706ed706ad7066e7062f705f0705b17057370535704f7704b,
        0x97047b7043e70401703c4703887034b7030f702d3702977025c70220701e5701,
        0xaa7017070135700fb700c1700877004d700146ffdb6ffa26ff696ff306fef76f,
        0xebf6fe876fe4f6fe176fde06fda96fd716fd3b6fd046fccd6fc976fc616fc2a6,
        0xfbf56fbbf6fb896fb546fb1f6faea6fab56fa816fa4c6fa186f9e46f9b06f97c,
        0x6f9496f9156f8e26f8af6f87c6f8496f8176f7e46f7b26f7806f74e6f71c6f6e,
        0xb6f6b96f6886f6576f6266f5f56f5c46f5946f5636f5336f5036f4d36f4a36f4,
        0x746f4446f4156f3e66f3b76f3886f3596f32b6f2fc6f2ce6f2a06f2726f2446f,
        0x2166f1e86f1bb6f18e6f1616f1336f1076f0da6f0ad6f0816f0546f0286effc6,
        0xefd06efa46ef796ef4d6ef226eef66eecb6eea06ee756ee4a6ee206edf56edcb,
        0x6eda06ed766ed4c6ed226ecf96eccf6eca56ec7c6ec536ec2a6ec006ebd86eba,
        0xf6eb866eb5d6eb356eb0d6eae46eabc6ea946ea6c6ea456ea1d6e9f66e9ce6e9,
        0xa76e9806e9596e9326e90b6e8e46e8bd6e8976e8706e84a6e8246e7fe6e7d86e,
        0x7b26e78c6e7676e7416e71c6e6f66e6d16e6ac6e6876e6626e63d6e6196e5f46,
        0xe5cf6e5ab6e5876e5636e53e6e51a6e4f76e4d36e4af6e48c6e4686e4456e421,
        0x6e3fe6e3db6e3b86e3956e3726e3506e32d6e30a6e2e86e2c66e2a46e2816e25,
        0xf6e23d6e21c6e1fa6e1d86e1b76e1956e1746e1526e1316e1106e0ef6e0ce6e0,
        0xad6e08c6e06c6e04b6e02b6e00a6dfea6dfca6dfaa6df8a6df6a6df4a6df2a6d,
        0xf0a6deeb6decb6deac6de8c6de6d6de4e6de2f6de106ddf16ddd26ddb36dd956,
        0xdd766dd586dd396dd1b6dcfd6dcde6dcc06dca26dc846dc676dc496dc2b6dc0d,
        0x6dbf06dbd36dbb56db986db7b6db5e6db406db246db076daea6dacd6dab06da9,
        0x46da776da5b6da3f6da226da066d9ea6d9ce6d9b26d9966d97a6d95f6d9436d9,
        0x276d90c6d8f06d8d56d8ba6d89e6d8836d8686d84d6d8326d8176d7fd6d7e26d,
        0x7c76d7ad6d7926d7786d75e6d7436d7296d70f6d6f56d6db6d6c16d6a76d68d6,
        0xd6746d65a6d6416d6276d60e6d5f46d5db6d5c26d5a96d5906d5776d55e6d545,
        0x6d52c6d5136d4fb6d4e26d4c96d4b16d4996d4806d4686d4506d4386d4206d40,
        0x86d3f06d3d86d3c06d3a86d3916d3796d3626d34a6d3336d31b6d3046d2ed6d2,
        0xd66d2bf6d2a86d2916d27a6d2636d24c6d2366d21f6d2086d1f26d1db6d1c56d,
        0x1af6d1986d1826d16c6d1566d1406d12a6d1146d0ff6d0e96d0d36d0bd6d0a86,
        0xd0926d07d6d0686d0526d03d6d0286d0136cffe6cfe96cfd46cfbf6cfaa6cf95,
        0x6cf806cf6c6cf576cf436cf2e6cf1a6cf066cef16cedd6cec96ceb56cea16ce8,
        0xd6ce796ce656ce516ce3d6ce2a6ce166ce026cdef6cddb6cdc86cdb56cda16cd,
        0x8e6cd7b6cd686cd556cd426cd2f6cd1c6cd096ccf66cce46ccd16ccbe6ccac6c,
        0xc996cc876cc746cc626cc506cc3e6cc2c6cc196cc076cbf56cbe46cbd26cbc06,
        0xcbae6cb9c6cb8b6cb796cb686cb566cb456cb336cb226cb116cb006caee6cadd,
        0x6cacc6cabb6caaa6ca996ca896ca786ca676ca576ca466ca356ca256ca146ca0,
        0x46c9f46c9e46c9d36c9c36c9b36c9a36c9936c9836c9736c9636c9536c9446c9,
        0x346c9246c9156c9056c8f66c8e66c8d76c8c86c8b96c8a96c89a6c88b6c87c6c,
        0x86d6c85e6c84f6c8406c8326c8236c8146c8066c7f76c7e86c7da6c7cc6c7bd6,
        0xc7af6c7a16c7926c7846c7766c7686c75a6c74c6c73e6c7316c7236c7156c707,
        0x6c6fa6c6ec6c6df6c6d16c6c46c6b66c6a96c69c6c68f6c6816c6746c6676c65,
        0xa6c64d6c6406c6336c6276c61a6c60d6c6016c5f46c5e76c5db6c5ce6c5c26c5,
        0xb66c5a96c59d6c5916c5856c5796c56d6c5616c5556c5496c53d6c5316c5266c,
        0x51a6c50e6c5036c4f76c4ec6c4e06c4d56c4ca6c4be6c4b36c4a86c49d6c4926,
        0xc4876c47c6c4716c4666c45b6c4516c4466c43b6c4316c4266c41b6c4116c407,
        0x6c3fc6c3f26c3e86c3de6c3d36c3c96c3bf6c3b56c3ab6c3a16c3986c38e6c38,
        0x46c37a6c3716c3676c35e6c3546c34b6c3416c3386c32f6c3256c31c6c3136c3,
        0x0a6c3016c2f86c2ef6c2e66c2dd6c2d56c2cc6c2c36c2bb6c2b26c2a96c2a16c,
        0x2996c2906c2886c2806c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2386,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f46c1ec6c1e56c1de6c1d7,
        0x6c1d06c1c96c1c26c1bb6c1b46c1ad6c1a66c1a06c1996c1926c18c6c1856c17,
        0xf6c1786c1726c16c6c1656c15f6c1596c1536c14d6c1476c1416c13b6c1356c1,
        0x2f6c12a6c1246c11e6c1196c1136c10e6c1086c1036c0fe6c0f86c0f36c0ee6c,
        0x0e96c0e46c0df6c0da6c0d56c0d06c0cc6c0c76c0c26c0be6c0b96c0b56c0b06,
        0xc0ac6c0a76c0a36c09f6c09b6c0966c0926c08e6c08a6c0866c0836c07f6c07b,
        0x6c0776c0746c0706c06d6c0696c0666c0626c05f6c05c6c0596c0556c0526c04,
        0xf6c04c6c0496c0476c0446c0416c03e6c03c6c0396c0366c0346c0326c02f6c0,
        0x2d6c02b6c0286c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fe773f8773eb773d7773bd7739d773777734a77317772df772a07725c7721,
        0x3771c47717077117770b97705676fef76f8376f1476ea076e2976dae76d2f76c,
        0xae76c2976ba276b1876a8b769fc7696a768d776842767ab7671276678765dc76,
        0x540764a27640376363762c2762217617f760dc7603a75f9675ef375e4f75dab7,
        0x5d0775c6375bbf75b1b75a78759d4759317588e757ec7574a756a87560675565,
        0x754c57542575386752e775249751ab7510e7507274fd674f3b74ea174e0774d6,
        0xf74cd674c3f74ba874b1274a7d749e874955748c27482f7479e7470d7467d745,
        0xee74560744d274445743b97432e742a37421974190741087408073ff973f7373,
        0xeee73e6973de673d6373ce073c5f73bde73b5d73ade73a5f739e173964738e77,
        0x386b737f073775736fb736827360a735927351b734a47342e733b973344732d0,
        0x7325d731ea7317873106730967302572fb672f4772ed872e6a72dfd72d9072d2,
        0x472cb872c4d72be372b7972b1072aa772a3f729d77297072909728a37283d727,
        0xd87277472710726ac72649725e77258572523724c27246172401723a17234272,
        0x2e47228572228721ca7216d72111720b57205971ffe71fa371f4971eef71e967,
        0x1e3d71de471d8c71d3471cdd71c8671c3071bda71b8471b2e71ad971a8571a31,
        0x719dd7198971936718e4718917183f717ee7179d7174c716fb716ab7165b7160,
        0xc715bc7156e7151f714d17148371436713e97139c7134f71303712b87126c712,
        0x21711d67118b71141710f7710ad710647101b70fd270f8a70f4270efa70eb270,
        0xe6b70e2470ddd70d9770d5170d0b70cc570c8070c3b70bf670bb270b6d70b297,
        0x0ae670aa270a5f70a1c709d9709977095570913708d1708907084f7080e707cd,
        0x7078d7074d7070d706cd7068d7064e7060f705d1705927055470516704d87049,
        0xa7045d70420703e3703a6703697032d702f1702b57027a7023e70203701c8701,
        0x8d7015270118700de700a47006a700316fff76ffbe6ff856ff4c6ff146fedb6f,
        0xea36fe6b6fe336fdfc6fdc46fd8d6fd566fd1f6fce86fcb26fc7c6fc456fc106,
        0xfbda6fba46fb6f6fb3a6fb056fad06fa9b6fa666fa326f9fe6f9ca6f9966f962,
        0x6f92f6f8fc6f8c86f8956f8636f8306f7fd6f7cb6f7996f7676f7356f7036f6d,
        0x26f6a06f66f6f63e6f60d6f5dc6f5ac6f57b6f54b6f51b6f4eb6f4bb6f48b6f4,
        0x5c6f42d6f3fd6f3ce6f39f6f3706f3426f3136f2e56f2b76f2896f25b6f22d6f,
        0x1ff6f1d26f1a46f1776f14a6f11d6f0f06f0c36f0976f06b6f03e6f0126efe66,
        0xefba6ef8e6ef636ef376ef0c6eee16eeb66ee8b6ee606ee356ee0a6ede06edb6,
        0x6ed8b6ed616ed376ed0d6ece46ecba6ec916ec676ec3e6ec156ebec6ebc36eb9,
        0xa6eb726eb496eb216eaf96ead06eaa86ea806ea596ea316ea096e9e26e9ba6e9,
        0x936e96c6e9456e91e6e8f76e8d16e8aa6e8846e85d6e8376e8116e7eb6e7c56e,
        0x79f6e7796e7546e72e6e7096e6e46e6bf6e6996e6746e6506e62b6e6066e5e26,
        0xe5bd6e5996e5756e5506e52c6e5086e4e56e4c16e49d6e47a6e4566e4336e410,
        0x6e3ed6e3ca6e3a76e3846e3616e33e6e31c6e2f96e2d76e2b56e2926e2706e24,
        0xe6e22c6e20b6e1e96e1c76e1a66e1846e1636e1426e1216e1006e0df6e0be6e0,
        0x9d6e07c6e05c6e03b6e01b6dffa6dfda6dfba6df9a6df7a6df5a6df3a6df1a6d,
        0xefb6dedb6debc6de9c6de7d6de5e6de3e6de1f6de006dde26ddc36dda46dd856,
        0xdd676dd486dd2a6dd0c6dcee6dccf6dcb16dc936dc756dc586dc3a6dc1c6dbff,
        0x6dbe16dbc46dba66db896db6c6db4f6db326db156daf86dadb6dabf6daa26da8,
        0x66da696da4d6da306da146d9f86d9dc6d9c06d9a46d9886d96c6d9516d9356d9,
        0x1a6d8fe6d8e36d8c76d8ac6d8916d8766d85b6d8406d8256d80a6d7ef6d7d56d,
        0x7ba6d7a06d7856d76b6d7506d7366d71c6d7026d6e86d6ce6d6b46d69a6d6816,
        0xd6676d64d6d6346d61a6d6016d5e86d5ce6d5b56d59c6d5836d56a6d5516d538,
        0x6d5206d5076d4ee6d4d66d4bd6d4a56d48c6d4746d45c6d4446d42c6d4146d3f,
        0xc6d3e46d3cc6d3b46d39c6d3856d36d6d3566d33e6d3276d3106d2f86d2e16d2,
        0xca6d2b36d29c6d2856d26e6d2586d2416d22a6d2146d1fd6d1e76d1d06d1ba6d,
        0x1a46d18d6d1776d1616d14b6d1356d11f6d1096d0f46d0de6d0c86d0b36d09d6,
        0xd0886d0726d05d6d0486d0326d01d6d0086cff36cfde6cfc96cfb46cfa06cf8b,
        0x6cf766cf626cf4d6cf386cf246cf106cefb6cee76ced36cebf6ceab6ce976ce8,
        0x36ce6f6ce5b6ce476ce336ce206ce0c6cdf96cde56cdd26cdbe6cdab6cd986cd,
        0x856cd716cd5e6cd4b6cd386cd256cd126cd006cced6ccda6ccc86ccb56cca36c,
        0xc906cc7e6cc6b6cc596cc476cc356cc226cc106cbfe6cbec6cbdb6cbc96cbb76,
        0xcba56cb946cb826cb706cb5f6cb4d6cb3c6cb2b6cb196cb086caf76cae66cad5,
        0x6cac46cab36caa26ca916ca806ca706ca5f6ca4e6ca3e6ca2d6ca1d6ca0c6c9f,
        0xc6c9ec6c9db6c9cb6c9bb6c9ab6c99b6c98b6c97b6c96b6c95b6c94c6c93c6c9,
        0x2c6c91d6c90d6c8fe6c8ee6c8df6c8cf6c8c06c8b16c8a26c8936c8846c8756c,
        0x8666c8576c8486c8396c82a6c81c6c80d6c7fe6c7f06c7e16c7d36c7c46c7b66,
        0xc7a86c79a6c78b6c77d6c76f6c7616c7536c7456c7376c72a6c71c6c70e6c701,
        0x6c6f36c6e56c6d86c6ca6c6bd6c6b06c6a26c6956c6886c67b6c66e6c6616c65,
        0x46c6476c63a6c62d6c6206c6146c6076c5fa6c5ee6c5e16c5d56c5c86c5bc6c5,
        0xb06c5a36c5976c58b6c57f6c5736c5676c55b6c54f6c5436c5376c52c6c5206c,
        0x5146c5096c4fd6c4f26c4e66c4db6c4cf6c4c46c4b96c4ae6c4a26c4976c48c6,
        0xc4816c4766c46c6c4616c4566c44b6c4406c4366c42b6c4216c4166c40c6c401,
        0x6c3f76c3ed6c3e36c3d86c3ce6c3c46c3ba6c3b06c3a66c39c6c3936c3896c37,
        0xf6c3766c36c6c3626c3596c34f6c3466c33d6c3336c32a6c3216c3186c30f6c3,
        0x056c2fc6c2f46c2eb6c2e26c2d96c2d06c2c86c2bf6c2b66c2ae6c2a56c29d6c,
        0x2946c28c6c2846c27c6c2736c26b6c2636c25b6c2536c24b6c2436c23b6c2346,
        0xc22c6c2246c21d6c2156c20e6c2066c1ff6c1f76c1f06c1e96c1e16c1da6c1d3,
        0x6c1cc6c1c56c1be6c1b76c1b06c1aa6c1a36c19c6c1966c18f6c1886c1826c17,
        0xb6c1756c16f6c1686c1626c15c6c1566c1506c14a6c1446c13e6c1386c1326c1,
        0x2d6c1276c1216c11c6c1166c1116c10b6c1066c1006c0fb6c0f66c0f16c0ec6c,
        0x0e76c0e26c0dd6c0d86c0d36c0ce6c0c96c0c56c0c06c0bb6c0b76c0b26c0ae6,
        0xc0a96c0a56c0a16c09d6c0996c0946c0906c08c6c0886c0856c0816c07d6c079,
        0x6c0766c0726c06e6c06b6c0676c0646c0616c05d6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c0406c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c02a6c0276c0256c0236c0216c01f6c01d6c01c6c01a6c0186c0166c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 189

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
        checkHeight grid (reachTick 144 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 189 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 189 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 189 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 189 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 189 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 189 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P189
