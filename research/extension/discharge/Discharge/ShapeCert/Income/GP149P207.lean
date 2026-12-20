import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbed7bbb57bb597bada7ba397b97c7b89e7b7a97b69c7b5797b4437b2f,
        0xe7b1ac7b04d7aee57ad767ac017aa897a90d7a78e7a6107a4927a3157a1987a0,
        0x1f79ea879d3479bc379a55798ec7978779626794c9793717921c790cc78f8178,
        0xe3a78cf778bb978a7f7894978818786ea785c17849c7837b7825d781447802d7,
        0x7f1b77e0d77d0277bfb77af7779f6778f8777fe7770777613775227743477349,
        0x772607717b7709876fb876eda76dff76d2776c5176b7d76aac769dd769107684,
        0x57677d766b7765f27653076470763b2762f67623b76183760cc7601875f6475e,
        0xb375e0475d5675ca975bfe75b5575aae75a0875963758c07581e7577e756df75,
        0x642755a67550b75472753d975343752ad7521975185750f37506374fd374f447,
        0x4eb774e2b74da074d1574c8c74c0474b7d74af774a72749ee7496b748e974868,
        0x747e874769746ea7466d745f074574744fa7447f744067438e74316742a07422,
        0xa741b474140740cc7405973fe773f7673f0573e9573e2673db773d4a73cdc73c,
        0x7073c0473b9973b2e73ac473a5b739f37398b73923738bc73856737f17378c73,
        0x727736c373660735fe7359b7353a734d97347873418733b97335a732fc7329e7,
        0x3240731e4731877312b730d0730757301b72fc172f6772f0e72eb672e5e72e06,
        0x72daf72d5872d0272cac72c5672c0172bad72b5972b0572ab172a5e72a0c729b,
        0xa7296872917728c67287572825727d57278672737726e87269a7264c725fe725,
        0xb17256472517724cb7247f72434723e97239e7235372309722bf722767222d72,
        0x1e47219b721537210b720c47207c7203571fef71fa871f6271f1c71ed771e927,
        0x1e4d71e0871dc471d8071d3c71cf971cb671c7371c3071bee71bab71b6a71b28,
        0x71ae771aa671a6571a24719e4719a47196471925718e6718a77186871829717e,
        0xb717ad7176f71732716f4716b77167a7163e71601715c5715897154e71512714,
        0xd77149c7146171427713ec713b2713787133e71305712cb71292712597122171,
        0x1e8711b0711787114071108710d17109a710637102c70ff570fbf70f8870f527,
        0x0f1c70ee770eb170e7c70e4770e1270ddd70da870d7470d4070d0b70cd870ca4,
        0x70c7070c3d70c0a70bd770ba470b7170b3f70b0c70ada70aa870a7670a4570a1,
        0x3709e2709b1709807094f7091e708ee708be7088d7085d7082d707fe707ce707,
        0x9f7076f7074070711706e3706b4706857065770629705fb705cd7059f7057270,
        0x54470517704ea704bd7049070463704367040a703dd703b170385703597032e7,
        0x0302702d6702ab70280702557022a701ff701d4701aa7017f701557012b70101,
        0x700d7700ad700837005a70030700076ffde6ffb56ff8c6ff636ff3a6ff126fee,
        0x96fec16fe996fe716fe496fe216fdf96fdd26fdaa6fd836fd5b6fd346fd0d6fc,
        0xe66fcc06fc996fc726fc4c6fc266fbff6fbd96fbb36fb8d6fb686fb426fb1c6f,
        0xaf76fad26faac6fa876fa626fa3d6fa196f9f46f9cf6f9ab6f9876f9626f93e6,
        0xf91a6f8f66f8d26f8af6f88b6f8676f8446f8216f7fd6f7da6f7b76f7946f771,
        0x6f74f6f72c6f7096f6e76f6c56f6a26f6806f65e6f63c6f61a6f5f96f5d76f5b,
        0x56f5946f5726f5516f5306f50f6f4ee6f4cd6f4ac6f48b6f46b6f44a6f42a6f4,
        0x096f3e96f3c96f3a96f3896f3696f3496f3296f30a6f2ea6f2ca6f2ab6f28c6f,
        0x26d6f24d6f22e6f20f6f1f16f1d26f1b36f1946f1766f1576f1396f11b6f0fd6,
        0xf0de6f0c06f0a36f0856f0676f0496f02c6f00e6eff16efd36efb66ef996ef7c,
        0x6ef5e6ef426ef256ef086eeeb6eece6eeb26ee956ee796ee5d6ee406ee246ee0,
        0x86edec6edd06edb46ed986ed7d6ed616ed456ed2a6ed0f6ecf36ecd86ecbd6ec,
        0xa26ec876ec6c6ec516ec366ec1b6ec006ebe66ebcb6ebb16eb976eb7c6eb626e,
        0xb486eb2e6eb146eafa6eae06eac66eaac6ea936ea796ea606ea466ea2d6ea136,
        0xe9fa6e9e16e9c86e9af6e9966e97d6e9646e94b6e9336e91a6e9026e8e96e8d1,
        0x6e8b86e8a06e8886e8706e8586e8406e8286e8106e7f86e7e06e7c96e7b16e79,
        0x96e7826e76b6e7536e73c6e7256e70e6e6f76e6df6e6c96e6b26e69b6e6846e6,
        0x6d6e6576e6406e62a6e6136e5fd6e5e76e5d06e5ba6e5a46e58e6e5786e5626e,
        0x54c6e5366e5216e50b6e4f56e4e06e4ca6e4b56e49f6e48a6e4756e4606e44a6,
        0xe4356e4206e40b6e3f66e3e26e3cd6e3b86e3a46e38f6e37a6e3666e3526e33d,
        0x6e3296e3156e3006e2ec6e2d86e2c46e2b06e29c6e2896e2756e2616e24e6e23,
        0xa6e2266e2136e2006e1ec6e1d96e1c66e1b26e19f6e18c6e1796e1666e1536e1,
        0x416e12e6e11b6e1086e0f66e0e36e0d16e0be6e0ac6e09a6e0876e0756e0636e,
        0x0516e03f6e02d6e01b6e0096dff76dfe56dfd46dfc26dfb06df9f6df8d6df7c6,
        0xdf6b6df596df486df376df266df156df036def26dee26ded16dec06deaf6de9e,
        0x6de8e6de7d6de6c6de5c6de4b6de3b6de2b6de1a6de0a6ddfa6ddea6ddda6ddc,
        0xa6ddba6ddaa6dd9a6dd8a6dd7a6dd6b6dd5b6dd4b6dd3c6dd2c6dd1d6dd0d6dc,
        0xfe6dcef6dce06dcd06dcc16dcb26dca36dc946dc856dc766dc686dc596dc4a6d,
        0xc3b6dc2d6dc1e6dc106dc016dbf36dbe56dbd66dbc86dbba6dbac6db9e6db906,
        0xdb826db746db666db586db4a6db3c6db2f6db216db146db066daf96daeb6dade,
        0x6dad06dac36dab66daa96da9c6da8f6da816da756da686da5b6da4e6da416da3,
        0x46da286da1b6da0f6da026d9f66d9e96d9dd6d9d16d9c46d9b86d9ac6d9a06d9,
        0x946d9886d97c6d9706d9646d9586d94c6d9416d9356d9296d91e6d9126d9076d,
        0x8fb6d8f06d8e56d8da6d8ce6d8c36d8b86d8ad6d8a26d8976d88c6d8816d8766,
        0xd86c6d8616d8566d84c6d8416d8376d82c6d8226d8176d80d6d8036d7f96d7ee,
        0x6d7e46d7da6d7d06d7c66d7bc6d7b36d7a96d79f6d7956d78c6d7826d7786d76,
        0xf6d7656d75c6d7536d7496d7406d7376d72e6d7246d71b6d7126d7096d7016d6,
        0xf86d6ef6d6e66d6dd6d6d56d6cc6d6c36d6bb6d6b26d6aa6d6a26d6996d6916d,
        0x6896d6816d6796d6706d6686d6606d6596d6516d6496d6416d6396d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fd6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5a96d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5076d5026d4fd6d4f86d4f36d4ed6d4e86d,
        0x4e36d4df6d4da6d4d56d4d06d4cb6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf77bbd17bb877bb197ba897b9da7b90c7b8237b7217b6097b4dc7b39f7b25,
        0x37b0fb7af977ae2b7acb97ab437a9c87a84b7a6cd7a54f7a3d17a2547a0d979f,
        0x6179dec79c7979b0a7999f79837796d5795767941b792c5791727902578edc78,
        0xd9778c5778b1a789e2788af78780786547852d7840a782eb781cf780b777fa37,
        0x7e9377d8777c7d77b7877a75779767787a777827768c7759a774aa773be772d4,
        0x771ed771097702776f4876e6c76d9276cbb76be676b1476a4376976768aa767e,
        0x0767197665476591764d0764117635376298761df761277607275fbe75f0b75e,
        0x5b75dac75cff75c5375ba975b0175a5a759b5759117586f757ce7572e7569075,
        0x5f375558754be754257538e752f775262751cf7513c750ab7501a74f8b74efd7,
        0x4e7174de574d5a74cd174c4874bc174b3a74ab574a30749ad7492a748a874828,
        0x747a874729746ab7462e745b274537744bc74443743ca74352742db74264741e,
        0xf7417a74106740937402073fae73f3d73ecd73e5d73def73d8073d1373ca673c,
        0x3a73bce73b6373af973a9073a27739be73957738f07388973823737be7375973,
        0x6f5736927362f735cc7356a73509734a873448733e8733897332b732cd7326f7,
        0x3212731b573159730fd730a27304872fee72f9472f3b72ee272e8972e3272dda,
        0x72d8372d2d72cd772c8172c2c72bd772b8372b2f72adb72a8872a35729e37299,
        0x17293f728ee7289d7284d727fd727ad7275e7270f726c17267372625725d7725,
        0x8a7253e724f1724a57245a7240e723c3723797232e722e47229b722517220872,
        0x1c0721777212f720e7720a0720597201271fcb71f8571f3f71efa71eb471e6f7,
        0x1e2b71de671da271d5e71d1a71cd771c9471c5171c0f71bcc71b8b71b4971b07,
        0x71ac671a8571a4571a04719c4719847194571905718c671887718497180a717c,
        0xc7178e7175071713716d6716997165c71620715e3715a77156b71530714f5714,
        0xb97147e7144471409713cf713957135b71321712e8712af712767123d7120571,
        0x1cc711947115c71124710ed710b57107e710477101070fda70fa370f6d70f377,
        0x0f0170ecc70e9670e6170e2c70df770dc270d8e70d5a70d2570cf170cbe70c8a,
        0x70c5770c2370bf070bbd70b8b70b5870b2670af370ac170a8f70a5e70a2c709f,
        0xb709c970998709677093770906708d6708a5708757084570816707e6707b6707,
        0x877075870729706fa706cb7069d7066e7064070612705e4705b6705887055b70,
        0x52d70500704d3704a6704797044d70420703f4703c77039b7036f70343703187,
        0x02ec702c1702957026a7023f70214701e9701bf701947016a7014070116700ec,
        0x700c2700987006e700457001b6fff26ffc96ffa06ff776ff4f6ff266fefd6fed,
        0x56fead6fe856fe5d6fe356fe0d6fde56fdbe6fd966fd6f6fd486fd216fcfa6fc,
        0xd36fcac6fc866fc5f6fc396fc136fbec6fbc66fba06fb7b6fb556fb2f6fb0a6f,
        0xae46fabf6fa9a6fa756fa506fa2b6fa066f9e26f9bd6f9996f9746f9506f92c6,
        0xf9086f8e46f8c06f89d6f8796f8566f8326f80f6f7ec6f7c96f7a66f7836f760,
        0x6f73d6f71b6f6f86f6d66f6b36f6916f66f6f64d6f62b6f6096f5e86f5c66f5a,
        0x56f5836f5626f5416f51f6f4fe6f4dd6f4bc6f49c6f47b6f45a6f43a6f4196f3,
        0xf96f3d96f3b96f3996f3796f3596f3396f3196f2fa6f2da6f2bb6f29b6f27c6f,
        0x25d6f23e6f21f6f2006f1e16f1c26f1a46f1856f1676f1486f12a6f10c6f0ee6,
        0xf0cf6f0b16f0946f0766f0586f03a6f01d6efff6efe26efc56efa76ef8a6ef6d,
        0x6ef506ef336ef166eef96eedd6eec06eea46ee876ee6b6ee4e6ee326ee166edf,
        0xa6edde6edc26eda66ed8b6ed6f6ed536ed386ed1c6ed016ece66ecca6ecaf6ec,
        0x946ec796ec5e6ec436ec296ec0e6ebf36ebd96ebbe6eba46eb896eb6f6eb556e,
        0xb3b6eb216eb076eaed6ead36eab96eaa06ea866ea6c6ea536ea396ea206ea076,
        0xe9ee6e9d46e9bb6e9a26e9896e9716e9586e93f6e9266e90e6e8f56e8dd6e8c5,
        0x6e8ac6e8946e87c6e8646e84c6e8346e81c6e8046e7ec6e7d46e7bd6e7a56e78,
        0xe6e7766e75f6e7486e7306e7196e7026e6eb6e6d46e6bd6e6a66e68f6e6796e6,
        0x626e64b6e6356e61e6e6086e5f26e5db6e5c56e5af6e5996e5836e56d6e5576e,
        0x5416e52b6e5166e5006e4ea6e4d56e4bf6e4aa6e4956e47f6e46a6e4556e4406,
        0xe42b6e4166e4016e3ec6e3d76e3c36e3ae6e3996e3856e3706e35c6e3476e333,
        0x6e31f6e30b6e2f66e2e26e2ce6e2ba6e2a66e2936e27f6e26b6e2576e2446e23,
        0x06e21d6e2096e1f66e1e36e1cf6e1bc6e1a96e1966e1836e1706e15d6e14a6e1,
        0x376e1246e1126e0ff6e0ed6e0da6e0c86e0b56e0a36e0906e07e6e06c6e05a6e,
        0x0486e0366e0246e0126e0006dfee6dfdd6dfcb6dfb96dfa86df966df856df736,
        0xdf626df516df3f6df2e6df1d6df0c6defb6deea6ded96dec86deb76dea76de96,
        0x6de856de756de646de546de436de336de236de126de026ddf26dde26ddd26ddc,
        0x26ddb26dda26dd926dd826dd736dd636dd536dd446dd346dd256dd156dd066dc,
        0xf76dce76dcd86dcc96dcba6dcab6dc9c6dc8d6dc7e6dc6f6dc606dc526dc436d,
        0xc346dc266dc176dc096dbfa6dbec6dbdd6dbcf6dbc16dbb36dba56db976db896,
        0xdb7b6db6d6db5f6db516db436db366db286db1a6db0d6daff6daf26dae46dad7,
        0x6daca6dabc6daaf6daa26da956da886da7b6da6e6da616da546da486da3b6da2,
        0xe6da216da156da086d9fc6d9ef6d9e36d9d76d9ca6d9be6d9b26d9a66d99a6d9,
        0x8e6d9826d9766d96a6d95e6d9526d9476d93b6d92f6d9246d9186d90d6d9016d,
        0x8f66d8ea6d8df6d8d46d8c96d8be6d8b36d8a86d89d6d8926d8876d87c6d8716,
        0xd8666d85c6d8516d8466d83c6d8316d8276d81d6d8126d8086d7fe6d7f46d7e9,
        0x6d7df6d7d56d7cb6d7c16d7b76d7ae6d7a46d79a6d7906d7876d77d6d7746d76,
        0xa6d7616d7576d74e6d7456d73b6d7326d7296d7206d7176d70e6d7056d6fc6d6,
        0xf36d6ea6d6e26d6d96d6d06d6c86d6bf6d6b76d6ae6d6a66d69e6d6956d68d6d,
        0x6856d67d6d6756d66c6d6646d65d6d6556d64d6d6456d63d6d6366d62e6d6266,
        0xd61f6d6176d6106d6086d6016d5fa6d5f36d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b46d5ad6d5a66d5a06d5996d5926d58c6d5856d57f6d5796d57,
        0x26d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5366d5316d52b6d5,
        0x256d5206d51a6d5156d50f6d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 207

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
        checkHeight grid (reachTick 149 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 207 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 207 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 207 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 207 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P207
