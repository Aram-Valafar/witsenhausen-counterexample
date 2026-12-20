import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7d17d7467d6647d5327d3b97d20b7d0257ce1d7cbf77c9ba7c76e7c51,
        0xd7c2c67c06f7be1a7bbcc7b9857b7487b5147b2e97b0ca7aeb77acad7aaae7a8,
        0xbb7a6d37a4f57a3227a15879f9879de379c3779a93798f979766795dc7945a79,
        0x2df7916c7900078e9b78d3c78be578a937894778801786c17858678451783207,
        0x81f5780cf77fad77e9077d7777c6377b5277a467793e77839777387763b77542,
        0x7744b77358772697717c7709376fac76ec976de876d0a76c3076b5776a81769a,
        0xe768dd7680f7674376679765b1764ec7642976368762a9761ed761327607975f,
        0xc275f0d75e5975da875cf875c4a75b9e75af375a4a759a3758fd75858757b675,
        0x71475674755d6755397549d754037536a752d37523c751a7751147508174ff07,
        0x4f6074ed074e4374db674d2a74ca074c1774b8e74b0774a81749fb74977748f4,
        0x74872747f174770746f174672745f574578744fc74481744077438e743167429,
        0xe74227741b17413c740c87405473fe273f6f73efe73e8e73e1e73dae73d4073c,
        0xd273c6573bf973b8d73b2273ab873a4e739e57397c73915738ad73847737e173,
        0x77c73717736b37364f735ec7358973528734c67346573405733a573346732e77,
        0x32897322c731cf7317273116730ba7305f7300472faa72f5172ef772e9f72e46,
        0x72dee72d9772d4072cea72c9372c3e72be972b9472b4072aec72a9872a45729f,
        0x2729a07294e728fd728ac7285b7280b727bb7276b7271c726cd7267f72631725,
        0xe37259672549724fc724b07246472418723cd7238272338722ed722a37225a72,
        0x211721c87217f72137720ef720a7720607201971fd271f8c71f4571f0071eba7,
        0x1e7571e3071deb71da771d6371d1f71cdc71c9871c5571c1371bd071b8e71b4c,
        0x71b0b71ac971a8871a4871a07719c7719877194771907718c8718897184a7180,
        0xc717ce717907175271714716d77169a7165d71620715e4715a87156c71530714,
        0xf5714b97147e7144471409713cf713947135b71321712e7712ae712757123c71,
        0x203711cb711937115b71123710eb710b47107c710457100e70fd870fa170f6b7,
        0x0f3570eff70ec970e9470e5f70e2970df470dc070d8b70d5770d2270cee70cbb,
        0x70c8770c5370c2070bed70bba70b8770b5470b2270af070abe70a8c70a5a70a2,
        0x8709f7709c570994709637093370902708d1708a1708717084170811707e1707,
        0xb2707827075370724706f5706c670698706697063b7060d705df705b17058370,
        0x55670528704fb704ce704a170474704477041b703ee703c2703967036a7033e7,
        0x0312702e6702bb7029070264702397020e701e4701b97018e701647013a70110,
        0x700e6700bc70092700687003f700156ffec6ffc36ff9a6ff716ff486ff206fef,
        0x76fecf6fea66fe7e6fe566fe2e6fe076fddf6fdb76fd906fd696fd416fd1a6fc,
        0xf36fccc6fca66fc7f6fc596fc326fc0c6fbe66fbc06fb9a6fb746fb4e6fb286f,
        0xb036fade6fab86fa936fa6e6fa496fa246f9ff6f9db6f9b66f9926f96d6f9496,
        0xf9256f9016f8dd6f8b96f8966f8726f84f6f82b6f8086f7e56f7c26f79f6f77c,
        0x6f7596f7366f7146f6f16f6cf6f6ac6f68a6f6686f6466f6246f6026f5e16f5b,
        0xf6f59d6f57c6f55b6f5396f5186f4f76f4d66f4b56f4946f4746f4536f4336f4,
        0x126f3f26f3d26f3b16f3916f3716f3526f3326f3126f2f26f2d36f2b36f2946f,
        0x2756f2566f2376f2186f1f96f1da6f1bb6f19c6f17e6f15f6f1416f1236f1046,
        0xf0e66f0c86f0aa6f08c6f06e6f0516f0336f0156eff86efda6efbd6efa06ef83,
        0x6ef666ef496ef2c6ef0f6eef26eed56eeb96ee9c6ee806ee636ee476ee2b6ee0,
        0xf6edf36edd76edbb6ed9f6ed836ed676ed4c6ed306ed156ecf96ecde6ecc36ec,
        0xa86ec8d6ec726ec576ec3c6ec216ec066ebec6ebd16ebb76eb9c6eb826eb686e,
        0xb4e6eb336eb196eaff6eae56eacc6eab26ea986ea7f6ea656ea4c6ea326ea196,
        0xe9ff6e9e66e9cd6e9b46e99b6e9826e9696e9516e9386e91f6e9076e8ee6e8d6,
        0x6e8bd6e8a56e88d6e8756e85c6e8446e82c6e8156e7fd6e7e56e7cd6e7b66e79,
        0xe6e7876e76f6e7586e7406e7296e7126e6fb6e6e46e6cd6e6b66e69f6e6886e6,
        0x726e65b6e6446e62e6e6176e6016e5eb6e5d46e5be6e5a86e5926e57c6e5666e,
        0x5506e53a6e5246e50f6e4f96e4e36e4ce6e4b86e4a36e48e6e4786e4636e44e6,
        0xe4396e4246e40f6e3fa6e3e56e3d06e3bc6e3a76e3926e37e6e3696e3556e341,
        0x6e32c6e3186e3046e2f06e2dc6e2c86e2b46e2a06e28c6e2786e2646e2516e23,
        0xd6e22a6e2166e2036e1ef6e1dc6e1c96e1b56e1a26e18f6e17c6e1696e1566e1,
        0x436e1316e11e6e10b6e0f96e0e66e0d46e0c16e0af6e09c6e08a6e0786e0666e,
        0x0536e0416e02f6e01d6e00c6dffa6dfe86dfd66dfc56dfb36dfa16df906df7e6,
        0xdf6d6df5c6df4a6df396df286df176df066def56dee46ded36dec26deb16dea0,
        0x6de906de7f6de6f6de5e6de4e6de3d6de2d6de1c6de0c6ddfc6ddec6dddc6ddc,
        0xc6ddbc6ddac6dd9c6dd8c6dd7c6dd6d6dd5d6dd4d6dd3e6dd2e6dd1f6dd0f6dd,
        0x006dcf16dce16dcd26dcc36dcb46dca56dc966dc876dc786dc696dc5b6dc4c6d,
        0xc3d6dc2f6dc206dc116dc036dbf56dbe66dbd86dbca6dbbb6dbad6db9f6db916,
        0xdb836db756db676db596db4c6db3e6db306db236db156db076dafa6daec6dadf,
        0x6dad26dac46dab76daaa6da9d6da906da836da766da696da5c6da4f6da426da3,
        0x66da296da1c6da106da036d9f76d9ea6d9de6d9d26d9c56d9b96d9ad6d9a16d9,
        0x956d9896d97d6d9716d9656d9596d94d6d9426d9366d92a6d91f6d9136d9086d,
        0x8fc6d8f16d8e66d8da6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776,
        0xd86d6d8626d8576d84d6d8426d8376d82d6d8236d8186d80e6d8046d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d7a06d7966d78c6d7836d7796d76,
        0xf6d7666d75d6d7536d74a6d7416d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e76d6de6d6d56d6cd6d6c46d6bb6d6b36d6ab6d6a26d69a6d6926d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6426d63a6d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fe6d5f76d5ef6d5e86d5e16d5da6d5d36d5cc,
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
        0x7d7e87d78b7d6d47d5c97d4737d2df7d1147cf1d7cd057cad37c88e7c6407c3e,
        0xc7c1957bf3f7bcee7baa37b8627b6297b3fa7b1d57afbc7adae7abaa7a9b17a7,
        0xc37a5e17a4087a23a7a07579ebb79d0a79b62799c37982d7969e795197939a79,
        0x224790b478f4b78dea78c8f78b3a789eb788a27876078622784ea783b7782897,
        0x81617803d77f1d77e0277cec77bd977acb779c1778ba777b8776b9775bd774c6,
        0x773d1772e0771f2771077701f76f3a76e5876d7976c9c76bc376aeb76a177694,
        0x576875767a8766dd766157654e7648a763c8763087624a7618f760d57601d75f,
        0x6775eb375e0075d4f75ca175bf375b4875a9e759f67594f758aa758077576575,
        0x6c47562575587754eb75450753b67531e75287751f27515d750ca7503874fa77,
        0x4f1874e8974dfc74d7074ce574c5b74bd274b4a74ac474a3e749b974935748b3,
        0x74831747b074730746b174633745b67453a744bf74444743ca74352742da7426,
        0x3741ec74177741027408e7401b73fa873f3773ec673e5573de673d7773d0973c,
        0x9c73c2f73bc373b5873aed73a8373a19739b173948738e17387a73814737ae73,
        0x749736e5736817361d735bb73558734f77349673435733d57337673317732b87,
        0x325a731fd731a073144730e87308c7303272fd772f7d72f2472ecb72e7272e1a,
        0x72dc372d6b72d1572cbe72c6972c1372bbe72b6a72b1672ac272a6f72a1c729c,
        0x97297772925728d47288372833727e37279372743726f4726a6726587260a725,
        0xbc7256f72522724d67248a7243e723f3723a77235d72312722c87227e7223572,
        0x1ec721a37215b72113720cb720837203c71ff571faf71f6871f2371edd71e977,
        0x1e5271e0e71dc971d8571d4171cfd71cba71c7771c3471bf171baf71b6d71b2b,
        0x71aea71aa971a6871a27719e7719a77196771927718e8718a97186a7182b717e,
        0xd717ae7177171733716f5716b87167b7163f71602715c67158a7154e71512714,
        0xd77149c7146171426713ec713b1713777133e71304712cb71291712587122071,
        0x1e7711af711777113f71107710cf71098710617102a70ff370fbd70f8670f507,
        0x0f1a70ee470eaf70e7970e4470e0f70dda70da570d7170d3d70d0870cd470ca1,
        0x70c6d70c3a70c0670bd370ba070b6e70b3b70b0970ad770aa570a7370a4170a0,
        0xf709de709ad7097c7094b7091a708ea708b9708897085970829707f9707ca707,
        0x9a7076b7073c7070d706de706af706817065270624705f6705c87059a7056c70,
        0x53f70512704e4704b77048a7045e7043170404703d8703ac7038070354703287,
        0x02fc702d1702a57027a7024f70224701f9701ce701a4701797014f70125700fb,
        0x700d1700a77007d700537002a700016ffd86ffae6ff856ff5d6ff346ff0b6fee,
        0x36febb6fe926fe6a6fe426fe1a6fdf36fdcb6fda46fd7c6fd556fd2e6fd076fc,
        0xe06fcb96fc926fc6c6fc456fc1f6fbf96fbd36fbad6fb876fb616fb3b6fb166f,
        0xaf06facb6faa66fa816fa5c6fa376fa126f9ed6f9c86f9a46f9806f95b6f9376,
        0xf9136f8ef6f8cb6f8a86f8846f8606f83d6f8196f7f66f7d36f7b06f78d6f76a,
        0x6f7476f7256f7026f6e06f6bd6f69b6f6796f6576f6356f6136f5f16f5d06f5a,
        0xe6f58d6f56b6f54a6f5296f5086f4e76f4c66f4a56f4846f4636f4436f4226f4,
        0x026f3e26f3c26f3a16f3816f3616f3426f3226f3026f2e36f2c36f2a46f2846f,
        0x2656f2466f2276f2086f1e96f1ca6f1ac6f18d6f16f6f1506f1326f1136f0f56,
        0xf0d76f0b96f09b6f07d6f05f6f0426f0246f0076efe96efcc6efae6ef916ef74,
        0x6ef576ef3a6ef1d6ef006eee46eec76eeaa6ee8e6ee726ee556ee396ee1d6ee0,
        0x16ede56edc96edad6ed916ed756ed5a6ed3e6ed236ed076ecec6ecd16ecb56ec,
        0x9a6ec7f6ec646ec496ec2f6ec146ebf96ebdf6ebc46ebaa6eb8f6eb756eb5b6e,
        0xb406eb266eb0c6eaf26ead96eabf6eaa56ea8b6ea726ea586ea3f6ea256ea0c6,
        0xe9f36e9da6e9c16e9a86e98f6e9766e95d6e9446e92c6e9136e8fa6e8e26e8c9,
        0x6e8b16e8996e8816e8696e8506e8386e8216e8096e7f16e7d96e7c16e7aa6e79,
        0x26e77b6e7636e74c6e7356e71e6e7066e6ef6e6d86e6c16e6ab6e6946e67d6e6,
        0x666e6506e6396e6236e60c6e5f66e5df6e5c96e5b36e59d6e5876e5716e55b6e,
        0x5456e52f6e51a6e5046e4ee6e4d96e4c36e4ae6e4986e4836e46e6e4596e4436,
        0xe42e6e4196e4046e3f06e3db6e3c66e3b16e39d6e3886e3746e35f6e34b6e336,
        0x6e3226e30e6e2fa6e2e66e2d26e2be6e2aa6e2966e2826e26e6e25a6e2476e23,
        0x36e2206e20c6e1f96e1e66e1d26e1bf6e1ac6e1996e1866e1736e1606e14d6e1,
        0x3a6e1276e1156e1026e0ef6e0dd6e0ca6e0b86e0a56e0936e0816e06f6e05d6e,
        0x04a6e0386e0266e0156e0036dff16dfdf6dfcd6dfbc6dfaa6df996df876df766,
        0xdf646df536df426df316df1f6df0e6defd6deec6dedb6deca6deba6dea96de98,
        0x6de876de776de666de566de456de356de256de146de046ddf46dde46ddd46ddc,
        0x46ddb46dda46dd946dd846dd746dd656dd556dd466dd366dd266dd176dd086dc,
        0xf86dce96dcda6dccb6dcbc6dcac6dc9d6dc8f6dc806dc716dc626dc536dc446d,
        0xc366dc276dc196dc0a6dbfc6dbed6dbdf6dbd16dbc36dbb46dba66db986db8a6,
        0xdb7c6db6e6db606db536db456db376db296db1c6db0e6db016daf36dae66dad8,
        0x6dacb6dabe6dab16daa36da966da896da7c6da6f6da626da566da496da3c6da2,
        0xf6da236da166da0a6d9fd6d9f16d9e46d9d86d9cc6d9bf6d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9536d9486d93c6d9306d9256d9196d90e6d9026d,
        0x8f76d8eb6d8e06d8d56d8ca6d8bf6d8b36d8a86d89d6d8926d8886d87d6d8726,
        0xd8676d85c6d8526d8476d83d6d8326d8286d81d6d8136d8096d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a56d79b6d7916d7876d77e6d7746d76,
        0xb6d7616d7586d74f6d7456d73c6d7336d72a6d7216d7186d70e6d7066d6fd6d6,
        0xf46d6eb6d6e26d6da6d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6016d5fa6d5f36d5ec6d5e56d5dd6d5d66d5cf6d5c8,
        0x6d5c26d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51b6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b36d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4276d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 214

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
        checkHeight grid (reachTick 149 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 214 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 214 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 214 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 214 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P214
