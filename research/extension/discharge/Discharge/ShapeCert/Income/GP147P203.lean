import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abf27abca7ab867ab287aab27aa257a97f7a8c67a7f97a71a7a62a7a52,
        0xd7a4217a30a7a1e87a0bf79f8d79e5679d1a79bd879a957994f79807796be795,
        0x757942c792e47919d7905778f1378dd178c9178b5478a1a788e1787ac7867b78,
        0x54b78420782f7781d1780af77f9077e7477d5b77c4577b3377a24779187780e7,
        0x77087760577505774087730e77217771227703076f4176e5576d6b76c8476ba0,
        0x76abe769de76901768277674e76678765a5764d376404763377626c761a3760d,
        0xc7601775f5475e9375dd475d1775c5b75ba275aea75a3475980758cd7581c757,
        0x6d756bf7561375568754bf7541775371752cd7522a75188750e77504874fab74,
        0xf0e74e7374dda74d4174caa74c1474b7f74aeb74a59749c774937748a87481a7,
        0x478d7470274677745ed74564744dd74456743d07434c742c874245741c374142,
        0x740c27404373fc573f4873ecb73e4f73dd473d5a73ce173c6973bf173b7b73b0,
        0x473a8f73a1b739a773934738c273850737df7376f737007369173623735b6735,
        0x49734dd73471734077339d73333732ca73262731fa731937312d730c77306272,
        0xffd72f9972f3572ed272e7072e0e72dad72d4c72cec72c8c72c2d72bce72b707,
        0x2b1272ab572a58729fc729a072945728ea7288f72836727dc727837272b726d3,
        0x7267b72624725cd7257772521724cc7247772422723ce7237a72327722d47228,
        0x17222f721dd7218c7213b720ea7209a7204a71ffa71fab71f5d71f0e71ec071e,
        0x7271e2571dd871d8b71d3f71cf371ca871c5c71c1171bc771b7c71b3371ae971,
        0xaa071a5771a0e719c67197d71936718ee718a7718607181a717d47178e717487,
        0x1703716be7167971634715f0715ac7156871525714e27149f7145d7141a713d8,
        0x713967135571314712d3712927125171211711d1711927115271113710d47109,
        0x5710577101870fda70f9d70f5f70f2270ee570ea870e6b70e2f70df370db770d,
        0x7b70d4070d0470cc970c8e70c5470c1970bdf70ba570b6c70b3270af970ac070,
        0xa8770a4e70a15709dd709a57096d70935708fe708c67088f7085870822707eb7,
        0x07b57077f7074970713706dd706a8706737063e70609705d4705a07056b70537,
        0x70503704cf7049c704687043570402703cf7039c7036a7033770305702d3702a,
        0x17026f7023e7020c701db701aa701797014870118700e7700b77008770057700,
        0x276fff76ffc86ff986ff696ff3a6ff0b6fedc6feae6fe7f6fe516fe236fdf56f,
        0xdc76fd996fd6c6fd3e6fd116fce46fcb76fc8a6fc5d6fc316fc046fbd86fbac6,
        0xfb806fb546fb286fafc6fad16faa56fa7a6fa4f6fa246f9f96f9cf6f9a46f97a,
        0x6f94f6f9256f8fb6f8d16f8a76f87e6f8546f82b6f8016f7d86f7af6f7866f75,
        0xd6f7356f70c6f6e46f6bb6f6936f66b6f6436f61b6f5f36f5cc6f5a46f57d6f5,
        0x566f52e6f5076f4e06f4ba6f4936f46c6f4466f4206f3f96f3d36f3ad6f3876f,
        0x3616f33c6f3166f2f16f2cb6f2a66f2816f25c6f2376f2126f1ed6f1c96f1a46,
        0xf1806f15c6f1376f1136f0ef6f0cb6f0a86f0846f0606f03d6f0196eff66efd3,
        0x6efb06ef8d6ef6a6ef476ef256ef026eee06eebd6ee9b6ee796ee576ee356ee1,
        0x36edf16edcf6edad6ed8c6ed6a6ed496ed286ed076ece66ecc56eca46ec836ec,
        0x626ec426ec216ec016ebe06ebc06eba06eb806eb606eb406eb206eb016eae16e,
        0xac16eaa26ea836ea636ea446ea256ea066e9e76e9c86e9a96e98b6e96c6e94e6,
        0xe92f6e9116e8f36e8d56e8b66e8986e87b6e85d6e83f6e8216e8046e7e66e7c9,
        0x6e7ab6e78e6e7716e7546e7376e71a6e6fd6e6e06e6c36e6a76e68a6e66e6e65,
        0x16e6356e6196e5fd6e5e16e5c56e5a96e58d6e5716e5556e53a6e51e6e5036e4,
        0xe76e4cc6e4b16e4956e47a6e45f6e4446e42a6e40f6e3f46e3d96e3bf6e3a46e,
        0x38a6e36f6e3556e33b6e3216e3076e2ed6e2d36e2b96e29f6e2856e26c6e2526,
        0xe2396e21f6e2066e1ed6e1d36e1ba6e1a16e1886e16f6e1566e13d6e1256e10c,
        0x6e0f36e0db6e0c26e0aa6e0926e0796e0616e0496e0316e0196e0016dfe96dfd,
        0x16dfba6dfa26df8b6df736df5c6df446df2d6df166defe6dee76ded06deb96de,
        0xa26de8b6de746de5e6de476de306de1a6de036dded6ddd76ddc06ddaa6dd946d,
        0xd7e6dd686dd526dd3c6dd266dd106dcfa6dce56dccf6dcba6dca46dc8f6dc796,
        0xdc646dc4f6dc3a6dc246dc0f6dbfa6dbe56dbd16dbbc6dba76db926db7e6db69,
        0x6db556db406db2c6db176db036daef6dadb6dac76dab36da9f6da8b6da776da6,
        0x36da4f6da3c6da286da146da016d9ee6d9da6d9c76d9b46d9a06d98d6d97a6d9,
        0x676d9546d9416d92e6d91b6d9096d8f66d8e36d8d16d8be6d8ac6d8996d8876d,
        0x8756d8626d8506d83e6d82c6d81a6d8086d7f66d7e46d7d26d7c16d7af6d79d6,
        0xd78c6d77a6d7696d7576d7466d7356d7246d7126d7016d6f06d6df6d6ce6d6bd,
        0x6d6ac6d69c6d68b6d67a6d6696d6596d6486d6386d6276d6176d6076d5f66d5e,
        0x66d5d66d5c66d5b66d5a66d5966d5866d5766d5676d5576d5476d5386d5286d5,
        0x186d5096d4fa6d4ea6d4db6d4cc6d4bc6d4ad6d49e6d48f6d4806d4716d4626d,
        0x4546d4456d4366d4276d4196d40a6d3fc6d3ed6d3df6d3d16d3c26d3b46d3a66,
        0xd3986d38a6d37b6d36d6d3606d3526d3446d3366d3286d31b6d30d6d2ff6d2f2,
        0x6d2e46d2d76d2ca6d2bc6d2af6d2a26d2956d2876d27a6d26d6d2606d2546d24,
        0x76d23a6d22d6d2206d2146d2076d1fb6d1ee6d1e26d1d56d1c96d1bd6d1b06d1,
        0xa46d1986d18c6d1806d1746d1686d15c6d1506d1446d1396d12d6d1216d1166d,
        0x10a6d0ff6d0f36d0e86d0dd6d0d16d0c66d0bb6d0b06d0a56d09a6d08f6d0846,
        0xd0796d06e6d0636d0586d04e6d0436d0386d02e6d0236d0196d00f6d0046cffa,
        0x6cff06cfe66cfdc6cfd16cfc76cfbd6cfb46cfaa6cfa06cf966cf8c6cf836cf7,
        0x96cf6f6cf666cf5c6cf536cf4a6cf406cf376cf2e6cf256cf1b6cf126cf096cf,
        0x006cef86ceef6cee66cedd6ced46cecc6cec36ceba6ceb26cea96cea16ce996c,
        0xe906ce886ce806ce786ce706ce686ce606ce586ce506ce486ce406ce386ce316,
        0xce296ce216ce1a6ce126ce0b6ce036cdfc6cdf56cded6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdae6cda86cda16cd9a6cd946cd8d6cd876cd806cd7,
        0xa6cd746cd6d6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd316cd,
        0x2c6cd266cd206cd1b6cd156cd106cd0a6cd056cd006ccfb6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd36ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf97abde7aba87ab577aaed7aa6b7a9d27a9227a85f7a7897a6a17a5aa7a4a,
        0x67a3957a2787a1527a02579ef079db779c7879b35799f0798aa7976179618794,
        0xcf793867923f790f878fb378e7078d3078bf178ab57897c7884578712785e278,
        0x4b47838a782637813f7801e77f0177de677ccf77bbb77aaa7799d778927778a7,
        0x768677584774867738a772917719b770a876fb876eca76ddf76cf776c1176b2e,
        0x76a4d7696f76893767ba766e37660e7653b7646b7639d762d1762077613f7607,
        0x975fb575ef375e3375d7575cb875bfe75b4575a8e759d97592675874757c4757,
        0x1575668755bd755137546b753c47531f7527b751d8751377509874ff974f5c74,
        0xec074e2674d8d74cf574c5e74bc974b3574aa274a107497f748ef74861747d37,
        0x4747746bc74632745a97452074499744137438e7430a74286742047418374102,
        0x740837400473f8673f0973e8d73e1273d9773d1e73ca573c2d73bb673b3f73ac,
        0xa73a55739e17396d738fb7388973818737a773737736c87365a735ec7357f735,
        0x13734a77343c733d273368732ff732967322e731c773160730fa730947302f72,
        0xfcb72f6772f0472ea172e3f72ddd72d7c72d1c72cbc72c5c72bfd72b9f72b417,
        0x2ae372a8672a2a729ce7297272917728bd7286272809727b072757726ff726a7,
        0x7264f725f8725a27254c724f6724a17244c723f8723a472350722fd722aa7225,
        0x872206721b47216372112720c2720727202271fd371f8471f3571ee771e9971e,
        0x4c71dff71db271d6571d1971ccd71c8271c3771bec71ba271b5771b0e71ac471,
        0xa7b71a32719ea719a17195a71912718cb718847183d717f7717b17176b717257,
        0x16e07169b7165671612715ce7158a7154771503714c07147e7143b713f9713b7,
        0x7137671334712f3712b27127271231711f1711b17117271132710f3710b47107,
        0x67103870ff970fbb70f7e70f4070f0370ec670e8a70e4d70e1170dd570d9970d,
        0x5d70d2270ce770cac70c7170c3770bfc70bc270b8870b4f70b1570adc70aa370,
        0xa6a70a32709f9709c170989709517091a708e2708ab708747083d70806707d07,
        0x079a707647072e706f8706c37068d7065870623705ee705ba70585705517051d,
        0x704e9704b6704827044f7041b703e8703b670383703507031e702ec702ba7028,
        0x87025670225701f4701c2701917016170130700ff700cf7009f7006f7003f700,
        0x0f6ffdf6ffb06ff816ff526ff236fef46fec56fe976fe686fe3a6fe0c6fdde6f,
        0xdb06fd826fd556fd286fcfa6fccd6fca06fc746fc476fc1a6fbee6fbc26fb966,
        0xfb6a6fb3e6fb126fae66fabb6fa906fa656fa3a6fa0f6f9e46f9b96f98f6f964,
        0x6f93a6f9106f8e66f8bc6f8926f8696f83f6f8166f7ed6f7c36f79b6f7726f74,
        0x96f7206f6f86f6cf6f6a76f67f6f6576f62f6f6076f5e06f5b86f5916f5696f5,
        0x426f51b6f4f46f4cd6f4a66f4806f4596f4336f40c6f3e66f3c06f39a6f3746f,
        0x34f6f3296f3036f2de6f2b96f2946f26e6f2496f2256f2006f1db6f1b76f1926,
        0xf16e6f1496f1256f1016f0dd6f0b96f0966f0726f04f6f02b6f0086efe56efc1,
        0x6ef9e6ef7b6ef596ef366ef136eef16eece6eeac6ee8a6ee686ee466ee246ee0,
        0x26ede06edbe6ed9d6ed7b6ed5a6ed386ed176ecf66ecd56ecb46ec936ec736ec,
        0x526ec316ec116ebf16ebd06ebb06eb906eb706eb506eb306eb106eaf16ead16e,
        0xab26ea926ea736ea546ea356ea166e9f76e9d86e9b96e99a6e97b6e95d6e93e6,
        0xe9206e9026e8e46e8c56e8a76e8896e86c6e84e6e8306e8126e7f56e7d76e7ba,
        0x6e79d6e77f6e7626e7456e7286e70b6e6ef6e6d26e6b56e6996e67c6e6606e64,
        0x36e6276e60b6e5ef6e5d36e5b76e59b6e57f6e5636e5476e52c6e5106e4f56e4,
        0xda6e4be6e4a36e4886e46d6e4526e4376e41c6e4016e3e76e3cc6e3b16e3976e,
        0x37d6e3626e3486e32e6e3146e2fa6e2e06e2c66e2ac6e2926e2796e25f6e2456,
        0xe22c6e2136e1f96e1e06e1c76e1ae6e1956e17c6e1636e14a6e1316e1186e100,
        0x6e0e76e0cf6e0b66e09e6e0866e06d6e0556e03d6e0256e00d6dff56dfdd6dfc,
        0x66dfae6df966df7f6df676df506df386df216df0a6def36dedc6dec56deae6de,
        0x976de806de696de526de3c6de256de0f6ddf86dde26ddcb6ddb56dd9f6dd896d,
        0xd736dd5d6dd476dd316dd1b6dd056dcf06dcda6dcc46dcaf6dc996dc846dc6f6,
        0xdc596dc446dc2f6dc1a6dc056dbf06dbdb6dbc66dbb16db9d6db886db736db5f,
        0x6db4a6db366db226db0d6daf96dae56dad16dabd6daa96da956da816da6d6da5,
        0x96da456da326da1e6da0b6d9f76d9e46d9d06d9bd6d9aa6d9976d9846d9716d9,
        0x5d6d94b6d9386d9256d9126d8ff6d8ed6d8da6d8c76d8b56d8a26d8906d87e6d,
        0x86b6d8596d8476d8356d8236d8116d7ff6d7ed6d7db6d7ca6d7b86d7a66d7956,
        0xd7836d7726d7606d74f6d73d6d72c6d71b6d70a6d6f96d6e86d6d76d6c66d6b5,
        0x6d6a46d6936d6826d6726d6616d6516d6406d6306d61f6d60f6d5ff6d5ee6d5d,
        0xe6d5ce6d5be6d5ae6d59e6d58e6d57e6d56e6d55f6d54f6d53f6d5306d5206d5,
        0x116d5016d4f26d4e36d4d36d4c46d4b56d4a66d4976d4886d4796d46a6d45b6d,
        0x44c6d43d6d42f6d4206d4126d4036d3f46d3e66d3d86d3c96d3bb6d3ad6d39f6,
        0xd3916d3826d3746d3666d3596d34b6d33d6d32f6d3216d3146d3066d2f96d2eb,
        0x6d2de6d2d06d2c36d2b66d2a86d29b6d28e6d2816d2746d2676d25a6d24d6d24,
        0x06d2336d2276d21a6d20d6d2016d1f46d1e86d1db6d1cf6d1c36d1b66d1aa6d1,
        0x9e6d1926d1866d17a6d16e6d1626d1566d14a6d13e6d1336d1276d11b6d1106d,
        0x1046d0f96d0ee6d0e26d0d76d0cc6d0c06d0b56d0aa6d09f6d0946d0896d07e6,
        0xd0736d0696d05e6d0536d0486d03e6d0336d0296d01e6d0146d0096cfff6cff5,
        0x6cfeb6cfe16cfd66cfcc6cfc26cfb86cfaf6cfa56cf9b6cf916cf876cf7e6cf7,
        0x46cf6b6cf616cf586cf4e6cf456cf3c6cf326cf296cf206cf176cf0e6cf056ce,
        0xfc6cef36ceea6cee16ced96ced06cec76cebf6ceb66ceae6cea56ce9d6ce956c,
        0xe8c6ce846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3c6ce346ce2d6,
        0xce256ce1d6ce166ce0e6ce076ce006cdf86cdf16cdea6cde36cddb6cdd46cdcd,
        0x6cdc66cdc06cdb96cdb26cdab6cda46cd9e6cd976cd906cd8a6cd846cd7d6cd7,
        0x76cd706cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2e6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd026ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccb6ccc76ccc26ccbd6ccb96ccb46ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 203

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
        checkHeight grid (reachTick 147 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 203 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 203 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 203 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 203 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 203 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 203 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P203
