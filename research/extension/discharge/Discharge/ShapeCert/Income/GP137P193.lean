import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783f6783d7783a47835e78304782997821a7818c780ee7804077f8377eb,
        0xb77de677d0677c1b77b2977a2d7792b778237771477601774eb773d0772b3771,
        0x937707376f5076e2d76d0976be676ac2769a07687e7675e7663d7651f7640376,
        0x2e8761cf760b875fa375e8f75d7f75c7075b6475a5a759527584d7574a756497,
        0x554b7544f753567525e7516a7507774f8774e9974dae74cc574bde74af974a17,
        0x74937748597477d746a3745cb744f5744227435074281741b3740e77401d73f5,
        0x573e8f73dcb73d0873c4773b8873acb73a0f739557389d737e6737317367d735,
        0xcc7351b7346c733bf7331273268731bf731177307072fcb72f2872e8572de472,
        0xd4472ca672c0872b6c72ad172a387299f7290872871727dc72748726b5726247,
        0x25937250372475723e77235b722cf72244721bb72132720aa7202371f9e71f19,
        0x71e9571e1271d8f71d0e71c8d71c0e71b8f71b1171a9371a177199b71921718a,
        0x77182d717b57173d716c671650715da71565714f17147e7140b7139971328712,
        0xb771247711d771169710fb7108d7102070fb470f4970ede70e7370e0970da070,
        0xd3870cd070c6870c0170b9b70b3570ad070a6b70a07709a370940708de7087c7,
        0x081a707b970759706f9706997063a705dc7057d70520704c3704667040a703ae,
        0x70353702f87029e70244701ea7019170138700e070088700316ffda6ff836ff2,
        0xd6fed76fe826fe2d6fdd96fd846fd316fcdd6fc8a6fc386fbe56fb936fb426fa,
        0xf16faa06fa4f6f9ff6f9b06f9606f9116f8c36f8746f8266f7d96f78b6f73e6f,
        0x6f26f6a56f6596f60d6f5c26f5776f52c6f4e26f4986f44e6f4046f3bb6f3726,
        0xf32a6f2e16f2996f2526f20a6f1c36f17c6f1366f0ef6f0a96f0646f01e6efd9,
        0x6ef946ef506ef0b6eec76ee836ee406edfc6edb96ed776ed346ecf26ecb06ec6,
        0xe6ec2c6ebeb6ebaa6eb696eb296eae96eaa96ea696ea296e9ea6e9ab6e96c6e9,
        0x2d6e8ef6e8b16e8736e8356e7f76e7ba6e77d6e7406e7046e6c76e68b6e64f6e,
        0x6136e5d86e59c6e5616e5266e4ec6e4b16e4776e43d6e4036e3c96e3906e3566,
        0xe31d6e2e46e2ac6e2736e23b6e2036e1cb6e1936e15b6e1246e0ed6e0b66e07f,
        0x6e0486e0126dfdc6dfa66df706df3a6df046decf6de9a6de656de306ddfb6ddc,
        0x76dd936dd5e6dd2a6dcf76dcc36dc906dc5c6dc296dbf66dbc36db916db5e6db,
        0x2c6dafa6dac86da966da646da336da016d9d06d99f6d96e6d93d6d90d6d8dc6d,
        0x8ac6d87c6d84c6d81c6d7ec6d7bd6d78d6d75e6d72f6d7006d6d16d6a26d6746,
        0xd6466d6176d5e96d5bb6d58d6d5606d5326d5056d4d76d4aa6d47d6d4506d424,
        0x6d3f76d3cb6d39e6d3726d3466d31a6d2ee6d2c36d2976d26c6d2406d2156d1e,
        0xa6d1bf6d1956d16a6d13f6d1156d0eb6d0c16d0976d06d6d0436d0196cff06cf,
        0xc66cf9d6cf746cf4b6cf226cef96ced06cea86ce7f6ce576ce2f6ce076cddf6c,
        0xdb76cd8f6cd676cd406cd186ccf16ccca6cca36cc7c6cc556cc2e6cc086cbe16,
        0xcbbb6cb946cb6e6cb486cb226cafc6cad66cab16ca8b6ca666ca406ca1b6c9f6,
        0x6c9d16c9ac6c9876c9626c93e6c9196c8f56c8d06c8ac6c8886c8646c8406c81,
        0xc6c7f96c7d56c7b16c78e6c76b6c7476c7246c7016c6de6c6bc6c6996c6766c6,
        0x546c6316c60f6c5ed6c5ca6c5a86c5866c5646c5436c5216c4ff6c4de6c4bc6c,
        0x49b6c47a6c4596c4386c4176c3f66c3d56c3b46c3946c3736c3536c3326c3126,
        0xc2f26c2d26c2b26c2926c2726c2526c2336c2136c1f46c1d46c1b56c1966c177,
        0x6c1586c1396c11a6c0fb6c0dc6c0be6c09f6c0816c0626c0446c0266c0086bfe,
        0xa6bfcc6bfae6bf906bf726bf556bf376bf1a6befc6bedf6bec26bea56be886be,
        0x6b6be4e6be316be146bdf86bddb6bdbe6bda26bd866bd696bd4d6bd316bd156b,
        0xcf96bcdd6bcc16bca56bc8a6bc6e6bc536bc376bc1c6bc006bbe56bbca6bbaf6,
        0xbb946bb796bb5e6bb436bb296bb0e6baf46bad96babf6baa46ba8a6ba706ba56,
        0x6ba3c6ba226ba086b9ee6b9d46b9ba6b9a16b9876b96e6b9546b93b6b9226b90,
        0x96b8ef6b8d66b8bd6b8a46b88c6b8736b85a6b8416b8296b8106b7f86b7e06b7,
        0xc76b7af6b7976b77f6b7676b74f6b7376b71f6b7076b6f06b6d86b6c06b6a96b,
        0x6916b67a6b6636b64c6b6346b61d6b6066b5ef6b5d86b5c16b5ab6b5946b57d6,
        0xb5676b5506b53a6b5236b50d6b4f76b4e16b4cb6b4b46b49e6b4896b4736b45d,
        0x6b4476b4316b41c6b4066b3f16b3db6b3c66b3b16b39b6b3866b3716b35c6b34,
        0x76b3326b31d6b3086b2f46b2df6b2ca6b2b66b2a16b28d6b2786b2646b2506b2,
        0x3c6b2286b2136b1ff6b1ec6b1d86b1c46b1b06b19c6b1896b1756b1626b14e6b,
        0x13b6b1276b1146b1016b0ee6b0da6b0c76b0b46b0a16b08f6b07c6b0696b0566,
        0xb0446b0316b01f6b00c6affa6afe76afd56afc36afb16af9e6af8c6af7a6af68,
        0x6af576af456af336af216af106aefe6aeec6aedb6aec96aeb86aea76ae966ae8,
        0x46ae736ae626ae516ae406ae2f6ae1e6ae0e6adfd6adec6addb6adcb6adba6ad,
        0xaa6ad996ad896ad796ad696ad586ad486ad386ad286ad186ad086acf86ace96a,
        0xcd96acc96acba6acaa6ac9a6ac8b6ac7c6ac6c6ac5d6ac4e6ac3f6ac2f6ac206,
        0xac116ac026abf36abe56abd66abc76abb86abaa6ab9b6ab8d6ab7e6ab706ab61,
        0x6ab536ab456ab376ab286ab1a6ab0c6aafe6aaf06aae26aad56aac76aab96aaa,
        0xc6aa9e6aa906aa836aa756aa686aa5b6aa4d6aa406aa336aa266aa196aa0c6a9,
        0xff6a9f26a9e56a9d86a9cc6a9bf6a9b26a9a66a9996a98d6a9806a9746a9686a,
        0x95b6a94f6a9436a9376a92b6a91f6a9136a9076a8fb6a8ef6a8e46a8d86a8cc6,
        0xa8c16a8b56a8aa6a89e6a8936a8886a87d6a8716a8666a85b6a8506a8456a83a,
        0x6a82f6a8256a81a6a80f6a8046a7fa6a7ef6a7e56a7da6a7d06a7c66a7bb6a7b,
        0x16a7a76a79d6a7936a7896a77f6a7756a76b6a7616a7576a74e6a7446a73a6a7,
        0x316a7276a71e6a7156a70b6a7026a6f96a6f06a6e76a6de6a6d56a6cc6a6c36a,
        0x6ba6a6b16a6a86a6a06a6976a68e6a6866a67d6a6756a66d6a6646a65c6a6546,
        0xa64c6a6446a63c6a6346a62c6a6246a61c6a6146a60d6a6056a5fd6a5f66a5ee,
        0x6a5e76a5df6a5d86a5d16a5ca6a5c26a5bb6a5b46a5ad6a5a66a59f6a5996a59,
        0x26a58b6a5846a57e6a5776a5716a56a6a5646a55e6a5576a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5216a51b6a5166a5106a50a6a5056a4ff6a4fa6a,
        0x4f56a4ef6a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4be6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a26a49e6a49a6a4956a4916a48d6a4896a4856a481,
        0x6a47d6a47a6a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fb783e6783be7838178331782ce78259781d37813d7809677fe177f1f77e5,
        0x077d7677c9077ba177aaa779ab778a67779a77689775757745c7734077222771,
        0x0276fe076ebd76d9a76c7676b5376a307690e767ed766cc765ad764907637476,
        0x25a761427602c75f1875e0675cf775be975ade759d5758cf757ca756c8755c97,
        0x54cc753d1752d9751e3750f074ffe74f0f74e2374d3974c5174b6b74a88749a6,
        0x748c7747ea7470f74636745607448b743b8742e8742197414c7408273fb973ef,
        0x273e2c73d6973ca773be773b2973a6d739b2738f9738417378b736d773624735,
        0x73734c37341573368732bd732137316a730c37301e72f7972ed672e3472d9472,
        0xcf572c5772bba72b1e72a84729eb72953728bc7282772792726ff7266c725db7,
        0x254b724bc7242e723a17231472289721ff72176720ee7206771fe071f5b71ed6,
        0x71e5371dd071d4e71ccd71c4d71bce71b4f71ad271a55719d97195e718e37186,
        0xa717f171779717017168b71615715a07152b714b771444713d271360712ef712,
        0x7f7120f711a071132710c47105770fea70f7e70f1370ea870e3e70dd570d6c70,
        0xd0370c9c70c3570bce70b6870b0270a9d70a39709d5709727090f708ad7084b7,
        0x07ea7078970729706c97066a7060b705ac7054f704f17049470438703dc70380,
        0x70325702cb7027070217701bd701657010c700b47005d700056ffaf6ff586ff0,
        0x26fead6fe586fe036fdae6fd5a6fd076fcb46fc616fc0e6fbbc6fb6b6fb196fa,
        0xc86fa786fa276f9d76f9886f9396f8ea6f89b6f84d6f7ff6f7b26f7656f7186f,
        0x6cb6f67f6f6336f5e86f59d6f5526f5076f4bd6f4736f4296f3e06f3976f34e6,
        0xf3066f2bd6f2766f22e6f1e76f1a06f1596f1136f0cc6f0876f0416effc6efb7,
        0x6ef726ef2d6eee96eea56ee616ee1e6eddb6ed986ed556ed136ecd16ec8f6ec4,
        0xd6ec0c6ebcb6eb8a6eb496eb096eac96ea896ea496ea096e9ca6e98b6e94c6e9,
        0x0e6e8d06e8926e8546e8166e7d96e79b6e75f6e7226e6e56e6a96e66d6e6316e,
        0x5f56e5ba6e57f6e5446e5096e4ce6e4946e45a6e4206e3e66e3ac6e3736e33a6,
        0xe3016e2c86e28f6e2576e21f6e1e76e1af6e1776e1406e1086e0d16e09a6e064,
        0x6e02d6dff76dfc16df8b6df556df1f6deea6deb46de7f6de4a6de166dde16dda,
        0xd6dd786dd446dd106dcdd6dca96dc766dc436dc106dbdd6dbaa6db776db456db,
        0x136dae16daaf6da7d6da4b6da1a6d9e96d9b76d9866d9566d9256d8f46d8c46d,
        0x8946d8646d8346d8046d7d46d7a56d7766d7466d7176d6e86d6ba6d68b6d65d6,
        0xd62e6d6006d5d26d5a46d5766d5496d51b6d4ee6d4c16d4946d4676d43a6d40d,
        0x6d3e16d3b46d3886d35c6d3306d3046d2d86d2ad6d2816d2566d22b6d2006d1d,
        0x56d1aa6d17f6d1556d12a6d1006d0d66d0ac6d0826d0586d02e6d0046cfdb6cf,
        0xb26cf886cf5f6cf366cf0d6cee56cebc6ce946ce6b6ce436ce1b6cdf36cdcb6c,
        0xda36cd7b6cd546cd2c6cd056ccdd6ccb66cc8f6cc686cc426cc1b6cbf46cbce6,
        0xcba76cb816cb5b6cb356cb0f6cae96cac36ca9e6ca786ca536ca2e6ca086c9e3,
        0x6c9be6c9996c9756c9506c92b6c9076c8e36c8be6c89a6c8766c8526c82e6c80,
        0xa6c7e76c7c36c7a06c77c6c7596c7366c7136c6f06c6cd6c6aa6c6876c6656c6,
        0x426c6206c5fe6c5db6c5b96c5976c5756c5546c5326c5106c4ef6c4cd6c4ac6c,
        0x48a6c4696c4486c4276c4066c3e56c3c56c3a46c3836c3636c3436c3226c3026,
        0xc2e26c2c26c2a26c2826c2626c2436c2236c2046c1e46c1c56c1a66c1866c167,
        0x6c1486c1296c10b6c0ec6c0cd6c0af6c0906c0726c0536c0356c0176bff96bfd,
        0xb6bfbd6bf9f6bf816bf646bf466bf296bf0b6beee6bed16beb36be966be796be,
        0x5c6be3f6be236be066bde96bdcd6bdb06bd946bd776bd5b6bd3f6bd236bd076b,
        0xceb6bccf6bcb36bc986bc7c6bc606bc456bc296bc0e6bbf36bbd86bbbd6bba26,
        0xbb876bb6c6bb516bb366bb1b6bb016bae66bacc6bab16ba976ba7d6ba636ba49,
        0x6ba2f6ba156b9fb6b9e16b9c76b9ae6b9946b97b6b9616b9486b92e6b9156b8f,
        0xc6b8e36b8ca6b8b16b8986b87f6b8666b84e6b8356b81d6b8046b7ec6b7d36b7,
        0xbb6b7a36b78b6b7736b75b6b7436b72b6b7136b6fb6b6e46b6cc6b6b56b69d6b,
        0x6866b66e6b6576b6406b6296b6126b5fb6b5e46b5cd6b5b66b59f6b5896b5726,
        0xb55c6b5456b52f6b5186b5026b4ec6b4d66b4c06b4a96b4946b47e6b4686b452,
        0x6b43c6b4276b4116b3fb6b3e66b3d16b3bb6b3a66b3916b37c6b3676b3526b33,
        0xd6b3286b3136b2fe6b2e96b2d56b2c06b2ac6b2976b2836b26e6b25a6b2466b2,
        0x326b21e6b2096b1f56b1e26b1ce6b1ba6b1a66b1926b17f6b16b6b1586b1446b,
        0x1316b11e6b10a6b0f76b0e46b0d16b0be6b0ab6b0986b0856b0726b0606b04d6,
        0xb03a6b0286b0156b0036aff06afde6afcc6afba6afa86af956af836af716af5f,
        0x6af4e6af3c6af2a6af186af076aef56aee46aed26aec16aeaf6ae9e6ae8d6ae7,
        0xc6ae6b6ae5a6ae496ae386ae276ae166ae056adf46ade46add36adc36adb26ad,
        0xa26ad916ad816ad716ad606ad506ad406ad306ad206ad106ad006acf16ace16a,
        0xcd16acc16acb26aca26ac936ac836ac746ac656ac556ac466ac376ac286ac196,
        0xac0a6abfb6abec6abdd6abce6abc06abb16aba26ab946ab856ab776ab686ab5a,
        0x6ab4c6ab3e6ab2f6ab216ab136ab056aaf76aae96aadc6aace6aac06aab26aaa,
        0x56aa976aa8a6aa7c6aa6f6aa616aa546aa476aa3a6aa2c6aa1f6aa126aa056a9,
        0xf86a9ec6a9df6a9d26a9c56a9b96a9ac6a99f6a9936a9866a97a6a96e6a9616a,
        0x9556a9496a93d6a9316a9256a9196a90d6a9016a8f56a8ea6a8de6a8d26a8c76,
        0xa8bb6a8b06a8a46a8996a88d6a8826a8776a86c6a8616a8566a84b6a8406a835,
        0x6a82a6a81f6a8146a80a6a7ff6a7f56a7ea6a7e06a7d56a7cb6a7c06a7b66a7a,
        0xc6a7a26a7986a78e6a7846a77a6a7706a7666a75c6a7536a7496a73f6a7366a7,
        0x2c6a7236a7196a7106a7076a6fd6a6f46a6eb6a6e26a6d96a6d06a6c76a6be6a,
        0x6b56a6ad6a6a46a69b6a6936a68a6a6826a6796a6716a6696a6606a6586a6506,
        0xa6486a6406a6386a6306a6286a6206a6186a6106a6096a6016a5fa6a5f26a5eb,
        0x6a5e36a5dc6a5d56a5cd6a5c66a5bf6a5b86a5b16a5aa6a5a36a59c6a5956a58,
        0xe6a5886a5816a57b6a5746a56e6a5676a5616a55a6a5546a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51e6a5186a5136a50d6a5086a5026a4fd6a4f76a,
        0x4f26a4ed6a4e86a4e26a4dd6a4d86a4d36a4ce6a4c96a4c56a4c06a4bb6a4b76,
        0xa4b26a4ad6a4a96a4a56a4a06a49c6a4986a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 193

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
        checkHeight grid (reachTick 137 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 193 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 193 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 193 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 193 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 193 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 193 :=
    (Slice.join 140735
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 137 193 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P193
