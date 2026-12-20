import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f67a7d97a7a87a7647a70d7a6a67a62c7a5a37a50a7a4627a3ad7a2e,
        0xb7a21f7a1477a06579f7b79e8979d9179c9279b8e79a857997a7986a79758796,
        0x447952f7941879301791e8790d178fb978ea378d8d78c7878b6478a527894178,
        0x832787257861a78511784097830578202781017800277f0677e0c77d1577c1f7,
        0x7b2c77a3b7794d778617777777690775ab774c8773e7773097722c771527707a,
        0x76fa476ed076dff76d2f76c6176b9576acc76a047693e7687a767b8766f87663,
        0x97657c764c176408763507629b761e6761347608375fd375f2575e7975dce75d,
        0x2575c7d75bd775b3275a8e759ec7594b758ab7580d75770756d57563a755a175,
        0x50975473753dd75349752b67522475193751037507574fe774f5b74ecf74e457,
        0x4dbb74d3374cac74c2574ba074b1c74a9874a157499474913748937481474796,
        0x747197469d74621745a77452d744b47443b743c47434d742d774262741ee7417,
        0xa74107740957402473fb373f4373ed473e6573df773d8a73d1d73cb173c4673b,
        0xdb73b7173b0873a9f73a37739cf73968739027389c73837737d27376e7370b73,
        0x6a873646735e47358273522734c17346273402733a473346732e87328b7322e7,
        0x31d2731767311b730c0730667300c72fb372f5a72f0272eaa72e5272dfb72da4,
        0x72d4e72cf872ca372c4e72bfa72ba672b5272aff72aac72a5972a07729b57296,
        0x472913728c37287272823727d37278472735726e7726997264c725fe725b1725,
        0x6572519724cd7248172436723eb723a1723567230d722c37227a72231721e872,
        0x1a07215872110720c9720827203b71ff571faf71f6971f2371ede71e9971e557,
        0x1e1071dcc71d8871d4571d0171cbe71c7c71c3971bf771bb571b7371b3271af1,
        0x71ab071a6f71a2f719ef719af7197071930718f1718b27187471835717f7717b,
        0x97177c7173e71701716c4716877164b7160f715d3715977155b71520714e5714,
        0xaa7146f71435713fa713c0713867134d71313712da712a17126871230711f771,
        0x1bf711877114f71118710e0710a9710727103c7100570fcf70f9870f6270f2c7,
        0x0ef770ec170e8c70e5770e2270ded70db970d8470d5070d1c70ce870cb570c81,
        0x70c4e70c1b70be870bb570b8270b5070b1e70aec70aba70a8870a5670a25709f,
        0x4709c370992709617093070900708cf7089f7086f7083f70810707e0707b1707,
        0x827075370724706f5706c670698706697063b7060d705df705b2705847055770,
        0x529704fc704cf704a270476704497041c703f0703c4703987036c70340703157,
        0x02e9702be70293702677023d70212701e7701bc70192701687013e70113700ea,
        0x700c0700967006d700437001a6fff16ffc86ff9f6ff766ff4d6ff256fefc6fed,
        0x46feac6fe846fe5c6fe346fe0c6fde56fdbd6fd966fd6f6fd476fd206fcfa6fc,
        0xd36fcac6fc866fc5f6fc396fc136fbec6fbc66fba16fb7b6fb556fb306fb0a6f,
        0xae56fac06fa9b6fa766fa516fa2c6fa076f9e36f9be6f99a6f9756f9516f92d6,
        0xf9096f8e56f8c26f89e6f87a6f8576f8346f8106f7ed6f7ca6f7a76f7846f762,
        0x6f73f6f71c6f6fa6f6d86f6b56f6936f6716f64f6f62d6f60c6f5ea6f5c86f5a,
        0x76f5856f5646f5436f5226f5016f4e06f4bf6f49e6f47d6f45d6f43c6f41c6f3,
        0xfc6f3dc6f3bb6f39b6f37b6f35c6f33c6f31c6f2fd6f2dd6f2be6f29e6f27f6f,
        0x2606f2416f2226f2036f1e46f1c66f1a76f1886f16a6f14b6f12d6f10f6f0f16,
        0xf0d36f0b56f0976f0796f05b6f03e6f0206f0036efe56efc86efab6ef8e6ef71,
        0x6ef546ef376ef1a6eefd6eee06eec46eea76ee8b6ee6f6ee526ee366ee1a6edf,
        0xe6ede26edc66edaa6ed8e6ed736ed576ed3c6ed206ed056ecea6ecce6ecb36ec,
        0x986ec7d6ec626ec476ec2d6ec126ebf76ebdd6ebc26eba86eb8e6eb736eb596e,
        0xb3f6eb256eb0b6eaf16ead76eabe6eaa46ea8a6ea716ea576ea3e6ea256ea0b6,
        0xe9f26e9d96e9c06e9a76e98e6e9756e95c6e9446e92b6e9126e8fa6e8e26e8c9,
        0x6e8b16e8996e8806e8686e8506e8386e8206e8096e7f16e7d96e7c26e7aa6e79,
        0x26e77b6e7646e74c6e7356e71e6e7076e6f06e6d96e6c26e6ab6e6946e67e6e6,
        0x676e6506e63a6e6236e60d6e5f76e5e06e5ca6e5b46e59e6e5886e5726e55c6e,
        0x5466e5306e51b6e5056e4ef6e4da6e4c46e4af6e49a6e4846e46f6e45a6e4456,
        0xe4306e41b6e4066e3f16e3dc6e3c76e3b36e39e6e38a6e3756e3616e34c6e338,
        0x6e3246e3106e2fb6e2e76e2d36e2bf6e2ab6e2986e2846e2706e25c6e2496e23,
        0x56e2226e20e6e1fb6e1e86e1d46e1c16e1ae6e19b6e1886e1756e1626e14f6e1,
        0x3c6e1296e1176e1046e0f26e0df6e0cd6e0ba6e0a86e0966e0836e0716e05f6e,
        0x04d6e03b6e0296e0176e0056dff36dfe26dfd06dfbe6dfad6df9b6df8a6df786,
        0xdf676df566df446df336df226df116df006deef6dede6decd6debc6deac6de9b,
        0x6de8a6de7a6de696de596de486de386de276de176de076ddf76dde76ddd76ddc,
        0x76ddb76dda76dd976dd876dd776dd686dd586dd486dd396dd296dd1a6dd0b6dc,
        0xfb6dcec6dcdd6dcce6dcbf6dcb06dca16dc926dc836dc746dc656dc566dc486d,
        0xc396dc2a6dc1c6dc0d6dbff6dbf16dbe26dbd46dbc66dbb76dba96db9b6db8d6,
        0xdb7f6db716db636db566db486db3a6db2d6db1f6db116db046daf66dae96dadc,
        0x6dace6dac16dab46daa76da9a6da8d6da806da736da666da596da4c6da3f6da3,
        0x36da266da196da0d6da006d9f46d9e76d9db6d9cf6d9c36d9b66d9aa6d99e6d9,
        0x926d9866d97a6d96e6d9626d9576d94b6d93f6d9336d9286d91c6d9116d9056d,
        0x8fa6d8ef6d8e36d8d86d8cd6d8c26d8b76d8ac6d8a16d8966d88b6d8806d8756,
        0xd86a6d8606d8556d84a6d8406d8356d82b6d8216d8166d80c6d8026d7f76d7ed,
        0x6d7e36d7d96d7cf6d7c56d7bb6d7b16d7a86d79e6d7946d78b6d7816d7776d76,
        0xe6d7646d75b6d7526d7486d73f6d7366d72d6d7246d71b6d7126d7096d7006d6,
        0xf76d6ee6d6e56d6dc6d6d46d6cb6d6c36d6ba6d6b26d6a96d6a16d6996d6906d,
        0x6886d6806d6786d6706d6686d6606d6586d6506d6486d6406d6396d6316d6296,
        0xd6226d61a6d6136d60c6d6046d5fd6d5f66d5ee6d5e76d5e06d5d96d5d26d5cb,
        0x6d5c46d5bd6d5b66d5b06d5a96d5a26d59c6d5956d58f6d5886d5826d57b6d57,
        0x56d56f6d5696d5636d55c6d5566d5506d54a6d5456d53f6d5396d5336d52e6d5,
        0x286d5226d51d6d5176d5126d50c6d5076d5026d4fd6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d56d4d06d4cb6d4c76d4c26d4bd6d4b96d4b46d4b06d4ac6,
        0xd4a76d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4676d4636d4606d45d6d4596d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7fb7a7e77a7c07a7867a7387a6d97a6687a5e77a5567a4b57a4077a34b7a28,
        0x47a1b27a0d579fef79f0179e0c79d1079c0f79b08799fe798f1797e0796cd795,
        0xb8794a27938b792737915b7904478f2d78e1778d0178bed78ada789c9788b978,
        0x7ab7869f785947848c7838678282781807808077f8377e8877d9077c9977ba57,
        0x7ab3779c4778d6777ec777037761d7753877457773777729a771bf770e57700e,
        0x76f3a76e6776d9676cc776bfb76b3076a67769a0768dc768197675776698765d,
        0xa7651e76464763ac762f5762407618d760db7602b75f7c75ecf75e2375d7975c,
        0xd175c2975b8475adf75a3c7599b758fb7585c757be7572275687755ed7555575,
        0x4be7542875393752ff7526d751db7514b750bc7502e74fa174f1574e8a74e007,
        0x4d7774cef74c6874be274b5e74ada74a57749d474953748d374854747d574757,
        0x746db7465f745e474569744f0744777440074389743127429d74228741b47414,
        0x1740ce7405c73feb73f7b73f0b73e9c73e2e73dc073d5373ce773c7c73c1173b,
        0xa673b3c73ad373a6b73a037399c73935738cf7386a73805737a07373c736d973,
        0x67773614735b373552734f17349173432733d37337573317732b97325c732007,
        0x31a473149730ee730937303972fe072f8672f2e72ed672e7e72e2772dd072d79,
        0x72d2372cce72c7972c2472bcf72b7c72b2872ad572a8272a30729de7298d7293,
        0xb728eb7289a7284a727fb727ac7275d7270e726c07267272625725d87258b725,
        0x3f724f3724a77245c72411723c67237b72331722e87229e722557220d721c472,
        0x17c72134720ed720a67205f7201871fd271f8c71f4671f0171ebc71e7771e327,
        0x1dee71daa71d6671d2371ce071c9d71c5a71c1871bd671b9471b5371b1171ad0,
        0x71a9071a4f71a0f719cf7198f7195071911718d2718937185471816717d87179,
        0xa7175d71720716e2716a6716697162d715f0715b5715797153d71502714c7714,
        0x8c7145271417713dd713a37136a71330712f7712be712857124c71214711db71,
        0x1a37116b71134710fc710c57108e710577102070fea70fb370f7d70f4770f127,
        0x0edc70ea770e7170e3c70e0870dd370d9f70d6a70d3670d0270ccf70c9b70c68,
        0x70c3470c0170bce70b9c70b6970b3770b0570ad370aa170a6f70a3e70a0c709d,
        0xb709aa709797094870918708e8708b7708877085770828707f8707c870799707,
        0x6a7073b7070c706dd706af706817065270624705f6705c87059b7056d7054070,
        0x513704e6704b97048c7045f7043370406703da703ae70382703567032a702ff7,
        0x02d3702a87027d7025270227701fc701d2701a77017d7015370128700fe700d5,
        0x700ab70081700587002e700056ffdc6ffb36ff8a6ff626ff396ff116fee86fec,
        0x06fe986fe706fe486fe206fdf86fdd16fdaa6fd826fd5b6fd346fd0d6fce66fc,
        0xbf6fc996fc726fc4c6fc266fc006fbd96fbb46fb8e6fb686fb426fb1d6faf76f,
        0xad26faad6fa886fa636fa3e6fa196f9f56f9d06f9ac6f9886f9636f93f6f91b6,
        0xf8f76f8d36f8b06f88c6f8696f8456f8226f7ff6f7dc6f7b96f7966f7736f750,
        0x6f72e6f70b6f6e96f6c66f6a46f6826f6606f63e6f61c6f5fb6f5d96f5b76f59,
        0x66f5756f5536f5326f5116f4f06f4cf6f4ae6f48e6f46d6f44d6f42c6f40c6f3,
        0xec6f3cb6f3ab6f38b6f36c6f34c6f32c6f30c6f2ed6f2cd6f2ae6f28f6f2706f,
        0x2506f2316f2126f1f46f1d56f1b66f1986f1796f15b6f13c6f11e6f1006f0e26,
        0xf0c46f0a66f0886f06a6f04d6f02f6f0116eff46efd76efb96ef9c6ef7f6ef62,
        0x6ef456ef286ef0b6eeef6eed26eeb66ee996ee7d6ee606ee446ee286ee0c6edf,
        0x06edd46edb86ed9c6ed816ed656ed496ed2e6ed136ecf76ecdc6ecc16eca66ec,
        0x8b6ec706ec556ec3a6ec1f6ec056ebea6ebd06ebb56eb9b6eb806eb666eb4c6e,
        0xb326eb186eafe6eae46eaca6eab16ea976ea7e6ea646ea4b6ea316ea186e9ff6,
        0xe9e66e9cc6e9b36e99a6e9826e9696e9506e9376e91f6e9066e8ee6e8d56e8bd,
        0x6e8a56e88d6e8746e85c6e8446e82c6e8156e7fd6e7e56e7cd6e7b66e79e6e78,
        0x76e76f6e7586e7416e72a6e7126e6fb6e6e46e6cd6e6b66e6a06e6896e6726e6,
        0x5c6e6456e62f6e6186e6026e5eb6e5d56e5bf6e5a96e5936e57d6e5676e5516e,
        0x53b6e5256e5106e4fa6e4e56e4cf6e4ba6e4a46e48f6e47a6e4646e44f6e43a6,
        0xe4256e4106e3fb6e3e76e3d26e3bd6e3a86e3946e37f6e36b6e3576e3426e32e,
        0x6e31a6e3056e2f16e2dd6e2c96e2b56e2a16e28e6e27a6e2666e2536e23f6e22,
        0xb6e2186e2056e1f16e1de6e1cb6e1b86e1a46e1916e17e6e16b6e1586e1466e1,
        0x336e1206e10d6e0fb6e0e86e0d66e0c36e0b16e09f6e08c6e07a6e0686e0566e,
        0x0446e0326e0206e00e6dffc6dfea6dfd96dfc76dfb56dfa46df926df816df706,
        0xdf5e6df4d6df3c6df2b6df196df086def76dee66ded66dec56deb46dea36de93,
        0x6de826de716de616de506de406de306de1f6de0f6ddff6ddef6dddf6ddcf6ddb,
        0xf6ddaf6dd9f6dd8f6dd7f6dd706dd606dd506dd416dd316dd226dd126dd036dc,
        0xf46dce46dcd56dcc66dcb76dca86dc996dc8a6dc7b6dc6c6dc5e6dc4f6dc406d,
        0xc326dc236dc156dc066dbf86dbe96dbdb6dbcd6dbbf6dbb06dba26db946db866,
        0xdb786db6a6db5d6db4f6db416db336db266db186db0b6dafd6daf06dae26dad5,
        0x6dac86daba6daad6daa06da936da866da796da6c6da5f6da526da466da396da2,
        0xc6da206da136da076d9fa6d9ee6d9e16d9d56d9c96d9bc6d9b06d9a46d9986d9,
        0x8c6d9806d9746d9686d95c6d9516d9456d9396d92e6d9226d9176d90b6d9006d,
        0x8f46d8e96d8de6d8d36d8c76d8bc6d8b16d8a66d89b6d8906d8856d87b6d8706,
        0xd8656d85a6d8506d8456d83b6d8306d8266d81b6d8116d8076d7fd6d7f26d7e8,
        0x6d7de6d7d46d7ca6d7c06d7b66d7ad6d7a36d7996d78f6d7866d77c6d7736d76,
        0x96d7606d7566d74d6d7446d73a6d7316d7286d71f6d7166d70d6d7046d6fb6d6,
        0xf26d6ea6d6e16d6d86d6d06d6c76d6be6d6b66d6ad6d6a56d69d6d6946d68c6d,
        0x6846d67c6d6746d66c6d6646d65c6d6546d64c6d6446d63d6d6356d62d6d6266,
        0xd61e6d6176d60f6d6086d6006d5f96d5f26d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b36d5ac6d5a66d59f6d5986d5926d58b6d5856d57f6d5786d57,
        0x26d56c6d5666d5606d5596d5536d54d6d5486d5426d53c6d5366d5306d52b6d5,
        0x256d5206d51a6d5156d50f6d50a6d5046d4ff6d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 202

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
        checkHeight grid (reachTick 149 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 202 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 202 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 202 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 202 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 202 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P202
