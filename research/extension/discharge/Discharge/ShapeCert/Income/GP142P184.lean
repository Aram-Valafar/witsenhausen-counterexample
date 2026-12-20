import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffe75ff775fec75fdd75fc975fb175f9575f7575f5175f2875efb75ec,
        0xb75e9775e5e75e2275de375da075d5a75d1075cc375c7275c1f75bc975b7075b,
        0x1475ab575a54759f17598a75922758b87584b757dd7576d756fa756867561175,
        0x59a75522754a87542d753b075333752b575235751b575134750b27502f74fac7,
        0x4f2874ea374e1f74d9974d1374c8d74c0774b8074af974a73749eb74964748dd,
        0x74856747ce74747746c074639745b27452c744a57441f74399743137428d7420,
        0x874183740fe7407973ff573f7273eee73e6c73de973d6773ce573c6473be373b,
        0x6373ae373a63739e473965738e77386a737ed73770736f473678735fd7358273,
        0x5087348f734167339d73325732ad73236731c07314a730d47305f72feb72f777,
        0x2f0372e9072e1e72dac72d3b72cca72c5972bea72b7a72b0b72a9d72a2f729c2,
        0x72955728e97287d72812727a77273c726d372669726007259872530724c87246,
        0x1723fb723957232f722ca72266722017219e7213a720d8720757201371fb271f,
        0x5171ef071e9071e3071dd171d7271d1471cb671c5871bfb71b9e71b4271ae671,
        0xa8a71a2f719d47197a71920718c67186d71814717bc717647170c716b57165e7,
        0x1608715b27155c71507714b27145d71409713b5713617130e712bb7126971216,
        0x711c57117371122710d1710817103170fe170f9170f4270ef370ea570e5770e0,
        0x970dbb70d6e70d2170cd570c8870c3c70bf170ba570b5a70b0f70ac570a7b70a,
        0x31709e77099e709557090c708c37087b70833707ec707a47075d70717706d070,
        0x68a70644705fe705b9705737052e704ea704a5704617041d703da70396703537,
        0x0310702ce7028b7024970207701c6701847014370102700c1700817004170001,
        0x6ffc16ff816ff426ff036fec46fe856fe476fe096fdcb6fd8d6fd4f6fd126fcd,
        0x56fc986fc5b6fc1f6fbe36fba76fb6b6fb2f6faf46fab96fa7e6fa436fa086f9,
        0xce6f9946f95a6f9206f8e66f8ad6f8736f83a6f8026f7c96f7906f7586f7206f,
        0x6e86f6b16f6796f6426f60b6f5d46f59d6f5666f5306f4fa6f4c36f48e6f4586,
        0xf4226f3ed6f3b86f3836f34e6f3196f2e56f2b06f27c6f2486f2146f1e16f1ad,
        0x6f17a6f1476f1146f0e16f0ae6f07c6f0496f0176efe56efb36ef816ef506ef1,
        0xe6eeed6eebc6ee8b6ee5a6ee296edf96edc96ed986ed686ed386ed096ecd96ec,
        0xa96ec7a6ec4b6ec1c6ebed6ebbe6eb906eb616eb336eb056ead66eaa96ea7b6e,
        0xa4d6ea206e9f26e9c56e9986e96b6e93e6e9116e8e56e8b86e88c6e8606e8346,
        0xe8086e7dc6e7b16e7856e75a6e72e6e7036e6d86e6ad6e6836e6586e62e6e603,
        0x6e5d96e5af6e5856e55b6e5316e5076e4de6e4b46e48b6e4626e4396e4106e3e,
        0x76e3be6e3966e36d6e3456e31d6e2f56e2cd6e2a56e27d6e2556e22e6e2066e1,
        0xdf6e1b86e1916e16a6e1436e11c6e0f56e0cf6e0a86e0826e05c6e0366e0106d,
        0xfea6dfc46df9e6df796df536df2e6df086dee36debe6de996de746de4f6de2b6,
        0xde066dde26ddbd6dd996dd756dd516dd2d6dd096dce56dcc26dc9e6dc7b6dc57,
        0x6dc346dc116dbee6dbcb6dba86db856db626db406db1d6dafb6dad96dab66da9,
        0x46da726da506da2e6da0d6d9eb6d9c96d9a86d9866d9656d9446d9236d9026d8,
        0xe16d8c06d89f6d87f6d85e6d83d6d81d6d7fd6d7dc6d7bc6d79c6d77c6d75c6d,
        0x73d6d71d6d6fd6d6de6d6be6d69f6d6806d6606d6416d6226d6036d5e46d5c66,
        0xd5a76d5886d56a6d54b6d52d6d50f6d4f06d4d26d4b46d4966d4786d45a6d43d,
        0x6d41f6d4026d3e46d3c76d3a96d38c6d36f6d3526d3356d3186d2fb6d2de6d2c,
        0x16d2a56d2886d26c6d24f6d2336d2176d1fb6d1df6d1c36d1a76d18b6d16f6d1,
        0x536d1386d11c6d1016d0e56d0ca6d0af6d0936d0786d05d6d0426d0276d00c6c,
        0xff26cfd76cfbc6cfa26cf876cf6d6cf536cf386cf1e6cf046ceea6ced06ceb66,
        0xce9c6ce826ce696ce4f6ce366ce1c6ce036cde96cdd06cdb76cd9e6cd856cd6c,
        0x6cd536cd3a6cd216cd086ccf06ccd76ccbf6cca66cc8e6cc756cc5d6cc456cc2,
        0xd6cc156cbfd6cbe56cbcd6cbb56cb9d6cb866cb6e6cb576cb3f6cb286cb106ca,
        0xf96cae26cacb6cab46ca9d6ca866ca6f6ca586ca416ca2b6ca146c9fd6c9e76c,
        0x9d06c9ba6c9a46c98d6c9776c9616c94b6c9356c91f6c9096c8f36c8de6c8c86,
        0xc8b26c89d6c8876c8726c85c6c8476c8326c81d6c8076c7f26c7dd6c7c86c7b3,
        0x6c79f6c78a6c7756c7606c74c6c7376c7236c70e6c6fa6c6e66c6d16c6bd6c6a,
        0x96c6956c6816c66d6c6596c6456c6326c61e6c60a6c5f76c5e36c5d06c5bc6c5,
        0xa96c5966c5826c56f6c55c6c5496c5366c5236c5106c4fd6c4ea6c4d86c4c56c,
        0x4b26c4a06c48d6c47b6c4696c4566c4446c4326c4206c40d6c3fb6c3e96c3d76,
        0xc3c66c3b46c3a26c3906c37f6c36d6c35b6c34a6c3396c3276c3166c3056c2f3,
        0x6c2e26c2d16c2c06c2af6c29e6c28d6c27c6c26c6c25b6c24a6c23a6c2296c21,
        0x96c2086c1f86c1e76c1d76c1c76c1b76c1a76c1966c1866c1776c1676c1576c1,
        0x476c1376c1286c1186c1086c0f96c0e96c0da6c0cb6c0bb6c0ac6c09d6c08e6c,
        0x07e6c06f6c0606c0516c0436c0346c0256c0166c0086bff96bfea6bfdc6bfcd6,
        0xbfbf6bfb16bfa26bf946bf866bf786bf6a6bf5b6bf4e6bf406bf326bf246bf16,
        0x6bf086befb6beed6bedf6bed26bec46beb76beaa6be9c6be8f6be826be756be6,
        0x86be5a6be4d6be416be346be276be1a6be0d6be016bdf46bde76bddb6bdce6bd,
        0xc26bdb56bda96bd9d6bd916bd846bd786bd6c6bd606bd546bd486bd3c6bd316b,
        0xd256bd196bd0d6bd026bcf66bceb6bcdf6bcd46bcc96bcbd6bcb26bca76bc9c6,
        0xbc916bc856bc7a6bc706bc656bc5a6bc4f6bc446bc3a6bc2f6bc246bc1a6bc0f,
        0x6bc056bbfa6bbf06bbe66bbdc6bbd16bbc76bbbd6bbb36bba96bb9f6bb956bb8,
        0xc6bb826bb786bb6e6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb236bb1a6bb,
        0x116bb076bafe6baf56baec6bae46badb6bad26bac96bac06bab86baaf6baa76b,
        0xa9e6ba966ba8d6ba856ba7d6ba756ba6c6ba646ba5c6ba546ba4c6ba446ba3c6,
        0xba356ba2d6ba256ba1d6ba166ba0e6ba076b9ff6b9f86b9f06b9e96b9e26b9db,
        0x6b9d46b9cd6b9c56b9be6b9b86b9b16b9aa6b9a36b99c6b9966b98f6b9886b98,
        0x26b97b6b9756b96f6b9686b9626b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c96b8c46b8bf6b8bb6b8b66b8b26,
        0xb8ad6b8a96b8a46b8a06b89c6b8986b8946b8906b88c6b8886b8846b8806b87c,
        0x6b8786b8756b8716b86e6b86a6b8676b8636b8606b85d6b8596b8566b8536b85,
        0x06b84d6b84a6b8476b8446b8426b83f6b83c6b83a6b8376b8346b8326b8306b8,
        0x2d6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ffa75ff275fe575fd375fbd75fa375f8575f6375f3c75f1275ee375eb,
        0x175e7b75e4075e0375dc175d7d75d3575ce975c9a75c4975bf475b9c75b4275a,
        0xe475a8575a22759bd75956758ed7588175814757a575733756c07564c755d575,
        0x55e754e57546a753ee75372752f475275751f575174750f37507074fed74f6a7,
        0x4ee574e6174ddc74d5674cd074c4a74bc374b3d74ab674a2f749a87492074899,
        0x748127478b747037467c745f57456f744e874462743db74355742d07424a741c,
        0x574140740bb7403773fb373f3073ead73e2a73da873d2673ca473c2373ba373b,
        0x2273aa373a23739a573926738a87382b737ae73732736b67363a735c07354573,
        0x4cb73452733d973361732e973272731fb731847310f730997302572fb072f3d7,
        0x2eca72e5772de572d7372d0272c9172c2172bb272b4372ad472a66729f87298b,
        0x7291f728b372847727dc72771727077269e72635725cc72564724fc724957242,
        0xe723c872362722fd7229872233721cf7216c72109720a67204471fe271f8171f,
        0x2071ec071e6071e0071da171d4371ce471c8771c2971bcc71b7071b1371ab871,
        0xa5c71a01719a77194d718f37189a71841717e87179071738716e17168a716337,
        0x15dd7158771531714dc7148771433713df7138b71338712e5712927123f711ed,
        0x7119c7114b710fa710a9710597100970fb970f6a70f1b70ecc70e7e70e3070de,
        0x270d9570d4870cfb70cae70c6270c1670bcb70b8070b3570aea70aa070a5670a,
        0x0c709c27097970930708e87089f7085770810707c8707817073a706f3706ad70,
        0x66770621705db70596705517050c704c8704837043f703fb703b870375703327,
        0x02ef702ac7026a70228701e6701a57016370122700e2700a170061700206ffe1,
        0x6ffa16ff616ff226fee36fea56fe666fe286fdea6fdac6fd6e6fd316fcf36fcb,
        0x66fc7a6fc3d6fc016fbc56fb896fb4d6fb116fad66fa9b6fa606fa256f9eb6f9,
        0xb16f9766f93d6f9036f8c96f8906f8576f81e6f7e56f7ad6f7746f73c6f7046f,
        0x6cc6f6956f65d6f6266f5ef6f5b86f5816f54b6f5156f4de6f4a86f4736f43d6,
        0xf4086f3d26f39d6f3686f3346f2ff6f2ca6f2966f2626f22e6f1fa6f1c76f193,
        0x6f1606f12d6f0fa6f0c76f0956f0626f0306effe6efcc6ef9a6ef686ef376ef0,
        0x66eed46eea36ee726ee426ee116ede16edb06ed806ed506ed206ecf16ecc16ec,
        0x926ec626ec336ec046ebd66eba76eb786eb4a6eb1c6eaed6eabf6ea926ea646e,
        0xa366ea096e9dc6e9ae6e9816e9556e9286e8fb6e8cf6e8a26e8766e84a6e81e6,
        0xe7f26e7c66e79b6e76f6e7446e7196e6ee6e6c36e6986e66d6e6436e6186e5ee,
        0x6e5c46e59a6e5706e5466e51c6e4f36e4c96e4a06e4776e44d6e4246e3fc6e3d,
        0x36e3aa6e3826e3596e3316e3096e2e16e2b96e2916e2696e2426e21a6e1f36e1,
        0xcb6e1a46e17d6e1566e12f6e1096e0e26e0bc6e0956e06f6e0496e0236dffd6d,
        0xfd76dfb16df8b6df666df406df1b6def66ded16deac6de876de626de3d6de196,
        0xddf46ddd06ddab6dd876dd636dd3f6dd1b6dcf76dcd46dcb06dc8c6dc696dc46,
        0x6dc226dbff6dbdc6dbb96db966db746db516db2f6db0c6daea6dac76daa56da8,
        0x36da616da3f6da1d6d9fc6d9da6d9b96d9976d9766d9556d9336d9126d8f16d8,
        0xd06d8b06d88f6d86e6d84e6d82d6d80d6d7ed6d7cc6d7ac6d78c6d76c6d74c6d,
        0x72d6d70d6d6ed6d6ce6d6af6d68f6d6706d6516d6326d6136d5f46d5d56d5b66,
        0xd5986d5796d55a6d53c6d51e6d4ff6d4e16d4c36d4a56d4876d4696d44c6d42e,
        0x6d4106d3f36d3d56d3b86d39b6d37d6d3606d3436d3266d3096d2ed6d2d06d2b,
        0x36d2976d27a6d25e6d2416d2256d2096d1ed6d1d16d1b56d1996d17d6d1616d1,
        0x456d12a6d10e6d0f36d0d76d0bc6d0a16d0866d06b6d0506d0356d01a6cfff6c,
        0xfe46cfca6cfaf6cf956cf7a6cf606cf456cf2b6cf116cef76cedd6cec36cea96,
        0xce8f6ce766ce5c6ce426ce296ce0f6cdf66cddd6cdc36cdaa6cd916cd786cd5f,
        0x6cd466cd2d6cd156ccfc6cce36cccb6ccb26cc9a6cc826cc696cc516cc396cc2,
        0x16cc096cbf16cbd96cbc16cba96cb926cb7a6cb626cb4b6cb336cb1c6cb056ca,
        0xed6cad66cabf6caa86ca916ca7a6ca636ca4d6ca366ca1f6ca096c9f26c9dc6c,
        0x9c56c9af6c9996c9826c96c6c9566c9406c92a6c9146c8fe6c8e86c8d36c8bd6,
        0xc8a76c8926c87c6c8676c8526c83c6c8276c8126c7fd6c7e86c7d36c7be6c7a9,
        0x6c7946c77f6c76b6c7566c7426c72d6c7196c7046c6f06c6dc6c6c76c6b36c69,
        0xf6c68b6c6776c6636c64f6c63c6c6286c6146c6016c5ed6c5d96c5c66c5b36c5,
        0x9f6c58c6c5796c5666c5526c53f6c52c6c51a6c5076c4f46c4e16c4ce6c4bc6c,
        0x4a96c4976c4846c4726c45f6c44d6c43b6c4296c4166c4046c3f26c3e06c3cf6,
        0xc3bd6c3ab6c3996c3876c3766c3646c3536c3416c3306c31e6c30d6c2fc6c2eb,
        0x6c2da6c2c96c2b86c2a76c2966c2856c2746c2636c2536c2426c2316c2216c21,
        0x06c2006c1f06c1df6c1cf6c1bf6c1af6c19f6c18e6c17f6c16f6c15f6c14f6c1,
        0x3f6c12f6c1206c1106c1016c0f16c0e26c0d26c0c36c0b46c0a46c0956c0866c,
        0x0776c0686c0596c04a6c03b6c02c6c01e6c00f6c0006bff26bfe36bfd56bfc66,
        0xbfb86bfa96bf9b6bf8d6bf7f6bf716bf636bf546bf476bf396bf2b6bf1d6bf0f,
        0x6bf016bef46bee66bed96becb6bebe6beb06bea36be966be886be7b6be6e6be6,
        0x16be546be476be3a6be2d6be206be146be076bdfa6bdee6bde16bdd56bdc86bd,
        0xbc6bdaf6bda36bd976bd8b6bd7e6bd726bd666bd5a6bd4e6bd426bd376bd2b6b,
        0xd1f6bd136bd086bcfc6bcf16bce56bcda6bcce6bcc36bcb86bcac6bca16bc966,
        0xbc8b6bc806bc756bc6a6bc5f6bc546bc4a6bc3f6bc346bc2a6bc1f6bc156bc0a,
        0x6bc006bbf56bbeb6bbe16bbd76bbcc6bbc26bbb86bbae6bba46bb9a6bb906bb8,
        0x76bb7d6bb736bb6a6bb606bb566bb4d6bb446bb3a6bb316bb286bb1e6bb156bb,
        0x0c6bb036bafa6baf16bae86badf6bad66bace6bac56babc6bab46baab6baa26b,
        0xa9a6ba926ba896ba816ba796ba706ba686ba606ba586ba506ba486ba406ba386,
        0xba316ba296ba216ba1a6ba126ba0a6ba036b9fc6b9f46b9ed6b9e66b9de6b9d7,
        0x6b9d06b9c96b9c26b9bb6b9b46b9ad6b9a66b9a06b9996b9926b98c6b9856b97,
        0xf6b9786b9726b96c6b9656b95f6b9596b9536b94d6b9476b9416b93b6b9356b9,
        0x2f6b9296b9246b91e6b9186b9136b90d6b9086b9036b8fd6b8f86b8f36b8ee6b,
        0x8e96b8e36b8de6b8d96b8d56b8d06b8cb6b8c66b8c26b8bd6b8b86b8b46b8af6,
        0xb8ab6b8a76b8a26b89e6b89a6b8966b8926b88e6b88a6b8866b8826b87e6b87a,
        0x6b8776b8736b86f6b86c6b8686b8656b8626b85e6b85b6b8586b8556b8526b84,
        0xe6b84c6b8496b8466b8436b8406b83d6b83b6b8386b8366b8336b8316b82e6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80b6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 184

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
        checkHeight grid (reachTick 142 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 142 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 142 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 142 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 184 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 184 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 184 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P184
