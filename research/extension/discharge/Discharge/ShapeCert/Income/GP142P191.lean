import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfb77bec77bd377bb077b8377b4e77b0e77ac577a7477a1a779b87794,
        0xe778dc77863777e27775b776ce7763b775a37750477462773bb7730f77260771,
        0xad770f67703d76f8176ec276e0176d3f76c7a76bb476aed76a257695b7689176,
        0x7c6766fc766307656476498763cd76301762367616b760a175fd675f0d75e447,
        0x5d7c75cb475bee75b2875a637599f758dc7581b7575a7569a755db7551d75461,
        0x753a5752eb752327517a750c37500d74f5874ea574df374d4274c9274be374b3,
        0x674a89749de749347488b747e37473d74697745f374550744ae7440d7436d742,
        0xcf7423174194740f97405e73fc573f2d73e9673dff73d6a73cd673c4373bb073,
        0xb1f73a8f73a0073971738e473857737cc73741736b87362f735a7735207349a7,
        0x3414733907330c7328a732087318673106730877300872f8a72f0d72e9172e15,
        0x72d9a72d2072ca772c2e72bb672b3f72ac972a53729de72969728f6728837281,
        0x07279f7272e726bd7264e725df72570725027249572429723bd72351722e6722,
        0x7c72213721a972141720d9720727200b71fa571f3f71eda71e7571e1171dae71,
        0xd4b71ce871c8671c2571bc471b6371b0371aa471a45719e6719887192a718cd7,
        0x187171814717b97175d71703716a87164e715f57159c71543714eb714937143b,
        0x713e47138e71338712e27128c71237711e37118f7113b710e7710947104270fe,
        0xf70f9e70f4c70efb70eaa70e5a70e0970dba70d6a70d1b70ccd70c7e70c3070b,
        0xe370b9570b4870afc70aaf70a6370a18709cc7098170936708ec708a27085870,
        0x80f707c57077d70734706ec706a47065c70615705ce7058770540704fa704b47,
        0x046e70429703e47039f7035a70316702d27028e7024b70208701c5701827013f,
        0x700fd700bb70079700386fff76ffb66ff756ff356fef56feb56fe756fe356fdf,
        0x66fdb76fd786fd3a6fcfb6fcbd6fc7f6fc426fc046fbc76fb8a6fb4e6fb116fa,
        0xd56fa996fa5d6fa216f9e66f9aa6f96f6f9356f8fa6f8c06f8856f84c6f8126f,
        0x7d86f79f6f7666f72d6f6f46f6bb6f6836f64b6f6136f5db6f5a36f56c6f5356,
        0xf4fe6f4c76f4906f45a6f4246f3ed6f3b76f3826f34c6f3176f2e26f2ad6f278,
        0x6f2436f20f6f1da6f1a66f1726f13e6f10b6f0d76f0a46f0716f03e6f00b6efd,
        0x86efa66ef746ef416ef0f6eede6eeac6ee7a6ee496ee186ede76edb66ed856ed,
        0x556ed246ecf46ecc46ec946ec646ec346ec056ebd66eba66eb776eb486eb1a6e,
        0xaeb6eabc6ea8e6ea606ea326ea046e9d66e9a96e97b6e94e6e9216e8f36e8c76,
        0xe89a6e86d6e8416e8146e7e86e7bc6e7906e7646e7386e70d6e6e16e6b66e68b,
        0x6e6606e6356e60a6e5df6e5b56e58a6e5606e5366e50c6e4e26e4b86e48e6e46,
        0x56e43b6e4126e3e96e3c06e3976e36e6e3456e31c6e2f46e2cc6e2a36e27b6e2,
        0x536e22b6e2036e1dc6e1b46e18d6e1656e13e6e1176e0f06e0c96e0a36e07c6e,
        0x0556e02f6e0096dfe26dfbc6df966df706df4b6df256deff6deda6deb56de8f6,
        0xde6a6de456de206ddfb6ddd76ddb26dd8e6dd696dd456dd216dcfc6dcd86dcb5,
        0x6dc916dc6d6dc496dc266dc036dbdf6dbbc6db996db766db536db306db0d6dae,
        0xb6dac86daa66da836da616da3f6da1d6d9fb6d9d96d9b76d9966d9746d9536d9,
        0x316d9106d8ef6d8ce6d8ad6d88c6d86b6d84a6d8296d8096d7e86d7c86d7a86d,
        0x7876d7676d7476d7276d7076d6e86d6c86d6a86d6896d6696d64a6d62b6d60b6,
        0xd5ec6d5cd6d5ae6d5906d5716d5526d5346d5156d4f76d4d86d4ba6d49c6d47e,
        0x6d4606d4426d4246d4066d3e86d3cb6d3ad6d3906d3736d3556d3386d31b6d2f,
        0xe6d2e16d2c46d2a76d28a6d26e6d2516d2356d2186d1fc6d1e06d1c36d1a76d1,
        0x8b6d16f6d1536d1386d11c6d1006d0e56d0c96d0ae6d0926d0776d05c6d0416d,
        0x0266d00b6cff06cfd56cfba6cfa06cf856cf6a6cf506cf356cf1b6cf016cee76,
        0xcecd6ceb36ce996ce7f6ce656ce4b6ce316ce186cdfe6cde56cdcb6cdb26cd99,
        0x6cd806cd666cd4d6cd346cd1b6cd036ccea6ccd16ccb86cca06cc876cc6f6cc5,
        0x76cc3e6cc266cc0e6cbf66cbde6cbc66cbae6cb966cb7e6cb676cb4f6cb376cb,
        0x206cb086caf16cada6cac26caab6ca946ca7d6ca666ca4f6ca386ca226ca0b6c,
        0x9f46c9de6c9c76c9b16c99a6c9846c96e6c9576c9416c92b6c9156c8ff6c8e96,
        0xc8d36c8be6c8a86c8926c87d6c8676c8526c83c6c8276c8126c7fc6c7e76c7d2,
        0x6c7bd6c7a86c7936c77e6c76a6c7556c7406c72c6c7176c7036c6ee6c6da6c6c,
        0x66c6b16c69d6c6896c6756c6616c64d6c6396c6256c6126c5fe6c5ea6c5d76c5,
        0xc36c5b06c59c6c5896c5756c5626c54f6c53c6c5296c5166c5036c4f06c4dd6c,
        0x4ca6c4b86c4a56c4926c4806c46d6c45b6c4496c4366c4246c4126c4006c3ee6,
        0xc3dc6c3ca6c3b86c3a66c3946c3826c3716c35f6c34d6c33c6c32a6c3196c308,
        0x6c2f66c2e56c2d46c2c36c2b26c2a16c2906c27f6c26e6c25d6c24c6c23c6c22,
        0xb6c21a6c20a6c1f96c1e96c1d96c1c86c1b86c1a86c1986c1886c1786c1686c1,
        0x586c1486c1386c1286c1196c1096c0f96c0ea6c0da6c0cb6c0bc6c0ac6c09d6c,
        0x08e6c07f6c06f6c0606c0516c0426c0346c0256c0166c0076bff86bfea6bfdb6,
        0xbfcd6bfbe6bfb06bfa16bf936bf856bf776bf696bf5a6bf4c6bf3e6bf306bf23,
        0x6bf156bf076bef96beec6bede6bed06bec36beb56bea86be9b6be8d6be806be7,
        0x36be666be596be4b6be3e6be326be256be186be0b6bdfe6bdf26bde56bdd86bd,
        0xcc6bdbf6bdb36bda76bd9a6bd8e6bd826bd766bd6a6bd5d6bd516bd456bd3a6b,
        0xd2e6bd226bd166bd0a6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcaf6bca46,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4c6bc416bc366bc2b6bc216bc16,
        0x6bc0c6bc016bbf76bbec6bbe26bbd86bbce6bbc46bbb96bbaf6bba56bb9b6bb9,
        0x26bb886bb7e6bb746bb6b6bb616bb576bb4e6bb446bb3b6bb326bb286bb1f6bb,
        0x166bb0d6bb036bafa6baf16bae86bae06bad76bace6bac56babc6bab46baab6b,
        0xaa36ba9a6ba926ba896ba816ba796ba706ba686ba606ba586ba506ba486ba406,
        0xba386ba306ba296ba216ba196ba126ba0a6ba036b9fb6b9f46b9ec6b9e56b9de,
        0x6b9d76b9d06b9c86b9c16b9ba6b9b36b9ad6b9a66b99f6b9986b9926b98b6b98,
        0x46b97e6b9776b9716b96b6b9646b95e6b9586b9526b94c6b9466b9406b93a6b9,
        0x346b92e6b9286b9236b91d6b9176b9126b90c6b9076b9026b8fc6b8f76b8f26b,
        0x8ed6b8e76b8e26b8dd6b8d86b8d46b8cf6b8ca6b8c56b8c06b8bc6b8b76b8b36,
        0xb8ae6b8aa6b8a56b8a16b89d6b8996b8956b8916b88c6b8896b8856b8816b87d,
        0x6b8796b8756b8726b86e6b86b6b8676b8646b8606b85d6b85a6b8576b8546b85,
        0x16b84d6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfd77bf377bdf77bc177b9977b6877b2e77aea77a9d77a47779e9779837791,
        0x57789f778227779e7771477684775ef77553774b37740e77365772b777206771,
        0x517709976fde76f2176e6176d9f76cdc76c1776b5076a88769bf768f67682b76,
        0x76076695765c9764fe76432763677629b761d0761057603b75f7175ea875ddf7,
        0x5d1875c5175b8b75ac575a017593d7587b757ba756f97563a7557c754be75402,
        0x753487528e751d57511e7506774fb274efe74e4b74d9a74ce974c3a74b8c74ad,
        0xf74a3374989748df7483774790746ea74645745a1744ff7445d743bd7431e742,
        0x7f741e274146740ab7401173f7973ee173e4a73db473d2073c8c73bf973b6873,
        0xad773a47739b87392a7389d7381173786736fc73673735eb73563734dc734577,
        0x33d27334e732cb73248731c773146730c67304772fc972f4b72ecf72e5372dd7,
        0x72d5d72ce372c6a72bf272b7a72b0472a8e72a18729a37292f728bc72849727d,
        0x772766726f57268572616725a772539724cc7245f723f2723877231c722b1722,
        0x47721de721757210d720a57203e71fd871f7271f0c71ea871e4371ddf71d7c71,
        0xd1971cb771c5571bf471b9371b3371ad371a7471a15719b771959718fc7189f7,
        0x1842717e67178b71730716d57167b71621715c87156f71517714bf7146771410,
        0x713b9713637130d712b7712627120d711b97116571111710be7106b7101970fc,
        0x670f7570f2370ed270e8270e3170de270d9270d4370cf470ca570c5770c0970b,
        0xbc70b6f70b2270ad570a8970a3d709f2709a77095c70911708c77087d7083370,
        0x7ea707a17075870710706c87068070638705f1705aa705637051d704d7704917,
        0x044c70406703c17037d70338702f4702b07026c70229701e6701a3701617011e,
        0x700dc7009a70059700176ffd66ff956ff556ff156fed46fe956fe556fe166fdd,
        0x76fd986fd596fd1b6fcdc6fc9e6fc616fc236fbe66fba96fb6c6fb2f6faf36fa,
        0xb76fa7b6fa3f6fa036f9c86f98d6f9526f9176f8dd6f8a36f8686f82f6f7f56f,
        0x7bb6f7826f7496f7106f6d86f69f6f6676f62f6f5f76f5bf6f5886f5506f5196,
        0xf4e26f4ac6f4756f43f6f4086f3d26f39d6f3676f3316f2fc6f2c76f2926f25d,
        0x6f2296f1f46f1c06f18c6f1586f1246f0f16f0bd6f08a6f0576f0246eff26efb,
        0xf6ef8d6ef5a6ef286eef66eec56ee936ee626ee306edff6edce6ed9e6ed6d6ed,
        0x3c6ed0c6ecdc6ecac6ec7c6ec4c6ec1d6ebed6ebbe6eb8f6eb606eb316eb026e,
        0xad46eaa56ea776ea496ea1b6e9ed6e9bf6e9926e9646e9376e90a6e8dd6e8b06,
        0xe8836e8576e82a6e7fe6e7d26e7a66e77a6e74e6e7226e6f76e6cb6e6a06e675,
        0x6e64a6e61f6e5f46e5ca6e59f6e5756e54b6e5216e4f76e4cd6e4a36e4796e45,
        0x06e4266e3fd6e3d46e3ab6e3826e3596e3316e3086e2e06e2b76e28f6e2676e2,
        0x3f6e2176e1f06e1c86e1a06e1796e1526e12b6e1046e0dd6e0b66e08f6e0696e,
        0x0426e01c6dff56dfcf6dfa96df836df5d6df386df126deed6dec76dea26de7d6,
        0xde586de336de0e6dde96ddc46dda06dd7b6dd576dd336dd0f6dcea6dcc66dca3,
        0x6dc7f6dc5b6dc386dc146dbf16dbce6dbaa6db876db646db426db1f6dafc6dad,
        0xa6dab76da956da726da506da2e6da0c6d9ea6d9c86d9a76d9856d9636d9426d9,
        0x216d8ff6d8de6d8bd6d89c6d87b6d85a6d83a6d8196d7f96d7d86d7b86d7976d,
        0x7776d7576d7376d7176d6f76d6d86d6b86d6986d6796d65a6d63a6d61b6d5fc6,
        0xd5dd6d5be6d59f6d5806d5616d5436d5246d5066d4e76d4c96d4ab6d48d6d46f,
        0x6d4516d4336d4156d3f76d3da6d3bc6d39f6d3816d3646d3476d3296d30c6d2e,
        0xf6d2d26d2b66d2996d27c6d25f6d2436d2266d20a6d1ee6d1d26d1b56d1996d1,
        0x7d6d1616d1466d12a6d10e6d0f26d0d76d0bb6d0a06d0856d06a6d04e6d0336d,
        0x0186cffd6cfe26cfc86cfad6cf926cf786cf5d6cf436cf286cf0e6cef46ceda6,
        0xcec06cea66ce8c6ce726ce586ce3e6ce256ce0b6cdf26cdd86cdbf6cda56cd8c,
        0x6cd736cd5a6cd416cd286cd0f6ccf66ccdd6ccc56ccac6cc946cc7b6cc636cc4,
        0xa6cc326cc1a6cc026cbea6cbd26cbba6cba26cb8a6cb726cb5b6cb436cb2c6cb,
        0x146cafd6cae56cace6cab76caa06ca896ca726ca5b6ca446ca2d6ca166ca006c,
        0x9e96c9d26c9bc6c9a56c98f6c9796c9626c94c6c9366c9206c90a6c8f46c8de6,
        0xc8c96c8b36c89d6c8876c8726c85c6c8476c8326c81c6c8076c7f26c7dd6c7c8,
        0x6c7b36c79e6c7896c7746c75f6c74b6c7366c7216c70d6c6f86c6e46c6d06c6b,
        0xb6c6a76c6936c67f6c66b6c6576c6436c62f6c61b6c6086c5f46c5e06c5cd6c5,
        0xb96c5a66c5926c57f6c56c6c5596c5466c5326c51f6c50c6c4f96c4e76c4d46c,
        0x4c16c4ae6c49c6c4896c4776c4646c4526c43f6c42d6c41b6c4096c3f76c3e56,
        0xc3d36c3c16c3af6c39d6c38b6c3796c3686c3566c3456c3336c3226c3106c2ff,
        0x6c2ee6c2dc6c2cb6c2ba6c2a96c2986c2876c2766c2666c2556c2446c2336c22,
        0x36c2126c2026c1f16c1e16c1d16c1c06c1b06c1a06c1906c1806c1706c1606c1,
        0x506c1406c1306c1216c1116c1016c0f26c0e26c0d36c0c36c0b46c0a56c0956c,
        0x0866c0776c0686c0596c04a6c03b6c02c6c01d6c00f6c0006bff16bfe36bfd46,
        0xbfc66bfb76bfa96bf9a6bf8c6bf7e6bf706bf616bf536bf456bf376bf2a6bf1c,
        0x6bf0e6bf006bef26bee56bed76beca6bebc6beaf6bea16be946be876be796be6,
        0xc6be5f6be526be456be386be2b6be1e6be116be056bdf86bdeb6bddf6bdd26bd,
        0xc66bdb96bdad6bda06bd946bd886bd7c6bd706bd636bd576bd4b6bd406bd346b,
        0xd286bd1c6bd106bd056bcf96bced6bce26bcd66bccb6bcc06bcb46bca96bc9e6,
        0xbc936bc886bc7d6bc726bc676bc5c6bc516bc466bc3b6bc316bc266bc1b6bc11,
        0x6bc066bbfc6bbf26bbe76bbdd6bbd36bbc96bbbf6bbb46bbaa6bba06bb976bb8,
        0xd6bb836bb796bb6f6bb666bb5c6bb536bb496bb406bb366bb2d6bb246bb1a6bb,
        0x116bb086baff6baf66baed6bae46badb6bad26bac96bac16bab86baaf6baa76b,
        0xa9e6ba966ba8d6ba856ba7d6ba756ba6c6ba646ba5c6ba546ba4c6ba446ba3c6,
        0xba346ba2d6ba256ba1d6ba156ba0e6ba066b9ff6b9f76b9f06b9e96b9e16b9da,
        0x6b9d36b9cc6b9c56b9be6b9b76b9b06b9a96b9a26b99c6b9956b98e6b9886b98,
        0x16b97b6b9746b96e6b9686b9616b95b6b9556b94f6b9496b9436b93d6b9376b9,
        0x316b92b6b9266b9206b91a6b9156b90f6b90a6b9046b8ff6b8fa6b8f46b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cc6b8c76b8c36b8be6b8ba6b8b56b8b06,
        0xb8ac6b8a86b8a36b89f6b89b6b8976b8936b88e6b88a6b8876b8836b87f6b87b,
        0x6b8776b8746b8706b86c6b8696b8666b8626b85f6b85c6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 191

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
        checkHeight grid (reachTick 142 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 191 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 191 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 191 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 191 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 191 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 191 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P191
