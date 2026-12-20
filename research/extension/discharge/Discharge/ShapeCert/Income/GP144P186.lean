import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fe767f7767eb767db767c7767ae767917676f767497671f766f1766b,
        0xe766887664e7660f765cd765887653f764f2764a27644f763f9763a076343762,
        0xe4762827621e761b77614e760e2760747600475f9375f1f75ea975e3275db975,
        0xd3f75cc375c4675bc875b4875ac875a46759c475940758bc75837757b27572c7,
        0x56a57561e755967550e75486753fd75374752eb75262751d97514f750c67503c,
        0x74fb374f2a74ea074e1774d8e74d0674c7d74bf574b6d74ae574a5d749d67494,
        0xf748c974843747bd74737746b27462e745aa74526744a3744207439d7431c742,
        0x9a742197419974119740997401a73f9c73f1e73ea173e2473da873d2c73cb173,
        0xc3673bbc73b4273ac973a50739d873961738ea73873737fd73788737137369f7,
        0x362b735b873545734d373462733f17338073310732a173232731c373155730e8,
        0x7307b7300f72fa372f3772ecc72e6272df872d8f72d2672cbd72c5672bee72b8,
        0x772b2172abb72a55729f07298c72928728c472861727fe7279c7273a726d9726,
        0x7872618725b872558724f97249b7243c723df7238172324722c87226c7221072,
        0x1b57215a720ff720a57204c71ff271f9a71f4171ee971e9171e3a71de371d8d7,
        0x1d3671ce171c8b71c3671be271b8d71b3971ae671a9371a40719ed7199b71949,
        0x718f8718a77185671805717b57176671716716c7716787162a715dc7158e7154,
        0x1714f3714a77145a7140e713c2713767132b712e0712957124b71201711b7711,
        0x6e71125710dc710937104b7100370fbb70f7370f2c70ee570e9f70e5870e1270,
        0xdcc70d8770d4270cfc70cb870c7370c2f70beb70ba770b6470b2170ade70a9b7,
        0x0a5970a16709d4709937095170910708cf7088e7084e7080e707cd7078e7074e,
        0x7070f706d0706917065270614705d6705987055a7051c704df704a2704657042,
        0x8703ec703b07037470338702fc702c1702867024b70210701d57019b70161701,
        0x27700ed700b37007a70041700086ffcf6ff976ff5e6ff266feee6feb66fe7f6f,
        0xe476fe106fdd96fda26fd6b6fd356fcfe6fcc86fc926fc5c6fc276fbf16fbbc6,
        0xfb876fb526fb1d6fae86fab46fa806fa4c6fa186f9e46f9b06f97d6f94a6f917,
        0x6f8e46f8b16f87f6f84c6f81a6f7e86f7b66f7846f7526f7216f6f06f6be6f68,
        0xd6f65c6f62c6f5fb6f5cb6f59b6f56a6f53b6f50b6f4db6f4ac6f47c6f44d6f4,
        0x1e6f3ef6f3c06f3926f3636f3356f3076f2d86f2ab6f27d6f24f6f2226f1f46f,
        0x1c76f19a6f16d6f1406f1136f0e76f0ba6f08e6f0626f0366f00a6efde6efb36,
        0xef876ef5c6ef306ef056eeda6eeaf6ee856ee5a6ee306ee056eddb6edb16ed87,
        0x6ed5d6ed336ed0a6ece06ecb76ec8d6ec646ec3b6ec126ebea6ebc16eb986eb7,
        0x06eb486eb1f6eaf76eacf6eaa76ea806ea586ea316ea096e9e26e9bb6e9946e9,
        0x6d6e9466e91f6e8f86e8d26e8ab6e8856e85f6e8396e8136e7ed6e7c76e7a26e,
        0x77c6e7576e7316e70c6e6e76e6c26e69d6e6786e6536e62f6e60a6e5e66e5c26,
        0xe59d6e5796e5556e5316e50d6e4ea6e4c66e4a36e47f6e45c6e4396e4166e3f3,
        0x6e3d06e3ad6e38a6e3676e3456e3226e3006e2de6e2bc6e29a6e2786e2566e23,
        0x46e2126e1f16e1cf6e1ae6e18c6e16b6e14a6e1296e1086e0e76e0c66e0a66e0,
        0x856e0646e0446e0246e0036dfe36dfc36dfa36df836df636df446df246df046d,
        0xee56dec56dea66de876de686de496de2a6de0b6ddec6ddcd6ddaf6dd906dd726,
        0xdd536dd356dd176dcf96dcdb6dcbd6dc9f6dc816dc636dc456dc286dc0a6dbed,
        0x6dbd06dbb26db956db786db5b6db3e6db216db046dae86dacb6daae6da926da7,
        0x66da596da3d6da216da056d9e96d9cd6d9b16d9956d9796d95e6d9426d9276d9,
        0x0b6d8f06d8d56d8b96d89e6d8836d8686d84d6d8326d8186d7fd6d7e26d7c86d,
        0x7ad6d7936d7796d75e6d7446d72a6d7106d6f66d6dc6d6c26d6a86d68f6d6756,
        0xd65b6d6426d6296d60f6d5f66d5dd6d5c46d5aa6d5916d5796d5606d5476d52e,
        0x6d5156d4fd6d4e46d4cc6d4b36d49b6d4836d46b6d4536d43a6d4226d40b6d3f,
        0x36d3db6d3c36d3ab6d3946d37c6d3656d34d6d3366d31f6d3086d2f06d2d96d2,
        0xc26d2ab6d2946d27e6d2676d2506d2396d2236d20c6d1f66d1e06d1c96d1b36d,
        0x19d6d1876d1716d15b6d1456d12f6d1196d1036d0ed6d0d86d0c26d0ad6d0976,
        0xd0826d06c6d0576d0426d02d6d0186d0036cfee6cfd96cfc46cfaf6cf9a6cf86,
        0x6cf716cf5d6cf486cf346cf1f6cf0b6cef76cee36cece6ceba6cea66ce926ce7,
        0xe6ce6b6ce576ce436ce2f6ce1c6ce086cdf56cde16cdce6cdbb6cda76cd946cd,
        0x816cd6e6cd5b6cd486cd356cd226cd0f6ccfd6ccea6ccd76ccc56ccb26cca06c,
        0xc8d6cc7b6cc696cc566cc446cc326cc206cc0e6cbfc6cbea6cbd86cbc66cbb56,
        0xcba36cb916cb806cb6e6cb5d6cb4b6cb3a6cb296cb186cb066caf56cae46cad3,
        0x6cac26cab16caa06ca906ca7f6ca6e6ca5e6ca4d6ca3c6ca2c6ca1c6ca0b6c9f,
        0xb6c9eb6c9da6c9ca6c9ba6c9aa6c99a6c98a6c97a6c96a6c95b6c94b6c93b6c9,
        0x2c6c91c6c90d6c8fd6c8ee6c8de6c8cf6c8c06c8b16c8a16c8926c8836c8746c,
        0x8656c8566c8486c8396c82a6c81b6c80d6c7fe6c7f06c7e16c7d36c7c56c7b66,
        0xc7a86c79a6c78c6c77e6c7706c7626c7546c7466c7386c72a6c71c6c70f6c701,
        0x6c6f36c6e66c6d86c6cb6c6be6c6b06c6a36c6966c6896c67c6c66f6c6626c65,
        0x56c6486c63b6c62e6c6216c6156c6086c5fb6c5ef6c5e26c5d66c5c96c5bd6c5,
        0xb16c5a46c5986c58c6c5806c5746c5686c55c6c5506c5446c5396c52d6c5216c,
        0x5166c50a6c4fe6c4f36c4e76c4dc6c4d16c4c66c4ba6c4af6c4a46c4996c48e6,
        0xc4836c4786c46d6c4626c4586c44d6c4426c4386c42d6c4226c4186c40e6c403,
        0x6c3f96c3ef6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38b6c38,
        0x16c3776c36e6c3646c35b6c3516c3486c33e6c3356c32c6c3236c31a6c3106c3,
        0x076c2fe6c2f56c2ed6c2e46c2db6c2d26c2c96c2c16c2b86c2b06c2a76c29f6c,
        0x2966c28e6c2866c27d6c2756c26d6c2656c25d6c2556c24d6c2456c23d6c2366,
        0xc22e6c2266c21f6c2176c2106c2086c2016c1f96c1f26c1eb6c1e36c1dc6c1d5,
        0x6c1ce6c1c76c1c06c1b96c1b26c1ac6c1a56c19e6c1986c1916c18a6c1846c17,
        0xd6c1776c1716c16a6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1296c1236c11d6c1186c1126c10d6c1086c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d56c0d06c0cb6c0c66c0c26c0bd6c0b86c0b46c0af6,
        0xc0ab6c0a76c0a26c09e6c09a6c0966c0926c08e6c08a6c0866c0826c07e6c07b,
        0x6c0776c0736c0706c06c6c0696c0656c0626c05f6c05b6c0586c0556c0526c04,
        0xf6c04c6c0496c0466c0446c0416c03e6c03b6c0396c0366c0346c0316c02f6c0,
        0x2d6c02b6c0286c0266c0246c0226c0206c01e6c01c6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767ff767fa767f1767e3767d1767bb7679f767807675c7673476708766d8766a,
        0x37666b7662e765ee765ab7656376518764ca7647976424763cc7637176314762,
        0xb376250761ea7618276118760ab7603c75fcb75f5975ee475e6e75df675d7c75,
        0xd0175c8575c0775b8875b0875a8775a0575982758fe7587a757f47576e756e87,
        0x5661755da75552754ca75441753b87532f752a67521d751947510a7508174ff7,
        0x74f6e74ee574e5c74dd374d4a74cc174c3974bb074b2974aa174a19749927490,
        0xc74885747ff7477a746f574670745ec74568744e474461743de7435c742db742,
        0x5a741d974159740d97405a73fdb73f5d73edf73e6273de673d6a73cee73c7373,
        0xbf973b7f73b0573a8c73a147399c73925738ae73838737c37374e736d9736657,
        0x35f27357f7350c7349a73429733b873348732d873269731fa7318c7311e730b1,
        0x7304572fd872f6d72f0272e9772e2d72dc372d5a72cf272c8972c2272bbb72b5,
        0x472aee72a8872a23729be7295a728f67289372830727cd7276b7270a726a9726,
        0x48725e87258872529724ca7246b7240d723b072353722f67229a7223e721e272,
        0x1877212d720d2720787201f71fc671f6d71f1571ebd71e6671e0e71db871d617,
        0x1d0b71cb671c6171c0c71bb771b6371b0f71abc71a6971a16719c47197271920,
        0x718cf7187e7182e717dd7178d7173e716ef716a07165171603715b5715677151,
        0xa714cd7148071434713e87139c7135171306712bb7127071226711dc71192711,
        0x4971100710b77106f7102770fdf70f9770f5070f0970ec270e7b70e3570def70,
        0xdaa70d6470d1f70cda70c9570c5170c0d70bc970b8670b4270aff70abc70a7a7,
        0x0a37709f5709b37097270931708ef708af7086e7082e707ed707ae7076e7072e,
        0x706ef706b07067170633705f5705b6705797053b704fe704c070483704477040,
        0xa703ce70392703567031a702de702a3702687022d701f3701b87017e70144701,
        0x0a700d0700977005d700246ffec6ffb36ff7a6ff426ff0a6fed26fe9a6fe636f,
        0xe2b6fdf46fdbd6fd866fd506fd196fce36fcad6fc776fc416fc0c6fbd66fba16,
        0xfb6c6fb376fb036face6fa9a6fa666fa326f9fe6f9ca6f9976f9636f9306f8fd,
        0x6f8ca6f8986f8656f8336f8016f7cf6f79d6f76b6f73a6f7086f6d76f6a66f67,
        0x56f6446f6136f5e36f5b36f5826f5526f5236f4f36f4c36f4946f4656f4356f4,
        0x066f3d86f3a96f37a6f34c6f31e6f2ef6f2c16f2946f2666f2386f20b6f1de6f,
        0x1b06f1836f1566f12a6f0fd6f0d16f0a46f0786f04c6f0206eff46efc86ef9d6,
        0xef716ef466ef1b6eef06eec56ee9a6ee6f6ee456ee1a6edf06edc66ed9c6ed72,
        0x6ed486ed1e6ecf56eccb6eca26ec796ec506ec276ebfe6ebd56ebad6eb846eb5,
        0xc6eb336eb0b6eae36eabb6ea946ea6c6ea446ea1d6e9f56e9ce6e9a76e9806e9,
        0x596e9326e90c6e8e56e8bf6e8986e8726e84c6e8266e8006e7da6e7b46e78f6e,
        0x7696e7446e71f6e6f96e6d46e6af6e68b6e6666e6416e61d6e5f86e5d46e5af6,
        0xe58b6e5676e5436e51f6e4fc6e4d86e4b46e4916e46e6e44a6e4276e4046e3e1,
        0x6e3be6e39b6e3796e3566e3346e3116e2ef6e2cd6e2ab6e2896e2676e2456e22,
        0x36e2016e1e06e1be6e19d6e17c6e15a6e1396e1186e0f76e0d76e0b66e0956e0,
        0x756e0546e0346e0136dff36dfd36dfb36df936df736df536df346df146def56d,
        0xed56deb66de976de776de586de396de1a6ddfb6dddd6ddbe6dd9f6dd816dd626,
        0xdd446dd266dd086dcea6dccc6dcae6dc906dc726dc546dc376dc196dbfc6dbde,
        0x6dbc16dba46db876db696db4c6db306db136daf66dad96dabd6daa06da846da6,
        0x76da4b6da2f6da136d9f76d9db6d9bf6d9a36d9876d96b6d9506d9346d9196d8,
        0xfd6d8e26d8c76d8ac6d8916d8766d85b6d8406d8256d80a6d7f06d7d56d7ba6d,
        0x7a06d7866d76b6d7516d7376d71d6d7036d6e96d6cf6d6b56d69c6d6826d6686,
        0xd64f6d6356d61c6d6036d5e96d5d06d5b76d59e6d5856d56c6d5536d53a6d522,
        0x6d5096d4f16d4d86d4c06d4a76d48f6d4776d45f6d4466d42e6d4166d3ff6d3e,
        0x76d3cf6d3b76d3a06d3886d3716d3596d3426d32a6d3136d2fc6d2e56d2ce6d2,
        0xb76d2a06d2896d2726d25b6d2456d22e6d2186d2016d1eb6d1d46d1be6d1a86d,
        0x1926d17c6d1666d1506d13a6d1246d10e6d0f86d0e36d0cd6d0b76d0a26d08c6,
        0xd0776d0626d04d6d0376d0226d00d6cff86cfe36cfce6cfba6cfa56cf906cf7b,
        0x6cf676cf526cf3e6cf296cf156cf016ceed6ced86cec46ceb06ce9c6ce886ce7,
        0x56ce616ce4d6ce396ce266ce126cdfe6cdeb6cdd86cdc46cdb16cd9e6cd8b6cd,
        0x776cd646cd516cd3e6cd2c6cd196cd066ccf36cce16ccce6ccbb6cca96cc966c,
        0xc846cc726cc5f6cc4d6cc3b6cc296cc176cc056cbf36cbe16cbcf6cbbe6cbac6,
        0xcb9a6cb896cb776cb666cb546cb436cb316cb206cb0f6cafe6caed6cadc6cacb,
        0x6caba6caa96ca986ca876ca776ca666ca556ca456ca346ca246ca136ca036c9f,
        0x36c9e26c9d26c9c26c9b26c9a26c9926c9826c9726c9636c9536c9436c9336c9,
        0x246c9146c9056c8f56c8e66c8d76c8c76c8b86c8a96c89a6c88b6c87c6c86d6c,
        0x85e6c84f6c8406c8326c8236c8146c8066c7f76c7e96c7da6c7cc6c7bd6c7af6,
        0xc7a16c7936c7856c7776c7696c75b6c74d6c73f6c7316c7236c7166c7086c6fa,
        0x6c6ed6c6df6c6d26c6c46c6b76c6aa6c69c6c68f6c6826c6756c6686c65b6c64,
        0xe6c6416c6346c6286c61b6c60e6c6026c5f56c5e86c5dc6c5d06c5c36c5b76c5,
        0xab6c59e6c5926c5866c57a6c56e6c5626c5566c54a6c53e6c5336c5276c51b6c,
        0x5106c5046c4f96c4ed6c4e26c4d66c4cb6c4c06c4b56c4aa6c49e6c4936c4886,
        0xc47d6c4736c4686c45d6c4526c4476c43d6c4326c4286c41d6c4136c4086c3fe,
        0x6c3f46c3e96c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c3906c3866c37,
        0xc6c3736c3696c35f6c3566c34d6c3436c33a6c3316c3276c31e6c3156c30c6c3,
        0x036c2fa6c2f16c2e86c2df6c2d76c2ce6c2c56c2bd6c2b46c2ab6c2a36c29b6c,
        0x2926c28a6c2826c2796c2716c2696c2616c2596c2516c2496c2416c23a6c2326,
        0xc22a6c2226c21b6c2136c20c6c2046c1fd6c1f66c1ee6c1e76c1e06c1d96c1d2,
        0x6c1cb6c1c46c1bd6c1b66c1af6c1a86c1a26c19b6c1946c18e6c1876c1816c17,
        0xa6c1746c16e6c1676c1616c15b6c1556c14f6c1496c1436c13d6c1376c1316c1,
        0x2c6c1266c1206c11b6c1156c1106c10a6c1056c1006c0fa6c0f56c0f06c0eb6c,
        0x0e66c0e16c0dc6c0d76c0d26c0cd6c0c96c0c46c0bf6c0bb6c0b66c0b26c0ad6,
        0xc0a96c0a56c0a06c09c6c0986c0946c0906c08c6c0886c0846c0806c07d6c079,
        0x6c0756c0726c06e6c06b6c0676c0646c0606c05d6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c03f6c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c0296c0276c0256c0236c0216c01f6c01d6c01c6c01a6c0186c0166c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 186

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
        checkHeight grid (reachTick 144 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 186 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 186 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 186 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 186 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 186 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 186 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P186
