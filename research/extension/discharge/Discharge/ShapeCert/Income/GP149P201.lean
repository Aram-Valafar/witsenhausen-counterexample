import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f77a3dd7a3b27a3767a3297a2ce7a2627a1e87a1607a0ca7a02879f7,
        0xb79ec379e0079d3479c6079b8479aa2799b9798cb797d8796e1795e7794e8793,
        0xe8792e6791e2790dd78fd678ecf78dc978cc278bbb78ab6789b0788ab787a878,
        0x6a5785a5784a5783a7782ab781b0780b777fc077ecb77dd877ce777bf877b0a7,
        0x7a1f779357784e7776977686775a5774c6773e97730e772357715e7708976fb6,
        0x76ee476e1576d4876c7d76bb376aeb76a26769617689f767df7672076663765a,
        0x8764ee7643676380762cb7621876166760b67600875f5b75eaf75e0575d5d75c,
        0xb575c1075b6b75ac875a2775986758e775849757ad7571275678755df7554875,
        0x4b17541c75388752f575263751d375143750b57502874f9b74f1074e8674dfc7,
        0x4d7474ced74c6774be174b5d74ada74a57749d574955748d574856747d87475b,
        0x746de74663745e87456e744f57447d744057438f74319742a47422f741bb7414,
        0x9740d67406573ff473f8473f1473ea673e3873dca73d5d73cf173c8673c1b73b,
        0xb173b4773adf73a7673a0f739a773941738db7387673811737ad73749736e673,
        0x68473622735c07355f734ff7349f73440733e17338373325732c77326b7320e7,
        0x31b273157730fc730a27304872fee72f9572f3d72ee572e8d72e3672ddf72d89,
        0x72d3372cdd72c8872c3372bdf72b8b72b3872ae572a9272a40729ee7299c7294,
        0xb728fb728aa7285a7280b727bc7276d7271e726d07268272635725e87259b725,
        0x4f72503724b77246c72421723d67238c72342722f8722af722667221d721d572,
        0x18d72145720fd720b67206f7202971fe271f9c71f5771f1171ecc71e8771e437,
        0x1dff71dbb71d7771d3471cf071cae71c6b71c2971be771ba571b6371b2271ae1,
        0x71aa071a6071a20719e0719a07196071921718e2718a37186571827717e9717a,
        0xb7176d71730716f3716b67167a7163d71601715c5715897154e71513714d8714,
        0x9d7146271428713ee713b47137a7134071307712ce712957125c71224711eb71,
        0x1b37117b711447110c710d57109e710677103070ffa70fc370f8d70f5770f227,
        0x0eec70eb770e8170e4c70e1870de370dae70d7a70d4670d1270cde70cab70c77,
        0x70c4470c1170bde70bab70b7970b4670b1470ae270ab070a7f70a4d70a1c709e,
        0xb709b9709897095870927708f7708c770897708677083770807707d8707a8707,
        0x797074a7071b706ed706be70690706617063370605705d7705aa7057c7054f70,
        0x522704f4704c77049b7046e7044170415703e9703bd7039170365703397030d7,
        0x02e2702b77028c70261702367020b701e0701b67018b70161701377010d700e3,
        0x700b970090700667003d700136ffea6ffc16ff986ff706ff476ff1f6fef66fec,
        0xe6fea66fe7e6fe566fe2e6fe066fddf6fdb76fd906fd696fd426fd1b6fcf46fc,
        0xcd6fca76fc806fc5a6fc336fc0d6fbe76fbc16fb9b6fb756fb506fb2a6fb056f,
        0xae06faba6fa956fa706fa4b6fa276fa026f9dd6f9b96f9956f9706f94c6f9286,
        0xf9046f8e16f8bd6f8996f8766f8526f82f6f80c6f7e96f7c66f7a36f7806f75d,
        0x6f73a6f7186f6f66f6d36f6b16f68f6f66d6f64b6f6296f6076f5e66f5c46f5a,
        0x36f5816f5606f53f6f51e6f4fd6f4dc6f4bb6f49a6f4796f4596f4386f4186f3,
        0xf86f3d86f3b86f3986f3786f3586f3386f3186f2f96f2d96f2ba6f29b6f27b6f,
        0x25c6f23d6f21e6f1ff6f1e16f1c26f1a36f1856f1666f1486f12a6f10c6f0ed6,
        0xf0cf6f0b16f0946f0766f0586f03b6f01d6f0006efe26efc56efa86ef8b6ef6d,
        0x6ef516ef346ef176eefa6eedd6eec16eea46ee886ee6c6ee4f6ee336ee176edf,
        0xb6eddf6edc36eda76ed8c6ed706ed546ed396ed1d6ed026ece76eccc6ecb16ec,
        0x956ec7b6ec606ec456ec2a6ec0f6ebf56ebda6ebc06eba56eb8b6eb716eb576e,
        0xb3d6eb236eb096eaef6ead56eabb6eaa16ea886ea6e6ea556ea3b6ea226ea096,
        0xe9f06e9d76e9be6e9a56e98c6e9736e95a6e9416e9296e9106e8f86e8df6e8c7,
        0x6e8af6e8966e87e6e8666e84e6e8366e81e6e8076e7ef6e7d76e7bf6e7a86e79,
        0x06e7796e7626e74a6e7336e71c6e7056e6ee6e6d76e6c06e6a96e6926e67c6e6,
        0x656e64e6e6386e6216e60b6e5f56e5de6e5c86e5b26e59c6e5866e5706e55a6e,
        0x5446e52f6e5196e5036e4ee6e4d86e4c36e4ad6e4986e4836e46d6e4586e4436,
        0xe42e6e4196e4046e3ef6e3db6e3c66e3b16e39d6e3886e3746e35f6e34b6e337,
        0x6e3226e30e6e2fa6e2e66e2d26e2be6e2aa6e2966e2826e26f6e25b6e2476e23,
        0x46e2206e20d6e1fa6e1e66e1d36e1c06e1ad6e19a6e1876e1746e1616e14e6e1,
        0x3b6e1286e1166e1036e0f06e0de6e0cb6e0b96e0a76e0946e0826e0706e05e6e,
        0x04c6e03a6e0286e0166e0046dff26dfe06dfcf6dfbd6dfac6df9a6df896df776,
        0xdf666df556df436df326df216df106deff6deee6dedd6decc6debb6deab6de9a,
        0x6de896de796de686de586de476de376de276de166de066ddf66dde66ddd66ddc,
        0x66ddb66dda66dd966dd866dd776dd676dd576dd486dd386dd296dd196dd0a6dc,
        0xfb6dceb6dcdc6dccd6dcbe6dcaf6dca06dc916dc826dc736dc646dc566dc476d,
        0xc386dc2a6dc1b6dc0d6dbfe6dbf06dbe16dbd36dbc56dbb76dba96db9b6db8d6,
        0xdb7f6db716db636db556db476db3a6db2c6db1e6db116db036daf66dae86dadb,
        0x6dace6dac06dab36daa66da996da8c6da7f6da726da656da586da4b6da3f6da3,
        0x26da256da196da0c6da006d9f36d9e76d9db6d9ce6d9c26d9b66d9aa6d99e6d9,
        0x926d9866d97a6d96e6d9626d9566d94a6d93f6d9336d9276d91c6d9106d9056d,
        0x8fa6d8ee6d8e36d8d86d8cc6d8c16d8b66d8ab6d8a06d8956d88a6d8806d8756,
        0xd86a6d85f6d8556d84a6d8406d8356d82b6d8206d8166d80c6d8016d7f76d7ed,
        0x6d7e36d7d96d7cf6d7c56d7bb6d7b16d7a76d79e6d7946d78a6d7816d7776d76,
        0xe6d7646d75b6d7516d7486d73f6d7366d72c6d7236d71a6d7116d7086d6ff6d6,
        0xf76d6ee6d6e56d6dc6d6d46d6cb6d6c26d6ba6d6b16d6a96d6a16d6986d6906d,
        0x6886d6806d6786d6706d6686d6606d6586d6506d6486d6406d6396d6316d6296,
        0xd6226d61a6d6136d60b6d6046d5fd6d5f56d5ee6d5e76d5e06d5d96d5d26d5cb,
        0x6d5c46d5bd6d5b66d5b06d5a96d5a26d59c6d5956d58f6d5886d5826d57b6d57,
        0x56d56f6d5696d5626d55c6d5566d5506d54a6d5446d53f6d5396d5336d52d6d5,
        0x286d5226d51d6d5176d5126d50c6d5076d5026d4fd6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d56d4d06d4cb6d4c66d4c26d4bd6d4b96d4b46d4b06d4ac6,
        0xd4a76d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4666d4636d4606d45d6d4596d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fc7a3ea7a3c87a3947a3507a2fb7a2987a2257a1a47a1157a07979fd179f1,
        0xe79e6179d9979cc979bf179b1279a2d79941798507975c796637956779467793,
        0x66792637915e7905978f5278e4b78d4478c3e78b3778a327892c788297872678,
        0x6247852478425783287822d781337803b77f4577e5177d5f77c6e77b8077a937,
        0x79a9778c1777db776f77761577535774567737a772a1771c9770f37701f76f4c,
        0x76e7c76dae76ce276c1776b4f76a88769c3769007683e7677f766c1766057654,
        0xa76492763da7632576271761bf7610e7605f75fb175f0575e5a75db075d0975c,
        0x6275bbd75b1975a77759d67593675898757fb7575f756c57562b75593754fc75,
        0x466753d27533e752ac7521b7518b750fc7506e74fe174f5574ecb74e4174db87,
        0x4d3074caa74c2474b9f74b1b74a9874a1674995749157489574817747997471c,
        0x746a074625745ab74532744b974441743ca74354742de74269741f5741827410,
        0xf7409d7402c73fbc73f4c73edd73e6e73e0173d9473d2773cbc73c5073be673b,
        0x7c73b1373aaa73a42739db739747390e738a873843737df7377b73717736b573,
        0x652735f1735907352f734cf7346f73410733b273354732f6732997323c731e07,
        0x31857312a730cf730757301b72fc272f6972f1172eb972e6172e0a72db472d5d,
        0x72d0872cb272c5e72c0972bb572b6172b0e72abb72a6972a17729c5729747292,
        0x3728d27288272833727e37279472746726f7726a97265c7260f725c272575725,
        0x29724dd7249272446723fc723b1723677231d722d47228a72241721f9721b172,
        0x16972121720da720937204c7200671fbf71f7a71f3471eef71eaa71e6571e217,
        0x1ddd71d9971d5571d1271ccf71c8c71c4a71c0871bc671b8471b4371b0271ac1,
        0x71a8071a4071a00719c0719807194171902718c3718847184671808717ca7178,
        0xc7174f71711716d5716987165b7161f715e3715a77156c71530714f5714ba714,
        0x7f714457140b713d1713977135d71324712ea712b1712797124071208711cf71,
        0x1977116071128710f1710b9710827104c7101570fdf70fa870f7270f3c70f077,
        0x0ed170e9c70e6770e3270dfd70dc970d9470d6070d2c70cf870cc470c9170c5e,
        0x70c2b70bf870bc570b9270b6070b2d70afb70ac970a9770a6670a3470a03709d,
        0x2709a170970709407090f708df708af7087f7084f7081f707ef707c070791707,
        0x627073370704706d5706a7706787064a7061c705ee705c170593705657053870,
        0x50b704de704b170484704587042b703ff703d3703a77037b7034f70323702f87,
        0x02cc702a1702767024b70220701f5701cb701a0701767014c70122700f8700ce,
        0x700a47007b70051700286ffff6ffd66ffad6ff846ff5b6ff336ff0a6fee26feb,
        0xa6fe926fe6a6fe426fe1a6fdf36fdcb6fda46fd7c6fd556fd2e6fd076fce06fc,
        0xba6fc936fc6d6fc466fc206fbfa6fbd46fbae6fb886fb636fb3d6fb186faf26f,
        0xacd6faa86fa836fa5e6fa396fa146f9f06f9cb6f9a76f9836f95e6f93a6f9166,
        0xf8f26f8cf6f8ab6f8876f8646f8416f81d6f7fa6f7d76f7b46f7916f76e6f74c,
        0x6f7296f7076f6e46f6c26f6a06f67e6f65c6f63a6f6186f5f66f5d56f5b36f59,
        0x26f5716f54f6f52e6f50d6f4ec6f4cb6f4aa6f48a6f4696f4496f4286f4086f3,
        0xe86f3c86f3a86f3886f3686f3486f3286f3096f2e96f2ca6f2aa6f28b6f26c6f,
        0x24d6f22e6f20f6f1f06f1d16f1b36f1946f1766f1576f1396f11b6f0fd6f0de6,
        0xf0c06f0a36f0856f0676f0496f02c6f00e6eff16efd46efb66ef996ef7c6ef5f,
        0x6ef426ef256ef086eeec6eecf6eeb36ee966ee7a6ee5d6ee416ee256ee096ede,
        0xd6edd16edb56ed996ed7e6ed626ed476ed2b6ed106ecf46ecd96ecbe6eca36ec,
        0x886ec6d6ec526ec376ec1d6ec026ebe76ebcd6ebb36eb986eb7e6eb646eb4a6e,
        0xb306eb166eafc6eae26eac86eaae6ea956ea7b6ea626ea486ea2f6ea166e9fc6,
        0xe9e36e9ca6e9b16e9986e97f6e9676e94e6e9356e91d6e9046e8ec6e8d36e8bb,
        0x6e8a36e88a6e8726e85a6e8426e82a6e8126e7fb6e7e36e7cb6e7b46e79c6e78,
        0x56e76d6e7566e73f6e7286e7106e6f96e6e26e6cb6e6b56e69e6e6876e6706e6,
        0x5a6e6436e62d6e6166e6006e5ea6e5d36e5bd6e5a76e5916e57b6e5656e54f6e,
        0x5396e5246e50e6e4f86e4e36e4cd6e4b86e4a36e48d6e4786e4636e44e6e4396,
        0xe4246e40f6e3fa6e3e56e3d06e3bc6e3a76e3926e37e6e3696e3556e3416e32c,
        0x6e3186e3046e2f06e2dc6e2c86e2b46e2a06e28c6e2796e2656e2516e23e6e22,
        0xa6e2176e2036e1f06e1dd6e1c96e1b66e1a36e1906e17d6e16a6e1576e1446e1,
        0x326e11f6e10c6e0fa6e0e76e0d56e0c26e0b06e09d6e08b6e0796e0676e0556e,
        0x0436e0316e01f6e00d6dffb6dfe96dfd86dfc66dfb46dfa36df916df806df6f6,
        0xdf5d6df4c6df3b6df2a6df186df076def66dee56ded56dec46deb36dea26de92,
        0x6de816de706de606de4f6de3f6de2f6de1e6de0e6ddfe6ddee6ddde6ddce6ddb,
        0xe6ddae6dd9e6dd8e6dd7e6dd6f6dd5f6dd4f6dd406dd306dd216dd126dd026dc,
        0xf36dce46dcd46dcc56dcb66dca76dc986dc896dc7a6dc6c6dc5d6dc4e6dc406d,
        0xc316dc226dc146dc056dbf76dbe96dbda6dbcc6dbbe6dbb06dba26db946db866,
        0xdb786db6a6db5c6db4e6db406db336db256db186db0a6dafc6daef6dae26dad4,
        0x6dac76daba6daad6daa06da926da856da786da6c6da5f6da526da456da386da2,
        0xc6da1f6da136da066d9fa6d9ed6d9e16d9d46d9c86d9bc6d9b06d9a46d9986d9,
        0x8c6d9806d9746d9686d95c6d9506d9456d9396d92d6d9226d9166d90b6d8ff6d,
        0x8f46d8e96d8dd6d8d26d8c76d8bc6d8b16d8a66d89b6d8906d8856d87a6d86f6,
        0xd8656d85a6d84f6d8456d83a6d8306d8256d81b6d8116d8066d7fc6d7f26d7e8,
        0x6d7de6d7d46d7ca6d7c06d7b66d7ac6d7a26d7996d78f6d7856d77c6d7726d76,
        0x96d75f6d7566d74d6d7436d73a6d7316d7286d71f6d7166d70d6d7046d6fb6d6,
        0xf26d6e96d6e16d6d86d6cf6d6c76d6be6d6b66d6ad6d6a56d69d6d6946d68c6d,
        0x6846d67c6d6746d66c6d6646d65c6d6546d64c6d6446d63c6d6356d62d6d6266,
        0xd61e6d6166d60f6d6086d6006d5f96d5f26d5eb6d5e36d5dc6d5d56d5ce6d5c7,
        0x6d5c16d5ba6d5b36d5ac6d5a66d59f6d5986d5926d58b6d5856d57f6d5786d57,
        0x26d56c6d5666d55f6d5596d5536d54d6d5476d5426d53c6d5366d5306d52b6d5,
        0x256d51f6d51a6d5146d50f6d50a6d5046d4ff6d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4cd6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4a96,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47d6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 201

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
        checkHeight grid (reachTick 149 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 201 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 201 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 201 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 201 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 201 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P201
