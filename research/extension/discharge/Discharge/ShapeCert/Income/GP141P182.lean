import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fe757f8757ef757e1757d0757bb757a37578675767757437571c756f,
        0x2756c4756927565e75626755eb755ad7556c75527754e0754977544a753fb753,
        0xaa75356752ff752a67524b751ee7518e7512d750ca7506574ffe74f9674f2c74,
        0xec074e5374de574d7574d0474c9274c1f74bab74b3574abf74a48749d0749577,
        0x48de74864747ea7476e746f374677745fa7457d7450074483744057438774309,
        0x7428a7420c7418d7410f740907401173f9373f1473e9673e1773d9973d1b73c9,
        0xd73c1f73ba173b2473aa673a29739ad73930738b473838737bc73741736c6736,
        0x4b735d173557734de73464733ec73373732fb732837320c731957311f730a973,
        0x03372fbe72f4972ed572e6172ded72d7a72d0872c9672c2472bb372b4272ad27,
        0x2a62729f27298372915728a772839727cc7275f726f3726877261b725b172546,
        0x724dc7247272409723a172338722d072269722027219c72136720d07206b7200,
        0x671fa271f3e71eda71e7771e1571db371d5171cf071c8f71c2e71bce71b6e71b,
        0x0f71ab071a52719f47199671939718dc7187f71823717c87176c71711716b771,
        0x65d71603715aa71551714f8714a071448713f07139971343712ec71296712407,
        0x11eb7119671141710ed710997104670ff270f9f70f4d70efb70ea970e5770e06,
        0x70db570d6470d1470cc470c7470c2570bd670b8770b3970aeb70a9d70a5070a0,
        0x3709b6709697091d708d1708867083a707ef707a57075a70710706c67067d706,
        0x33705ea705a17055970511704c9704817043a703f3703ac703657031f702d970,
        0x2937024e70209701c37017f7013a700f6700b27006e7002b6ffe86ffa56ff626,
        0xff1f6fedd6fe9b6fe596fe186fdd66fd956fd556fd146fcd46fc936fc536fc14,
        0x6fbd46fb956fb566fb176fad96fa9a6fa5c6fa1e6f9e16f9a36f9666f9296f8e,
        0xc6f8af6f8736f8366f7fa6f7bf6f7836f7486f70c6f6d16f6976f65c6f6226f5,
        0xe76f5ad6f5746f53a6f5016f4c76f48e6f4556f41d6f3e46f3ac6f3746f33c6f,
        0x3046f2cd6f2956f25e6f2276f1f06f1ba6f1836f14d6f1176f0e16f0ab6f0756,
        0xf0406f00b6efd66efa16ef6c6ef376ef036eecf6ee9b6ee676ee336edff6edcc,
        0x6ed996ed656ed336ed006eccd6ec9b6ec686ec366ec046ebd26eba16eb6f6eb3,
        0xe6eb0d6eadc6eaab6ea7a6ea496ea196e9e86e9b86e9886e9586e9296e8f96e8,
        0xca6e89a6e86b6e83c6e80d6e7de6e7b06e7816e7536e7256e6f76e6c96e69b6e,
        0x66e6e6406e6136e5e66e5b86e58b6e55f6e5326e5056e4d96e4ad6e4806e4546,
        0xe4296e3fd6e3d16e3a66e37a6e34f6e3246e2f96e2ce6e2a36e2786e24e6e224,
        0x6e1f96e1cf6e1a56e17b6e1516e1286e0fe6e0d56e0ab6e0826e0596e0306e00,
        0x76dfdf6dfb66df8d6df656df3d6df156deed6dec56de9d6de756de4e6de266dd,
        0xff6ddd76ddb06dd896dd626dd3c6dd156dcee6dcc86dca16dc7b6dc556dc2f6d,
        0xc096dbe36dbbd6db986db726db4d6db276db026dadd6dab86da936da6e6da496,
        0xda256da006d9dc6d9b86d9936d96f6d94b6d9276d9046d8e06d8bc6d8996d875,
        0x6d8526d82f6d80c6d7e96d7c66d7a36d7806d75d6d73b6d7186d6f66d6d46d6b,
        0x16d68f6d66d6d64b6d62a6d6086d5e66d5c56d5a36d5826d5616d53f6d51e6d4,
        0xfd6d4dc6d4bb6d49b6d47a6d45a6d4396d4196d3f86d3d86d3b86d3986d3786d,
        0x3586d3386d3196d2f96d2d96d2ba6d29b6d27b6d25c6d23d6d21e6d1ff6d1e06,
        0xd1c16d1a36d1846d1666d1476d1296d10b6d0ec6d0ce6d0b06d0926d0746d057,
        0x6d0396d01b6cffe6cfe06cfc36cfa56cf886cf6b6cf4e6cf316cf146cef76ced,
        0xa6cebe6cea16ce846ce686ce4c6ce2f6ce136cdf76cddb6cdbf6cda36cd876cd,
        0x6b6cd4f6cd346cd186ccfd6cce16ccc66ccab6cc8f6cc746cc596cc3e6cc236c,
        0xc096cbee6cbd36cbb86cb9e6cb836cb696cb4f6cb346cb1a6cb006cae66cacc6,
        0xcab26ca986ca7f6ca656ca4b6ca326ca186c9ff6c9e56c9cc6c9b36c99a6c981,
        0x6c9686c94f6c9366c91d6c9046c8ec6c8d36c8ba6c8a26c88a6c8716c8596c84,
        0x16c8296c8116c7f96c7e16c7c96c7b16c7996c7826c76a6c7526c73b6c7236c7,
        0x0c6c6f56c6de6c6c66c6af6c6986c6816c66a6c6546c63d6c6266c6106c5f96c,
        0x5e26c5cc6c5b66c59f6c5896c5736c55d6c5476c5316c51b6c5056c4ef6c4d96,
        0xc4c36c4ae6c4986c4836c46d6c4586c4426c42d6c4186c4036c3ee6c3d96c3c4,
        0x6c3af6c39a6c3856c3706c35c6c3476c3336c31e6c30a6c2f56c2e16c2cd6c2b,
        0x86c2a46c2906c27c6c2686c2546c2416c22d6c2196c2056c1f26c1de6c1cb6c1,
        0xb76c1a46c1916c17d6c16a6c1576c1446c1316c11e6c10b6c0f86c0e56c0d36c,
        0x0c06c0ad6c09b6c0886c0766c0636c0516c03f6c02c6c01a6c0086bff66bfe46,
        0xbfd26bfc06bfae6bf9d6bf8b6bf796bf686bf566bf456bf336bf226bf106beff,
        0x6beee6bedd6becc6bebb6beaa6be996be886be776be666be556be456be346be2,
        0x36be136be026bdf26bde26bdd16bdc16bdb16bda16bd916bd816bd716bd616bd,
        0x516bd416bd316bd226bd126bd036bcf36bce46bcd46bcc56bcb56bca66bc976b,
        0xc886bc796bc6a6bc5b6bc4c6bc3d6bc2e6bc1f6bc106bc026bbf36bbe46bbd66,
        0xbbc76bbb96bbab6bb9c6bb8e6bb806bb726bb646bb566bb486bb3a6bb2c6bb1e,
        0x6bb106bb026baf56bae76bad96bacc6babe6bab16baa46ba966ba896ba7c6ba6,
        0xf6ba626ba546ba476ba3b6ba2e6ba216ba146ba076b9fb6b9ee6b9e16b9d56b9,
        0xc86b9bc6b9af6b9a36b9976b98b6b97e6b9726b9666b95a6b94e6b9426b9366b,
        0x92b6b91f6b9136b9076b8fc6b8f06b8e56b8d96b8ce6b8c36b8b76b8ac6b8a16,
        0xb8966b88b6b87f6b8746b86a6b85f6b8546b8496b83e6b8346b8296b81e6b814,
        0x6b8096b7ff6b7f56b7ea6b7e06b7d66b7cc6b7c16b7b76b7ad6b7a36b7996b79,
        0x06b7866b77c6b7726b7696b75f6b7556b74c6b7436b7396b7306b7266b71d6b7,
        0x146b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c46b6bb6b6b26b6aa6b,
        0x6a16b6996b6906b6886b6806b6776b66f6b6676b65f6b6576b64f6b6476b63f6,
        0xb6376b62f6b6276b6206b6186b6116b6096b6026b5fa6b5f36b5eb6b5e46b5dd,
        0x6b5d66b5cf6b5c86b5c06b5ba6b5b36b5ac6b5a56b59e6b5976b5916b58a6b58,
        0x46b57d6b5776b5706b56a6b5646b55e6b5576b5516b54b6b5456b53f6b5396b5,
        0x336b52e6b5286b5226b51c6b5176b5116b50c6b5066b5016b4fc6b4f66b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4aa6b4a56b4a16b49d6b4986b4946b4906b48c6b4886b4846b4806b47d,
        0x6b4796b4756b4726b46e6b46b6b4676b4646b4606b45d6b45a6b4576b4536b45,
        0x06b44d6b44a6b4476b4456b4426b43f6b43c6b43a6b4376b4356b4326b4306b4,
        0x2e6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757fb757f4757e8757d9757c6757af7579575777757557573075707756d,
        0xb756ab756787564275608755cc7558c7554975504754bc7547175423753d2753,
        0x7f7532a752d2752787521c751be7515e750fc750987503274fca74f6174ef674,
        0xe8a74e1c74dad74d3d74ccb74c5874be574b7074afa74a8374a0c749947491b7,
        0x48a174827747ac74730746b574638745bb7453e744c174443743c674347742c9,
        0x7424b741cc7414e740cf7405073fd273f5373ed573e5673dd873d5973cdb73c5,
        0xd73be073b6273ae573a68739eb7396e738f273876737fa7377f7370373689736,
        0x0e735947351a734a173428733af73337732bf73248731d07315a730e47306e72,
        0xff872f8372f0f72e9b72e2772db472d4172ccf72c5d72beb72b7a72b0a72a997,
        0x2a2a729bb7294c728de72870728027279572729726bd72651725e67257b72511,
        0x724a77243e723d57236c723047229d72236721cf72169721037209d7203871fd,
        0x471f7071f0c71ea971e4671de471d8271d2071cbf71c5e71bfe71b9e71b3f71a,
        0xe071a8171a23719c5719677190a718ae71851717f57179a7173f716e47168a71,
        0x630715d67157d71524714cc714747141c713c57136e71317712c17126b712167,
        0x11c07116c71117710c37106f7101c70fc970f7670f2470ed170e8070e2e70ddd,
        0x70d8c70d3c70cec70c9c70c4d70bfe70baf70b6070b1270ac470a7770a29709d,
        0xc7099070943708f7708ab7086070815707ca7077f70735706eb706a170658706,
        0x0f705c67057d70535704ed704a57045e70416703cf7038970342702fc702b670,
        0x2707022b701e6701a17015c70118700d4700907004d700096ffc66ff836ff416,
        0xfefe6febc6fe7a6fe386fdf76fdb66fd756fd346fcf46fcb36fc736fc346fbf4,
        0x6fbb56fb756fb376faf86fab96fa7b6fa3d6f9ff6f9c26f9846f9476f90a6f8c,
        0xd6f8916f8556f8186f7dd6f7a16f7656f72a6f6ef6f6b46f6796f63f6f6046f5,
        0xca6f5906f5576f51d6f4e46f4ab6f4726f4396f4006f3c86f3906f3586f3206f,
        0x2e86f2b16f27a6f2426f20c6f1d56f19e6f1686f1326f0fc6f0c66f0906f05b6,
        0xf0256eff06efbb6ef866ef526ef1d6eee96eeb56ee816ee4d6ee196ede66edb2,
        0x6ed7f6ed4c6ed196ece66ecb46ec826ec4f6ec1d6ebeb6ebba6eb886eb566eb2,
        0x56eaf46eac36ea926ea616ea316ea016e9d06e9a06e9706e9406e9116e8e16e8,
        0xb26e8836e8546e8256e7f66e7c76e7996e76a6e73c6e70e6e6e06e6b26e6846e,
        0x6576e6296e5fc6e5cf6e5a26e5756e5486e51c6e4ef6e4c36e4976e46a6e43e6,
        0xe4136e3e76e3bb6e3906e3656e3396e30e6e2e36e2b86e28e6e2636e2396e20e,
        0x6e1e46e1ba6e1906e1666e13d6e1136e0e96e0c06e0976e06e6e0456e01c6dff,
        0x36dfca6dfa26df796df516df296df016ded96deb16de896de616de3a6de126dd,
        0xeb6ddc46dd9d6dd766dd4f6dd286dd026dcdb6dcb56dc8e6dc686dc426dc1c6d,
        0xbf66dbd06dbaa6db856db5f6db3a6db156daf06daca6daa56da816da5c6da376,
        0xda136d9ee6d9ca6d9a66d9816d95d6d9396d9156d8f26d8ce6d8aa6d8876d864,
        0x6d8406d81d6d7fa6d7d76d7b46d7916d76f6d74c6d7296d7076d6e56d6c26d6a,
        0x06d67e6d65c6d63a6d6196d5f76d5d56d5b46d5926d5716d5506d52f6d50e6d4,
        0xed6d4cc6d4ab6d48a6d46a6d4496d4296d4086d3e86d3c86d3a86d3886d3686d,
        0x3486d3286d3096d2e96d2ca6d2aa6d28b6d26c6d24d6d22e6d20f6d1f06d1d16,
        0xd1b26d1936d1756d1566d1386d11a6d0fb6d0dd6d0bf6d0a16d0836d0656d048,
        0x6d02a6d00c6cfef6cfd16cfb46cf976cf7a6cf5c6cf3f6cf226cf066cee96cec,
        0xc6ceaf6ce936ce766ce5a6ce3d6ce216ce056cde96cdcd6cdb16cd956cd796cd,
        0x5d6cd426cd266cd0a6ccef6ccd46ccb86cc9d6cc826cc676cc4c6cc316cc166c,
        0xbfb6cbe06cbc66cbab6cb916cb766cb5c6cb426cb276cb0d6caf36cad96cabf6,
        0xcaa56ca8b6ca726ca586ca3e6ca256ca0b6c9f26c9d96c9bf6c9a66c98d6c974,
        0x6c95b6c9426c9296c9116c8f86c8df6c8c76c8ae6c8966c87d6c8656c84d6c83,
        0x56c81d6c8056c7ed6c7d56c7bd6c7a56c78d6c7766c75e6c7476c72f6c7186c7,
        0x006c6e96c6d26c6bb6c6a46c68d6c6766c65f6c6486c6326c61b6c6046c5ee6c,
        0x5d76c5c16c5aa6c5946c57e6c5686c5526c53c6c5266c5106c4fa6c4e46c4ce6,
        0xc4b96c4a36c48d6c4786c4626c44d6c4386c4236c40d6c3f86c3e36c3ce6c3b9,
        0x6c3a46c38f6c37b6c3666c3516c33d6c3286c3146c2ff6c2eb6c2d76c2c36c2a,
        0xe6c29a6c2866c2726c25e6c24a6c2376c2236c20f6c1fc6c1e86c1d46c1c16c1,
        0xae6c19a6c1876c1746c1616c14d6c13a6c1276c1146c1026c0ef6c0dc6c0c96c,
        0x0b76c0a46c0916c07f6c06c6c05a6c0486c0366c0236c0116bfff6bfed6bfdb6,
        0xbfc96bfb76bfa66bf946bf826bf706bf5f6bf4d6bf3c6bf2a6bf196bf086bef6,
        0x6bee56bed46bec36beb26bea16be906be7f6be6e6be5e6be4d6be3c6be2c6be1,
        0xb6be0b6bdfa6bdea6bdda6bdc96bdb96bda96bd996bd896bd796bd696bd596bd,
        0x496bd396bd2a6bd1a6bd0a6bcfb6bceb6bcdc6bccc6bcbd6bcae6bc9f6bc8f6b,
        0xc806bc716bc626bc536bc446bc356bc266bc186bc096bbfa6bbec6bbdd6bbcf6,
        0xbbc06bbb26bba36bb956bb876bb796bb6b6bb5d6bb4f6bb416bb336bb256bb17,
        0x6bb096bafb6baee6bae06bad36bac56bab86baaa6ba9d6ba906ba826ba756ba6,
        0x86ba5b6ba4e6ba416ba346ba276ba1a6ba0e6ba016b9f46b9e86b9db6b9ce6b9,
        0xc26b9b66b9a96b99d6b9916b9846b9786b96c6b9606b9546b9486b93c6b9306b,
        0x9256b9196b90d6b9026b8f66b8eb6b8df6b8d46b8c86b8bd6b8b26b8a66b89b6,
        0xb8906b8856b87a6b86f6b8646b8596b84e6b8446b8396b82e6b8246b8196b80f,
        0x6b8046b7fa6b7ef6b7e56b7db6b7d16b7c66b7bc6b7b26b7a86b79e6b7956b78,
        0xb6b7816b7776b76d6b7646b75a6b7516b7476b73e6b7346b72b6b7226b7196b7,
        0x0f6b7066b6fd6b6f46b6eb6b6e26b6da6b6d16b6c86b6bf6b6b76b6ae6b6a56b,
        0x69d6b6946b68c6b6846b67b6b6736b66b6b6636b65b6b6536b64b6b6436b63b6,
        0xb6336b62b6b6246b61c6b6146b60d6b6056b5fe6b5f66b5ef6b5e86b5e06b5d9,
        0x6b5d26b5cb6b5c46b5bd6b5b66b5af6b5a86b5a26b59b6b5946b58e6b5876b58,
        0x06b57a6b5746b56d6b5676b5616b55a6b5546b54e6b5486b5426b53c6b5366b5,
        0x306b52b6b5256b51f6b51a6b5146b50f6b5096b5046b4fe6b4f96b4f46b4ef6b,
        0x4ea6b4e46b4df6b4da6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56b4b06,
        0xb4ac6b4a76b4a36b49f6b49b6b4966b4926b48e6b48a6b4866b4826b47f6b47b,
        0x6b4776b4736b4706b46c6b4696b4656b4626b45f6b45b6b4586b4556b4526b44,
        0xf6b44c6b4496b4466b4436b4406b43e6b43b6b4386b4366b4336b4316b42f6b4,
        0x2c6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4186b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 182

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
        checkHeight grid (reachTick 141 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 141 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 141 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 182 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 182 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 182 :=
    (Slice.join 144831
        range330_0
        range330_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 182 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 182 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 182 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P182
