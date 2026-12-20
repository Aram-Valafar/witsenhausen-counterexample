import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3e77a39d7a3227a2797a1a57a0ad79f8d79e5179cf779b86799ff7986,
        0xa796c77951879361791a678fe678e2678c6478aa2788e47872978570783bb782,
        0x0a7806077eba77d1977b7e779e877859776d07754c773cf77256770e476f7876,
        0xe1176cb076b53769fc768ab7675f76617764d5763977625e7612a75ffa75ece7,
        0x5da775c8375b6575a49759327581f7570f75603754fb753f6752f4751f6750fb,
        0x7500274f0e74e1c74d2d74c4074b5774a717498d748ac747cd746f1746177454,
        0x07446b74399742c9741fa7412f7406573f9d73ed873e1473d5373c9373bd573b,
        0x1973a5f739a7738f17383c73789736d77362773579734cd7342273378732d073,
        0x22a73184730e17303f72f9e72efe72e6072dc372d2872c8d72bf472b5c72ac67,
        0x2a307299c7290972877727e672757726c87263a725ae72522724987240f72386,
        0x722ff72278721f37216e720eb7206871fe671f6571ee571e6671de871d6a71ce,
        0xe71c7271bf771b7d71b0471a8b71a137199c71926718b07183c717c871754716,
        0xe271670715ff7158e7151e714af71441713d371366712f97128d71222711b771,
        0x14d710e47107b7101370fab70f4470edd70e7770e1270dad70d4970ce570c827,
        0x0c1f70bbd70b5c70afb70a9a70a3a709db7097b7091d708bf7086170804707a8,
        0x7074b706f0706957063a705e0705867052c704d37047b70423703cb703747031,
        0xd702c7702717021b701c6701717011d700c970075700226ffcf6ff7d6ff2b6fe,
        0xd96fe886fe376fde66fd966fd466fcf76fca76fc596fc0a6fbbc6fb6e6fb216f,
        0xad46fa876fa3b6f9ef6f9a36f9586f90c6f8c26f8776f82d6f7e36f79a6f7516,
        0xf7086f6bf6f6776f62f6f5e76f5a06f5596f5126f4cb6f4856f43f6f3f96f3b4,
        0x6f36f6f32a6f2e56f2a16f25d6f2196f1d66f1926f1506f10d6f0ca6f0886f04,
        0x66f0056efc36ef826ef416ef006eec06ee806ee406ee006edc16ed816ed426ed,
        0x046ecc56ec876ec496ec0b6ebcd6eb906eb536eb166ead96ea9c6ea606ea246e,
        0x9e86e9ad6e9716e9366e8fb6e8c06e8866e84b6e8116e7d76e79e6e7646e72b6,
        0xe6f16e6b96e6806e6476e60f6e5d76e59f6e5676e52f6e4f86e4c16e48a6e453,
        0x6e41c6e3e66e3b06e37a6e3446e30e6e2d86e2a36e26e6e2396e2046e1cf6e19,
        0xb6e1666e1326e0fe6e0cb6e0976e0636e0306dffd6dfca6df976df656df326df,
        0x006dece6de9c6de6a6de386de076ddd56dda46dd736dd426dd126dce16dcb16d,
        0xc806dc506dc206dbf06dbc16db916db626db336db046dad56daa66da776da496,
        0xda1b6d9ec6d9be6d9906d9636d9356d9076d8da6d8ad6d8806d8536d8266d7f9,
        0x6d7cd6d7a06d7746d7486d71c6d6f06d6c46d6996d66d6d6426d6176d5ec6d5c,
        0x16d5966d56b6d5416d5166d4ec6d4c26d4986d46e6d4446d41a6d3f16d3c76d3,
        0x9e6d3756d34b6d3226d2fa6d2d16d2a86d2806d2576d22f6d2076d1df6d1b76d,
        0x18f6d1686d1406d1196d0f16d0ca6d0a36d07c6d0556d02e6d0076cfe16cfba6,
        0xcf946cf6e6cf486cf226cefc6ced66ceb06ce8b6ce656ce406ce1b6cdf66cdd0,
        0x6cdab6cd876cd626cd3d6cd196ccf46ccd06ccac6cc886cc646cc406cc1c6cbf,
        0x86cbd46cbb16cb8e6cb6a6cb476cb246cb016cade6cabb6ca986ca766ca536ca,
        0x316ca0e6c9ec6c9ca6c9a86c9866c9646c9426c9206c8ff6c8dd6c8bc6c89b6c,
        0x8796c8586c8376c8166c7f56c7d56c7b46c7936c7736c7526c7326c7126c6f26,
        0xc6d26c6b26c6926c6726c6526c6336c6136c5f46c5d46c5b56c5966c5776c558,
        0x6c5396c51a6c4fb6c4dc6c4be6c49f6c4816c4626c4446c4266c4086c3ea6c3c,
        0xc6c3ae6c3906c3736c3556c3376c31a6c2fd6c2df6c2c26c2a56c2886c26b6c2,
        0x4e6c2316c2146c1f86c1db6c1bf6c1a26c1866c16a6c14d6c1316c1156c0f96c,
        0x0dd6c0c26c0a66c08a6c06f6c0536c0386c01c6c0016bfe66bfcb6bfb06bf956,
        0xbf7a6bf5f6bf446bf2a6bf0f6bef46beda6bec06bea56be8b6be716be576be3d,
        0x6be236be096bdef6bdd56bdbc6bda26bd896bd6f6bd566bd3c6bd236bd0a6bcf,
        0x16bcd86bcbf6bca66bc8d6bc746bc5c6bc436bc2a6bc126bbfa6bbe16bbc96bb,
        0xb16bb996bb806bb686bb516bb396bb216bb096baf16bada6bac26baab6ba936b,
        0xa7c6ba656ba4e6ba366ba1f6ba086b9f16b9db6b9c46b9ad6b9966b9806b9696,
        0xb9536b93c6b9266b9106b8f96b8e36b8cd6b8b76b8a16b88b6b8756b8606b84a,
        0x6b8346b81f6b8096b7f46b7de6b7c96b7b46b79e6b7896b7746b75f6b74a6b73,
        0x56b7206b70b6b6f76b6e26b6ce6b6b96b6a46b6906b67c6b6676b6536b63f6b6,
        0x2b6b6176b6036b5ef6b5db6b5c76b5b36b5a06b58c6b5796b5656b5526b53e6b,
        0x52b6b5186b5046b4f16b4de6b4cb6b4b86b4a56b4926b4806b46d6b45a6b4486,
        0xb4356b4226b4106b3fe6b3eb6b3d96b3c76b3b56b3a36b3916b37f6b36d6b35b,
        0x6b3496b3376b3256b3146b3026b2f16b2df6b2ce6b2bd6b2ab6b29a6b2896b27,
        0x86b2676b2566b2456b2346b2236b2126b2016b1f16b1e06b1d06b1bf6b1af6b1,
        0x9e6b18e6b17e6b16d6b15d6b14d6b13d6b12d6b11d6b10d6b0fd6b0ee6b0de6b,
        0x0ce6b0bf6b0af6b09f6b0906b0816b0716b0626b0536b0446b0346b0256b0166,
        0xb0076aff96afea6afdb6afcc6afbd6afaf6afa06af926af836af756af676af58,
        0x6af4a6af3c6af2e6af206af126af046aef66aee86aeda6aecc6aebf6aeb16aea,
        0x36ae966ae886ae7b6ae6d6ae606ae536ae466ae386ae2b6ae1e6ae116ae046ad,
        0xf76adeb6adde6add16adc46adb86adab6ad9f6ad926ad866ad796ad6d6ad616a,
        0xd556ad496ad3c6ad306ad246ad186ad0d6ad016acf56ace96acde6acd26acc66,
        0xacbb6acaf6aca46ac996ac8d6ac826ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2a6ac1f6ac156ac0a6abff6abf56abea6abe06abd56abcb6abc16abb76aba,
        0xc6aba26ab986ab8e6ab846ab7a6ab706ab676ab5d6ab536ab4a6ab406ab366ab,
        0x2d6ab236ab1a6ab116ab076aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab66aaae6aaa56aa9c6aa946aa8b6aa836aa7a6aa726aa6a6aa616aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa196aa126aa0a6aa026a9fb6a9f36a9ec,
        0x6a9e46a9dd6a9d66a9cf6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9976a99,
        0x06a9896a9836a97c6a9756a96f6a9686a9626a95c6a9566a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a26a89d6a8996a8956a8916a88d6a8886a8856a881,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f37a3c27a35f7a2cd7a20f7a1287a01c79eed79da279c3d79ac0799327979,
        0x6795ed7943a79281790c378f0378d4278b80789c0788037864978492782e0781,
        0x3277f8a77de777c4977ab17791e777927760c7748c773117719b7702c76ec276,
        0xd5e76c0076aa67695276803766ba7657576434762f9761c37609075f6375e397,
        0x5d1475bf375ad6759bd758a875796756887557e754777537475274751777507e,
        0x74f8774e9474da374cb674bcb74ae3749fe7491c7483c7475e74684745ab744d,
        0x574401743307426174194740c97400173f3a73e7573db373cf273c3473b7773a,
        0xbc73a037394b73896737e27372f7367f735d07352373477733cd733247327d73,
        0x1d7731327308f72fee72f4e72eaf72e1172d7572cda72c4072ba872b1172a7b7,
        0x29e672952728c07282e7279e7270f72681725f472568724dd72453723ca72342,
        0x722bb72235721b07212c720a97202771fa571f2571ea571e2771da971d2c71cb,
        0x071c3471bba71b4071ac771a4f719d771961718eb71876718017178e7171b716,
        0xa971637715c671556714e671478714097139c7132f712c371257711ec7118271,
        0x118710af7104770fdf70f7770f1070eaa70e4570ddf70d7b70d1770cb370c517,
        0x0bee70b8c70b2b70aca70a6a70a0a709ab7094c708ee7089070833707d670779,
        0x7071e706c2706677060d705b37055970500704a77044f703f77039f70348702f,
        0x27029b70246701f07019b70147700f37009f7004b6fff86ffa66ff536ff026fe,
        0xb06fe5f6fe0e6fdbe6fd6e6fd1e6fccf6fc806fc316fbe36fb956fb486fafa6f,
        0xaad6fa616fa156f9c96f97d6f9326f8e76f89c6f8526f8086f7be6f7756f72c6,
        0xf6e36f69b6f6536f60b6f5c36f57c6f5356f4ee6f4a86f4626f41c6f3d76f391,
        0x6f34c6f3086f2c36f27f6f23b6f1f76f1b46f1716f12e6f0ec6f0a96f0676f02,
        0x56efe46efa26ef616ef216eee06eea06ee606ee206ede06eda16ed626ed236ec,
        0xe46eca66ec686ec2a6ebec6ebae6eb716eb346eaf76eabb6ea7e6ea426ea066e,
        0x9ca6e98f6e9546e9196e8de6e8a36e8696e82e6e7f46e7ba6e7816e7476e70e6,
        0xe6d56e69c6e6636e62b6e5f36e5bb6e5836e54b6e5146e4dc6e4a56e46e6e438,
        0x6e4016e3cb6e3956e35f6e3296e2f36e2be6e2886e2536e21e6e1ea6e1b56e18,
        0x16e14c6e1186e0e46e0b16e07d6e04a6e0176dfe36dfb16df7e6df4b6df196de,
        0xe76deb56de836de516de1f6ddee6ddbd6dd8c6dd5b6dd2a6dcf96dcc96dc986d,
        0xc686dc386dc086dbd96dba96db7a6db4a6db1b6daec6dabd6da8f6da606da326,
        0xda036d9d56d9a76d9796d94c6d91e6d8f16d8c36d8966d8696d83c6d8106d7e3,
        0x6d7b76d78a6d75e6d7326d7066d6da6d6af6d6836d6586d62c6d6016d5d66d5a,
        0xb6d5816d5566d52b6d5016d4d76d4ad6d4836d4596d42f6d4056d3dc6d3b26d3,
        0x896d3606d3376d30e6d2e56d2bd6d2946d26c6d2436d21b6d1f36d1cb6d1a36d,
        0x17b6d1546d12c6d1056d0de6d0b66d08f6d0686d0426d01b6cff46cfce6cfa76,
        0xcf816cf5b6cf356cf0f6cee96cec36ce9e6ce786ce536ce2d6ce086cde36cdbe,
        0x6cd996cd746cd506cd2b6cd066cce26ccbe6cc9a6cc766cc526cc2e6cc0a6cbe,
        0x66cbc36cb9f6cb7c6cb596cb356cb126caef6cacc6caaa6ca876ca646ca426ca,
        0x1f6c9fd6c9db6c9b96c9976c9756c9536c9316c9106c8ee6c8cd6c8ab6c88a6c,
        0x8696c8486c8276c8066c7e56c7c46c7a46c7836c7636c7426c7226c7026c6e26,
        0xc6c26c6a26c6826c6626c6426c6236c6036c5e46c5c56c5a56c5866c5676c548,
        0x6c5296c50a6c4ec6c4cd6c4ae6c4906c4726c4536c4356c4176c3f96c3db6c3b,
        0xd6c39f6c3816c3646c3466c3296c30b6c2ee6c2d16c2b36c2966c2796c25c6c2,
        0x406c2236c2066c1e96c1cd6c1b06c1946c1786c15c6c13f6c1236c1076c0eb6c,
        0x0d06c0b46c0986c07c6c0616c0456c02a6c00f6bff46bfd86bfbd6bfa26bf876,
        0xbf6c6bf526bf376bf1c6bf026bee76becd6beb26be986be7e6be646be4a6be30,
        0x6be166bdfc6bde26bdc86bdaf6bd956bd7c6bd626bd496bd306bd166bcfd6bce,
        0x46bccb6bcb26bc996bc816bc686bc4f6bc376bc1e6bc066bbed6bbd56bbbd6bb,
        0xa56bb8d6bb746bb5d6bb456bb2d6bb156bafd6bae66bace6bab76ba9f6ba886b,
        0xa706ba596ba426ba2b6ba146b9fd6b9e66b9cf6b9b86b9a26b98b6b9746b95e6,
        0xb9476b9316b91b6b9046b8ee6b8d86b8c26b8ac6b8966b8806b86a6b8556b83f,
        0x6b8296b8146b7fe6b7e96b7d36b7be6b7a96b7946b77f6b76a6b7556b7406b72,
        0xb6b7166b7016b6ec6b6d86b6c36b6af6b69a6b6866b6726b65d6b6496b6356b6,
        0x216b60d6b5f96b5e56b5d16b5bd6b5aa6b5966b5826b56f6b55b6b5486b5356b,
        0x5216b50e6b4fb6b4e86b4d56b4c26b4af6b49c6b4896b4766b4646b4516b43e6,
        0xb42c6b4196b4076b3f46b3e26b3d06b3be6b3ac6b39a6b3886b3766b3646b352,
        0x6b3406b32e6b31d6b30b6b2f96b2e86b2d76b2c56b2b46b2a36b2916b2806b26,
        0xf6b25e6b24d6b23c6b22b6b21a6b20a6b1f96b1e86b1d86b1c76b1b76b1a66b1,
        0x966b1866b1756b1656b1556b1456b1356b1256b1156b1056b0f56b0e66b0d66b,
        0x0c66b0b76b0a76b0986b0886b0796b06a6b05a6b04b6b03c6b02d6b01e6b00f6,
        0xb0006aff16afe26afd46afc56afb66afa86af996af8b6af7c6af6e6af5f6af51,
        0x6af436af356af276af196af0b6aefd6aeef6aee16aed36aec56aeb86aeaa6ae9,
        0xd6ae8f6ae826ae746ae676ae596ae4c6ae3f6ae326ae256ae186ae0b6adfe6ad,
        0xf16ade46add76adcb6adbe6adb16ada56ad986ad8c6ad806ad736ad676ad5b6a,
        0xd4f6ad426ad366ad2a6ad1e6ad136ad076acfb6acef6ace36acd86accc6acc16,
        0xacb56acaa6ac9e6ac936ac886ac7d6ac716ac666ac5b6ac506ac456ac3a6ac30,
        0x6ac256ac1a6ac0f6ac056abfa6abf06abe56abdb6abd06abc66abbc6abb26aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6c6ab626ab586ab4e6ab456ab3b6ab326ab,
        0x286ab1f6ab156ab0c6ab036aafa6aaf16aae76aade6aad56aacc6aac46aabb6a,
        0xab26aaa96aaa16aa986aa8f6aa876aa7f6aa766aa6e6aa656aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9d96a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9236a91d6a9176a9116a90c6a9066a9016a8fc6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88a6a8866a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 201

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
        checkHeight grid (reachTick 138 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 201 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 201 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 201 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 201 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 201 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 201 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P201
