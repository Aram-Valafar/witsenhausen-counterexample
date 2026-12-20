import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f4797d17979679745796de79663795d2795307947c793b6792e17920,
        0x0791117901678f1178e0378cee78bd278aaf789887885c7872e785fd784ca783,
        0x95782607812a77ff577ebf77d8b77c5877b26779f6778c87779b776717754977,
        0x42477301771e0770c276fa676e8e76d7876c6576b5476a477693c768347672e7,
        0x662c7652c7642f763347623c761477605475f6475e7675d8b75ca375bbc75ad8,
        0x759f7759187583b7576075688755b2754de7540c7533c7526f751a3750d97501,
        0x274f4c74e8874dc674d0674c4874b8b74ad074a1774960748aa747f674744746,
        0x93745e4745367448a743df743367428e741e8741437409f73ffd73f5c73ebd73,
        0xe1e73d8273ce673c4c73bb273b1a73a84739ee7395a738c673834737a3737137,
        0x3684735f77356a734de73453733ca73341732b973233731ad73128730a473021,
        0x72f9f72f1e72e9e72e1e72da072d2272ca572c2972bae72b3372aba72a41729c,
        0x972951728db72865727f07277c727087269572623725b272541724d172462723,
        0xf37238572318722ab7223f721d372168720fe720957202c71fc371f5b71ef471,
        0xe8d71e2771dc271d5d71cf871c9571c3171bcf71b6c71b0b71aaa71a49719e97,
        0x19897192a718cb7186d71810717b271756716fa7169e71643715e87158e71534,
        0x714da7148171429713d17137971322712cb712747121e711c9711747111f710c,
        0xb710777102370fd070f7d70f2b70ed970e8770e3670de570d9570d4470cf570c,
        0xa570c5670c0770bb970b6b70b1d70ad070a8370a37709ea7099e709537090770,
        0x8bc7087270827707dd707947074a70701706b97067070628705e070599705517,
        0x050a704c47047d70437703f1703ac7036770322702dd702997025470211701cd,
        0x7018a7014770104700c17007f7003d6fffb6ffba6ff796ff386fef76feb66fe7,
        0x66fe366fdf76fdb76fd786fd396fcfa6fcbb6fc7d6fc3f6fc016fbc46fb866fb,
        0x496fb0c6facf6fa936fa576fa1b6f9df6f9a36f9686f92d6f8f26f8b76f87d6f,
        0x8426f8086f7ce6f7946f75b6f7226f6e96f6b06f6776f63f6f6066f5ce6f5966,
        0xf55f6f5276f4f06f4b96f4826f44b6f4146f3de6f3a86f3726f33c6f3066f2d1,
        0x6f29c6f2676f2326f1fd6f1c86f1946f1606f12c6f0f86f0c46f0916f05d6f02,
        0xa6eff76efc46ef926ef5f6ef2d6eefb6eec96ee976ee656ee346ee026edd16ed,
        0xa06ed6f6ed3e6ed0e6ecdd6ecad6ec7d6ec4d6ec1d6ebed6ebbe6eb8f6eb5f6e,
        0xb306eb016ead36eaa46ea766ea476ea196e9eb6e9bd6e98f6e9626e9346e9076,
        0xe8da6e8ad6e8806e8536e8266e7fa6e7cd6e7a16e7756e7496e71d6e6f26e6c6,
        0x6e69b6e66f6e6446e6196e5ee6e5c36e5996e56e6e5446e51a6e4ef6e4c56e49,
        0xc6e4726e4486e41f6e3f56e3cc6e3a36e37a6e3516e3286e2ff6e2d76e2ae6e2,
        0x866e25e6e2366e20e6e1e66e1be6e1976e16f6e1486e1206e0f96e0d26e0ab6e,
        0x0846e05e6e0376e0116dfea6dfc46df9e6df786df526df2c6df066dee16debb6,
        0xde966de716de4b6de266de016dddc6ddb86dd936dd6f6dd4a6dd266dd016dcdd,
        0x6dcb96dc956dc726dc4e6dc2a6dc076dbe36dbc06db9d6db796db566db336db1,
        0x16daee6dacb6daa96da866da646da426da1f6d9fd6d9db6d9ba6d9986d9766d9,
        0x546d9336d9126d8f06d8cf6d8ae6d88d6d86c6d84b6d82a6d80a6d7e96d7c86d,
        0x7a86d7886d7676d7476d7276d7076d6e76d6c86d6a86d6886d6696d6496d62a6,
        0xd60b6d5eb6d5cc6d5ad6d58e6d5706d5516d5326d5146d4f56d4d76d4b86d49a,
        0x6d47c6d45e6d4406d4226d4046d3e66d3c96d3ab6d38d6d3706d3536d3356d31,
        0x86d2fb6d2de6d2c16d2a46d2876d26b6d24e6d2316d2156d1f96d1dc6d1c06d1,
        0xa46d1886d16c6d1506d1346d1186d0fc6d0e16d0c56d0aa6d08e6d0736d0586d,
        0x03c6d0216d0066cfeb6cfd06cfb66cf9b6cf806cf666cf4b6cf316cf166cefc6,
        0xcee26cec86cead6ce936ce796ce606ce466ce2c6ce126cdf96cddf6cdc66cdac,
        0x6cd936cd7a6cd616cd486cd2f6cd166ccfd6cce46cccb6ccb26cc9a6cc816cc6,
        0x96cc506cc386cc206cc086cbef6cbd76cbbf6cba76cb906cb786cb606cb486cb,
        0x316cb196cb026caea6cad36cabc6caa46ca8d6ca766ca5f6ca486ca316ca1b6c,
        0xa046c9ed6c9d76c9c06c9a96c9936c97d6c9666c9506c93a6c9246c90e6c8f86,
        0xc8e26c8cc6c8b66c8a06c88b6c8756c8606c84a6c8356c81f6c80a6c7f56c7e0,
        0x6c7cb6c7b56c7a06c78c6c7776c7626c74d6c7386c7246c70f6c6fb6c6e66c6d,
        0x26c6be6c6a96c6956c6816c66d6c6596c6456c6316c61d6c6096c5f66c5e26c5,
        0xce6c5bb6c5a76c5946c5816c56d6c55a6c5476c5346c5216c50e6c4fb6c4e86c,
        0x4d56c4c26c4af6c49d6c48a6c4786c4656c4536c4406c42e6c41c6c4096c3f76,
        0xc3e56c3d36c3c16c3af6c39d6c38c6c37a6c3686c3566c3456c3336c3226c310,
        0x6c2ff6c2ee6c2dd6c2cb6c2ba6c2a96c2986c2876c2766c2656c2556c2446c23,
        0x36c2226c2126c2016c1f16c1e06c1d06c1c06c1b06c19f6c18f6c17f6c16f6c1,
        0x5f6c14f6c13f6c1306c1206c1106c1006c0f16c0e16c0d26c0c26c0b36c0a46c,
        0x0946c0856c0766c0676c0586c0496c03a6c02b6c01c6c00d6bfff6bff06bfe16,
        0xbfd36bfc46bfb66bfa76bf996bf8b6bf7c6bf6e6bf606bf526bf446bf366bf28,
        0x6bf1a6bf0c6beff6bef16bee36bed66bec86beba6bead6bea06be926be856be7,
        0x86be6a6be5d6be506be436be366be296be1c6be106be036bdf66bde96bddd6bd,
        0xd06bdc46bdb76bdab6bd9e6bd926bd866bd7a6bd6e6bd616bd556bd496bd3d6b,
        0xd326bd266bd1a6bd0e6bd036bcf76bceb6bce06bcd46bcc96bcbe6bcb26bca76,
        0xbc9c6bc916bc856bc7a6bc6f6bc646bc5a6bc4f6bc446bc396bc2e6bc246bc19,
        0x6bc0f6bc046bbfa6bbef6bbe56bbdb6bbd16bbc66bbbc6bbb26bba86bb9e6bb9,
        0x46bb8a6bb816bb776bb6d6bb636bb5a6bb506bb476bb3d6bb346bb2b6bb216bb,
        0x186bb0f6bb066bafd6baf46baeb6bae26bad96bad06bac76babe6bab66baad6b,
        0xaa56ba9c6ba946ba8b6ba836ba7a6ba726ba6a6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba326ba2a6ba226ba1b6ba136ba0c6ba046b9fd6b9f56b9ee6b9e66b9df,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a06b9996b9936b98c6b98,
        0x66b97f6b9796b9726b96c6b9656b95f6b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b9296b9246b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c66b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fa797e3797b47976e79711796a07961a79581794d5794187934b792707918,
        0x77909378f9378e8978d7778c5e78b3f78a1a788f1787c478695785627842e782,
        0xf9781c47808e77f5977e2477cf077bbe77a8d7795e7783077705775dc774b577,
        0x3917726f771507703376f1976e0276cee76bdc76acd769c0768b7767b0766ac7,
        0x65ab764ac763b0762b7761c1760cc75fdb75eec75e0075d1675c2f75b4a75a67,
        0x75987758a9757cd756f47561c7554775474753a4752d5752087513e7507574fa,
        0xe74ee974e2774d6674ca674be974b2d74a73749bb74905748507479c746eb746,
        0x3b7458c744df744347438a742e27423a74195740f17404e73fac73f0c73e6d73,
        0xdd073d3373c9873bff73b6673acf73a39739a4739107387d737eb7375b736cc7,
        0x363d735b073524734997340e73385732fd73276731f07316a730e67306272fe0,
        0x72f5e72ede72e5e72ddf72d6072ce372c6772beb72b7072af672a7d72a057298,
        0xd72916728a07282b727b672742726cf7265c725ea7257972509724997242a723,
        0xbc7234e722e172275722097219e72133720c97206071ff771f8f71f2871ec171,
        0xe5a71df471d8f71d2b71cc671c6371c0071b9d71b3b71ada71a7971a19719b97,
        0x1959718fb7189c7183e717e17178471728716cc7167071615715bb7156071507,
        0x714ae71455713fc713a57134d712f6712a071249711f47119e71149710f5710a,
        0x17104d70ff970fa670f5470f0270eb070e5e70e0d70dbd70d6c70d1c70ccd70c,
        0x7e70c2f70be070b9270b4470af770aaa70a5d70a10709c4709787092d708e270,
        0x8977084d70802707b87076f70726706dd706947064c70604705bc705757052e7,
        0x04e7704a07045a70414703cf7038970344702ff702bb7027670232701ef701ab,
        0x7016870125700e3700a07005e7001c6ffdb6ff996ff586ff176fed76fe966fe5,
        0x66fe166fdd76fd976fd586fd196fcdb6fc9c6fc5e6fc206fbe26fba56fb686fb,
        0x2b6faee6fab16fa756fa396f9fd6f9c16f9866f94a6f90f6f8d46f89a6f85f6f,
        0x8256f7eb6f7b16f7786f73e6f7056f6cc6f6936f65b6f6226f5ea6f5b26f57a6,
        0xf5436f50b6f4d46f49d6f4666f4306f3f96f3c36f38d6f3576f3216f2ec6f2b6,
        0x6f2816f24c6f2176f1e36f1ae6f17a6f1466f1126f0de6f0aa6f0776f0446f01,
        0x16efde6efab6ef786ef466ef146eee26eeb06ee7e6ee4c6ee1b6edea6edb86ed,
        0x876ed576ed266ecf56ecc56ec956ec656ec356ec056ebd66eba66eb776eb486e,
        0xb196eaea6eabb6ea8d6ea5e6ea306ea026e9d46e9a66e9786e94b6e91e6e8f06,
        0xe8c36e8966e8696e83d6e8106e7e46e7b76e78b6e75f6e7336e7076e6dc6e6b0,
        0x6e6856e65a6e62f6e6046e5d96e5ae6e5836e5596e52f6e5046e4da6e4b06e48,
        0x76e45d6e4336e40a6e3e16e3b76e38e6e3656e33c6e3146e2eb6e2c36e29a6e2,
        0x726e24a6e2226e1fa6e1d26e1aa6e1836e15b6e1346e10d6e0e66e0bf6e0986e,
        0x0716e04a6e0246dffd6dfd76dfb16df8b6df656df3f6df196def46dece6dea96,
        0xde836de5e6de396de146ddef6ddca6dda56dd816dd5c6dd386dd146dcef6dccb,
        0x6dca76dc836dc606dc3c6dc186dbf56dbd26dbae6db8b6db686db456db226daf,
        0xf6dadd6daba6da976da756da536da316da0e6d9ec6d9ca6d9a96d9876d9656d9,
        0x446d9226d9016d8e06d8be6d89d6d87c6d85b6d83b6d81a6d7f96d7d96d7b86d,
        0x7986d7786d7576d7376d7176d6f76d6d76d6b86d6986d6796d6596d63a6d61a6,
        0xd5fb6d5dc6d5bd6d59e6d57f6d5606d5426d5236d5046d4e66d4c76d4a96d48b,
        0x6d46d6d44f6d4316d4136d3f56d3d76d3ba6d39c6d37f6d3616d3446d3276d30,
        0xa6d2ed6d2d06d2b36d2966d2796d25c6d2406d2236d2076d1ea6d1ce6d1b26d1,
        0x966d17a6d15e6d1426d1266d10a6d0ef6d0d36d0b76d09c6d0816d0656d04a6d,
        0x02f6d0146cff96cfde6cfc36cfa86cf8e6cf736cf586cf3e6cf236cf096ceef6,
        0xced56ceba6cea06ce866ce6d6ce536ce396ce1f6ce066cdec6cdd36cdb96cda0,
        0x6cd866cd6d6cd546cd3b6cd226cd096ccf06ccd86ccbf6cca66cc8e6cc756cc5,
        0xd6cc446cc2c6cc146cbfb6cbe36cbcb6cbb36cb9b6cb846cb6c6cb546cb3d6cb,
        0x256cb0d6caf66cadf6cac76cab06ca996ca826ca6b6ca546ca3d6ca266ca0f6c,
        0x9f86c9e26c9cb6c9b56c99e6c9886c9716c95b6c9456c92f6c9196c9036c8ed6,
        0xc8d76c8c16c8ab6c8966c8806c86a6c8556c83f6c82a6c8156c7ff6c7ea6c7d5,
        0x6c7c06c7ab6c7966c7816c76c6c7576c7436c72e6c71a6c7056c6f16c6dc6c6c,
        0x86c6b36c69f6c68b6c6776c6636c64f6c63b6c6276c6136c6006c5ec6c5d86c5,
        0xc56c5b16c59e6c58a6c5776c5646c5506c53d6c52a6c5176c5046c4f16c4de6c,
        0x4cb6c4b96c4a66c4936c4816c46e6c45c6c4496c4376c4256c4136c4006c3ee6,
        0xc3dc6c3ca6c3b86c3a66c3946c3836c3716c35f6c34e6c33c6c32b6c3196c308,
        0x6c2f66c2e56c2d46c2c36c2b26c2a16c2906c27f6c26e6c25d6c24c6c23b6c22,
        0xb6c21a6c20a6c1f96c1e96c1d86c1c86c1b86c1a76c1976c1876c1776c1676c1,
        0x576c1476c1376c1286c1186c1086c0f96c0e96c0da6c0ca6c0bb6c0ab6c09c6c,
        0x08d6c07e6c06e6c05f6c0506c0416c0326c0246c0156c0066bff76bfe96bfda6,
        0xbfcb6bfbd6bfaf6bfa06bf926bf846bf756bf676bf596bf4b6bf3d6bf2f6bf21,
        0x6bf136bf056bef86beea6bedc6becf6bec16beb46bea66be996be8c6be7e6be7,
        0x16be646be576be4a6be3d6be306be236be166be096bdfc6bdf06bde36bdd66bd,
        0xca6bdbd6bdb16bda56bd986bd8c6bd806bd746bd686bd5b6bd4f6bd436bd386b,
        0xd2c6bd206bd146bd086bcfd6bcf16bce66bcda6bccf6bcc36bcb86bcad6bca16,
        0xbc966bc8b6bc806bc756bc6a6bc5f6bc546bc496bc3f6bc346bc296bc1f6bc14,
        0x6bc096bbff6bbf56bbea6bbe06bbd66bbcb6bbc16bbb76bbad6bba36bb996bb8,
        0xf6bb856bb7c6bb726bb686bb5f6bb556bb4b6bb426bb396bb2f6bb266bb1d6bb,
        0x136bb0a6bb016baf86baef6bae66badd6bad46bacb6bac36baba6bab16baa96b,
        0xaa06ba986ba8f6ba876ba7f6ba766ba6e6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2e6ba266ba1f6ba176ba0f6ba086ba006b9f96b9f16b9ea6b9e36b9dc,
        0x6b9d46b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a46b99d6b9966b98f6b9896b98,
        0x26b97c6b9756b96f6b9696b9626b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9266b9216b91b6b9156b9106b90a6b9056b9006b8fa6b8f56b8f06b,
        0x8eb6b8e66b8e06b8db6b8d76b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b56b8b16,
        0xb8ad6b8a86b8a46b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 198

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
        checkHeight grid (reachTick 142 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 198 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 198 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 198 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 198 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 198 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 198 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P198
