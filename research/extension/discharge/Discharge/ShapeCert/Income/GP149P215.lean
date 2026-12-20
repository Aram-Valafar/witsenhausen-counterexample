import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbca7db2c7da2a7d8d07d7297d5487d32d7d0f07ce967cc277c9ac7c72,
        0xf7c4b07c2347bfbd7bd517baed7b8977b64b7b40b7b1d87afb37ad9a7ab8c7a9,
        0x8b7a7977a5ae7a3d07a1fd7a03479e7679cc379b1879977797de7964f794c779,
        0x348791d07906078ef678d9478c3978ae4789957884c78709785cb78494783617,
        0x82337810b77fe777ec877dad77c9777b8577a777796d7786777765776677756c,
        0x774747738077290771a2770b776fd076eec76e0a76d2c76c5076b7676aa0769c,
        0xc768fa7682b7675f76694765cc765067644376381762c276204761497609075f,
        0xd875f2375e6f75dbd75d0d75c5e75bb175b0675a5d759b57590f7586a757c775,
        0x72675685755e775549754ae754137537a752e27524b751b6751227508f74ffe7,
        0x4f6d74ede74e5074dc374d3774cad74c2374b9b74b1374a8d74a0774983748ff,
        0x7487d747fc7477b746fc7467d745ff74582745067448b74411743987431f742a,
        0x874231741bb74145740d17405d73fea73f7873f0773e9673e2673db773d4873c,
        0xda73c6d73c0173b9573b2a73abf73a56739ec739847391c738b57384e737e873,
        0x7827371e736b973656735f2735907352e734cc7346c7340b733ab7334c732ed7,
        0x328f73232731d4731787311b730c0730657300a72fb072f5672efd72ea472e4b,
        0x72df472d9c72d4572cef72c9872c4372bee72b9972b4472af072a9d72a4a729f,
        0x7729a57295372901728b07285f7280f727bf7276f72720726d17268372635725,
        0xe77259a7254d72500724b4724687241c723d1723867233b722f1722a77225d72,
        0x214721cb721837213a720f2720ab720637201c71fd571f8f71f4971f0371ebd7,
        0x1e7871e3371def71daa71d6671d2271cdf71c9b71c5871c1671bd371b9171b4f,
        0x71b0e71acc71a8b71a4a71a0a719ca7198a7194a7190a718cb7188c7184d7180,
        0xf717d0717927175471717716d97169c7165f71623715e6715aa7156e71533714,
        0xf7714bc71481714467140b713d1713977135d71323712ea712b0712777123e71,
        0x206711cd711957115d71125710ed710b67107e710477101170fda70fa370f6d7,
        0x0f3770f0170ecb70e9670e6070e2b70df670dc270d8d70d5970d2470cf070cbc,
        0x70c8970c5570c2270bef70bbc70b8970b5670b2470af170abf70a8d70a5b70a2,
        0xa709f8709c770996709657093470903708d3708a3708727084270813707e3707,
        0xb3707847075570726706f7706c8706997066b7063d7060e705e0705b27058570,
        0x5577052a704fc704cf704a270475704497041c703f0703c3703977036b7033f7,
        0x0313702e8702bc70291702667023b70210701e5701ba70190701657013b70111,
        0x700e7700bd700937006970040700176ffed6ffc46ff9b6ff726ff496ff216fef,
        0x86fed06fea86fe7f6fe576fe2f6fe086fde06fdb86fd916fd6a6fd426fd1b6fc,
        0xf46fccd6fca76fc806fc5a6fc336fc0d6fbe76fbc16fb9b6fb756fb4f6fb296f,
        0xb046fadf6fab96fa946fa6f6fa4a6fa256fa006f9dc6f9b76f9936f96e6f94a6,
        0xf9266f9026f8de6f8ba6f8976f8736f84f6f82c6f8096f7e66f7c26f79f6f77c,
        0x6f75a6f7376f7146f6f26f6cf6f6ad6f68b6f6696f6476f6256f6036f5e16f5c,
        0x06f59e6f57d6f55b6f53a6f5196f4f86f4d76f4b66f4956f4746f4546f4336f4,
        0x136f3f36f3d26f3b26f3926f3726f3526f3326f3136f2f36f2d46f2b46f2956f,
        0x2756f2566f2376f2186f1f96f1da6f1bc6f19d6f17e6f1606f1416f1236f1056,
        0xf0e76f0c96f0ab6f08d6f06f6f0516f0346f0166eff86efdb6efbe6efa06ef83,
        0x6ef666ef496ef2c6ef0f6eef36eed66eeb96ee9d6ee806ee646ee486ee2b6ee0,
        0xf6edf36edd76edbb6ed9f6ed846ed686ed4c6ed316ed156ecfa6ecdf6ecc36ec,
        0xa86ec8d6ec726ec576ec3c6ec226ec076ebec6ebd26ebb76eb9d6eb826eb686e,
        0xb4e6eb346eb1a6eb006eae66eacc6eab26ea996ea7f6ea656ea4c6ea336ea196,
        0xea006e9e76e9ce6e9b56e99c6e9836e96a6e9516e9386e9206e9076e8ef6e8d6,
        0x6e8be6e8a56e88d6e8756e85d6e8456e82d6e8156e7fd6e7e56e7ce6e7b66e79,
        0xe6e7876e76f6e7586e7416e72a6e7126e6fb6e6e46e6cd6e6b66e69f6e6896e6,
        0x726e65b6e6456e62e6e6186e6016e5eb6e5d56e5be6e5a86e5926e57c6e5666e,
        0x5506e53a6e5256e50f6e4f96e4e46e4ce6e4b96e4a36e48e6e4796e4646e44e6,
        0xe4396e4246e40f6e3fa6e3e56e3d16e3bc6e3a76e3936e37e6e36a6e3556e341,
        0x6e32c6e3186e3046e2f06e2dc6e2c86e2b46e2a06e28c6e2786e2656e2516e23,
        0xd6e22a6e2166e2036e1ef6e1dc6e1c96e1b66e1a36e18f6e17c6e1696e1576e1,
        0x446e1316e11e6e10b6e0f96e0e66e0d46e0c16e0af6e09d6e08a6e0786e0666e,
        0x0546e0426e0306e01e6e00c6dffa6dfe86dfd66dfc56dfb36dfa26df906df7f6,
        0xdf6d6df5c6df4b6df396df286df176df066def56dee46ded36dec26deb16dea1,
        0x6de906de7f6de6f6de5e6de4e6de3d6de2d6de1d6de0c6ddfc6ddec6dddc6ddc,
        0xc6ddbc6ddac6dd9c6dd8c6dd7c6dd6d6dd5d6dd4d6dd3e6dd2e6dd1f6dd106dd,
        0x006dcf16dce26dcd26dcc36dcb46dca56dc966dc876dc786dc696dc5b6dc4c6d,
        0xc3d6dc2f6dc206dc126dc036dbf56dbe66dbd86dbca6dbbc6dbad6db9f6db916,
        0xdb836db756db676db5a6db4c6db3e6db306db236db156db086dafa6daed6dadf,
        0x6dad26dac56dab76daaa6da9d6da906da836da766da696da5c6da4f6da426da3,
        0x66da296da1c6da106da036d9f76d9ea6d9de6d9d26d9c56d9b96d9ad6d9a16d9,
        0x956d9896d97d6d9716d9656d9596d94e6d9426d9366d92b6d91f6d9136d9086d,
        0x8fd6d8f16d8e66d8db6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776,
        0xd86d6d8626d8576d84d6d8426d8386d82d6d8236d8186d80e6d8046d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d7a06d7966d78c6d7836d7796d77,
        0x06d7666d75d6d7536d74a6d7416d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e76d6de6d6d56d6cd6d6c46d6bc6d6b36d6ab6d6a26d69a6d6926d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6426d63a6d6326d62b6,
        0xd6236d61b6d6146d60d6d6056d5fe6d5f76d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b16d5aa6d5a36d59d6d5966d58f6d5896d5836d57c6d57,
        0x66d5706d5696d5636d55d6d5576d5516d54b6d5456d53f6d53a6d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5086d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cc6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46e6d46a6d4676d4636d4606d45d6d45a6d4576d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dbe57db7b7daaa7d97b7d7f97d6357d4367d2097cfbd7cd587cae37c8677c5e,
        0x97c36c7c0f27be817bc197b9bc7b76b7b5267b2ec7b0c17aea27ac8f7aa887a8,
        0x8e7a69f7a4bb7a2e37a11579f5279d9a79bea79a45798a879714795897940579,
        0x28a7911678fa978e4378ce578b8d78a3b788ef787a9786697852e783f9782c97,
        0x819e7807877f5677e3977d2177c0d77afd779f1778e9777e5776e5775e8774ef,
        0x773f977307772187712c7704376f5d76e7a76d9a76cbd76be276b0b76a357696,
        0x276892767c4766f97663076569764a4763e17632176263761a6760ec7603375f,
        0x7d75ec875e1575d6475cb575c0775b5c75ab175a0975962758bc758187577675,
        0x6d57563675598754fb75460753c67532e75296752007516c750d87504674fb57,
        0x4f2574e9774e0974d7d74cf274c6874bdf74b5774ad074a4a749c574941748be,
        0x7483c747bb7473b746bc7463e745c174544744c97444e743d47435b742e37426,
        0xc741f6741807410b740977402473fb173f3f73ece73e5e73dee73d7f73d1173c,
        0xa473c3773bcb73b5f73af473a8a73a21739b873950738e8738817381b737b573,
        0x750736eb7368773624735c17355f734fd7349c7343b733db7337c7331d732be7,
        0x326073203731a673149730ee730927303772fdd72f8372f2972ed072e7872e1f,
        0x72dc872d7172d1a72cc372c6e72c1872bc372b6e72b1a72ac772a7372a20729c,
        0xe7297c7292a728d97288872837727e77279772748726f9726aa7265c7260e725,
        0xc07257372526724da7248e72442723f6723ab7236072316722cc722827223972,
        0x1f0721a77215e72116720ce720877204071ff971fb271f6c71f2671ee071e9b7,
        0x1e5671e1171dcc71d8871d4471d0071cbd71c7a71c3771bf571bb271b7071b2e,
        0x71aed71aac71a6b71a2a719ea719a97196a7192a718ea718ab7186c7182e717e,
        0xf717b17177371735716f8716bb7167e7164171605715c87158c7155071515714,
        0xd97149e7146371429713ee713b47137a7134071306712cd712947125b7122271,
        0x1e9711b1711797114171109710d17109a710637102c70ff570fbf70f8870f527,
        0x0f1c70ee670eb170e7b70e4670e1170ddc70da770d7370d3e70d0a70cd670ca3,
        0x70c6f70c3b70c0870bd570ba270b6f70b3d70b0b70ad870aa670a7470a4370a1,
        0x1709e0709ae7097d7094d7091c708eb708bb7088b7085a7082b707fb707cb707,
        0x9c7076c7073d7070e706df706b1706827065470625705f7705c97059c7056e70,
        0x54070513704e6704b97048c7045f7043270406703d9703ad7038170355703297,
        0x02fe702d2702a77027b7025070225701fa701d0701a57017a7015070126700fc,
        0x700d2700a87007e700557002b700026ffd96ffb06ff876ff5e6ff356ff0d6fee,
        0x46febc6fe936fe6b6fe436fe1c6fdf46fdcc6fda56fd7d6fd566fd2f6fd086fc,
        0xe16fcba6fc936fc6d6fc466fc206fbfa6fbd46fbae6fb886fb626fb3c6fb176f,
        0xaf16facc6faa76fa816fa5c6fa386fa136f9ee6f9c96f9a56f9816f95c6f9386,
        0xf9146f8f06f8cc6f8a86f8856f8616f83e6f81a6f7f76f7d46f7b16f78e6f76b,
        0x6f7486f7266f7036f6e16f6be6f69c6f67a6f6586f6366f6146f5f26f5d06f5a,
        0xf6f58d6f56c6f54b6f5296f5086f4e76f4c66f4a66f4856f4646f4446f4236f4,
        0x036f3e26f3c26f3a26f3826f3626f3426f3236f3036f2e36f2c46f2a46f2856f,
        0x2666f2476f2286f2096f1ea6f1cb6f1ac6f18e6f16f6f1516f1326f1146f0f66,
        0xf0d86f0ba6f09c6f07e6f0606f0426f0256f0076efea6efcc6efaf6ef926ef75,
        0x6ef586ef3b6ef1e6ef016eee46eec86eeab6ee8e6ee726ee566ee396ee1d6ee0,
        0x16ede56edc96edad6ed926ed766ed5a6ed3f6ed236ed086ecec6ecd16ecb66ec,
        0x9b6ec806ec656ec4a6ec2f6ec146ebfa6ebdf6ebc46ebaa6eb906eb756eb5b6e,
        0xb416eb276eb0d6eaf36ead96eabf6eaa56ea8c6ea726ea596ea3f6ea266ea0d6,
        0xe9f36e9da6e9c16e9a86e98f6e9766e95d6e9456e92c6e9136e8fb6e8e26e8ca,
        0x6e8b26e8996e8816e8696e8516e8396e8216e8096e7f16e7d96e7c26e7aa6e79,
        0x36e77b6e7646e74c6e7356e71e6e7076e6f06e6d96e6c26e6ab6e6946e67d6e6,
        0x676e6506e6396e6236e60c6e5f66e5e06e5ca6e5b36e59d6e5876e5716e55b6e,
        0x5456e5306e51a6e5046e4ef6e4d96e4c36e4ae6e4996e4836e46e6e4596e4446,
        0xe42f6e41a6e4056e3f06e3db6e3c66e3b26e39d6e3886e3746e35f6e34b6e337,
        0x6e3226e30e6e2fa6e2e66e2d26e2be6e2aa6e2966e2826e26e6e25b6e2476e23,
        0x46e2206e20d6e1f96e1e66e1d36e1bf6e1ac6e1996e1866e1736e1606e14d6e1,
        0x3a6e1286e1156e1026e0f06e0dd6e0cb6e0b86e0a66e0936e0816e06f6e05d6e,
        0x04b6e0396e0276e0156e0036dff16dfdf6dfce6dfbc6dfaa6df996df876df766,
        0xdf656df536df426df316df206df0e6defd6deec6dedc6decb6deba6dea96de98,
        0x6de886de776de666de566de466de356de256de156de046ddf46dde46ddd46ddc,
        0x46ddb46dda46dd946dd846dd756dd656dd556dd466dd366dd276dd176dd086dc,
        0xf86dce96dcda6dccb6dcbc6dcad6dc9e6dc8f6dc806dc716dc626dc536dc456d,
        0xc366dc276dc196dc0a6dbfc6dbee6dbdf6dbd16dbc36dbb46dba66db986db8a6,
        0xdb7c6db6e6db606db536db456db376db296db1c6db0e6db016daf36dae66dad9,
        0x6dacb6dabe6dab16daa46da966da896da7c6da6f6da636da566da496da3c6da2,
        0xf6da236da166da0a6d9fd6d9f16d9e46d9d86d9cc6d9bf6d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9536d9486d93c6d9306d9256d9196d90e6d9026d,
        0x8f76d8eb6d8e06d8d56d8ca6d8bf6d8b46d8a86d89d6d8936d8886d87d6d8726,
        0xd8676d85d6d8526d8476d83d6d8326d8286d81d6d8136d8096d7ff6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a56d79b6d7916d7876d77e6d7746d76,
        0xb6d7616d7586d74f6d7456d73c6d7336d72a6d7216d7186d70f6d7066d6fd6d6,
        0xf46d6eb6d6e26d6da6d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6016d5fa6d5f36d5ec6d5e56d5dd6d5d66d5cf6d5c8,
        0x6d5c26d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56d6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51b6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b36d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4276d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 215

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
        checkHeight grid (reachTick 149 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 215 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 215 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 215 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 215 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 215 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 215 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 215 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 215 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P215
