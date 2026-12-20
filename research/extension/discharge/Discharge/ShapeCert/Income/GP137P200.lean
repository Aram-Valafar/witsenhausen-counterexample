import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fe879fa079f2979e8679db879cc779bb079a7c7992b797c379645794b,
        0x97931f7917978fc978e1678c5d78aa4788e87872d78573783bd782097805877e,
        0xac77d0577b62779c57782c776997750c77385772037708876f1176da076c3576,
        0xacf7696f76813766bd7656c76421762da761987605a75f2275ded75cbe75b927,
        0x5a6b75948758297570e755f6754e3753d3752c7751be750b974fb774eb874dbd,
        0x74cc574bcf74add749ee7490174818747317464c7456b7448c743af742d5741f,
        0xe741287405573f8473eb673dea73d1f73c5773b9173acd73a0b7394b7388d737,
        0xd0737167365d735a6734f07343d7338b732db7322c7317f730d37302972f8172,
        0xeda72e3472d9072ced72c4c72bac72b0d72a70729d3729397289f728077276f7,
        0x26da72645725b17251f7248d723fd7236e722e072253721c77213c720b272029,
        0x71fa171f1a71e9471e0f71d8b71d0871c8671c0471b8471b0471a8571a077198,
        0xa7190e71892718187179e71725716ad71635715be71548714d37145f713eb713,
        0x78713057129471223711b371143710d47106670ff870f8b70f1f70eb370e4870,
        0xddd70d7370d0a70ca170c3970bd270b6b70b0470a9f70a39709d5709717090d7,
        0x08aa70847707e57078470723706c27066270603705a470546704e87048a7042d,
        0x703d07037470319702be7026370209701af70155700fc700a47004c6fff46ff9,
        0xd6ff466fef06fe9a6fe446fdef6fd9a6fd466fcf26fc9e6fc4b6fbf86fba66fb,
        0x546fb026fab16fa606fa0f6f9bf6f96f6f9206f8d16f8826f8336f7e56f7976f,
        0x74a6f6fd6f6b06f6646f6186f5cc6f5806f5356f4ea6f4a06f4566f40c6f3c26,
        0xf3796f3306f2e76f29f6f2576f20f6f1c86f1816f13a6f0f36f0ad6f0676f021,
        0x6efdc6ef966ef526ef0d6eec96ee846ee416edfd6edba6ed776ed346ecf16eca,
        0xf6ec6d6ec2b6ebea6eba96eb686eb276eae66eaa66ea666ea266e9e76e9a76e9,
        0x686e9296e8eb6e8ac6e86e6e8306e7f36e7b56e7786e73b6e6fe6e6c16e6856e,
        0x6496e60d6e5d16e5966e55b6e51f6e4e56e4aa6e46f6e4356e3fb6e3c16e3886,
        0xe34e6e3156e2dc6e2a36e26a6e2326e1fa6e1c26e18a6e1526e11b6e0e36e0ac,
        0x6e0756e03f6e0086dfd26df9b6df656df306defa6dec46de8f6de5a6de256ddf,
        0x06ddbc6dd876dd536dd1f6dceb6dcb76dc846dc506dc1d6dbea6dbb76db856db,
        0x526db206daed6dabb6da896da576da266d9f46d9c36d9926d9616d9306d9006d,
        0x8cf6d89f6d86e6d83e6d80e6d7df6d7af6d7806d7506d7216d6f26d6c36d6946,
        0xd6666d6376d6096d5db6d5ad6d57f6d5516d5246d4f66d4c96d49c6d46f6d442,
        0x6d4156d3e86d3bc6d3906d3636d3376d30b6d2df6d2b46d2886d25d6d2316d20,
        0x66d1db6d1b06d1856d15b6d1306d1066d0db6d0b16d0876d05d6d0336d00a6cf,
        0xe06cfb76cf8d6cf646cf3b6cf126cee96cec06ce986ce6f6ce476ce1f6cdf76c,
        0xdcf6cda76cd7f6cd576cd306cd086cce16ccba6cc936cc6c6cc456cc1e6cbf76,
        0xcbd16cbaa6cb846cb5e6cb386cb126caec6cac66caa06ca7b6ca556ca306ca0a,
        0x6c9e56c9c06c99b6c9766c9526c92d6c9096c8e46c8c06c89c6c8776c8536c82,
        0xf6c80c6c7e86c7c46c7a16c77d6c75a6c7376c7146c6f16c6ce6c6ab6c6886c6,
        0x656c6436c6206c5fe6c5dc6c5ba6c5986c5766c5546c5326c5106c4ef6c4cd6c,
        0x4ac6c48a6c4696c4486c4276c4066c3e56c3c46c3a36c3836c3626c3426c3226,
        0xc3016c2e16c2c16c2a16c2816c2616c2426c2226c2036c1e36c1c46c1a46c185,
        0x6c1666c1476c1286c1096c0ea6c0cc6c0ad6c08f6c0706c0526c0336c0156bff,
        0x76bfd96bfbb6bf9d6bf806bf626bf446bf276bf096beec6becf6beb16be946be,
        0x776be5a6be3d6be206be046bde76bdca6bdae6bd916bd756bd596bd3d6bd206b,
        0xd046bce86bccd6bcb16bc956bc796bc5e6bc426bc276bc0b6bbf06bbd56bbba6,
        0xbb9f6bb846bb696bb4e6bb336bb186bafe6bae36bac96baae6ba946ba7a6ba60,
        0x6ba466ba2c6ba126b9f86b9de6b9c46b9aa6b9916b9776b95e6b9446b92b6b91,
        0x26b8f96b8df6b8c66b8ad6b8956b87c6b8636b84a6b8326b8196b8016b7e86b7,
        0xd06b7b86b79f6b7876b76f6b7576b73f6b7276b70f6b6f86b6e06b6c86b6b16b,
        0x6996b6826b66b6b6536b63c6b6256b60e6b5f76b5e06b5c96b5b26b59b6b5856,
        0xb56e6b5586b5416b52b6b5146b4fe6b4e86b4d26b4bb6b4a56b48f6b4796b464,
        0x6b44e6b4386b4226b40d6b3f76b3e26b3cc6b3b76b3a26b38d6b3776b3626b34,
        0xd6b3386b3236b30f6b2fa6b2e56b2d06b2bc6b2a76b2936b27e6b26a6b2566b2,
        0x416b22d6b2196b2056b1f16b1dd6b1c96b1b66b1a26b18e6b17a6b1676b1536b,
        0x1406b12d6b1196b1066b0f36b0e06b0cc6b0b96b0a66b0946b0816b06e6b05b6,
        0xb0486b0366b0236b0116affe6afec6afda6afc76afb56afa36af916af7f6af6d,
        0x6af5b6af496af376af266af146af026aef16aedf6aece6aebc6aeab6ae9a6ae8,
        0x86ae776ae666ae556ae446ae336ae226ae116ae016adf06addf6adcf6adbe6ad,
        0xae6ad9d6ad8d6ad7c6ad6c6ad5c6ad4c6ad3c6ad2c6ad1c6ad0c6acfc6acec6a,
        0xcdc6accd6acbd6acad6ac9e6ac8e6ac7f6ac6f6ac606ac516ac426ac326ac236,
        0xac146ac056abf66abe86abd96abca6abbb6abad6ab9e6ab8f6ab816ab726ab64,
        0x6ab566ab476ab396ab2b6ab1d6ab0f6ab016aaf36aae56aad76aac96aabc6aaa,
        0xe6aaa06aa936aa856aa786aa6a6aa5d6aa506aa426aa356aa286aa1b6aa0e6aa,
        0x016a9f46a9e76a9da6a9ce6a9c16a9b46a9a86a99b6a98f6a9826a9766a96a6a,
        0x95d6a9516a9456a9396a92d6a9216a9156a9096a8fd6a8f16a8e56a8da6a8ce6,
        0xa8c36a8b76a8ac6a8a06a8956a8896a87e6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8266a81b6a8116a8066a7fb6a7f16a7e66a7dc6a7d16a7c76a7bd6a7b,
        0x26a7a86a79e6a7946a78a6a7806a7766a76c6a7626a7596a74f6a7456a73c6a7,
        0x326a7296a71f6a7166a70c6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6a96a6a16a6986a68f6a6876a67e6a6766a66e6a6656a65d6a6556,
        0xa64d6a6456a63c6a6346a62d6a6256a61d6a6156a60d6a6066a5fe6a5f66a5ef,
        0x6a5e86a5e06a5d96a5d26a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x26a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5216a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff479fc479f6479ed779e1e79d3f79c3a79b14799d279875797027957d793e,
        0x9792497909e78eed78d3778b7e789c3788087864d78495782e07812e77f7f77d,
        0xd677c3177a91778f677760775d077447772c27714476fca76e5676ce976b8076,
        0xa1d768bf7676776613764c57637c76237760f875fbd75e8675d5475c2775afd7,
        0x59d8758b77579a756817556c7545a7534c752417513b7503774f3774e3a74d40,
        0x74c4974b5574a65749777488c747a3746be745db744fb7441d74342742697419,
        0x2740be73fec73f1d73e4f73d8473cbb73bf473b2f73a6c739aa738eb7382e737,
        0x72736b9736017354b73496733e37333273283731d5731297307e72fd572f2d72,
        0xe8672de272d3e72c9c72bfb72b5c72abe72a2172986728eb72852727bb727247,
        0x268f725fb72568724d672445723b572327722997220d72181720f77206d71fe5,
        0x71f5d71ed771e5171dcd71d4971cc671c4571bc471b4471ac471a46719c97194,
        0xc718d071855717db71761716e971671715fa715837150e7149971425713b1713,
        0x3f712cc7125b711eb7117b7110b7109d7102f70fc170f5570ee970e7d70e1270,
        0xda870d3f70cd670c6d70c0570b9e70b3770ad170a6c70a07709a27093f708db7,
        0x087870816707b470753706f27069270633705d37057570516704b97045b703ff,
        0x703a270346702eb7029070236701dc7018270129700d070078700206ffc86ff7,
        0x16ff1b6fec56fe6f6fe1a6fdc56fd706fd1c6fcc86fc756fc226fbcf6fb7d6fb,
        0x2b6fad96fa886fa376f9e76f9976f9476f8f86f8a96f85a6f80c6f7be6f7716f,
        0x7236f6d66f68a6f63e6f5f26f5a66f55b6f5106f4c56f47b6f4316f3e76f39e6,
        0xf3546f30c6f2c36f27b6f2336f1eb6f1a46f15d6f1166f0d06f08a6f0446effe,
        0x6efb96ef746ef2f6eeeb6eea66ee626ee1f6eddb6ed986ed556ed136ecd06ec8,
        0xe6ec4c6ec0b6ebc96eb886eb476eb066eac66ea866ea466ea066e9c76e9886e9,
        0x496e90a6e8cc6e88d6e84f6e8116e7d46e7966e7596e71c6e6e06e6a36e6676e,
        0x62b6e5ef6e5b46e5786e53d6e5026e4c76e48d6e4526e4186e3de6e3a46e36b6,
        0xe3326e2f86e2bf6e2876e24e6e2166e1de6e1a66e16e6e1366e0ff6e0c86e091,
        0x6e05a6e0236dfed6dfb66df806df4a6df156dedf6deaa6de756de406de0b6ddd,
        0x66dda26dd6d6dd396dd056dcd16dc9e6dc6a6dc376dc046dbd16db9e6db6b6db,
        0x396db066dad46daa26da706da3f6da0d6d9dc6d9ab6d9796d9496d9186d8e76d,
        0x8b76d8876d8566d8266d7f76d7c76d7976d7686d7396d70a6d6db6d6ac6d67d6,
        0xd64f6d6206d5f26d5c46d5966d5686d53b6d50d6d4e06d4b26d4856d4586d42b,
        0x6d3ff6d3d26d3a66d3796d34d6d3216d2f56d2c96d29e6d2726d2476d21c6d1f,
        0x16d1c66d19b6d1706d1456d11b6d0f06d0c66d09c6d0726d0486d01e6cff56cf,
        0xcb6cfa26cf796cf506cf276cefe6ced56ceac6ce846ce5b6ce336ce0b6cde36c,
        0xdbb6cd936cd6b6cd436cd1c6ccf56cccd6cca66cc7f6cc586cc316cc0b6cbe46,
        0xcbbd6cb976cb716cb4b6cb256caff6cad96cab36ca8d6ca686ca426ca1d6c9f8,
        0x6c9d36c9ae6c9896c9646c93f6c91b6c8f66c8d26c8ae6c8896c8656c8416c81,
        0xe6c7fa6c7d66c7b26c78f6c76c6c7486c7256c7026c6df6c6bc6c6996c6776c6,
        0x546c6326c60f6c5ed6c5cb6c5a96c5866c5656c5436c5216c4ff6c4de6c4bc6c,
        0x49b6c47a6c4586c4376c4166c3f56c3d56c3b46c3936c3736c3526c3326c3116,
        0xc2f16c2d16c2b16c2916c2716c2526c2326c2126c1f36c1d36c1b46c1956c176,
        0x6c1576c1386c1196c0fa6c0db6c0bc6c09e6c07f6c0616c0436c0246c0066bfe,
        0x86bfca6bfac6bf8e6bf716bf536bf356bf186befa6bedd6bec06bea36be866be,
        0x696be4c6be2f6be126bdf56bdd96bdbc6bda06bd836bd676bd4b6bd2e6bd126b,
        0xcf66bcda6bcbf6bca36bc876bc6c6bc506bc346bc196bbfe6bbe26bbc76bbac6,
        0xbb916bb766bb5b6bb416bb266bb0b6baf16bad66babc6baa16ba876ba6d6ba53,
        0x6ba396ba1f6ba056b9eb6b9d16b9b76b99e6b9846b96b6b9516b9386b91e6b90,
        0x56b8ec6b8d36b8ba6b8a16b8886b86f6b8576b83e6b8256b80d6b7f46b7dc6b7,
        0xc46b7ab6b7936b77b6b7636b74b6b7336b71b6b7046b6ec6b6d46b6bd6b6a56b,
        0x68e6b6766b65f6b6486b6306b6196b6026b5eb6b5d46b5be6b5a76b5906b5796,
        0xb5636b54c6b5366b51f6b5096b4f36b4dd6b4c66b4b06b49a6b4846b46f6b459,
        0x6b4436b42d6b4186b4026b3ed6b3d76b3c26b3ac6b3976b3826b36d6b3586b34,
        0x36b32e6b3196b3046b2ef6b2db6b2c66b2b26b29d6b2896b2746b2606b24c6b2,
        0x376b2236b20f6b1fb6b1e76b1d36b1bf6b1ac6b1986b1846b1716b15d6b14a6b,
        0x1366b1236b1106b0fc6b0e96b0d66b0c36b0b06b09d6b08a6b0776b0656b0526,
        0xb03f6b02d6b01a6b0086aff56afe36afd16afbe6afac6af9a6af886af766af64,
        0x6af526af406af2e6af1d6af0b6aef96aee86aed66aec56aeb46aea26ae916ae8,
        0x06ae6f6ae5e6ae4d6ae3c6ae2b6ae1a6ae096adf86ade86add76adc66adb66ad,
        0xa56ad956ad856ad746ad646ad546ad446ad346ad246ad146ad046acf46ace46a,
        0xcd46acc56acb56aca66ac966ac876ac776ac686ac586ac496ac3a6ac2b6ac1c6,
        0xac0d6abfe6abef6abe06abd16abc36abb46aba56ab976ab886ab7a6ab6b6ab5d,
        0x6ab4f6ab406ab326ab246ab166ab086aafa6aaec6aade6aad06aac36aab56aaa,
        0x76aa9a6aa8c6aa7f6aa716aa646aa566aa496aa3c6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e16a9d46a9c76a9bb6a9ae6a9a16a9956a9886a97c6a9706a9636a,
        0x9576a94b6a93f6a9336a9276a91b6a90f6a9036a8f76a8eb6a8e06a8d46a8c86,
        0xa8bd6a8b16a8a66a89a6a88f6a8846a8796a86d6a8626a8576a84c6a8416a836,
        0x6a82b6a8216a8166a80b6a8016a7f66a7eb6a7e16a7d66a7cc6a7c26a7b76a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75d6a7546a74a6a7406a7376a7,
        0x2d6a7246a71a6a7116a7086a6fe6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b66a6ae6a6a56a69c6a6946a68b6a6836a67a6a6726a6696a6616a6596a6516,
        0xa6496a6406a6386a6306a6296a6216a6196a6116a6096a6026a5fa6a5f36a5eb,
        0x6a5e46a5dc6a5d56a5ce6a5c76a5c06a5b86a5b16a5aa6a5a36a59d6a5966a58,
        0xf6a5886a5826a57b6a5746a56e6a5686a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bb6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 200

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
        checkHeight grid (reachTick 137 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 200 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 200 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 200 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 200 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 200 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 200 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P200
