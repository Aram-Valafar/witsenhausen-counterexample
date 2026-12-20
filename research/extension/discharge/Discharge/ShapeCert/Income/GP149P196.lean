import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ffb78fed78fd678fb678f8c78f5a78f1f78edc78e9078e3d78de178d7,
        0xe78d1478ca378c2b78bae78b2a78aa078a127897e788e578849787a878703786,
        0x5b785b078501784507839c782e77822f78176780bb77fff77f4177e8277dc377,
        0xd0377c4277b8177ac0779fe7793d7787c777ba776f97763877578774b8773f87,
        0x73397727b771be771017704576f8a76ecf76e1676d5e76ca676bf076b3a76a85,
        0x769d27691f7686e767bd7670e76660765b3765067645b763b27630976261761b,
        0xa761157607075fcd75f2b75e8a75de975d4a75cac75c1075b7475ad975a3f759,
        0xa77590f75878757e37574e756ba75628755967550575476753e775359752cc75,
        0x240751b57512b750a27501a74f9374f0c74e8774e0274d7e74cfb74c7974bf77,
        0x4b7774af774a78749fa7497d74901748857480a74790747167469e74626745ae,
        0x74538744c27444d743d974365742f2742807420e7419d7412d740be7404f73fe,
        0x073f7373f0673e9973e2d73dc273d5873cee73c8473c1c73bb373b4c73ae573a,
        0x7e73a18739b37394e738ea7388673823737c07375e736fd7369b7363b735db73,
        0x57b7351c734be7346073402733a573348732ec7329073235731da73180731267,
        0x30cd730747301b72fc372f6b72f1472ebd72e6772e1172dbb72d6672d1172cbd,
        0x72c6972c1672bc272b7072b1d72acb72a7a72a29729d87298772937728e77289,
        0x872849727fa727ac7275e72710726c37267672629725dd7259172546724fa724,
        0xb0724657241b723d1723877233e722f5722ac722647221c721d47218c7214572,
        0x0fe720b8720717202b71fe671fa071f5b71f1671ed271e8d71e4971e0671dc27,
        0x1d7f71d3c71cf971cb771c7571c3371bf171bb071b6f71b2e71aed71aad71a6d,
        0x71a2d719ee719ae7196f71930718f2718b37187571837717f9717bc7177f7174,
        0x271705716c97168c7165071614715d97159d7156271527714ec714b271477714,
        0x3d71403713ca71390713577131e712e5712ac712747123c71204711cc7119471,
        0x15d71125710ee710b7710817104a7101470fde70fa870f7270f3c70f0770ed27,
        0x0e9d70e6870e3370dff70dca70d9670d6270d2e70cfb70cc770c9470c6170c2e,
        0x70bfb70bc970b9670b6470b3270b0070acf70a9d70a6c70a3a70a09709d8709a,
        0x7709777094670916708e6708b6708867085670827707f8707c8707997076a707,
        0x3c7070d706de706b0706827065470626705f8705cb7059d70570705437051670,
        0x4e9704bc7048f70463704377040a703de703b2703877035b7032f70304702d97,
        0x02ae70283702587022d70203701d8701ae70183701597012f70106700dc700b2,
        0x7008970060700367000d6ffe46ffbb6ff936ff6a6ff426ff196fef16fec96fea,
        0x16fe796fe516fe2a6fe026fddb6fdb36fd8c6fd656fd3e6fd176fcf16fcca6fc,
        0xa46fc7d6fc576fc316fc0b6fbe56fbbf6fb996fb746fb4e6fb296fb036fade6f,
        0xab96fa946fa6f6fa4a6fa266fa016f9dd6f9b86f9946f9706f94c6f9286f9046,
        0xf8e16f8bd6f8996f8766f8536f8306f80c6f7e96f7c66f7a46f7816f75e6f73c,
        0x6f7196f6f76f6d56f6b36f6916f66f6f64d6f62b6f6096f5e86f5c66f5a56f58,
        0x46f5626f5416f5206f4ff6f4de6f4be6f49d6f47d6f45c6f43c6f41b6f3fb6f3,
        0xdb6f3bb6f39b6f37b6f35c6f33c6f31c6f2fd6f2dd6f2be6f29f6f2806f2616f,
        0x2426f2236f2046f1e56f1c76f1a86f18a6f16b6f14d6f12f6f1116f0f26f0d56,
        0xf0b76f0996f07b6f05d6f0406f0226f0056efe86efca6efad6ef906ef736ef56,
        0x6ef396ef1d6ef006eee36eec76eeaa6ee8e6ee726ee566ee396ee1d6ee016ede,
        0x56edca6edae6ed926ed776ed5b6ed406ed246ed096ecee6ecd36ecb76ec9c6ec,
        0x826ec676ec4c6ec316ec176ebfc6ebe16ebc76ebad6eb926eb786eb5e6eb446e,
        0xb2a6eb106eaf66eadc6eac36eaa96ea906ea766ea5d6ea436ea2a6ea116e9f86,
        0xe9df6e9c66e9ad6e9946e97b6e9626e94a6e9316e9186e9006e8e86e8cf6e8b7,
        0x6e89f6e8876e86f6e8576e83f6e8276e80f6e7f76e7e06e7c86e7b06e7996e78,
        0x26e76a6e7536e73c6e7256e70e6e6f76e6e06e6c96e6b26e69b6e6846e66e6e6,
        0x576e6416e62a6e6146e5fe6e5e76e5d16e5bb6e5a56e58f6e5796e5636e54d6e,
        0x5386e5226e50c6e4f76e4e16e4cc6e4b66e4a16e48c6e4776e4616e44c6e4376,
        0xe4226e40e6e3f96e3e46e3cf6e3bb6e3a66e3916e37d6e3686e3546e3406e32c,
        0x6e3176e3036e2ef6e2db6e2c76e2b36e2a06e28c6e2786e2646e2516e23d6e22,
        0xa6e2166e2036e1f06e1dc6e1c96e1b66e1a36e1906e17d6e16a6e1576e1446e1,
        0x326e11f6e10c6e0fa6e0e76e0d56e0c26e0b06e09e6e08c6e0796e0676e0556e,
        0x0436e0316e01f6e00d6dffc6dfea6dfd86dfc76dfb56dfa46df926df816df6f6,
        0xdf5e6df4d6df3c6df2a6df196df086def76dee66ded66dec56deb46dea36de93,
        0x6de826de726de616de516de406de306de206de0f6ddff6ddef6dddf6ddcf6ddb,
        0xf6ddaf6dd9f6dd906dd806dd706dd616dd516dd416dd326dd236dd136dd046dc,
        0xf56dce56dcd66dcc76dcb86dca96dc9a6dc8b6dc7c6dc6d6dc5f6dc506dc416d,
        0xc336dc246dc166dc076dbf96dbeb6dbdc6dbce6dbc06dbb26dba46db966db886,
        0xdb7a6db6c6db5e6db506db436db356db276db1a6db0c6daff6daf16dae46dad7,
        0x6dac96dabc6daaf6daa26da956da886da7b6da6e6da616da546da476da3b6da2,
        0xe6da216da156da086d9fc6d9ef6d9e36d9d76d9cb6d9be6d9b26d9a66d99a6d9,
        0x8e6d9826d9766d96a6d95e6d9536d9476d93b6d9306d9246d9196d90d6d9026d,
        0x8f66d8eb6d8e06d8d56d8c96d8be6d8b36d8a86d89d6d8926d8886d87d6d8726,
        0xd8676d85d6d8526d8476d83d6d8326d8286d81e6d8136d8096d7ff6d7f56d7ea,
        0x6d7e06d7d66d7cc6d7c36d7b96d7af6d7a56d79b6d7926d7886d77e6d7756d76,
        0xb6d7626d7596d74f6d7466d73d6d7346d72a6d7216d7186d70f6d7066d6fe6d6,
        0xf56d6ec6d6e36d6da6d6d26d6c96d6c16d6b86d6b06d6a76d69f6d6976d68f6d,
        0x6866d67e6d6766d66e6d6666d65e6d6566d64e6d6476d63f6d6376d6306d6286,
        0xd6206d6196d6116d60a6d6036d5fb6d5f46d5ed6d5e66d5df6d5d86d5d16d5ca,
        0x6d5c36d5bc6d5b56d5af6d5a86d5a16d59b6d5946d58e6d5876d5816d57a6d57,
        0x46d56e6d5686d5626d55c6d5566d5506d54a6d5446d53e6d5386d5326d52d6d5,
        0x276d5226d51c6d5176d5116d50c6d5066d5016d4fc6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d46d4cf6d4cb6d4c66d4c16d4bd6d4b86d4b46d4b06d4ab6,
        0xd4a76d4a36d49f6d49a6d4966d4926d48e6d48a6d4876d4836d47f6d47b6d478,
        0x6d4746d4716d46d6d46a6d4666d4636d4606d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4456d4426d43f6d43d6d43a6d4376d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffe78ff478fe278fc678fa178f7378f3d78efd78eb678e6678e0f78daf78d4,
        0x978cdc78c6778bec78b6b78ae578a59789c77893178897787f878755786ae786,
        0x0578558784a8783f6783417828a781d2781187805c77f9f77ee177e2277d6277,
        0xca277be177b2077a5f7799d778dc7781a7775977698775d87751777458773987,
        0x72da7721c7715f770a376fe776f2c76e7276db976d0176c4a76b9476adf76a2b,
        0x76978768c67681576765766b6766097655c764b0764067635d762b47620d7616,
        0x7760c27601e75f7b75eda75e3975d9a75cfb75c5e75bc175b2675a8c759f3759,
        0x5a758c37582d757987570475671755df7554d754bd7542e753a0753127528675,
        0x1fb75170750e77505e74fd674f4f74ec974e4474dc074d3c74cba74c3874bb77,
        0x4b3774ab874a39749bb7493f748c274847747cd74753746da74661745ea74573,
        0x744fd74488744137439f7432c742b974247741d674165740f5740867401773fa,
        0x973f3c73ecf73e6373df873d8d73d2373cb973c5073be773b7f73b1873ab173a,
        0x4b739e5739807391c738b873854737f17378f7372d736cc7366b7360b735ab73,
        0x54c734ed7348e73431733d3733767331a732be7326373208731ad73153730f97,
        0x30a07304772fef72f9772f4072ee972e9272e3c72de672d9172d3c72ce772c93,
        0x72c3f72bec72b9972b4672af472aa272a5172a00729af7295f7290f728bf7287,
        0x072821727d37278572737726ea7269c7265072603725b77256b72520724d5724,
        0x8a72440723f6723ac7236272319722d07228872240721f8721b0721697212272,
        0x0db720947204e7200871fc371f7e71f3971ef471eaf71e6b71e2771de471da07,
        0x1d5d71d1b71cd871c9671c5471c1271bd171b8f71b4e71b0e71acd71a8d71a4d,
        0x71a0d719ce7198f7195071911718d2718947185671818717db7179d717607172,
        0x3716e7716aa7166e71632715f6715bb71580715457150a714cf714957145a714,
        0x20713e7713ad713747133a71301712c9712907125871220711e8711b07117871,
        0x1417110a710d37109c710657102f70ff970fc370f8d70f5770f2270eec70eb77,
        0x0e8270e4d70e1970de470db070d7c70d4870d1570ce170cae70c7b70c4870c15,
        0x70be270bb070b7d70b4b70b1970ae770ab670a8470a5370a22709f1709c07098,
        0xf7095f7092e708fe708ce7089e7086e7083f7080f707e0707b17078270753707,
        0x24706f6706c7706997066b7063d7060f705e1705b470587705597052c704ff70,
        0x4d2704a6704797044d70421703f4703c87039d70371703457031a702ee702c37,
        0x02987026d7024270218701ed701c3701997016e701447011b700f1700c77009e,
        0x700747004b700226fff96ffd06ffa76ff7e6ff566ff2d6ff056fedd6feb56fe8,
        0xd6fe656fe3d6fe166fdee6fdc76fda06fd796fd526fd2b6fd046fcdd6fcb76fc,
        0x906fc6a6fc446fc1e6fbf86fbd26fbac6fb866fb616fb3b6fb166faf16facc6f,
        0xaa76fa826fa5d6fa386fa146f9ef6f9cb6f9a66f9826f95e6f93a6f9166f8f26,
        0xf8cf6f8ab6f8886f8646f8416f81e6f7fb6f7d86f7b56f7926f7706f74d6f72b,
        0x6f7086f6e66f6c46f6a26f6806f65e6f63c6f61a6f5f96f5d76f5b66f5946f57,
        0x36f5526f5316f5106f4ef6f4ce6f4ad6f48d6f46c6f44c6f42c6f40b6f3eb6f3,
        0xcb6f3ab6f38b6f36b6f34c6f32c6f30d6f2ed6f2ce6f2ae6f28f6f2706f2516f,
        0x2326f2136f1f56f1d66f1b76f1996f17a6f15c6f13e6f1206f1026f0e36f0c66,
        0xf0a86f08a6f06c6f04f6f0316f0146eff66efd96efbc6ef9f6ef826ef656ef48,
        0x6ef2b6ef0e6eef26eed56eeb96ee9c6ee806ee646ee476ee2b6ee0f6edf36edd,
        0x86edbc6eda06ed846ed696ed4d6ed326ed176ecfb6ece06ecc56ecaa6ec8f6ec,
        0x746ec596ec3e6ec246ec096ebef6ebd46ebba6eba06eb856eb6b6eb516eb376e,
        0xb1d6eb036eae96ead06eab66ea9c6ea836ea696ea506ea376ea1d6ea046e9eb6,
        0xe9d26e9b96e9a06e9876e96f6e9566e93d6e9256e90c6e8f46e8db6e8c36e8ab,
        0x6e8936e87b6e8636e84b6e8336e81b6e8036e7eb6e7d46e7bc6e7a56e78d6e77,
        0x66e75f6e7476e7306e7196e7026e6eb6e6d46e6bd6e6a66e6906e6796e6636e6,
        0x4c6e6366e61f6e6096e5f26e5dc6e5c66e5b06e59a6e5846e56e6e5586e5426e,
        0x52d6e5176e5016e4ec6e4d66e4c16e4ac6e4966e4816e46c6e4576e4426e42d6,
        0xe4186e4036e3ee6e3da6e3c56e3b06e39c6e3876e3736e35e6e34a6e3366e321,
        0x6e30d6e2f96e2e56e2d16e2bd6e2a96e2966e2826e26e6e25b6e2476e2336e22,
        0x06e20d6e1f96e1e66e1d36e1c06e1ad6e1996e1866e1746e1616e14e6e13b6e1,
        0x286e1166e1036e0f16e0de6e0cc6e0b96e0a76e0956e0826e0706e05e6e04c6e,
        0x03a6e0286e0166e0056dff36dfe16dfcf6dfbe6dfac6df9b6df896df786df676,
        0xdf556df446df336df226df116df006deef6dede6decd6debc6deac6de9b6de8a,
        0x6de7a6de696de596de486de386de286de186de076ddf76dde76ddd76ddc76ddb,
        0x76dda76dd986dd886dd786dd686dd596dd496dd3a6dd2a6dd1b6dd0b6dcfc6dc,
        0xed6dcde6dccf6dcc06dcb06dca26dc936dc846dc756dc666dc576dc496dc3a6d,
        0xc2c6dc1d6dc0f6dc006dbf26dbe36dbd56dbc76dbb96dbab6db9d6db8f6db816,
        0xdb736db656db576db496db3c6db2e6db206db136db056daf86daeb6dadd6dad0,
        0x6dac36dab56daa86da9b6da8e6da816da746da676da5b6da4e6da416da346da2,
        0x86da1b6da0f6da026d9f66d9e96d9dd6d9d16d9c46d9b86d9ac6d9a06d9946d9,
        0x886d97c6d9706d9646d9596d94d6d9416d9366d92a6d91e6d9136d9076d8fc6d,
        0x8f16d8e56d8da6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776d86d6,
        0xd8626d8576d84d6d8426d8386d82d6d8236d8186d80e6d8046d7fa6d7f06d7e5,
        0x6d7db6d7d16d7c76d7be6d7b46d7aa6d7a06d7966d78d6d7836d77a6d7706d76,
        0x76d75d6d7546d74b6d7416d7386d72f6d7266d71d6d7146d70b6d7026d6f96d6,
        0xf06d6e86d6df6d6d66d6ce6d6c56d6bc6d6b46d6ac6d6a36d69b6d6936d68a6d,
        0x6826d67a6d6726d66a6d6626d65a6d6526d64b6d6436d63b6d6336d62c6d6246,
        0xd61d6d6156d60e6d6066d5ff6d5f86d5f16d5e96d5e26d5db6d5d46d5cd6d5c6,
        0x6d5c06d5b96d5b26d5ab6d5a56d59e6d5976d5916d58a6d5846d57e6d5776d57,
        0x16d56b6d5656d55f6d5596d5536d54d6d5476d5416d53b6d5356d5306d52a6d5,
        0x246d51f6d5196d5146d50e6d5096d5046d4ff6d4f96d4f46d4ef6d4ea6d4e56d,
        0x4e06d4db6d4d66d4d26d4cd6d4c86d4c46d4bf6d4bb6d4b66d4b26d4ad6d4a96,
        0xd4a56d4a16d49c6d4986d4946d4906d48c6d4896d4856d4816d47d6d4796d476,
        0x6d4726d46f6d46b6d4686d4656d4616d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 196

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
        checkHeight grid (reachTick 149 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 196 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 196 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 196 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 196 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 196 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P196
