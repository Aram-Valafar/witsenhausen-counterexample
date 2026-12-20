import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbc57bb177b9fe7b8847b6b77b4ae7b2667affb7ad737aad77a82e7a58,
        0x67a2dd7a03779d9879b067987e79604793977913678ee478ca178a6b78840786,
        0x2478416782137801c77e3077c5077a7c778b2776f17753c7738e771ea7704f76,
        0xebc76d3276baf76a34768c076753765ed7648d76334761e17609475f4c75e0a7,
        0x5ccd75b9675a64759367580d756e9755c9754ae7539675284751747506974f61,
        0x74e5d74d5d74c6074b6674a707497c7488d7479f746b5745ce744ea744087432,
        0x97424d741737409c73fc773ef473e2473d5673c8b73bc173afa73a3573972738,
        0xb1737f27373473679735c073508734527339e732ec7323b7318c730de7303372,
        0xf8872edf72e3872d9372cee72c4b72baa72b0a72a6b729ce7293272897727fd7,
        0x2765726ce72638725a4725107247e723ed7235d722ce72240721b3721287209d,
        0x7201471f8b71f0371e7d71df771d7271cef71c6c71bea71b6971ae971a69719e,
        0xb7196d718f171875717fa7177f717067168d716157159e71528714b37143e713,
        0xca71356712e471272712007119071120710b17104270fd470f6770efa70e8f70,
        0xe2370db970d4e70ce570c7c70c1470bac70b4570adf70a7970a13709ae7094a7,
        0x08e67088370821707be7075d706fc7069b7063b705dc7057d7051e704c070462,
        0x70405703a97034d702f1702967023b701e1701877012d700d47007c700246ffc,
        0xc6ff756ff1e6fec76fe726fe1c6fdc76fd726fd1e6fcca6fc766fc236fbd06fb,
        0x7d6fb2b6fada6fa886fa386f9e76f9976f9476f8f76f8a86f8596f80b6f7bd6f,
        0x76f6f7226f6d56f6886f63b6f5ef6f5a46f5586f50d6f4c26f4786f42e6f3e46,
        0xf39a6f3516f3086f2c06f2776f22f6f1e86f1a06f1596f1126f0cc6f0856f03f,
        0x6effa6efb46ef6f6ef2a6eee66eea16ee5d6ee196edd66ed936ed506ed0d6ecc,
        0xa6ec886ec466ec056ebc36eb826eb416eb006eac06ea7f6ea406ea006e9c06e9,
        0x816e9426e9036e8c56e8866e8486e80a6e7cd6e78f6e7526e7156e6d86e69c6e,
        0x6606e6236e5e86e5ac6e5706e5356e4fa6e4bf6e4856e44a6e4106e3d66e39c6,
        0xe3636e3296e2f06e2b76e27e6e2466e20d6e1d56e19d6e1656e12e6e0f66e0bf,
        0x6e0886e0516e01b6dfe46dfae6df786df426df0c6ded66dea16de6c6de376de0,
        0x26ddcd6dd996dd646dd306dcfc6dcc86dc946dc616dc2e6dbfa6dbc76db956db,
        0x626db2f6dafd6dacb6da996da676da356da046d9d26d9a16d9706d93f6d90e6d,
        0x8de6d8ad6d87d6d84d6d81d6d7ed6d7bd6d78e6d75e6d72f6d7006d6d16d6a26,
        0xd6736d6456d6176d5e86d5ba6d58c6d55e6d5316d5036d4d66d4a96d47b6d44e,
        0x6d4226d3f56d3c86d39c6d36f6d3436d3176d2eb6d2c06d2946d2686d23d6d21,
        0x26d1e76d1bc6d1916d1666d13b6d1116d0e66d0bc6d0926d0686d03e6d0146cf,
        0xeb6cfc16cf986cf6f6cf466cf1d6cef46cecb6cea26ce7a6ce516ce296ce016c,
        0xdd96cdb16cd896cd616cd396cd126cceb6ccc36cc9c6cc756cc4e6cc276cc016,
        0xcbda6cbb36cb8d6cb676cb416cb1b6caf56cacf6caa96ca836ca5e6ca386ca13,
        0x6c9ee6c9c96c9a46c97f6c95a6c9356c9116c8ec6c8c86c8a46c8806c85b6c83,
        0x76c8146c7f06c7cc6c7a96c7856c7626c73e6c71b6c6f86c6d56c6b26c6906c6,
        0x6d6c64a6c6286c6056c5e36c5c16c59f6c57d6c55b6c5396c5176c4f66c4d46c,
        0x4b26c4916c4706c44f6c42e6c40d6c3ec6c3cb6c3aa6c3896c3696c3486c3286,
        0xc3086c2e86c2c76c2a76c2876c2686c2486c2286c2096c1e96c1ca6c1aa6c18b,
        0x6c16c6c14d6c12e6c10f6c0f06c0d26c0b36c0946c0766c0576c0396c01b6bff,
        0xd6bfdf6bfc16bfa36bf856bf676bf4a6bf2c6bf0f6bef16bed46beb76be996be,
        0x7c6be5f6be426be256be096bdec6bdcf6bdb36bd966bd7a6bd5e6bd416bd256b,
        0xd096bced6bcd16bcb56bc9a6bc7e6bc626bc476bc2b6bc106bbf56bbd96bbbe6,
        0xbba36bb886bb6d6bb526bb386bb1d6bb026bae86bacd6bab36ba986ba7e6ba64,
        0x6ba4a6ba306ba166b9fc6b9e26b9c86b9ae6b9956b97b6b9626b9486b92f6b91,
        0x66b8fc6b8e36b8ca6b8b16b8986b87f6b8676b84e6b8356b81d6b8046b7ec6b7,
        0xd36b7bb6b7a36b78b6b7736b75a6b7436b72b6b7136b6fb6b6e36b6cc6b6b46b,
        0x69d6b6856b66e6b6576b63f6b6286b6116b5fa6b5e36b5cc6b5b56b59f6b5886,
        0xb5716b55b6b5446b52e6b5176b5016b4eb6b4d46b4be6b4a86b4926b47c6b466,
        0x6b4516b43b6b4256b4106b3fa6b3e56b3cf6b3ba6b3a46b38f6b37a6b3656b35,
        0x06b33b6b3266b3116b2fc6b2e86b2d36b2be6b2aa6b2956b2816b26c6b2586b2,
        0x446b2306b21c6b2076b1f36b1e06b1cc6b1b86b1a46b1906b17d6b1696b1566b,
        0x1426b12f6b11b6b1086b0f56b0e26b0cf6b0bc6b0a96b0966b0836b0706b05d6,
        0xb04b6b0386b0256b0136b0006afee6afdc6afc96afb76afa56af936af816af6f,
        0x6af5d6af4b6af396af276af166af046aef26aee16aecf6aebe6aead6ae9b6ae8,
        0xa6ae796ae686ae576ae466ae356ae246ae136ae026adf16ade16add06adc06ad,
        0xaf6ad9f6ad8e6ad7e6ad6e6ad5d6ad4d6ad3d6ad2d6ad1d6ad0d6acfd6aced6a,
        0xcde6acce6acbe6acaf6ac9f6ac906ac806ac716ac616ac526ac436ac346ac256,
        0xac166ac076abf86abe96abda6abcb6abbc6abae6ab9f6ab916ab826ab746ab65,
        0x6ab576ab496ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad86aaca6aabd6aaa,
        0xf6aaa16aa946aa866aa796aa6b6aa5e6aa516aa436aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9db6a9cf6a9c26a9b56a9a96a99c6a9906a9836a9776a96a6a,
        0x95e6a9526a9466a93a6a92d6a9216a9166a90a6a8fe6a8f26a8e66a8da6a8cf6,
        0xa8c36a8b86a8ac6a8a16a8956a88a6a87f6a8746a8686a85d6a8526a8476a83c,
        0x6a8316a8276a81c6a8116a8066a7fc6a7f16a7e76a7dc6a7d26a7c76a7bd6a7b,
        0x36a7a96a79f6a7946a78a6a7806a7776a76d6a7636a7596a74f6a7466a73c6a7,
        0x336a7296a7206a7166a70d6a7046a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6aa6a6a16a6986a6906a6876a67f6a6766a66e6a6666a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60e6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5cb6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x36a58c6a5856a57f6a5786a5716a56b6a5656a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5116a50b6a5056a5006a4fb6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ac6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4426a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbe37bb6e7ba897b93f7b79a7b5ae7b3847b12b7aeb17ac1e7a97b7a6d37a42,
        0xa7a18379ee179c49799bc7973b794c8792617900878dbe78b81789517872e785,
        0x19783107811477f2377d3d77b6377994777cf7761477462772ba7711a76f8476,
        0xdf576c6f76aef76978768087669e7653b763df762897613975fee75eaa75d6a7,
        0x5c3075afc759cc758a07577a756587553a754217530c751fb750ee74fe474ede,
        0x74ddc74cdd74be274aea749f574904748157472a746417455b7447874398742b,
        0xa741df741077403173f5d73e8c73dbd73cf073c2673b5d73a97739d373911738,
        0x5173793736d67361c73563734ad733f87334473293731e3731357308872fdd72,
        0xf3372e8c72de572d4072c9c72bfa72b5a72aba72a1c7297f728e47284a727b17,
        0x271972683725ee7255a724c772435723a57231572287721fa7216d720e272058,
        0x71fcf71f4771ec071e3a71db471d3071cad71c2a71ba971b2871aa971a2a719a,
        0xc7192f718b271837717bc71743716ca71651715da71563714ed7147871403713,
        0x907131d712aa71239711c871158710e8710797100b70f9e70f3170ec470e5970,
        0xdee70d8370d1a70cb070c4870be070b7870b1270aab70a46709e17097c709187,
        0x08b570852707ef7078e7072c706cb7066b7060b705ac7054d704ef7049170434,
        0x703d77037b7031f702c3702687020e701b47015a70101700a8700506fff86ffa,
        0x06ff496fef36fe9c6fe476fdf16fd9c6fd486fcf36fca06fc4c6fbf96fba76fb,
        0x546fb036fab16fa606fa0f6f9bf6f96f6f91f6f8d06f8816f8326f7e46f7966f,
        0x7486f6fb6f6ae6f6626f6156f5c96f57e6f5336f4e86f49d6f4536f4096f3bf6,
        0xf3766f32d6f2e46f29b6f2536f20b6f1c46f17c6f1356f0ef6f0a86f0626f01c,
        0x6efd76ef926ef4d6ef086eec36ee7f6ee3b6edf86edb46ed716ed2e6ecec6eca,
        0x96ec676ec256ebe46eba26eb616eb206eae06eaa06ea5f6ea206e9e06e9a16e9,
        0x616e9236e8e46e8a56e8676e8296e7eb6e7ae6e7716e7346e6f76e6ba6e67e6e,
        0x6416e6056e5ca6e58e6e5536e5186e4dd6e4a26e4686e42d6e3f36e3b96e3806,
        0xe3466e30d6e2d46e29b6e2626e22a6e1f16e1b96e1816e14a6e1126e0db6e0a4,
        0x6e06d6e0366dfff6dfc96df936df5d6df276def16debc6de866de516de1c6dde,
        0x76ddb36dd7e6dd4a6dd166dce26dcae6dc7b6dc476dc146dbe16dbae6db7b6db,
        0x496db166dae46dab26da806da4e6da1c6d9eb6d9ba6d9896d9586d9276d8f66d,
        0x8c56d8956d8656d8356d8056d7d56d7a56d7766d7476d7176d6e86d6ba6d68b6,
        0xd65c6d62e6d5ff6d5d16d5a36d5756d5486d51a6d4ec6d4bf6d4926d4656d438,
        0x6d40b6d3df6d3b26d3866d3596d32d6d3016d2d56d2aa6d27e6d2536d2276d1f,
        0xc6d1d16d1a66d17b6d1516d1266d0fc6d0d16d0a76d07d6d0536d0296d0006cf,
        0xd66cfad6cf836cf5a6cf316cf086cedf6ceb66ce8e6ce656ce3d6ce156cded6c,
        0xdc56cd9d6cd756cd4d6cd266ccfe6ccd76ccb06cc896cc626cc3b6cc146cbed6,
        0xcbc76cba06cb7a6cb546cb2e6cb086cae26cabc6ca966ca716ca4b6ca266ca00,
        0x6c9db6c9b66c9916c96c6c9486c9236c8ff6c8da6c8b66c8926c86d6c8496c82,
        0x66c8026c7de6c7ba6c7976c7736c7506c72d6c70a6c6e76c6c46c6a16c67e6c6,
        0x5c6c6396c6176c5f46c5d26c5b06c58e6c56c6c54a6c5286c5066c4e56c4c36c,
        0x4a26c4806c45f6c43e6c41d6c3fc6c3db6c3ba6c39a6c3796c3596c3386c3186,
        0xc2f86c2d76c2b76c2976c2786c2586c2386c2186c1f96c1d96c1ba6c19b6c17c,
        0x6c15c6c13d6c11e6c1006c0e16c0c26c0a46c0856c0676c0486c02a6c00c6bfe,
        0xe6bfd06bfb26bf946bf766bf586bf3b6bf1d6bf006bee26bec56bea86be8b6be,
        0x6e6be516be346be176bdfa6bdde6bdc16bda56bd886bd6c6bd506bd336bd176b,
        0xcfb6bcdf6bcc36bca86bc8c6bc706bc556bc396bc1e6bc026bbe76bbcc6bbb16,
        0xbb966bb7b6bb606bb456bb2a6bb0f6baf56bada6bac06baa56ba8b6ba716ba57,
        0x6ba3d6ba236ba096b9ef6b9d56b9bb6b9a26b9886b96e6b9556b93c6b9226b90,
        0x96b8f06b8d76b8be6b8a56b88c6b8736b85a6b8426b8296b8106b7f86b7e06b7,
        0xc76b7af6b7976b77f6b7676b74f6b7376b71f6b7076b6ef6b6d86b6c06b6a86b,
        0x6916b67a6b6626b64b6b6346b61d6b6066b5ef6b5d86b5c16b5aa6b5936b57c6,
        0xb5666b54f6b5396b5226b50c6b4f66b4e06b4c96b4b36b49d6b4876b4716b45c,
        0x6b4466b4306b41a6b4056b3ef6b3da6b3c46b3af6b39a6b3856b3706b35a6b34,
        0x56b3306b31c6b3076b2f26b2dd6b2c96b2b46b29f6b28b6b2776b2626b24e6b2,
        0x3a6b2266b2126b1fd6b1e96b1d66b1c26b1ae6b19a6b1876b1736b15f6b14c6b,
        0x1386b1256b1126b0fe6b0eb6b0d86b0c56b0b26b09f6b08c6b0796b0676b0546,
        0xb0416b02f6b01c6b00a6aff76afe56afd26afc06afae6af9c6af8a6af786af66,
        0x6af546af426af306af1f6af0d6aefb6aeea6aed86aec76aeb56aea46ae936ae8,
        0x26ae706ae5f6ae4e6ae3d6ae2c6ae1b6ae0b6adfa6ade96add96adc86adb76ad,
        0xa76ad966ad866ad766ad666ad556ad456ad356ad256ad156ad056acf56ace66a,
        0xcd66acc66acb66aca76ac976ac886ac786ac696ac5a6ac4b6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd36abc46abb56aba66ab986ab896ab7b6ab6c6ab5e,
        0x6ab506ab416ab336ab256ab176ab096aafb6aaed6aadf6aad16aac46aab66aaa,
        0x86aa9b6aa8d6aa806aa726aa656aa576aa4a6aa3d6aa306aa236aa166aa086a9,
        0xfc6a9ef6a9e26a9d56a9c86a9bc6a9af6a9a26a9966a9896a97d6a9716a9646a,
        0x9586a94c6a9406a9346a9276a91b6a9106a9046a8f86a8ec6a8e06a8d56a8c96,
        0xa8bd6a8b26a8a76a89b6a8906a8846a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8166a80c6a8016a7f76a7ec6a7e16a7d76a7cd6a7c26a7b86a7a,
        0xe6a7a46a79a6a78f6a7856a77c6a7726a7686a75e6a7546a74b6a7416a7376a7,
        0x2e6a7246a71b6a7126a7086a6ff6a6f66a6ed6a6e36a6da6a6d16a6c96a6c06a,
        0x6b76a6ae6a6a56a69d6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fb6a5f36a5ec,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5896a5826a57b6a5756a56e6a5686a5616a55b6a5556a54f6a5486a5426a5,
        0x3c6a5366a5306a52a6a5256a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f36a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48b6a4876a4836a480,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 207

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
        checkHeight grid (reachTick 137 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 207 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 207 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 207 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P207
