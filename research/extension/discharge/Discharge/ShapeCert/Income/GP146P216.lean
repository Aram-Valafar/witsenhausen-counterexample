import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P216

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dfae7debc7dd3a7db3c7d8db7d6397d3577d05b7cd4b7ca337c71b7c41,
        0x07c1107be1f7bb3d7b8727b5b87b3137b0817ae007ab947a93a7a6f07a4b57a2,
        0x8c7a07279e6679c6879a7779893796bb794f07932e7917978fcc78e2a78c9178,
        0xb0078979787fa7868378513783ab7824a780ef77f9b77e4e77d0677bc577a887,
        0x795277820776f5775cd774ab7738d772747715f7704e76f4276e3976d3476c33,
        0x76b3676a3c769467685376763766777658d764a7763c3762e3762057612a7605,
        0x275f7c75ea875dd775d0975c3d75b7375aac759e67592375863757a3756e7756,
        0x2c75573754bc7540675353752a1751f2751437509774fec74f4374e9b74df574,
        0xd5174cae74c0c74b6c74ace74a3174995748fa74861747c9747337469d746097,
        0x4577744e574455743c574337742aa7421e741937410a7408173ffa73f7373eed,
        0x73e6973de573d6373ce173c6073be173b6273ae473a67739eb7396f738f57387,
        0xb738027378a737137369d73627735b37353f734cb73459733e77337673306732,
        0x9673227731b97314c730df730727300772f9c72f3272ec872e6072df772d9072,
        0xd2972cc272c5c72bf772b9272b2e72acb72a6872a05729a372942728e1728817,
        0x2821727c27276472705726a87264b725ee7259272536724db7248072426723cc,
        0x723737231a722c27226a72213721bc721657210f720b9720647200f71fbb71f6,
        0x771f1371ec071e6d71e1b71dc971d7771d2671cd571c8471c3471be571b9571b,
        0x4671af871aaa71a5c71a0e719c17197471928718dc7189071844717f9717af71,
        0x7647171a716d0716877163e715f5715ac715647151c714d57148e71447714007,
        0x13ba713747132e712e8712a37125e7121a711d5711917114e7110a710c771084,
        0x7104170fff70fbd70f7b70f3970ef870eb770e7670e3670df570db570d7670d3,
        0x670cf770cb870c7970c3a70bfc70bbe70b8070b4270b0570ac870a8b70a4e70a,
        0x12709d67099a7095e70922708e7708ac7087170836707fc707c2707887074e70,
        0x714706db706a27066970630705f8705bf705877054f70517704e0704a8704717,
        0x043a70404703cd70397703607032a702f5702bf70289702547021f701ea701b6,
        0x701817014d70118700e4700b17007d7004a700166ffe36ffb06ff7d6ff4b6ff1,
        0x86fee66feb46fe826fe506fe1f6fded6fdbc6fd8b6fd5a6fd296fcf86fcc86fc,
        0x986fc676fc376fc086fbd86fba86fb796fb4a6fb1b6faec6fabd6fa8e6fa606f,
        0xa316fa036f9d56f9a76f97a6f94c6f91f6f8f16f8c46f8976f86a6f83d6f8116,
        0xf7e46f7b86f78c6f7606f7346f7086f6dc6f6b16f6856f65a6f62f6f6046f5d9,
        0x6f5af6f5846f5596f52f6f5056f4db6f4b16f4876f45d6f4346f40a6f3e16f3b,
        0x86f38f6f3666f33d6f3146f2ec6f2c36f29b6f2736f24b6f2236f1fb6f1d36f1,
        0xab6f1846f15c6f1356f10e6f0e76f0c06f0996f0736f04c6f0256efff6efd96e,
        0xfb36ef8d6ef676ef416ef1b6eef66eed06eeab6ee856ee606ee3b6ee166edf16,
        0xedcd6eda86ed846ed5f6ed3b6ed176ecf36eccf6ecab6ec876ec636ec406ec1c,
        0x6ebf96ebd56ebb26eb8f6eb6c6eb496eb266eb046eae16eabf6ea9c6ea7a6ea5,
        0x86ea366ea146e9f26e9d06e9ae6e98d6e96b6e94a6e9286e9076e8e66e8c56e8,
        0xa46e8836e8626e8416e8216e8006e7e06e7bf6e79f6e77f6e75f6e73f6e71f6e,
        0x6ff6e6e06e6c06e6a06e6816e6626e6426e6236e6046e5e56e5c66e5a76e5886,
        0xe56a6e54b6e52d6e50e6e4f06e4d26e4b36e4956e4776e4596e43c6e41e6e400,
        0x6e3e36e3c56e3a86e38a6e36d6e3506e3336e3166e2f96e2dc6e2bf6e2a26e28,
        0x66e2696e24d6e2306e2146e1f86e1dc6e1c06e1a46e1886e16c6e1506e1346e1,
        0x196e0fd6e0e26e0c66e0ab6e0906e0746e0596e03e6e0236e0096dfee6dfd36d,
        0xfb86df9e6df836df696df4f6df346df1a6df006dee66decc6deb26de986de7e6,
        0xde656de4b6de316de186ddfe6dde56ddcc6ddb36dd996dd806dd676dd4e6dd35,
        0x6dd1d6dd046dceb6dcd36dcba6dca26dc896dc716dc596dc416dc286dc106dbf,
        0x86dbe16dbc96dbb16db996db826db6a6db526db3b6db246db0c6daf56dade6da,
        0xc76dab06da996da826da6b6da546da3d6da276da106d9fa6d9e36d9cd6d9b66d,
        0x9a06d98a6d9746d95d6d9476d9316d91c6d9066d8f06d8da6d8c56d8af6d8996,
        0xd8846d86f6d8596d8446d82f6d81a6d8046d7ef6d7da6d7c66d7b16d79c6d787,
        0x6d7726d75e6d7496d7356d7206d70c6d6f86d6e36d6cf6d6bb6d6a76d6936d67,
        0xf6d66b6d6576d6446d6306d61c6d6096d5f56d5e26d5ce6d5bb6d5a76d5946d5,
        0x816d56e6d55b6d5486d5356d5226d50f6d4fc6d4ea6d4d76d4c46d4b26d49f6d,
        0x48d6d47a6d4686d4566d4446d4316d41f6d40d6d3fb6d3e96d3d76d3c66d3b46,
        0xd3a26d3916d37f6d36d6d35c6d34a6d3396d3286d3166d3056d2f46d2e36d2d2,
        0x6d2c16d2b06d29f6d28e6d27e6d26d6d25c6d24c6d23b6d22b6d21a6d20a6d1f,
        0x96d1e96d1d96d1c96d1b96d1a96d1996d1896d1796d1696d1596d1496d13a6d1,
        0x2a6d11a6d10b6d0fb6d0ec6d0dd6d0cd6d0be6d0af6d0a06d0916d0826d0736d,
        0x0646d0556d0466d0376d0286d01a6d00b6cffd6cfee6cfe06cfd16cfc36cfb46,
        0xcfa66cf986cf8a6cf7c6cf6e6cf606cf526cf446cf366cf286cf1b6cf0d6ceff,
        0x6cef26cee46ced76cec96cebc6ceaf6cea16ce946ce876ce7a6ce6d6ce606ce5,
        0x36ce466ce396ce2c6ce1f6ce136ce066cdf96cded6cde06cdd46cdc86cdbb6cd,
        0xaf6cda36cd976cd8a6cd7e6cd726cd666cd5a6cd4e6cd436cd376cd2b6cd1f6c,
        0xd146cd086ccfd6ccf16cce66ccda6cccf6ccc46ccb96ccad6cca26cc976cc8c6,
        0xcc816cc766cc6c6cc616cc566cc4b6cc416cc366cc2b6cc216cc166cc0c6cc02,
        0x6cbf76cbed6cbe36cbd96cbcf6cbc56cbbb6cbb16cba76cb9d6cb936cb896cb8,
        0x06cb766cb6c6cb636cb596cb506cb476cb3d6cb346cb2b6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae36cada6cad16cac86cac06cab76caaf6caa66ca9e6c,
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
        0x7dfd77df347ddf97dc377da057d7827d4bf7d1d07cec97cbb57c89d7c58c7c28,
        0x77bf8e7bca57b9cf7b70d7b45e7b1c37af3a7acc47aa617a8107a5ce7a39c7a1,
        0x7b79f6879d6379b6c79981797a4795d27940c792517909f78ef878d5b78bc678,
        0xa3b788b87873c785c97845d782f97819b7804377ef377da877c6477b25779eb7,
        0x78b877789776607753b7741b772ff771e8770d576fc776ebc76db676cb376bb4,
        0x76ab8769c0768cc767da766ec766017651976434763527627376197760bd75fe,
        0x675f1175e3f75d7075ca275bd875b0f75a4975984758c2758027574575689755,
        0xcf7551775461753ac752fa752497519a750ed7504174f9774eef74e4874da374,
        0xcff74c5d74bbc74b1d74a7f749e274947748ad748157477e746e874653745c07,
        0x452d7449c7440d7437e742f074264741d97414e740c57403d73fb673f3073eab,
        0x73e2773da473d2273ca073c2073ba173b2373aa573a28739ad73932738b87383,
        0xf737c67374f736d873662735ed73578735057349273420733ae7333e732ce732,
        0x5f731f07318273115730a87303d72fd172f6772efd72e9472e2b72dc372d5c72,
        0xcf572c8f72c2972bc472b6072afc72a9972a36729d47297372912728b1728517,
        0x27f27279372734726d7726797261c725c07256472509724ae72453723f9723a0,
        0x72347722ee722967223e721e7721907213a720e47208f7203971fe571f9171f3,
        0xd71ee971e9671e4471df271da071d4e71cfd71cad71c5c71c0c71bbd71b6e71b,
        0x1f71ad171a8371a35719e87199b7194e71902718b67186a7181f717d47178971,
        0x73f716f5716ab7166271619715d17158871540714f9714b17146a71423713dd7,
        0x1397713517130b712c6712817123c711f7711b37116f7112c710e8710a571063,
        0x7102070fde70f9c70f5a70f1970ed770e9770e5670e1570dd570d9570d5670d1,
        0x670cd770c9870c5a70c1b70bdd70b9f70b6170b2470ae670aa970a6d70a30709,
        0xf4709b87097c7094070905708ca7088f7085470819707df707a57076b7073170,
        0x6f8706be706857064c70614705db705a37056b70533704fc704c47048d704567,
        0x041f703e8703b27037b703457030f702da702a47026f7023a70205701d07019b,
        0x7016770133700fe700cb7009770063700306fffd6ffca6ff976ff646ff326fef,
        0xf6fecd6fe9b6fe696fe376fe066fdd56fda36fd726fd416fd116fce06fcb06fc,
        0x806fc4f6fc206fbf06fbc06fb916fb616fb326fb036fad46faa66fa776fa496f,
        0xa1a6f9ec6f9be6f9906f9636f9356f9086f8db6f8ae6f8816f8546f8276f7fb6,
        0xf7ce6f7a26f7766f74a6f71e6f6f26f6c76f69b6f6706f6456f61a6f5ef6f5c4,
        0x6f5996f56f6f5446f51a6f4f06f4c66f49c6f4726f4496f41f6f3f66f3cc6f3a,
        0x36f37a6f3516f3296f3006f2d76f2af6f2876f25f6f2376f20f6f1e76f1bf6f1,
        0x986f1706f1496f1226f0fa6f0d36f0ad6f0866f05f6f0396f0126efec6efc66e,
        0xfa06ef7a6ef546ef2e6ef086eee36eebd6ee986ee736ee4e6ee296ee046eddf6,
        0xedba6ed966ed716ed4d6ed296ed056ece16ecbd6ec996ec756ec516ec2e6ec0a,
        0x6ebe76ebc46eba16eb7e6eb5b6eb386eb156eaf26ead06eaad6ea8b6ea696ea4,
        0x76ea256ea036e9e16e9bf6e99d6e97c6e95a6e9396e9186e8f66e8d56e8b46e8,
        0x936e8726e8526e8316e8106e7f06e7d06e7af6e78f6e76f6e74f6e72f6e70f6e,
        0x6ef6e6d06e6b06e6916e6716e6526e6336e6146e5f56e5d66e5b76e5986e5796,
        0xe55a6e53c6e51d6e4ff6e4e16e4c36e4a46e4866e4686e44b6e42d6e40f6e3f1,
        0x6e3d46e3b66e3996e37c6e35e6e3416e3246e3076e2ea6e2ce6e2b16e2946e27,
        0x76e25b6e23f6e2226e2066e1ea6e1ce6e1b26e1966e17a6e15e6e1426e1266e1,
        0x0b6e0ef6e0d46e0b96e09d6e0826e0676e04c6e0316e0166dffb6dfe06dfc66d,
        0xfab6df916df766df5c6df416df276df0d6def36ded96debf6dea56de8b6de716,
        0xde586de3e6de256de0b6ddf26ddd86ddbf6dda66dd8d6dd746dd5b6dd426dd29,
        0x6dd106dcf86dcdf6dcc66dcae6dc966dc7d6dc656dc4d6dc356dc1c6dc046dbe,
        0xc6dbd56dbbd6dba56db8d6db766db5e6db476db2f6db186db016dae96dad26da,
        0xbb6daa46da8d6da766da5f6da496da326da1b6da056d9ee6d9d86d9c16d9ab6d,
        0x9956d97f6d9696d9526d93c6d9276d9116d8fb6d8e56d8cf6d8ba6d8a46d88f6,
        0xd8796d8646d84f6d8396d8246d80f6d7fa6d7e56d7d06d7bb6d7a66d7926d77d,
        0x6d7686d7546d73f6d72b6d7166d7026d6ee6d6d96d6c56d6b16d69d6d6896d67,
        0x56d6616d64d6d63a6d6266d6126d5ff6d5eb6d5d86d5c46d5b16d59e6d58b6d5,
        0x776d5646d5516d53e6d52b6d5196d5066d4f36d4e06d4ce6d4bb6d4a86d4966d,
        0x4846d4716d45f6d44d6d43a6d4286d4166d4046d3f26d3e06d3cf6d3bd6d3ab6,
        0xd3996d3886d3766d3656d3536d3426d3306d31f6d30e6d2fd6d2ec6d2db6d2c9,
        0x6d2b96d2a86d2976d2866d2756d2656d2546d2436d2336d2226d2126d2026d1f,
        0x16d1e16d1d16d1c16d1b16d1a16d1916d1816d1716d1616d1516d1416d1326d1,
        0x226d1136d1036d0f46d0e46d0d56d0c66d0b66d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03f6d0306d0216d0126d0046cff56cfe76cfd86cfca6cfbc6cfad6,
        0xcf9f6cf916cf836cf756cf676cf596cf4b6cf3d6cf2f6cf216cf146cf066cef8,
        0x6ceeb6cedd6ced06cec36ceb56cea86ce9b6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce336ce266ce196ce0c6ce006cdf36cde76cdda6cdce6cdc16cdb56cd,
        0xa96cd9d6cd906cd846cd786cd6c6cd606cd546cd496cd3d6cd316cd256cd1a6c,
        0xd0e6cd036ccf76ccec6cce06ccd56ccca6ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc516cc466cc3b6cc316cc266cc1c6cc116cc076cbfd,
        0x6cbf26cbe86cbde6cbd46cbca6cbc06cbb66cbac6cba26cb986cb8e6cb846cb7,
        0xb6cb716cb686cb5e6cb556cb4b6cb426cb396cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca816ca786ca706ca686ca606ca586ca506ca486ca406ca396ca316,
        0xca296ca226ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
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

private def grid := tile 146 216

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
        checkHeight grid (reachTick 146 216) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 216 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 216 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 216 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 216 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 216 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 216 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 216 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P216
