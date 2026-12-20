import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff878fe278fbc78f8778f4478ef378e9478e2878db078d2b78c9b78c0,
        0x178b5c78aad789f5789367886f787a2786ce785f478516784337834c78261781,
        0x737808377f9077e9c77da677caf77bb777abf779c6778cd777d4776dc775e477,
        0x4ec773f6773007720c771187702776f3676e4676d5876c6c76b8176a98769b07,
        0x68ca767e6767037662376544764667638b762b1761d9761037602f75f5c75e8c,
        0x75dbd75cef75c2475b5a75a92759cc759077584475783756c375605755487548,
        0xd753d47531c75266751b1750fe7504d74f9c74eee74e4074d9474cea74c4174b,
        0x9974af374a4e749aa7490774866747c6747287468a745ee74553744b97442174,
        0x389742f37425d741c974136740a47401473f8473ef573e6773ddb73d4f73cc47,
        0x3c3b73bb273b2a73aa373a1d7399873914738917380f7378e7370d7368d7360f,
        0x7359173513734977341c733a173327732ae73235731be73147730d17305b72fe,
        0x772f7372f0072e8d72e1b72daa72d3a72cca72c5b72bec72b7f72b1172aa572a,
        0x39729ce72963728f97289072827727bf72757726f07268972623725be7255972,
        0x4f5724917242e723cc7236972308722a772246721e67218772128720c97206b7,
        0x200e71fb171f5471ef871e9c71e4171de671d8c71d3271cd971c8071c2871bcf,
        0x71b7871b2171aca71a7471a1e719c8719737191e718ca7187671823717d07177,
        0xd7172b716d97168771636715e57159571544714f5714a57145671408713b9713,
        0x6b7131e712d17128471237711eb7119f7115371108710bd710737102870fde70,
        0xf9570f4b70f0270eba70e7170e2970de170d9a70d5370d0c70cc570c7f70c397,
        0x0bf370bae70b6870b2470adf70a9b70a5670a13709cf7098c7094970906708c4,
        0x7088270840707fe707bc7077b7073a706fa706b97067970639705fa705ba7057,
        0xb7053c704fd704bf704807044270405703c77038a7034d70310702d370297702,
        0x5b7021f701e3701a77016c70131700f6700bb70081700477000d6ffd36ff996f,
        0xf606ff276feee6feb56fe7c6fe446fe0b6fdd36fd9c6fd646fd2d6fcf56fcbe6,
        0xfc876fc516fc1a6fbe46fbae6fb786fb426fb0d6fad76faa26fa6d6fa386fa04,
        0x6f9cf6f99b6f9676f9336f8ff6f8cb6f8986f8656f8316f7ff6f7cc6f7996f76,
        0x76f7346f7026f6d06f69f6f66d6f63c6f60a6f5d96f5a86f5776f5476f5166f4,
        0xe66f4b66f4866f4566f4266f3f76f3c76f3986f3696f33a6f30b6f2dc6f2ae6f,
        0x27f6f2516f2236f1f56f1c76f1996f16c6f13f6f1116f0e46f0b76f08a6f05e6,
        0xf0316f0056efd86efac6ef806ef546ef296eefd6eed26eea66ee7b6ee506ee25,
        0x6edfa6edd06eda56ed7b6ed506ed266ecfc6ecd26eca86ec7f6ec556ec2c6ec0,
        0x26ebd96ebb06eb876eb5e6eb356eb0d6eae46eabc6ea946ea6c6ea446ea1c6e9,
        0xf46e9cc6e9a56e97e6e9566e92f6e9086e8e16e8ba6e8936e86d6e8466e8206e,
        0x7fa6e7d36e7ad6e7876e7626e73c6e7166e6f16e6cb6e6a66e6816e65c6e6376,
        0xe6126e5ed6e5c86e5a46e57f6e55b6e5376e5136e4ef6e4cb6e4a76e4836e45f,
        0x6e43c6e4186e3f56e3d26e3af6e38c6e3696e3466e3236e3006e2de6e2bb6e29,
        0x96e2776e2546e2326e2106e1ee6e1cd6e1ab6e1896e1686e1466e1256e1046e0,
        0xe36e0c26e0a16e0806e05f6e03e6e01e6dffd6dfdd6dfbc6df9c6df7c6df5c6d,
        0xf3c6df1c6defc6dedd6debd6de9d6de7e6de5f6de3f6de206de016dde26ddc36,
        0xdda46dd866dd676dd486dd2a6dd0b6dced6dccf6dcb16dc926dc746dc566dc39,
        0x6dc1b6dbfd6dbe06dbc26dba56db876db6a6db4d6db306db136daf66dad96dab,
        0xc6da9f6da836da666da496da2d6da116d9f46d9d86d9bc6d9a06d9846d9686d9,
        0x4c6d9316d9156d8fa6d8de6d8c36d8a76d88c6d8716d8566d83b6d8206d8056d,
        0x7ea6d7cf6d7b46d79a6d77f6d7656d74a6d7306d7166d6fc6d6e26d6c86d6ae6,
        0xd6946d67a6d6606d6476d62d6d6136d5fa6d5e16d5c76d5ae6d5956d57c6d563,
        0x6d54a6d5316d5186d4ff6d4e66d4ce6d4b56d49d6d4846d46c6d4546d43b6d42,
        0x36d40b6d3f36d3db6d3c36d3ac6d3946d37c6d3656d34d6d3356d31e6d3076d2,
        0xef6d2d86d2c16d2aa6d2936d27c6d2656d24e6d2376d2216d20a6d1f36d1dd6d,
        0x1c76d1b06d19a6d1846d16d6d1576d1416d12b6d1156d0ff6d0e96d0d46d0be6,
        0xd0a86d0936d07d6d0686d0526d03d6d0286d0136cffe6cfe86cfd36cfbe6cfaa,
        0x6cf956cf806cf6b6cf576cf426cf2e6cf196cf056cef06cedc6cec86ceb46ce9,
        0xf6ce8b6ce776ce636ce506ce3c6ce286ce146ce016cded6cdda6cdc66cdb36cd,
        0x9f6cd8c6cd796cd666cd536cd406cd2d6cd1a6cd076ccf46cce16ccce6ccbc6c,
        0xca96cc976cc846cc726cc5f6cc4d6cc3b6cc296cc166cc046cbf26cbe06cbce6,
        0xcbbd6cbab6cb996cb876cb766cb646cb536cb416cb306cb1e6cb0d6cafc6caeb,
        0x6cada6cac96cab86caa76ca966ca856ca746ca636ca536ca426ca316ca216ca1,
        0x06ca006c9f06c9df6c9cf6c9bf6c9af6c99f6c98f6c97f6c96f6c95f6c94f6c9,
        0x3f6c92f6c9206c9106c9016c8f16c8e26c8d26c8c36c8b46c8a46c8956c8866c,
        0x8776c8686c8596c84a6c83b6c82d6c81e6c80f6c8006c7f26c7e36c7d56c7c66,
        0xc7b86c7aa6c79b6c78d6c77f6c7716c7636c7556c7476c7396c72b6c71d6c710,
        0x6c7026c6f46c6e76c6d96c6cc6c6be6c6b16c6a36c6966c6896c67c6c66f6c66,
        0x26c6556c6486c63b6c62e6c6216c6146c6086c5fb6c5ee6c5e26c5d56c5c96c5,
        0xbc6c5b06c5a46c5976c58b6c57f6c5736c5676c55b6c54f6c5436c5376c52c6c,
        0x5206c5146c5096c4fd6c4f16c4e66c4db6c4cf6c4c46c4b96c4ad6c4a26c4976,
        0xc48c6c4816c4766c46b6c4606c4556c44b6c4406c4356c42b6c4206c4166c40b,
        0x6c4016c3f66c3ec6c3e26c3d86c3ce6c3c36c3b96c3af6c3a66c39c6c3926c38,
        0x86c37e6c3756c36b6c3616c3586c34e6c3456c33c6c3326c3296c3206c3176c3,
        0x0d6c3046c2fb6c2f26c2e96c2e16c2d86c2cf6c2c66c2be6c2b56c2ac6c2a46c,
        0x29b6c2936c28b6c2826c27a6c2726c26a6c2626c25a6c2526c24a6c2426c23a6,
        0xc2326c22a6c2236c21b6c2146c20c6c2056c1fd6c1f66c1ee6c1e76c1e06c1d9,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1af6c1a86c1a16c19b6c1946c18d6c1876c18,
        0x06c17a6c1746c16d6c1676c1616c15a6c1546c14e6c1486c1426c13c6c1376c1,
        0x316c12b6c1256c1206c11a6c1146c10f6c10a6c1046c0ff6c0fa6c0f46c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cc6c0c86c0c36c0be6c0ba6c0b56c0b16,
        0xc0ac6c0a86c0a46c09f6c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c05f6c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffc78fed78fcf78fa178f6578f1b78ec378e5e78dec78d6d78ce378c4d78ba,
        0xe78b0478a5178995788d278808787377866078584784a3783bf782d5781e9780,
        0xfa7800977f1577e2077d2977c3277b3a77a417794977850777577765f7756777,
        0x4707737a77285771917709f76fad76ebd76dce76ce176bf676b0c76a237693c7,
        0x68577677476692765b2764d4763f87631d762457616e7609975fc575ef375e24,
        0x75d5575c8975bbe75af575a2e75969758a5757e37572275663755a6754ea7543,
        0x075378752c17520b75157750a574ff474f4574e9774dea74d3f74c9574bed74b,
        0x4574aa0749fb74958748b67481674777746d97463c745a0745067446d743d474,
        0x33e742a87421374180740ed7405c73fcc73f3c73eae73e2173d9573d0973c7f7,
        0x3bf673b6e73ae673a60739db73956738d373850737ce7374d736cd7364e735cf,
        0x73552734d573459733de73364732ea73271731f9731827310c730967302172fa,
        0xd72f3972ec672e5472de272d7272d0272c9272c2372bb572b4872adb72a6f72a,
        0x03729987292e728c47285b727f27278b72723726bc72656725f17258b7252772,
        0x4c372460723fd7239a72339722d77227672216721b672157720f87209a7203c7,
        0x1fdf71f8271f2671eca71e6f71e1471db971d5f71d0671cac71c5471bfb71ba4,
        0x71b4c71af571a9f71a49719f37199e71949718f4718a07184c717f9717a67175,
        0x471701716b07165e7160d715bd7156c7151d714cd7147e7142f713e171392713,
        0x45712f7712aa7125d71211711c5711797112e710e3710987104d7100370fba70,
        0xf7070f2770ede70e9570e4d70e0570dbe70d7670d2f70ce870ca270c5c70c167,
        0x0bd070b8b70b4670b0170abd70a7870a35709f1709ad7096a70927708e5708a3,
        0x708607081f707dd7079c7075b7071a706d9706997065970619705da7059a7055,
        0xb7051d704de704a07046170424703e6703a87036b7032e702f2702b570279702,
        0x3d70201701c57018a7014e70113700d97009e700647002a6fff06ffb66ff7c6f,
        0xf436ff0a6fed16fe986fe606fe286fdef6fdb76fd806fd486fd116fcda6fca36,
        0xfc6c6fc356fbff6fbc96fb936fb5d6fb276faf26fabd6fa876fa536fa1e6f9e9,
        0x6f9b56f9816f94d6f9196f8e56f8b26f87e6f84b6f8186f7e56f7b26f7806f74,
        0xe6f71b6f6e96f6b86f6866f6546f6236f5f26f5c16f5906f55f6f52e6f4fe6f4,
        0xce6f49e6f46e6f43e6f40e6f3df6f3af6f3806f3516f3226f2f46f2c56f2966f,
        0x2686f23a6f20c6f1de6f1b06f1836f1556f1286f0fb6f0ce6f0a16f0746f0476,
        0xf01b6efef6efc26ef966ef6a6ef3f6ef136eee76eebc6ee916ee656ee3a6ee10,
        0x6ede56edba6ed906ed656ed3b6ed116ece76ecbd6ec936ec6a6ec406ec176ebe,
        0xe6ebc46eb9b6eb736eb4a6eb216eaf96ead06eaa86ea806ea586ea306ea086e9,
        0xe06e9b96e9916e96a6e9436e91c6e8f56e8ce6e8a76e8806e85a6e8336e80d6e,
        0x7e76e7c06e79a6e7756e74f6e7296e7036e6de6e6b96e6936e66e6e6496e6246,
        0xe5ff6e5db6e5b66e5926e56d6e5496e5256e5016e4dd6e4b96e4956e4716e44e,
        0x6e42a6e4076e3e36e3c06e39d6e37a6e3576e3346e3126e2ef6e2cc6e2aa6e28,
        0x86e2666e2436e2216e1ff6e1de6e1bc6e19a6e1796e1576e1366e1146e0f36e0,
        0xd26e0b16e0906e06f6e04f6e02e6e00d6dfed6dfcd6dfac6df8c6df6c6df4c6d,
        0xf2c6df0c6deec6decd6dead6de8e6de6e6de4f6de306de116ddf26ddd36ddb46,
        0xdd956dd766dd586dd396dd1a6dcfc6dcde6dcc06dca16dc836dc656dc486dc2a,
        0x6dc0c6dbee6dbd16dbb36db966db796db5b6db3e6db216db046dae76daca6daa,
        0xe6da916da746da586da3b6da1f6da036d9e66d9ca6d9ae6d9926d9766d95a6d9,
        0x3f6d9236d9076d8ec6d8d06d8b56d89a6d87e6d8636d8486d82d6d8126d7f76d,
        0x7dd6d7c26d7a76d78d6d7726d7586d73d6d7236d7096d6ef6d6d56d6bb6d6a16,
        0xd6876d66d6d6536d63a6d6206d6076d5ed6d5d46d5bb6d5a16d5886d56f6d556,
        0x6d53d6d5246d50c6d4f36d4da6d4c26d4a96d4916d4786d4606d4486d42f6d41,
        0x76d3ff6d3e76d3cf6d3b76d3a06d3886d3706d3596d3416d32a6d3126d2fb6d2,
        0xe46d2cd6d2b56d29e6d2876d2706d25a6d2436d22c6d2156d1ff6d1e86d1d26d,
        0x1bb6d1a56d18f6d1786d1626d14c6d1366d1206d10a6d0f46d0df6d0c96d0b36,
        0xd09e6d0886d0736d05d6d0486d0336d01d6d0086cff36cfde6cfc96cfb46cf9f,
        0x6cf8a6cf766cf616cf4c6cf386cf236cf0f6cefa6cee66ced26cebe6ceaa6ce9,
        0x56ce816ce6d6ce5a6ce466ce326ce1e6ce0b6cdf76cde36cdd06cdbc6cda96cd,
        0x966cd826cd6f6cd5c6cd496cd366cd236cd106ccfd6cceb6ccd86ccc56ccb26c,
        0xca06cc8d6cc7b6cc696cc566cc446cc326cc206cc0d6cbfb6cbe96cbd76cbc66,
        0xcbb46cba26cb906cb7f6cb6d6cb5b6cb4a6cb396cb276cb166cb056caf36cae2,
        0x6cad16cac06caaf6ca9e6ca8d6ca7c6ca6c6ca5b6ca4a6ca3a6ca296ca196ca0,
        0x86c9f86c9e76c9d76c9c76c9b76c9a76c9976c9876c9776c9676c9576c9476c9,
        0x376c9286c9186c9086c8f96c8e96c8da6c8cb6c8bb6c8ac6c89d6c88e6c87f6c,
        0x8706c8616c8526c8436c8346c8256c8166c8086c7f96c7eb6c7dc6c7ce6c7bf6,
        0xc7b16c7a36c7946c7866c7786c76a6c75c6c74e6c7406c7326c7246c7166c709,
        0x6c6fb6c6ed6c6e06c6d26c6c56c6b86c6aa6c69d6c6906c6826c6756c6686c65,
        0xb6c64e6c6416c6346c6276c61b6c60e6c6016c5f56c5e86c5db6c5cf6c5c36c5,
        0xb66c5aa6c59e6c5916c5856c5796c56d6c5616c5556c5496c53d6c5316c5266c,
        0x51a6c50e6c5036c4f76c4ec6c4e06c4d56c4ca6c4be6c4b36c4a86c49d6c4926,
        0xc4876c47c6c4716c4666c45b6c4506c4456c43b6c4306c4256c41b6c4106c406,
        0x6c3fc6c3f16c3e76c3dd6c3d36c3c96c3be6c3b46c3aa6c3a16c3976c38d6c38,
        0x36c3796c3706c3666c35d6c3536c34a6c3406c3376c32e6c3246c31b6c3126c3,
        0x096c3006c2f76c2ee6c2e56c2dc6c2d36c2cb6c2c26c2b96c2b16c2a86c2a06c,
        0x2976c28f6c2876c27e6c2766c26e6c2666c25e6c2566c24e6c2466c23e6c2366,
        0xc22e6c2276c21f6c2176c2106c2086c2016c1f96c1f26c1eb6c1e46c1dc6c1d5,
        0x6c1ce6c1c76c1c06c1b96c1b26c1ab6c1a56c19e6c1976c1916c18a6c1846c17,
        0xd6c1776c1706c16a6c1646c15e6c1576c1516c14b6c1456c13f6c1396c1346c1,
        0x2e6c1286c1226c11d6c1176c1126c10c6c1076c1026c0fc6c0f76c0f26c0ed6c,
        0x0e86c0e26c0dd6c0d96c0d46c0cf6c0ca6c0c56c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09d6c0996c0956c0916c08d6c0896c0856c0816c07d6c07a,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05b6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03b6c0386c0356c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 196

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
        checkHeight grid (reachTick 144 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 196 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 196 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 196 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 196 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 196 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 196 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P196
