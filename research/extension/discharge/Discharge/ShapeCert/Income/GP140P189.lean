import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fb773ed773d5773b4773897735677319772d47728777231771d37716,
        0xd771007708c7701176f9076f0876e7b76de976d5076cb476c1376b6d76ac476a,
        0x1776967768b3767fd7674476689765cb7650d7644c7638a762c6762027613d76,
        0x07775fb075ee975e2275d5a75c9275bcb75b0375a3b75975758ae757e8757227,
        0x565c75598754d4754117534f7528d751cc7510d7504e74f9074ed374e1774d5d,
        0x74ca374bea74b3274a7c749c6749117485e747ac746fb7464b7459c744ee7444,
        0x174396742ec742427419a740f37404d73fa873f0473e6273dc073d1f73c8073b,
        0xe173b4473aa873a0d73972738d973841737aa737147367e735ea73557734c573,
        0x433733a37331473285731f87316b730e07305572fcb72f4272eba72e3272dac7,
        0x2d2672ca272c1e72b9b72b1872a9772a167299672917728997281c7279f72723,
        0x726a87262d725b37253a724c27244a723d47235d722e872273721ff7218b7211,
        0x9720a67203571fc471f5471ee471e7571e0771d9971d2c71cbf71c5471be871b,
        0x7d71b1371aaa71a41719d87197071909718a27183c717d6717717170c716a871,
        0x645715e27157f7151d714bb7145a713fa7139a7133a712db7127c7121e711c07,
        0x116371106710aa7104e70ff370f9870f3d70ee370e8970e3070dd770d7f70d27,
        0x70ccf70c7870c2170bcb70b7570b1f70aca70a7570a21709cd7097970926708d,
        0x3708807082e707dd7078b7073a706e97069970649705f9705aa7055b7050d704,
        0xbe7047070423703d6703897033c702f0702a4702587020d701c2701777012d70,
        0x0e37009970050700066ffbe6ff756ff2d6fee56fe9d6fe566fe0f6fdc86fd816,
        0xfd3b6fcf56fcaf6fc6a6fc256fbe06fb9b6fb576fb136facf6fa8b6fa486fa05,
        0x6f9c26f9806f93e6f8fc6f8ba6f8786f8376f7f66f7b56f7756f7346f6f46f6b,
        0x56f6756f6366f5f76f5b86f5796f53b6f4fd6f4bf6f4816f4436f4066f3c96f3,
        0x8c6f3506f3136f2d76f29b6f25f6f2246f1e86f1ad6f1726f1386f0fd6f0c36f,
        0x0896f04f6f0156efdc6efa26ef696ef306eef86eebf6ee876ee4f6ee176eddf6,
        0xeda86ed706ed396ed026eccb6ec956ec5e6ec286ebf26ebbc6eb866eb516eb1b,
        0x6eae66eab16ea7c6ea486ea136e9df6e9ab6e9776e9436e9106e8dc6e8a96e87,
        0x66e8436e8106e7dd6e7ab6e7796e7466e7146e6e36e6b16e67f6e64e6e61d6e5,
        0xec6e5bb6e58a6e55a6e5296e4f96e4c96e4996e4696e4396e40a6e3da6e3ab6e,
        0x37c6e34d6e31e6e2f06e2c16e2936e2656e2366e2096e1db6e1ad6e1806e1526,
        0xe1256e0f86e0cb6e09e6e0716e0456e0186dfec6dfc06df946df686df3c6df11,
        0x6dee56deba6de8e6de636de386de0d6dde36ddb86dd8e6dd636dd396dd0f6dce,
        0x56dcbb6dc916dc686dc3e6dc156dbeb6dbc26db996db706db486db1f6daf66da,
        0xce6daa66da7d6da556da2d6da066d9de6d9b66d98f6d9676d9406d9196d8f26d,
        0x8cb6d8a46d87d6d8576d8306d80a6d7e46d7bd6d7976d7716d74b6d7266d7006,
        0xd6db6d6b56d6906d66b6d6456d6206d5fc6d5d76d5b26d58d6d5696d5456d520,
        0x6d4fc6d4d86d4b46d4906d46c6d4496d4256d4026d3de6d3bb6d3986d3756d35,
        0x26d32f6d30c6d2e96d2c76d2a46d2826d25f6d23d6d21b6d1f96d1d76d1b56d1,
        0x936d1726d1506d12f6d10d6d0ec6d0cb6d0aa6d0896d0686d0476d0266d0056c,
        0xfe56cfc46cfa46cf846cf636cf436cf236cf036cee36cec46cea46ce846ce656,
        0xce456ce266ce076cde86cdc86cda96cd8b6cd6c6cd4d6cd2e6cd106ccf16ccd3,
        0x6ccb46cc966cc786cc5a6cc3c6cc1e6cc006cbe26cbc56cba76cb896cb6c6cb4,
        0xf6cb316cb146caf76cada6cabd6caa06ca836ca676ca4a6ca2d6ca116c9f46c9,
        0xd86c9bc6c9a06c9836c9676c94b6c9306c9146c8f86c8dc6c8c16c8a56c88a6c,
        0x86e6c8536c8386c81d6c8026c7e76c7cc6c7b16c7966c77b6c7616c7466c72c6,
        0xc7116c6f76c6dd6c6c36c6a86c68e6c6746c65b6c6416c6276c60d6c5f46c5da,
        0x6c5c16c5a76c58e6c5756c55b6c5426c5296c5106c4f76c4de6c4c66c4ad6c49,
        0x46c47c6c4636c44b6c4326c41a6c4026c3ea6c3d16c3b96c3a16c38a6c3726c3,
        0x5a6c3426c32b6c3136c2fc6c2e46c2cd6c2b56c29e6c2876c2706c2596c2426c,
        0x22b6c2146c1fd6c1e76c1d06c1b96c1a36c18c6c1766c15f6c1496c1336c11d6,
        0xc1076c0f16c0db6c0c56c0af6c0996c0846c06e6c0586c0436c02d6c0186c003,
        0x6bfed6bfd86bfc36bfae6bf996bf846bf6f6bf5a6bf456bf316bf1c6bf076bef,
        0x36bede6beca6beb66bea16be8d6be796be656be516be3d6be296be156be016bd,
        0xed6bdda6bdc66bdb26bd9f6bd8b6bd786bd656bd516bd3e6bd2b6bd186bd056b,
        0xcf26bcdf6bccc6bcb96bca66bc946bc816bc6e6bc5c6bc496bc376bc256bc126,
        0xbc006bbee6bbdc6bbca6bbb86bba66bb946bb826bb706bb5e6bb4d6bb3b6bb2a,
        0x6bb186bb076baf56bae46bad36bac16bab06ba9f6ba8e6ba7d6ba6c6ba5b6ba4,
        0xa6ba3a6ba296ba186ba086b9f76b9e76b9d66b9c66b9b56b9a56b9956b9856b9,
        0x756b9656b9556b9456b9356b9256b9156b9056b8f66b8e66b8d76b8c76b8b86b,
        0x8a86b8996b88a6b87a6b86b6b85c6b84d6b83e6b82f6b8206b8116b8026b7f46,
        0xb7e56b7d66b7c86b7b96b7ab6b79c6b78e6b7806b7716b7636b7556b7476b739,
        0x6b72b6b71d6b70f6b7016b6f36b6e66b6d86b6ca6b6bd6b6af6b6a26b6946b68,
        0x76b67a6b66c6b65f6b6526b6456b6386b62b6b61e6b6116b6046b5f76b5eb6b5,
        0xde6b5d16b5c56b5b86b5ac6b59f6b5936b5876b57a6b56e6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50e6b5036b4f76b4eb6b4e06b4d46b4c96b4bd6b4b26,
        0xb4a76b49b6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42e6b423,
        0x6b4186b40e6b4036b3f96b3ee6b3e46b3da6b3cf6b3c56b3bb6b3b16b3a76b39,
        0xd6b3936b3896b37f6b3756b36b6b3626b3586b34f6b3456b33c6b3326b3296b3,
        0x1f6b3166b30d6b3046b2fb6b2f26b2e86b2e06b2d76b2ce6b2c56b2bc6b2b36b,
        0x2ab6b2a26b29a6b2916b2896b2806b2786b2706b2686b25f6b2576b24f6b2476,
        0xb23f6b2376b22f6b2286b2206b2186b2106b2096b2016b1fa6b1f26b1eb6b1e4,
        0x6b1dc6b1d56b1ce6b1c76b1c06b1b96b1b26b1ab6b1a46b19d6b1976b1906b18,
        0x96b1836b17c6b1766b16f6b1696b1636b15c6b1566b1506b14a6b1446b13e6b1,
        0x386b1326b12c6b1266b1216b11b6b1156b1106b10a6b1056b0ff6b0fa6b0f56b,
        0x0ef6b0ea6b0e56b0e06b0db6b0d66b0d16b0cc6b0c86b0c36b0be6b0b96b0b56,
        0xb0b06b0ac6b0a86b0a36b09f6b09b6b0966b0926b08e6b08a6b0866b0826b07e,
        0x6b07b6b0776b0736b0706b06c6b0696b0656b0626b05e6b05b6b0586b0556b05,
        0x16b04e6b04b6b0486b0466b0436b0406b03d6b03b6b0386b0356b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fe773f4773e1773c47739e7736f77338772f7772ad7725c77202771a07713,
        0x7770c67704e76fd076f4c76ec276e3276d9c76d0276c6376bc076b1876a6d769,
        0xbe7690c76857767a0766e67662a7656c764ac763ea76328762647619f760d976,
        0x01375f4c75e8575dbd75cf675c2e75b6675a9f759d7759117584a75784756be7,
        0x55fa7553675472753af752ed7522c7516c750ad74fef74f3174e7574db974cff,
        0x74c4674b8e74ad674a207496b748b77480574753746a2745f37454574497743e,
        0xb7434074296741ee74146740a073ffa73f5673eb273e1073d6f73ccf73c3073b,
        0x9273af673a5a739bf739257388d737f57375e736c973634735a07350e7347c73,
        0x3eb7335b732cc7323e731b1731257309a7300f72f8672efd72e7672def72d697,
        0x2ce472c5f72bdc72b5972ad872a56729d672957728d87285a727dd72761726e5,
        0x7266a725f072577724fe724867240f7239872322722ad72239721c572152720d,
        0xf7206d71ffc71f8c71f1c71ead71e3e71dd071d6271cf671c8971c1e71bb371b,
        0x4871ade71a7571a0c719a47193d718d57186f71809717a47173f716da7167671,
        0x613715b07154e714ec7148b7142a713ca7136a7130a712ab7124d711ef711927,
        0x1135710d87107c7102070fc570f6a70f1070eb670e5c70e0370dab70d5370cfb,
        0x70ca370c4c70bf670ba070b4a70af470a9f70a4b709f7709a37094f708fc708a,
        0xa7085770805707b47076370712706c17067170621705d27058370534704e5704,
        0x977044a703fc703af7036270316702ca7027e70233701e77019c701527010870,
        0x0be700747002b6ffe26ff996ff516ff096fec16fe796fe326fdeb6fda46fd5e6,
        0xfd186fcd26fc8c6fc476fc026fbbd6fb796fb356faf16faad6fa6a6fa276f9e4,
        0x6f9a16f95f6f91d6f8db6f8996f8586f8166f7d66f7956f7556f7146f6d46f69,
        0x56f6556f6166f5d76f5986f55a6f51c6f4de6f4a06f4626f4256f3e86f3ab6f3,
        0x6e6f3316f2f56f2b96f27d6f2416f2066f1cb6f1906f1556f11a6f0e06f0a66f,
        0x06c6f0326eff86efbf6ef866ef4d6ef146eedb6eea36ee6b6ee336edfb6edc36,
        0xed8c6ed556ed1e6ece76ecb06ec796ec436ec0d6ebd76eba16eb6c6eb366eb01,
        0x6eacc6ea976ea626ea2e6e9f96e9c56e9916e95d6e9296e8f66e8c26e88f6e85,
        0xc6e8296e7f76e7c46e7926e75f6e72d6e6fb6e6ca6e6986e6676e6356e6046e5,
        0xd36e5a36e5726e5416e5116e4e16e4b16e4816e4516e4216e3f26e3c36e3946e,
        0x3656e3366e3076e2d86e2aa6e27c6e24e6e21f6e1f26e1c46e1966e1696e13c6,
        0xe10e6e0e16e0b46e0886e05b6e02f6e0026dfd66dfaa6df7e6df526df266defb,
        0x6decf6dea46de796de4e6de236ddf86ddcd6dda36dd786dd4e6dd246dcfa6dcd,
        0x06dca66dc7c6dc536dc296dc006dbd76dbae6db856db5c6db336db0b6dae26da,
        0xba6da926da696da416da196d9f26d9ca6d9a26d97b6d9546d92c6d9056d8de6d,
        0x8b76d8916d86a6d8436d81d6d7f76d7d06d7aa6d7846d75e6d7396d7136d6ed6,
        0xd6c86d6a26d67d6d6586d6336d60e6d5e96d5c46d5a06d57b6d5576d5326d50e,
        0x6d4ea6d4c66d4a26d47e6d45b6d4376d4136d3f06d3cd6d3a96d3866d3636d34,
        0x06d31d6d2fb6d2d86d2b56d2936d2716d24e6d22c6d20a6d1e86d1c66d1a46d1,
        0x836d1616d13f6d11e6d0fd6d0db6d0ba6d0996d0786d0576d0366d0166cff56c,
        0xfd56cfb46cf946cf746cf536cf336cf136cef36ced46ceb46ce946ce756ce556,
        0xce366ce166cdf76cdd86cdb96cd9a6cd7b6cd5c6cd3e6cd1f6cd006cce26ccc4,
        0x6cca56cc876cc696cc4b6cc2d6cc0f6cbf16cbd36cbb66cb986cb7b6cb5d6cb4,
        0x06cb236cb066cae86cacb6caaf6ca926ca756ca586ca3c6ca1f6ca036c9e66c9,
        0xca6c9ae6c9916c9756c9596c93d6c9226c9066c8ea6c8ce6c8b36c8976c87c6c,
        0x8616c8456c82a6c80f6c7f46c7d96c7be6c7a46c7896c76e6c7546c7396c71f6,
        0xc7046c6ea6c6d06c6b66c69b6c6816c6676c64e6c6346c61a6c6006c5e76c5cd,
        0x6c5b46c59b6c5816c5686c54f6c5366c51d6c5046c4eb6c4d26c4b96c4a16c48,
        0x86c46f6c4576c43f6c4266c40e6c3f66c3de6c3c56c3ad6c3966c37e6c3666c3,
        0x4e6c3366c31f6c3076c2f06c2d86c2c16c2aa6c2936c27b6c2646c24d6c2366c,
        0x21f6c2096c1f26c1db6c1c56c1ae6c1976c1816c16b6c1546c13e6c1286c1126,
        0xc0fc6c0e66c0d06c0ba6c0a46c08e6c0796c0636c04e6c0386c0236c00d6bff8,
        0x6bfe36bfce6bfb86bfa36bf8e6bf796bf656bf506bf3b6bf266bf126befd6bee,
        0x96bed46bec06beab6be976be836be6f6be5b6be476be336be1f6be0b6bdf76bd,
        0xe36bdd06bdbc6bda96bd956bd826bd6e6bd5b6bd486bd356bd216bd0e6bcfb6b,
        0xce86bcd56bcc36bcb06bc9d6bc8a6bc786bc656bc536bc406bc2e6bc1b6bc096,
        0xbbf76bbe56bbd36bbc16bbaf6bb9d6bb8b6bb796bb676bb566bb446bb326bb21,
        0x6bb0f6bafe6baed6badb6baca6bab96baa86ba976ba866ba756ba646ba536ba4,
        0x26ba316ba216ba106b9ff6b9ef6b9de6b9ce6b9be6b9ad6b99d6b98d6b97d6b9,
        0x6d6b95d6b94d6b93d6b92d6b91d6b90d6b8fe6b8ee6b8de6b8cf6b8bf6b8b06b,
        0x8a16b8916b8826b8736b8646b8556b8456b8366b8286b8196b80a6b7fb6b7ec6,
        0xb7de6b7cf6b7c06b7b26b7a36b7956b7876b7786b76a6b75c6b74e6b7406b732,
        0x6b7246b7166b7086b6fa6b6ec6b6df6b6d16b6c36b6b66b6a86b69b6b68e6b68,
        0x06b6736b6666b6586b64b6b63e6b6316b6246b6176b60b6b5fe6b5f16b5e46b5,
        0xd86b5cb6b5be6b5b26b5a66b5996b58d6b5806b5746b5686b55c6b5506b5446b,
        0x5386b52c6b5206b5146b5096b4fd6b4f16b4e66b4da6b4cf6b4c36b4b86b4ac6,
        0xb4a16b4966b48b6b47f6b4746b4696b45e6b4536b4496b43e6b4336b4286b41e,
        0x6b4136b4086b3fe6b3f46b3e96b3df6b3d46b3ca6b3c06b3b66b3ac6b3a26b39,
        0x86b38e6b3846b37a6b3706b3676b35d6b3536b34a6b3406b3376b32d6b3246b3,
        0x1b6b3116b3086b2ff6b2f66b2ed6b2e46b2db6b2d26b2c96b2c16b2b86b2af6b,
        0x2a76b29e6b2956b28d6b2856b27c6b2746b26c6b2636b25b6b2536b24b6b2436,
        0xb23b6b2336b22b6b2246b21c6b2146b20d6b2056b1fe6b1f66b1ef6b1e76b1e0,
        0x6b1d96b1d26b1ca6b1c36b1bc6b1b56b1ae6b1a86b1a16b19a6b1936b18d6b18,
        0x66b17f6b1796b1726b16c6b1666b15f6b1596b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b1296b1236b11e6b1186b1126b10d6b1076b1026b0fd6b0f76b0f26b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c56b0c06b0bc6b0b76b0b36,
        0xb0ae6b0aa6b0a56b0a16b09d6b0996b0946b0906b08c6b0886b0846b0806b07d,
        0x6b0796b0756b0716b06e6b06a6b0676b0636b0606b05d6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0156b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 189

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
        checkHeight grid (reachTick 140 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 189 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 189 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 189 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 189 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 189 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 189 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P189
