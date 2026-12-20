import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f1793c379378793107928c791f0791397906c78f8a78e9478d8c78c7,
        0x678b5178a20788e4787a07865478503783ac78251780f377f9577e3577cd377b,
        0x7277a13778b477757775fb774a27734b771f8770a776f5a76e0f76cc876b8476,
        0xa4476907767ce7669876565764377630c761e4760c075fa075e8275d6975c527,
        0x5b3f75a2f7592275819757127560f7550f7541175317752207512b7503974f4a,
        0x74e5d74d7374c8c74ba774ac5749e5749087482d747547467e745aa744d87440,
        0x87433a7426e741a5740dd7401773f5473e9273dd273d1473c5873b9d73ae473a,
        0x2d73978738c47381273762736b3736057355a734af734067335f732b97321473,
        0x171730cf7302f72f9072ef272e5572dba72d2072c8772bef72b5972ac372a2f7,
        0x299c7290a72879727ea7275b726cd72641725b57252b724a172419723917230b,
        0x72285722007217d720fa7207871ff771f7671ef771e7971dfb71d7e71d0271c8,
        0x771c0c71b9371b1a71aa271a2b719b47193e718c971855717e17176e716fc716,
        0x8b7161a715a97153a714cb7145d713ef7138371316712ab71240711d57116b71,
        0x1027109a7103270fca70f6370efd70e9770e3270dce70d6a70d0670ca370c417,
        0x0bdf70b7d70b1c70abc70a5c709fd7099e7093f708e17088470827707ca7076e,
        0x70713706b87065d70603705a970550704f77049f70446703ef7039870341702e,
        0xb702957023f701ea7019570141700ed70099700466fff46ffa16ff4f6fefd6fe,
        0xac6fe5b6fe0b6fdbb6fd6b6fd1b6fccc6fc7d6fc2f6fbe16fb936fb466faf96f,
        0xaac6fa606fa146f9c86f97c6f9316f8e76f89c6f8526f8086f7bf6f7756f72d6,
        0xf6e46f69c6f6546f60c6f5c56f57d6f5376f4f06f4aa6f4646f41e6f3d96f393,
        0x6f34f6f30a6f2c66f2826f23e6f1fa6f1b76f1746f1316f0ef6f0ad6f06b6f02,
        0x96efe76efa66ef656ef256eee46eea46ee646ee246ede56eda56ed666ed286ec,
        0xe96ecab6ec6d6ec2f6ebf16ebb46eb766eb396eafd6eac06ea846ea486ea0c6e,
        0x9d06e9956e9596e91e6e8e46e8a96e86f6e8346e7fa6e7c16e7876e74e6e7146,
        0xe6db6e6a36e66a6e6326e5f96e5c16e58a6e5526e51b6e4e36e4ac6e4756e43f,
        0x6e4086e3d26e39c6e3666e3306e2fa6e2c56e2906e25b6e2266e1f16e1bc6e18,
        0x86e1546e1206e0ec6e0b86e0856e0526e01e6dfeb6dfb86df866df536df216de,
        0xef6debd6de8b6de596de286ddf66ddc56dd946dd636dd326dd016dcd16dca16d,
        0xc716dc416dc116dbe16dbb16db826db536db246daf56dac66da976da696da3a6,
        0xda0c6d9de6d9b06d9826d9546d9276d8f96d8cc6d89f6d8726d8456d8186d7ec,
        0x6d7bf6d7936d7676d73b6d70f6d6e36d6b86d68c6d6616d6356d60a6d5df6d5b,
        0x46d58a6d55f6d5346d50a6d4e06d4b66d48c6d4626d4386d40e6d3e56d3bb6d3,
        0x926d3696d3406d3176d2ee6d2c66d29d6d2756d24c6d2246d1fc6d1d46d1ac6d,
        0x1856d15d6d1356d10e6d0e76d0c06d0986d0726d04b6d0246cffd6cfd76cfb06,
        0xcf8a6cf646cf3e6cf186cef26cecc6cea76ce816ce5c6ce366ce116cdec6cdc7,
        0x6cda26cd7d6cd596cd346cd106cceb6ccc76cca36cc7f6cc5b6cc376cc136cbf,
        0x06cbcc6cba86cb856cb626cb3f6cb1c6caf96cad66cab36ca906ca6e6ca4b6ca,
        0x296ca066c9e46c9c26c9a06c97e6c95c6c93a6c9196c8f76c8d66c8b46c8936c,
        0x8726c8516c8306c80f6c7ee6c7cd6c7ad6c78c6c76c6c74b6c72b6c70b6c6eb6,
        0xc6cb6c6ab6c68b6c66b6c64b6c62c6c60c6c5ed6c5ce6c5ae6c58f6c5706c551,
        0x6c5326c5136c4f56c4d66c4b76c4996c47b6c45c6c43e6c4206c4026c3e46c3c,
        0x66c3a86c38a6c36d6c34f6c3326c3146c2f76c2da6c2bc6c29f6c2826c2656c2,
        0x486c22c6c20f6c1f26c1d66c1b96c19d6c1816c1646c1486c12c6c1106c0f46c,
        0x0d86c0bd6c0a16c0856c06a6c04e6c0336c0176bffc6bfe16bfc66bfab6bf906,
        0xbf756bf5a6bf406bf256bf0a6bef06bed56bebb6bea16be866be6c6be526be38,
        0x6be1e6be046bdeb6bdd16bdb76bd9e6bd846bd6b6bd516bd386bd1f6bd066bce,
        0xd6bcd46bcbb6bca26bc896bc706bc586bc3f6bc266bc0e6bbf66bbdd6bbc56bb,
        0xad6bb956bb7d6bb656bb4d6bb356bb1d6bb056baee6bad66babf6baa76ba906b,
        0xa796ba616ba4a6ba336ba1c6ba056b9ee6b9d76b9c06b9aa6b9936b97c6b9666,
        0xb94f6b9396b9236b90c6b8f66b8e06b8ca6b8b46b89e6b8886b8726b85c6b847,
        0x6b8316b81c6b8066b7f16b7db6b7c66b7b16b79b6b7866b7716b75c6b7476b73,
        0x26b71d6b7096b6f46b6df6b6cb6b6b66b6a26b68d6b6796b6656b6516b63c6b6,
        0x286b6146b6006b5ec6b5d96b5c56b5b16b59d6b58a6b5766b5636b54f6b53c6b,
        0x5296b5156b5026b4ef6b4dc6b4c96b4b66b4a36b4906b47d6b46b6b4586b4456,
        0xb4336b4206b40e6b3fc6b3e96b3d76b3c56b3b36b3a16b38e6b37d6b36b6b359,
        0x6b3476b3356b3246b3126b3006b2ef6b2dd6b2cc6b2bb6b2a96b2986b2876b27,
        0x66b2656b2546b2436b2326b2216b2106b2006b1ef6b1de6b1ce6b1bd6b1ad6b1,
        0x9c6b18c6b17c6b16c6b15c6b14b6b13b6b12b6b11b6b10c6b0fc6b0ec6b0dc6b,
        0x0cd6b0bd6b0ad6b09e6b08f6b07f6b0706b0616b0516b0426b0336b0246b0156,
        0xb0066aff76afe86afda6afcb6afbc6afae6af9f6af916af826af746af656af57,
        0x6af496af3b6af2c6af1e6af106af026aef56aee76aed96aecb6aebd6aeb06aea,
        0x26ae956ae876ae7a6ae6c6ae5f6ae526ae456ae376ae2a6ae1d6ae106ae036ad,
        0xf66adea6addd6add06adc36adb76adaa6ad9e6ad916ad856ad796ad6c6ad606a,
        0xd546ad486ad3c6ad306ad246ad186ad0c6ad006acf46ace86acdd6acd16acc66,
        0xacba6acaf6aca36ac986ac8d6ac816ac766ac6b6ac606ac556ac4a6ac3f6ac34,
        0x6ac296ac1f6ac146ac096abff6abf46abea6abdf6abd56abcb6abc06abb66aba,
        0xc6aba26ab986ab8e6ab846ab7a6ab706ab666ab5c6ab536ab496ab3f6ab366ab,
        0x2c6ab236ab1a6ab106ab076aafe6aaf56aaec6aae26aad96aad06aac86aabf6a,
        0xab66aaad6aaa56aa9c6aa936aa8b6aa826aa7a6aa726aa696aa616aa596aa516,
        0xaa496aa406aa386aa316aa296aa216aa196aa116aa0a6aa026a9fb6a9f36a9ec,
        0x6a9e46a9dd6a9d66a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a99,
        0x06a9896a9826a97c6a9756a96f6a9686a9626a95c6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a91f6a91a6a9146a90f6a9096a9036a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bc6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8916a88c6a8886a8846a881,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f8793da7939e79344792ce7923e79194790d278ffa78f0e78e0f78d0078be,
        0x278ab77898078840786f8785aa78456782fd781a07804277ee377d8277c2177a,
        0xc17796177803776a77754d773f5772a07714e76fff76eb376d6a76c2476ae276,
        0x9a47686976731765fd764cd763a076277761517602f75f1075df475cdc75bc77,
        0x5ab6759a87589d75795756907558e7548f753937529a751a4750b174fc174ed3,
        0x74de874cff74c1974b3674a54749767489a747c0746e874613745407446f743a,
        0x0742d474209741407407a73fb573ef273e3273d7273cb573bfa73b4073a88739,
        0xd27391e7386b737b97370a7365c735af735047345a733b27330c73266731c273,
        0x1207307f72fdf72f4072ea372e0772d6c72cd372c3b72ba472b0e72a79729e57,
        0x2953728c272831727a27271472687725fb72570724e67245d723d57234e722c8,
        0x72243721be7213b720b87203771fb671f3671eb871e3971dbc71d4071cc471c4,
        0x971bcf71b5671ade71a66719ef71979719037188f7181b717a871735716c3716,
        0x52715e171572715027149471426713b97134c712e0712757120a711a07113771,
        0x0ce7106670ffe70f9770f3070eca70e6570e0070d9b70d3870cd470c7270c107,
        0x0bae70b4d70aec70a8c70a2c709cd7096e70910708b370855707f97079c70741,
        0x706e57068a70630705d67057c70523704cb704727041b703c37036c70316702c,
        0x07026a70214701c07016b70117700c3700707001d6ffca6ff786ff266fed56fe,
        0x846fe336fde36fd936fd436fcf46fca56fc566fc086fbba6fb6c6fb1f6fad26f,
        0xa866fa3a6f9ee6f9a26f9576f90c6f8c16f8776f82d6f7e36f79a6f7516f7086,
        0xf6c06f6786f6306f5e86f5a16f55a6f5136f4cd6f4876f4416f3fb6f3b66f371,
        0x6f32c6f2e86f2a46f2606f21c6f1d96f1956f1536f1106f0ce6f08c6f04a6f00,
        0x86efc76ef866ef456ef046eec46ee846ee446ee046edc56ed866ed476ed086ec,
        0xca6ec8c6ec4e6ec106ebd26eb956eb586eb1b6eade6eaa26ea666ea2a6e9ee6e,
        0x9b26e9776e93c6e9016e8c66e88c6e8516e8176e7dd6e7a46e76a6e7316e6f86,
        0xe6bf6e6866e64e6e6156e5dd6e5a56e56e6e5366e4ff6e4c86e4916e45a6e423,
        0x6e3ed6e3b76e3816e34b6e3156e2e06e2aa6e2756e2406e20b6e1d76e1a26e16,
        0xe6e13a6e1066e0d26e09f6e06b6e0386e0056dfd26df9f6df6c6df3a6df086de,
        0xd66dea46de726de406de0f6dddd6ddac6dd7b6dd4a6dd1a6dce96dcb96dc896d,
        0xc596dc296dbf96dbc96db9a6db6a6db3b6db0c6dadd6daae6da806da516da236,
        0xd9f56d9c76d9996d96b6d93e6d9106d8e36d8b66d8896d85c6d82f6d8026d7d6,
        0x6d7a96d77d6d7516d7256d6f96d6cd6d6a26d6766d64b6d6206d5f56d5ca6d59,
        0xf6d5746d54a6d51f6d4f56d4cb6d4a16d4776d44d6d4236d3fa6d3d06d3a76d3,
        0x7e6d3556d32c6d3036d2da6d2b16d2896d2616d2386d2106d1e86d1c06d1986d,
        0x1716d1496d1226d0fa6d0d36d0ac6d0856d05e6d0376d0116cfea6cfc46cf9d6,
        0xcf776cf516cf2b6cf056cedf6ceba6ce946ce6f6ce496ce246cdff6cdda6cdb5,
        0x6cd906cd6b6cd466cd226ccfe6ccd96ccb56cc916cc6d6cc496cc256cc016cbd,
        0xe6cbba6cb976cb736cb506cb2d6cb0a6cae76cac46caa16ca7f6ca5c6ca3a6ca,
        0x176c9f56c9d36c9b16c98f6c96d6c94b6c92a6c9086c8e76c8c56c8a46c8836c,
        0x8616c8406c81f6c7fe6c7de6c7bd6c79c6c77c6c75b6c73b6c71b6c6fb6c6db6,
        0xc6bb6c69b6c67b6c65b6c63c6c61c6c5fd6c5dd6c5be6c59f6c5806c5616c542,
        0x6c5236c5046c4e56c4c76c4a86c48a6c46b6c44d6c42f6c4116c3f36c3d56c3b,
        0x76c3996c37b6c35e6c3406c3236c3056c2e86c2cb6c2ae6c2916c2746c2576c2,
        0x3a6c21d6c2016c1e46c1c86c1ab6c18f6c1726c1566c13a6c11e6c1026c0e66c,
        0x0ca6c0af6c0936c0776c05c6c0406c0256c00a6bfef6bfd36bfb86bf9d6bf836,
        0xbf686bf4d6bf326bf186befd6bee36bec86beae6be946be796be5f6be456be2b,
        0x6be116bdf86bdde6bdc46bdab6bd916bd776bd5e6bd456bd2c6bd126bcf96bce,
        0x06bcc76bcae6bc956bc7d6bc646bc4b6bc336bc1a6bc026bbe96bbd16bbb96bb,
        0xa16bb896bb716bb596bb416bb296bb116bafa6bae26baca6bab36ba9c6ba846b,
        0xa6d6ba566ba3f6ba276ba106b9f96b9e36b9cc6b9b56b99e6b9886b9716b95b6,
        0xb9446b92e6b9176b9016b8eb6b8d56b8bf6b8a96b8936b87d6b8676b8526b83c,
        0x6b8266b8116b7fb6b7e66b7d16b7bb6b7a66b7916b77c6b7676b7526b73d6b72,
        0x86b7136b6fe6b6ea6b6d56b6c16b6ac6b6986b6836b66f6b65b6b6466b6326b6,
        0x1e6b60a6b5f66b5e26b5cf6b5bb6b5a76b5946b5806b56c6b5596b5466b5326b,
        0x51f6b50c6b4f96b4e56b4d26b4bf6b4ac6b49a6b4876b4746b4616b44f6b43c6,
        0xb42a6b4176b4056b3f26b3e06b3ce6b3bc6b3aa6b3976b3856b3746b3626b350,
        0x6b33e6b32c6b31b6b3096b2f86b2e66b2d56b2c36b2b26b2a16b2906b27e6b26,
        0xd6b25c6b24b6b23a6b22a6b2196b2086b1f76b1e76b1d66b1c66b1b56b1a56b1,
        0x946b1846b1746b1646b1536b1436b1336b1236b1146b1046b0f46b0e46b0d46b,
        0x0c56b0b56b0a66b0966b0876b0776b0686b0596b04a6b03b6b02c6b01d6b00e6,
        0xafff6aff06afe16afd26afc46afb56afa66af986af896af7b6af6c6af5e6af50,
        0x6af426af346af256af176af096aefb6aeee6aee06aed26aec46aeb76aea96ae9,
        0xb6ae8e6ae806ae736ae666ae586ae4b6ae3e6ae316ae246ae176ae0a6adfd6ad,
        0xf06ade36add66adca6adbd6adb16ada46ad986ad8b6ad7f6ad726ad666ad5a6a,
        0xd4e6ad426ad366ad2a6ad1e6ad126ad066acfa6acee6ace36acd76accb6acc06,
        0xacb46aca96ac9e6ac926ac876ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f,
        0x6ac246ac196ac0f6ac046abf96abef6abe46abda6abd06abc56abbb6abb16aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6b6ab616ab586ab4e6ab446ab3b6ab316ab,
        0x286ab1e6ab156ab0c6ab026aaf96aaf06aae76aade6aad56aacc6aac36aaba6a,
        0xab26aaa96aaa06aa986aa8f6aa876aa7e6aa766aa6d6aa656aa5d6aa556aa4d6,
        0xaa456aa3c6aa356aa2d6aa256aa1d6aa156aa0e6aa066a9fe6a9f76a9ef6a9e8,
        0x6a9e06a9d96a9d26a9cb6a9c46a9bc6a9b56a9ae6a9a76a9a16a99a6a9936a98,
        0xc6a9866a97f6a9786a9726a96b6a9656a95f6a9586a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91d6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ac6a8a86a8a46a89f6a89b6a8976a8936a88e6a88a6a8866a8826a87f,
        0x6a87b6a8776a8736a8706a86c6a8686a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 197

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
        checkHeight grid (reachTick 138 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 197 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 197 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 197 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 197 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 197 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 197 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P197
