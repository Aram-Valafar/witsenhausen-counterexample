import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbbf7dafe7d9c87d8297d6337d4007d18e7cefc7cc507c9947c6d17c41,
        0x27c1567bea27bbf77b95d7b6cf7b4527b1e37af837ad337aaf47a8c27a69d7a4,
        0x877a2807a08479e9679cb379adc799117975079599793ee7924a790b078f2078,
        0xd9778c1778a9e7892d787c47866278506783b0782617811977fd577e9877d607,
        0x7c2d77b00779d8778b4777957767a7756477452773447723a771357703276f34,
        0x76e3976d4276c4e76b5d76a6f769857689e767b9766d8765f97651d764447636,
        0xd76299761c7760f87602b75f6175e9975dd375d0f75c4d75b8e75ad075a14759,
        0x5b758a3757ed7573975687755d7755287547b753d0753267527e751d87513375,
        0x09074fee74f4d74eae74e1174d7474cda74c4074ba874b1174a7b749e7749547,
        0x48c274831747a27471374686745fa7456f744e57445c743d47434d742c874243,
        0x741bf7413c740bb7403a73fba73f3b73ebd73e3f73dc373d4773ccd73c5373bd,
        0xa73b6273aeb73a74739ff7398a73916738a273830737be7374d736dc7366d735,
        0xfe7358f73522734b573449733dd73372733087329e73236731cd73165730fe73,
        0x0987303272fcd72f6872f0472ea072e3d72ddb72d7972d1872cb772c5772bf77,
        0x2b9872b3972adb72a7d72a20729c4729687290c728b172856727fc727a272749,
        0x726f07269872640725e8725927253b724e57248f7243a723e5723917233d722e,
        0x97229672243721f17219f7214d720fc720ab7205b7200b71fbb71f6c71f1d71e,
        0xcf71e8071e3371de571d9871d4b71cff71cb371c6771c1c71bd171b8671b3c71,
        0xaf271aa871a5f71a16719cd719847193c718f4718ad718667181f717d8717927,
        0x174c71706716c17167c71637715f3715ae7156b71527714e3714a07145e7141b,
        0x713d9713977135571313712d2712917125071210711d0711907115071111710d,
        0x171093710547101570fd770f9970f5b70f1e70ee170ea470e6770e2a70dee70d,
        0xb270d7670d3a70cff70cc470c8970c4e70c1370bd970b9f70b6570b2b70af270,
        0xab870a7f70a4670a0e709d57099d709657092d708f6708be7088770850708197,
        0x07e2707ac707757073f70709706d47069e7066970634705ff705ca7059570561,
        0x7052d704f9704c5704917045d7042a703f7703c4703917035e7032c702fa702c,
        0x770295702647023270200701cf7019e7016d7013c7010b700db700aa7007a700,
        0x4a7001a6ffeb6ffbb6ff8b6ff5c6ff2d6fefe6fecf6fea16fe726fe446fe156f,
        0xde76fdb96fd8c6fd5e6fd316fd036fcd66fca96fc7c6fc4f6fc236fbf66fbca6,
        0xfb9d6fb716fb456fb1a6faee6fac26fa976fa6c6fa416fa166f9eb6f9c06f995,
        0x6f96b6f9406f9166f8ec6f8c26f8986f86f6f8456f81b6f7f26f7c96f7a06f77,
        0x76f74e6f7256f6fd6f6d46f6ac6f6846f65c6f6346f60c6f5e46f5bc6f5956f5,
        0x6d6f5466f51f6f4f86f4d16f4aa6f4836f45d6f4366f4106f3ea6f3c36f39d6f,
        0x3776f3526f32c6f3066f2e16f2bb6f2966f2716f24c6f2276f2026f1dd6f1b96,
        0xf1946f1706f14c6f1276f1036f0df6f0bb6f0976f0746f0506f02d6f0096efe6,
        0x6efc36efa06ef7d6ef5a6ef376ef146eef26eecf6eead6ee8b6ee686ee466ee2,
        0x46ee026ede06edbf6ed9d6ed7c6ed5a6ed396ed186ecf66ecd56ecb46ec936ec,
        0x736ec526ec316ec116ebf06ebd06ebb06eb906eb706eb506eb306eb106eaf06e,
        0xad16eab16ea926ea726ea536ea346ea156e9f66e9d76e9b86e9996e97a6e95c6,
        0xe93d6e91f6e9016e8e26e8c46e8a66e8886e86a6e84c6e82f6e8116e7f36e7d6,
        0x6e7b86e79b6e77e6e7616e7446e7276e70a6e6ed6e6d06e6b36e6976e67a6e65,
        0xe6e6416e6256e6096e5ed6e5d06e5b46e5996e57d6e5616e5456e52a6e50e6e4,
        0xf36e4d76e4bc6e4a16e4856e46a6e44f6e4346e41a6e3ff6e3e46e3c96e3af6e,
        0x3946e37a6e3606e3456e32b6e3116e2f76e2dd6e2c36e2a96e28f6e2766e25c6,
        0xe2426e2296e2106e1f66e1dd6e1c46e1ab6e1916e1786e1606e1476e12e6e115,
        0x6e0fd6e0e46e0cb6e0b36e09b6e0826e06a6e0526e03a6e0226e00a6dff26dfd,
        0xa6dfc26dfaa6df936df7b6df646df4c6df356df1e6df066deef6ded86dec16de,
        0xaa6de936de7c6de656de4f6de386de216de0b6ddf46ddde6ddc86ddb16dd9b6d,
        0xd856dd6f6dd596dd436dd2d6dd176dd016dcec6dcd66dcc06dcab6dc956dc806,
        0xdc6b6dc556dc406dc2b6dc166dc016dbec6dbd76dbc26dbad6db996db846db6f,
        0x6db5b6db466db326db1d6db096daf56dae16dacd6dab96daa56da916da7d6da6,
        0x96da556da416da2e6da1a6da076d9f36d9e06d9cc6d9b96d9a66d9926d97f6d9,
        0x6c6d9596d9466d9336d9216d90e6d8fb6d8e86d8d66d8c36d8b16d89e6d88c6d,
        0x8796d8676d8556d8436d8316d81f6d80d6d7fb6d7e96d7d76d7c56d7b46d7a26,
        0xd7906d77f6d76d6d75c6d74a6d7396d7286d7176d7056d6f46d6e36d6d26d6c1,
        0x6d6b06d6a06d68f6d67e6d66d6d65d6d64c6d63c6d62b6d61b6d60b6d5fa6d5e,
        0xa6d5da6d5ca6d5ba6d5aa6d59a6d58a6d57a6d56a6d55a6d54b6d53b6d52b6d5,
        0x1c6d50c6d4fd6d4ee6d4de6d4cf6d4c06d4b16d4a16d4926d4836d4746d4666d,
        0x4576d4486d4396d42a6d41c6d40d6d3ff6d3f06d3e26d3d36d3c56d3b76d3a96,
        0xd39a6d38c6d37e6d3706d3626d3546d3466d3396d32b6d31d6d3106d3026d2f4,
        0x6d2e76d2d96d2cc6d2bf6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d22f6d2236d2166d2096d1fd6d1f06d1e46d1d76d1cb6d1bf6d1b26d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13a6d12f6d1236d1186d,
        0x10c6d1006d0f56d0ea6d0de6d0d36d0c86d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0656d05a6d04f6d0456d03a6d02f6d0256d01a6d0106d0066cffb,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8e6cf846cf7,
        0xa6cf716cf676cf5e6cf546cf4b6cf416cf386cf2f6cf266cf1d6cf136cf0a6cf,
        0x016cef96cef06cee76cede6ced56cecd6cec46cebb6ceb36ceaa6cea26ce9a6c,
        0xe916ce896ce816ce796ce706ce686ce606ce586ce506ce496ce416ce396ce316,
        0xce2a6ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd2,
        0x6cdcb6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd946cd8e6cd876cd816cd7,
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
        0x7dbdf7db5e7da617d8f67d72a7d5147d2c07d03e7cd9f7caea7c82b7c5697c2a,
        0xc7bff47bd457baa37b80f7b58a7b3157b0ad7ae567ac0e7a9d67a7ab7a58e7a3,
        0x7f7a17e79f8979da179bc4799f37982d79672794c1793197917b78fe678e5978,
        0xcd578b59789e47887778711785b27845978307781bb7807577f3577dfa77cc57,
        0x7b9577a6a779447782377706775ee774da773ca772be771b7770b376fb276eb6,
        0x76dbc76cc776bd476ae5769f9769107682b76748766687658a764b0763d87630,
        0x27622f7615f7609175fc575efc75e3575d7075cad75bed75b2e75a72759b7758,
        0xff7584875793756e07562f7557f754d1754257537b752d27522b75185750e175,
        0x03e74f9d74efd74e5f74dc274d2774c8d74bf474b5c74ac674a317499d7490b7,
        0x4879747e97475a746cc74640745b47452a744a074418743917430a7428574201,
        0x7417e740fb7407a73ff973f7a73efb73e7e73e0173d8573d0a73c9073c1773b9,
        0xe73b2673aaf73a39739c473950738dc73869737f77378573714736a473635735,
        0xc673559734eb7347f73413733a87333d732d37326a732017319973132730cb73,
        0x06572fff72f9a72f3672ed272e6f72e0c72daa72d4872ce772c8772c2772bc77,
        0x2b6872b0a72aac72a4f729f2729957293a728de7288372829727cf727757271c,
        0x726c47266c72614725bd7256672510724ba724647240f723bb7236772313722b,
        0xf7226d7221a721c87217672125720d4720837203371fe371f9471f4471ef671e,
        0xa771e5971e0c71dbf71d7271d2571cd971c8d71c4171bf671bab71b6171b1771,
        0xacd71a8371a3a719f1719a97196071918718d17188971842717fc717b57176f7,
        0x1729716e47169e7165a71615715d17158c7154971505714c27147f7143c713fa,
        0x713b87137671334712f3712b27127171230711f0711b07117071130710f1710b,
        0x2710737103570ff670fb870f7a70f3d70eff70ec270e8570e4870e0c70dd070d,
        0x9470d5870d1c70ce170ca670c6b70c3070bf670bbc70b8270b4870b0e70ad570,
        0xa9c70a6370a2a709f1709b9709817094970911708da708a27086b70834707fe7,
        0x07c7707917075a70724706ef706b9706847064e70619705e4705b07057b70547,
        0x70513704df704ab704777044470410703dd703aa703787034570313702e0702a,
        0xe7027c7024b70219701e8701b6701857015470124700f3700c37009270062700,
        0x32700026ffd36ffa36ff746ff456ff166fee76feb86fe896fe5b6fe2d6fdfe6f,
        0xdd06fda36fd756fd476fd1a6fced6fcbf6fc926fc666fc396fc0c6fbe06fbb46,
        0xfb876fb5b6fb2f6fb046fad86faad6fa816fa566fa2b6fa006f9d56f9ab6f980,
        0x6f9566f92b6f9016f8d76f8ad6f8836f85a6f8306f8076f7de6f7b46f78b6f76,
        0x26f73a6f7116f6e86f6c06f6986f6706f6486f6206f5f86f5d06f5a86f5816f5,
        0x5a6f5326f50b6f4e46f4bd6f4976f4706f4496f4236f3fd6f3d66f3b06f38a6f,
        0x3656f33f6f3196f2f46f2ce6f2a96f2846f25e6f2396f2156f1f06f1cb6f1a66,
        0xf1826f15e6f1396f1156f0f16f0cd6f0a96f0866f0626f03e6f01b6eff86efd4,
        0x6efb16ef8e6ef6b6ef486ef266ef036eee06eebe6ee9c6ee796ee576ee356ee1,
        0x36edf16edd06edae6ed8c6ed6b6ed496ed286ed076ece66ecc56eca46ec836ec,
        0x626ec426ec216ec016ebe06ebc06eba06eb806eb606eb406eb206eb006eae06e,
        0xac16eaa16ea826ea636ea436ea246ea056e9e66e9c76e9a96e98a6e96b6e94d6,
        0xe92e6e9106e8f26e8d36e8b56e8976e8796e85b6e83e6e8206e8026e7e56e7c7,
        0x6e7aa6e78c6e76f6e7526e7356e7186e6fb6e6de6e6c26e6a56e6886e66c6e64,
        0xf6e6336e6176e5fb6e5de6e5c26e5a66e58b6e56f6e5536e5376e51c6e5006e4,
        0xe56e4ca6e4ae6e4936e4786e45d6e4426e4276e40c6e3f16e3d76e3bc6e3a26e,
        0x3876e36d6e3526e3386e31e6e3046e2ea6e2d06e2b66e29c6e2836e2696e24f6,
        0xe2366e21c6e2036e1ea6e1d06e1b76e19e6e1856e16c6e1536e13a6e1226e109,
        0x6e0f06e0d86e0bf6e0a76e08e6e0766e05e6e0466e02e6e0166dffe6dfe66dfc,
        0xe6dfb66df9f6df876df6f6df586df416df296df126defb6dee46decd6deb56de,
        0x9f6de886de716de5a6de436de2d6de166de006dde96ddd36ddbd6dda66dd906d,
        0xd7a6dd646dd4e6dd386dd226dd0c6dcf76dce16dccb6dcb66dca06dc8b6dc756,
        0xdc606dc4b6dc366dc206dc0b6dbf66dbe16dbcd6dbb86dba36db8e6db7a6db65,
        0x6db516db3c6db286db136daff6daeb6dad76dac36daaf6da9b6da876da736da5,
        0xf6da4b6da376da246da106d9fd6d9e96d9d66d9c36d9af6d99c6d9896d9766d9,
        0x636d9506d93d6d92a6d9176d9046d8f26d8df6d8cc6d8ba6d8a76d8956d8836d,
        0x8706d85e6d84c6d83a6d8286d8166d8046d7f26d7e06d7ce6d7bc6d7ab6d7996,
        0xd7876d7766d7646d7536d7426d7306d71f6d70e6d6fd6d6ec6d6db6d6ca6d6b9,
        0x6d6a86d6976d6866d6766d6656d6556d6446d6336d6236d6136d6026d5f26d5e,
        0x26d5d26d5c26d5b26d5a26d5926d5826d5726d5626d5526d5436d5336d5246d5,
        0x146d5056d4f56d4e66d4d76d4c76d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x44f6d4406d4326d4236d4146d4066d3f76d3e96d3db6d3cc6d3be6d3b06d3a16,
        0xd3936d3856d3776d3696d35b6d34d6d3406d3326d3246d3166d3096d2fb6d2ee,
        0x6d2e06d2d36d2c56d2b86d2ab6d29e6d2906d2836d2766d2696d25c6d24f6d24,
        0x36d2366d2296d21c6d2106d2036d1f66d1ea6d1de6d1d16d1c56d1b96d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1406d1356d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf926cf896cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf346cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce756ce6c6ce646ce5c6ce546ce4d6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8b6cd846cd7e6cd7,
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

private def grid := tile 147 215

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
        checkHeight grid (reachTick 147 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 215 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 215 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 215 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 215 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 215 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 215 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 215 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 215 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 215 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 215 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P215
