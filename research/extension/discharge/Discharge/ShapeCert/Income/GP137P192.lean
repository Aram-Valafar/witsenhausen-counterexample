import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ff777fdc77faf77f7077f2077ec177e5077dd177d4377ca777bfe77b4,
        0xa77a8a779bf778e97780c777277763b775487744f77352772507714b7704176f,
        0x3676e2876d1876c0776af5769e2768d0767bd766aa7659976487763767626776,
        0x1597604c75f4175e3775d2f75c2975b2475a217592075822757257562b755327,
        0x543b7534775255751647507674f8a74ea074db874cd374bef74b0e74a2e74951,
        0x748757479c746c4745ef7451b7444a7437a742ac741e0741167404e73f8773ec,
        0x273dff73d3e73c7e73bc073b0473a4973990738d9738237376f736bc7360a735,
        0x5b734ac733ff73354732aa732017315a730b47300f72f6c72eca72e2972d8972,
        0xceb72c4e72bb272b1772a7e729e67294e728b8728237278f726fd7266b725da7,
        0x254b724bc7242f723a2723177228c722027217a720f27206b71fe571f6071edc,
        0x71e5971dd771d5571cd571c5571bd671b5871adb71a5e719e271967718ed7187,
        0x4717fb717837170c7169671620715ab71537714c371451713de7136d712fc712,
        0x8c7121c711ad7113f710d27106570ff870f8d70f2170eb770e4d70de470d7b70,
        0xd1370cab70c4470bdd70b7870b1270aad70a49709e5709827091f708bd7085b7,
        0x07fa7079970739706da7067a7061c705bd7056070502704a570449703ed70392,
        0x70337702dc7028270228701cf701767011e700c67006e700176ffc06ff6a6ff1,
        0x46febf6fe6a6fe156fdc06fd6c6fd196fcc66fc736fc206fbce6fb7d6fb2b6fa,
        0xda6fa8a6fa3a6f9ea6f99a6f94b6f8fc6f8ae6f85f6f8126f7c46f7776f72a6f,
        0x6de6f6926f6466f5fa6f5af6f5646f5196f4cf6f4856f43c6f3f26f3a96f3606,
        0xf3186f2d06f2886f2406f1f96f1b26f16b6f1256f0df6f0996f0536f00e6efc9,
        0x6ef846ef406eefb6eeb76ee746ee306eded6edaa6ed686ed256ece36eca16ec5,
        0xf6ec1e6ebdd6eb9c6eb5b6eb1b6eadb6ea9b6ea5b6ea1b6e9dc6e99d6e95e6e9,
        0x206e8e26e8a36e8666e8286e7eb6e7ad6e7706e7346e6f76e6bb6e67f6e6436e,
        0x6076e5cc6e5906e5556e51a6e4e06e4a56e46b6e4316e3f76e3be6e3846e34b6,
        0xe3126e2d96e2a16e2686e2306e1f86e1c06e1886e1516e11a6e0e26e0ac6e075,
        0x6e03e6e0086dfd26df9c6df666df306defb6dec56de906de5b6de276ddf26ddb,
        0xe6dd896dd556dd216dcee6dcba6dc876dc536dc206dbed6dbbb6db886db556db,
        0x236daf16dabf6da8d6da5c6da2a6d9f96d9c86d9976d9666d9356d9056d8d46d,
        0x8a46d8746d8446d8146d7e46d7b56d7866d7566d7276d6f86d6ca6d69b6d66d6,
        0xd63e6d6106d5e26d5b46d5866d5596d52b6d4fe6d4d06d4a36d4766d44a6d41d,
        0x6d3f06d3c46d3986d36c6d33f6d3146d2e86d2bc6d2916d2656d23a6d20f6d1e,
        0x46d1b96d18e6d1646d1396d10f6d0e56d0bb6d0916d0676d03d6d0136cfea6cf,
        0xc16cf976cf6e6cf456cf1c6cef36cecb6cea26ce7a6ce516ce296ce016cdd96c,
        0xdb16cd8a6cd626cd3b6cd136ccec6ccc56cc9e6cc776cc506cc296cc026cbdc6,
        0xcbb66cb8f6cb696cb436cb1d6caf76cad16caac6ca866ca616ca3b6ca166c9f1,
        0x6c9cc6c9a76c9826c95e6c9396c9156c8f06c8cc6c8a86c8846c8606c83c6c81,
        0x86c7f46c7d16c7ad6c78a6c7666c7436c7206c6fd6c6da6c6b76c6956c6726c6,
        0x506c62d6c60b6c5e96c5c66c5a46c5826c5616c53f6c51d6c4fc6c4da6c4b96c,
        0x4976c4766c4556c4346c4136c3f26c3d16c3b16c3906c3706c34f6c32f6c30f6,
        0xc2ef6c2ce6c2ae6c28f6c26f6c24f6c22f6c2106c1f16c1d16c1b26c1936c174,
        0x6c1556c1366c1176c0f86c0d96c0bb6c09c6c07e6c05f6c0416c0236c0056bfe,
        0x76bfc96bfab6bf8d6bf706bf526bf346bf176befa6bedc6bebf6bea26be856be,
        0x686be4b6be2e6be116bdf56bdd86bdbc6bd9f6bd836bd676bd4a6bd2e6bd126b,
        0xcf66bcda6bcbf6bca36bc876bc6c6bc506bc356bc196bbfe6bbe36bbc86bbad6,
        0xbb926bb776bb5c6bb416bb266bb0c6baf16bad76babc6baa26ba886ba6e6ba53,
        0x6ba396ba1f6ba066b9ec6b9d26b9b86b99f6b9856b96c6b9526b9396b9206b90,
        0x66b8ed6b8d46b8bb6b8a26b88a6b8716b8586b83f6b8276b80e6b7f66b7de6b7,
        0xc56b7ad6b7956b77d6b7656b74d6b7356b71d6b7056b6ee6b6d66b6bf6b6a76b,
        0x6906b6786b6616b64a6b6336b61c6b6046b5ee6b5d76b5c06b5a96b5926b57c6,
        0xb5656b54f6b5386b5226b50c6b4f56b4df6b4c96b4b36b49d6b4876b4716b45b,
        0x6b4466b4306b41a6b4056b3ef6b3da6b3c46b3af6b39a6b3856b3706b35b6b34,
        0x66b3316b31c6b3076b2f26b2de6b2c96b2b46b2a06b28c6b2776b2636b24f6b2,
        0x3a6b2266b2126b1fe6b1ea6b1d66b1c36b1af6b19b6b1876b1746b1606b14d6b,
        0x1396b1266b1136b1006b0ec6b0d96b0c66b0b36b0a06b08d6b07b6b0686b0556,
        0xb0436b0306b01d6b00b6aff96afe66afd46afc26afb06af9d6af8b6af796af67,
        0x6af566af446af326af206af0f6aefd6aeeb6aeda6aec96aeb76aea66ae956ae8,
        0x36ae726ae616ae506ae3f6ae2e6ae1d6ae0d6adfc6adeb6addb6adca6adb96ad,
        0xa96ad996ad886ad786ad686ad586ad476ad376ad276ad176ad086acf86ace86a,
        0xcd86acc86acb96aca96ac9a6ac8a6ac7b6ac6c6ac5c6ac4d6ac3e6ac2f6ac206,
        0xac116ac026abf36abe46abd56abc66abb86aba96ab9a6ab8c6ab7d6ab6f6ab61,
        0x6ab526ab446ab366ab286ab1a6ab0c6aafe6aaf06aae26aad46aac66aab96aaa,
        0xb6aa9d6aa906aa826aa756aa676aa5a6aa4d6aa406aa336aa256aa186aa0b6a9,
        0xfe6a9f16a9e56a9d86a9cb6a9be6a9b26a9a56a9996a98c6a9806a9736a9676a,
        0x95b6a94f6a9436a9366a92a6a91e6a9126a9076a8fb6a8ef6a8e36a8d86a8cc6,
        0xa8c06a8b56a8a96a89e6a8936a8876a87c6a8716a8666a85b6a8506a8456a83a,
        0x6a82f6a8246a8196a80f6a8046a7f96a7ef6a7e46a7da6a7d06a7c56a7bb6a7b,
        0x16a7a76a79c6a7926a7886a77e6a7756a76b6a7616a7576a74d6a7446a73a6a7,
        0x316a7276a71e6a7146a70b6a7026a6f96a6ef6a6e66a6dd6a6d46a6cb6a6c26a,
        0x6ba6a6b16a6a86a69f6a6976a68e6a6866a67d6a6756a66c6a6646a65c6a6546,
        0xa64c6a6446a63b6a6346a62c6a6246a61c6a6146a60c6a6056a5fd6a5f66a5ee,
        0x6a5e76a5df6a5d86a5d16a5ca6a5c26a5bb6a5b46a5ad6a5a66a59f6a5996a59,
        0x26a58b6a5846a57e6a5776a5716a56a6a5646a55d6a5576a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5216a51b6a5166a5106a50a6a5056a4ff6a4fa6a,
        0x4f56a4ef6a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4bd6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a26a49e6a49a6a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffb77fe977fc577f8f77f4877ef077e8877e1077d8a77cf577c5277ba377ae,
        0x977a23779537787a77799776b0775c1774cb773d0772d0771cc770c576fba76e,
        0xae76d9f76c8f76b7d76a6b769587684576733766207650f763fe762ee761df76,
        0x0d275fc675ebb75db275cab75ba575aa2759a0758a0757a3756a7755ad754b67,
        0x53c0752cd751dc750ec74fff74f1474e2c74d4574c6074b7e74a9d749bf748e2,
        0x748087472f7465974584744b2743e174312742467417b740b173fea73f2473e6,
        0x073d9e73cde73c1f73b6273aa6739ec739347387d737c87371573663735b2735,
        0x0373456733a9732fe73255731ad731067306172fbd72f1a72e7972dd972d3a72,
        0xc9c72c0072b6472aca72a317299a729037286e727d972746726b472622725927,
        0x250372475723e87235c722d172247721be72136720ae7202871fa371f1e71e9a,
        0x71e1871d9671d1571c9571c1571b9771b1971a9c71a20719a57192a718b07183,
        0x7717bf71748716d17165b715e671571714fd7148a71417713a571334712c4712,
        0x54711e571176711087109b7102e70fc270f5770eec70e8270e1870daf70d4770,
        0xcdf70c7770c1170baa70b4570ae070a7b70a17709b370950708ee7088c7082b7,
        0x07ca7076970709706aa7064b705ec7058e70531704d4704777041b703bf70364,
        0x70309702af70255701fc701a37014a700f27009a700436ffec6ff956ff3f6fee,
        0x96fe946fe3f6fdeb6fd966fd436fcef6fc9c6fc4a6fbf76fba66fb546fb036fa,
        0xb26fa626fa126f9c26f9736f9236f8d56f8866f8396f7eb6f79e6f7516f7046f,
        0x6b86f66c6f6206f5d46f5896f53f6f4f46f4aa6f4606f4176f3ce6f3856f33c6,
        0xf2f46f2ac6f2646f21d6f1d56f18f6f1486f1026f0bc6f0766f0316efeb6efa6,
        0x6ef626ef1d6eed96ee966ee526ee0f6edcc6ed896ed466ed046ecc26ec806ec3,
        0xf6ebfd6ebbc6eb7b6eb3b6eafb6eabb6ea7b6ea3b6e9fc6e9bd6e97e6e93f6e9,
        0x016e8c26e8846e8476e8096e7cc6e78f6e7526e7156e6d96e69d6e6616e6256e,
        0x5e96e5ae6e5736e5386e4fd6e4c36e4886e44e6e4146e3db6e3a16e3686e32f6,
        0xe2f66e2bd6e2846e24c6e2146e1dc6e1a46e16d6e1356e0fe6e0c76e0906e059,
        0x6e0236dfed6dfb76df816df4b6df156dee06deab6de766de416de0c6ddd86dda,
        0x36dd6f6dd3b6dd076dcd46dca06dc6d6dc3a6dc076dbd46dba16db6f6db3c6db,
        0x0a6dad86daa66da756da436da126d9e06d9af6d97e6d94e6d91d6d8ec6d8bc6d,
        0x88c6d85c6d82c6d7fc6d7cd6d79d6d76e6d73f6d7106d6e16d6b26d6846d6556,
        0xd6276d5f96d5cb6d59d6d56f6d5426d5146d4e76d4ba6d48d6d4606d4336d407,
        0x6d3da6d3ae6d3826d3556d32a6d2fe6d2d26d2a66d27b6d2506d2256d1f96d1c,
        0xf6d1a46d1796d14f6d1246d0fa6d0d06d0a66d07c6d0526d0286cfff6cfd56cf,
        0xac6cf836cf5a6cf316cf086cedf6ceb66ce8e6ce666ce3d6ce156cded6cdc56c,
        0xd9d6cd766cd4e6cd276ccff6ccd86ccb16cc8a6cc636cc3c6cc166cbef6cbc96,
        0xcba26cb7c6cb566cb306cb0a6cae46cabf6ca996ca746ca4e6ca296ca046c9df,
        0x6c9ba6c9956c9706c94b6c9276c9026c8de6c8ba6c8966c8726c84e6c82a6c80,
        0x66c7e26c7bf6c79b6c7786c7556c7326c70f6c6ec6c6c96c6a66c6836c6616c6,
        0x3e6c61c6c5fa6c5d76c5b56c5936c5716c5506c52e6c50c6c4eb6c4c96c4a86c,
        0x4876c4666c4446c4236c4036c3e26c3c16c3a06c3806c35f6c33f6c31f6c2ff6,
        0xc2de6c2be6c29f6c27f6c25f6c23f6c2206c2006c1e16c1c16c1a26c1836c164,
        0x6c1456c1266c1076c0e96c0ca6c0ab6c08d6c06f6c0506c0326c0146bff66bfd,
        0x86bfba6bf9c6bf7e6bf616bf436bf266bf086beeb6bece6beb06be936be766be,
        0x596be3d6be206be036bde66bdca6bdad6bd916bd756bd596bd3c6bd206bd046b,
        0xce86bccc6bcb16bc956bc796bc5e6bc426bc276bc0c6bbf06bbd56bbba6bb9f6,
        0xbb846bb696bb4e6bb346bb196bafe6bae46baca6baaf6ba956ba7b6ba616ba46,
        0x6ba2c6ba136b9f96b9df6b9c56b9ab6b9926b9786b95f6b9466b92c6b9136b8f,
        0xa6b8e16b8c86b8af6b8966b87d6b8646b84c6b8336b81b6b8026b7ea6b7d16b7,
        0xb96b7a16b7896b7716b7596b7416b7296b7116b6fa6b6e26b6ca6b6b36b69b6b,
        0x6846b66d6b6556b63e6b6276b6106b5f96b5e26b5cb6b5b46b59e6b5876b5706,
        0xb55a6b5436b52d6b5176b5006b4ea6b4d46b4be6b4a86b4926b47c6b4666b450,
        0x6b43b6b4256b4106b3fa6b3e56b3cf6b3ba6b3a56b38f6b37a6b3656b3506b33,
        0xb6b3266b3116b2fd6b2e86b2d36b2bf6b2aa6b2966b2816b26d6b2596b2446b2,
        0x306b21c6b2086b1f46b1e06b1cc6b1b96b1a56b1916b17e6b16a6b1576b1436b,
        0x1306b11c6b1096b0f66b0e36b0d06b0bd6b0aa6b0976b0846b0716b05f6b04c6,
        0xb0396b0276b0146b0026afef6afdd6afcb6afb96afa66af946af826af706af5e,
        0x6af4d6af3b6af296af176af066aef46aee36aed16aec06aeaf6ae9d6ae8c6ae7,
        0xb6ae6a6ae596ae486ae376ae266ae156ae046adf46ade36add26adc26adb16ad,
        0xa16ad906ad806ad706ad606ad506ad3f6ad2f6ad1f6ad0f6ad006acf06ace06a,
        0xcd06acc16acb16aca26ac926ac836ac736ac646ac556ac456ac366ac276ac186,
        0xac096abfa6abeb6abdc6abce6abbf6abb06aba26ab936ab856ab766ab686ab5a,
        0x6ab4b6ab3d6ab2f6ab216ab136ab056aaf76aae96aadb6aacd6aabf6aab26aaa,
        0x46aa976aa896aa7c6aa6e6aa616aa546aa466aa396aa2c6aa1f6aa126aa056a9,
        0xf86a9eb6a9de6a9d16a9c56a9b86a9ab6a99f6a9926a9866a97a6a96d6a9616a,
        0x9556a9496a93c6a9306a9246a9186a90d6a9016a8f56a8e96a8dd6a8d26a8c66,
        0xa8bb6a8af6a8a46a8986a88d6a8826a8776a86b6a8606a8556a84a6a83f6a834,
        0x6a82a6a81f6a8146a8096a7ff6a7f46a7ea6a7df6a7d56a7ca6a7c06a7b66a7a,
        0xc6a7a26a7976a78d6a7836a7796a7706a7666a75c6a7526a7496a73f6a7356a7,
        0x2c6a7226a7196a7106a7066a6fd6a6f46a6eb6a6e26a6d96a6d06a6c76a6be6a,
        0x6b56a6ac6a6a46a69b6a6936a68a6a6816a6796a6716a6686a6606a6586a6506,
        0xa6486a6406a6386a6306a6286a6206a6186a6106a6096a6016a5f96a5f26a5ea,
        0x6a5e36a5dc6a5d46a5cd6a5c66a5bf6a5b86a5b16a5aa6a5a36a59c6a5956a58,
        0xe6a5886a5816a57a6a5746a56d6a5676a5616a55a6a5546a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51e6a5186a5136a50d6a5086a5026a4fd6a4f76a,
        0x4f26a4ed6a4e86a4e26a4dd6a4d86a4d36a4ce6a4c96a4c56a4c06a4bb6a4b76,
        0xa4b26a4ad6a4a96a4a46a4a06a49c6a4986a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 192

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
        checkHeight grid (reachTick 137 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 192 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 192 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 192 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 192 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 192 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 192 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P192
