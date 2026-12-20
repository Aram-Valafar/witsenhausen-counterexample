import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fb783eb783d1783ac7837d7834578302782b678261782037819b7812,
        0xd780b67803777fb177f2577e9177df977d5a77cb677c0d77b5f77aae779f8779,
        0x3f77883777c3777017763d77576774ae773e4773197724d7717f770b176fe276,
        0xf1276e4376d7376ca376bd376b0476a347696576897767c9766fc7662f765637,
        0x6498763ce763057623d76176760af75fea75f2675e6375da275ce175c2175b63,
        0x75aa6759ea7593075876757be75707756517559d754ea7543875387752d87522,
        0x97517c750d07502674f7c74ed474e2d74d8774ce274c3f74b9c74afb74a5b749,
        0xbc7491e74882747e67474b746b27461a74582744ec74457743c3743307429d74,
        0x20c7417c740ed7405f73fd273f4573eba73e3073da673d1e73c9673c0f73b897,
        0x3b0473a80739fd7397a738f973878737f873779736fb7367d736017358573509,
        0x7348f734157339d73324732ad73236731c07314b730d67306372fef72f7d72f0,
        0xb72e9a72e2972dba72d4a72cdc72c6e72c0172b9472b2872abd72a52729e7729,
        0x7e72915728ac72844727dd7277672710726aa72645725e17257d72519724b672,
        0x454723f27239072330722cf7226f72210721b172152720f5720977203a71fdd7,
        0x1f8171f2671ecb71e7071e1671dbc71d6371d0a71cb171c5971c0171baa71b53,
        0x71afd71aa771a51719fc719a771953718ff718ab7185871805717b3717617170,
        0xf716be7166d7161c715cc7157c7152d714de7148f71440713f2713a571357713,
        0x0a712bd7127171225711d97118e71143710f8710ad710637101970fd070f8770,
        0xf3e70ef570ead70e6570e1d70dd670d8f70d4870d0170cbb70c7570c2f70bea7,
        0x0ba570b6070b1c70ad770a9370a5070a0c709c9709867094370901708bf7087d,
        0x7083b707fa707b97077870737706f7706b77067770637705f8705b8705797053,
        0xb704fc704be704807044270405703c77038a7034d70311702d4702987025c702,
        0x20701e5701a97016e70133700f9700be700847004a700106ffd66ff9d6ff646f,
        0xf2b6fef26feb96fe816fe486fe106fdd96fda16fd696fd326fcfb6fcc46fc8d6,
        0xfc576fc216fbea6fbb46fb7f6fb496fb146fade6faa96fa746fa406fa0b6f9d7,
        0x6f9a36f96f6f93b6f9076f8d46f8a06f86d6f83a6f8076f7d56f7a26f7706f73,
        0xe6f70c6f6da6f6a86f6776f6456f6146f5e36f5b26f5826f5516f5216f4f06f4,
        0xc06f4906f4606f4316f4016f3d26f3a36f3746f3456f3166f2e76f2b96f28b6f,
        0x25d6f22f6f2016f1d36f1a56f1786f14b6f11d6f0f06f0c36f0976f06a6f03d6,
        0xf0116efe56efb96ef8d6ef616ef356ef0a6eede6eeb36ee886ee5d6ee326ee07,
        0x6eddd6edb26ed886ed5d6ed336ed096ecdf6ecb66ec8c6ec626ec396ec106ebe,
        0x76ebbe6eb956eb6c6eb436eb1b6eaf26eaca6eaa26ea7a6ea526ea2a6ea026e9,
        0xdb6e9b36e98c6e9656e93d6e9166e8ef6e8c96e8a26e87b6e8556e82e6e8086e,
        0x7e26e7bc6e7966e7706e74b6e7256e6ff6e6da6e6b56e6906e66b6e6466e6216,
        0xe5fc6e5d76e5b36e58e6e56a6e5466e5226e4fe6e4da6e4b66e4926e46e6e44b,
        0x6e4276e4046e3e16e3be6e39b6e3786e3556e3326e3106e2ed6e2cb6e2a86e28,
        0x66e2646e2426e2206e1fe6e1dc6e1ba6e1996e1776e1566e1356e1136e0f26e0,
        0xd16e0b06e08f6e06e6e04e6e02d6e00d6dfec6dfcc6dfac6df8c6df6c6df4c6d,
        0xf2c6df0c6deec6decd6dead6de8e6de6e6de4f6de306de116ddf26ddd36ddb46,
        0xdd956dd766dd586dd396dd1b6dcfd6dcde6dcc06dca26dc846dc666dc486dc2a,
        0x6dc0d6dbef6dbd26dbb46db976db796db5c6db3f6db226db056dae86dacb6daa,
        0xf6da926da756da596da3d6da206da046d9e86d9cc6d9b06d9946d9786d95c6d9,
        0x406d9256d9096d8ed6d8d26d8b76d89b6d8806d8656d84a6d82f6d8146d7f96d,
        0x7df6d7c46d7a96d78f6d7746d75a6d73f6d7256d70b6d6f16d6d76d6bd6d6a36,
        0xd6896d66f6d6566d63c6d6236d6096d5f06d5d66d5bd6d5a46d58b6d5726d559,
        0x6d5406d5276d50e6d4f66d4dd6d4c46d4ac6d4936d47b6d4636d44a6d4326d41,
        0xa6d4026d3ea6d3d26d3ba6d3a36d38b6d3736d35c6d3446d32d6d3156d2fe6d2,
        0xe76d2d06d2b96d2a26d28b6d2746d25d6d2466d22f6d2196d2026d1ec6d1d56d,
        0x1bf6d1a86d1926d17c6d1666d1506d13a6d1246d10e6d0f86d0e26d0cc6d0b76,
        0xd0a16d08c6d0766d0616d04b6d0366d0216d00c6cff76cfe26cfcd6cfb86cfa3,
        0x6cf8e6cf796cf656cf506cf3c6cf276cf136cefe6ceea6ced66cec16cead6ce9,
        0x96ce856ce716ce5d6ce4a6ce366ce226ce0e6cdfb6cde76cdd46cdc06cdad6cd,
        0x9a6cd866cd736cd606cd4d6cd3a6cd276cd146cd016ccef6ccdc6ccc96ccb76c,
        0xca46cc916cc7f6cc6d6cc5a6cc486cc366cc246cc126cbff6cbed6cbdc6cbca6,
        0xcbb86cba66cb946cb836cb716cb606cb4e6cb3d6cb2b6cb1a6cb096caf76cae6,
        0x6cad56cac46cab36caa26ca916ca816ca706ca5f6ca4e6ca3e6ca2d6ca1d6ca0,
        0xc6c9fc6c9ec6c9db6c9cb6c9bb6c9ab6c99b6c98b6c97b6c96b6c95b6c94b6c9,
        0x3c6c92c6c91c6c90d6c8fd6c8ee6c8de6c8cf6c8c06c8b06c8a16c8926c8836c,
        0x8746c8656c8566c8476c8386c8296c81b6c80c6c7fd6c7ef6c7e06c7d26c7c36,
        0xc7b56c7a76c7996c78a6c77c6c76e6c7606c7526c7446c7366c7286c71b6c70d,
        0x6c6ff6c6f26c6e46c6d66c6c96c6bc6c6ae6c6a16c6946c6866c6796c66c6c65,
        0xf6c6526c6456c6386c62b6c61f6c6126c6056c5f96c5ec6c5df6c5d36c5c76c5,
        0xba6c5ae6c5a26c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c52a6c,
        0x51e6c5126c5076c4fb6c4f06c4e46c4d96c4cd6c4c26c4b76c4ac6c4a06c4956,
        0xc48a6c47f6c4746c4696c45f6c4546c4496c43e6c4346c4296c41f6c4146c40a,
        0x6c3ff6c3f56c3eb6c3e06c3d66c3cc6c3c26c3b86c3ae6c3a46c39a6c3906c38,
        0x76c37d6c3736c36a6c3606c3576c34d6c3446c33a6c3316c3286c31f6c3156c3,
        0x0c6c3036c2fa6c2f16c2e86c2e06c2d76c2ce6c2c56c2bd6c2b46c2ab6c2a36c,
        0x29b6c2926c28a6c2816c2796c2716c2696c2616c2596c2516c2496c2416c2396,
        0xc2316c22a6c2226c21a6c2136c20b6c2046c1fc6c1f56c1ee6c1e66c1df6c1d8,
        0x6c1d16c1ca6c1c36c1bc6c1b56c1ae6c1a76c1a16c19a6c1936c18d6c1866c18,
        0x06c1796c1736c16d6c1666c1606c15a6c1546c14e6c1486c1426c13c6c1366c1,
        0x306c12b6c1256c11f6c11a6c1146c10f6c1096c1046c0fe6c0f96c0f46c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cc6c0c76c0c36c0be6c0ba6c0b56c0b16,
        0xc0ac6c0a86c0a36c09f6c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07b,
        0x6c0786c0746c0706c06d6c0696c0666c0636c05f6c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03e6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fd783f3783de783be783947836178323782dc7828b78232781cf78164780f,
        0x17807677ff477f6a77edb77e4577da977d0777c6177bb677b0677a527799b778,
        0xe077822777627769e775d977511774487737e772b2771e5771177704976f7976,
        0xeaa76dda76d0a76c3a76b6b76a9b769cc768fd7682f7676276695765c9764fd7,
        0x643376369762a0761d9761127604c75f8875ec475e0275d4175c8175bc275b04,
        0x75a487598d758d27581a75762756ac755f77554375490753df7532f75280751d,
        0x2751267507b74fd074f2874e8074dda74d3474c9074bed74b4b74aab74a0b749,
        0x6d748d07483474798746fe74665745ce74537744a17440d74379742e67425574,
        0x1c474134740a67401873f8b73eff73e7573deb73d6273cd973c5273bcc73b477,
        0x3ac273a3e739bb73939738b873838737b87373a736bc7363f735c273547734cc,
        0x73452733d973360732e973271731fb73185731117309c7302972fb672f4472ed,
        0x272e6272df172d8272d1372ca572c3772bca72b5e72af272a8772a1c729b2729,
        0x49728e07287872811727a972743726dd7267872613725af7254b724e87248572,
        0x423723c172360722ff7229f7223f721e07218272123720c6720687200c71faf7,
        0x1f5471ef871e9d71e4371de971d8f71d3671cdd71c8571c2d71bd671b7f71b28,
        0x71ad271a7c71a27719d27197d71929718d5718827182f717dc7178a71738716e,
        0x77169571645715f4715a47155571505714b67146871419713cb7137e71331712,
        0xe4712977124b711ff711b3711687111d710d3710887103e70ff570fab70f6270,
        0xf1970ed170e8970e4170df970db270d6b70d2570cde70c9870c5270c0d70bc77,
        0x0b8270b3e70af970ab570a7170a2e709ea709a77096570922708e07089e7085c,
        0x7081a707d9707987075770717706d7706967065770617705d8705997055a7051,
        0xb704dd7049f7046170423703e6703a97036c7032f702f2702b67027a7023e702,
        0x03701c77018c7015170116700db700a1700677002d6fff36ffba6ff806ff476f,
        0xf0e6fed56fe9d6fe656fe2c6fdf46fdbd6fd856fd4e6fd176fce06fca96fc726,
        0xfc3c6fc056fbcf6fb996fb646fb2e6faf96fac46fa8f6fa5a6fa256f9f16f9bd,
        0x6f9896f9556f9216f8ed6f8ba6f8876f8546f8216f7ee6f7bb6f7896f7576f72,
        0x56f6f36f6c16f68f6f65e6f62d6f5fc6f5cb6f59a6f5696f5396f5086f4d86f4,
        0xa86f4786f4496f4196f3ea6f3ba6f38b6f35c6f32d6f2ff6f2d06f2a26f2746f,
        0x2466f2186f1ea6f1bc6f18f6f1616f1346f1076f0da6f0ad6f0806f0546f0276,
        0xeffb6efcf6efa36ef776ef4b6ef206eef46eec96ee9e6ee726ee476ee1d6edf2,
        0x6edc76ed9d6ed736ed486ed1e6ecf46eccb6eca16ec776ec4e6ec246ebfb6ebd,
        0x26eba96eb806eb586eb2f6eb076eade6eab66ea8e6ea666ea3e6ea166e9ee6e9,
        0xc76e99f6e9786e9516e92a6e9036e8dc6e8b56e88f6e8686e8426e81b6e7f56e,
        0x7cf6e7a96e7836e75d6e7386e7126e6ed6e6c76e6a26e67d6e6586e6336e60e6,
        0xe5ea6e5c56e5a16e57c6e5586e5346e5106e4ec6e4c86e4a46e4806e45d6e439,
        0x6e4166e3f26e3cf6e3ac6e3896e3666e3446e3216e2fe6e2dc6e2b96e2976e27,
        0x56e2536e2316e20f6e1ed6e1cb6e1aa6e1886e1676e1456e1246e1036e0e26e0,
        0xc16e0a06e07f6e05e6e03e6e01d6dffc6dfdc6dfbc6df9c6df7c6df5c6df3c6d,
        0xf1c6defc6dedc6debd6de9d6de7e6de5f6de3f6de206de016dde26ddc36dda46,
        0xdd866dd676dd496dd2a6dd0c6dced6dccf6dcb16dc936dc756dc576dc396dc1c,
        0x6dbfe6dbe06dbc36dba56db886db6b6db4e6db316db146daf76dada6dabd6daa,
        0x06da846da676da4b6da2e6da126d9f66d9da6d9be6d9a26d9866d96a6d94e6d9,
        0x326d9176d8fb6d8e06d8c46d8a96d88e6d8736d8586d83d6d8226d8076d7ec6d,
        0x7d16d7b76d79c6d7816d7676d74d6d7326d7186d6fe6d6e46d6ca6d6b06d6966,
        0xd67c6d6636d6496d62f6d6166d5fc6d5e36d5ca6d5b16d5976d57e6d5656d54c,
        0x6d5336d51b6d5026d4e96d4d16d4b86d4a06d4876d46f6d4576d43e6d4266d40,
        0xe6d3f66d3de6d3c66d3af6d3976d37f6d3686d3506d3396d3216d30a6d2f36d2,
        0xdb6d2c46d2ad6d2966d27f6d2686d2516d23b6d2246d20d6d1f76d1e06d1ca6d,
        0x1b46d19d6d1876d1716d15b6d1456d12f6d1196d1036d0ed6d0d76d0c26d0ac6,
        0xd0966d0816d06b6d0566d0416d02c6d0166d0016cfec6cfd76cfc26cfad6cf98,
        0x6cf846cf6f6cf5a6cf466cf316cf1d6cf086cef46cee06cecc6ceb76cea36ce8,
        0xf6ce7b6ce676ce536ce406ce2c6ce186ce056cdf16cdde6cdca6cdb76cda36cd,
        0x906cd7d6cd6a6cd576cd446cd316cd1e6cd0b6ccf86cce56ccd26ccc06ccad6c,
        0xc9b6cc886cc766cc636cc516cc3f6cc2d6cc1b6cc086cbf66cbe56cbd36cbc16,
        0xcbaf6cb9d6cb8c6cb7a6cb686cb576cb456cb346cb236cb116cb006caef6cade,
        0x6cacd6cabc6caab6ca9a6ca896ca786ca676ca576ca466ca366ca256ca156ca0,
        0x46c9f46c9e36c9d36c9c36c9b36c9a36c9936c9836c9736c9636c9536c9436c9,
        0x346c9246c9146c9056c8f56c8e66c8d76c8c76c8b86c8a96c89a6c88a6c87b6c,
        0x86c6c85d6c84e6c8406c8316c8226c8136c8056c7f66c7e86c7d96c7cb6c7bc6,
        0xc7ae6c7a06c7916c7836c7756c7676c7596c74b6c73d6c72f6c7226c7146c706,
        0x6c6f86c6eb6c6dd6c6d06c6c26c6b56c6a86c69a6c68d6c6806c6736c6666c65,
        0x96c64c6c63f6c6326c6256c6186c60c6c5ff6c5f26c5e66c5d96c5cd6c5c06c5,
        0xb46c5a86c59b6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c5306c5246c,
        0x5186c50c6c5016c4f56c4ea6c4de6c4d36c4c86c4bc6c4b16c4a66c49b6c4906,
        0xc4856c47a6c46f6c4646c4596c44e6c4446c4396c42e6c4246c4196c40f6c405,
        0x6c3fa6c3f06c3e66c3db6c3d16c3c76c3bd6c3b36c3a96c39f6c3956c38c6c38,
        0x26c3786c36e6c3656c35b6c3526c3486c33f6c3366c32c6c3236c31a6c3116c3,
        0x086c2ff6c2f66c2ed6c2e46c2db6c2d26c2ca6c2c16c2b86c2b06c2a76c29f6c,
        0x2966c28e6c2866c27d6c2756c26d6c2656c25d6c2556c24d6c2456c23d6c2356,
        0xc22e6c2266c21e6c2176c20f6c2086c2006c1f96c1f16c1ea6c1e36c1dc6c1d5,
        0x6c1cd6c1c66c1bf6c1b96c1b26c1ab6c1a46c19d6c1976c1906c18a6c1836c17,
        0xd6c1766c1706c16a6c1636c15d6c1576c1516c14b6c1456c13f6c1396c1336c1,
        0x2d6c1286c1226c11c6c1176c1116c10c6c1066c1016c0fc6c0f76c0f16c0ec6c,
        0x0e76c0e26c0dd6c0d86c0d36c0cf6c0ca6c0c56c0c06c0bc6c0b76c0b36c0ae6,
        0xc0aa6c0a66c0a16c09d6c0996c0956c0916c08d6c0896c0856c0816c07d6c07a,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03a6c0386c0356c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 193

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
        checkHeight grid (reachTick 144 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 193 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 193 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 193 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 193 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 193 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 193 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P193
