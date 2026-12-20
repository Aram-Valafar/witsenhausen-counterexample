import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3f27b3c67b37f7b31c7b29e7b20a7b15b7b0987afc07aed67adda7acd,
        0x17abba7aa977a9697a8347a6f77a5b57a46e7a3227a1d57a08679f3579de379c,
        0x9279b42799f2798a4797587960e794c779382792407910178fc478e8c78d5678,
        0xc2478af5789c9788a17877c7865b7853c784227830a781f6780e577fd877ecd7,
        0x7dc677cc277bc277ac4779c9778d1777dc776ea775fa7750e774247733d77258,
        0x771767709776fba76edf76e0776d3176c5e76b8d76abe769f1769267685e7679,
        0x7766d3766107655076491763d57631a76261761aa760f47604175f8e75ede75e,
        0x3075d8375cd775c2d75b8575ade75a3975995758f275851757b2757137567775,
        0x5db75541754a87541075379752e475250751bd7512c7509b7500c74f7e74ef07,
        0x4e6474dd974d4f74cc774c3f74bb874b3274aad74a29749a674924748a374823,
        0x747a474726746a87462c745b074535744bb74442743ca74352742db74265741f,
        0x07417c74108740957402373fb273f4173ed173e6173df373d8573d1873cab73c,
        0x3f73bd473b6973aff73a9673a2d739c57395e738f7738917382b737c67376273,
        0x6fe7369a73637735d57357473512734b273452733f27339373335732d7732797,
        0x321c731c07316473108730ad7305372ff972f9f72f4672eed72e9572e3d72de6,
        0x72d8f72d3972ce372c8d72c3872be372b8f72b3b72ae872a9572a42729f07299,
        0xe7294c728fb728ab7285a7280a727bb7276c7271d726ce7268072632725e5725,
        0x987254b724ff724b3724677241c723d1723877233c722f2722a97225f7221672,
        0x1ce721857213d720f6720ae720677202071fda71f9471f4e71f0871ec371e7e7,
        0x1e3971df571db171d6d71d2971ce671ca371c6071c1d71bdb71b9971b5871b16,
        0x71ad571a9471a5371a13719d3719937195371914718d5718967185771819717d,
        0xb7179d7175f71722716e5716a87166b7162e715f2715b67157a7153f71503714,
        0xc87148d7145371418713de713a47136a71330712f7712be712857124c7121371,
        0x1db711a37116b71133710fb710c47108d710567101f70fe970fb270f7c70f467,
        0x0f1070eda70ea570e7070e3b70e0670dd170d9d70d6870d3470d0070ccc70c99,
        0x70c6570c3270bff70bcc70b9970b6670b3470b0270ad070a9e70a6c70a3a70a0,
        0x9709d8709a7709767094570914708e4708b4708847085470824707f4707c5707,
        0x95707667073770708706d9706ab7067c7064e70620705f2705c4705967056970,
        0x53b7050e704e1704b4704877045a7042e70401703d5703a97037d70351703257,
        0x02fa702ce702a3702787024d70222701f7701cc701a2701777014d70123700f9,
        0x700cf700a57007c7005270029700006ffd76ffae6ff856ff5c6ff336ff0b6fee,
        0x26feba6fe926fe6a6fe426fe1a6fdf26fdcb6fda36fd7c6fd556fd2e6fd076fc,
        0xe06fcb96fc936fc6c6fc466fc1f6fbf96fbd36fbad6fb876fb626fb3c6fb176f,
        0xaf16facc6faa76fa826fa5d6fa386fa136f9ee6f9ca6f9a56f9816f95d6f9396,
        0xf9156f8f16f8cd6f8a96f8866f8626f83f6f81b6f7f86f7d56f7b26f78f6f76c,
        0x6f74a6f7276f7046f6e26f6c06f69d6f67b6f6596f6376f6166f5f46f5d26f5b,
        0x16f58f6f56e6f54c6f52b6f50a6f4e96f4c86f4a86f4876f4666f4466f4256f4,
        0x056f3e56f3c46f3a46f3846f3646f3456f3256f3056f2e66f2c66f2a76f2886f,
        0x2686f2496f22a6f20b6f1ed6f1ce6f1af6f1906f1726f1546f1356f1176f0f96,
        0xf0db6f0bd6f09f6f0816f0636f0456f0286f00a6efed6efd06efb26ef956ef78,
        0x6ef5b6ef3e6ef216ef046eee86eecb6eeae6ee926ee766ee596ee3d6ee216ee0,
        0x56ede96edcd6edb16ed956ed796ed5e6ed426ed276ed0b6ecf06ecd56ecba6ec,
        0x9f6ec846ec696ec4e6ec336ec186ebfe6ebe36ebc86ebae6eb946eb796eb5f6e,
        0xb456eb2b6eb116eaf76eadd6eac36eaaa6ea906ea766ea5d6ea436ea2a6ea116,
        0xe9f86e9de6e9c56e9ac6e9936e97a6e9626e9496e9306e9186e8ff6e8e76e8ce,
        0x6e8b66e89e6e8856e86d6e8556e83d6e8256e80e6e7f66e7de6e7c66e7af6e79,
        0x76e7806e7686e7516e73a6e7236e70b6e6f46e6dd6e6c66e6b06e6996e6826e6,
        0x6b6e6556e63e6e6286e6116e5fb6e5e46e5ce6e5b86e5a26e58c6e5766e5606e,
        0x54a6e5346e51f6e5096e4f36e4de6e4c86e4b36e49d6e4886e4736e45e6e4496,
        0xe4346e41f6e40a6e3f56e3e06e3cb6e3b66e3a26e38d6e3796e3646e3506e33b,
        0x6e3276e3136e2ff6e2eb6e2d76e2c36e2af6e29b6e2876e2736e2606e24c6e23,
        0x86e2256e2116e1fe6e1eb6e1d76e1c46e1b16e19e6e18b6e1786e1656e1526e1,
        0x3f6e12c6e11a6e1076e0f46e0e26e0cf6e0bd6e0ab6e0986e0866e0746e0626e,
        0x0506e03e6e02c6e01a6e0086dff66dfe46dfd26dfc16dfaf6df9e6df8c6df7b6,
        0xdf696df586df476df366df246df136df026def16dee06decf6debf6deae6de9d,
        0x6de8d6de7c6de6b6de5b6de4a6de3a6de2a6de196de096ddf96dde96ddd96ddc,
        0x96ddb96dda96dd996dd896dd796dd6a6dd5a6dd4a6dd3b6dd2b6dd1c6dd0d6dc,
        0xfd6dcee6dcdf6dcd06dcc06dcb16dca26dc936dc846dc766dc676dc586dc496d,
        0xc3b6dc2c6dc1e6dc0f6dc016dbf26dbe46dbd66dbc76dbb96dbab6db9d6db8f6,
        0xdb816db736db656db576db496db3c6db2e6db206db136db056daf86daea6dadd,
        0x6dad06dac26dab56daa86da9b6da8e6da816da746da676da5a6da4d6da416da3,
        0x46da276da1b6da0e6da016d9f56d9e96d9dc6d9d06d9c46d9b76d9ab6d99f6d9,
        0x936d9876d97b6d96f6d9636d9586d94c6d9406d9356d9296d91d6d9126d9066d,
        0x8fb6d8f06d8e46d8d96d8ce6d8c36d8b86d8ad6d8a26d8976d88c6d8816d8766,
        0xd86b6d8616d8566d84b6d8416d8366d82c6d8216d8176d80d6d8026d7f86d7ee,
        0x6d7e46d7da6d7d06d7c66d7bc6d7b26d7a86d79f6d7956d78b6d7826d7786d76,
        0xf6d7656d75c6d7526d7496d7406d7366d72d6d7246d71b6d7126d7096d7006d6,
        0xf76d6ef6d6e66d6dd6d6d46d6cc6d6c36d6bb6d6b26d6aa6d6a16d6996d6916d,
        0x6896d6806d6786d6706d6686d6606d6586d6506d6496d6416d6396d6326d62a6,
        0xd6226d61b6d6136d60c6d6056d5fd6d5f66d5ef6d5e86d5e06d5d96d5d26d5cb,
        0x6d5c46d5be6d5b76d5b06d5a96d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x56d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5336d52e6d5,
        0x286d5236d51d6d5176d5126d50d6d5076d5026d4fd6d4f86d4f26d4ed6d4e86d,
        0x4e36d4de6d4da6d4d56d4d06d4cb6d4c76d4c26d4bd6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f97b3dc7b3a27b34d7b2dd7b2547b1b27b0f97b02b7af4a7ae577ad547ac4,
        0x47ab277a9ff7a8cd7a7947a6547a5107a3c67a27a7a12b79fdc79e8a79d3979b,
        0xe879a987994a797fd796b17956979423792df7919f7906178f2778def78cbb78,
        0xb8b78a5e789347880d786ea785ca784ae783957827f7816d7805e77f5277e497,
        0x7d4377c4177b4277a457794c7785577762776717758377498773b0772ca771e7,
        0x771067702876f4c76e7376d9b76cc776bf576b2476a577698b768c1767fa7673,
        0x476671765b0764f07643276377762bd762057614e7609a75fe775f3675e8675d,
        0xd975d2c75c8275bd975b3175a8b759e675943758a17580175762756c57562875,
        0x58d754f47545c753c47532f7529a7520775174750e37505374fc474f3774eaa7,
        0x4e1f74d9474d0b74c8274bfb74b7574aef74a6b749e874965748e474863747e3,
        0x74765746e77466a745ee74572744f87447e744067438e74317742a07422b741b,
        0x674142740ce7405c73fea73f7973f0973e9973e2a73dbc73d4e73ce173c7573c,
        0x0973b9f73b3473acb73a62739f9739917392a738c47385e737f8737947372f73,
        0x6cc7366973606735a473543734e27348273422733c37336473306732a87324b7,
        0x31ee7319273136730db730807302672fcc72f7372f1a72ec172e6972e1272dbb,
        0x72d6472d0e72cb872c6372c0e72bb972b6572b1172abe72a6b72a19729c77297,
        0x572924728d37288272832727e27279372744726f5726a7726597260c725be725,
        0x7272525724d97248d72442723f7723ac7236172317722cd722847223b721f272,
        0x1aa7216172119720d27208b7204471ffd71fb771f7171f2b71ee571ea071e5b7,
        0x1e1771dd371d8f71d4b71d0771cc471c8171c3f71bfc71bba71b7871b3771af5,
        0x71ab471a7471a33719f3719b37197371934718f4718b57187771838717fa717b,
        0xc7177e7174071703716c6716897164d71610715d4715987155c71521714e6714,
        0xab7147071435713fb713c1713877134d71314712da712a17126871230711f771,
        0x1bf711877114f71117710e0710a8710717103a7100470fcd70f9770f6170f2b7,
        0x0ef570ec070e8a70e5570e2070deb70db770d8270d4e70d1a70ce670cb270c7f,
        0x70c4b70c1870be570bb270b8070b4d70b1b70ae970ab770a8570a5370a22709f,
        0x0709bf7098e7095d7092d708fc708cc7089c7086b7083c7080c707dc707ad707,
        0x7e7074e70720706f1706c270694706657063770609705db705ad705807055270,
        0x525704f8704ca7049e704717044470418703eb703bf70393703677033b703107,
        0x02e4702b97028d70262702377020c701e2701b77018d70162701387010e700e4,
        0x700ba70091700677003e700146ffeb6ffc26ff996ff706ff486ff1f6fef66fec,
        0xe6fea66fe7e6fe566fe2e6fe066fddf6fdb76fd906fd696fd416fd1a6fcf36fc,
        0xcd6fca66fc7f6fc596fc336fc0c6fbe66fbc06fb9a6fb756fb4f6fb296fb046f,
        0xade6fab96fa946fa6f6fa4a6fa256fa016f9dc6f9b86f9936f96f6f94b6f9276,
        0xf9036f8df6f8bb6f8976f8746f8506f82d6f80a6f7e76f7c36f7a06f77e6f75b,
        0x6f7386f7166f6f36f6d16f6af6f68c6f66a6f6486f6266f6056f5e36f5c16f5a,
        0x06f57e6f55d6f53c6f51b6f4fa6f4d96f4b86f4976f4776f4566f4356f4156f3,
        0xf56f3d56f3b46f3946f3746f3556f3356f3156f2f66f2d66f2b76f2976f2786f,
        0x2596f23a6f21b6f1fc6f1dd6f1be6f1a06f1816f1636f1446f1266f1086f0ea6,
        0xf0cc6f0ae6f0906f0726f0546f0376f0196effc6efde6efc16efa46ef876ef69,
        0x6ef4c6ef306ef136eef66eed96eebd6eea06ee846ee676ee4b6ee2f6ee136edf,
        0x76eddb6edbf6eda36ed876ed6c6ed506ed356ed196ecfe6ece26ecc76ecac6ec,
        0x916ec766ec5b6ec406ec266ec0b6ebf06ebd66ebbb6eba16eb866eb6c6eb526e,
        0xb386eb1e6eb046eaea6ead06eab66ea9d6ea836ea6a6ea506ea376ea1d6ea046,
        0xe9eb6e9d26e9b96e9a06e9876e96e6e9556e93d6e9246e90b6e8f36e8da6e8c2,
        0x6e8aa6e8926e8796e8616e8496e8316e8196e8026e7ea6e7d26e7bb6e7a36e78,
        0xb6e7746e75d6e7456e72e6e7176e7006e6e96e6d26e6bb6e6a46e68d6e6776e6,
        0x606e6496e6336e61c6e6066e5f06e5d96e5c36e5ad6e5976e5816e56b6e5556e,
        0x53f6e5296e5146e4fe6e4e96e4d36e4be6e4a86e4936e47e6e4686e4536e43e6,
        0xe4296e4146e3ff6e3ea6e3d56e3c16e3ac6e3976e3836e36e6e35a6e3466e331,
        0x6e31d6e3096e2f56e2e16e2cd6e2b96e2a56e2916e27d6e2696e2566e2426e22,
        0xf6e21b6e2086e1f46e1e16e1ce6e1bb6e1a76e1946e1816e16e6e15b6e1496e1,
        0x366e1236e1106e0fe6e0eb6e0d96e0c66e0b46e0a16e08f6e07d6e06b6e0596e,
        0x0476e0356e0236e0116dfff6dfed6dfdb6dfca6dfb86dfa66df956df836df726,
        0xdf616df4f6df3e6df2d6df1c6df0b6defa6dee96ded86dec76deb66dea66de95,
        0x6de846de746de636de536de426de326de216de116de016ddf16dde16ddd16ddc,
        0x16ddb16dda16dd916dd816dd726dd626dd526dd436dd336dd246dd146dd056dc,
        0xf66dce66dcd76dcc86dcb96dcaa6dc9b6dc8c6dc7d6dc6e6dc5f6dc516dc426d,
        0xc336dc256dc166dc086dbf96dbeb6dbdd6dbce6dbc06dbb26dba46db966db886,
        0xdb7a6db6c6db5e6db506db436db356db276db1a6db0c6daff6daf16dae46dad6,
        0x6dac96dabc6daaf6daa16da946da876da7a6da6d6da616da546da476da3a6da2,
        0xd6da216da146da086d9fb6d9ef6d9e26d9d66d9ca6d9be6d9b16d9a56d9996d9,
        0x8d6d9816d9756d9696d95e6d9526d9466d93a6d92f6d9236d9186d90c6d9016d,
        0x8f56d8ea6d8df6d8d36d8c86d8bd6d8b26d8a76d89c6d8916d8866d87b6d8716,
        0xd8666d85b6d8516d8466d83b6d8316d8276d81c6d8126d8086d7fd6d7f36d7e9,
        0x6d7df6d7d56d7cb6d7c16d7b76d7ad6d7a36d79a6d7906d7866d77d6d7736d76,
        0xa6d7606d7576d74e6d7446d73b6d7326d7296d7206d7176d70e6d7056d6fc6d6,
        0xf36d6ea6d6e16d6d96d6d06d6c76d6bf6d6b66d6ae6d6a66d69d6d6956d68d6d,
        0x6856d67c6d6746d66c6d6646d65c6d6546d64d6d6456d63d6d6356d62e6d6266,
        0xd61f6d6176d6106d6086d6016d5fa6d5f26d5eb6d5e46d5dd6d5d66d5cf6d5c8,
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

private def grid := tile 149 205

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
        checkHeight grid (reachTick 149 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 205 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 205 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 205 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 205 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 205 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P205
