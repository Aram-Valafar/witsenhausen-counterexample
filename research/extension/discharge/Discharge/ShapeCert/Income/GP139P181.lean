import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fe753f8753ed753df753cc753b67539b7537d7535b753357530a752d,
        0xd752ab752767523e75202751c2751807513a750f1750a5750567500474faf74f,
        0x5874efe74ea274e4374de274d7e74d1974cb174c4874bdd74b6f74b0074a9074,
        0xa1e749aa74935748bf74847747cf74755746da7465e745e274564744e6744677,
        0x43e774367742e674265741e374161740de7405b73fd873f5573ed173e4d73dc9,
        0x73d4573cc173c3d73bb973b3573ab173a2d739a973926738a27381f7379b7371,
        0x97369673613735917350f7348e7340c7338b7330b7328a7320a7318b7310c730,
        0x8d7300e72f9072f1372e9672e1972d9d72d2172ca572c2a72bb072b3672abc72,
        0xa43729ca72952728da72863727ec72776727007268b72616725a17252e724ba7,
        0x2447723d572363722f17228072210721a072130720c17205371fe571f7771f0a,
        0x71e9d71e3171dc671d5a71cf071c8571c1c71bb271b4971ae171a7971a12719a,
        0xb71944718de7187871813717ae7174a716e6716827161f715bd7155b714f9714,
        0x9871437713d67137771317712b871259711fb7119d7113f710e2710857102970,
        0xfcd70f7270f1770ebc70e6170e0870dae70d5570cfc70ca470c4b70bf470b9c7,
        0x0b4670aef70a9970a43709ed7099870943708ef7089b70847707f4707a17074e,
        0x706fc706aa7065870607705b67056570515704c57047570425703d6703887033,
        0x9702eb7029d7025070203701b6701697011d700d1700857003a6ffef6ffa46ff,
        0x596ff0f6fec56fe7b6fe326fde96fda06fd586fd0f6fcc76fc806fc386fbf16f,
        0xbaa6fb646fb1d6fad76fa916fa4c6fa066f9c16f97c6f9386f8f46f8b06f86c6,
        0xf8286f7e56f7a26f75f6f71d6f6da6f6986f6566f6156f5d36f5926f5516f511,
        0x6f4d06f4906f4506f4106f3d16f3916f3526f3136f2d56f2966f2586f21a6f1d,
        0xc6f19f6f1626f1246f0e86f0ab6f06e6f0326eff66efba6ef7e6ef436ef086ee,
        0xcd6ee926ee576ee1d6ede26eda86ed6e6ed356ecfb6ecc26ec896ec506ec176e,
        0xbdf6eba66eb6e6eb366eafe6eac76ea8f6ea586ea216e9ea6e9b36e97d6e9466,
        0xe9106e8da6e8a46e86f6e8396e8046e7cf6e79a6e7656e7306e6fc6e6c76e693,
        0x6e65f6e62b6e5f86e5c46e5916e55e6e52b6e4f86e4c56e4936e4606e42e6e3f,
        0xc6e3ca6e3986e3676e3356e3046e2d36e2a26e2716e2406e2106e1df6e1af6e1,
        0x7f6e14f6e11f6e0ef6e0c06e0916e0616e0326e0036dfd46dfa66df776df496d,
        0xf1b6deec6debe6de916de636de356de086dddb6ddad6dd806dd536dd276dcfa6,
        0xdcce6dca16dc756dc496dc1d6dbf16dbc56db9a6db6e6db436db186daec6dac1,
        0x6da976da6c6da416da176d9ec6d9c26d9986d96e6d9446d91a6d8f16d8c76d89,
        0xe6d8756d84b6d8226d7fa6d7d16d7a86d77f6d7576d72f6d7066d6de6d6b66d6,
        0x8e6d6676d63f6d6176d5f06d5c86d5a16d57a6d5536d52c6d5056d4df6d4b86d,
        0x4926d46b6d4456d41f6d3f96d3d36d3ad6d3876d3626d33c6d3176d2f26d2cc6,
        0xd2a76d2826d25d6d2386d2146d1ef6d1cb6d1a66d1826d15e6d13a6d1166d0f2,
        0x6d0ce6d0aa6d0876d0636d0406d01c6cff96cfd66cfb36cf906cf6d6cf4b6cf2,
        0x86cf056cee36cec06ce9e6ce7c6ce5a6ce386ce166cdf46cdd36cdb16cd8f6cd,
        0x6e6cd4d6cd2b6cd0a6cce96ccc86cca76cc866cc666cc456cc246cc046cbe36c,
        0xbc36cba36cb836cb636cb436cb236cb036cae46cac46caa46ca856ca666ca466,
        0xca276ca086c9e96c9ca6c9ab6c98c6c96e6c94f6c9316c9126c8f46c8d66c8b7,
        0x6c8996c87b6c85d6c83f6c8226c8046c7e66c7c96c7ab6c78e6c7706c7536c73,
        0x66c7196c6fc6c6df6c6c26c6a56c6896c66c6c6506c6336c6176c5fa6c5de6c5,
        0xc26c5a66c58a6c56e6c5526c5366c51b6c4ff6c4e36c4c86c4ad6c4916c4766c,
        0x45b6c4406c4256c40a6c3ef6c3d46c3b96c39e6c3846c3696c34f6c3346c31a6,
        0xc3006c2e66c2cc6c2b16c2976c27e6c2646c24a6c2306c2176c1fd6c1e46c1ca,
        0x6c1b16c1986c17e6c1656c14c6c1336c11a6c1016c0e96c0d06c0b76c09f6c08,
        0x66c06e6c0556c03d6c0256c00c6bff46bfdc6bfc46bfac6bf956bf7d6bf656bf,
        0x4d6bf366bf1e6bf076beef6bed86bec16beaa6be926be7b6be646be4d6be376b,
        0xe206be096bdf26bddc6bdc56bdaf6bd986bd826bd6b6bd556bd3f6bd296bd136,
        0xbcfd6bce76bcd16bcbb6bca56bc906bc7a6bc656bc4f6bc3a6bc246bc0f6bbfa,
        0x6bbe56bbcf6bbba6bba56bb906bb7b6bb676bb526bb3d6bb296bb146baff6bae,
        0xb6bad76bac26baae6ba9a6ba866ba716ba5d6ba496ba356ba226ba0e6b9fa6b9,
        0xe66b9d36b9bf6b9ac6b9986b9856b9716b95e6b94b6b9386b9256b9126b8ff6b,
        0x8ec6b8d96b8c66b8b36b8a06b88e6b87b6b8696b8566b8446b8316b81f6b80d6,
        0xb7fb6b7e96b7d76b7c56b7b36b7a16b78f6b77d6b76b6b75a6b7486b7366b725,
        0x6b7136b7026b6f16b6df6b6ce6b6bd6b6ac6b69b6b68a6b6796b6686b6576b64,
        0x66b6366b6256b6146b6046b5f36b5e36b5d26b5c26b5b26b5a16b5916b5816b5,
        0x716b5616b5516b5416b5316b5226b5126b5026b4f26b4e36b4d36b4c46b4b46b,
        0x4a56b4966b4876b4776b4686b4596b44a6b43b6b42c6b41d6b40e6b4006b3f16,
        0xb3e26b3d46b3c56b3b76b3a86b39a6b38b6b37d6b36f6b3616b3526b3446b336,
        0x6b3286b31a6b30d6b2ff6b2f16b2e36b2d66b2c86b2ba6b2ad6b2a06b2926b28,
        0x56b2786b26a6b25d6b2506b2436b2366b2296b21c6b20f6b2026b1f66b1e96b1,
        0xdc6b1d06b1c36b1b76b1aa6b19e6b1916b1856b1796b16d6b1606b1546b1486b,
        0x13c6b1306b1256b1196b10d6b1016b0f66b0ea6b0de6b0d36b0c76b0bc6b0b16,
        0xb0a56b09a6b08f6b0846b0796b06e6b0636b0586b04d6b0426b0376b02d6b022,
        0x6b0176b00d6b0026aff86afed6afe36afd96afce6afc46afba6afb06afa66af9,
        0xc6af926af886af7e6af746af6b6af616af576af4e6af446af3b6af316af286af,
        0x1f6af156af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebc6aeb36a,
        0xeaa6aea26ae996ae916ae886ae806ae786ae6f6ae676ae5f6ae576ae4f6ae476,
        0xae3f6ae376ae2f6ae276ae1f6ae186ae106ae086ae016adf96adf26adeb6ade3,
        0x6addc6add56adce6adc76adbf6adb86adb26adab6ada46ad9d6ad966ad906ad8,
        0x96ad826ad7c6ad756ad6f6ad696ad626ad5c6ad566ad506ad4a6ad436ad3d6ad,
        0x386ad326ad2c6ad266ad206ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9f6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7b6ac776ac736ac706ac6c6ac686ac656ac626ac5e6ac5b6ac586ac556ac5,
        0x16ac4e6ac4b6ac486ac466ac436ac406ac3d6ac3b6ac386ac356ac336ac316ac,
        0x2e6ac2c6ac2a6ac276ac256ac236ac216ac1f6ac1d6ac1b6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753fb753f3753e6753d6753c1753a97538c7536c753487531f752f4752c,
        0x4752917525a75220751e2751a17515d75115750cb7507d7502d74fda74f8474f,
        0x2b74ed074e7274e1274db074d4c74ce574c7c74c1274ba674b3874ac874a5774,
        0x9e474970748fa748837480b74792747177469c74620745a374525744a6744277,
        0x43a774326742a574223741a17411f7409c7401973f9673f1373e8f73e0b73d87,
        0x73d0373c7f73bfb73b7773af373a6f739eb73967738e473860737dd7375a736d,
        0x773654735d273550734ce7344d733cc7334b732ca7324a731ca7314b730cc730,
        0x4d72fcf72f5172ed472e5772dda72d5e72ce372c6872bed72b7272af972a7f72,
        0xa067298e729167289e72827727b17273b726c572650725db72567724f4724817,
        0x240e7239c7232a722b972248721d872168720f97208a7201c71fae71f4071ed4,
        0x71e6771dfb71d9071d2571cba71c5071be771b7e71b1571aad71a45719de7197,
        0x771911718ab71845717e07177c71718716b471651715ee7158c7152a714c8714,
        0x6771407713a671347712e7712887122a711cc7116e71111710b47105770ffb70,
        0xf9f70f4470ee970e8f70e3470ddb70d8170d2870cd070c7770c2070bc870b717,
        0x0b1a70ac470a6e70a18709c37096e70919708c5708717081d707ca7077770725,
        0x706d3706817062f705de7058d7053d704ed7049d7044d703fe703af703607031,
        0x2702c47027670229701dc7018f70143700f7700ab7005f700146ffc96ff7e6ff,
        0x346feea6fea06fe576fe0d6fdc46fd7c6fd336fceb6fca36fc5c6fc156fbce6f,
        0xb876fb406fafa6fab46fa6e6fa296f9e46f99f6f95a6f9166f8d26f88e6f84a6,
        0xf8076f7c36f7806f73e6f6fb6f6b96f6776f6356f5f46f5b36f5726f5316f4f0,
        0x6f4b06f4706f4306f3f06f3b16f3726f3336f2f46f2b66f2776f2396f1fb6f1b,
        0xe6f1806f1436f1066f0c96f08d6f0506f0146efd86ef9c6ef616ef256eeea6ee,
        0xaf6ee746ee3a6edff6edc56ed8b6ed516ed186ecde6eca56ec6c6ec336ebfb6e,
        0xbc26eb8a6eb526eb1a6eae26eaab6ea736ea3c6ea056e9cf6e9986e9616e92b6,
        0xe8f56e8bf6e8896e8546e81e6e7e96e7b46e77f6e74a6e7166e6e16e6ad6e679,
        0x6e6456e6116e5de6e5aa6e5776e5446e5116e4de6e4ac6e4796e4476e4156e3e,
        0x36e3b16e37f6e34e6e31d6e2eb6e2ba6e2896e2596e2286e1f76e1c76e1976e1,
        0x676e1376e1076e0d86e0a86e0796e04a6e01b6dfec6dfbd6df8e6df606df326d,
        0xf036ded56dea86de7a6de4c6de1f6ddf16ddc46dd976dd6a6dd3d6dd106dce46,
        0xdcb76dc8b6dc5f6dc336dc076dbdb6dbaf6db846db586db2d6db026dad76daac,
        0x6da816da576da2c6da026d9d76d9ad6d9836d9596d92f6d9066d8dc6d8b36d88,
        0x96d8606d8376d80e6d7e56d7bc6d7946d76b6d7436d71a6d6f26d6ca6d6a26d6,
        0x7a6d6536d62b6d6046d5dc6d5b56d58e6d5676d5406d5196d4f26d4cb6d4a56d,
        0x47e6d4586d4326d40c6d3e66d3c06d39a6d3756d34f6d32a6d3046d2df6d2ba6,
        0xd2956d2706d24b6d2266d2016d1dd6d1b86d1946d1706d14c6d1286d1046d0e0,
        0x6d0bc6d0986d0756d0516d02e6d00b6cfe86cfc56cfa26cf7f6cf5c6cf396cf1,
        0x76cef46ced26ceaf6ce8d6ce6b6ce496ce276ce056cde36cdc26cda06cd7f6cd,
        0x5d6cd3c6cd1b6ccfa6ccd86ccb86cc976cc766cc556cc356cc146cbf46cbd36c,
        0xbb36cb936cb736cb536cb336cb136caf36cad46cab46ca956ca756ca566ca376,
        0xca186c9f96c9da6c9bb6c99c6c97d6c95e6c9406c9216c9036c8e56c8c66c8a8,
        0x6c88a6c86c6c84e6c8306c8136c7f56c7d76c7ba6c79d6c77f6c7626c7456c72,
        0x86c70a6c6ee6c6d16c6b46c6976c67a6c65e6c6416c6256c6096c5ec6c5d06c5,
        0xb46c5986c57c6c5606c5446c5286c50d6c4f16c4d66c4ba6c49f6c4846c4686c,
        0x44d6c4326c4176c3fc6c3e16c3c66c3ac6c3916c3776c35c6c3426c3276c30d6,
        0xc2f36c2d96c2be6c2a46c28b6c2716c2576c23d6c2236c20a6c1f06c1d76c1be,
        0x6c1a46c18b6c1726c1596c1406c1276c10e6c0f56c0dc6c0c46c0ab6c0926c07,
        0xa6c0616c0496c0316c0196c0006bfe86bfd06bfb86bfa06bf896bf716bf596bf,
        0x426bf2a6bf126befb6bee46becc6beb56be9e6be876be706be596be426be2b6b,
        0xe146bdfe6bde76bdd06bdba6bda36bd8d6bd776bd606bd4a6bd346bd1e6bd086,
        0xbcf26bcdc6bcc66bcb06bc9b6bc856bc6f6bc5a6bc446bc2f6bc1a6bc046bbef,
        0x6bbda6bbc56bbb06bb9b6bb866bb716bb5c6bb486bb336bb1e6bb0a6baf56bae,
        0x16bacc6bab86baa46ba906ba7b6ba676ba536ba3f6ba2c6ba186ba046b9f06b9,
        0xdd6b9c96b9b56b9a26b98e6b97b6b9686b9556b9416b92e6b91b6b9086b8f56b,
        0x8e26b8cf6b8bd6b8aa6b8976b8856b8726b85f6b84d6b83b6b8286b8166b8046,
        0xb7f26b7e06b7ce6b7bc6b7aa6b7986b7866b7746b7626b7516b73f6b72e6b71c,
        0x6b70b6b6f96b6e86b6d76b6c66b6b46b6a36b6926b6816b6706b6606b64f6b63,
        0xe6b62d6b61d6b60c6b5fb6b5eb6b5db6b5ca6b5ba6b5aa6b5996b5896b5796b5,
        0x696b5596b5496b5396b5296b51a6b50a6b4fa6b4eb6b4db6b4cc6b4bc6b4ad6b,
        0x49d6b48e6b47f6b4706b4616b4526b4436b4346b4256b4166b4076b3f86b3ea6,
        0xb3db6b3cc6b3be6b3af6b3a16b3936b3846b3766b3686b35a6b34b6b33d6b32f,
        0x6b3216b3146b3066b2f86b2ea6b2dc6b2cf6b2c16b2b46b2a66b2996b28b6b27,
        0xe6b2716b2646b2576b2496b23c6b22f6b2226b2166b2096b1fc6b1ef6b1e36b1,
        0xd66b1c96b1bd6b1b06b1a46b1986b18b6b17f6b1736b1676b15a6b14e6b1426b,
        0x1366b12b6b11f6b1136b1076b0fb6b0f06b0e46b0d96b0cd6b0c26b0b66b0ab6,
        0xb0a06b0956b0896b07e6b0736b0686b05d6b0526b0486b03d6b0326b0276b01d,
        0x6b0126b0076affd6aff36afe86afde6afd46afc96afbf6afb56afab6afa16af9,
        0x76af8d6af836af796af706af666af5c6af536af496af406af366af2d6af236af,
        0x1a6af116af086aefe6aef56aeec6aee36aeda6aed26aec96aec06aeb76aeaf6a,
        0xea66ae9d6ae956ae8c6ae846ae7c6ae736ae6b6ae636ae5b6ae536ae4b6ae436,
        0xae3b6ae336ae2b6ae236ae1c6ae146ae0c6ae056adfd6adf66adee6ade76ade0,
        0x6add86add16adca6adc36adbc6adb56adae6ada76ada06ad9a6ad936ad8c6ad8,
        0x66ad7f6ad796ad726ad6c6ad656ad5f6ad596ad536ad4d6ad466ad406ad3b6ad,
        0x356ad2f6ad296ad236ad1e6ad186ad126ad0d6ad076ad026acfc6acf76acf26a,
        0xced6ace86ace26acdd6acd86acd36accf6acca6acc56acc06acbc6acb76acb36,
        0xacae6acaa6aca56aca16ac9d6ac986ac946ac906ac8c6ac886ac846ac806ac7c,
        0x6ac796ac756ac716ac6e6ac6a6ac676ac636ac606ac5d6ac596ac566ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac416ac3f6ac3c6ac396ac376ac346ac326ac2f6ac,
        0x2d6ac2b6ac286ac266ac246ac226ac206ac1e6ac1c6ac1b6ac196ac176ac156a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac066ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 181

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
        checkHeight grid (reachTick 139 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 181 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 181 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 181 :=
    (Slice.join 142783
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 181 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 181 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 181 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P181
