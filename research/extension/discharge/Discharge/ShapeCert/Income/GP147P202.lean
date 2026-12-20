import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f47a7d07a7947a7427a6d97a65c7a5c97a5247a46d7a3a57a2ce7a1e,
        0x97a0f879ffb79ef379de379ccb79bae79a8a799617983479706795d4794a0793,
        0x6b792367910178fcc78e9778d6478c3278b02789d3788a67877b786537852d78,
        0x40a782e9781cb780af77f9677e8177d6d77c5d77b4f77a457793d77838777357,
        0x7635775397743f7734777252771607707176f8476e9a76db276ccd76bea76b09,
        0x76a2b7694f768767679f766c9765f776526764587638b762c1761f8761327606,
        0xe75fab75eeb75e2c75d6f75cb475bfb75b4375a8d759d97592775876757c7757,
        0x197566d755c27551975472753cc7532775284751e275141750a27500474f6874,
        0xecd74e3374d9a74d0374c6c74bd774b4474ab174a1f7498f7490074872747e47,
        0x4758746cd74644745bb74533744ac74426743a17431d7429a742187419774116,
        0x740977401873f9b73f1e73ea273e2773dac73d3373cba73c4273bcb73b5573ae,
        0x073a6b739f773984739117389f7382e737be7374e736df736717360373596735,
        0x2a734be73453733e97337f73316732ad73245731de7317773111730ac7304772,
        0xfe272f7e72f1b72eb872e5672df572d9472d3372cd372c7472c1572bb672b587,
        0x2afb72a9e72a41729e57298a7292f728d47287a72820727c77276e72716726be,
        0x7266772610725b9725637250e724b8724637240f723bb7236772314722c17226,
        0xf7221d721cb7217a72129720d9720897203971fea71f9b71f4c71efe71eb071e,
        0x6271e1571dc871d7c71d3071ce471c9871c4d71c0271bb871b6e71b2471ada71,
        0xa9171a4871a00719b87197071928718e17189a718537180d717c6717817173b7,
        0x16f6716b17166c71628715e4715a07155c71519714d671493714517140f713cd,
        0x7138b7134971308712c7712877124671206711c6711877114771108710c97108,
        0xb7104c7100e70fd070f9270f5570f1870edb70e9e70e6170e2570de970dad70d,
        0x7270d3670cfb70cc070c8570c4b70c1070bd670b9c70b6370b2970af070ab770,
        0xa7e70a4570a0d709d57099d709657092d708f6708be70887708507081a707e37,
        0x07ad70777707417070b706d6706a07066b7063670601705cd705987056470530,
        0x704fc704c870495704617042e703fb703c8703957036370330702fe702cc7029,
        0xa702697023770206701d5701a3701737014270111700e1700b17008170051700,
        0x216fff16ffc26ff926ff636ff346ff056fed76fea86fe7a6fe4b6fe1d6fdef6f,
        0xdc16fd946fd666fd396fd0b6fcde6fcb16fc846fc586fc2b6fbff6fbd36fba66,
        0xfb7a6fb4e6fb236faf76facc6faa06fa756fa4a6fa1f6f9f46f9ca6f99f6f975,
        0x6f94a6f9206f8f66f8cc6f8a36f8796f84f6f8266f7fd6f7d36f7aa6f7826f75,
        0x96f7306f7086f6df6f6b76f68f6f6676f63f6f6176f5ef6f5c86f5a06f5796f5,
        0x516f52a6f5036f4dc6f4b66f48f6f4686f4426f41c6f3f56f3cf6f3a96f3836f,
        0x35e6f3386f3126f2ed6f2c86f2a26f27d6f2586f2336f20f6f1ea6f1c56f1a16,
        0xf17c6f1586f1346f1106f0ec6f0c86f0a46f0816f05d6f0396f0166eff36efd0,
        0x6efad6ef8a6ef676ef446ef216eeff6eedc6eeba6ee986ee756ee536ee316ee1,
        0x06edee6edcc6edaa6ed896ed676ed466ed256ed046ece36ecc26eca16ec806ec,
        0x5f6ec3f6ec1e6ebfe6ebde6ebbd6eb9d6eb7d6eb5d6eb3d6eb1e6eafe6eade6e,
        0xabf6ea9f6ea806ea616ea426ea226ea036e9e56e9c66e9a76e9886e96a6e94b6,
        0xe92d6e90e6e8f06e8d26e8b46e8966e8786e85a6e83d6e81f6e8016e7e46e7c6,
        0x6e7a96e78c6e76f6e7526e7356e7186e6fb6e6de6e6c16e6a56e6886e66c6e64,
        0xf6e6336e6176e5fb6e5de6e5c26e5a76e58b6e56f6e5536e5386e51c6e5016e4,
        0xe56e4ca6e4af6e4946e4786e45d6e4426e4286e40d6e3f26e3d76e3bd6e3a26e,
        0x3886e36e6e3536e3396e31f6e3056e2eb6e2d16e2b76e29d6e2846e26a6e2506,
        0xe2376e21e6e2046e1eb6e1d26e1b96e19f6e1866e16e6e1556e13c6e1236e10a,
        0x6e0f26e0d96e0c16e0a86e0906e0786e0606e0486e0306e0186e0006dfe86dfd,
        0x06dfb86dfa16df896df726df5a6df436df2b6df146defd6dee66decf6deb86de,
        0xa16de8a6de736de5c6de466de2f6de196de026ddec6ddd56ddbf6dda96dd936d,
        0xd7c6dd666dd506dd3b6dd256dd0f6dcf96dce46dcce6dcb86dca36dc8d6dc786,
        0xdc636dc4e6dc386dc236dc0e6dbf96dbe46dbcf6dbbb6dba66db916db7d6db68,
        0x6db546db3f6db2b6db166db026daee6dada6dac66dab26da9e6da8a6da766da6,
        0x26da4e6da3b6da276da136da006d9ed6d9d96d9c66d9b36d99f6d98c6d9796d9,
        0x666d9536d9406d92d6d91a6d9086d8f56d8e26d8d06d8bd6d8ab6d8986d8866d,
        0x8746d8626d84f6d83d6d82b6d8196d8076d7f56d7e36d7d26d7c06d7ae6d79d6,
        0xd78b6d77a6d7686d7576d7456d7346d7236d7126d7006d6ef6d6de6d6cd6d6bc,
        0x6d6ac6d69b6d68a6d6796d6696d6586d6486d6376d6276d6166d6066d5f66d5e,
        0x66d5d56d5c56d5b56d5a56d5956d5866d5766d5666d5566d5476d5376d5276d5,
        0x186d5086d4f96d4ea6d4da6d4cb6d4bc6d4ad6d49e6d48f6d4806d4716d4626d,
        0x4536d4446d4366d4276d4186d40a6d3fb6d3ed6d3de6d3d06d3c26d3b36d3a56,
        0xd3976d3896d37b6d36d6d35f6d3516d3436d3366d3286d31a6d30d6d2ff6d2f1,
        0x6d2e46d2d76d2c96d2bc6d2af6d2a16d2946d2876d27a6d26d6d2606d2536d24,
        0x66d2396d22d6d2206d2136d2076d1fa6d1ee6d1e16d1d56d1c96d1bc6d1b06d1,
        0xa46d1986d18c6d17f6d1746d1686d15c6d1506d1446d1386d12d6d1216d1156d,
        0x10a6d0fe6d0f36d0e86d0dc6d0d16d0c66d0bb6d0af6d0a46d0996d08e6d0836,
        0xd0786d06e6d0636d0586d04d6d0436d0386d02e6d0236d0196d00e6d0046cffa,
        0x6cff06cfe56cfdb6cfd16cfc76cfbd6cfb36cfa96cfa06cf966cf8c6cf826cf7,
        0x96cf6f6cf666cf5c6cf536cf496cf406cf376cf2e6cf246cf1b6cf126cf096cf,
        0x006cef76ceee6cee66cedd6ced46cecb6cec36ceba6ceb26cea96cea16ce996c,
        0xe906ce886ce806ce786ce6f6ce676ce5f6ce576ce506ce486ce406ce386ce306,
        0xce296ce216ce1a6ce126ce0b6ce036cdfc6cdf56cded6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdae6cda86cda16cd9a6cd946cd8d6cd876cd806cd7,
        0xa6cd746cd6d6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd316cd,
        0x2c6cd266cd206cd1b6cd156cd106cd0a6cd056cd006ccfb6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xcca96cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc79,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7fa7a7e27a7b27a76b7a70d7a69a7a6127a5767a4c87a4097a3397a25b7a17,
        0x07a07879f7679e6a79d5679c3b79b1a799f4798c97979c7966b7953879404792,
        0xcf7919a7906578f3078dfc78cc978b9878a697893b7880f786e6785bf7849a78,
        0x378782597813c7802177f0a77df677ce477bd577ac9779c0778b9777b5776b47,
        0x75b6774bb773c2772cc771d9770e876ffa76f0e76e2576d3f76c5a76b7976a99,
        0x769bc768e276809767337665f7658e764be763f1763257625c76195760cf7600,
        0xc75f4a75e8b75dcd75d1175c5775b9f75ae875a3375980758ce7581e7576f756,
        0xc3756177556d754c57541e75379752d57523275191750f17505374fb674f1a74,
        0xe7f74de674d4e74cb774c2274b8d74afa74a68749d774947748b87482b7479e7,
        0x471374688745ff74576744ef74469743e37435f742db74259741d774156740d6,
        0x7405773fd973f5c73ee073e6473de973d7073cf773c7e73c0773b9073b1a73aa,
        0x573a31739bd7394a738d873867737f67378673716736a87363a735cc73560734,
        0xf4734887341e733b47334a732e17327973212731ab73144730de730797301472,
        0xfb072f4d72eea72e8772e2572dc472d6372d0372ca372c4472be572b8772b297,
        0x2acc72a6f72a13729b77295c72901728a77284d727f47279b72742726ea72692,
        0x7263b725e47258e72538724e37248e72439723e5723917233e722eb722987224,
        0x6721f4721a37215272101720b1720617201171fc271f7371f2571ed771e8971e,
        0x3c71def71da271d5671d0a71cbe71c7371c2871bdd71b9371b4971aff71ab671,
        0xa6d71a24719dc719947194c71904718bd7187671830717e9717a37175e717187,
        0x16d37168e7164a71606715c27157e7153b714f7714b57147271430713ed713ac,
        0x7136a71329712e8712a77126771226711e6711a77116771128710e9710aa7106,
        0xb7102d70fef70fb170f7470f3670ef970ebc70e8070e4370e0770dcb70d8f70d,
        0x5470d1970cdd70ca370c6870c2d70bf370bb970b7f70b4670b0c70ad370a9a70,
        0xa6270a29709f1709b9709817094970911708da708a37086c70835707fe707c87,
        0x07927075c70726706f0706bb70686706517061c705e7705b27057e7054a70516,
        0x704e2704ae7047b7044870414703e1703af7037c7034a70317702e5702b37028,
        0x1702507021e701ed701bc7018b7015a7012a700f9700c9700997006970039700,
        0x096ffd96ffaa6ff7b6ff4c6ff1d6feee6febf6fe916fe626fe346fe066fdd86f,
        0xdaa6fd7d6fd4f6fd226fcf56fcc86fc9b6fc6e6fc416fc156fbe96fbbc6fb906,
        0xfb646fb396fb0d6fae16fab66fa8b6fa606fa356fa0a6f9df6f9b46f98a6f960,
        0x6f9356f90b6f8e16f8b76f88e6f8646f83b6f8116f7e86f7bf6f7966f76d6f74,
        0x46f71c6f6f36f6cb6f6a36f67b6f6536f62b6f6036f5db6f5b46f58c6f5656f5,
        0x3e6f5176f4f06f4c96f4a26f47c6f4556f42f6f4096f3e26f3bc6f3966f3706f,
        0x34b6f3256f3006f2da6f2b56f2906f26b6f2466f2216f1fc6f1d76f1b36f18f6,
        0xf16a6f1466f1226f0fe6f0da6f0b66f0926f06f6f04b6f0286f0046efe16efbe,
        0x6ef9b6ef786ef556ef336ef106eeee6eecb6eea96ee876ee646ee426ee206edf,
        0xf6eddd6edbb6ed9a6ed786ed576ed366ed146ecf36ecd26ecb16ec916ec706ec,
        0x4f6ec2f6ec0e6ebee6ebcd6ebad6eb8d6eb6d6eb4d6eb2d6eb0e6eaee6eacf6e,
        0xaaf6ea906ea706ea516ea326ea136e9f46e9d56e9b66e9986e9796e95a6e93c6,
        0xe91e6e8ff6e8e16e8c36e8a56e8876e8696e84b6e82e6e8106e7f36e7d56e7b8,
        0x6e79a6e77d6e7606e7436e7266e7096e6ec6e6d06e6b36e6966e67a6e65d6e64,
        0x16e6256e6096e5ed6e5d06e5b56e5996e57d6e5616e5456e52a6e50e6e4f36e4,
        0xd86e4bc6e4a16e4866e46b6e4506e4356e41a6e3ff6e3e56e3ca6e3b06e3956e,
        0x37b6e3606e3466e32c6e3126e2f86e2de6e2c46e2aa6e2916e2776e25d6e2446,
        0xe22a6e2116e1f86e1de6e1c56e1ac6e1936e17a6e1616e1486e12f6e1176e0fe,
        0x6e0e66e0cd6e0b56e09c6e0846e06c6e0546e03c6e0246e00c6dff46dfdc6dfc,
        0x46dfac6df956df7d6df666df4e6df376df206df096def16deda6dec36deac6de,
        0x956de7f6de686de516de3a6de246de0d6ddf76dde06ddca6ddb46dd9e6dd886d,
        0xd716dd5b6dd466dd306dd1a6dd046dcee6dcd96dcc36dcae6dc986dc836dc6d6,
        0xdc586dc436dc2e6dc196dc046dbef6dbda6dbc56dbb06db9c6db876db726db5e,
        0x6db496db356db216db0c6daf86dae46dad06dabc6daa86da946da806da6c6da5,
        0x86da456da316da1d6da0a6d9f66d9e36d9cf6d9bc6d9a96d9966d9836d9706d9,
        0x5d6d94a6d9376d9246d9116d8fe6d8ec6d8d96d8c76d8b46d8a26d88f6d87d6d,
        0x86b6d8586d8466d8346d8226d8106d7fe6d7ec6d7db6d7c96d7b76d7a56d7946,
        0xd7826d7716d75f6d74e6d73d6d72b6d71a6d7096d6f86d6e76d6d66d6c56d6b4,
        0x6d6a36d6926d6826d6716d6606d6506d63f6d62f6d61f6d60e6d5fe6d5ee6d5d,
        0xe6d5cd6d5bd6d5ad6d59d6d58d6d57e6d56e6d55e6d54e6d53f6d52f6d5206d5,
        0x106d5016d4f16d4e26d4d36d4c46d4b46d4a56d4966d4876d4786d4696d45a6d,
        0x44c6d43d6d42e6d4206d4116d4026d3f46d3e66d3d76d3c96d3bb6d3ac6d39e6,
        0xd3906d3826d3746d3666d3586d34a6d33c6d32f6d3216d3136d3066d2f86d2eb,
        0x6d2dd6d2d06d2c26d2b56d2a86d29b6d28e6d2816d2746d2676d25a6d24d6d24,
        0x06d2336d2266d21a6d20d6d2006d1f46d1e76d1db6d1cf6d1c26d1b66d1aa6d1,
        0x9e6d1926d1866d1796d16e6d1626d1566d14a6d13e6d1326d1276d11b6d1106d,
        0x1046d0f96d0ed6d0e26d0d76d0cb6d0c06d0b56d0aa6d09f6d0946d0896d07e6,
        0xd0736d0686d05d6d0536d0486d03e6d0336d0286d01e6d0146d0096cfff6cff5,
        0x6cfea6cfe06cfd66cfcc6cfc26cfb86cfae6cfa46cf9b6cf916cf876cf7e6cf7,
        0x46cf6a6cf616cf576cf4e6cf456cf3b6cf326cf296cf206cf176cf0e6cf056ce,
        0xfc6cef36ceea6cee16ced96ced06cec76cebf6ceb66ceae6cea56ce9d6ce946c,
        0xe8c6ce846ce7c6ce746ce6b6ce636ce5b6ce536ce4c6ce446ce3c6ce346ce2d6,
        0xce256ce1d6ce166ce0e6ce076ce006cdf86cdf16cdea6cde36cddb6cdd46cdcd,
        0x6cdc66cdbf6cdb96cdb26cdab6cda46cd9e6cd976cd906cd8a6cd836cd7d6cd7,
        0x76cd706cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2e6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd026ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccb6ccc76ccc26ccbd6ccb96ccb46ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc706cc6d6cc6a6cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 202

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
        checkHeight grid (reachTick 147 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 202 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 202 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 202 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 202 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 202 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 202 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P202
