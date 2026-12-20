import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7e47c7927c70b7c6517c5697c45a7c3207c1ca7c0567beca7bd2a7bb7,
        0xd7b9c37b7ff7b6357b4687b2997b0cb7aefe7ad327ab6b7a9a97a7eb7a6317a4,
        0x7e7a2d27a12b79f8b79df179c5d79ad17994b797cb79652794de793717920a79,
        0x0a978f4e78df878ca878b5e78a19788d97879e78667785367840a782e2781be7,
        0x809f77f8477e6d77d5a77c4c77b4077a397793577835777397763f7754977457,
        0x773677727a77191770aa76fc676ee576e0776d2b76c5276b7c76aa8769d67690,
        0x77683a7676f766a7765e17651d7645b7639b762dd7622176167760af75ff975f,
        0x4575e9275de175d3275c8575bd975b2f75a86759df7593a75896757f47575375,
        0x6b37561575578754dd75443753aa753137527d751e875154750c27503174fa17,
        0x4f1274e8474df874d6c74ce274c5874bd074b4974ac374a3d749b974936748b4,
        0x74832747b274733746b474636745ba7453e744c374449743cf74357742df7426,
        0x9741f27417d74109740957402273fb073f3f73ece73e5e73def73d8073d1273c,
        0xa573c3973bcd73b6273af773a8d73a24739bb73953738ec738857381f737ba73,
        0x755736f07368d7362a735c77356573503734a273442733e27338373324732c67,
        0x32687320b731ae73151730f67309a7304072fe572f8b72f3272ed972e8172e29,
        0x72dd172d7a72d2372ccd72c7772c2272bcd72b7972b2572ad172a7e72a2b729d,
        0x87298672935728e37289372842727f2727a27275372704726b67266772619725,
        0xcc7257f72532724e67249a7244e72402723b77236d72322722d87228f7224572,
        0x1fc721b37216b72123720db720947204c7200571fbf71f7971f3371eed71ea87,
        0x1e6371e1e71dd971d9571d5171d0d71cca71c8771c4471c0271bbf71b7d71b3c,
        0x71afa71ab971a7871a37719f7719b77197771937718f8718b97187a7183b717f,
        0xd717bf717817174371706716c87168b7164f71612715d67159a7155e71522714,
        0xe7714ac7147171436713fc713c1713877134e71314712db712a1712687123071,
        0x1f7711bf711867114e71117710df710a8710717103a7100370fcc70f9670f607,
        0x0f2a70ef470ebe70e8970e5470e1e70dea70db570d8070d4c70d1870ce470cb0,
        0x70c7d70c4970c1670be370bb070b7d70b4a70b1870ae670ab470a8270a5070a1,
        0xf709ed709bc7098b7095a70929708f9708c870898708687083870808707d9707,
        0xa97077a7074b7071c706ed706be7068f706617063370605705d7705a97057b70,
        0x54e70520704f3704c6704997046c7043f70413703e7703ba7038e70362703367,
        0x030b702df702b4702887025d7023270207701dd701b2701877015d7013370109,
        0x700df700b57008b70062700387000f6ffe56ffbc6ff936ff6b6ff426ff196fef,
        0x16fec86fea06fe786fe506fe286fe006fdd96fdb16fd8a6fd636fd3b6fd146fc,
        0xed6fcc76fca06fc796fc536fc2c6fc066fbe06fbba6fb946fb6e6fb496fb236f,
        0xafd6fad86fab36fa8e6fa696fa446fa1f6f9fa6f9d66f9b16f98d6f9686f9446,
        0xf9206f8fc6f8d86f8b46f8916f86d6f84a6f8266f8036f7e06f7bd6f79a6f777,
        0x6f7546f7316f70f6f6ec6f6ca6f6a86f6866f6646f6426f6206f5fe6f5dc6f5b,
        0xb6f5996f5786f5566f5356f5146f4f36f4d26f4b16f4906f4706f44f6f42f6f4,
        0x0e6f3ee6f3ce6f3ad6f38d6f36d6f34e6f32e6f30e6f2ef6f2cf6f2b06f2906f,
        0x2716f2526f2336f2146f1f56f1d66f1b76f1996f17a6f15c6f13d6f11f6f1016,
        0xf0e36f0c56f0a76f0896f06b6f04d6f0306f0126eff56efd76efba6ef9d6ef7f,
        0x6ef626ef456ef286ef0c6eeef6eed26eeb66ee996ee7d6ee606ee446ee286ee0,
        0xc6edf06edd46edb86ed9c6ed806ed646ed496ed2d6ed126ecf76ecdb6ecc06ec,
        0xa56ec8a6ec6f6ec546ec396ec1e6ec046ebe96ebcf6ebb46eb9a6eb7f6eb656e,
        0xb4b6eb316eb176eafd6eae36eac96eaaf6ea966ea7c6ea636ea496ea306ea166,
        0xe9fd6e9e46e9cb6e9b26e9996e9806e9676e94e6e9366e91d6e9046e8ec6e8d3,
        0x6e8bb6e8a36e88b6e8726e85a6e8426e82a6e8126e7fb6e7e36e7cb6e7b46e79,
        0xc6e7846e76d6e7566e73e6e7276e7106e6f96e6e26e6cb6e6b46e69d6e6866e6,
        0x706e6596e6426e62c6e6156e5ff6e5e96e5d26e5bc6e5a66e5906e57a6e5646e,
        0x54e6e5386e5236e50d6e4f76e4e26e4cc6e4b76e4a16e48c6e4776e4626e44c6,
        0xe4376e4226e40d6e3f86e3e46e3cf6e3ba6e3a56e3916e37c6e3686e3536e33f,
        0x6e32b6e3166e3026e2ee6e2da6e2c66e2b26e29e6e28a6e2776e2636e24f6e23,
        0xc6e2286e2156e2016e1ee6e1db6e1c76e1b46e1a16e18e6e17b6e1686e1556e1,
        0x426e12f6e11d6e10a6e0f76e0e56e0d26e0c06e0ad6e09b6e0896e0776e0646e,
        0x0526e0406e02e6e01c6e00a6dff96dfe76dfd56dfc36dfb26dfa06df8f6df7d6,
        0xdf6c6df5b6df496df386df276df166df056def46dee36ded26dec16deb06de9f,
        0x6de8f6de7e6de6e6de5d6de4d6de3c6de2c6de1c6de0b6ddfb6ddeb6dddb6ddc,
        0xb6ddbb6ddab6dd9b6dd8b6dd7b6dd6c6dd5c6dd4c6dd3d6dd2d6dd1e6dd0f6dc,
        0xff6dcf06dce16dcd16dcc26dcb36dca46dc956dc866dc776dc696dc5a6dc4b6d,
        0xc3c6dc2e6dc1f6dc116dc026dbf46dbe56dbd76dbc96dbbb6dbad6db9e6db906,
        0xdb826db746db676db596db4b6db3d6db306db226db146db076daf96daec6dade,
        0x6dad16dac46dab76daa96da9c6da8f6da826da756da686da5b6da4f6da426da3,
        0x56da286da1c6da0f6da036d9f66d9ea6d9dd6d9d16d9c56d9b96d9ac6d9a06d9,
        0x946d9886d97c6d9706d9656d9596d94d6d9416d9366d92a6d91e6d9136d9076d,
        0x8fc6d8f16d8e56d8da6d8cf6d8c46d8b96d8ae6d8a26d8986d88d6d8826d8776,
        0xd86c6d8616d8576d84c6d8426d8376d82d6d8226d8186d80e6d8036d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d79f6d7966d78c6d7826d7796d76,
        0xf6d7666d75c6d7536d74a6d7406d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e66d6de6d6d56d6cc6d6c46d6bb6d6b36d6aa6d6a26d69a6d6916d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6416d63a6d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fe6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5aa6d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5086d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cb6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46e6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7f27c7bb7c74e7c6ad7c5dc7c4e07c3bb7c2737c10e7bf8e7bdf77bc507ba9,
        0xd7b8de7b7177b54b7b37d7b1af7afe17ae147ac4b7aa877a8c77a70b7a5557a3,
        0xa57a1fc7a05879ebb79d2479b9479a0b798887970c7959679425792bc7915878,
        0xffa78ea178d4f78c0178aba789777883a78701785ce7849f783757824f7812d7,
        0x801077ef877de377cd277bc577abc779b6778b4777b6776bb775c4774cf773de,
        0x772f0772057711d7703776f5576e7576d9876cbe76be676b1176a3e7696e768a,
        0x0767d47670b766437657e764bb763fa7633c7627f761c47610b7605475f9e75e,
        0xeb75e3975d8975cdb75c2e75b8475ada75a337598c758e875845757a37570375,
        0x664755c67552a75490753f67535e752c8752327519e7510b7507974fe874f597,
        0x4ecb74e3e74db274d2774c9d74c1474b8c74b0574a80749fb74977748f574873,
        0x747f274772746f374675745f87457c74500744867440c743937431b742a47422,
        0xd741b874143740cf7405b73fe973f7773f0673e9673e2673db773d4973cdb73c,
        0x6f73c0273b9773b2c73ac273a58739f07398773920738b973852737ec7378773,
        0x722736be7365b735f87359673534734d37347273412733b273353732f5732977,
        0x3239731dc7318073123730c87306d7301272fb872f5f72f0672ead72e5572dfd,
        0x72da672d4f72cf872ca272c4d72bf872ba372b4f72afb72aa772a5472a02729a,
        0xf7295d7290c728bb7286a7281a727ca7277b7272b726dd7268e72640725f3725,
        0xa5725587250c724c07247472428723dd7239272347722fd722b37226a7222172,
        0x1d87218f72147720ff720b7720707202971fe271f9c71f5671f1071eca71e857,
        0x1e4071dfb71db771d7371d2f71cec71ca971c6671c2371be171b9e71b5d71b1b,
        0x71ada71a9971a5871a17719d7719977195771918718d8718997185a7181c717d,
        0xe717a07176271724716e7716aa7166d71630715f4715b87157c7154071505714,
        0xc97148e7145471419713df713a47136a71331712f7712be712857124c7121371,
        0x1db711a27116a71133710fb710c37108c710557101e70fe870fb170f7b70f457,
        0x0f0f70ed970ea370e6e70e3970e0470dcf70d9b70d6670d3270cfe70cca70c96,
        0x70c6370c2f70bfc70bc970b9670b6470b3170aff70acd70a9b70a6970a3770a0,
        0x6709d5709a3709727094270911708e0708b0708807085070820707f0707c1707,
        0x91707627073370704706d5706a7706787064a7061c705ee705c0705927056470,
        0x5377050a704dc704af704837045670429703fd703d0703a4703787034c703207,
        0x02f5702c97029e70273702487021d701f2701c77019d70172701487011e700f4,
        0x700ca700a0700767004d700236fffa6ffd16ffa86ff7f6ff566ff2e6ff056fed,
        0xd6feb46fe8c6fe646fe3c6fe146fded6fdc56fd9e6fd766fd4f6fd286fd016fc,
        0xda6fcb36fc8d6fc666fc406fc196fbf36fbcd6fba76fb816fb5b6fb366fb106f,
        0xaeb6fac56faa06fa7b6fa566fa316fa0d6f9e86f9c36f99f6f97a6f9566f9326,
        0xf90e6f8ea6f8c66f8a36f87f6f85b6f8386f8156f7f16f7ce6f7ab6f7886f766,
        0x6f7436f7206f6fe6f6db6f6b96f6976f6756f6526f6316f60f6f5ed6f5cb6f5a,
        0xa6f5886f5676f5466f5246f5036f4e26f4c16f4a16f4806f45f6f43f6f41e6f3,
        0xfe6f3de6f3bd6f39d6f37d6f35e6f33e6f31e6f2fe6f2df6f2bf6f2a06f2816f,
        0x2616f2426f2236f2046f1e56f1c76f1a86f1896f16b6f14c6f12e6f1106f0f26,
        0xf0d46f0b66f0986f07a6f05c6f03e6f0216f0036efe66efc86efab6ef8e6ef71,
        0x6ef546ef376ef1a6eefd6eee06eec46eea76ee8b6ee6e6ee526ee366ee1a6edf,
        0xe6ede26edc66edaa6ed8e6ed726ed576ed3b6ed206ed046ece96ecce6ecb36ec,
        0x976ec7c6ec616ec476ec2c6ec116ebf66ebdc6ebc16eba76eb8c6eb726eb586e,
        0xb3e6eb246eb0a6eaf06ead66eabc6eaa26ea896ea6f6ea566ea3c6ea236ea0a6,
        0xe9f06e9d76e9be6e9a56e98c6e9736e95b6e9426e9296e9116e8f86e8e06e8c7,
        0x6e8af6e8976e87e6e8666e84e6e8366e81e6e8066e7ef6e7d76e7bf6e7a86e79,
        0x06e7796e7616e74a6e7336e71c6e7046e6ed6e6d66e6bf6e6a96e6926e67b6e6,
        0x646e64e6e6376e6216e60a6e5f46e5de6e5c76e5b16e59b6e5856e56f6e5596e,
        0x5436e52d6e5186e5026e4ec6e4d76e4c16e4ac6e4976e4816e46c6e4576e4426,
        0xe42d6e4186e4036e3ee6e3d96e3c46e3b06e39b6e3876e3726e35e6e3496e335,
        0x6e3216e30c6e2f86e2e46e2d06e2bc6e2a86e2946e2806e26d6e2596e2456e23,
        0x26e21e6e20b6e1f86e1e46e1d16e1be6e1ab6e1976e1846e1716e15e6e14c6e1,
        0x396e1266e1136e1016e0ee6e0dc6e0c96e0b76e0a46e0926e0806e06d6e05b6e,
        0x0496e0376e0256e0136e0016dff06dfde6dfcc6dfbb6dfa96df976df866df756,
        0xdf636df526df416df2f6df1e6df0d6defc6deeb6deda6dec96deb96dea86de97,
        0x6de866de766de656de556de446de346de246de136de036ddf36dde36ddd36ddc,
        0x36ddb36dda36dd936dd836dd746dd646dd546dd456dd356dd266dd166dd076dc,
        0xf86dce86dcd96dcca6dcbb6dcac6dc9d6dc8e6dc7f6dc706dc616dc526dc446d,
        0xc356dc266dc186dc096dbfb6dbed6dbde6dbd06dbc26dbb46dba66db976db896,
        0xdb7b6db6e6db606db526db446db366db296db1b6db0e6db006daf36dae56dad8,
        0x6daca6dabd6dab06daa36da966da896da7c6da6f6da626da556da486da3b6da2,
        0xf6da226da166da096d9fc6d9f06d9e46d9d76d9cb6d9bf6d9b36d9a66d99a6d9,
        0x8e6d9826d9766d96a6d95f6d9536d9476d93b6d9306d9246d9196d90d6d9026d,
        0x8f66d8eb6d8e06d8d46d8c96d8be6d8b36d8a86d89d6d8926d8876d87c6d8726,
        0xd8676d85c6d8516d8476d83c6d8326d8276d81d6d8136d8086d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a46d79a6d7916d7876d77e6d7746d76,
        0xa6d7616d7586d74e6d7456d73c6d7336d7296d7206d7176d70e6d7056d6fc6d6,
        0xf46d6eb6d6e26d6d96d6d16d6c86d6bf6d6b76d6af6d6a66d69e6d6956d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63d6d6366d62e6d6276,
        0xd61f6d6176d6106d6096d6016d5fa6d5f36d5ec6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51a6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 210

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
        checkHeight grid (reachTick 149 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 210 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 210 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 210 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 210 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P210
