import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ffa78fe778fc878f9c78f6578f2278ed378e7a78e1578da778d2e78ca,
        0xc78c2278b8e78af278a50789a6788f67884078785786c4785ff7853678469783,
        0x98782c5781ef781167803b77f5f77e8277da377cc377be377b0277a217794077,
        0x85e7777d7769d775bc774dc773fe7731f77242771657708a76faf76ed676dfe7,
        0x6d2776c5176b7d76aaa769d876908768397676c766a0765d57650c764447637e,
        0x762ba761f6761357607475fb575ef875e3c75d8275cc975c1175b5b75aa6759f,
        0x37594175890757e17573375687755dc7553275489753e27533c75297751f4751,
        0x52750b17501174f7374ed574e3974d9e74d0474c6c74bd474b3e74aa874a1474,
        0x981748ef7485d747cd7473e746b074623745977450c74482743f974371742ea7,
        0x4263741de7415a740d67405373fd173f5173ed073e5173dd373d5573cd873c5c,
        0x73be173b6773aed73a74739fc739857390e7389873823737af7373b736c87365,
        0x6735e473573735037349373425733b673349732dc7326f73204731997312e730,
        0xc47305b72ff272f8a72f2372ebc72e5672df072d8b72d2672cc272c5e72bfb72,
        0xb9972b3772ad572a7472a14729b472955728f6728977283a727dc7277f727237,
        0x26c77266b72610725b67255b72502724a972450723f77239f72348722f17229a,
        0x72244721ee7219972144720ef7209b7204771ff471fa171f4e71efc71eaa71e5,
        0x971e0871db771d6771d1771cc771c7871c2971bdb71b8c71b3f71af171aa471a,
        0x5771a0b719bf7197371927718dc7189171847717fd717b37176a71720716d771,
        0x68f71647715ff715b77157071528714e27149b714557140f713c9713847133f7,
        0x12fa712b6712727122e711ea711a77116471121710de7109c7105a7101870fd6,
        0x70f9570f5470f1370ed370e9270e5270e1370dd370d9470d5570d1670cd770c9,
        0x970c5b70c1d70bdf70ba270b6570b2870aeb70aaf70a7270a36709fb709bf709,
        0x84709487090d708d3708987085e70824707ea707b0707777073d70704706cb70,
        0x6937065a70622705ea705b27057a705437050c704d57049e7046770430703fa7,
        0x03c47038e7035870323702ed702b8702837024e70219701e5701b17017c70149,
        0x70115700e1700ae7007a70047700146ffe26ffaf6ff7c6ff4a6ff186fee66feb,
        0x46fe836fe516fe206fdef6fdbe6fd8d6fd5c6fd2c6fcfc6fccb6fc9b6fc6c6fc,
        0x3c6fc0c6fbdd6fbae6fb7e6fb4f6fb216faf26fac36fa956fa676fa396fa0b6f,
        0x9dd6f9af6f9826f9546f9276f8fa6f8cd6f8a06f8746f8476f81b6f7ee6f7c26,
        0xf7966f76a6f73f6f7136f6e86f6bc6f6916f6666f63b6f6106f5e66f5bb6f591,
        0x6f5676f53c6f5126f4e86f4bf6f4956f46b6f4426f4196f3f06f3c76f39e6f37,
        0x56f34c6f3246f2fb6f2d36f2ab6f2836f25b6f2336f20b6f1e46f1bc6f1956f1,
        0x6d6f1466f11f6f0f86f0d26f0ab6f0846f05e6f0376f0116efeb6efc56ef9f6e,
        0xf796ef546ef2e6ef096eee36eebe6ee996ee746ee4f6ee2a6ee056ede16edbc6,
        0xed986ed736ed4f6ed2b6ed076ece36ecbf6ec9b6ec786ec546ec316ec0e6ebea,
        0x6ebc76eba46eb816eb5f6eb3c6eb196eaf76ead46eab26ea906ea6e6ea4c6ea2,
        0xa6ea086e9e66e9c46e9a36e9816e9606e93f6e91e6e8fc6e8db6e8bb6e89a6e8,
        0x796e8586e8386e8176e7f76e7d76e7b66e7966e7766e7566e7376e7176e6f76e,
        0x6d86e6b86e6996e6796e65a6e63b6e61c6e5fd6e5de6e5bf6e5a16e5826e5636,
        0xe5456e5276e5086e4ea6e4cc6e4ae6e4906e4726e4546e4366e4196e3fb6e3de,
        0x6e3c06e3a36e3866e3696e34c6e32f6e3126e2f56e2d86e2bb6e29f6e2826e26,
        0x66e2496e22d6e2116e1f56e1d96e1bd6e1a16e1856e1696e14e6e1326e1166e0,
        0xfb6e0e06e0c46e0a96e08e6e0736e0586e03d6e0226e0076dfec6dfd26dfb76d,
        0xf9d6df826df686df4e6df346df196deff6dee56decb6deb26de986de7e6de656,
        0xde4b6de316de186ddff6dde56ddcc6ddb36dd9a6dd816dd686dd4f6dd366dd1e,
        0x6dd056dcec6dcd46dcbb6dca36dc8b6dc726dc5a6dc426dc2a6dc126dbfa6dbe,
        0x26dbcb6dbb36db9b6db846db6c6db556db3d6db266db0f6daf76dae06dac96da,
        0xb26da9b6da846da6e6da576da406da2a6da136d9fd6d9e66d9d06d9b96d9a36d,
        0x98d6d9776d9616d94b6d9356d91f6d9096d8f46d8de6d8c86d8b36d89d6d8886,
        0xd8726d85d6d8486d8336d81e6d8096d7f46d7df6d7ca6d7b56d7a06d78c6d777,
        0x6d7626d74e6d7396d7256d7116d6fc6d6e86d6d46d6c06d6ac6d6986d6846d67,
        0x06d65c6d6496d6356d6216d60e6d5fa6d5e76d5d36d5c06d5ad6d5996d5866d5,
        0x736d5606d54d6d53a6d5276d5156d5026d4ef6d4dc6d4ca6d4b76d4a56d4926d,
        0x4806d46e6d45c6d4496d4376d4256d4136d4016d3ef6d3dd6d3cc6d3ba6d3a86,
        0xd3976d3856d3736d3626d3516d33f6d32e6d31d6d30b6d2fa6d2e96d2d86d2c7,
        0x6d2b66d2a66d2956d2846d2736d2636d2526d2426d2316d2216d2106d2006d1f,
        0x06d1df6d1cf6d1bf6d1af6d19f6d18f6d17f6d16f6d1606d1506d1406d1316d1,
        0x216d1126d1026d0f36d0e36d0d46d0c56d0b66d0a76d0976d0886d0796d06a6d,
        0x05c6d04d6d03e6d02f6d0216d0126d0036cff56cfe66cfd86cfca6cfbb6cfad6,
        0xcf9f6cf916cf836cf756cf676cf596cf4b6cf3d6cf2f6cf226cf146cf066cef9,
        0x6ceeb6cede6ced06cec36ceb66cea86ce9b6ce8e6ce816ce746ce676ce5a6ce4,
        0xd6ce406ce336ce266ce1a6ce0d6ce006cdf46cde76cddb6cdcf6cdc26cdb66cd,
        0xaa6cd9e6cd916cd856cd796cd6d6cd616cd556cd4a6cd3e6cd326cd266cd1b6c,
        0xd0f6cd046ccf86cced6cce16ccd66cccb6ccbf6ccb46cca96cc9e6cc936cc886,
        0xcc7d6cc726cc676cc5d6cc526cc476cc3d6cc326cc286cc1d6cc136cc086cbfe,
        0x6cbf46cbea6cbdf6cbd56cbcb6cbc16cbb76cbad6cba36cb9a6cb906cb866cb7,
        0xc6cb736cb696cb606cb566cb4d6cb446cb3a6cb316cb286cb1f6cb166cb0c6cb,
        0x036cafa6caf26cae96cae06cad76cace6cac66cabd6cab56caac6caa46ca9b6c,
        0xa936ca8b6ca826ca7a6ca726ca6a6ca626ca5a6ca526ca4a6ca426ca3a6ca336,
        0xca2b6ca236ca1c6ca146ca0d6ca056c9fe6c9f76c9ef6c9e86c9e16c9da6c9d3,
        0x6c9cc6c9c56c9be6c9b76c9b06c9a96c9a36c99c6c9956c98f6c9886c9826c97,
        0xb6c9756c96f6c9696c9626c95c6c9566c9506c94a6c9446c93e6c9386c9336c9,
        0x2d6c9276c9226c91c6c9166c9116c90c6c9066c9016c8fc6c8f66c8f16c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d36c8cf6c8ca6c8c56c8c16c8bc6c8b76c8b36c8af6,
        0xc8aa6c8a66c8a26c89d6c8996c8956c8916c88d6c8896c8856c8826c87e6c87a,
        0x6c8766c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8406c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffd78ff078fd778fb278f8078f4378efa78ea678e4778dde78d6a78ced78c6,
        0x778bd878b4078aa1789fb7894e7889b787e278724786617859a784cf78400783,
        0x2e7825978182780a877fcd77ef077e1277d3277c5377b7277a91779b0778ce77,
        0x7ed7770c7762c7754c7746c7738e772b0771d3770f77701c76f4276e6976d927,
        0x6cbb76be676b1376a4076970768a0767d2767057663a76570764a8763e17631b,
        0x7625776195760d47601475f5675e9a75ddf75d2575c6d75bb675b0075a4c7599,
        0xa758e8758387578a756dd7563175586754dd754357538f752e975245751a3751,
        0x017506174fc274f2474e8774deb74d5174cb874c2074b8874af374a5e749ca74,
        0x937748a67481574786746f77466a745dd74552744c77443d743b57432d742a67,
        0x42217419c74118740947401273f9173f1073e9173e1273d9473d1673c9a73c1e,
        0x73ba473b2a73ab073a38739c073949738d37385e737e973775737017368f7361,
        0xd735ac7353b734cb7345c733ed7337f73312732a573239731ce73163730f9730,
        0x907302772fbe72f5672eef72e8972e2372dbd72d5872cf472c9072c2d72bca72,
        0xb6872b0672aa572a44729e47298472925728c7728687280b727ae72751726f57,
        0x26997263e725e3725887252f724d57247c72423723cb723747231c722c57226f,
        0x72219721c37216e72119720c5720717201e71fca71f7871f2571ed371e8271e3,
        0x071ddf71d8f71d3f71cef71ca071c5071c0271bb371b6571b1871aca71a7e71a,
        0x31719e5719997194d71902718b77186c71822717d87178e71745716fc716b371,
        0x66b71622715db715937154c71505714be7147871432713ec713a7713627131d7,
        0x12d871294712507120c711c87118571142710ff710bd7107b7103970ff770fb6,
        0x70f7470f3470ef370eb370e7270e3270df370db370d7470d3570cf770cb870c7,
        0xa70c3c70bfe70bc170b8370b4670b0970acd70a9070a5470a18709dd709a1709,
        0x667092b708f0708b57087b7084170807707cd707937075a70721706e8706af70,
        0x6777063e70606705ce705967055f70527704f0704b9704827044c70415703df7,
        0x03a9703737033d70308702d37029e7026970234701ff701cb70197701627012f,
        0x700fb700c770094700617002e6fffb6ffc86ff966ff636ff316feff6fecd6fe9,
        0xc6fe6a6fe396fe076fdd66fda56fd756fd446fd146fce36fcb36fc836fc546fc,
        0x246fbf46fbc56fb966fb676fb386fb096fadb6faac6fa7e6fa506fa226f9f46f,
        0x9c66f9996f96b6f93e6f9116f8e46f8b76f88a6f85d6f8316f8056f7d86f7ac6,
        0xf7806f7556f7296f6fd6f6d26f6a76f67c6f6516f6266f5fb6f5d06f5a66f57c,
        0x6f5516f5276f4fd6f4d46f4aa6f4806f4576f42d6f4046f3db6f3b26f3896f36,
        0x16f3386f30f6f2e76f2bf6f2976f26f6f2476f21f6f1f76f1d06f1a86f1816f1,
        0x5a6f1336f10c6f0e56f0be6f0986f0716f04b6f0246effe6efd86efb26ef8c6e,
        0xf666ef416ef1b6eef66eed16eeab6ee866ee616ee3c6ee186edf36edce6edaa6,
        0xed856ed616ed3d6ed196ecf56ecd16ecad6ec8a6ec666ec436ec1f6ebfc6ebd9,
        0x6ebb66eb936eb706eb4d6eb2b6eb086eae66eac36eaa16ea7f6ea5d6ea3b6ea1,
        0x96e9f76e9d56e9b46e9926e9716e94f6e92e6e90d6e8ec6e8cb6e8aa6e8896e8,
        0x696e8486e8286e8076e7e76e7c76e7a66e7866e7666e7466e7276e7076e6e76e,
        0x6c86e6a86e6896e66a6e64b6e62b6e60c6e5ee6e5cf6e5b06e5916e5736e5546,
        0xe5366e5176e4f96e4db6e4bd6e49f6e4816e4636e4456e4286e40a6e3ec6e3cf,
        0x6e3b26e3946e3776e35a6e33d6e3206e3036e2e66e2ca6e2ad6e2906e2746e25,
        0x86e23b6e21f6e2036e1e76e1cb6e1af6e1936e1776e15b6e1406e1246e1096e0,
        0xed6e0d26e0b76e09b6e0806e0656e04a6e02f6e0156dffa6dfdf6dfc56dfaa6d,
        0xf906df756df5b6df416df266df0c6def26ded86debf6dea56de8b6de716de586,
        0xde3e6de256de0b6ddf26ddd96ddc06dda66dd8d6dd746dd5c6dd436dd2a6dd11,
        0x6dcf96dce06dcc86dcaf6dc976dc7f6dc666dc4e6dc366dc1e6dc066dbee6dbd,
        0x66dbbf6dba76db8f6db786db606db496db326db1a6db036daec6dad56dabe6da,
        0xa76da906da796da626da4b6da356da1e6da086d9f16d9db6d9c56d9ae6d9986d,
        0x9826d96c6d9566d9406d92a6d9146d8fe6d8e96d8d36d8be6d8a86d8936d87d6,
        0xd8686d8536d83d6d8286d8136d7fe6d7e96d7d46d7bf6d7ab6d7966d7816d76d,
        0x6d7586d7446d72f6d71b6d7066d6f26d6de6d6ca6d6b66d6a26d68e6d67a6d66,
        0x66d6526d63f6d62b6d6176d6046d5f06d5dd6d5ca6d5b66d5a36d5906d57d6d5,
        0x6a6d5576d5446d5316d51e6d50b6d4f86d4e66d4d36d4c16d4ae6d49c6d4896d,
        0x4776d4656d4526d4406d42e6d41c6d40a6d3f86d3e66d3d56d3c36d3b16d39f6,
        0xd38e6d37c6d36b6d3596d3486d3376d3256d3146d3036d2f26d2e16d2d06d2bf,
        0x6d2ae6d29d6d28c6d27c6d26b6d25a6d24a6d2396d2296d2186d2086d1f86d1e,
        0x86d1d76d1c76d1b76d1a76d1976d1876d1776d1686d1586d1486d1386d1296d1,
        0x196d10a6d0fa6d0eb6d0dc6d0cc6d0bd6d0ae6d09f6d0906d0816d0726d0636d,
        0x0546d0456d0376d0286d0196d00b6cffc6cfee6cfdf6cfd16cfc36cfb46cfa66,
        0xcf986cf8a6cf7c6cf6e6cf606cf526cf446cf366cf286cf1b6cf0d6ceff6cef2,
        0x6cee46ced76ceca6cebc6ceaf6cea26ce946ce876ce7a6ce6d6ce606ce536ce4,
        0x66ce3a6ce2d6ce206ce136ce076cdfa6cdee6cde16cdd56cdc86cdbc6cdb06cd,
        0xa46cd976cd8b6cd7f6cd736cd676cd5b6cd4f6cd446cd386cd2c6cd216cd156c,
        0xd096ccfe6ccf26cce76ccdc6ccd06ccc56ccba6ccaf6cca46cc996cc8e6cc836,
        0xcc786cc6d6cc626cc576cc4d6cc426cc376cc2d6cc226cc186cc0e6cc036cbf9,
        0x6cbef6cbe46cbda6cbd06cbc66cbbc6cbb26cba86cb9f6cb956cb8b6cb816cb7,
        0x86cb6e6cb656cb5b6cb526cb486cb3f6cb366cb2c6cb236cb1a6cb116cb086ca,
        0xff6caf66caed6cae46cadc6cad36caca6cac26cab96cab06caa86caa06ca976c,
        0xa8f6ca876ca7e6ca766ca6e6ca666ca5e6ca566ca4e6ca466ca3e6ca376ca2f6,
        0xca276ca206ca186ca116ca096ca026c9fa6c9f36c9ec6c9e56c9dd6c9d66c9cf,
        0x6c9c86c9c16c9ba6c9b46c9ad6c9a66c99f6c9996c9926c98c6c9856c97f6c97,
        0x86c9726c96c6c9656c95f6c9596c9536c94d6c9476c9416c93b6c9356c9306c9,
        0x2a6c9246c91f6c9196c9146c90e6c9096c9046c8fe6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cc6c8c86c8c36c8be6c8ba6c8b56c8b16c8ac6,
        0xc8a86c8a46c8a06c89b6c8976c8936c88f6c88b6c8876c8836c8806c87c6c878,
        0x6c8756c8716c86d6c86a6c8676c8636c8606c85d6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 196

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
        checkHeight grid (reachTick 146 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 196 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 196 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 196 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 196 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 196 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 196 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P196
