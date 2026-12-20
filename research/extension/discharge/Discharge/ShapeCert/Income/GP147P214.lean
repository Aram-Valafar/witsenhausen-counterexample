import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7c77d71e7d60d7d49e7d2de7d0e47cead7cc557c9e07c7587c4c47c23,
        0x17bf9d7bd0d7ba837b8067b5937b32e7b0d57ae887ac497aa1a7a7f67a5df7a3,
        0xd57a1d879fe779e0279c2779a5879894796da7952979383791e47905078ec478,
        0xd3f78bc378a4e788e17877a7861b784c27836f78223780dc77f9b77e6077d2a7,
        0x7bf977ace779a777885777677764e77539774297731c772147710f7700e76f11,
        0x76e1776d2076c2d76b3d76a5176967768817679d766bc765de765037642a7635,
        0x476280761b0760e17601575f4b75e8375dbe75cfa75c3975b7a75abd75a01759,
        0x4875891757dc7572875676755c6755187546b753c0753177526f751c97512475,
        0x08174fe074f3f74ea174e0374d6774ccd74c3374b9b74b0574a6f749db749487,
        0x48b77482674797747087467b745ef74564744db74452743ca74344742be74239,
        0x741b674133740b17403173fb173f3273eb473e3773dbb73d3f73cc573c4b73bd,
        0x273b5a73ae373a6d739f7739827390e7389b73829737b773746736d673666735,
        0xf7735897351b734af73442733d77336c733027329873230731c773160730f973,
        0x0927302c72fc772f6272efe72e9b72e3872dd672d7472d1372cb272c5272bf27,
        0x2b9372b3472ad672a7972a1c729bf7296372907728ac72852727f77279e72745,
        0x726ec726947263c725e47258d72537724e17248b72436723e17238d72339722e,
        0x5722927223f721ed7219b7214a720f9720a8720577200771fb871f6971f1a71e,
        0xcb71e7d71e2f71de271d9571d4871cfc71cb071c6471c1971bce71b8371b3971,
        0xaef71aa571a5c71a13719ca7198271939718f2718aa718637181c717d67178f7,
        0x174971704716be7167971635715f0715ac7156871524714e17149e7145b71418,
        0x713d6713947135271311712d07128f7124e7120e711cd7118e7114e7110e710c,
        0xf71090710527101370fd570f9770f5970f1c70edf70ea270e6570e2870dec70d,
        0xb070d7470d3870cfd70cc270c8770c4c70c1170bd770b9d70b6370b2970af070,
        0xab770a7d70a4570a0c709d47099b709637092b708f4708bc708857084e708177,
        0x07e1707aa707747073e70708706d27069d7066770632705fd705c8705947055f,
        0x7052b704f7704c3704907045c70429703f5703c2703907035d7032a702f8702c,
        0x6702947026270231701ff701ce7019d7016c7013b7010a700d9700a970079700,
        0x49700196ffe96ffba6ff8a6ff5b6ff2c6fefd6fece6fe9f6fe716fe436fe146f,
        0xde66fdb86fd8b6fd5d6fd2f6fd026fcd56fca86fc7b6fc4e6fc216fbf56fbc96,
        0xfb9c6fb706fb446fb196faed6fac16fa966fa6b6fa3f6fa146f9ea6f9bf6f994,
        0x6f96a6f93f6f9156f8eb6f8c16f8976f86e6f8446f81b6f7f16f7c86f79f6f77,
        0x66f74d6f7246f6fc6f6d36f6ab6f6836f65b6f6336f60b6f5e36f5bb6f5946f5,
        0x6c6f5456f51e6f4f76f4d06f4a96f4826f45c6f4356f40f6f3e96f3c36f39d6f,
        0x3776f3516f32b6f3066f2e06f2bb6f2956f2706f24b6f2266f2016f1dd6f1b86,
        0xf1946f16f6f14b6f1276f1026f0de6f0bb6f0976f0736f04f6f02c6f0096efe5,
        0x6efc26ef9f6ef7c6ef596ef366ef146eef16eecf6eeac6ee8a6ee686ee466ee2,
        0x46ee026ede06edbe6ed9d6ed7b6ed5a6ed386ed176ecf66ecd56ecb46ec936ec,
        0x726ec516ec316ec106ebf06ebcf6ebaf6eb8f6eb6f6eb4f6eb2f6eb0f6eaf06e,
        0xad06eab16ea916ea726ea526ea336ea146e9f56e9d66e9b76e9996e97a6e95b6,
        0xe93d6e91e6e9006e8e26e8c46e8a66e8886e86a6e84c6e82e6e8106e7f36e7d5,
        0x6e7b86e79b6e77d6e7606e7436e7266e7096e6ec6e6cf6e6b36e6966e67a6e65,
        0xd6e6416e6246e6086e5ec6e5d06e5b46e5986e57c6e5606e5456e5296e50e6e4,
        0xf26e4d76e4bb6e4a06e4856e46a6e44f6e4346e4196e3fe6e3e46e3c96e3ae6e,
        0x3946e37a6e35f6e3456e32b6e3116e2f76e2dd6e2c36e2a96e28f6e2756e25c6,
        0xe2426e2296e20f6e1f66e1dd6e1c36e1aa6e1916e1786e15f6e1466e12e6e115,
        0x6e0fc6e0e46e0cb6e0b36e09a6e0826e06a6e0526e0396e0216e0096dff16dfd,
        0xa6dfc26dfaa6df936df7b6df636df4c6df356df1d6df066deef6ded86dec16de,
        0xaa6de936de7c6de656de4e6de386de216de0b6ddf46ddde6ddc76ddb16dd9b6d,
        0xd856dd6f6dd596dd436dd2d6dd176dd016dceb6dcd66dcc06dcab6dc956dc806,
        0xdc6a6dc556dc406dc2b6dc166dc016dbec6dbd76dbc26dbad6db986db846db6f,
        0x6db5b6db466db326db1d6db096daf56dae16dacc6dab86daa46da906da7c6da6,
        0x96da556da416da2d6da1a6da066d9f36d9df6d9cc6d9b96d9a56d9926d97f6d9,
        0x6c6d9596d9466d9336d9206d90e6d8fb6d8e86d8d66d8c36d8b06d89e6d88c6d,
        0x8796d8676d8556d8436d8316d81e6d80c6d7fb6d7e96d7d76d7c56d7b36d7a26,
        0xd7906d77f6d76d6d75c6d74a6d7396d7286d7166d7056d6f46d6e36d6d26d6c1,
        0x6d6b06d69f6d68f6d67e6d66d6d65d6d64c6d63c6d62b6d61b6d60a6d5fa6d5e,
        0xa6d5da6d5ca6d5b96d5a96d59a6d58a6d57a6d56a6d55a6d54a6d53b6d52b6d5,
        0x1c6d50c6d4fd6d4ed6d4de6d4cf6d4c06d4b06d4a16d4926d4836d4746d4656d,
        0x4576d4486d4396d42a6d41c6d40d6d3ff6d3f06d3e26d3d36d3c56d3b76d3a86,
        0xd39a6d38c6d37e6d3706d3626d3546d3466d3396d32b6d31d6d30f6d3026d2f4,
        0x6d2e76d2d96d2cc6d2bf6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d22f6d2236d2166d2096d1fd6d1f06d1e46d1d76d1cb6d1bf6d1b26d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13a6d12f6d1236d1176d,
        0x10c6d1006d0f56d0ea6d0de6d0d36d0c86d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0656d05a6d04f6d0456d03a6d02f6d0256d01a6d0106d0066cffb,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8d6cf846cf7,
        0xa6cf716cf676cf5e6cf546cf4b6cf416cf386cf2f6cf266cf1d6cf136cf0a6cf,
        0x016cef86cef06cee76cede6ced56cecd6cec46cebb6ceb36ceaa6cea26ce9a6c,
        0xe916ce896ce816ce796ce706ce686ce606ce586ce506ce496ce416ce396ce316,
        0xce2a6ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd1,
        0x6cdca6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3d6cd386cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf16cceb6c,
        0xce66cce16ccdd6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7e37d7727d6947d5537d3bb7d1dd7cfc37cd7b7cb147c8957c6077c3747c0e,
        0x07be4e7bbc17b93e7b6c67b45b7b1fc7afa97ad637ab2d7a9037a6e67a4d67a2,
        0xd37a0dc79ef179d1179b3c79973797b4795ff79453792b17911878f8778dff78,
        0xc7f78b07789957882b786c97856d78417782c77817e7803a77efc77dc477c907,
        0x7b6277a3977915777f5776da775c3774b0773a277297771917708e76f8e76e93,
        0x76d9b76ca676bb476ac6769db768f37680e7672c7664c7657076496763be762e,
        0xa76217761487607a75faf75ee675e2075d5b75c9975bd975b1b75a5f759a4758,
        0xec7583675781756cf7561e7556f754c1754157536b752c37521c75176750d275,
        0x03074f8f74ef074e5274db574d1a74c8074be774b5074aba74a2574991748ff7,
        0x486e747de7474f746c274635745aa7451f744967440e74387743017427b741f7,
        0x74174740f27407173ff173f7173ef373e7573df973d7d73d0273c8873c0f73b9,
        0x673b1f73aa873a32739bd73948738d573862737f07377e7370e7369e7362e735,
        0xc073552734e5734787340d733a173337732cd73264731fb731937312c730c573,
        0x05f72ffa72f9572f3072ecd72e6972e0772da572d4372ce272c8272c2272bc27,
        0x2b6372b0572aa772a4a729ed7299172935728da7287f72824727cb7277172718,
        0x726c07266872610725b9725627250c724b6724607240b723b7723637230f722b,
        0xc7226972216721c47217272121720d0720807202f71fe071f9071f4171ef271e,
        0xa471e5671e0871dbb71d6e71d2271cd671c8a71c3e71bf371ba871b5e71b1471,
        0xaca71a8071a37719ee719a67195d71915718ce7188771840717f9717b27176c7,
        0x1727716e17169c7165771612715ce7158a7154671503714bf7147c7143a713f7,
        0x713b57137371332712f0712af7126e7122e711ee711ad7116e7112e710ef710b,
        0x0710717103270ff470fb670f7870f3b70efd70ec070e8370e4670e0a70dce70d,
        0x9270d5670d1b70cdf70ca470c6970c2f70bf470bba70b8070b4670b0d70ad370,
        0xa9a70a6170a28709f0709b77097f7094770910708d8708a17086a70833707fc7,
        0x07c57078f7075970723706ed706b7706827064d70618705e3705ae7057a70545,
        0x70511704dd704a970476704427040f703dc703a9703767034470311702df702a,
        0xd7027b7024970218701e6701b5701847015370122700f2700c17009170061700,
        0x31700016ffd16ffa26ff736ff436ff146fee56feb76fe886fe5a6fe2b6fdfd6f,
        0xdcf6fda16fd746fd466fd196fceb6fcbe6fc916fc646fc386fc0b6fbdf6fbb26,
        0xfb866fb5a6fb2e6fb036fad76faac6fa806fa556fa2a6f9ff6f9d46f9aa6f97f,
        0x6f9556f92a6f9006f8d66f8ac6f8826f8596f82f6f8066f7dd6f7b36f78a6f76,
        0x26f7396f7106f6e86f6bf6f6976f66f6f6476f61f6f5f76f5cf6f5a86f5806f5,
        0x596f5326f50a6f4e36f4bd6f4966f46f6f4496f4226f3fc6f3d66f3b06f38a6f,
        0x3646f33e6f3186f2f36f2cd6f2a86f2836f25e6f2396f2146f1ef6f1ca6f1a66,
        0xf1816f15d6f1396f1146f0f06f0cc6f0a96f0856f0616f03e6f01a6eff76efd4,
        0x6efb16ef8e6ef6b6ef486ef256ef026eee06eebd6ee9b6ee796ee576ee356ee1,
        0x36edf16edcf6edad6ed8c6ed6a6ed496ed286ed066ece56ecc46eca36ec826ec,
        0x626ec416ec206ec006ebe06ebbf6eb9f6eb7f6eb5f6eb3f6eb1f6eb006eae06e,
        0xac06eaa16ea816ea626ea436ea246ea056e9e66e9c76e9a86e9896e96b6e94c6,
        0xe92e6e90f6e8f16e8d36e8b56e8976e8796e85b6e83d6e81f6e8026e7e46e7c7,
        0x6e7a96e78c6e76f6e7526e7356e7186e6fb6e6de6e6c16e6a46e6886e66b6e64,
        0xf6e6336e6166e5fa6e5de6e5c26e5a66e58a6e56e6e5536e5376e51b6e5006e4,
        0xe46e4c96e4ae6e4936e4786e45c6e4426e4276e40c6e3f16e3d66e3bc6e3a16e,
        0x3876e36c6e3526e3386e31e6e3046e2ea6e2d06e2b66e29c6e2826e2686e24f6,
        0xe2356e21c6e2036e1e96e1d06e1b76e19e6e1856e16c6e1536e13a6e1216e109,
        0x6e0f06e0d76e0bf6e0a66e08e6e0766e05e6e0456e02d6e0156dffd6dfe66dfc,
        0xe6dfb66df9e6df876df6f6df586df406df296df126defa6dee36decc6deb56de,
        0x9e6de876de716de5a6de436de2c6de166ddff6dde96ddd36ddbc6dda66dd906d,
        0xd7a6dd646dd4e6dd386dd226dd0c6dcf66dce16dccb6dcb56dca06dc8a6dc756,
        0xdc606dc4b6dc356dc206dc0b6dbf66dbe16dbcc6dbb86dba36db8e6db796db65,
        0x6db506db3c6db276db136daff6daeb6dad66dac26daae6da9a6da866da736da5,
        0xf6da4b6da376da246da106d9fd6d9e96d9d66d9c26d9af6d99c6d9896d9766d9,
        0x636d9506d93d6d92a6d9176d9046d8f16d8df6d8cc6d8ba6d8a76d8956d8826d,
        0x8706d85e6d84c6d83a6d8276d8156d8046d7f26d7e06d7ce6d7bc6d7ab6d7996,
        0xd7876d7766d7646d7536d7426d7306d71f6d70e6d6fd6d6ec6d6db6d6ca6d6b9,
        0x6d6a86d6976d6866d6766d6656d6546d6446d6336d6236d6136d6026d5f26d5e,
        0x26d5d26d5c26d5b16d5a16d5926d5826d5726d5626d5526d5436d5336d5236d5,
        0x146d5056d4f56d4e66d4d66d4c76d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x44f6d4406d4326d4236d4146d4066d3f76d3e96d3da6d3cc6d3be6d3b06d3a16,
        0xd3936d3856d3776d3696d35b6d34d6d33f6d3326d3246d3166d3096d2fb6d2ee,
        0x6d2e06d2d36d2c56d2b86d2ab6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x26d2366d2296d21c6d2106d2036d1f66d1ea6d1dd6d1d16d1c56d1b86d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1406d1356d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf926cf896cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce746ce6c6ce646ce5c6ce546ce4c6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8a6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd186cd136cd0e6cd086cd036ccfe6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 214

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
        checkHeight grid (reachTick 147 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 214 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 214 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 214 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 214 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 214 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 214 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 214 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P214
