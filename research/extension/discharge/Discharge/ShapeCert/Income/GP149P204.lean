import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007aff37afcd7af8e7af377aec87ae447ada97acfc7ac3b7ab697aa877a99,
        0x87a89c7a7947a6817a5677a4447a31c7a1ee7a0bb79f8579e4d79d1279bd679a,
        0x997995d79820796e4795a97946f7933879202790ce78f9d78e6e78d4178c1878,
        0xaf0789cc788ab7878c7867078558784437833078220781147800a77f0377dff7,
        0x7cfe77c0077b0677a0d779177782477734776477755c774747738e772ab771ca,
        0x770ec7701076f3676e5f76d8a76cb776be776b1876a4c76982768ba767f47673,
        0x07666d765ad764ef7643276378762bf76208761527609f75fed75f3d75e8e75d,
        0xe175d3575c8b75be375b3c75a97759f375950758af7580f75771756d37563875,
        0x59d755047546c753d575340752ac7521975187750f67506674fd874f4a74ebe7,
        0x4e3374da974d1f74c9774c1074b8a74b0574a81749fd7497b748fa74879747fa,
        0x7477b746fe74681746057458a7450f744967441d743a57432e742b874242741c,
        0xe7415a740e6740747400273f9173f2173eb173e4273dd473d6773cfa73c8e73c,
        0x2273bb773b4d73ae373a7a73a12739aa73943738dc7387773811737ac7374873,
        0x6e4736817361f735bd7355c734fb7349a7343b733db7337d7331e732c1732637,
        0x3207731aa7314f730f3730987303e72fe472f8b72f3272eda72e8272e2a72dd3,
        0x72d7c72d2672cd072c7b72c2672bd172b7d72b2972ad672a8372a31729df7298,
        0xd7293c728eb7289a7284a727fa727ab7275c7270d726bf7267172623725d6725,
        0x897253d724f0724a5724597240e723c3723797232e722e57229b722527220972,
        0x1c07217872130720e9720a17205a7201471fcd71f8771f4171efc71eb771e727,
        0x1e2d71de971da571d6171d1d71cda71c9771c5571c1271bd071b8e71b4d71b0b,
        0x71aca71a8971a4971a08719c871989719497190a718cb7188c7184d7180f717d,
        0x1717937175671718716db7169e7166271625715e9715ad7157171536714fa714,
        0xbf714847144a7140f713d57139b7136171328712ee712b57127c712447120b71,
        0x1d37119b711637112b710f4710bc710857104e7101770fe170fab70f7470f3e7,
        0x0f0970ed370e9e70e6870e3370dff70dca70d9570d6170d2d70cf970cc570c92,
        0x70c5e70c2b70bf870bc570b9270b6070b2e70afb70ac970a9770a6670a3470a0,
        0x3709d2709a1709707093f7090e708de708ae7087e7084e7081e707ee707bf707,
        0x8f707607073170702706d4706a570677706497061a705ec705bf705917056370,
        0x53670509704dc704af704827045570429703fc703d0703a4703787034c703217,
        0x02f5702ca7029e70273702487021d701f2701c87019d70173701497011f700f5,
        0x700cb700a1700777004e700246fffb6ffd26ffa96ff806ff586ff2f6ff076fed,
        0xe6feb66fe8e6fe666fe3e6fe166fdee6fdc76fd9f6fd786fd516fd2a6fd036fc,
        0xdc6fcb56fc8f6fc686fc426fc1c6fbf66fbcf6fbaa6fb846fb5e6fb386fb136f,
        0xaee6fac86faa36fa7e6fa596fa346fa0f6f9eb6f9c66f9a26f97e6f9596f9356,
        0xf9116f8ed6f8ca6f8a66f8826f85f6f83b6f8186f7f56f7d26f7af6f78c6f769,
        0x6f7466f7246f7016f6df6f6bd6f69a6f6786f6566f6346f6136f5f16f5cf6f5a,
        0xe6f58c6f56b6f54a6f5296f5076f4e66f4c66f4a56f4846f4636f4436f4236f4,
        0x026f3e26f3c26f3a26f3826f3626f3426f3226f3036f2e36f2c46f2a46f2856f,
        0x2666f2476f2286f2096f1ea6f1cb6f1ad6f18e6f1706f1516f1336f1156f0f66,
        0xf0d86f0ba6f09c6f07f6f0616f0436f0266f0086efeb6efcd6efb06ef936ef76,
        0x6ef596ef3c6ef1f6ef026eee66eec96eeac6ee906ee746ee576ee3b6ee1f6ee0,
        0x36ede76edcb6edaf6ed936ed786ed5c6ed406ed256ed096ecee6ecd36ecb86ec,
        0x9d6ec826ec676ec4c6ec316ec166ebfc6ebe16ebc76ebac6eb926eb786eb5d6e,
        0xb436eb296eb0f6eaf56eadb6eac26eaa86ea8e6ea756ea5b6ea426ea286ea0f6,
        0xe9f66e9dd6e9c46e9ab6e9926e9796e9606e9476e92f6e9166e8fe6e8e56e8cd,
        0x6e8b46e89c6e8846e86c6e8546e83c6e8246e80c6e7f46e7dd6e7c56e7ad6e79,
        0x66e77e6e7676e7506e7386e7216e70a6e6f36e6dc6e6c56e6ae6e6976e6816e6,
        0x6a6e6536e63d6e6266e6106e5fa6e5e36e5cd6e5b76e5a16e58b6e5756e55f6e,
        0x5496e5336e51d6e5086e4f26e4dd6e4c76e4b26e49c6e4876e4726e45d6e4476,
        0xe4326e41d6e4086e3f46e3df6e3ca6e3b56e3a16e38c6e3786e3636e34f6e33a,
        0x6e3266e3126e2fe6e2ea6e2d66e2c26e2ae6e29a6e2866e2726e25f6e24b6e23,
        0x76e2246e2116e1fd6e1ea6e1d66e1c36e1b06e19d6e18a6e1776e1646e1516e1,
        0x3e6e12c6e1196e1066e0f46e0e16e0cf6e0bc6e0aa6e0976e0856e0736e0616e,
        0x04f6e03d6e02b6e0196e0076dff56dfe36dfd26dfc06dfae6df9d6df8b6df7a6,
        0xdf696df576df466df356df246df136df026def16dee06decf6debe6dead6de9d,
        0x6de8c6de7b6de6b6de5a6de4a6de396de296de196de086ddf86dde86ddd86ddc,
        0x86ddb86dda86dd986dd896dd796dd696dd596dd4a6dd3a6dd2b6dd1b6dd0c6dc,
        0xfd6dced6dcde6dccf6dcc06dcb16dca26dc936dc846dc756dc666dc586dc496d,
        0xc3a6dc2c6dc1d6dc0f6dc006dbf26dbe36dbd56dbc76dbb96dbaa6db9c6db8e6,
        0xdb806db726db656db576db496db3b6db2e6db206db126db056daf76daea6dadd,
        0x6dacf6dac26dab56daa86da9b6da8d6da806da746da676da5a6da4d6da406da3,
        0x36da276da1a6da0e6da016d9f56d9e86d9dc6d9d06d9c36d9b76d9ab6d99f6d9,
        0x936d9876d97b6d96f6d9636d9576d94c6d9406d9346d9296d91d6d9126d9066d,
        0x8fb6d8ef6d8e46d8d96d8ce6d8c26d8b76d8ac6d8a16d8966d88b6d8816d8766,
        0xd86b6d8606d8566d84b6d8406d8366d82c6d8216d8176d80c6d8026d7f86d7ee,
        0x6d7e46d7da6d7d06d7c66d7bc6d7b26d7a86d79e6d7956d78b6d7816d7786d76,
        0xe6d7656d75b6d7526d7496d7406d7366d72d6d7246d71b6d7126d7096d7006d6,
        0xf76d6ee6d6e66d6dd6d6d46d6cc6d6c36d6bb6d6b26d6aa6d6a16d6996d6916d,
        0x6886d6806d6786d6706d6686d6606d6586d6506d6496d6416d6396d6316d62a6,
        0xd6226d61b6d6136d60c6d6046d5fd6d5f66d5ef6d5e76d5e06d5d96d5d26d5cb,
        0x6d5c46d5be6d5b76d5b06d5a96d5a36d59c6d5956d58f6d5886d5826d57c6d57,
        0x56d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5336d52e6d5,
        0x286d5226d51d6d5176d5126d50d6d5076d5026d4fd6d4f86d4f26d4ed6d4e86d,
        0x4e36d4de6d4da6d4d56d4d06d4cb6d4c76d4c26d4bd6d4b96d4b56d4b06d4ac6,
        0xd4a76d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7affa7afe07afae7af627aeff7ae867adf67ad527ac9b7abd27aaf77aa0f7a91,
        0x97a8177a7097a5f37a4d47a3af7a2837a1537a01e79ee779dae79c7379b36799,
        0xfa798bd79781796457950b793d27929c791677903478f0478dd678cab78b8378,
        0xa5d7893a7881a786fd785e3784cc783b8782a7781997808e77f8677e8077d7e7,
        0x7c7e77b8277a88779917789d777ab776bd775d0774e7774007731c7723a7715a,
        0x7707d76fa276eca76df476d2076c4e76b7f76ab1769e67691d7685676791766c,
        0xe7660d7654e76490763d57631b76263761ad760f87604575f9475ee575e3775d,
        0x8b75ce075c3775b8f75ae975a44759a1758ff7585f757bf7572275685755ea75,
        0x550754b8754207538a752f575262751cf7513e750ae7501f74f9174f0474e787,
        0x4ded74d6474cdb74c5374bcd74b4774ac274a3f749bc7493a748b974839747ba,
        0x7473c746bf74643745c77454c744d274459743e174369742f37427d742087419,
        0x374120740ad7403b73fca73f5973ee973e7a73e0b73d9d73d3073cc373c5873b,
        0xec73b8273b1873aaf73a46739de7397673910738a973844737df7377a7371673,
        0x6b373650735ee7358c7352b734ca7346a7340b733ac7334d732ef73292732357,
        0x31d87317c73121730c67306b7301172fb872f5e72f0672ead72e5672dfe72da7,
        0x72d5172cfb72ca572c5072bfb72ba772b5372b0072aad72a5a72a08729b67296,
        0x472913728c27287272822727d27278372734726e6726987264a725fc725af725,
        0x6372516724ca7247f72433723e87239e7235372309722c0722767222d721e572,
        0x19c721547210c720c57207e7203771ff071faa71f6471f1f71ed971e9471e4f7,
        0x1e0b71dc771d8371d3f71cfc71cb971c7671c3371bf171baf71b6d71b2c71aeb,
        0x71aaa71a6971a29719e8719a87196971929718ea718ab7186d7182e717f0717b,
        0x27177471737716fa716bd716807164371607715cb7158f7155371518714dd714,
        0xa2714677142d713f2713b87137e713457130b712d2712997126071227711ef71,
        0x1b77117f711477110f710d8710a17106a7103370ffc70fc670f8f70f5970f247,
        0x0eee70eb870e8370e4e70e1970de470db070d7b70d4770d1370cdf70cac70c78,
        0x70c4570c1270bdf70bac70b7970b4770b1470ae270ab070a7f70a4d70a1b709e,
        0xa709b9709887095770927708f6708c670896708667083670806707d6707a7707,
        0x78707497071a706eb706bc7068e706607063170603705d6705a87057a7054d70,
        0x51f704f2704c5704987046c7043f70413703e6703ba7038e70362703367030b7,
        0x02df702b4702897025e7023370208701dd701b2701887015e7013470109700e0,
        0x700b67008c7006370039700106ffe76ffbe6ff956ff6c6ff436ff1b6fef26fec,
        0xa6fea26fe7a6fe526fe2a6fe026fddb6fdb36fd8c6fd656fd3d6fd166fcf06fc,
        0xc96fca26fc7c6fc556fc2f6fc096fbe26fbbd6fb976fb716fb4b6fb266fb006f,
        0xadb6fab66fa916fa6c6fa476fa226f9fd6f9d96f9b46f9906f96b6f9476f9236,
        0xf8ff6f8db6f8b86f8946f8716f84d6f82a6f8066f7e36f7c06f79d6f77b6f758,
        0x6f7356f7136f6f06f6ce6f6ac6f6896f6676f6456f6236f6026f5e06f5be6f59,
        0xd6f57c6f55a6f5396f5186f4f76f4d66f4b56f4946f4746f4536f4336f4126f3,
        0xf26f3d26f3b26f3926f3726f3526f3326f3136f2f36f2d46f2b46f2956f2766f,
        0x2566f2376f2186f1fa6f1db6f1bc6f19d6f17f6f1606f1426f1246f1066f0e76,
        0xf0c96f0ab6f08e6f0706f0526f0346f0176eff96efdc6efbf6efa26ef846ef67,
        0x6ef4a6ef2d6ef116eef46eed76eebb6ee9e6ee826ee656ee496ee2d6ee116edf,
        0x56edd96edbd6eda16ed856ed6a6ed4e6ed336ed176ecfc6ece16ecc56ecaa6ec,
        0x8f6ec746ec596ec3e6ec246ec096ebee6ebd46ebb96eb9f6eb856eb6a6eb506e,
        0xb366eb1c6eb026eae86eacf6eab56ea9b6ea826ea686ea4f6ea356ea1c6ea036,
        0xe9e96e9d06e9b76e99e6e9856e96d6e9546e93b6e9226e90a6e8f16e8d96e8c1,
        0x6e8a86e8906e8786e8606e8486e8306e8186e8006e7e86e7d16e7b96e7a26e78,
        0xa6e7736e75b6e7446e72d6e7166e6ff6e6e76e6d16e6ba6e6a36e68c6e6756e6,
        0x5f6e6486e6326e61b6e6056e5ee6e5d86e5c26e5ac6e5966e5806e56a6e5546e,
        0x53e6e5286e5136e4fd6e4e76e4d26e4bc6e4a76e4926e47c6e4676e4526e43d6,
        0xe4286e4136e3fe6e3e96e3d46e3c06e3ab6e3966e3826e36d6e3596e3456e330,
        0x6e31c6e3086e2f46e2e06e2cc6e2b86e2a46e2906e27c6e2696e2556e2416e22,
        0xe6e21a6e2076e1f36e1e06e1cd6e1ba6e1a76e1936e1806e16d6e15b6e1486e1,
        0x356e1226e1106e0fd6e0ea6e0d86e0c56e0b36e0a16e08e6e07c6e06a6e0586e,
        0x0466e0346e0226e0106dffe6dfec6dfdb6dfc96dfb76dfa66df946df836df716,
        0xdf606df4f6df3d6df2c6df1b6df0a6def96dee86ded76dec66deb66dea56de94,
        0x6de846de736de626de526de426de316de216de116de006ddf06dde06ddd06ddc,
        0x06ddb06dda06dd906dd816dd716dd616dd526dd426dd336dd236dd146dd046dc,
        0xf56dce66dcd76dcc76dcb86dca96dc9a6dc8b6dc7d6dc6e6dc5f6dc506dc416d,
        0xc336dc246dc166dc076dbf96dbeb6dbdc6dbce6dbc06dbb26dba36db956db876,
        0xdb796db6c6db5e6db506db426db346db276db196db0c6dafe6daf16dae36dad6,
        0x6dac96dabb6daae6daa16da946da876da7a6da6d6da606da536da476da3a6da2,
        0xd6da206da146da076d9fb6d9ee6d9e26d9d66d9c96d9bd6d9b16d9a56d9996d9,
        0x8d6d9816d9756d9696d95d6d9516d9466d93a6d92e6d9236d9176d90c6d9006d,
        0x8f56d8ea6d8de6d8d36d8c86d8bd6d8b26d8a76d89c6d8916d8866d87b6d8706,
        0xd8666d85b6d8506d8466d83b6d8316d8266d81c6d8126d8076d7fd6d7f36d7e9,
        0x6d7df6d7d56d7cb6d7c16d7b76d7ad6d7a36d79a6d7906d7866d77d6d7736d76,
        0xa6d7606d7576d74d6d7446d73b6d7326d7296d71f6d7166d70d6d7056d6fc6d6,
        0xf36d6ea6d6e16d6d96d6d06d6c76d6bf6d6b66d6ae6d6a56d69d6d6956d68d6d,
        0x6846d67c6d6746d66c6d6646d65c6d6546d64c6d6456d63d6d6356d62e6d6266,
        0xd61e6d6176d6106d6086d6016d5f96d5f26d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b36d5ad6d5a66d59f6d5996d5926d58c6d5856d57f6d5796d57,
        0x26d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5366d5316d52b6d5,
        0x256d5206d51a6d5156d50f6d50a6d5056d4ff6d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 204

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
        checkHeight grid (reachTick 149 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 204 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 204 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 204 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 204 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 204 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P204
