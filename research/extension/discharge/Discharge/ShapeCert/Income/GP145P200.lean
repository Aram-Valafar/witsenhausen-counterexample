import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff579fd379f9a79f4c79ee979e7379de779d4b79c9d79bde79b1179a3,
        0x7799507985d797607965b7954e7943a7932179201790df78fb978e9078d6478c,
        0x3878b0b789dd788af787817865378527783fd782d3781ac7808577f6277e4077,
        0xd2077c0377ae8779d0778ba777a777696775887747d773747726e7716b7706a7,
        0x6f6c76e7076d7876c8176b8e76a9c769ae768c2767d8766f17660c7652976449,
        0x7636c76290761b7760e07600b75f3875e6775d9975ccc75c0275b3975a73759a,
        0xe758eb7582b7576b756ae755f37553975481753cb7531675263751b275102750,
        0x5474fa774efc74e5374daa74d0474c5e74bbb74b1874a77749d7749397489c74,
        0x80074765746cc746337459c7450774472743df7434d742bb7422b7419c7410f7,
        0x408273ff673f6b73ee273e5973dd173d4b73cc573c4073bbc73b3973ab773a36,
        0x739b673937738b87383b737be73742736c77364d735d37355b734e37346c733f,
        0x5733807330b7329773224731b17313f730ce7305e72fee72f7f72f1072ea272e,
        0x3572dc972d5d72cf272c8772c1d72bb472b4c72ae372a7c72a15729af7294972,
        0x8e47287f7281b727b872755726f3726917262f725cf7256e7250f724af724517,
        0x23f37239572338722db7227f72223721c87216d72112720b87205f7200671fad,
        0x71f5571efe71ea671e5071df971da371d4e71cf971ca471c5071bfc71ba871b5,
        0x571b0271ab071a5e71a0d719bb7196b7191a718ca7187b7182b717dc7178e717,
        0x40716f2716a4716577160a715be7157271526714da7148f71444713fa713b071,
        0x3667131c712d37128a71242711f9711b17116a71122710db710957104e710087,
        0x0fc270f7c70f3770ef270ead70e6970e2570de170d9d70d5a70d1770cd470c91,
        0x70c4f70c0d70bcb70b8a70b4970b0870ac770a8670a4670a06709c6709877094,
        0x870909708ca7088b7084d7080f707d1707947075670719706dc706a070663706,
        0x27705eb705af7057470539704fd704c3704887044d70413703d97039f7036670,
        0x32c702f3702ba702817024970210701d8701a07016870131700f9700c27008b7,
        0x00547001e6ffe76ffb16ff7b6ff456ff0f6feda6fea46fe6f6fe3a6fe066fdd1,
        0x6fd9c6fd686fd346fd006fccd6fc996fc666fc326fbff6fbcc6fb9a6fb676fb3,
        0x56fb036fad16fa9f6fa6d6fa3c6fa0a6f9d96f9a86f9776f9466f9166f8e56f8,
        0xb56f8856f8556f8256f7f56f7c66f7976f7676f7386f7096f6db6f6ac6f67e6f,
        0x64f6f6216f5f36f5c56f5986f56a6f53d6f50f6f4e26f4b56f4886f45b6f42f6,
        0xf4026f3d66f3aa6f37e6f3526f3266f2fa6f2cf6f2a46f2786f24d6f2226f1f7,
        0x6f1cd6f1a26f1786f14d6f1236f0f96f0cf6f0a56f07b6f0526f0286efff6efd,
        0x66efad6ef846ef5b6ef326ef0a6eee16eeb96ee916ee686ee406ee196edf16ed,
        0xc96eda26ed7a6ed536ed2c6ed056ecde6ecb76ec906ec696ec436ec1c6ebf66e,
        0xbd06ebaa6eb846eb5e6eb386eb136eaed6eac86eaa36ea7d6ea586ea336ea0e6,
        0xe9ea6e9c56e9a06e97c6e9586e9336e90f6e8eb6e8c76e8a36e8806e85c6e838,
        0x6e8156e7f26e7ce6e7ab6e7886e7656e7426e7206e6fd6e6da6e6b86e6966e67,
        0x36e6516e62f6e60d6e5eb6e5c96e5a86e5866e5656e5436e5226e5016e4e06e4,
        0xbf6e49e6e47d6e45c6e43b6e41b6e3fa6e3da6e3ba6e3996e3796e3596e3396e,
        0x3196e2fa6e2da6e2ba6e29b6e27b6e25c6e23d6e21e6e1ff6e1e06e1c16e1a26,
        0xe1836e1646e1466e1276e1096e0eb6e0cc6e0ae6e0906e0726e0546e0366e019,
        0x6dffb6dfdd6dfc06dfa36df856df686df4b6df2e6df116def46ded76deba6de9,
        0xd6de816de646de486de2b6de0f6ddf36ddd76ddbb6dd9f6dd836dd676dd4b6dd,
        0x2f6dd146dcf86dcdd6dcc16dca66dc8b6dc706dc546dc396dc1f6dc046dbe96d,
        0xbce6dbb36db996db7e6db646db4a6db2f6db156dafb6dae16dac76daad6da936,
        0xda796da606da466da2c6da136d9fa6d9e06d9c76d9ae6d9956d97b6d9626d949,
        0x6d9316d9186d8ff6d8e66d8ce6d8b56d89d6d8846d86c6d8546d83c6d8246d80,
        0xb6d7f36d7dc6d7c46d7ac6d7946d77d6d7656d74d6d7366d71f6d7076d6f06d6,
        0xd96d6c26d6ab6d6946d67d6d6666d64f6d6386d6226d60b6d5f46d5de6d5c86d,
        0x5b16d59b6d5856d56e6d5586d5426d52c6d5166d5016d4eb6d4d56d4bf6d4aa6,
        0xd4946d47f6d4696d4546d43f6d4296d4146d3ff6d3ea6d3d56d3c06d3ab6d397,
        0x6d3826d36d6d3596d3446d32f6d31b6d3076d2f26d2de6d2ca6d2b66d2a26d28,
        0xe6d27a6d2666d2526d23e6d22a6d2176d2036d1f06d1dc6d1c96d1b56d1a26d1,
        0x8f6d17b6d1686d1556d1426d12f6d11c6d10a6d0f76d0e46d0d16d0bf6d0ac6d,
        0x09a6d0876d0756d0626d0506d03e6d02c6d01a6d0086cff66cfe46cfd26cfc06,
        0xcfae6cf9c6cf8b6cf796cf686cf566cf456cf336cf226cf116ceff6ceee6cedd,
        0x6cecc6cebb6ceaa6ce996ce886ce786ce676ce566ce466ce356ce256ce146ce0,
        0x46cdf36cde36cdd36cdc36cdb36cda36cd936cd836cd736cd636cd536cd436cd,
        0x346cd246cd146cd056ccf56cce66ccd76ccc76ccb86cca96cc9a6cc8b6cc7b6c,
        0xc6c6cc5e6cc4f6cc406cc316cc226cc146cc056cbf66cbe86cbd96cbcb6cbbd6,
        0xcbae6cba06cb926cb846cb766cb686cb5a6cb4c6cb3e6cb306cb226cb146cb07,
        0x6caf96caeb6cade6cad06cac36cab66caa86ca9b6ca8e6ca816ca746ca676ca5,
        0xa6ca4d6ca406ca336ca266ca196ca0d6ca006c9f36c9e76c9da6c9ce6c9c16c9,
        0xb56c9a96c99d6c9906c9846c9786c96c6c9606c9546c9486c93d6c9316c9256c,
        0x9196c90e6c9026c8f76c8eb6c8e06c8d46c8c96c8be6c8b36c8a76c89c6c8916,
        0xc8866c87b6c8706c8656c85b6c8506c8456c83b6c8306c8256c81b6c8106c806,
        0x6c7fc6c7f16c7e76c7dd6c7d36c7c96c7bf6c7b56c7ab6c7a16c7976c78d6c78,
        0x36c77a6c7706c7676c75d6c7546c74a6c7416c7376c72e6c7256c71c6c7136c7,
        0x096c7006c6f76c6ef6c6e66c6dd6c6d46c6cb6c6c36c6ba6c6b26c6a96c6a16c,
        0x6986c6906c6876c67f6c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6376,
        0xc62f6c6286c6206c6186c6116c6096c6026c5fb6c5f36c5ec6c5e56c5de6c5d6,
        0x6c5cf6c5c86c5c16c5ba6c5b46c5ad6c5a66c59f6c5996c5926c58b6c5856c57,
        0xe6c5786c5726c56b6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c5296c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cb6c4c76c4c26c4bd6c4b96c4b46c4b06,
        0xc4ac6c4a76c4a36c49f6c49a6c4966c4926c48e6c48a6c4866c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffa79fe479fb679f7379f1a79ead79e2c79d9879cf379c3d79b7779aa3799c,
        0x2798d6797de796dd795d3794c3793ac792907916f7904a78f2378df978ccd78b,
        0xa078a727894478816786e9785bc78491783677823e7811777ff277ed077daf77,
        0xc9177b7577a5b779447782f7771e7760e77501773f7772f0771eb770e976fea7,
        0x6eed76df376cfc76c0776b1476a24769377684c767647667e7659a764b9763da,
        0x762fd762237614b7607575fa175ecf75dff75d3275c6675b9d75ad575a107594,
        0xc7588a757cb7570c7565075595754dd7542675370752bc7520a7515a750ab74f,
        0xfd74f5174ea774dfe74d5774cb174c0c74b6974ac774a2774987748ea7484d74,
        0x7b2747187467f745e874551744bc74428743957430474273741e474155740c87,
        0x403c73fb073f2673e9d73e1573d8e73d0773c8273bfe73b7b73af873a77739f6,
        0x73976738f773879737fc73780737047368a73610735977351f734a773430733b,
        0xb73345732d17325d731ea7317873106730967302672fb672f4772ed972e6c72d,
        0xff72d9372d2772cbd72c5272be972b8072b1772ab072a48729e27297c7291672,
        0x8b17284d727e97278672724726c272660725ff7259e7253e724df72480724227,
        0x23c47236672309722ad72251721f57219a7213f720e57208c7203271fda71f81,
        0x71f2971ed271e7b71e2471dce71d7871d2371cce71c7a71c2571bd271b7f71b2,
        0xc71ad971a8771a35719e47199371942718f2718a27185371804717b571767717,
        0x19716cb7167d71630715e4715987154c71500714b57146a7141f713d57138b71,
        0x341712f8712af712667121d711d57118d71146710ff710b8710717102b70fe57,
        0x0f9f70f5a70f1570ed070e8b70e4770e0370dbf70d7b70d3870cf570cb370c70,
        0x70c2e70bec70bab70b6970b2870ae770aa770a6670a26709e6709a7709677092,
        0x8708e9708ab7086c7082e707f0707b37077570738706fb706be7068270645706,
        0x09705cd70592705567051b704e0704a57046b70430703f6703bc703827034970,
        0x310702d77029e702657022c701f4701bc701847014c70115700de700a7700707,
        0x0039700026ffcc6ff966ff606ff2a6fef46febf6fe8a6fe556fe206fdeb6fdb7,
        0x6fd826fd4e6fd1a6fce66fcb36fc7f6fc4c6fc196fbe66fbb36fb806fb4e6fb1,
        0xc6faea6fab86fa866fa546fa236f9f26f9c06f98f6f95f6f92e6f8fd6f8cd6f8,
        0x9d6f86d6f83d6f80d6f7de6f7ae6f77f6f7506f7216f6f26f6c36f6956f6666f,
        0x6386f60a6f5dc6f5ae6f5816f5536f5266f4f96f4cc6f49f6f4726f4456f4196,
        0xf3ec6f3c06f3946f3686f33c6f3106f2e56f2b96f28e6f2636f2386f20d6f1e2,
        0x6f1b76f18d6f1626f1386f10e6f0e46f0ba6f0906f0676f03d6f0146efea6efc,
        0x16ef986ef6f6ef476ef1e6eef56eecd6eea56ee7c6ee546ee2c6ee056eddd6ed,
        0xb56ed8e6ed666ed3f6ed186ecf16ecca6eca36ec7d6ec566ec306ec096ebe36e,
        0xbbd6eb976eb716eb4b6eb266eb006eadb6eab56ea906ea6b6ea466ea216e9fc6,
        0xe9d76e9b36e98e6e96a6e9456e9216e8fd6e8d96e8b56e8916e86e6e84a6e827,
        0x6e8036e7e06e7bd6e79a6e7776e7546e7316e70e6e6ec6e6c96e6a76e6846e66,
        0x26e6406e61e6e5fc6e5da6e5b96e5976e5756e5546e5336e5116e4f06e4cf6e4,
        0xae6e48d6e46c6e44c6e42b6e40b6e3ea6e3ca6e3a96e3896e3696e3496e3296e,
        0x3096e2ea6e2ca6e2ab6e28b6e26c6e24c6e22d6e20e6e1ef6e1d06e1b16e1926,
        0xe1746e1556e1376e1186e0fa6e0db6e0bd6e09f6e0816e0636e0456e0286e00a,
        0x6dfec6dfcf6dfb16df946df776df596df3c6df1f6df026dee56dec86deac6de8,
        0xf6de726de566de3a6de1d6de016dde56ddc96ddad6dd916dd756dd596dd3d6dd,
        0x226dd066dcea6dccf6dcb46dc986dc7d6dc626dc476dc2c6dc116dbf66dbdb6d,
        0xbc16dba66db8c6db716db576db3c6db226db086daee6dad46daba6daa06da866,
        0xda6c6da536da396da206da066d9ed6d9d46d9ba6d9a16d9886d96f6d9566d93d,
        0x6d9246d90b6d8f36d8da6d8c26d8a96d8916d8786d8606d8486d8306d8176d7f,
        0xf6d7e86d7d06d7b86d7a06d7886d7716d7596d7426d72a6d7136d6fc6d6e46d6,
        0xcd6d6b66d69f6d6886d6716d65a6d6446d62d6d6166d6006d5e96d5d36d5bc6d,
        0x5a66d5906d57a6d5636d54d6d5376d5216d50c6d4f66d4e06d4ca6d4b56d49f6,
        0xd48a6d4746d45f6d4496d4346d41f6d40a6d3f56d3e06d3cb6d3b66d3a16d38c,
        0x6d3786d3636d34e6d33a6d3256d3116d2fc6d2e86d2d46d2c06d2ac6d2986d28,
        0x46d2706d25c6d2486d2346d2216d20d6d1f96d1e66d1d26d1bf6d1ac6d1986d1,
        0x856d1726d15f6d14c6d1396d1266d1136d1006d0ed6d0db6d0c86d0b56d0a36d,
        0x0906d07e6d06c6d0596d0476d0356d0236d0116cfff6cfed6cfdb6cfc96cfb76,
        0xcfa56cf946cf826cf706cf5f6cf4d6cf3c6cf2b6cf196cf086cef76cee66ced5,
        0x6cec46ceb36cea26ce916ce806ce6f6ce5f6ce4e6ce3d6ce2d6ce1c6ce0c6cdf,
        0xc6cdeb6cddb6cdcb6cdbb6cdab6cd9b6cd8b6cd7b6cd6b6cd5b6cd4b6cd3b6cd,
        0x2c6cd1c6cd0d6ccfd6ccee6ccde6cccf6ccc06ccb06cca16cc926cc836cc746c,
        0xc656cc566cc476cc386cc2a6cc1b6cc0c6cbfe6cbef6cbe16cbd26cbc46cbb56,
        0xcba76cb996cb8b6cb7d6cb6f6cb616cb536cb456cb376cb296cb1b6cb0e6cb00,
        0x6caf26cae56cad76caca6cabc6caaf6caa26ca946ca876ca7a6ca6d6ca606ca5,
        0x36ca466ca396ca2c6ca206ca136ca066c9fa6c9ed6c9e16c9d46c9c86c9bb6c9,
        0xaf6c9a36c9966c98a6c97e6c9726c9666c95a6c94e6c9426c9376c92b6c91f6c,
        0x9146c9086c8fc6c8f16c8e56c8da6c8cf6c8c36c8b86c8ad6c8a26c8976c88c6,
        0xc8816c8766c86b6c8606c8556c84b6c8406c8356c82b6c8206c8166c80b6c801,
        0x6c7f76c7ec6c7e26c7d86c7ce6c7c46c7ba6c7b06c7a66c79c6c7926c7886c77,
        0xf6c7756c76b6c7626c7586c74f6c7456c73c6c7336c7296c7206c7176c70e6c7,
        0x056c6fc6c6f36c6ea6c6e16c6d86c6d06c6c76c6be6c6b66c6ad6c6a56c69c6c,
        0x6946c68c6c6836c67b6c6736c66b6c6636c65b6c6536c64b6c6436c63b6c6336,
        0xc62c6c6246c61c6c6156c60d6c6066c5fe6c5f76c5f06c5e86c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5a96c5a36c59c6c5956c58f6c5886c5826c57,
        0xb6c5756c56e6c5686c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2c6c5276c5216c51b6c5166c5106c50b6c5066c5006c4fb6c4f66c4f16c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d36c4ce6c4c96c4c46c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4986c4946c4906c48c6c4886c4846c4816c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 200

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
        checkHeight grid (reachTick 145 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 200 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 200 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 200 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 200 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 200 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 200 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P200
