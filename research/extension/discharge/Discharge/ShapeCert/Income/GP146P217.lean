import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P217

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e3a27e28e7e0d87de9b7dbf47d90c7d5e57d2a97cf5e7cc107c8c97c59,
        0x57c26f7bf5d7bc5f7b97a7b6a97b3f17b14d7aebc7ac417a9db7a7867a5417a3,
        0x0e7a0ec79ed879cd479adc798f279715795457937f791c57901478e6f78cd378,
        0xb3f789b578833786b978547783dd7827a7811d77fc777e7877d2f77bec77aae7,
        0x79767784477717775ee774cb773ac772917717c7706a76f5d76e5376d4e76c4c,
        0x76b4e76a547695d76869767797668c765a2764bb763d7762f6762177613c7606,
        0x375f8d75eb975de875d1975c4d75b8275abb759f57593275870757b1756f4756,
        0x397557f754c8754137535f752ad751fd7514f750a274ff774f4e74ea674e0074,
        0xd5b74cb874c1674b7674ad774a3a7499e749037486a747d27473b746a6746127,
        0x457f744ed7445c743cd7433f742b2742267419b74111740887400073f7a73ef4,
        0x73e6f73dec73d6973ce773c6673be773b6873aea73a6d739f073975738fa7388,
        0x1738087379073719736a27362d735b873544734d07345e733ec7337b7330a732,
        0x9b7322c731be73150730e3730777300b72fa072f3672ecd72e6472dfb72d9472,
        0xd2c72cc672c6072bfb72b9672b3272ace72a6b72a09729a772946728e5728857,
        0x2825727c67276772709726ab7264e725f17259572539724de7248472429723d0,
        0x723767231d722c57226d72216721bf7216872112720bc720677201271fbd71f6,
        0x971f1671ec271e7071e1d71dcb71d7a71d2871cd771c8771c3771be771b9871b,
        0x4971afa71aac71a5e71a10719c3719767192a718de7189271847717fb717b171,
        0x7667171c716d27168971640715f7715ae715667151e714d77148f71449714027,
        0x13bb7137571330712ea712a5712607121b711d7711937114f7110c710c971086,
        0x710437100170fbe70f7d70f3b70efa70eb970e7870e3770df770db770d7770d3,
        0x870cf870cb970c7a70c3c70bfd70bbf70b8270b4470b0770ac970a8c70a5070a,
        0x13709d77099b7095f70924708e8708ad7087270838707fd707c3707897074f70,
        0x716706dc706a37066a70631705f9705c0705887055070519704e1704aa704727,
        0x043b70405703ce70398703617032b702f6702c07028b7025570220701eb701b7,
        0x701827014e70119700e5700b27007e7004b700176ffe46ffb16ff7e6ff4c6ff1,
        0x96fee76feb56fe836fe516fe206fdee6fdbd6fd8c6fd5b6fd2a6fcf96fcc96fc,
        0x996fc686fc386fc086fbd96fba96fb7a6fb4b6fb1c6faed6fabe6fa8f6fa616f,
        0xa326fa046f9d66f9a86f97a6f94d6f91f6f8f26f8c56f8986f86b6f83e6f8126,
        0xf7e56f7b96f78d6f7606f7356f7096f6dd6f6b26f6866f65b6f6306f6056f5da,
        0x6f5af6f5856f55a6f5306f5066f4dc6f4b26f4886f45e6f4346f40b6f3e26f3b,
        0x86f38f6f3666f33e6f3156f2ec6f2c46f29c6f2736f24b6f2236f1fb6f1d46f1,
        0xac6f1846f15d6f1366f10f6f0e86f0c16f09a6f0736f04c6f0266f0006efd96e,
        0xfb36ef8d6ef676ef416ef1c6eef66eed16eeab6ee866ee616ee3c6ee176edf26,
        0xedcd6eda96ed846ed606ed3b6ed176ecf36eccf6ecab6ec876ec646ec406ec1d,
        0x6ebf96ebd66ebb36eb906eb6d6eb4a6eb276eb046eae26eabf6ea9d6ea7a6ea5,
        0x86ea366ea146e9f26e9d06e9af6e98d6e96b6e94a6e9296e9076e8e66e8c56e8,
        0xa46e8836e8626e8426e8216e8016e7e06e7c06e7a06e77f6e75f6e73f6e71f6e,
        0x7006e6e06e6c06e6a16e6816e6626e6436e6236e6046e5e56e5c66e5a86e5896,
        0xe56a6e54c6e52d6e50f6e4f06e4d26e4b46e4966e4786e45a6e43c6e41e6e401,
        0x6e3e36e3c56e3a86e38b6e36d6e3506e3336e3166e2f96e2dc6e2bf6e2a36e28,
        0x66e26a6e24d6e2316e2146e1f86e1dc6e1c06e1a46e1886e16c6e1506e1356e1,
        0x196e0fd6e0e26e0c76e0ab6e0906e0756e05a6e03f6e0246e0096dfee6dfd36d,
        0xfb96df9e6df846df696df4f6df346df1a6df006dee66decc6deb26de986de7e6,
        0xde656de4b6de326de186ddff6dde56ddcc6ddb36dd9a6dd816dd686dd4f6dd36,
        0x6dd1d6dd046dcec6dcd36dcba6dca26dc8a6dc716dc596dc416dc296dc116dbf,
        0x96dbe16dbc96dbb16db996db826db6a6db536db3b6db246db0c6daf56dade6da,
        0xc76dab06da996da826da6b6da546da3e6da276da106d9fa6d9e36d9cd6d9b66d,
        0x9a06d98a6d9746d95e6d9486d9326d91c6d9066d8f06d8da6d8c56d8af6d89a6,
        0xd8846d86f6d8596d8446d82f6d81a6d8056d7f06d7db6d7c66d7b16d79c6d787,
        0x6d7736d75e6d7496d7356d7216d70c6d6f86d6e46d6cf6d6bb6d6a76d6936d67,
        0xf6d66b6d6576d6446d6306d61c6d6096d5f56d5e26d5ce6d5bb6d5a86d5946d5,
        0x816d56e6d55b6d5486d5356d5226d50f6d4fc6d4ea6d4d76d4c46d4b26d49f6d,
        0x48d6d47b6d4686d4566d4446d4326d41f6d40d6d3fb6d3e96d3d86d3c66d3b46,
        0xd3a26d3916d37f6d36d6d35c6d34b6d3396d3286d3176d3056d2f46d2e36d2d2,
        0x6d2c16d2b06d29f6d28e6d27e6d26d6d25c6d24c6d23b6d22b6d21a6d20a6d1f,
        0xa6d1e96d1d96d1c96d1b96d1a96d1996d1896d1796d1696d1596d1496d13a6d1,
        0x2a6d11b6d10b6d0fc6d0ec6d0dd6d0cd6d0be6d0af6d0a06d0916d0826d0736d,
        0x0646d0556d0466d0376d0286d01a6d00b6cffd6cfee6cfe06cfd16cfc36cfb56,
        0xcfa66cf986cf8a6cf7c6cf6e6cf606cf526cf446cf366cf286cf1b6cf0d6ceff,
        0x6cef26cee46ced76cec96cebc6ceaf6cea16ce946ce876ce7a6ce6d6ce606ce5,
        0x36ce466ce396ce2c6ce1f6ce136ce066cdfa6cded6cde06cdd46cdc86cdbb6cd,
        0xaf6cda36cd976cd8a6cd7e6cd726cd666cd5a6cd4f6cd436cd376cd2b6cd206c,
        0xd146cd086ccfd6ccf16cce66ccdb6cccf6ccc46ccb96ccae6cca26cc976cc8c6,
        0xcc816cc766cc6c6cc616cc566cc4b6cc416cc366cc2b6cc216cc166cc0c6cc02,
        0x6cbf76cbed6cbe36cbd96cbcf6cbc56cbbb6cbb16cba76cb9d6cb936cb896cb8,
        0x06cb766cb6c6cb636cb596cb506cb476cb3d6cb346cb2b6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae36cada6cad16cac86cac06cab76caaf6caa66ca9e6c,
        0xa956ca8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356,
        0xca2d6ca256ca1e6ca166ca0f6ca076ca006c9f86c9f16c9ea6c9e36c9db6c9d4,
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
        0x7e3d17e3177e1b07dfb47dd407da777d76e7d43c7d0f87cdac7ca627c7247c3f,
        0x87c0dc7bdd57bae47b8097b5467b2987affe7ad797ab087a8ab7a65e7a4237a1,
        0xf979fde79dd279bd4799e3798007962a7945f7929f790ea78f3f78d9e78c0678,
        0xa78788f278774785fe784907832a781ca7807077f1e77dd277c8c77b4c77a117,
        0x78dc777ac776817755b7743a7731d77205770f276fe276ed776dd076ccc76bcc,
        0x76ad0769d7768e2767f076701766167652d764487636576286761a9760cf75ff,
        0x775f2275e5075d8075cb275be775b1e75a5775993758d0758107575275696755,
        0xdc755237546d753b87530675255751a5750f87504c74fa274ef974e5274dad74,
        0xd0974c6774bc674b2674a88749eb74950748b67481e74786746f07465b745c87,
        0x4535744a47441474386742f87426b741e074155740cc7404473fbd73f3773eb1,
        0x73e2d73daa73d2873ca773c2673ba773b2973aab73a2e739b273937738bd7384,
        0x4737cc73754736dd73667735f27357d7350a7349773425733b373342732d2732,
        0x63731f57318773119730ad7304172fd672f6b72f0172e9872e2f72dc772d6072,
        0xcf972c9372c2d72bc872b6472b0072a9d72a3a729d87297672915728b5728557,
        0x27f57279672738726da7267c72620725c3725677250c724b172456723fc723a3,
        0x7234a722f17229972241721ea721937213d720e7720917203c71fe771f9371f3,
        0xf71eec71e9971e4671df471da271d5171d0071caf71c5f71c0f71bbf71b7071b,
        0x2171ad371a8571a37719ea7199d7195071904718b87186c71821717d67178b71,
        0x741716f7716ae716647161b715d37158a71542714fa714b37146c71425713df7,
        0x1398713527130d712c8712827123e711f9711b5711717112e710ea710a771064,
        0x7102270fdf70f9d70f5c70f1a70ed970e9870e5770e1770dd770d9770d5770d1,
        0x870cd970c9a70c5b70c1d70bde70ba070b6370b2570ae870aab70a6e70a32709,
        0xf5709b97097d7094270906708cb70890708557081b707e0707a67076c7073270,
        0x6f9706c0706877064e70615705dd705a47056c70534704fd704c57048e704577,
        0x0420703e9703b37037d7034670311702db702a5702707023b70206701d17019c,
        0x7016870134700ff700cc7009870064700316fffe6ffcb6ff986ff656ff336ff0,
        0x06fece6fe9c6fe6a6fe386fe076fdd56fda46fd736fd426fd126fce16fcb16fc,
        0x806fc506fc206fbf16fbc16fb926fb626fb336fb046fad56faa66fa786fa496f,
        0xa1b6f9ed6f9bf6f9916f9646f9366f9096f8db6f8ae6f8816f8556f8286f7fb6,
        0xf7cf6f7a36f7766f74a6f71f6f6f36f6c76f69c6f6716f6456f61a6f5ef6f5c5,
        0x6f59a6f56f6f5456f51b6f4f16f4c76f49d6f4736f4496f4206f3f66f3cd6f3a,
        0x46f37b6f3526f3296f3016f2d86f2b06f2876f25f6f2376f20f6f1e76f1c06f1,
        0x986f1716f1496f1226f0fb6f0d46f0ad6f0866f0606f0396f0136efec6efc66e,
        0xfa06ef7a6ef546ef2f6ef096eee36eebe6ee996ee736ee4e6ee296ee046ede06,
        0xedbb6ed966ed726ed4e6ed296ed056ece16ecbd6ec996ec766ec526ec2e6ec0b,
        0x6ebe86ebc46eba16eb7e6eb5b6eb386eb166eaf36ead06eaae6ea8c6ea696ea4,
        0x76ea256ea036e9e16e9bf6e99e6e97c6e95b6e9396e9186e8f76e8d66e8b56e8,
        0x946e8736e8526e8316e8116e7f06e7d06e7b06e7906e76f6e74f6e72f6e7106e,
        0x6f06e6d06e6b16e6916e6726e6526e6336e6146e5f56e5d66e5b76e5986e5796,
        0xe55b6e53c6e51e6e4ff6e4e16e4c36e4a56e4876e4696e44b6e42d6e40f6e3f2,
        0x6e3d46e3b76e3996e37c6e35f6e3426e3256e3086e2eb6e2ce6e2b16e2946e27,
        0x86e25b6e23f6e2226e2066e1ea6e1ce6e1b26e1966e17a6e15e6e1426e1276e1,
        0x0b6e0f06e0d46e0b96e09e6e0826e0676e04c6e0316e0166dffb6dfe16dfc66d,
        0xfab6df916df766df5c6df426df276df0d6def36ded96debf6dea56de8b6de726,
        0xde586de3e6de256de0b6ddf26ddd96ddbf6dda66dd8d6dd746dd5b6dd426dd29,
        0x6dd116dcf86dcdf6dcc76dcae6dc966dc7d6dc656dc4d6dc356dc1d6dc056dbe,
        0xd6dbd56dbbd6dba56db8e6db766db5e6db476db2f6db186db016daea6dad26da,
        0xbb6daa46da8d6da766da606da496da326da1c6da056d9ee6d9d86d9c26d9ab6d,
        0x9956d97f6d9696d9536d93d6d9276d9116d8fb6d8e56d8d06d8ba6d8a46d88f6,
        0xd8796d8646d84f6d83a6d8246d80f6d7fa6d7e56d7d06d7bb6d7a66d7926d77d,
        0x6d7686d7546d73f6d72b6d7166d7026d6ee6d6da6d6c56d6b16d69d6d6896d67,
        0x56d6616d64e6d63a6d6266d6136d5ff6d5eb6d5d86d5c56d5b16d59e6d58b6d5,
        0x786d5646d5516d53e6d52c6d5196d5066d4f36d4e06d4ce6d4bb6d4a96d4966d,
        0x4846d4716d45f6d44d6d43b6d4286d4166d4046d3f26d3e16d3cf6d3bd6d3ab6,
        0xd3996d3886d3766d3656d3536d3426d3316d31f6d30e6d2fd6d2ec6d2db6d2ca,
        0x6d2b96d2a86d2976d2866d2756d2656d2546d2436d2336d2226d2126d2026d1f,
        0x16d1e16d1d16d1c16d1b16d1a16d1916d1816d1716d1616d1516d1426d1326d1,
        0x226d1136d1036d0f46d0e46d0d56d0c66d0b76d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03f6d0306d0216d0136d0046cff56cfe76cfd86cfca6cfbc6cfad6,
        0xcf9f6cf916cf836cf756cf676cf596cf4b6cf3d6cf2f6cf216cf146cf066cef9,
        0x6ceeb6cedd6ced06cec36ceb56cea86ce9b6ce8e6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce336ce266ce196ce0c6ce006cdf36cde76cdda6cdce6cdc16cdb56cd,
        0xa96cd9d6cd916cd846cd786cd6c6cd606cd546cd496cd3d6cd316cd256cd1a6c,
        0xd0e6cd036ccf76ccec6cce06ccd56ccca6ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc516cc466cc3b6cc316cc266cc1c6cc116cc076cbfd,
        0x6cbf26cbe86cbde6cbd46cbca6cbc06cbb66cbac6cba26cb986cb8e6cb856cb7,
        0xb6cb716cb686cb5e6cb556cb4b6cb426cb396cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca816ca786ca706ca686ca606ca586ca506ca486ca406ca396ca316,
        0xca296ca226ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9946c98d6c9866c9806c97,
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

private def grid := tile 146 217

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
        checkHeight grid (reachTick 146 217) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 217 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 217 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 217 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 217 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P217
