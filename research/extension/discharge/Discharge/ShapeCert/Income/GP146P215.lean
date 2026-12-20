import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbb87dae47d9907d7cb7d5aa7d3497d0a97cdec7cb167c8327c54b7c26,
        0xb7bf917bcc17b9ff7b74e7b4ac7b21d7af9e7ad2e7aad17a8857a6487a4197a1,
        0xf979fe979de579bef79a0579827796557948f792d37912278f7978ddb78c4678,
        0xab978936787b978645784d77837278213780bb77f6977e1d77cd777b9877a5d7,
        0x7928777f8776ce775a8774877736a772527713e7702e76f2376e1b76d1776c17,
        0x76b1b76a227692c7683a7674b7665f7657676490763ad762cd761f0761157603,
        0xe75f6875e9575dc575cf775c2b75b6275a9b759d6759137585375794756d7756,
        0x1d75564754ad753f87534575294751e4751377508a74fe074f3774e8f74dea74,
        0xd4574ca374c0174b6274ac374a267498b748f074857747bf7472974694746007,
        0x456d744dc7444c743bd7432f742a2742167418b741027407973ff273f6b73ee6,
        0x73e6173dde73d5b73cda73c5973bda73b5b73add73a60739e473969738ee7387,
        0x5737fc737847370d7369773621735ad73539734c673453733e27337173300732,
        0x9173222731b473146730da7306d7300272f9772f2d72ec472e5b72df372d8b72,
        0xd2472cbe72c5872bf372b8e72b2a72ac672a6372a017299f7293e728dd7287d7,
        0x281d727be7276072702726a472647725ea7258e72533724d87247d72423723c9,
        0x7237072317722bf722677220f721b8721627210c720b6720617200c71fb871f6,
        0x471f1071ebd71e6a71e1871dc671d7471d2371cd271c8271c3271be271b9371b,
        0x4471af571aa771a5971a0c719be7197271925718d97188d71842717f7717ac71,
        0x76271718716ce716847163b715f3715aa715627151a714d37148b71444713fe7,
        0x13b7713717132c712e6712a17125c71218711d37118f7114c71108710c571082,
        0x7103f70ffd70fbb70f7970f3770ef670eb570e7470e3470df470db470d7470d3,
        0x470cf570cb670c7770c3970bfa70bbc70b7e70b4170b0370ac670a8970a4d70a,
        0x10709d4709987095c70921708e6708aa7087070835707fb707c0707867074d70,
        0x713706da706a0706677062f705f6705be705867054e70516704de704a7704707,
        0x043970402703cc703957035f70329702f3702be70288702537021e701e9701b4,
        0x701807014b70117700e3700af7007c70048700156ffe26ffaf6ff7c6ff4a6ff1,
        0x76fee56feb36fe816fe4f6fe1e6fdec6fdbb6fd8a6fd596fd286fcf76fcc76fc,
        0x976fc666fc366fc076fbd76fba76fb786fb496fb1a6faeb6fabc6fa8d6fa5f6f,
        0xa316fa026f9d46f9a66f9796f94b6f91e6f8f06f8c36f8966f8696f83d6f8106,
        0xf7e36f7b76f78b6f75f6f7336f7076f6dc6f6b06f6856f6596f62e6f6036f5d8,
        0x6f5ae6f5836f5596f52e6f5046f4da6f4b06f4866f45d6f4336f40a6f3e06f3b,
        0x76f38e6f3656f33c6f3146f2eb6f2c36f29a6f2726f24a6f2226f1fa6f1d26f1,
        0xab6f1836f15c6f1346f10d6f0e66f0bf6f0996f0726f04b6f0256effe6efd86e,
        0xfb26ef8c6ef666ef406ef1b6eef56eed06eeaa6ee856ee606ee3b6ee166edf16,
        0xedcc6eda86ed836ed5f6ed3a6ed166ecf26ecce6ecaa6ec866ec636ec3f6ec1c,
        0x6ebf86ebd56ebb26eb8f6eb6c6eb496eb266eb036eae16eabe6ea9c6ea796ea5,
        0x76ea356ea136e9f16e9cf6e9ae6e98c6e96b6e9496e9286e9066e8e56e8c46e8,
        0xa36e8826e8626e8416e8206e8006e7df6e7bf6e79f6e77f6e75f6e73f6e71f6e,
        0x6ff6e6df6e6c06e6a06e6816e6616e6426e6236e6046e5e56e5c66e5a76e5886,
        0xe5696e54b6e52c6e50e6e4f06e4d16e4b36e4956e4776e4596e43b6e41d6e400,
        0x6e3e26e3c56e3a76e38a6e36d6e34f6e3326e3156e2f86e2dc6e2bf6e2a26e28,
        0x56e2696e24c6e2306e2146e1f76e1db6e1bf6e1a36e1876e16b6e1506e1346e1,
        0x186e0fd6e0e16e0c66e0ab6e08f6e0746e0596e03e6e0236e0086dfed6dfd36d,
        0xfb86df9e6df836df696df4e6df346df1a6df006dee66decc6deb26de986de7e6,
        0xde646de4b6de316de186ddfe6dde56ddcb6ddb26dd996dd806dd676dd4e6dd35,
        0x6dd1c6dd046dceb6dcd26dcba6dca16dc896dc716dc596dc406dc286dc106dbf,
        0x86dbe06dbc86dbb16db996db816db6a6db526db3b6db236db0c6daf56dade6da,
        0xc66daaf6da986da816da6b6da546da3d6da266da106d9f96d9e36d9cc6d9b66d,
        0x9a06d98a6d9736d95d6d9476d9316d91b6d9066d8f06d8da6d8c46d8af6d8996,
        0xd8846d86e6d8596d8446d82f6d8196d8046d7ef6d7da6d7c56d7b06d79c6d787,
        0x6d7726d75e6d7496d7356d7206d70c6d6f86d6e36d6cf6d6bb6d6a76d6936d67,
        0xf6d66b6d6576d6436d6306d61c6d6086d5f56d5e16d5ce6d5bb6d5a76d5946d5,
        0x816d56e6d55b6d5486d5356d5226d50f6d4fc6d4e96d4d76d4c46d4b26d49f6d,
        0x48d6d47a6d4686d4566d4436d4316d41f6d40d6d3fb6d3e96d3d76d3c66d3b46,
        0xd3a26d3906d37f6d36d6d35c6d34a6d3396d3286d3166d3056d2f46d2e36d2d2,
        0x6d2c16d2b06d29f6d28e6d27d6d26d6d25c6d24c6d23b6d22a6d21a6d20a6d1f,
        0x96d1e96d1d96d1c96d1b96d1a86d1986d1886d1796d1696d1596d1496d13a6d1,
        0x2a6d11a6d10b6d0fb6d0ec6d0dd6d0cd6d0be6d0af6d0a06d0916d0816d0726d,
        0x0646d0556d0466d0376d0286d01a6d00b6cffc6cfee6cfdf6cfd16cfc36cfb46,
        0xcfa66cf986cf8a6cf7c6cf6e6cf606cf526cf446cf366cf286cf1a6cf0d6ceff,
        0x6cef26cee46ced76cec96cebc6ceae6cea16ce946ce876ce7a6ce6d6ce606ce5,
        0x36ce466ce396ce2c6ce1f6ce136ce066cdf96cded6cde06cdd46cdc86cdbb6cd,
        0xaf6cda36cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd436cd376cd2b6cd1f6c,
        0xd146cd086ccfd6ccf16cce66ccda6cccf6ccc46ccb96ccad6cca26cc976cc8c6,
        0xcc816cc766cc6c6cc616cc566cc4b6cc416cc366cc2b6cc216cc166cc0c6cc02,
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
        0x7dbdc7db4d7da387d8aa7d6b67d4747d1f27cf437cc787c99b7c6b67c3d27c0f,
        0x57be217bb587b89f7b5f67b35e7b0d77ae607abfa7a9a67a7617a52b7a3047a0,
        0xed79ee379ce679af6799127973b7956f793ae791f87904b78ea878d0e78b7d78,
        0x9f578875786fd7858c78423782c1781657801077ec177d7977c3677af9779c17,
        0x788f777627763977516773f7772dd771c7770b576fa876e9e76d9876c9676b98,
        0x76a9d769a6768b2767c1766d4765ea765027641e7633d7625e76182760a975fd,
        0x275efe75e2d75d5d75c9175bc675afe75a3875974758b2757f3757357567a755,
        0xc075508754537539e752ec7523c7518d750e07503574f8b74ee374e3c74d9774,
        0xcf474c5274bb174b1274a74749d87493d748a37480b74774746de7464a745b67,
        0x4524744947440474375742e87425c741d074146740bd7403573fae73f2873ea3,
        0x73e1f73d9c73d1a73c9973c1973b9a73b1c73a9e73a22739a67392b738b17383,
        0x8737c073749736d27365c735e773573734ff7348c7341a733a973338732c8732,
        0x59731eb7317d73110730a37303872fcd72f6272ef872e8f72e2772dbf72d5772,
        0xcf172c8b72c2572bc072b5c72af872a9572a32729d07296f7290e728ad7284d7,
        0x27ee7278f72731726d37267572619725bc7256072505724aa72450723f67239c,
        0x72343722eb722937223b721e47218d72137720e17208b7203671fe271f8d71f3,
        0xa71ee671e9371e4171def71d9d71d4b71cfa71caa71c5a71c0a71bba71b6b71b,
        0x1c71ace71a8071a32719e5719987194b718ff718b3718687181c717d17178771,
        0x73d716f3716a97166071617715ce715867153e714f6714af7146871421713db7,
        0x13947134e71309712c47127f7123a711f5711b17116d7112a710e6710a371061,
        0x7101e70fdc70f9a70f5870f1770ed670e9570e5470e1470dd370d9470d5470d1,
        0x570cd570c9670c5870c1970bdb70b9d70b6070b2270ae570aa870a6b70a2f709,
        0xf2709b67097a7093f70903708c87088d7085270818707dd707a3707697073070,
        0x6f6706bd706847064b70612705da705a27056a70532704fa704c37048b704547,
        0x041e703e7703b07037a703447030e702d8702a37026e7023870203701cf7019a,
        0x7016670131700fd700c970096700627002f6fffb6ffc86ff966ff636ff306fef,
        0xe6fecc6fe9a6fe686fe366fe056fdd36fda26fd716fd406fd106fcdf6fcaf6fc,
        0x7e6fc4e6fc1e6fbef6fbbf6fb906fb606fb316fb026fad36faa56fa766fa486f,
        0xa196f9eb6f9bd6f9906f9626f9346f9076f8da6f8ad6f8806f8536f8266f7fa6,
        0xf7cd6f7a16f7756f7496f71d6f6f16f6c66f69a6f66f6f6446f6196f5ee6f5c3,
        0x6f5986f56e6f5436f5196f4ef6f4c56f49b6f4716f4486f41e6f3f56f3cc6f3a,
        0x36f37a6f3516f3286f2ff6f2d76f2ae6f2866f25e6f2366f20e6f1e66f1be6f1,
        0x976f16f6f1486f1216f0fa6f0d36f0ac6f0856f05f6f0386f0126efeb6efc56e,
        0xf9f6ef796ef536ef2d6ef086eee26eebd6ee976ee726ee4d6ee286ee036eddf6,
        0xedba6ed956ed716ed4c6ed286ed046ece06ecbc6ec986ec746ec516ec2d6ec0a,
        0x6ebe66ebc36eba06eb7d6eb5a6eb376eb156eaf26eacf6eaad6ea8b6ea686ea4,
        0x66ea246ea026e9e06e9bf6e99d6e97b6e95a6e9386e9176e8f66e8d56e8b46e8,
        0x936e8726e8516e8316e8106e7f06e7cf6e7af6e78f6e76f6e74f6e72f6e70f6e,
        0x6ef6e6cf6e6b06e6906e6716e6526e6326e6136e5f46e5d56e5b66e5976e5796,
        0xe55a6e53c6e51d6e4ff6e4e06e4c26e4a46e4866e4686e44a6e42c6e40f6e3f1,
        0x6e3d36e3b66e3996e37b6e35e6e3416e3246e3076e2ea6e2cd6e2b06e2946e27,
        0x76e25b6e23e6e2226e2066e1e96e1cd6e1b16e1956e1796e15e6e1426e1266e1,
        0x0b6e0ef6e0d46e0b86e09d6e0826e0676e04c6e0316e0166dffb6dfe06dfc56d,
        0xfab6df906df766df5b6df416df276df0d6def36ded96debf6dea56de8b6de716,
        0xde576de3e6de246de0b6ddf16ddd86ddbf6dda66dd8d6dd746dd5b6dd426dd29,
        0x6dd106dcf76dcdf6dcc66dcae6dc956dc7d6dc656dc4c6dc346dc1c6dc046dbe,
        0xc6dbd46dbbd6dba56db8d6db756db5e6db466db2f6db186db006dae96dad26da,
        0xbb6daa46da8d6da766da5f6da486da326da1b6da056d9ee6d9d86d9c16d9ab6d,
        0x9956d97e6d9686d9526d93c6d9266d9106d8fb6d8e56d8cf6d8ba6d8a46d88f6,
        0xd8796d8646d84e6d8396d8246d80f6d7fa6d7e56d7d06d7bb6d7a66d7916d77d,
        0x6d7686d7536d73f6d72a6d7166d7026d6ed6d6d96d6c56d6b16d69d6d6896d67,
        0x56d6616d64d6d63a6d6266d6126d5ff6d5eb6d5d86d5c46d5b16d59e6d58a6d5,
        0x776d5646d5516d53e6d52b6d5186d5066d4f36d4e06d4cd6d4bb6d4a86d4966d,
        0x4836d4716d45f6d44d6d43a6d4286d4166d4046d3f26d3e06d3ce6d3bd6d3ab6,
        0xd3996d3886d3766d3646d3536d3426d3306d31f6d30e6d2fd6d2eb6d2da6d2c9,
        0x6d2b86d2a86d2976d2866d2756d2646d2546d2436d2336d2226d2126d2016d1f,
        0x16d1e16d1d16d1c16d1b06d1a06d1906d1816d1716d1616d1516d1416d1326d1,
        0x226d1136d1036d0f46d0e46d0d56d0c66d0b66d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03e6d0306d0216d0126d0046cff56cfe76cfd86cfca6cfbc6cfad6,
        0xcf9f6cf916cf836cf756cf676cf596cf4b6cf3d6cf2f6cf216cf146cf066cef8,
        0x6ceeb6cedd6ced06cec26ceb56cea86ce9b6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce336ce266ce196ce0c6ce006cdf36cde76cdda6cdce6cdc16cdb56cd,
        0xa96cd9d6cd906cd846cd786cd6c6cd606cd546cd496cd3d6cd316cd256cd1a6c,
        0xd0e6cd026ccf76ccec6cce06ccd56ccc96ccbe6ccb36cca86cc9d6cc926cc876,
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

private def grid := tile 146 215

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
        checkHeight grid (reachTick 146 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 215 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 215 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 215 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 215 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 215 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 215 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 215 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 215 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P215
