import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7c17d7077d5db7d44a7d2637d03f7cddd7cb5b7c8bd7c60e7c3577c0a,
        0x27bdf07bb447b8a17b60d7b3857b10c7aea27ac457a9f87a7bb7a58b7a3697a1,
        0x5479f4e79d5479b6679984797ae795e3794227926c790c078f1c78d8378bf278,
        0xa69788e978770785fe7849478332781d57807f77f2f77de677ca277b6577a2c7,
        0x78f8777ca776a17757d7745d773427722b771187700a76f0076df976cf676bf7,
        0x76afb76a037690f7681d7672f766447655c7647676394762b5761d8760fe7602,
        0x775f5275e8075db075ce275c1775b4e75a88759c3759017584175782756c6756,
        0x0c755547549d753e97533675285751d5751287507c74fd274f2974e8274ddc74,
        0xd3874c9674bf574b5574ab774a1a7497f748e57484c747b47471e74689745f57,
        0x4563744d274442743b374325742987420c74182740f97407073fe973f6273edd,
        0x73e5973dd673d5373cd273c5173bd273b5373ad573a58739dc73961738e77386,
        0xe737f57377d73706736907361b735a673532734bf7344d733db7336a732fa732,
        0x8b7321c731ae73141730d47306872ffc72f9272f2872ebe72e5572ded72d8672,
        0xd1f72cb872c5372bee72b8972b2572ac272a5f729fc7299b72939728d9728797,
        0x2819727ba7275b726fd726a072643725e67258a7252f724d3724797241f723c5,
        0x7236c72313722bb722637220c721b57215e72108720b27205d7200871fb471f6,
        0x071f0d71eb971e6771e1471dc271d7171d2071ccf71c7e71c2e71bdf71b9071b,
        0x4171af271aa471a5671a09719bb7196f71922718d67188b7183f717f4717a971,
        0x75f71715716cb7168271639715f0715a87155f71518714d07148971442713fb7,
        0x13b57136f71329712e47129f7125a71215711d17118d7114971106710c371080,
        0x7103d70ffb70fb970f7770f3570ef470eb370e7270e3270df170db170d7270d3,
        0x270cf370cb470c7570c3770bf870bba70b7c70b3f70b0270ac470a8870a4b70a,
        0x0f709d2709967095b7091f708e4708a97086e70833707f9707bf707857074b70,
        0x711706d87069f706667062d705f5705bc705847054c70514704dd704a67046e7,
        0x043770401703ca703947035e70328702f2702bc70287702527021c701e8701b3,
        0x7017e7014a70116700e2700ae7007a70047700146ffe16ffae6ff7b6ff486ff1,
        0x66fee46feb26fe806fe4e6fe1c6fdeb6fdba6fd896fd586fd276fcf66fcc66fc,
        0x956fc656fc356fc056fbd66fba66fb776fb486fb196faea6fabb6fa8c6fa5e6f,
        0xa2f6fa016f9d36f9a56f9786f94a6f91d6f8ef6f8c26f8956f8686f83b6f80f6,
        0xf7e26f7b66f78a6f75e6f7326f7066f6db6f6af6f6846f6586f62d6f6026f5d7,
        0x6f5ad6f5826f5586f52d6f5036f4d96f4af6f4856f45c6f4326f4096f3df6f3b,
        0x66f38d6f3646f33b6f3136f2ea6f2c26f2996f2716f2496f2216f1f96f1d16f1,
        0xaa6f1826f15b6f1346f10d6f0e66f0bf6f0986f0716f04b6f0246effe6efd76e,
        0xfb16ef8b6ef656ef406ef1a6eef46eecf6eea96ee846ee5f6ee3a6ee156edf06,
        0xedcb6eda76ed826ed5e6ed3a6ed156ecf16eccd6eca96ec866ec626ec3e6ec1b,
        0x6ebf86ebd46ebb16eb8e6eb6b6eb486eb256eb036eae06eabe6ea9b6ea796ea5,
        0x76ea356ea136e9f16e9cf6e9ad6e98b6e96a6e9496e9276e9066e8e56e8c46e8,
        0xa36e8826e8616e8406e8206e7ff6e7df6e7be6e79e6e77e6e75e6e73e6e71e6e,
        0x6fe6e6df6e6bf6e69f6e6806e6616e6416e6226e6036e5e46e5c56e5a66e5886,
        0xe5696e54a6e52c6e50d6e4ef6e4d16e4b36e4956e4776e4596e43b6e41d6e3ff,
        0x6e3e26e3c46e3a76e38a6e36c6e34f6e3326e3156e2f86e2db6e2be6e2a26e28,
        0x56e2686e24c6e2306e2136e1f76e1db6e1bf6e1a36e1876e16b6e14f6e1346e1,
        0x186e0fc6e0e16e0c66e0aa6e08f6e0746e0596e03e6e0236e0086dfed6dfd26d,
        0xfb86df9d6df836df686df4e6df346df196deff6dee56decb6deb16de976de7e6,
        0xde646de4a6de316de176ddfe6dde46ddcb6ddb26dd996dd806dd676dd4e6dd35,
        0x6dd1c6dd036dceb6dcd26dcba6dca16dc896dc706dc586dc406dc286dc106dbf,
        0x86dbe06dbc86dbb06db996db816db696db526db3a6db236db0c6daf56dadd6da,
        0xc66daaf6da986da816da6a6da546da3d6da266da106d9f96d9e36d9cc6d9b66d,
        0x9a06d9896d9736d95d6d9476d9316d91b6d9056d8f06d8da6d8c46d8af6d8996,
        0xd8846d86e6d8596d8446d82e6d8196d8046d7ef6d7da6d7c56d7b06d79b6d787,
        0x6d7726d75d6d7496d7346d7206d70c6d6f76d6e36d6cf6d6bb6d6a76d6936d67,
        0xf6d66b6d6576d6436d6306d61c6d6086d5f56d5e16d5ce6d5ba6d5a76d5946d5,
        0x816d56e6d55a6d5476d5356d5226d50f6d4fc6d4e96d4d76d4c46d4b16d49f6d,
        0x48c6d47a6d4686d4566d4436d4316d41f6d40d6d3fb6d3e96d3d76d3c56d3b46,
        0xd3a26d3906d37f6d36d6d35c6d34a6d3396d3276d3166d3056d2f46d2e36d2d2,
        0x6d2c16d2b06d29f6d28e6d27d6d26d6d25c6d24b6d23b6d22a6d21a6d20a6d1f,
        0x96d1e96d1d96d1c96d1b86d1a86d1986d1886d1786d1696d1596d1496d1396d1,
        0x2a6d11a6d10b6d0fb6d0ec6d0dc6d0cd6d0be6d0af6d0a06d0906d0816d0726d,
        0x0636d0556d0466d0376d0286d01a6d00b6cffc6cfee6cfdf6cfd16cfc36cfb46,
        0xcfa66cf986cf8a6cf7c6cf6e6cf606cf526cf446cf366cf286cf1a6cf0d6ceff,
        0x6cef26cee46ced76cec96cebc6ceae6cea16ce946ce876ce7a6ce6d6ce606ce5,
        0x36ce466ce396ce2c6ce1f6ce136ce066cdf96cded6cde06cdd46cdc76cdbb6cd,
        0xaf6cda36cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd436cd376cd2b6cd1f6c,
        0xd146cd086ccfd6ccf16cce66ccda6cccf6ccc46ccb96ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc616cc566cc4b6cc406cc366cc2b6cc216cc166cc0c6cc02,
        0x6cbf76cbed6cbe36cbd96cbcf6cbc56cbbb6cbb16cba76cb9d6cb936cb896cb8,
        0x06cb766cb6c6cb636cb596cb506cb466cb3d6cb346cb2b6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cada6cad16cac86cac06cab76caaf6caa66ca9e6c,
        0xa956ca8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356,
        0xca2d6ca256ca1e6ca166ca0f6ca076ca006c9f86c9f16c9ea6c9e36c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b26c9ab6c9a46c99d6c9976c9906c98a6c9836c97,
        0xd6c9766c9706c96a6c9646c95d6c9576c9516c94b6c9456c93f6c9396c9346c9,
        0x2e6c9286c9236c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8cb6c8c66c8c16c8bd6c8b86c8b46c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85f6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7e07d7647d6707d5107d3537d14c7cf087cc957ca057c75e7c4ab7c1f57bf4,
        0x27bc937b9eb7b7507b4c27b2427afd17ad6e7ab197a8d57a69e7a4757a25a7a0,
        0x4d79e4d79c5979a7279895796c5794ff793447919378fec78e4d78cb878b2b78,
        0x9a77882a786b578547783e1782827812877fd677e8977d4377c0277ac7779917,
        0x7860777357760e774ec773ce772b5771a17709076f8476e7b76d7776c7676b78,
        0x76a7e7698876895767a5766b8765cf764e87640576324762467616b7609275fb,
        0xc75ee875e1775d4875c7c75bb275aea75a2575961758a0757e17572475669755,
        0xaf754f8754427538f752dd7522d7517e750d17502674f7d74ed574e2f74d8a74,
        0xce774c4574ba574b0674a68749cc74931748987480074769746d37463f745ac7,
        0x451a74489743fa7436b742de74252741c77413d740b47402c73fa573f2073e9b,
        0x73e1773d9473d1273c9173c1173b9273b1473a9773a1a7399f73924738aa7383,
        0x1737b973742736cb73655735e07356c734f87348673414733a373332732c2732,
        0x53731e5731777310a7309e7303272fc772f5d72ef372e8a72e2172db972d5272,
        0xceb72c8572c2072bbb72b5772af372a9072a2d729cb7296a72909728a9728497,
        0x27e97278a7272c726ce7267172614725b87255c72501724a67244c723f272398,
        0x7233f722e77228f72237721e07218972133720dd720887203371fde71f8a71f3,
        0x671ee371e9071e3d71deb71d9971d4871cf771ca771c5671c0771bb771b6871b,
        0x1971acb71a7d71a2f719e27199571948718fc718b0718657181a717cf7178471,
        0x73a716f0716a67165d71614715cc715837153b714f4714ac714657141f713d87,
        0x13927134c71306712c17127c71238711f3711af7116b71128710e4710a17105e,
        0x7101c70fda70f9870f5670f1570ed370e9370e5270e1270dd170d9270d5270d1,
        0x370cd370c9470c5670c1770bd970b9b70b5e70b2070ae370aa670a6970a2d709,
        0xf0709b4709787093d70901708c67088b7085170816707dc707a2707687072e70,
        0x6f5706bb706827064970611705d8705a07056870530704f9704c17048a704537,
        0x041c703e5703af70379703437030d702d7702a17026c7023770202701cd70199,
        0x7016470130700fc700c870094700617002d6fffa6ffc76ff946ff626ff2f6fef,
        0xd6fecb6fe996fe676fe356fe046fdd26fda16fd706fd3f6fd0e6fcde6fcae6fc,
        0x7d6fc4d6fc1d6fbee6fbbe6fb8f6fb5f6fb306fb016fad26faa46fa756fa476f,
        0xa186f9ea6f9bc6f98e6f9616f9336f9066f8d96f8ac6f87f6f8526f8256f7f96,
        0xf7cc6f7a06f7746f7486f71c6f6f06f6c56f6996f66e6f6436f6186f5ed6f5c2,
        0x6f5976f56d6f5436f5186f4ee6f4c46f49a6f4716f4476f41d6f3f46f3cb6f3a,
        0x26f3796f3506f3276f2fe6f2d66f2ae6f2856f25d6f2356f20d6f1e56f1be6f1,
        0x966f16f6f1476f1206f0f96f0d26f0ab6f0846f05e6f0376f0116efeb6efc46e,
        0xf9e6ef786ef526ef2d6ef076eee26eebc6ee976ee726ee4c6ee276ee036edde6,
        0xedb96ed956ed706ed4c6ed286ed036ecdf6ecbb6ec986ec746ec506ec2d6ec09,
        0x6ebe66ebc36eba06eb7c6eb5a6eb376eb146eaf16eacf6eaac6ea8a6ea686ea4,
        0x66ea246ea026e9e06e9be6e99c6e97b6e9596e9386e9176e8f56e8d46e8b36e8,
        0x926e8716e8516e8306e80f6e7ef6e7cf6e7ae6e78e6e76e6e74e6e72e6e70e6e,
        0x6ee6e6cf6e6af6e6906e6706e6516e6326e6136e5f46e5d56e5b66e5976e5786,
        0xe55a6e53b6e51d6e4fe6e4e06e4c26e4a46e4866e4686e44a6e42c6e40e6e3f1,
        0x6e3d36e3b66e3986e37b6e35e6e3406e3236e3066e2ea6e2cd6e2b06e2936e27,
        0x76e25a6e23e6e2216e2056e1e96e1cd6e1b16e1956e1796e15d6e1416e1266e1,
        0x0a6e0ef6e0d36e0b86e09d6e0816e0666e04b6e0306e0156dffa6dfe06dfc56d,
        0xfaa6df906df756df5b6df416df266df0c6def26ded86debe6dea46de8b6de716,
        0xde576de3d6de246de0b6ddf16ddd86ddbf6dda56dd8c6dd736dd5a6dd416dd29,
        0x6dd106dcf76dcde6dcc66dcad6dc956dc7d6dc646dc4c6dc346dc1c6dc046dbe,
        0xc6dbd46dbbc6dba46db8d6db756db5e6db466db2f6db176db006dae96dad26da,
        0xbb6daa46da8d6da766da5f6da486da326da1b6da046d9ee6d9d76d9c16d9ab6d,
        0x9946d97e6d9686d9526d93c6d9266d9106d8fa6d8e56d8cf6d8b96d8a46d88e6,
        0xd8796d8636d84e6d8396d8246d80f6d7fa6d7e56d7d06d7bb6d7a66d7916d77c,
        0x6d7686d7536d73f6d72a6d7166d7016d6ed6d6d96d6c56d6b16d69d6d6896d67,
        0x56d6616d64d6d6396d6266d6126d5fe6d5eb6d5d86d5c46d5b16d59e6d58a6d5,
        0x776d5646d5516d53e6d52b6d5186d5056d4f36d4e06d4cd6d4bb6d4a86d4966d,
        0x4836d4716d45f6d44c6d43a6d4286d4166d4046d3f26d3e06d3ce6d3bc6d3ab6,
        0xd3996d3876d3766d3646d3536d3416d3306d31f6d30e6d2fc6d2eb6d2da6d2c9,
        0x6d2b86d2a76d2976d2866d2756d2646d2546d2436d2336d2226d2126d2016d1f,
        0x16d1e16d1d16d1c06d1b06d1a06d1906d1806d1716d1616d1516d1416d1326d1,
        0x226d1126d1036d0f46d0e46d0d56d0c66d0b66d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03e6d0306d0216d0126d0046cff56cfe76cfd86cfca6cfbb6cfad6,
        0xcf9f6cf916cf836cf756cf676cf596cf4b6cf3d6cf2f6cf216cf146cf066cef8,
        0x6ceeb6cedd6ced06cec26ceb56cea86ce9b6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce326ce266ce196ce0c6ce006cdf36cde76cdda6cdce6cdc16cdb56cd,
        0xa96cd9d6cd906cd846cd786cd6c6cd606cd546cd486cd3d6cd316cd256cd1a6c,
        0xd0e6cd026ccf76cceb6cce06ccd56ccc96ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc516cc466cc3b6cc316cc266cc1c6cc116cc076cbfc,
        0x6cbf26cbe86cbde6cbd46cbca6cbc06cbb66cbac6cba26cb986cb8e6cb846cb7,
        0xb6cb716cb686cb5e6cb556cb4b6cb426cb386cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca816ca786ca706ca686ca606ca586ca506ca486ca406ca396ca316,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0xa6c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93c6c9376c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d76c8d26c8cd6c8c86c8c46c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8646c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 214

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
        checkHeight grid (reachTick 146 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 214 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 214 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 214 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 214 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 214 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 214 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 214 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P214
