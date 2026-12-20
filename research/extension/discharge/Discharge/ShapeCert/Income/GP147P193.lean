import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fc783f0783dd783c17839e783747834278309782c87828178233781d,
        0xe7818478123780bc7804f77fdd77f6677eeb77e6a77de577d5c77ccf77c3e77b,
        0xaa77b1377a78779db7793b77899777f47774e776a6775fc77551774a4773f677,
        0x34777298771e7771367708476fd376f2076e6d76dbb76d0876c5576ba276af07,
        0x6a3e7698c768da7682976778766c87661876569764bb7640d76360762b376208,
        0x7615d760b37600a75f6175eb975e1375d6d75cc875c2375b8075ade75a3c7599,
        0xc758fc7585d757c07572375687755ec75552754b87542075389752f27525d751,
        0xc875135750a27501074f7f74eef74e6074dd174d4474cb874c2c74ba174b1774,
        0xa8e74a067497e748f874872747ed74769746e674663745e174560744e0744617,
        0x43e274364742e77426b741ef74174740fa740817400873f9073f1973ea273e2c,
        0x73db773d4373ccf73c5c73be973b7773b0673a9673a26739b673948738da7386,
        0xc737ff7379373728736bd73652735e87357f73516734ae73447733df73379733,
        0x13732ae73249731e5731817311d730bb7305872ff772f9672f3572ed572e7572,
        0xe1672db772d5972cfb72c9d72c4172be472b8872b2d72ad272a7772a1d729c37,
        0x296a72911728b97286172809727b27275b72705726af7265a72604725b07255b,
        0x72507724b4724617240e723bc7236a72318722c77227672225721d5721857213,
        0x6720e7720987204a71ffc71fae71f6071f1371ec771e7a71e2e71de371d9771d,
        0x4c71d0171cb771c6d71c2371bda71b9171b4871aff71ab771a6f71a27719e071,
        0x999719527190c718c57187f7183a717f4717af7176b71726716e27169e7165a7,
        0x1617715d4715917154e7150c714ca714887144671405713c4713837134271302,
        0x712c2712827124271203711c4711857114671108710ca7108c7104e7101170fd,
        0x370f9670f5970f1d70ee070ea470e6870e2d70df170db670d7b70d4070d0570c,
        0xcb70c9170c5770c1d70be370baa70b7170b3870aff70ac770a8e70a5670a1e70,
        0x9e6709af709777094070909708d27089c708657082f707f9707c37078d707587,
        0x0722706ed706b8706837064f7061a705e6705b27057e7054a70517704e3704b0,
        0x7047d7044a70417703e5703b2703807034e7031c702eb702b970288702567022,
        0x5701f4701c470193701627013270102700d2700a27007270043700136ffe46ff,
        0xb56ff866ff576ff296fefa6fecc6fe9e6fe706fe426fe146fde66fdb96fd8b6f,
        0xd5e6fd316fd046fcd76fcab6fc7e6fc526fc266fbf96fbcd6fba26fb766fb4a6,
        0xfb1f6faf46fac86fa9d6fa726fa486fa1d6f9f26f9c86f99e6f9746f94a6f920,
        0x6f8f66f8cc6f8a36f8796f8506f8276f7fe6f7d56f7ac6f7836f75b6f7326f70,
        0xa6f6e26f6ba6f6926f66a6f6426f61b6f5f36f5cc6f5a56f57d6f5566f5306f5,
        0x096f4e26f4bb6f4956f46f6f4486f4226f3fc6f3d66f3b06f38b6f3656f3406f,
        0x31a6f2f56f2d06f2ab6f2866f2616f23c6f2186f1f36f1cf6f1aa6f1866f1626,
        0xf13e6f11a6f0f66f0d26f0af6f08b6f0686f0446f0216effe6efdb6efb86ef95,
        0x6ef736ef506ef2d6ef0b6eee96eec66eea46ee826ee606ee3e6ee1d6edfb6edd,
        0x96edb86ed976ed756ed546ed336ed126ecf16ecd06ecaf6ec8f6ec6e6ec4e6ec,
        0x2d6ec0d6ebed6ebcd6ebac6eb8d6eb6d6eb4d6eb2d6eb0e6eaee6eacf6eaaf6e,
        0xa906ea716ea526ea336ea146e9f56e9d66e9b86e9996e97b6e95c6e93e6e9206,
        0xe9016e8e36e8c56e8a76e88a6e86c6e84e6e8316e8136e7f66e7d86e7bb6e79e,
        0x6e7816e7646e7476e72a6e70d6e6f06e6d46e6b76e69b6e67e6e6626e6466e62,
        0xa6e60e6e5f16e5d66e5ba6e59e6e5826e5676e54b6e52f6e5146e4f96e4dd6e4,
        0xc26e4a76e48c6e4716e4566e43b6e4216e4066e3eb6e3d16e3b66e39c6e3826e,
        0x3686e34d6e3336e3196e2ff6e2e56e2cc6e2b26e2986e27f6e2656e24c6e2326,
        0xe2196e2006e1e66e1cd6e1b46e19b6e1826e16a6e1516e1386e11f6e1076e0ee,
        0x6e0d66e0be6e0a56e08d6e0756e05d6e0456e02d6e0156dffd6dfe56dfce6dfb,
        0x66df9e6df876df6f6df586df416df2a6df126defb6dee46decd6deb66de9f6de,
        0x896de726de5b6de456de2e6de186de016ddeb6ddd56ddbe6dda86dd926dd7c6d,
        0xd666dd506dd3a6dd256dd0f6dcf96dce46dcce6dcb96dca36dc8e6dc796dc636,
        0xdc4e6dc396dc246dc0f6dbfa6dbe56dbd06dbbc6dba76db926db7e6db696db55,
        0x6db406db2c6db186db046daf06dadb6dac76dab36daa06da8c6da786da646da5,
        0x06da3d6da296da166da026d9ef6d9dc6d9c86d9b56d9a26d98f6d97c6d9696d9,
        0x566d9436d9306d91d6d90b6d8f86d8e56d8d36d8c06d8ae6d89c6d8896d8776d,
        0x8656d8536d8416d82f6d81d6d80b6d7f96d7e76d7d56d7c46d7b26d7a06d78f6,
        0xd77d6d76c6d75b6d7496d7386d7276d7166d7056d6f46d6e36d6d26d6c16d6b0,
        0x6d69f6d68e6d67e6d66d6d65d6d64c6d63c6d62b6d61b6d60b6d5fa6d5ea6d5d,
        0xa6d5ca6d5ba6d5aa6d59a6d58a6d57b6d56b6d55b6d54b6d53c6d52c6d51d6d5,
        0x0d6d4fe6d4ef6d4df6d4d06d4c16d4b26d4a36d4946d4856d4766d4676d4586d,
        0x44a6d43b6d42c6d41e6d40f6d4016d3f26d3e46d3d56d3c76d3b96d3ab6d39d6,
        0xd38f6d3816d3736d3656d3576d3496d33b6d32d6d3206d3126d3056d2f76d2ea,
        0x6d2dc6d2cf6d2c26d2b46d2a76d29a6d28d6d2806d2736d2666d2596d24c6d23,
        0xf6d2336d2266d2196d20d6d2006d1f46d1e76d1db6d1ce6d1c26d1b66d1aa6d1,
        0x9e6d1916d1856d1796d16e6d1626d1566d14a6d13e6d1336d1276d11b6d1106d,
        0x1046d0f96d0ee6d0e26d0d76d0cc6d0c06d0b56d0aa6d09f6d0946d0896d07e6,
        0xd0746d0696d05e6d0536d0496d03e6d0346d0296d01f6d0146d00a6d0006cff6,
        0x6cfeb6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9c6cf926cf886cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee36ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce966c,
        0xe8d6ce856ce7d6ce756ce6d6ce656ce5d6ce556ce4d6ce456ce3d6ce366ce2e6,
        0xce266ce1f6ce176ce106ce086ce016cdfa6cdf26cdeb6cde46cddd6cdd66cdcf,
        0x6cdc86cdc16cdba6cdb36cdad6cda66cd9f6cd996cd926cd8c6cd856cd7f6cd7,
        0x86cd726cd6c6cd666cd5f6cd596cd536cd4d6cd476cd416cd3c6cd366cd306cd,
        0x2a6cd256cd1f6cd1a6cd146cd0f6cd096cd046ccff6ccfa6ccf46ccef6ccea6c,
        0xce56cce06ccdb6ccd66ccd26cccd6ccc86ccc46ccbf6ccba6ccb66ccb16ccad6,
        0xcca96cca56cca06cc9c6cc986cc946cc906cc8c6cc886cc846cc806cc7d6cc79,
        0x6cc756cc726cc6e6cc6b6cc676cc646cc616cc5d6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fe783f6783e6783cf783b0783897835b78325782e8782a57825a78209781b,
        0x178153780ef780857801677fa277f2877eaa77e2777da077d1577c8677bf477b,
        0x5e77ac577a297798a778e977846777a1776f977651775a6774fa7744d7739e77,
        0x2ef7723f7718e770dd7702b76f7976ec676e1376d6176cae76bfb76b4976a967,
        0x69e47693276881767d07672076670765c07651276463763b6763097625d761b2,
        0x761087605e75fb575f0d75e6675dbf75d1a75c7575bd175b2f75a8d759ec7594,
        0xc758ac7580e75771756d4756397559e755057546c753d47533d752a775212751,
        0x7e750eb7505974fc774f3774ea774e1874d8a74cfe74c7174be674b5c74ad274,
        0xa4a749c27493b748b57482f747ab74727746a474622745a174520744a0744217,
        0x43a374326742a97422d741b274137740bd7404473fcc73f5473ede73e6773df2,
        0x73d7d73d0973c9573c2273bb073b3f73ace73a5d739ee7397f73911738a37383,
        0x6737c97375d736f2736877361d735b37354a734e27347a73413733ac73346732,
        0xe07327b73217731b27314f730ec730897302772fc672f6572f0572ea572e4572,
        0xde672d8872d2a72ccc72c6f72c1272bb672b5a72aff72aa472a4a729f0729967,
        0x293d728e57288d72835727dd7278772730726da726847262f725da7258572531,
        0x724de7248a72437723e57239372341722ef7229e7224d721fd721ad7215e7210,
        0xe720bf720717202371fd571f8771f3a71eed71ea071e5471e0871dbd71d7271d,
        0x2771cdc71c9271c4871bfe71bb571b6c71b2371adb71a9371a4b71a03719bc71,
        0x9757192f718e8718a27185d71817717d27178d7174871704716c07167c716387,
        0x15f5715b27156f7152d714eb714a97146771425713e4713a37136271322712e2,
        0x712a27126271223711e3711a47116671127710e9710ab7106d7102f70ff270fb,
        0x570f7870f3b70eff70ec270e8670e4b70e0f70dd470d9870d5d70d2370ce870c,
        0xae70c7470c3a70c0070bc770b8d70b5470b1b70ae370aaa70a7270a3a70a0270,
        0x9ca709937095c70925708ee708b7708807084a70814707de707a8707727073d7,
        0x0708706d37069e706697063570600705cc705987056470531704fd704ca70497,
        0x7046470431703fe703cc70399703677033570303702d2702a07026f7023e7020,
        0xd701dc701ab7017b7014a7011a700ea700ba7008a7005b7002b6fffc6ffcd6ff,
        0x9e6ff6f6ff406ff116fee36feb56fe876fe596fe2b6fdfd6fdcf6fda26fd756f,
        0xd486fd1b6fcee6fcc16fc946fc686fc3c6fc0f6fbe36fbb86fb8c6fb606fb356,
        0xfb096fade6fab36fa886fa5d6fa326fa086f9dd6f9b36f9896f95f6f9356f90b,
        0x6f8e16f8b76f88e6f8656f83b6f8126f7e96f7c16f7986f76f6f7476f71e6f6f,
        0x66f6ce6f6a66f67e6f6566f62f6f6076f5e06f5b86f5916f56a6f5436f51c6f4,
        0xf56f4cf6f4a86f4826f45b6f4356f40f6f3e96f3c36f39e6f3786f3526f32d6f,
        0x3086f2e26f2bd6f2986f2736f24f6f22a6f2056f1e16f1bc6f1986f1746f1506,
        0xf12c6f1086f0e46f0c16f09d6f07a6f0566f0336f0106efed6efca6efa76ef84,
        0x6ef616ef3f6ef1c6eefa6eed86eeb56ee936ee716ee4f6ee2e6ee0c6edea6edc,
        0x96eda76ed866ed656ed436ed226ed016ece06ecc06ec9f6ec7e6ec5e6ec3d6ec,
        0x1d6ebfd6ebdd6ebbd6eb9d6eb7d6eb5d6eb3d6eb1d6eafe6eade6eabf6eaa06e,
        0xa806ea616ea426ea236ea046e9e66e9c76e9a86e98a6e96b6e94d6e92f6e9116,
        0xe8f26e8d46e8b66e8996e87b6e85d6e83f6e8226e8046e7e76e7ca6e7ac6e78f,
        0x6e7726e7556e7386e71c6e6ff6e6e26e6c56e6a96e68d6e6706e6546e6386e61,
        0xc6e5ff6e5e46e5c86e5ac6e5906e5746e5596e53d6e5226e5066e4eb6e4d06e4,
        0xb56e49a6e47f6e4646e4496e42e6e4136e3f96e3de6e3c46e3a96e38f6e3756e,
        0x35a6e3406e3266e30c6e2f26e2d86e2bf6e2a56e28b6e2726e2586e23f6e2266,
        0xe20c6e1f36e1da6e1c16e1a86e18f6e1766e15d6e1446e12c6e1136e0fb6e0e2,
        0x6e0ca6e0b16e0996e0816e0696e0516e0396e0216e0096dff16dfd96dfc26dfa,
        0xa6df936df7b6df646df4c6df356df1e6df076def06ded96dec26deab6de946de,
        0x7d6de676de506de396de236de0c6ddf66dde06ddca6ddb36dd9d6dd876dd716d,
        0xd5b6dd456dd306dd1a6dd046dcee6dcd96dcc36dcae6dc996dc836dc6e6dc596,
        0xdc446dc2f6dc1a6dc056dbf06dbdb6dbc66dbb16db9d6db886db746db5f6db4b,
        0x6db366db226db0e6dafa6dae56dad16dabd6daa96da966da826da6e6da5a6da4,
        0x76da336da1f6da0c6d9f96d9e56d9d26d9bf6d9ab6d9986d9856d9726d95f6d9,
        0x4c6d93a6d9276d9146d9016d8ef6d8dc6d8ca6d8b76d8a56d8926d8806d86e6d,
        0x85c6d84a6d8386d8266d8146d8026d7f06d7de6d7cc6d7bb6d7a96d7986d7866,
        0xd7756d7636d7526d7416d72f6d71e6d70d6d6fc6d6eb6d6da6d6c96d6b86d6a8,
        0x6d6976d6866d6756d6656d6546d6446d6336d6236d6136d6036d5f26d5e26d5d,
        0x26d5c26d5b26d5a26d5926d5826d5736d5636d5536d5446d5346d5256d5156d5,
        0x066d4f66d4e76d4d86d4c96d4b96d4aa6d49b6d48c6d47d6d46f6d4606d4516d,
        0x4426d4346d4256d4166d4086d3f96d3eb6d3dd6d3ce6d3c06d3b26d3a46d3966,
        0xd3886d37a6d36c6d35e6d3506d3426d3346d3276d3196d30b6d2fe6d2f06d2e3,
        0x6d2d66d2c86d2bb6d2ae6d2a16d2936d2866d2796d26c6d25f6d2536d2466d23,
        0x96d22c6d2206d2136d2066d1fa6d1ed6d1e16d1d56d1c86d1bc6d1b06d1a46d1,
        0x986d18b6d17f6d1736d1686d15c6d1506d1446d1386d12d6d1216d1166d10a6d,
        0x0ff6d0f36d0e86d0dd6d0d16d0c66d0bb6d0b06d0a56d09a6d08f6d0846d0796,
        0xd06e6d0636d0596d04e6d0436d0396d02e6d0246d01a6d00f6d0056cffb6cff0,
        0x6cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa16cf976cf8d6cf836cf7a6cf7,
        0x06cf676cf5d6cf546cf4b6cf416cf386cf2f6cf266cf1d6cf136cf0a6cf016ce,
        0xf96cef06cee76cede6ced56cecd6cec46cebc6ceb36ceab6cea26ce9a6ce926c,
        0xe896ce816ce796ce716ce696ce616ce596ce516ce496ce416ce3a6ce326ce2a6,
        0xce236ce1b6ce146ce0c6ce056cdfd6cdf66cdef6cde86cde16cdd96cdd26cdcb,
        0x6cdc46cdbe6cdb76cdb06cda96cda36cd9c6cd956cd8f6cd886cd826cd7b6cd7,
        0x56cd6f6cd696cd626cd5c6cd566cd506cd4a6cd446cd3e6cd396cd336cd2d6cd,
        0x286cd226cd1c6cd176cd116cd0c6cd076cd016ccfc6ccf76ccf26cced6cce86c,
        0xce36ccde6ccd96ccd46cccf6cccb6ccc66ccc16ccbd6ccb86ccb46ccaf6ccab6,
        0xcca76cca26cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc826cc7f6cc7b6cc77,
        0x6cc746cc706cc6d6cc696cc666cc626cc5f6cc5c6cc596cc566cc526cc4f6cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 193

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
        checkHeight grid (reachTick 147 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 193 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 193 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 193 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 193 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 193 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 193 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P193
