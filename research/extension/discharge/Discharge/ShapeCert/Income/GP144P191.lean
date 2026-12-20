import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfc77bef77bdb77bbe77b9977b6c77b3877afc77ab877a6d77a1b779c,
        0x277963778fd7789177820777a87772c776aa77623775987750977476773df773,
        0x44772a67720577162770bb7701276f6776eba76e0c76d5c76ca976bf676b4276,
        0xa8d769d77692176869767b1766fa7664176589764d0764187635f762a7761ef7,
        0x61377608075fc975f1275e5d75da775cf375c3f75b8b75ad975a2775976758c6,
        0x7581675768756ba7560e75562754b77540d75363752bb752147516e750c87502,
        0x474f8174ede74e3d74d9c74cfd74c5e74bc174b2474a89749ee74954748bb748,
        0x247478d746f774662745ce7453b744a97441774387742f874269741db7414f74,
        0x0c37403873fae73f2573e9c73e1573d8e73d0873c8373bff73b7b73af973a777,
        0x39f673976738f673877737fa7377c7370073684736097358f735167349d73425,
        0x733ad73337732c17324c731d773163730f07307d7300b72f9a72f2972eb972e4,
        0xa72ddb72d6d72cff72c9372c2672bba72b4f72ae572a7b72a11729a972940728,
        0xd9728717280b727a57273f726da7267672612725af7254c724e9724877242672,
        0x3c57236572305722a572246721e87218a7212d720cf720737201771fbb71f607,
        0x1f0571eab71e5171df771d9e71d4671cee71c9671c3e71be771b9171b3b71ae5,
        0x71a9071a3b719e6719927193e718eb7189871845717f3717a171750716ff716a,
        0xe7165d7160d715be7156e7151f714d17148271434713e7713997134c71300712,
        0xb3712677121c711d0711857113b710f0710a67105d7101370fca70f8170f3870,
        0xef070ea870e6170e1970dd270d8b70d4570cff70cb970c7370c2e70be970ba47,
        0x0b5f70b1b70ad770a9370a5070a0d709ca709877094570902708c07087f7083d,
        0x707fc707bb7077b7073a706fa706ba7067a7063b705fc705bd7057e705407050,
        0x1704c370485704487040b703cd703907035470317702db7029f7026370228701,
        0xec701b1701767013b70101700c67008c70052700196ffdf6ffa66ff6d6ff346f,
        0xefb6fec36fe8a6fe526fe1a6fde36fdab6fd746fd3c6fd066fccf6fc986fc626,
        0xfc2b6fbf56fbc06fb8a6fb546fb1f6faea6fab56fa806fa4c6fa176f9e36f9af,
        0x6f97b6f9476f9146f8e06f8ad6f87a6f8476f8146f7e26f7af6f77d6f74b6f71,
        0x96f6e76f6b66f6846f6536f6226f5f16f5c06f58f6f55f6f52f6f4fe6f4ce6f4,
        0x9e6f46f6f43f6f4106f3e06f3b16f3826f3536f3256f2f66f2c86f29a6f26b6f,
        0x23d6f2106f1e26f1b46f1876f15a6f12d6f1006f0d36f0a66f0796f04d6f0216,
        0xeff46efc86ef9c6ef716ef456ef1a6eeee6eec36ee986ee6d6ee426ee176eded,
        0x6edc26ed986ed6d6ed436ed196ecf06ecc66ec9c6ec736ec496ec206ebf76ebc,
        0xe6eba56eb7c6eb546eb2b6eb036eadb6eab26ea8a6ea626ea3b6ea136e9eb6e9,
        0xc46e99c6e9756e94e6e9276e9006e8d96e8b36e88c6e8666e83f6e8196e7f36e,
        0x7cd6e7a76e7816e75b6e7366e7106e6eb6e6c66e6a16e67c6e6576e6326e60d6,
        0xe5e86e5c46e59f6e57b6e5576e5336e50f6e4eb6e4c76e4a36e4806e45c6e439,
        0x6e4156e3f26e3cf6e3ac6e3896e3666e3436e3216e2fe6e2dc6e2b96e2976e27,
        0x56e2536e2316e20f6e1ed6e1cb6e1aa6e1886e1676e1466e1246e1036e0e26e0,
        0xc16e0a06e0806e05f6e03e6e01e6dffd6dfdd6dfbd6df9d6df7d6df5d6df3d6d,
        0xf1d6defd6dede6debe6de9f6de7f6de606de416de226de036dde46ddc56dda66,
        0xdd876dd696dd4a6dd2c6dd0e6dcef6dcd16dcb36dc956dc776dc596dc3b6dc1e,
        0x6dc006dbe26dbc56dba86db8a6db6d6db506db336db166daf96dadc6dac06daa,
        0x36da866da6a6da4d6da316da156d9f86d9dc6d9c06d9a46d9886d96d6d9516d9,
        0x356d91a6d8fe6d8e36d8c76d8ac6d8916d8766d85b6d8406d8256d80a6d7ef6d,
        0x7d46d7ba6d79f6d7856d76a6d7506d7366d71b6d7016d6e76d6cd6d6b36d69a6,
        0xd6806d6666d64c6d6336d6196d6006d5e76d5cd6d5b46d59b6d5826d5696d550,
        0x6d5376d51e6d5066d4ed6d4d46d4bc6d4a36d48b6d4736d45a6d4426d42a6d41,
        0x26d3fa6d3e26d3ca6d3b26d39b6d3836d36c6d3546d33d6d3256d30e6d2f76d2,
        0xdf6d2c86d2b16d29a6d2836d26c6d2566d23f6d2286d2116d1fb6d1e46d1ce6d,
        0x1b86d1a16d18b6d1756d15f6d1496d1336d11d6d1076d0f16d0db6d0c66d0b06,
        0xd09b6d0856d0706d05a6d0456d0306d01b6d0066cff06cfdb6cfc76cfb26cf9d,
        0x6cf886cf736cf5f6cf4a6cf366cf216cf0d6cef86cee46ced06cebc6cea86ce9,
        0x46ce806ce6c6ce586ce446ce306ce1d6ce096cdf66cde26cdcf6cdbb6cda86cd,
        0x956cd816cd6e6cd5b6cd486cd356cd226cd0f6ccfc6ccea6ccd76ccc46ccb26c,
        0xc9f6cc8d6cc7a6cc686cc566cc436cc316cc1f6cc0d6cbfb6cbe96cbd76cbc56,
        0xcbb46cba26cb906cb7e6cb6d6cb5b6cb4a6cb396cb276cb166cb056caf36cae2,
        0x6cad16cac06caaf6ca9e6ca8e6ca7d6ca6c6ca5b6ca4b6ca3a6ca2a6ca196ca0,
        0x96c9f86c9e86c9d86c9c86c9b76c9a76c9976c9876c9776c9686c9586c9486c9,
        0x386c9296c9196c9096c8fa6c8ea6c8db6c8cc6c8bc6c8ad6c89e6c88f6c8806c,
        0x8716c8626c8536c8446c8356c8276c8186c8096c7fb6c7ec6c7de6c7cf6c7c16,
        0xc7b26c7a46c7966c7886c77a6c76b6c75d6c74f6c7426c7346c7266c7186c70a,
        0x6c6fd6c6ef6c6e26c6d46c6c76c6b96c6ac6c69f6c6916c6846c6776c66a6c65,
        0xd6c6506c6436c6366c6296c61d6c6106c6036c5f76c5ea6c5dd6c5d16c5c56c5,
        0xb86c5ac6c5a06c5936c5876c57b6c56f6c5636c5576c54b6c53f6c5346c5286c,
        0x51c6c5116c5056c4f96c4ee6c4e26c4d76c4cc6c4c06c4b56c4aa6c49f6c4946,
        0xc4896c47e6c4736c4686c45d6c4526c4486c43d6c4326c4286c41d6c4136c408,
        0x6c3fe6c3f46c3e96c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x66c37c6c3726c3696c35f6c3556c34c6c3436c3396c3306c3276c31e6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2df6c2d66c2cd6c2c46c2bc6c2b36c2ab6c2a26c,
        0x29a6c2916c2896c2816c2786c2706c2686c2606c2586c2506c2486c2406c2386,
        0xc2316c2296c2216c21a6c2126c20b6c2036c1fc6c1f46c1ed6c1e66c1df6c1d8,
        0x6c1d06c1c96c1c26c1bb6c1b56c1ae6c1a76c1a06c19a6c1936c18c6c1866c17,
        0xf6c1796c1736c16c6c1666c1606c15a6c1536c14d6c1476c1416c13c6c1366c1,
        0x306c12a6c1246c11f6c1196c1146c10e6c1096c1036c0fe6c0f96c0f46c0ef6c,
        0x0e96c0e46c0df6c0da6c0d66c0d16c0cc6c0c76c0c36c0be6c0b96c0b56c0b06,
        0xc0ac6c0a86c0a36c09f6c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07b,
        0x6c0786c0746c0706c06d6c0696c0666c0636c05f6c05c6c0596c0566c0526c04,
        0xf6c04c6c04a6c0476c0446c0416c03e6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfe77bf677be577bcc77bab77b8377b5277b1a77ada77a9377a44779ef7799,
        0x377930778c777858777e47776a776eb77666775de77551774bf7742a77391772,
        0xf577255771b37710e7706676fbc76f1076e6376db376d0276c5076b9c76ae776,
        0xa327697b768c47680d767557669d765e47652c76473763bb763027624a761927,
        0x60db7602475f6d75eb775e0275d4d75c9875be575b3275a80759ce7591e7586e,
        0x757bf7571175663755b77550c75461753b87530f75267751c17511b7507674fd,
        0x274f2f74e8d74dec74d4c74cad74c0f74b7274ad674a3b749a1749077486f747,
        0xd874742746ac7461874584744f174460743cf7433f742b074222741957410974,
        0x07d73ff373f6973ee073e5873dd173d4b73cc573c4173bbd73b3a73ab773a367,
        0x39b573936738b773838737bb7373e736c273647735cc73552734d973461733e9,
        0x73372732fc73286732117319d73129730b67304472fd272f6172ef172e8172e1,
        0x272da472d3672cc972c5c72bf072b8572b1a72ab072a46729dd729747290c728,
        0xa57283e727d8727727270d726a872644725e07257d7251a724b872457723f572,
        0x39572335722d57227672217721b97215b720fe720a17204571fe971f8d71f327,
        0x1ed871e7e71e2471dcb71d7271d1a71cc271c6a71c1371bbc71b6671b1071aba,
        0x71a6571a10719bc7196871915718c17186f7181c717ca7177871727716d67168,
        0x571635715e57159671547714f8714a97145b7140d713c07137371326712d9712,
        0x8d71242711f6711ab7116071115710cb710817103870fee70fa570f5d70f1470,
        0xecc70e8470e3d70df670daf70d6870d2270cdc70c9670c5070c0b70bc670b827,
        0x0b3d70af970ab570a7170a2e709eb709a87096670923708e1708a07085e7081d,
        0x707dc7079b7075a7071a706da7069a7065b7061b705dc7059d7055f70520704e,
        0x2704a47046770429703ec703af7037270335702f9702bd70281702457020a701,
        0xcf70194701597011e700e4700a97006f700366fffc6ffc26ff896ff506ff176f,
        0xedf6fea66fe6e6fe366fdfe6fdc76fd8f6fd586fd216fcea6fcb36fc7d6fc476,
        0xfc106fbda6fba56fb6f6fb3a6fb046facf6fa9b6fa666fa316f9fd6f9c96f995,
        0x6f9616f92d6f8fa6f8c76f8936f8606f82e6f7fb6f7c86f7966f7646f7326f70,
        0x06f6ce6f69d6f66c6f63a6f6096f5d86f5a86f5776f5476f5166f4e66f4b66f4,
        0x876f4576f4276f3f86f3c96f39a6f36b6f33c6f30d6f2df6f2b16f2826f2546f,
        0x2266f1f96f1cb6f19e6f1706f1436f1166f0e96f0bc6f0906f0636f0376f00a6,
        0xefde6efb26ef876ef5b6ef2f6ef046eed96eead6ee826ee576ee2d6ee026edd7,
        0x6edad6ed836ed586ed2e6ed046ecdb6ecb16ec876ec5e6ec356ec0c6ebe26ebb,
        0xa6eb916eb686eb3f6eb176eaef6eac66ea9e6ea766ea4e6ea276e9ff6e9d86e9,
        0xb06e9896e9626e93b6e9146e8ed6e8c66e89f6e8796e8526e82c6e8066e7e06e,
        0x7ba6e7946e76e6e7496e7236e6fe6e6d86e6b36e68e6e6696e6446e61f6e5fb6,
        0xe5d66e5b26e58d6e5696e5456e5216e4fd6e4d96e4b56e4916e46e6e44a6e427,
        0x6e4046e3e06e3bd6e39a6e3776e3556e3326e30f6e2ed6e2ca6e2a86e2866e26,
        0x46e2426e2206e1fe6e1dc6e1bb6e1996e1786e1566e1356e1146e0f36e0d26e0,
        0xb16e0906e06f6e04f6e02e6e00e6dfed6dfcd6dfad6df8d6df6d6df4d6df2d6d,
        0xf0d6deed6dece6deae6de8f6de706de506de316de126ddf36ddd46ddb66dd976,
        0xdd786dd5a6dd3b6dd1d6dcfe6dce06dcc26dca46dc866dc686dc4a6dc2c6dc0f,
        0x6dbf16dbd46dbb66db996db7c6db5f6db416db246db086daeb6dace6dab16da9,
        0x56da786da5c6da3f6da236da076d9ea6d9ce6d9b26d9966d97b6d95f6d9436d9,
        0x276d90c6d8f06d8d56d8ba6d89e6d8836d8686d84d6d8326d8176d7fc6d7e26d,
        0x7c76d7ac6d7926d7776d75d6d7436d7296d70e6d6f46d6da6d6c06d6a66d68d6,
        0xd6736d6596d6406d6266d60d6d5f36d5da6d5c16d5a86d58e6d5756d55c6d544,
        0x6d52b6d5126d4f96d4e16d4c86d4b06d4976d47f6d4676d44e6d4366d41e6d40,
        0x66d3ee6d3d66d3be6d3a76d38f6d3776d3606d3486d3316d3196d3026d2eb6d2,
        0xd46d2bd6d2a66d28f6d2786d2616d24a6d2336d21d6d2066d1f06d1d96d1c36d,
        0x1ad6d1966d1806d16a6d1546d13e6d1286d1126d0fc6d0e66d0d16d0bb6d0a56,
        0xd0906d07a6d0656d0506d03a6d0256d0106cffb6cfe66cfd16cfbc6cfa76cf92,
        0x6cf7e6cf696cf546cf406cf2b6cf176cf036ceee6ceda6cec66ceb26ce9e6ce8,
        0xa6ce766ce626ce4e6ce3a6ce276ce136cdff6cdec6cdd86cdc56cdb26cd9e6cd,
        0x8b6cd786cd656cd526cd3f6cd2c6cd196cd066ccf36cce06ccce6ccbb6cca96c,
        0xc966cc846cc716cc5f6cc4d6cc3a6cc286cc166cc046cbf26cbe06cbce6cbbc6,
        0xcbab6cb996cb876cb766cb646cb536cb416cb306cb1f6cb0d6cafc6caeb6cada,
        0x6cac96cab86caa76ca966ca856ca746ca646ca536ca426ca326ca216ca116ca0,
        0x16c9f06c9e06c9d06c9c06c9af6c99f6c98f6c97f6c96f6c9606c9506c9406c9,
        0x306c9216c9116c9026c8f26c8e36c8d36c8c46c8b56c8a66c8966c8876c8786c,
        0x8696c85a6c84b6c83d6c82e6c81f6c8106c8026c7f36c7e56c7d66c7c86c7ba6,
        0xc7ab6c79d6c78f6c7816c7736c7646c7566c7496c73b6c72d6c71f6c7116c704,
        0x6c6f66c6e86c6db6c6cd6c6c06c6b36c6a56c6986c68b6c67e6c6716c6636c65,
        0x66c64a6c63d6c6306c6236c6166c60a6c5fd6c5f06c5e46c5d76c5cb6c5be6c5,
        0xb26c5a66c59a6c58d6c5816c5756c5696c55d6c5516c5456c53a6c52e6c5226c,
        0x5166c50b6c4ff6c4f46c4e86c4dd6c4d16c4c66c4bb6c4b06c4a46c4996c48e6,
        0xc4836c4786c46d6c4636c4586c44d6c4426c4386c42d6c4236c4186c40e6c403,
        0x6c3f96c3ef6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38a6c38,
        0x16c3776c36d6c3646c35a6c3516c3476c33e6c3356c32b6c3226c3196c3106c3,
        0x076c2fe6c2f56c2ec6c2e36c2da6c2d16c2c96c2c06c2b76c2af6c2a66c29e6c,
        0x2956c28d6c2856c27d6c2746c26c6c2646c25c6c2546c24c6c2446c23c6c2356,
        0xc22d6c2256c21e6c2166c20e6c2076c1ff6c1f86c1f16c1e96c1e26c1db6c1d4,
        0x6c1cd6c1c66c1bf6c1b86c1b16c1aa6c1a46c19d6c1966c1906c1896c1836c17,
        0xc6c1766c16f6c1696c1636c15d6c1576c1506c14a6c1446c13f6c1396c1336c1,
        0x2d6c1276c1226c11c6c1176c1116c10c6c1066c1016c0fc6c0f66c0f16c0ec6c,
        0x0e76c0e26c0dd6c0d86c0d36c0ce6c0ca6c0c56c0c06c0bc6c0b76c0b36c0ae6,
        0xc0aa6c0a56c0a16c09d6c0996c0956c0916c08d6c0896c0856c0816c07d6c079,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c0406c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c02a6c0276c0256c0236c0216c01f6c01d6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 191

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
        checkHeight grid (reachTick 144 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 191 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 191 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 191 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 191 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 191 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 191 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P191
