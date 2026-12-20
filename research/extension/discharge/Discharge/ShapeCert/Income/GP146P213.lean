import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3c97d3267d21e7d0ba7cf087cd1c7caf47c8aa7c6437c3c87c1407beb,
        0x77bc2d7b9a57b7237b4ad7b23f7afe07ad8b7ab427a9077a6da7a4b97a2a47a0,
        0x9c79ea179cb179acd798f37972579561793a8791f77905278eb378d1e78b9278,
        0xa0e788927871c785ae78448782e87818f7803c77eee77da877c6677b2b779f47,
        0x78c3777967766f7754c7742e77314771ff770ee76fe176ed876dd276cd076bd2,
        0x76ad8769e1768ed767fc7670f766257653d764597637876299761bd760e47600,
        0xd75f3975e6775d9875ccb75c0075b3875a72759ae758ec7582c7576e756b2755,
        0xf9755417548b753d67532475273751c4751177506b74fc274f1974e7274dcd74,
        0xd2974c8774be674b4774aa974a0c74971748d77483f747a8747127467d745e97,
        0x4557744c674436743a77431a7428d7420274177740ee7406673fdf73f5873ed3,
        0x73e4f73dcc73d4a73cc873c4873bc973b4a73acc73a50739d473959738df7386,
        0x5737ed73775736fe73688736137359f7352b734b873446733d473363732f3732,
        0x8473215731a77313a730cd7306172ff672f8b72f2172eb872e4f72de772d8072,
        0xd1972cb372c4d72be872b8372b1f72abc72a59729f77299572934728d3728737,
        0x2814727b572756726f87269b7263e725e1725857252a724cf724747241a723c1,
        0x723677230f722b67225f72207721b07215a72104720ae720597200471fb071f5,
        0xc71f0971eb671e6371e1071dbf71d6d71d1c71ccb71c7b71c2b71bdb71b8c71b,
        0x3d71aef71aa071a5371a05719b87196b7191f718d3718877183c717f1717a671,
        0x75c71712716c87167f71636715ed715a57155c71515714cd714867143f713f87,
        0x13b27136c71326712e17129c7125771213711ce7118a7114771103710c07107d,
        0x7103b70ff870fb670f7470f3370ef270eb170e7070e2f70def70daf70d6f70d3,
        0x070cf170cb270c7370c3470bf670bb870b7a70b3d70aff70ac270a8570a4970a,
        0x0c709d070994709597091d708e2708a77086c70831707f7707bd707837074970,
        0x70f706d67069d706647062b705f3705ba705827054a70513704db704a47046d7,
        0x0436703ff703c8703927035c70326702f0702bb70285702507021b701e6701b1,
        0x7017d7014870114700e0700ad7007970046700126ffdf6ffac6ff796ff476ff1,
        0x46fee26feb06fe7e6fe4c6fe1b6fde96fdb86fd876fd566fd256fcf56fcc46fc,
        0x946fc646fc346fc046fbd46fba56fb766fb466fb176fae86faba6fa8b6fa5d6f,
        0xa2e6fa006f9d26f9a46f9766f9496f91b6f8ee6f8c16f8946f8676f83a6f80e6,
        0xf7e16f7b56f7896f75d6f7316f7056f6d96f6ae6f6836f6576f62c6f6016f5d6,
        0x6f5ac6f5816f5576f52c6f5026f4d86f4ae6f4846f45b6f4316f4086f3de6f3b,
        0x56f38c6f3636f33a6f3126f2e96f2c16f2986f2706f2486f2206f1f86f1d16f1,
        0xa96f1816f15a6f1336f10c6f0e56f0be6f0976f0706f04a6f0236effd6efd76e,
        0xfb06ef8a6ef656ef3f6ef196eef36eece6eea96ee836ee5e6ee396ee146edef6,
        0xedcb6eda66ed826ed5d6ed396ed156ecf16eccd6eca96ec856ec616ec3e6ec1a,
        0x6ebf76ebd46ebb06eb8d6eb6a6eb476eb256eb026eadf6eabd6ea9a6ea786ea5,
        0x66ea346ea126e9f06e9ce6e9ac6e98b6e9696e9486e9276e9056e8e46e8c36e8,
        0xa26e8816e8606e8406e81f6e7ff6e7de6e7be6e79e6e77d6e75d6e73d6e71e6e,
        0x6fe6e6de6e6be6e69f6e67f6e6606e6416e6226e6036e5e46e5c56e5a66e5876,
        0xe5686e54a6e52b6e50d6e4ef6e4d06e4b26e4946e4766e4586e43a6e41d6e3ff,
        0x6e3e16e3c46e3a66e3896e36c6e34f6e3316e3146e2f86e2db6e2be6e2a16e28,
        0x56e2686e24c6e22f6e2136e1f76e1da6e1be6e1a26e1866e16b6e14f6e1336e1,
        0x186e0fc6e0e16e0c56e0aa6e08f6e0736e0586e03d6e0226e0076dfed6dfd26d,
        0xfb76df9d6df826df686df4d6df336df196deff6dee56decb6deb16de976de7d6,
        0xde646de4a6de306de176ddfd6dde46ddcb6ddb26dd986dd7f6dd666dd4d6dd35,
        0x6dd1c6dd036dcea6dcd26dcb96dca16dc886dc706dc586dc406dc286dc106dbf,
        0x86dbe06dbc86dbb06db986db816db696db526db3a6db236db0b6daf46dadd6da,
        0xc66daaf6da986da816da6a6da536da3d6da266da0f6d9f96d9e26d9cc6d9b66d,
        0x99f6d9896d9736d95d6d9476d9316d91b6d9056d8ef6d8da6d8c46d8ae6d8996,
        0xd8836d86e6d8596d8436d82e6d8196d8046d7ef6d7da6d7c56d7b06d79b6d787,
        0x6d7726d75d6d7496d7346d7206d70b6d6f76d6e36d6cf6d6bb6d6a66d6926d67,
        0xf6d66b6d6576d6436d62f6d61c6d6086d5f56d5e16d5ce6d5ba6d5a76d5946d5,
        0x816d56d6d55a6d5476d5346d5216d50f6d4fc6d4e96d4d66d4c46d4b16d49f6d,
        0x48c6d47a6d4686d4556d4436d4316d41f6d40d6d3fb6d3e96d3d76d3c56d3b36,
        0xd3a26d3906d37e6d36d6d35b6d34a6d3396d3276d3166d3056d2f46d2e36d2d2,
        0x6d2c16d2b06d29f6d28e6d27d6d26c6d25c6d24b6d23b6d22a6d21a6d2096d1f,
        0x96d1e96d1d96d1c86d1b86d1a86d1986d1886d1786d1696d1596d1496d1396d1,
        0x2a6d11a6d10b6d0fb6d0ec6d0dc6d0cd6d0be6d0af6d09f6d0906d0816d0726d,
        0x0636d0546d0466d0376d0286d0196d00b6cffc6cfee6cfdf6cfd16cfc36cfb46,
        0xcfa66cf986cf8a6cf7c6cf6d6cf5f6cf526cf446cf366cf286cf1a6cf0d6ceff,
        0x6cef16cee46ced66cec96cebc6ceae6cea16ce946ce876ce7a6ce6c6ce5f6ce5,
        0x36ce466ce396ce2c6ce1f6ce136ce066cdf96cded6cde06cdd46cdc76cdbb6cd,
        0xaf6cda36cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd376cd2b6cd1f6c,
        0xd146cd086ccfd6ccf16cce66ccda6cccf6ccc46ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc616cc566cc4b6cc406cc366cc2b6cc216cc166cc0c6cc02,
        0x6cbf76cbed6cbe36cbd96cbcf6cbc46cbba6cbb16cba76cb9d6cb936cb896cb8,
        0x06cb766cb6c6cb636cb596cb506cb466cb3d6cb346cb2b6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cada6cad16cac86cac06cab76caae6caa66ca9e6c,
        0xa956ca8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356,
        0xca2d6ca256ca1e6ca166ca0f6ca076ca006c9f86c9f16c9ea6c9e36c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b26c9ab6c9a46c99d6c9976c9906c98a6c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9346c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8cb6c8c66c8c16c8bd6c8b86c8b46c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85f6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3e47d3777d2a17d16a7cfde7ce0e7cc037c9ca7c7717c4ff7c27d7bff57bd6,
        0xb7bae27b85e7b5e27b3707b10a7aeb07ac617aa1f7a7ec7a5c57a3aa7a19c79f,
        0x9b79da579bbc799dd798097964079482792cd7912278f8078de678c5678ace78,
        0x94d787d578663784f9783967823a780e377f9377e4a77d0577bc777a8e7795a7,
        0x782b77701775dc774bc773a077289771757706676f5b76e5476d5076c5076b54,
        0x76a5b76966768747678576699765b0764cb763e8763087622a761507607875fa,
        0x275ecf75dff75d3175c6575b9b75ad475a0f7594c7588b757cd7571075655755,
        0x9c754e5754307537d752cb7521b7516d750c17501674f6d74ec574e1f74d7b74,
        0xcd874c3674b9674af874a5a749bf749247488b747f37475c746c774633745a07,
        0x450e7447e743ee74360742d374247741bc74132740aa7402273f9b73f1673e91,
        0x73e0d73d8b73d0973c8873c0873b8973b0b73a8e73a12739967391c738a27382,
        0x9737b17373a736c37364d735d973564734f17347e7340d7339b7332b732bb732,
        0x4c731de7317073103730977302b72fc172f5672eed72e8472e1b72db372d4c72,
        0xce672c8072c1a72bb572b5172aee72a8a72a28729c67296572904728a3728437,
        0x27e47278572727726c97266c7260f725b372557724fc724a172447723ed72394,
        0x7233b722e27228a72233721dc721857212f720d9720847202f71fda71f8671f3,
        0x271edf71e8c71e3a71de771d9671d4471cf371ca371c5371c0371bb371b6471b,
        0x1671ac771a7971a2c719df7199271945718f9718ad7186271816717cb7178171,
        0x737716ed716a37165a71611715c97158071538714f1714a9714627141c713d57,
        0x138f7134971304712be7127971235711f0711ac7116871125710e27109f7105c,
        0x7101970fd770f9570f5470f1270ed170e9070e5070e0f70dcf70d8f70d5070d1,
        0x070cd170c9270c5470c1570bd770b9970b5b70b1e70ae170aa470a6770a2b709,
        0xee709b2709767093b708ff708c4708897084f70814707da707a0707667072c70,
        0x6f3706b970680706487060f705d77059e705667052e704f7704bf70488704517,
        0x041a703e4703ad70377703417030b702d5702a07026a7023570200701cc70197,
        0x701637012e700fa700c6700937005f7002c6fff96ffc66ff936ff606ff2e6fef,
        0xb6fec96fe976fe656fe346fe026fdd16fda06fd6f6fd3e6fd0d6fcdd6fcac6fc,
        0x7c6fc4c6fc1c6fbec6fbbd6fb8d6fb5e6fb2f6fb006fad16faa26fa746fa456f,
        0xa176f9e96f9bb6f98d6f9606f9326f9056f8d86f8aa6f87d6f8516f8246f7f76,
        0xf7cb6f79f6f7736f7476f71b6f6ef6f6c46f6986f66d6f6426f6176f5ec6f5c1,
        0x6f5966f56c6f5426f5176f4ed6f4c36f4996f4706f4466f41c6f3f36f3ca6f3a,
        0x16f3786f34f6f3266f2fd6f2d56f2ad6f2846f25c6f2346f20c6f1e46f1bd6f1,
        0x956f16e6f1466f11f6f0f86f0d16f0aa6f0846f05d6f0366f0106efea6efc36e,
        0xf9d6ef776ef526ef2c6ef066eee16eebb6ee966ee716ee4c6ee276ee026eddd6,
        0xedb86ed946ed6f6ed4b6ed276ed036ecdf6ecbb6ec976ec736ec4f6ec2c6ec08,
        0x6ebe56ebc26eb9f6eb7c6eb596eb366eb136eaf16eace6eaac6ea896ea676ea4,
        0x56ea236ea016e9df6e9bd6e99c6e97a6e9596e9376e9166e8f56e8d46e8b36e8,
        0x926e8716e8506e82f6e80f6e7ee6e7ce6e7ae6e78e6e76d6e74d6e72d6e70e6e,
        0x6ee6e6ce6e6af6e68f6e6706e6506e6316e6126e5f36e5d46e5b56e5966e5786,
        0xe5596e53b6e51c6e4fe6e4df6e4c16e4a36e4856e4676e4496e42b6e40e6e3f0,
        0x6e3d36e3b56e3986e37a6e35d6e3406e3236e3066e2e96e2cc6e2b06e2936e27,
        0x66e25a6e23d6e2216e2056e1e96e1cc6e1b06e1946e1796e15d6e1416e1256e1,
        0x0a6e0ee6e0d36e0b76e09c6e0816e0666e04b6e0306e0156dffa6dfdf6dfc56d,
        0xfaa6df8f6df756df5b6df406df266df0c6def26ded86debe6dea46de8a6de706,
        0xde576de3d6de246de0a6ddf16ddd76ddbe6dda56dd8c6dd736dd5a6dd416dd28,
        0x6dd0f6dcf76dcde6dcc66dcad6dc956dc7c6dc646dc4c6dc346dc1c6dc046dbe,
        0xc6dbd46dbbc6dba46db8c6db756db5d6db466db2e6db176db006dae96dad16da,
        0xba6daa36da8c6da766da5f6da486da316da1b6da046d9ee6d9d76d9c16d9aa6d,
        0x9946d97e6d9686d9526d93c6d9266d9106d8fa6d8e46d8cf6d8b96d8a46d88e6,
        0xd8796d8636d84e6d8396d8236d80e6d7f96d7e46d7cf6d7ba6d7a66d7916d77c,
        0x6d7686d7536d73e6d72a6d7166d7016d6ed6d6d96d6c56d6b06d69c6d6886d67,
        0x56d6616d64d6d6396d6256d6126d5fe6d5eb6d5d76d5c46d5b16d59d6d58a6d5,
        0x776d5646d5516d53e6d52b6d5186d5056d4f26d4e06d4cd6d4bb6d4a86d4966d,
        0x4836d4716d45e6d44c6d43a6d4286d4166d4046d3f26d3e06d3ce6d3bc6d3ab6,
        0xd3996d3876d3766d3646d3536d3416d3306d31f6d30d6d2fc6d2eb6d2da6d2c9,
        0x6d2b86d2a76d2966d2866d2756d2646d2546d2436d2326d2226d2126d2016d1f,
        0x16d1e16d1d06d1c06d1b06d1a06d1906d1806d1706d1616d1516d1416d1316d1,
        0x226d1126d1036d0f36d0e46d0d56d0c56d0b66d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03e6d02f6d0216d0126d0046cff56cfe76cfd86cfca6cfbb6cfad6,
        0xcf9f6cf916cf836cf746cf666cf586cf4b6cf3d6cf2f6cf216cf136cf066cef8,
        0x6ceeb6cedd6ced06cec26ceb56cea86ce9a6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce326ce266ce196ce0c6ce006cdf36cde66cdda6cdce6cdc16cdb56cd,
        0xa96cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3d6cd316cd256cd196c,
        0xd0e6cd026ccf76cceb6cce06ccd56ccc96ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc506cc466cc3b6cc316cc266cc1c6cc116cc076cbfc,
        0x6cbf26cbe86cbde6cbd46cbc96cbbf6cbb56cbac6cba26cb986cb8e6cb846cb7,
        0xb6cb716cb686cb5e6cb556cb4b6cb426cb386cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca806ca786ca706ca686ca606ca586ca506ca486ca406ca396ca316,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0xa6c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d76c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8646c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 213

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
        checkHeight grid (reachTick 146 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 213 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 213 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 213 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 213 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 213 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 213 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 213 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P213
