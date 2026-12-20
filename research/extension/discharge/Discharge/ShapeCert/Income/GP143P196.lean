import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff878fdf78fb578f7b78f3178ed978e7078dfa78d7678ce578c4878ba,
        0x078aed78a2f7896878899787c3786e5786017851778429783367824078145780,
        0x4877f4977e4877d4577c4177b3c77a37779327782d77728776237751f7741c77,
        0x31a77219771197701b76f1e76e2376d2976c3176b3a76a467695376862767737,
        0x66867659b764b2763ca762e576202761207604175f6375e8875dae75cd675c01,
        0x75b2d75a5b7598b758bd757f0757267565d75596754d17540d7534b7528b751c,
        0xd751107505574f9c74ee474e2e74d7974cc674c1474b6474ab574a087495c748,
        0xb27480974762746bb7461774573744d17443074390742f274255741b97411e74,
        0x08573fed73f5573ec073e2b73d9773d0473c7373be273b5373ac573a37739ab7,
        0x3920738957380c73784736fc73676735f07356c734e873465733e473363732e2,
        0x73263731e573167730ea7306e72ff372f7972eff72e8772e0e72d9772d2172ca,
        0xb72c3672bc272b4e72adb72a69729f77298772917728a772838727ca7275d726,
        0xf07268472618725ad72543724d972470724077239f72338722d17226b7220572,
        0x1a07213c720d8720747201271faf71f4d71eec71e8b71e2b71dcb71d6c71d0d7,
        0x1caf71c5171bf471b9771b3b71adf71a8371a28719ce719747191a718c171868,
        0x71810717b8717617170a716b37165d71607715b27155d71509714b4714617140,
        0xd713ba7136871316712c47127371222711d17118171131710e1710927104370f,
        0xf470fa670f5970f0b70ebe70e7170e2570dd970d8d70d4170cf670cab70c6170,
        0xc1770bcd70b8370b3a70af170aa970a6070a18709d17098970942708fb708b57,
        0x086f70829707e37079e7075970714706cf7068b7064770603705c07057d7053a,
        0x704f7704b57047370431703ef703ae7036d7032c702eb702ab7026b7022b701e,
        0xb701ac7016d7012e700ef700b170073700356fff76ffba6ff7c6ff3f6ff026fe,
        0xc66fe8a6fe4d6fe116fdd66fd9a6fd5f6fd246fce96fcae6fc746fc3a6fc006f,
        0xbc66fb8c6fb536fb1a6fae16faa86fa706fa376f9ff6f9c76f98f6f9586f9206,
        0xf8e96f8b26f87b6f8446f80e6f7d86f7a26f76c6f7366f7016f6cb6f6966f661,
        0x6f62c6f5f86f5c36f58f6f55b6f5276f4f36f4bf6f48c6f4596f4266f3f36f3c,
        0x06f38d6f35b6f3296f2f76f2c56f2936f2616f2306f1ff6f1ce6f19d6f16c6f1,
        0x3b6f10b6f0da6f0aa6f07a6f04a6f01a6efeb6efbb6ef8c6ef5d6ef2e6eeff6e,
        0xed16eea26ee746ee456ee176ede96edbc6ed8e6ed606ed336ed066ecd96ecac6,
        0xec7f6ec526ec266ebf96ebcd6eba16eb756eb496eb1d6eaf16eac66ea9b6ea6f,
        0x6ea446ea196e9ee6e9c46e9996e96f6e9446e91a6e8f06e8c66e89c6e8736e84,
        0x96e8206e7f66e7cd6e7a46e77b6e7526e72a6e7016e6d86e6b06e6886e6606e6,
        0x386e6106e5e86e5c06e5996e5716e54a6e5236e4fc6e4d56e4ae6e4876e4616e,
        0x43a6e4146e3ed6e3c76e3a16e37b6e3556e3306e30a6e2e46e2bf6e29a6e2746,
        0xe24f6e22a6e2056e1e16e1bc6e1976e1736e14e6e12a6e1066e0e26e0be6e09a,
        0x6e0766e0536e02f6e00c6dfe86dfc56dfa26df7f6df5c6df396df166def36ded,
        0x16deae6de8c6de6a6de476de256de036dde16ddc06dd9e6dd7c6dd5b6dd396dd,
        0x186dcf76dcd56dcb46dc936dc726dc526dc316dc106dbf06dbcf6dbaf6db8f6d,
        0xb6f6db4e6db2e6db0f6daef6dacf6daaf6da906da706da516da326da126d9f36,
        0xd9d46d9b56d9966d9786d9596d93a6d91c6d8fd6d8df6d8c16d8a26d8846d866,
        0x6d8486d82a6d80d6d7ef6d7d16d7b46d7966d7796d75c6d73e6d7216d7046d6e,
        0x76d6ca6d6ad6d6916d6746d6576d63b6d61f6d6026d5e66d5ca6d5ae6d5916d5,
        0x766d55a6d53e6d5226d5066d4eb6d4cf6d4b46d4986d47d6d4626d4476d42c6d,
        0x4116d3f66d3db6d3c06d3a56d38b6d3706d3566d33b6d3216d3076d2ed6d2d36,
        0xd2b86d29e6d2856d26b6d2516d2376d21e6d2046d1eb6d1d16d1b86d19f6d185,
        0x6d16c6d1536d13a6d1216d1086d0f06d0d76d0be6d0a66d08d6d0756d05c6d04,
        0x46d02c6d0146cffc6cfe46cfcc6cfb46cf9c6cf846cf6c6cf556cf3d6cf266cf,
        0x0e6cef76cee06cec86ceb16ce9a6ce836ce6c6ce556ce3e6ce276ce116cdfa6c,
        0xde36cdcd6cdb66cda06cd8a6cd736cd5d6cd476cd316cd1b6cd056ccef6ccd96,
        0xccc46ccae6cc986cc836cc6d6cc586cc426cc2d6cc186cc026cbed6cbd86cbc3,
        0x6cbae6cb996cb846cb706cb5b6cb466cb326cb1d6cb096caf46cae06cacc6cab,
        0x76caa36ca8f6ca7b6ca676ca536ca3f6ca2b6ca186ca046c9f06c9dd6c9c96c9,
        0xb66c9a26c98f6c97c6c9686c9556c9426c92f6c91c6c9096c8f66c8e36c8d16c,
        0x8be6c8ab6c8996c8866c8746c8616c84f6c83d6c82a6c8186c8066c7f46c7e26,
        0xc7d06c7be6c7ac6c79a6c7896c7776c7656c7546c7426c7316c71f6c70e6c6fd,
        0x6c6eb6c6da6c6c96c6b86c6a76c6966c6856c6746c6636c6536c6426c6316c62,
        0x16c6106c6006c5ef6c5df6c5cf6c5bf6c5ae6c59e6c58e6c57e6c56e6c55e6c5,
        0x4e6c53f6c52f6c51f6c50f6c5006c4f06c4e16c4d16c4c26c4b36c4a36c4946c,
        0x4856c4766c4676c4586c4496c43a6c42b6c41c6c40e6c3ff6c3f06c3e26c3d36,
        0xc3c56c3b66c3a86c39a6c38b6c37d6c36f6c3616c3536c3456c3376c3296c31b,
        0x6c30d6c3006c2f26c2e46c2d76c2c96c2bc6c2ae6c2a16c2946c2866c2796c26,
        0xc6c25f6c2526c2456c2386c22b6c21e6c2116c2056c1f86c1eb6c1df6c1d26c1,
        0xc66c1b96c1ad6c1a16c1946c1886c17c6c1706c1646c1586c14c6c1406c1346c,
        0x1286c11d6c1116c1056c0fa6c0ee6c0e36c0d76c0cc6c0c06c0b56c0aa6c09f6,
        0xc0946c0886c07d6c0726c0676c05d6c0526c0476c03c6c0326c0276c01c6c012,
        0x6c0076bffd6bff36bfe86bfde6bfd46bfca6bfc06bfb66bfac6bfa26bf986bf8,
        0xe6bf846bf7a6bf716bf676bf5d6bf546bf4a6bf416bf376bf2e6bf256bf1c6bf,
        0x126bf096bf006bef76beee6bee56bedc6bed46becb6bec26beb96beb16bea86b,
        0xea06be976be8f6be876be7e6be766be6e6be666be5e6be566be4e6be466be3e6,
        0xbe366be2e6be266be1f6be176be0f6be086be006bdf96bdf26bdea6bde36bddc,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda46bd9d6bd976bd906bd896bd8,
        0x36bd7c6bd766bd706bd696bd636bd5d6bd576bd506bd4a6bd446bd3e6bd396bd,
        0x336bd2d6bd276bd216bd1c6bd166bd116bd0b6bd066bd006bcfb6bcf66bcf16b,
        0xcec6bce66bce16bcdc6bcd76bcd36bcce6bcc96bcc46bcc06bcbb6bcb66bcb26,
        0xbcae6bca96bca56bca06bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffc78feb78fca78f9878f5678f0578ea478e3578db878d2e78c9678bf378b4,
        0x678a8d789cb789007882d78753786737858c7849f783af782ba781c1780c677f,
        0xc877ec877dc677cc277bbe77ab9779b4778ae777a9776a4775a07749d7739a77,
        0x298771987709976f9b76e9f76da576cac76bb476abf769cb768da767ea766fc7,
        0x660f765257643d763577627376190760b075fd175ef575e1a75d4275c6b75b96,
        0x75ac3759f275923758567578a756c1755f9755337546e753ac752eb7522c7516,
        0xe750b274ff874f3f74e8874dd374d1f74c6d74bbc74b0c74a5e749b274907748,
        0x5d747b57470e74669745c47452274480743e074341742a3742077416b740d174,
        0x03873fa173f0a73e7573de073d4d73cbb73c2a73b9a73b0b73a7e739f1739657,
        0x38da73850737c873740736b973633735ae7352a734a773424733a373322732a3,
        0x73224731a673129730ac7303172fb672f3c72ec372e4a72dd372d5c72ce672c7,
        0x072bfc72b8872b1472aa272a30729bf7294e728df72870728017279372726726,
        0xba7264e725e2725787250e724a47243c723d37236c723057229e72238721d372,
        0x16e7210a720a67204371fe071f7e71f1d71ebc71e5b71dfb71d9b71d3c71cde7,
        0x1c8071c2271bc571b6971b0d71ab171a56719fb719a171947718ed718957183c,
        0x717e47178c71735716de7168871632715dd7158771533714de7148a71437713e,
        0x4713917133f712ed7129b7124a711f9711a97115871109710b97106a7101c70f,
        0xcd70f7f70f3270ee470e9770e4b70dff70db370d6770d1c70cd170c8670c3c70,
        0xbf270ba870b5f70b1670acd70a8570a3c709f5709ad709667091f708d8708927,
        0x084c70806707c07077b70736706f2706ad7066970625705e27059e7055b70518,
        0x704d6704947045270410703ce7038d7034c7030c702cb7028b7024b7020b701c,
        0xc7018c7014d7010f700d07009270054700166ffd86ff9b6ff5e6ff216fee46fe,
        0xa86fe6b6fe2f6fdf46fdb86fd7d6fd416fd066fccc6fc916fc576fc1d6fbe36f,
        0xba96fb706fb366fafd6fac46fa8c6fa536fa1b6f9e36f9ab6f9736f93c6f9056,
        0xf8cd6f8976f8606f8296f7f36f7bd6f7876f7516f71b6f6e66f6b16f67b6f647,
        0x6f6126f5dd6f5a96f5756f5416f50d6f4d96f4a66f4726f43f6f40c6f3d96f3a,
        0x76f3746f3426f3106f2de6f2ac6f27a6f2496f2176f1e66f1b56f1846f1536f1,
        0x236f0f26f0c26f0926f0626f0326f0036efd36efa46ef756ef466ef176eee86e,
        0xeb96ee8b6ee5c6ee2e6ee006edd26eda56ed776ed4a6ed1c6ecef6ecc26ec956,
        0xec686ec3c6ec0f6ebe36ebb76eb8b6eb5f6eb336eb076eadc6eab06ea856ea5a,
        0x6ea2f6ea046e9d96e9ae6e9846e95a6e92f6e9056e8db6e8b16e8886e85e6e83,
        0x46e80b6e7e26e7b96e7906e7676e73e6e7156e6ed6e6c46e69c6e6746e64c6e6,
        0x246e5fc6e5d46e5ad6e5856e55e6e5376e50f6e4e86e4c16e49b6e4746e44d6e,
        0x4276e4016e3da6e3b46e38e6e3686e3426e31d6e2f76e2d26e2ac6e2876e2626,
        0xe23d6e2186e1f36e1ce6e1aa6e1856e1616e13c6e1186e0f46e0d06e0ac6e088,
        0x6e0646e0416e01d6dffa6dfd76dfb36df906df6d6df4a6df276df056dee26dec,
        0x06de9d6de7b6de586de366de146ddf26ddd06ddaf6dd8d6dd6b6dd4a6dd296dd,
        0x076dce66dcc56dca46dc836dc626dc416dc216dc006dbe06dbbf6db9f6db7f6d,
        0xb5e6db3e6db1e6daff6dadf6dabf6daa06da806da616da416da226da036d9e46,
        0xd9c56d9a66d9876d9686d94a6d92b6d90d6d8ee6d8d06d8b26d8936d8756d857,
        0x6d8396d81c6d7fe6d7e06d7c36d7a56d7886d76a6d74d6d7306d7136d6f66d6d,
        0x96d6bc6d69f6d6826d6666d6496d62d6d6106d5f46d5d86d5bc6d59f6d5836d5,
        0x686d54c6d5306d5146d4f96d4dd6d4c26d4a66d48b6d4706d4546d4396d41e6d,
        0x4036d3e86d3ce6d3b36d3986d37e6d3636d3496d32e6d3146d2fa6d2e06d2c56,
        0xd2ab6d2926d2786d25e6d2446d22a6d2116d1f76d1de6d1c56d1ab6d1926d179,
        0x6d1606d1476d12e6d1156d0fc6d0e36d0cb6d0b26d0996d0816d0696d0506d03,
        0x86d0206d0086cff06cfd86cfc06cfa86cf906cf786cf616cf496cf316cf1a6cf,
        0x036ceeb6ced46cebd6cea66ce8e6ce776ce616ce4a6ce336ce1c6ce056cdef6c,
        0xdd86cdc26cdab6cd956cd7f6cd686cd526cd3c6cd266cd106ccfa6cce46ccce6,
        0xccb96cca36cc8d6cc786cc626cc4d6cc386cc226cc0d6cbf86cbe36cbce6cbb9,
        0x6cba46cb8f6cb7a6cb656cb516cb3c6cb276cb136cafe6caea6cad66cac16caa,
        0xd6ca996ca856ca716ca5d6ca496ca356ca216ca0e6c9fa6c9e66c9d36c9bf6c9,
        0xac6c9996c9856c9726c95f6c94c6c9396c9266c9136c9006c8ed6c8da6c8c76c,
        0x8b56c8a26c88f6c87d6c86a6c8586c8466c8336c8216c80f6c7fd6c7eb6c7d96,
        0xc7c76c7b56c7a36c7916c7806c76e6c75c6c74b6c7396c7286c7176c7056c6f4,
        0x6c6e36c6d26c6c16c6af6c69f6c68e6c67d6c66c6c65b6c64a6c63a6c6296c61,
        0x96c6086c5f86c5e76c5d76c5c76c5b66c5a66c5966c5866c5766c5666c5566c5,
        0x466c5376c5276c5176c5086c4f86c4e96c4d96c4ca6c4ba6c4ab6c49c6c48d6c,
        0x47d6c46e6c45f6c4506c4416c4336c4246c4156c4066c3f86c3e96c3da6c3cc6,
        0xc3be6c3af6c3a16c3936c3846c3766c3686c35a6c34c6c33e6c3306c3226c314,
        0x6c3076c2f96c2eb6c2de6c2d06c2c36c2b56c2a86c29a6c28d6c2806c2736c26,
        0x66c2586c24b6c23e6c2326c2256c2186c20b6c1fe6c1f26c1e56c1d96c1cc6c1,
        0xc06c1b36c1a76c19b6c18e6c1826c1766c16a6c15e6c1526c1466c13a6c12e6c,
        0x1226c1176c10b6c0ff6c0f46c0e86c0dd6c0d16c0c66c0bb6c0af6c0a46c0996,
        0xc08e6c0836c0786c06d6c0626c0576c04c6c0426c0376c02c6c0226c0176c00d,
        0x6c0026bff86bfed6bfe36bfd96bfcf6bfc56bfbb6bfb16bfa76bf9d6bf936bf8,
        0x96bf7f6bf756bf6c6bf626bf596bf4f6bf466bf3c6bf336bf2a6bf206bf176bf,
        0x0e6bf056befc6bef36beea6bee16bed86becf6bec66bebe6beb56bead6bea46b,
        0xe9c6be936be8b6be826be7a6be726be6a6be626be5a6be526be4a6be426be3a6,
        0xbe326be2a6be226be1b6be136be0c6be046bdfd6bdf56bdee6bde76bddf6bdd8,
        0x6bdd16bdca6bdc36bdbc6bdb56bdae6bda76bda16bd9a6bd936bd8d6bd866bd8,
        0x06bd796bd736bd6c6bd666bd606bd5a6bd546bd4d6bd476bd416bd3b6bd366bd,
        0x306bd2a6bd246bd1f6bd196bd146bd0e6bd096bd036bcfe6bcf96bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc76bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 196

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
        checkHeight grid (reachTick 143 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 196 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 196 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 196 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 196 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 196 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 196 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P196
