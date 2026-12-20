import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fd777f5777e7777d4777bc7779e7777b7775377726776f3776bc7768,
        0x077640775fa775b17756377510774ba7746077402773a17733c772d477268771,
        0xf977188771137709c7702376fa776f2876ea876e2676da276d1c76c9476c0b76,
        0xb8176af576a68769da7694b768bb7682a767987670676673765e07654c764b77,
        0x64237638e762f976263761ce76139760a37600e75f7875ee375e4e75dba75d25,
        0x75c9175bfd75b6975ad675a43759b07591e7588c757fb7576a756da7564a755b,
        0xb7552c7549e7541075383752f77526b751e075155750cb7504174fb874f3074e,
        0xa874e2274d9b74d1574c9074c0c74b8874b0574a8274a017497f748ff7487f74,
        0x800747817470374686746097458d74512744977441d743a37432a742b27423a7,
        0x41c37414d740d77406273fed73f7973f0673e9373e2173daf73d3e73cce73c5e,
        0x73bef73b8073b1273aa473a37739cb7395f738f4738897381e737b57374c736e,
        0x37367b73613735ac73546734e07347a73415733b07334c732e97328673223731,
        0xc173160730fe7309e7303e72fde72f7f72f2072ec172e6472e0672da972d4d72,
        0xcf172c9572c3a72bdf72b8472b2a72ad172a7872a1f729c77296f72917728c07,
        0x286a72813727bd7276872713726be7266a72616725c27256f7251c724ca72478,
        0x72426723d47238372333722e27229272243721f3721a47215672108720ba7206,
        0xc7201f71fd271f8571f3971eed71ea171e5671e0b71dc071d7671d2c71ce271c,
        0x9871c4f71c0671bbe71b7571b2d71ae671a9e71a5771a10719ca719837193d71,
        0x8f8718b27186d71828717e47179f7175b71717716d4716907164d7160b715c87,
        0x15867154471502714c07147f7143e713fd713bd7137d7133d712fd712bd7127e,
        0x7123f71200711c1711837114571107710c97108c7104e7101170fd570f9870f5,
        0xc70f2070ee470ea870e6c70e3170df670dbb70d8170d4670d0c70cd270c9870c,
        0x5e70c2570bec70bb370b7a70b4170b0970ad170a9870a6170a29709f1709ba70,
        0x9837094c70916708df708a9708727083d70807707d17079c7076670731706fc7,
        0x06c8706937065f7062b705f7705c37058f7055c70528704f5704c27048f7045d,
        0x7042a703f8703c5703937036270330702fe702cd7029c7026b7023a70209701d,
        0x8701a8701787014870118700e8700b870089700597002a6fffb6ffcc6ff9d6ff,
        0x6e6ff406ff126fee36feb56fe876fe5a6fe2c6fdfe6fdd16fda46fd776fd4a6f,
        0xd1d6fcf06fcc46fc976fc6b6fc3f6fc136fbe76fbbb6fb906fb646fb396fb0e6,
        0xfae36fab86fa8d6fa626fa386fa0d6f9e36f9b96f98f6f9656f93b6f9116f8e8,
        0x6f8be6f8956f86c6f8436f81a6f7f16f7c86f7a06f7776f74f6f7276f6fe6f6d,
        0x66f6af6f6876f65f6f6386f6106f5e96f5c26f59b6f5746f54d6f5266f4ff6f4,
        0xd96f4b26f48c6f4666f4406f41a6f3f46f3ce6f3a96f3836f35e6f3386f3136f,
        0x2ee6f2c96f2a46f27f6f25a6f2366f2116f1ed6f1c96f1a46f1806f15c6f1386,
        0xf1156f0f16f0cd6f0aa6f0876f0636f0406f01d6effa6efd76efb46ef926ef6f,
        0x6ef4c6ef2a6ef086eee56eec36eea16ee7f6ee5e6ee3c6ee1a6edf96edd76edb,
        0x66ed946ed736ed526ed316ed106ecef6eccf6ecae6ec8d6ec6d6ec4d6ec2c6ec,
        0x0c6ebec6ebcc6ebac6eb8c6eb6c6eb4d6eb2d6eb0e6eaee6eacf6eab06ea906e,
        0xa716ea526ea336ea156e9f66e9d76e9b96e99a6e97c6e95d6e93f6e9216e9036,
        0xe8e56e8c76e8a96e88b6e86e6e8506e8336e8156e7f86e7db6e7bd6e7a06e783,
        0x6e7666e7496e72d6e7106e6f36e6d76e6ba6e69e6e6816e6656e6496e62d6e61,
        0x16e5f56e5d96e5bd6e5a16e5866e56a6e54f6e5336e5186e4fd6e4e16e4c66e4,
        0xab6e4906e4756e45a6e4406e4256e40a6e3f06e3d56e3bb6e3a16e3866e36c6e,
        0x3526e3386e31e6e3046e2ea6e2d16e2b76e29d6e2846e26a6e2516e2376e21e6,
        0xe2056e1ec6e1d36e1ba6e1a16e1886e16f6e1566e13e6e1256e10d6e0f46e0dc,
        0x6e0c36e0ab6e0936e07b6e0636e04b6e0336e01b6e0036dfec6dfd46dfbc6dfa,
        0x56df8d6df766df5f6df476df306df196df026deeb6ded46debd6dea66de8f6de,
        0x796de626de4c6de356de1f6de086ddf26dddc6ddc56ddaf6dd996dd836dd6d6d,
        0xd576dd426dd2c6dd166dd016dceb6dcd56dcc06dcab6dc956dc806dc6b6dc566,
        0xdc416dc2c6dc176dc026dbed6dbd86dbc36dbaf6db9a6db866db716db5d6db48,
        0x6db346db206db0b6daf76dae36dacf6dabb6daa76da946da806da6c6da586da4,
        0x56da316da1e6da0a6d9f76d9e46d9d06d9bd6d9aa6d9976d9846d9716d95e6d9,
        0x4b6d9386d9266d9136d9006d8ee6d8db6d8c96d8b66d8a46d8926d87f6d86d6d,
        0x85b6d8496d8376d8256d8136d8016d7ef6d7de6d7cc6d7ba6d7a96d7976d7866,
        0xd7746d7636d7526d7406d72f6d71e6d70d6d6fc6d6eb6d6da6d6c96d6b86d6a8,
        0x6d6976d6866d6766d6656d6556d6446d6346d6236d6136d6036d5f36d5e36d5d,
        0x36d5c36d5b36d5a36d5936d5836d5736d5646d5546d5446d5356d5256d5166d5,
        0x066d4f76d4e86d4d96d4c96d4ba6d4ab6d49c6d48d6d47e6d4706d4616d4526d,
        0x4436d4356d4266d4176d4096d3fb6d3ec6d3de6d3d06d3c16d3b36d3a56d3976,
        0xd3896d37b6d36d6d35f6d3516d3436d3366d3286d31a6d30d6d2ff6d2f26d2e4,
        0x6d2d76d2ca6d2bd6d2af6d2a26d2956d2886d27b6d26e6d2616d2546d2476d23,
        0xb6d22e6d2216d2156d2086d1fc6d1ef6d1e36d1d66d1ca6d1be6d1b26d1a66d1,
        0x996d18d6d1816d1756d16a6d15e6d1526d1466d13a6d12f6d1236d1186d10c6d,
        0x1016d0f56d0ea6d0df6d0d36d0c86d0bd6d0b26d0a76d09c6d0916d0866d07b6,
        0xd0706d0666d05b6d0506d0466d03b6d0316d0266d01c6d0116d0076cffd6cff3,
        0x6cfe96cfde6cfd46cfca6cfc06cfb66cfad6cfa36cf996cf8f6cf866cf7c6cf7,
        0x36cf696cf606cf566cf4d6cf446cf3a6cf316cf286cf1f6cf166cf0d6cf046ce,
        0xfb6cef26cee96cee06ced86cecf6cec76cebe6ceb56cead6cea56ce9c6ce946c,
        0xe8c6ce836ce7b6ce736ce6b6ce636ce5b6ce536ce4b6ce446ce3c6ce346ce2d6,
        0xce256ce1d6ce166ce0e6ce076ce006cdf86cdf16cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7e6cd7,
        0x76cd716cd6b6cd656cd5e6cd586cd526cd4c6cd466cd416cd3b6cd356cd2f6cd,
        0x2a6cd246cd1e6cd196cd136cd0e6cd096cd036ccfe6ccf96ccf46ccef6ccea6c,
        0xce56cce06ccdb6ccd66ccd16cccc6ccc86ccc36ccbe6ccba6ccb56ccb16ccad6,
        0xcca86cca46cca06cc9c6cc986cc946cc906cc8c6cc886cc846cc806cc7c6cc79,
        0x6cc756cc716cc6e6cc6a6cc676cc646cc606cc5d6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc426cc406cc3d6cc3a6cc386cc356cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc0a6cc086cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777ff777f9777ee777de777c8777ad7778c777677773c7770c776d87769e7766,
        0x07761d775d57758a77539774e57748d77431773d17736e773087729e77230771,
        0xc07714d770d87705f76fe476f6776ee876e6776de476d5f76cd876c5076bc676,
        0xb3b76aae76a21769927690376872767e17674f766bc7662976595765017646d7,
        0x63d876343762ae7621876183760ee7605875fc375f2e75e9975e0475d6f75cdb,
        0x75c4675bb375b1f75a8c759f975967758d575843757b27572275692756027557,
        0x3754e575457753c97533d752b0752257519a7510f7508674ffc74f7474eec74e,
        0x6574dde74d5874cd374c4e74bca74b4674ac374a41749c07493f748bf7483f74,
        0x7c074742746c474647745cb7454f744d474459743e074366742ee74276741ff7,
        0x4188741127409c7402773fb373f3f73ecc73e5a73de873d7773d0673c9673c26,
        0x73bb773b4973adb73a6e73a017399573929738be73853737e97378073717736a,
        0xf73647735e07357973512734ad73447733e27337e7331a732b773254731f2731,
        0x907312f730ce7306e7300e72fae72f4f72ef172e9272e3572dd872d7b72d1e72,
        0xcc372c6772c0c72bb272b5772afe72aa472a4b729f37299b72943728ec728957,
        0x283e727e8727937273d726e87269472640725ec7259972545724f3724a17244f,
        0x723fd723ac7235b7230a722ba7226a7221b721cc7217d7212f720e1720937204,
        0x571ff871fab71f5f71f1371ec771e7b71e3071de571d9b71d5171d0771cbd71c,
        0x7471c2b71be271b9971b5171b0971ac271a7b71a34719ed719a6719607191a71,
        0x8d5718907184b71806717c17177d71739716f5716b27166f7162c715e9715a77,
        0x156571523714e1714a07145f7141e713dd7139d7135d7131d712dd7129e7125e,
        0x7121f711e1711a27116471126710e8710aa7106d7103070ff370fb670f7a70f3,
        0xe70f0270ec670e8a70e4f70e1470dd970d9e70d6370d2970cef70cb570c7b70c,
        0x4270c0870bcf70b9670b5d70b2570aed70ab470a7d70a4570a0d709d67099f70,
        0x96870931708fa708c47088e7085770822707ec707b6707817074c70717706e27,
        0x06ad706797064570611705dd705a970575705427050f704db704a97047670443,
        0x70411703df703ac7037a7034970317702e6702b4702837025270221701f1701c,
        0x070190701607013070100700d0700a07007170042700126ffe36ffb46ff866ff,
        0x576ff296fefa6fecc6fe9e6fe706fe436fe156fde86fdba6fd8d6fd606fd336f,
        0xd076fcda6fcae6fc816fc556fc296fbfd6fbd16fba66fb7a6fb4f6fb236faf86,
        0xfacd6faa26fa786fa4d6fa236f9f86f9ce6f9a46f97a6f9506f9266f8fd6f8d3,
        0x6f8aa6f8806f8576f82e6f8056f7dd6f7b46f78b6f7636f73b6f7136f6ea6f6c,
        0x36f69b6f6736f64b6f6246f5fd6f5d56f5ae6f5876f5606f5396f5136f4ec6f4,
        0xc66f49f6f4796f4536f42d6f4076f3e16f3bb6f3966f3706f34b6f3266f3006f,
        0x2db6f2b66f2926f26d6f2486f2246f1ff6f1db6f1b76f1926f16e6f14a6f1276,
        0xf1036f0df6f0bc6f0986f0756f0526f02e6f00b6efe96efc66efa36ef806ef5e,
        0x6ef3b6ef196eef76eed46eeb26ee906ee6e6ee4d6ee2b6ee096ede86edc66eda,
        0x56ed846ed636ed426ed216ed006ecdf6ecbe6ec9e6ec7d6ec5d6ec3c6ec1c6eb,
        0xfc6ebdc6ebbc6eb9c6eb7c6eb5c6eb3d6eb1d6eafe6eade6eabf6eaa06ea816e,
        0xa626ea436ea246ea056e9e66e9c86e9a96e98b6e96c6e94e6e9306e9126e8f46,
        0xe8d66e8b86e89a6e87c6e85f6e8416e8246e8066e7e96e7cc6e7af6e7926e775,
        0x6e7586e73b6e71e6e7016e6e56e6c86e6ac6e6906e6736e6576e63b6e61f6e60,
        0x36e5e76e5cb6e5af6e5946e5786e55c6e5416e5266e50a6e4ef6e4d46e4b96e4,
        0x9e6e4836e4686e44d6e4326e4186e3fd6e3e36e3c86e3ae6e3946e3796e35f6e,
        0x3456e32b6e3116e2f76e2dd6e2c46e2aa6e2906e2776e25e6e2446e22b6e2126,
        0xe1f86e1df6e1c66e1ad6e1946e17c6e1636e14a6e1316e1196e1006e0e86e0d0,
        0x6e0b76e09f6e0876e06f6e0576e03f6e0276e00f6dff76dfe06dfc86dfb16df9,
        0x96df826df6a6df536df3c6df256df0d6def66dedf6dec86deb26de9b6de846de,
        0x6d6de576de406de2a6de136ddfd6dde76ddd16ddba6dda46dd8e6dd786dd626d,
        0xd4d6dd376dd216dd0b6dcf66dce06dccb6dcb56dca06dc8b6dc756dc606dc4b6,
        0xdc366dc216dc0c6dbf76dbe26dbce6dbb96dba46db906db7b6db676db526db3e,
        0x6db2a6db166db016daed6dad96dac56dab16da9d6da8a6da766da626da4f6da3,
        0xb6da276da146da016d9ed6d9da6d9c76d9b46d9a06d98d6d97a6d9676d9556d9,
        0x426d92f6d91c6d90a6d8f76d8e46d8d26d8bf6d8ad6d89b6d8886d8766d8646d,
        0x8526d8406d82e6d81c6d80a6d7f86d7e66d7d56d7c36d7b26d7a06d78e6d77d6,
        0xd76c6d75a6d7496d7386d7276d7166d7046d6f36d6e26d6d26d6c16d6b06d69f,
        0x6d68f6d67e6d66d6d65d6d64c6d63c6d62c6d61b6d60b6d5fb6d5eb6d5db6d5c,
        0xb6d5bb6d5ab6d59b6d58b6d57b6d56b6d55c6d54c6d53d6d52d6d51e6d50e6d4,
        0xff6d4f06d4e06d4d16d4c26d4b36d4a46d4956d4866d4776d4686d4596d44b6d,
        0x43c6d42d6d41f6d4106d4026d3f36d3e56d3d76d3c86d3ba6d3ac6d39e6d3906,
        0xd3826d3746d3666d3586d34a6d33d6d32f6d3216d3146d3066d2f96d2eb6d2de,
        0x6d2d06d2c36d2b66d2a96d29c6d28f6d2816d2756d2686d25b6d24e6d2416d23,
        0x46d2286d21b6d20e6d2026d1f56d1e96d1dd6d1d06d1c46d1b86d1ac6d19f6d1,
        0x936d1876d17b6d16f6d1646d1586d14c6d1406d1356d1296d11d6d1126d1066d,
        0x0fb6d0f06d0e46d0d96d0ce6d0c36d0b76d0ac6d0a16d0966d08b6d0816d0766,
        0xd06b6d0606d0566d04b6d0406d0366d02b6d0216d0176d00c6d0026cff86cfee,
        0x6cfe36cfd96cfcf6cfc56cfbb6cfb26cfa86cf9e6cf946cf8b6cf816cf776cf6,
        0xe6cf646cf5b6cf526cf486cf3f6cf366cf2d6cf236cf1a6cf116cf086ceff6ce,
        0xf66ceee6cee56cedc6ced36cecb6cec26ceba6ceb16cea96cea06ce986ce906c,
        0xe886ce7f6ce776ce6f6ce676ce5f6ce576ce4f6ce486ce406ce386ce306ce296,
        0xce216ce1a6ce126ce0b6ce036cdfc6cdf56cdee6cde66cddf6cdd86cdd16cdca,
        0x6cdc36cdbc6cdb66cdaf6cda86cda16cd9b6cd946cd8e6cd876cd816cd7a6cd7,
        0x46cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3e6cd386cd326cd2c6cd,
        0x276cd216cd1c6cd166cd116cd0b6cd066cd016ccfb6ccf66ccf16ccec6cce76c,
        0xce26ccdd6ccd86ccd36cccf6ccca6ccc56ccc16ccbc6ccb86ccb36ccaf6ccaa6,
        0xcca66cca26cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc826cc7e6cc7b6cc77,
        0x6cc736cc706cc6c6cc696cc656cc626cc5f6cc5c6cc586cc556cc526cc4f6cc4,
        0xc6cc496cc476cc446cc416cc3e6cc3c6cc396cc376cc346cc326cc2f6cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc146c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 190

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
        checkHeight grid (reachTick 147 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 190 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 190 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 190 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 190 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 190 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 190 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P190
