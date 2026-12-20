import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f8793e1793ba793847933f792ec7928a7921c791a1791197908578fe,
        0x778f3f78e8c78dd078d0d78c4278b7178a99789bb788d8787f27870778618785,
        0x26784337833d782457814b7805177f5677e5b77d5f77c6477b6877a6e7797377,
        0x87a777817768a775937749e773aa772b7771c6770d776fe976efd76e1276d297,
        0x6c4276b5d76a7a76998768b8767da766fd766237654a764747639f762cc761fb,
        0x7612b7605d75f9175ec775dff75d3875c7375bb075aee75a2f75970758b4757f,
        0x97573f75687755d17551c75469753b77530775258751ab750ff7505574fac74f,
        0x0474e5e74db974d1574c7374bd274b3274a94749f67495a748c0748267478e74,
        0x6f674660745cb74537744a47441374382742f374264741d77414a740bf740357,
        0x3fab73f2373e9b73e1573d8f73d0a73c8773c0473b8273b0173a8073a0173983,
        0x73905738887380c73791737167369d73624735ac73535734be73448733d37335,
        0xf732eb73279732067319573124730b47304472fd672f6872efa72e8d72e2172d,
        0xb672d4b72ce072c7772c0e72ba572b3d72ad672a6f72a09729a37293e728da72,
        0x87672813727b07274e726ec7268b7262a725ca7256a7250b724ac7244e723f07,
        0x239372336722da7227e72223721c87216e72114720bb720627200971fb171f59,
        0x71f0271eab71e5571dff71da971d5471cff71cab71c5771c0371bb071b5d71b0,
        0xb71ab971a6771a16719c57197571924718d57188571836717e8717997174b716,
        0xfe716b07166371617715cb7157f71533714e87149d7145271408713be7137471,
        0x32b712e2712997125171209711c17117971132710eb710a57105e7101870fd37,
        0x0f8d70f4870f0370ebf70e7a70e3670df370daf70d6c70d2970ce670ca470c62,
        0x70c2070bde70b9d70b5b70b1b70ada70a9a70a5970a1a709da7099b7095b7091,
        0xc708de7089f7086170823707e5707a87076b7072e706f1706b4706787063c706,
        0x00705c4705897054d70512704d87049d7046370428703ee703b57037b7034270,
        0x309702d0702977025e70226701ee701b67017e701477010f700d8700a17006a7,
        0x00346fffd6ffc76ff916ff5b6ff256fef06febb6fe856fe516fe1c6fde76fdb3,
        0x6fd7f6fd4b6fd176fce36fcaf6fc7c6fc496fc166fbe36fbb06fb7e6fb4b6fb1,
        0x96fae76fab56fa846fa526fa216f9f06f9bf6f98e6f95d6f92c6f8fc6f8cc6f8,
        0x9c6f86c6f83c6f80c6f7dd6f7ad6f77e6f74f6f7206f6f26f6c36f6946f6666f,
        0x6386f60a6f5dc6f5ae6f5816f5536f5266f4f96f4cc6f49f6f4726f4466f4196,
        0xf3ed6f3c16f3956f3696f33d6f3116f2e66f2ba6f28f6f2646f2396f20e6f1e3,
        0x6f1b96f18e6f1646f13a6f1106f0e66f0bc6f0926f0686f03f6f0166efec6efc,
        0x36ef9a6ef726ef496ef206eef86eecf6eea76ee7f6ee576ee2f6ee076ede06ed,
        0xb86ed916ed696ed426ed1b6ecf46eccd6eca66ec806ec596ec336ec0c6ebe66e,
        0xbc06eb9a6eb746eb4f6eb296eb036eade6eab96ea936ea6e6ea496ea246ea006,
        0xe9db6e9b66e9926e96d6e9496e9256e9016e8dd6e8b96e8956e8726e84e6e82b,
        0x6e8076e7e46e7c16e79e6e77b6e7586e7356e7136e6f06e6cd6e6ab6e6896e66,
        0x76e6456e6236e6016e5df6e5bd6e59c6e57a6e5596e5376e5166e4f56e4d46e4,
        0xb36e4926e4716e4506e4306e40f6e3ef6e3cf6e3ae6e38e6e36e6e34e6e32e6e,
        0x30e6e2ef6e2cf6e2b06e2906e2716e2516e2326e2136e1f46e1d56e1b66e1986,
        0xe1796e15a6e13c6e11d6e0ff6e0e16e0c26e0a46e0866e0686e04b6e02d6e00f,
        0x6dff26dfd46dfb76df996df7c6df5f6df426df256df086deeb6dece6deb16de9,
        0x56de786de5b6de3f6de236de066ddea6ddce6ddb26dd966dd7a6dd5e6dd436dd,
        0x276dd0c6dcf06dcd56dcb96dc9e6dc836dc686dc4d6dc326dc176dbfc6dbe16d,
        0xbc76dbac6db916db776db5d6db426db286db0e6daf46dada6dac06daa66da8c6,
        0xda726da596da3f6da256da0c6d9f36d9d96d9c06d9a76d98e6d9756d95c6d943,
        0x6d92a6d9116d8f96d8e06d8c76d8af6d8966d87e6d8666d84e6d8356d81d6d80,
        0x56d7ed6d7d66d7be6d7a66d78e6d7776d75f6d7486d7306d7196d7026d6ea6d6,
        0xd36d6bc6d6a56d68e6d6776d6606d64a6d6336d61c6d6066d5ef6d5d96d5c26d,
        0x5ac6d5966d57f6d5696d5536d53d6d5276d5116d4fc6d4e66d4d06d4ba6d4a56,
        0xd48f6d47a6d4656d44f6d43a6d4256d4106d3fb6d3e66d3d16d3bc6d3a76d392,
        0x6d37d6d3696d3546d3406d32b6d3176d3026d2ee6d2da6d2c66d2b26d29d6d28,
        0x96d2766d2626d24e6d23a6d2266d2136d1ff6d1ec6d1d86d1c56d1b16d19e6d1,
        0x8b6d1786d1656d1526d13f6d12c6d1196d1066d0f36d0e06d0ce6d0bb6d0a96d,
        0x0966d0846d0716d05f6d04d6d03b6d0286d0166d0046cff26cfe06cfce6cfbd6,
        0xcfab6cf996cf886cf766cf646cf536cf426cf306cf1f6cf0e6cefc6ceeb6ceda,
        0x6cec96ceb86cea76ce966ce866ce756ce646ce546ce436ce326ce226ce116ce0,
        0x16cdf16cde16cdd06cdc06cdb06cda06cd906cd806cd706cd606cd516cd416cd,
        0x316cd226cd126cd026ccf36cce46ccd46ccc56ccb66cca76cc976cc886cc796c,
        0xc6a6cc5b6cc4c6cc3e6cc2f6cc206cc116cc036cbf46cbe66cbd76cbc96cbbb6,
        0xcbac6cb9e6cb906cb826cb746cb666cb586cb4a6cb3c6cb2e6cb206cb136cb05,
        0x6caf76caea6cadc6cacf6cac16cab46caa76ca996ca8c6ca7f6ca726ca656ca5,
        0x86ca4b6ca3e6ca316ca246ca186ca0b6c9fe6c9f26c9e56c9d96c9cc6c9c06c9,
        0xb46c9a76c99b6c98f6c9836c9776c96b6c95f6c9536c9476c93b6c92f6c9246c,
        0x9186c90c6c9016c8f56c8ea6c8de6c8d36c8c86c8bd6c8b16c8a66c89b6c8906,
        0xc8856c87a6c86f6c8646c85a6c84f6c8446c8396c82f6c8246c81a6c80f6c805,
        0x6c7fb6c7f06c7e66c7dc6c7d26c7c86c7be6c7b46c7aa6c7a06c7966c78c6c78,
        0x36c7796c76f6c7666c75c6c7536c7496c7406c7376c72d6c7246c71b6c7126c7,
        0x096c7006c6f76c6ee6c6e56c6dc6c6d36c6cb6c6c26c6b96c6b16c6a86c6a06c,
        0x6976c68f6c6876c67f6c6766c66e6c6666c65e6c6566c64e6c6466c63e6c6376,
        0xc62f6c6276c6206c6186c6106c6096c6016c5fa6c5f36c5eb6c5e46c5dd6c5d6,
        0x6c5cf6c5c86c5c16c5ba6c5b36c5ac6c5a66c59f6c5986c5926c58b6c5846c57,
        0xe6c5786c5716c56b6c5656c55f6c5586c5526c54c6c5466c5406c53b6c5356c5,
        0x2f6c5296c5246c51e6c5186c5136c50d6c5086c5036c4fd6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cb6c4c76c4c26c4bd6c4b96c4b46c4b06,
        0xc4ab6c4a76c4a36c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47f6c47b,
        0x6c4776c4746c4706c46c6c4696c4666c4626c45f6c45c6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fc793ec793cd7939f7936179315792bb79253791de7915c790cf7903678f9,
        0x278ee578e2e78d6e78ca778bd978b0478a2978949788647877b7868e7859e784,
        0xac783b7782c0781c7780cd77fd377ed877ddc77ce177be577aea779f0778f677,
        0x7fd777057760d7751777423773307723e7714e7705f76f7276e8776d9d76cb57,
        0x6bcf76aeb76a0876927768487676b76690765b6764df76409763357626376192,
        0x760c475ff775f2c75e6275d9b75cd575c1175b4f75a8e759cf75911758567579,
        0xb756e37562c75576754c2754107535f752af7520175155750aa7500074f5874e,
        0xb174e0b74d6774cc474c2274b8274ae374a45749a87490d74872747d97474274,
        0x6ab7461574581744ee7445b743ca7433a742ab7421d74190741047407973ff07,
        0x3f6773edf73e5873dd273d4c73cc873c4573bc373b4173ac073a41739c273944,
        0x738c67384a737ce73753736d973660735e873570734f9734837340e733997332,
        0x5732b27323f731cd7315c730ec7307c7300d72f9e72f3172ec472e5772deb72d,
        0x8072d1572cab72c4272bd972b7172b0972aa272a3c729d6729717290c728a872,
        0x844727e17277f7271d726bb7265a725fa7259a7253a724dc7247d7241f723c27,
        0x236572308722ac72251721f67219b72141720e77208e7203571fdd71f8571f2d,
        0x71ed671e8071e2971dd471d7e71d2971cd571c8171c2d71bd971b8671b3471ae,
        0x271a9071a3e719ed7199d7194c718fc718ad7185e7180f717c07177271724716,
        0xd77168a7163d715f1715a5715597150d714c2714777142d713e3713997135071,
        0x306712be712757122d711e57119d711567110f710c8710827103b70ff670fb07,
        0x0f6b70f2670ee170e9c70e5870e1470dd170d8d70d4a70d0770cc570c8370c41,
        0x70bff70bbd70b7c70b3b70afa70aba70a7970a39709fa709ba7097b7093c708f,
        0xd708bf708807084270804707c7707897074c7070f706d3706967065a7061e705,
        0xe2705a67056b70530704f5704ba70480704457040b703d1703987035e7032570,
        0x2ec702b37027b702427020a701d27019a701627012b700f4700bc700867004f7,
        0x00186ffe26ffac6ff766ff406ff0b6fed56fea06fe6b6fe366fe016fdcd6fd99,
        0x6fd656fd316fcfd6fcc96fc966fc626fc2f6fbfc6fbca6fb976fb656fb326fb0,
        0x06face6fa9d6fa6b6fa396fa086f9d76f9a66f9756f9456f9146f8e46f8b46f8,
        0x846f8546f8246f7f46f7c56f7966f7676f7386f7096f6da6f6ac6f67d6f64f6f,
        0x6216f5f36f5c56f5986f56a6f53d6f50f6f4e26f4b56f4896f45c6f42f6f4036,
        0xf3d76f3ab6f37f6f3536f3276f2fb6f2d06f2a56f27a6f24e6f2246f1f96f1ce,
        0x6f1a46f1796f14f6f1256f0fb6f0d16f0a76f07d6f0546f02a6f0016efd86efa,
        0xf6ef866ef5d6ef346ef0c6eee36eebb6ee936ee6b6ee436ee1b6edf36edcc6ed,
        0xa46ed7d6ed566ed2e6ed076ece06ecba6ec936ec6c6ec466ec206ebf96ebd36e,
        0xbad6eb876eb616eb3c6eb166eaf16eacb6eaa66ea816ea5c6ea376ea126e9ed6,
        0xe9c96e9a46e9806e95b6e9376e9136e8ef6e8cb6e8a76e8836e8606e83c6e819,
        0x6e7f66e7d26e7af6e78c6e7696e7476e7246e7016e6df6e6bc6e69a6e6786e65,
        0x66e6346e6126e5f06e5ce6e5ac6e58b6e5696e5486e5276e5056e4e46e4c36e4,
        0xa26e4816e4616e4406e4206e3ff6e3df6e3be6e39e6e37e6e35e6e33e6e31e6e,
        0x2ff6e2df6e2bf6e2a06e2806e2616e2426e2236e2046e1e56e1c66e1a76e1886,
        0xe16a6e14b6e12c6e10e6e0f06e0d26e0b36e0956e0776e05a6e03c6e01e6e000,
        0x6dfe36dfc56dfa86df8b6df6d6df506df336df166def96dedc6dec06dea36de8,
        0x66de6a6de4d6de316de156ddf86dddc6ddc06dda46dd886dd6c6dd516dd356dd,
        0x196dcfe6dce26dcc76dcac6dc906dc756dc5a6dc3f6dc246dc096dbef6dbd46d,
        0xbb96db9f6db846db6a6db4f6db356db1b6db016dae76dacd6dab36da996da7f6,
        0xda656da4c6da326da196d9ff6d9e66d9cd6d9b36d99a6d9816d9686d94f6d936,
        0x6d91e6d9056d8ec6d8d46d8bb6d8a36d88a6d8726d85a6d8426d8296d8116d7f,
        0x96d7e16d7ca6d7b26d79a6d7826d76b6d7536d73c6d7246d70d6d6f66d6df6d6,
        0xc86d6b16d69a6d6836d66c6d6556d63e6d6276d6116d5fa6d5e46d5cd6d5b76d,
        0x5a16d58b6d5746d55e6d5486d5326d51c6d5066d4f16d4db6d4c56d4b06d49a6,
        0xd4856d46f6d45a6d4456d42f6d41a6d4056d3f06d3db6d3c66d3b16d39c6d388,
        0x6d3736d35e6d34a6d3356d3216d30d6d2f86d2e46d2d06d2bc6d2a76d2936d28,
        0x06d26c6d2586d2446d2306d21d6d2096d1f56d1e26d1ce6d1bb6d1a86d1946d1,
        0x816d16e6d15b6d1486d1356d1226d10f6d0fc6d0ea6d0d76d0c46d0b26d09f6d,
        0x08d6d07a6d0686d0566d0446d0316d01f6d00d6cffb6cfe96cfd76cfc66cfb46,
        0xcfa26cf906cf7f6cf6d6cf5c6cf4a6cf396cf286cf166cf056cef46cee36ced2,
        0x6cec16ceb06ce9f6ce8e6ce7d6ce6d6ce5c6ce4b6ce3b6ce2a6ce1a6ce096cdf,
        0x96cde96cdd86cdc86cdb86cda86cd986cd886cd786cd686cd586cd496cd396cd,
        0x296cd1a6cd0a6ccfb6cceb6ccdc6cccd6ccbd6ccae6cc9f6cc906cc816cc726c,
        0xc636cc546cc456cc366cc286cc196cc0a6cbfc6cbed6cbdf6cbd06cbc26cbb36,
        0xcba56cb976cb896cb7b6cb6d6cb5f6cb516cb436cb356cb276cb196cb0c6cafe,
        0x6caf06cae36cad56cac86cabb6caad6caa06ca936ca866ca786ca6b6ca5e6ca5,
        0x16ca446ca386ca2b6ca1e6ca116ca056c9f86c9ec6c9df6c9d36c9c66c9ba6c9,
        0xad6c9a16c9956c9896c97d6c9716c9656c9596c94d6c9416c9356c92a6c91e6c,
        0x9126c9076c8fb6c8f06c8e46c8d96c8cd6c8c26c8b76c8ac6c8a16c8966c88b6,
        0xc8806c8756c86a6c85f6c8546c8496c83f6c8346c82a6c81f6c8156c80a6c800,
        0x6c7f66c7eb6c7e16c7d76c7cd6c7c36c7b96c7af6c7a56c79b6c7916c7876c77,
        0xe6c7746c76b6c7616c7576c74e6c7456c73b6c7326c7296c7206c7166c70d6c7,
        0x046c6fb6c6f26c6e96c6e16c6d86c6cf6c6c66c6be6c6b56c6ad6c6a46c69c6c,
        0x6936c68b6c6836c67a6c6726c66a6c6626c65a6c6526c64a6c6426c63a6c6336,
        0xc62b6c6236c61c6c6146c60d6c6056c5fe6c5f66c5ef6c5e86c5e16c5da6c5d2,
        0x6c5cb6c5c46c5bd6c5b76c5b06c5a96c5a26c59b6c5956c58e6c5886c5816c57,
        0xb6c5746c56e6c5686c5626c55b6c5556c54f6c5496c5436c53d6c5386c5326c5,
        0x2c6c5266c5216c51b6c5166c5106c50b6c5056c5006c4fb6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4ce6c4c96c4c46c4c06c4bb6c4b66c4b26c4ae6,
        0xc4a96c4a56c4a16c49c6c4986c4946c4906c48c6c4886c4846c4806c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 197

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
        checkHeight grid (reachTick 145 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 197 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 197 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 197 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 197 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 197 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 197 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P197
