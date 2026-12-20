import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P216

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dfc37df0e7dde97dc617da867d86e7d6197d3a47d1147ce727cbc77c91,
        0xe7c6787c3d77c13e7beb47bc367b9c77b7657b5117b2cc7b0977ae6f7ac537aa,
        0x467a8477a6537a46c7a28f7a0bf79efa79d3f79b8e799e879849796b47952879,
        0x3a479229790b478f4778de178c8378b2b789d97888e7874878608784cf783997,
        0x826a7813f7801a77ef977ddd77cc577bb277aa277997778907778d7768d77591,
        0x77498773a3772b2771c3770d876ff076f0a76e2876d4976c6c76b9276abb769e,
        0x6769147684476777766ac765e37651d7645976397762d7762197615d760a475f,
        0xec75f3675e8275dcf75d1f75c7075bc375b1775a6e759c67591f7587a757d775,
        0x73575694755f575558754bc7542175388752ef75259751c37512f7509c7500a7,
        0x4f7974eea74e5c74dcf74d4374cb874c2e74ba574b1e74a9774a127498d74909,
        0x7488774805747857470574686746087458b7450f744947441a743a074328742b,
        0x074239741c37414d740d97406573ff273f8073f0e73e9d73e2d73dbe73d4f73c,
        0xe173c7473c0873b9c73b3073ac673a5c739f37398a73922738bb73854737ee73,
        0x78873723736bf7365b735f87359673534734d27347173411733b173352732f37,
        0x329473237731d97317d73120730c5730697300f72fb472f5b72f0172ea872e50,
        0x72df872da172d4a72cf372c9d72c4772bf272b9d72b4972af572aa172a4e729f,
        0xb729a97295772905728b47286372813727c37277372724726d57268772638725,
        0xeb7259d7255072503724b77246b7241f723d4723897233f722f4722aa7226172,
        0x217721ce721867213d720f5720ae720667201f71fd871f9271f4c71f0671ec07,
        0x1e7b71e3671df171dad71d6971d2571ce171c9e71c5b71c1871bd671b9471b52,
        0x71b1071acf71a8e71a4d71a0c719cc7198c7194c7190d718cd7188e7184f7181,
        0x1717d3717947175771719716dc7169f7166271625715e9715ac7157071535714,
        0xf9714be71483714487140d713d3713997135f71325712ec712b2712797124071,
        0x207711cf711977115f71127710ef710b871080710497101270fdc70fa570f6f7,
        0x0f3970f0370ecd70e9870e6270e2d70df870dc370d8f70d5a70d2670cf270cbe,
        0x70c8a70c5770c2370bf070bbd70b8a70b5870b2570af370ac170a8f70a5d70a2,
        0xb709fa709c970997709667093670905708d4708a4708747084470814707e4707,
        0xb5707857075670727706f8706c97069b7066c7063e70610705e2705b47058670,
        0x5587052b704fe704d0704a3704777044a7041d703f1703c4703987036c703407,
        0x0315702e9702bd70292702677023c70211701e6701bb70191701667013c70112,
        0x700e8700be700947006b70041700186ffee6ffc56ff9c6ff736ff4a6ff226fef,
        0x96fed16fea96fe806fe586fe306fe096fde16fdb96fd926fd6b6fd436fd1c6fc,
        0xf56fcce6fca86fc816fc5a6fc346fc0e6fbe86fbc16fb9c6fb766fb506fb2a6f,
        0xb056fadf6faba6fa956fa706fa4b6fa266fa016f9dd6f9b86f9946f96f6f94b6,
        0xf9276f9036f8df6f8bb6f8976f8746f8506f82d6f8096f7e66f7c36f7a06f77d,
        0x6f75a6f7386f7156f6f36f6d06f6ae6f68c6f66a6f6476f6266f6046f5e26f5c,
        0x06f59f6f57d6f55c6f53b6f51a6f4f86f4d76f4b76f4966f4756f4546f4346f4,
        0x146f3f36f3d36f3b36f3936f3736f3536f3336f3136f2f46f2d46f2b56f2956f,
        0x2766f2576f2386f2196f1fa6f1db6f1bc6f19e6f17f6f1606f1426f1246f1056,
        0xf0e76f0c96f0ab6f08d6f06f6f0526f0346f0166eff96efdc6efbe6efa16ef84,
        0x6ef676ef4a6ef2d6ef106eef36eed66eeba6ee9d6ee816ee646ee486ee2c6ee1,
        0x06edf46edd86edbc6eda06ed846ed686ed4d6ed316ed166ecfa6ecdf6ecc46ec,
        0xa96ec8e6ec736ec586ec3d6ec226ec076ebed6ebd26ebb86eb9d6eb836eb696e,
        0xb4e6eb346eb1a6eb006eae66eacc6eab36ea996ea7f6ea666ea4c6ea336ea1a6,
        0xea006e9e76e9ce6e9b56e99c6e9836e96a6e9516e9396e9206e9076e8ef6e8d6,
        0x6e8be6e8a66e88d6e8756e85d6e8456e82d6e8156e7fd6e7e66e7ce6e7b66e79,
        0xf6e7876e7706e7586e7416e72a6e7136e6fc6e6e56e6ce6e6b76e6a06e6896e6,
        0x726e65c6e6456e62e6e6186e6026e5eb6e5d56e5bf6e5a96e5926e57c6e5676e,
        0x5516e53b6e5256e50f6e4fa6e4e46e4ce6e4b96e4a46e48e6e4796e4646e44f6,
        0xe43a6e4246e40f6e3fb6e3e66e3d16e3bc6e3a86e3936e37e6e36a6e3556e341,
        0x6e32d6e3186e3046e2f06e2dc6e2c86e2b46e2a06e28c6e2796e2656e2516e23,
        0xe6e22a6e2166e2036e1f06e1dc6e1c96e1b66e1a36e1906e17d6e16a6e1576e1,
        0x446e1316e11e6e10c6e0f96e0e66e0d46e0c16e0af6e09d6e08a6e0786e0666e,
        0x0546e0426e0306e01e6e00c6dffa6dfe86dfd76dfc56dfb36dfa26df906df7f6,
        0xdf6d6df5c6df4b6df396df286df176df066def56dee46ded36dec26deb26dea1,
        0x6de906de7f6de6f6de5e6de4e6de3d6de2d6de1d6de0d6ddfc6ddec6dddc6ddc,
        0xc6ddbc6ddac6dd9c6dd8c6dd7d6dd6d6dd5d6dd4e6dd3e6dd2f6dd1f6dd106dd,
        0x006dcf16dce26dcd36dcc36dcb46dca56dc966dc876dc786dc6a6dc5b6dc4c6d,
        0xc3d6dc2f6dc206dc126dc036dbf56dbe66dbd86dbca6dbbc6dbad6db9f6db916,
        0xdb836db756db676db5a6db4c6db3e6db306db236db156db086dafa6daed6dadf,
        0x6dad26dac56dab76daaa6da9d6da906da836da766da696da5c6da4f6da436da3,
        0x66da296da1d6da106da036d9f76d9eb6d9de6d9d26d9c66d9b96d9ad6d9a16d9,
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
        0x7dfe17df687de7a7dd237db707d9757d73e7d4d87d2557cfbb7cd157ca6b7c7c,
        0x47c5207c2847bff37bd6f7baf87b8907b6357b3e97b1ad7af7e7ad5d7ab487a9,
        0x427a7497a55c7a37a7a1a479fd979e1979c6479ab8799167977c795ec7946479,
        0x2e47916c78ffc78e9278d3178bd578a8078932787e9786a77856a78433783007,
        0x81d3780ac77f8877e6a77d5077c3a77b2977a1c779137780d7770c7760e77514,
        0x7741d7732a7723a7714d7706376f7c76e9976db876cda76bfe76b2676a507697,
        0xc768ab767dd767117664776580764ba763f77633676278761bb761007604775f,
        0x9075edb75e2875d7675cc775c1975b6d75ac275a1975972758cc758287578575,
        0x6e475645755a6755097546e753d47533b752a47520d75179750e57505374fc17,
        0x4f3174ea374e1574d8874cfd74c7374be974b6174ada74a54749cf7494b748c8,
        0x74846747c574745746c574647745ca7454d744d274457743dd74364742ec7427,
        0x4741fe74188741137409f7402b73fb973f4773ed673e6573df573d8673d1873c,
        0xab73c3e73bd173b6673afb73a9173a27739be73956738ee7388773821737bb73,
        0x756736f17368d7362a735c77356473503734a173441733e17338173322732c37,
        0x326573208731ab7314e730f2730977303c72fe172f8772f2e72ed572e7c72e24,
        0x72dcc72d7572d1e72cc872c7272c1c72bc772b7372b1e72acb72a7772a24729d,
        0x2729807292e728dc7288b7283b727eb7279b7274b726fc726ae7265f72611725,
        0xc4725777252a724dd7249172445723fa723af7236472319722cf722857223c72,
        0x1f3721aa7216172119720d17208a7204371ffc71fb571f6f71f2971ee371e9e7,
        0x1e5871e1471dcf71d8b71d4771d0371cc071c7d71c3a71bf771bb571b7371b31,
        0x71af071aae71a6d71a2d719ec719ac7196c7192c718ed718ae7186f71830717f,
        0x2717b37177571738716fa716bd716807164371607715ca7158e7155371517714,
        0xdb714a0714657142b713f0713b67137c7134271308712cf712967125d7122471,
        0x1eb711b37117b711437110b710d37109c710657102e70ff770fc070f8a70f547,
        0x0f1e70ee870eb270e7d70e4870e1270dde70da970d7470d4070d0c70cd870ca4,
        0x70c7070c3d70c0a70bd770ba470b7170b3e70b0c70ada70aa870a7670a4470a1,
        0x3709e1709b07097f7094e7091d708ed708bc7088c7085c7082c707fc707cc707,
        0x9d7076e7073f70710706e1706b2706837065570627705f9705cb7059d7056f70,
        0x54270514704e7704ba7048d704607043370407703db703ae70382703567032a7,
        0x02ff702d3702a87027c7025170226701fb701d1701a67017c7015170127700fd,
        0x700d3700a97007f700567002c700036ffda6ffb16ff886ff5f6ff366ff0e6fee,
        0x56febd6fe946fe6c6fe446fe1d6fdf56fdcd6fda66fd7e6fd576fd306fd096fc,
        0xe26fcbb6fc946fc6e6fc476fc216fbfb6fbd56fbae6fb896fb636fb3d6fb186f,
        0xaf26facd6faa76fa826fa5d6fa386fa146f9ef6f9ca6f9a66f9816f95d6f9396,
        0xf9156f8f16f8cd6f8a96f8856f8626f83e6f81b6f7f86f7d56f7b26f78f6f76c,
        0x6f7496f7266f7046f6e16f6bf6f69d6f67b6f6586f6376f6156f5f36f5d16f5b,
        0x06f58e6f56d6f54b6f52a6f5096f4e86f4c76f4a66f4856f4656f4446f4246f4,
        0x036f3e36f3c36f3a36f3836f3636f3436f3236f3036f2e46f2c46f2a56f2866f,
        0x2666f2476f2286f2096f1ea6f1cc6f1ad6f18e6f1706f1516f1336f1156f0f66,
        0xf0d86f0ba6f09c6f07e6f0616f0436f0256f0086efea6efcd6efb06ef926ef75,
        0x6ef586ef3b6ef1e6ef016eee56eec86eeab6ee8f6ee736ee566ee3a6ee1e6ee0,
        0x26ede66edca6edae6ed926ed766ed5b6ed3f6ed246ed086eced6ecd16ecb66ec,
        0x9b6ec806ec656ec4a6ec2f6ec156ebfa6ebdf6ebc56ebaa6eb906eb766eb5b6e,
        0xb416eb276eb0d6eaf36ead96eac06eaa66ea8c6ea736ea596ea406ea266ea0d6,
        0xe9f46e9db6e9c16e9a86e98f6e9776e95e6e9456e92c6e9146e8fb6e8e36e8ca,
        0x6e8b26e89a6e8816e8696e8516e8396e8216e8096e7f26e7da6e7c26e7ab6e79,
        0x36e77c6e7646e74d6e7356e71e6e7076e6f06e6d96e6c26e6ab6e6946e67e6e6,
        0x676e6506e63a6e6236e60d6e5f66e5e06e5ca6e5b46e59e6e5876e5716e55c6e,
        0x5466e5306e51a6e5046e4ef6e4d96e4c46e4ae6e4996e4846e46e6e4596e4446,
        0xe42f6e41a6e4056e3f06e3db6e3c76e3b26e39d6e3896e3746e3606e34b6e337,
        0x6e3236e30e6e2fa6e2e66e2d26e2be6e2aa6e2966e2826e26f6e25b6e2476e23,
        0x46e2206e20d6e1f96e1e66e1d36e1bf6e1ac6e1996e1866e1736e1606e14d6e1,
        0x3a6e1286e1156e1026e0f06e0dd6e0cb6e0b86e0a66e0946e0816e06f6e05d6e,
        0x04b6e0396e0276e0156e0036dff16dfdf6dfce6dfbc6dfab6df996df876df766,
        0xdf656df536df426df316df206df0f6defe6deed6dedc6decb6deba6dea96de98,
        0x6de886de776de676de566de466de356de256de156de046ddf46dde46ddd46ddc,
        0x46ddb46dda46dd946dd846dd756dd656dd556dd466dd366dd276dd176dd086dc,
        0xf96dce96dcda6dccb6dcbc6dcad6dc9e6dc8f6dc806dc716dc626dc536dc456d,
        0xc366dc276dc196dc0a6dbfc6dbee6dbdf6dbd16dbc36dbb56dba66db986db8a6,
        0xdb7c6db6e6db616db536db456db376db2a6db1c6db0e6db016daf36dae66dad9,
        0x6dacb6dabe6dab16daa46da976da896da7c6da706da636da566da496da3c6da3,
        0x06da236da166da0a6d9fd6d9f16d9e46d9d86d9cc6d9bf6d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9536d9486d93c6d9306d9256d9196d90e6d9026d,
        0x8f76d8ec6d8e06d8d56d8ca6d8bf6d8b46d8a96d89e6d8936d8886d87d6d8726,
        0xd8676d85d6d8526d8476d83d6d8326d8286d81d6d8136d8096d7ff6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a56d79b6d7916d7886d77e6d7746d76,
        0xb6d7616d7586d74f6d7456d73c6d7336d72a6d7216d7186d70f6d7066d6fd6d6,
        0xf46d6eb6d6e26d6da6d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68e6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6026d5fa6d5f36d5ec6d5e56d5de6d5d66d5cf6d5c9,
        0x6d5c26d5bb6d5b46d5ad6d5a76d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56d6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51b6d5156d5106d50a6d5056d5006d4fb6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b36d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4276d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 216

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
        checkHeight grid (reachTick 149 216) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 216 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 216 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 216 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 216 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 216 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 216 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 216 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 216 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 216 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 216 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 216 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P216
