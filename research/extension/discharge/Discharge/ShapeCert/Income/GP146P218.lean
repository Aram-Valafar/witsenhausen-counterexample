import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P218

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e7947e65a7e46a7e1e67def37dbc07d8517d4d37d14d7cdcb7ca557c6f,
        0x87c3af7c07e7bd647ba687b7827b4b87b2037af647acdc7aa6b7a80b7a5bd7a3,
        0x827a15879f3e79d3379b35799467976579590793c6792097905478eab78d0c78,
        0xb76789ea78865786e97857578409782a47814677fee77e9e77d5377c0e77acf7,
        0x799677863777357760b774e7773c7772ac771957708376f7576e6a76d6476c62,
        0x76b6376a68769717687c7678b7669e765b3764cc763e876306762277614b7607,
        0x275f9b75ec875df675d2775c5a75b9075ac875a027593e7587c757bd756ff756,
        0x447558b754d37541d75369752b77520775159750ac7500174f5774eaf74e0974,
        0xd6474cc074c1f74b7e74adf74a42749a67490b74871747d974743746ad746197,
        0x4586744f474463743d474345742b87422c741a1741177408e7400673f8073efa,
        0x73e7573df173d6f73ced73c6c73bec73b6d73aef73a72739f57397a738ff7388,
        0x67380d737947371d736a773631735bc73548734d573462733f07337f7330f732,
        0x9f73230731c173154730e77307b7300f72fa472f3a72ed072e6772dff72d9772,
        0xd3072cc972c6372bfe72b9972b3572ad272a6f72a0c729aa72949728e8728887,
        0x2828727c97276a7270c726ae72651725f4725987253c724e1724867242c723d2,
        0x7237972320722c87227072218721c17216a72114720be720697201471fc071f6,
        0xc71f1871ec571e7271e1f71dcd71d7c71d2a71cda71c8971c3971be971b9a71b,
        0x4b71afc71aae71a6071a12719c5719787192c718e07189471848717fd717b371,
        0x7687171e716d47168b71642715f9715b07156871520714d8714917144a714037,
        0x13bd7137771331712ec712a7712627121d711d971195711517110d710ca71087,
        0x710447100270fc070f7e70f3c70efb70eba70e7970e3970df870db870d7870d3,
        0x970cfa70cba70c7c70c3d70bff70bc170b8370b4570b0870acb70a8e70a5170a,
        0x15709d87099c7096170925708ea708af7087470839707ff707c47078a7075070,
        0x717706dd706a47066b70632705fa705c170589705517051a704e2704ab704737,
        0x043c70406703cf70399703627032c702f7702c17028c7025670221701ec701b8,
        0x701837014f7011a700e6700b37007f7004b700186ffe56ffb26ff7f6ff4d6ff1,
        0xa6fee86feb66fe846fe526fe206fdef6fdbe6fd8d6fd5c6fd2b6fcfa6fcca6fc,
        0x996fc696fc396fc096fbda6fbaa6fb7b6fb4b6fb1c6faed6fabf6fa906fa616f,
        0xa336fa056f9d76f9a96f97b6f94e6f9206f8f36f8c66f8986f86c6f83f6f8126,
        0xf7e66f7b96f78d6f7616f7356f7096f6de6f6b26f6876f65c6f6306f6056f5db,
        0x6f5b06f5856f55b6f5306f5066f4dc6f4b26f4886f45f6f4356f40c6f3e26f3b,
        0x96f3906f3676f33e6f3156f2ed6f2c46f29c6f2746f24c6f2246f1fc6f1d46f1,
        0xac6f1856f15e6f1366f10f6f0e86f0c16f09a6f0746f04d6f0276f0006efda6e,
        0xfb46ef8e6ef686ef426ef1c6eef76eed16eeac6ee866ee616ee3c6ee176edf26,
        0xedce6eda96ed856ed606ed3c6ed186ecf46ecd06ecac6ec886ec646ec406ec1d,
        0x6ebfa6ebd66ebb36eb906eb6d6eb4a6eb276eb056eae26eac06ea9d6ea7b6ea5,
        0x96ea366ea146e9f36e9d16e9af6e98d6e96c6e94a6e9296e9086e8e76e8c66e8,
        0xa56e8846e8636e8426e8226e8016e7e16e7c06e7a06e7806e7606e7406e7206e,
        0x7006e6e06e6c16e6a16e6826e6626e6436e6246e6056e5e66e5c76e5a86e5896,
        0xe56a6e54c6e52d6e50f6e4f16e4d26e4b46e4966e4786e45a6e43c6e41f6e401,
        0x6e3e36e3c66e3a86e38b6e36e6e3506e3336e3166e2f96e2dc6e2c06e2a36e28,
        0x66e26a6e24d6e2316e2156e1f86e1dc6e1c06e1a46e1886e16c6e1516e1356e1,
        0x196e0fe6e0e26e0c76e0ab6e0906e0756e05a6e03f6e0246e0096dfee6dfd46d,
        0xfb96df9e6df846df696df4f6df356df1b6df006dee66decc6deb26de996de7f6,
        0xde656de4b6de326de186ddff6dde56ddcc6ddb36dd9a6dd816dd686dd4f6dd36,
        0x6dd1d6dd046dcec6dcd36dcbb6dca26dc8a6dc716dc596dc416dc296dc116dbf,
        0x96dbe16dbc96dbb16db9a6db826db6a6db536db3b6db246db0d6daf56dade6da,
        0xc76dab06da996da826da6b6da546da3e6da276da106d9fa6d9e36d9cd6d9b76d,
        0x9a06d98a6d9746d95e6d9486d9326d91c6d9066d8f06d8db6d8c56d8af6d89a6,
        0xd8846d86f6d85a6d8446d82f6d81a6d8056d7f06d7db6d7c66d7b16d79c6d787,
        0x6d7736d75e6d74a6d7356d7216d70c6d6f86d6e46d6d06d6bb6d6a76d6936d67,
        0xf6d66b6d6586d6446d6306d61c6d6096d5f56d5e26d5ce6d5bb6d5a86d5946d5,
        0x816d56e6d55b6d5486d5356d5226d50f6d4fd6d4ea6d4d76d4c56d4b26d49f6d,
        0x48d6d47b6d4686d4566d4446d4326d4206d40d6d3fb6d3ea6d3d86d3c66d3b46,
        0xd3a26d3916d37f6d36e6d35c6d34b6d3396d3286d3176d3056d2f46d2e36d2d2,
        0x6d2c16d2b06d29f6d28f6d27e6d26d6d25c6d24c6d23b6d22b6d21a6d20a6d1f,
        0xa6d1e96d1d96d1c96d1b96d1a96d1996d1896d1796d1696d1596d1496d13a6d1,
        0x2a6d11b6d10b6d0fc6d0ec6d0dd6d0cd6d0be6d0af6d0a06d0916d0826d0736d,
        0x0646d0556d0466d0376d0296d01a6d00b6cffd6cfee6cfe06cfd16cfc36cfb56,
        0xcfa66cf986cf8a6cf7c6cf6e6cf606cf526cf446cf366cf286cf1b6cf0d6ceff,
        0x6cef26cee46ced76cec96cebc6ceaf6cea16ce946ce876ce7a6ce6d6ce606ce5,
        0x36ce466ce396ce2c6ce206ce136ce066cdfa6cded6cde16cdd46cdc86cdbb6cd,
        0xaf6cda36cd976cd8b6cd7e6cd726cd666cd5a6cd4f6cd436cd376cd2b6cd206c,
        0xd146cd086ccfd6ccf16cce66ccdb6cccf6ccc46ccb96ccae6cca26cc976cc8c6,
        0xcc816cc766cc6c6cc616cc566cc4b6cc416cc366cc2b6cc216cc176cc0c6cc02,
        0x6cbf76cbed6cbe36cbd96cbcf6cbc56cbbb6cbb16cba76cb9d6cb936cb896cb8,
        0x06cb766cb6c6cb636cb596cb506cb476cb3d6cb346cb2b6cb226cb186cb0f6cb,
        0x066cafd6caf46caeb6cae36cada6cad16cac86cac06cab76caaf6caa66ca9e6c,
        0xa956ca8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3d6ca356,
        0xca2d6ca256ca1e6ca166ca0f6ca076ca006c9f86c9f16c9ea6c9e36c9dc6c9d4,
        0x6c9cd6c9c66c9bf6c9b96c9b26c9ab6c9a46c99d6c9976c9906c98a6c9836c97,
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
        0x7e7ca7e6f67e55e7e3217e0637dd4f7d9fc7d6857d3037cf7f7cc037c89b7c54,
        0x87c20c7bee77bbdd7b8ec7b6157b3567b0ad7ae1a7ab9d7a9357a6df7a49a7a2,
        0x687a04679e3479c3079a3a7985279677794a8792e47912b78f7d78dd978c3f78,
        0xaae78925787a57862d784bd78355781f37809877f4477df777caf77b6d77a317,
        0x78fb777ca7769e7757877455773387721f7710b76ffb76eef76de676ce276be2,
        0x76ae5769eb768f67680376714766287653f764597637676296761b9760de7600,
        0x675f3175e5e75d8e75cc075bf475b2b75a647599f758dd7581c7575e756a1755,
        0xe77552e75478753c3753107525f751af751027505674fab74f0374e5b74db674,
        0xd1274c6f74bce74b2e74a90749f374958748be748257478e746f774662745cf7,
        0x453c744ab7441b7438c742fe74272741e67415c740d27404a73fc373f3c73eb7,
        0x73e3373db073d2d73cac73c2c73bac73b2e73ab073a33739b77393c738c27384,
        0x9737d073759736e27366c735f6735827350e7349b73429733b773347732d7732,
        0x67731f97318b7311d730b17304572fda72f6f72f0572e9c72e3372dcb72d6372,
        0xcfd72c9672c3172bcc72b6772b0372aa072a3d729db7297972918728b8728587,
        0x27f8727997273b726dd7267f72622725c67256a7250f724b472459723ff723a5,
        0x7234c722f47229b72244721ec721967213f720e9720947203f71fea71f9671f4,
        0x271eee71e9b71e4971df671da471d5371d0271cb171c6171c1171bc171b7271b,
        0x2371ad571a8771a39719ec7199f7195271906718ba7186e71823717d87178d71,
        0x743716f9716af716667161d715d47158c71544714fc714b57146e71427713e07,
        0x139a713547130e712c9712847123f711fb711b7711737112f710ec710a971066,
        0x7102370fe170f9f70f5d70f1c70eda70e9a70e5970e1870dd870d9870d5970d1,
        0x970cda70c9b70c5c70c1e70be070ba270b6470b2670ae970aac70a6f70a33709,
        0xf6709ba7097e7094370907708cc70891708567081c707e1707a77076d7073470,
        0x6fa706c1706887064f70616705de705a57056d70535704fe704c67048f704587,
        0x0421703ea703b47037e7034770312702dc702a6702717023c70207701d27019d,
        0x701697013470100700cc7009970065700326ffff6ffcb6ff996ff666ff336ff0,
        0x16fecf6fe9d6fe6b6fe396fe086fdd66fda56fd746fd436fd126fce26fcb16fc,
        0x816fc516fc216fbf16fbc26fb926fb636fb346fb056fad66faa76fa796fa4a6f,
        0xa1c6f9ee6f9c06f9926f9646f9376f9096f8dc6f8af6f8826f8556f8286f7fc6,
        0xf7d06f7a36f7776f74b6f71f6f6f46f6c86f69c6f6716f6466f61b6f5f06f5c5,
        0x6f59b6f5706f5466f51b6f4f16f4c76f49d6f4736f44a6f4206f3f76f3ce6f3a,
        0x56f37b6f3536f32a6f3016f2d96f2b06f2886f2606f2386f2106f1e86f1c06f1,
        0x996f1716f14a6f1236f0fc6f0d56f0ae6f0876f0606f03a6f0136efed6efc76e,
        0xfa16ef7b6ef556ef2f6ef096eee46eebe6ee996ee746ee4f6ee2a6ee056ede06,
        0xedbb6ed976ed726ed4e6ed2a6ed066ece16ecbe6ec9a6ec766ec526ec2f6ec0b,
        0x6ebe86ebc56eba26eb7f6eb5c6eb396eb166eaf36ead16eaae6ea8c6ea6a6ea4,
        0x86ea256ea046e9e26e9c06e99e6e97d6e95b6e93a6e9186e8f76e8d66e8b56e8,
        0x946e8736e8526e8326e8116e7f16e7d06e7b06e7906e7706e7506e7306e7106e,
        0x6f06e6d06e6b16e6916e6726e6536e6336e6146e5f56e5d66e5b76e5996e57a6,
        0xe55b6e53d6e51e6e5006e4e16e4c36e4a56e4876e4696e44b6e42d6e4106e3f2,
        0x6e3d46e3b76e39a6e37c6e35f6e3426e3256e3086e2eb6e2ce6e2b16e2956e27,
        0x86e25c6e23f6e2236e2066e1ea6e1ce6e1b26e1966e17a6e15e6e1436e1276e1,
        0x0b6e0f06e0d46e0b96e09e6e0836e0676e04c6e0316e0176dffc6dfe16dfc66d,
        0xfac6df916df776df5c6df426df286df0d6def36ded96debf6dea56de8c6de726,
        0xde586de3f6de256de0c6ddf26ddd96ddc06dda66dd8d6dd746dd5b6dd426dd2a,
        0x6dd116dcf86dcdf6dcc76dcae6dc966dc7e6dc656dc4d6dc356dc1d6dc056dbe,
        0xd6dbd56dbbd6dba56db8e6db766db5f6db476db306db186db016daea6dad36da,
        0xbc6daa56da8e6da776da606da496da326da1c6da056d9ef6d9d86d9c26d9ab6d,
        0x9956d97f6d9696d9536d93d6d9276d9116d8fb6d8e56d8d06d8ba6d8a56d88f6,
        0xd87a6d8646d84f6d83a6d8246d80f6d7fa6d7e56d7d06d7bb6d7a76d7926d77d,
        0x6d7686d7546d73f6d72b6d7166d7026d6ee6d6da6d6c56d6b16d69d6d6896d67,
        0x56d6626d64e6d63a6d6266d6136d5ff6d5ec6d5d86d5c56d5b16d59e6d58b6d5,
        0x786d5656d5526d53f6d52c6d5196d5066d4f36d4e06d4ce6d4bb6d4a96d4966d,
        0x4846d4716d45f6d44d6d43b6d4296d4176d4046d3f36d3e16d3cf6d3bd6d3ab6,
        0xd39a6d3886d3766d3656d3536d3426d3316d31f6d30e6d2fd6d2ec6d2db6d2ca,
        0x6d2b96d2a86d2976d2866d2756d2656d2546d2446d2336d2236d2126d2026d1f,
        0x16d1e16d1d16d1c16d1b16d1a16d1916d1816d1716d1616d1516d1426d1326d1,
        0x226d1136d1036d0f46d0e46d0d56d0c66d0b76d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03f6d0306d0216d0136d0046cff56cfe76cfd86cfca6cfbc6cfad6,
        0xcf9f6cf916cf836cf756cf676cf596cf4b6cf3d6cf2f6cf226cf146cf066cef9,
        0x6ceeb6cede6ced06cec36ceb56cea86ce9b6ce8e6ce806ce736ce666ce596ce4,
        0xc6ce406ce336ce266ce196ce0d6ce006cdf36cde76cdda6cdce6cdc26cdb56cd,
        0xa96cd9d6cd916cd846cd786cd6c6cd606cd556cd496cd3d6cd316cd256cd1a6c,
        0xd0e6cd036ccf76ccec6cce06ccd56ccca6ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc516cc466cc3b6cc316cc266cc1c6cc116cc076cbfd,
        0x6cbf26cbe86cbde6cbd46cbca6cbc06cbb66cbac6cba26cb986cb8e6cb856cb7,
        0xb6cb716cb686cb5e6cb556cb4b6cb426cb396cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca9a6c,
        0xa916ca896ca816ca786ca706ca686ca606ca586ca506ca486ca406ca396ca316,
        0xca296ca226ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a86c9a16c99a6c9946c98d6c9866c9806c97,
        0xa6c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93c6c9376c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8f06c8ea6c,
        0x8e56c8e06c8db6c8d76c8d26c8cd6c8c86c8c46c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8646c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 218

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
        checkHeight grid (reachTick 146 218) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 218 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 218 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 218 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 218 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P218
