import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf379bcb79b8879b2d79ab879a2e7998b798d57980c79730796437954,
        0x9794417932d7920e790e778fb878e8378d4978c0978ac6789827883b786f2785,
        0xa97846078317781d07808977f4477e0177cc077b8177a457790b777d4776a077,
        0x56e7744077315771ec770c776fa676e8776d6b76c5276b3d76a2a7691b7680e7,
        0x6705765ff764fc763fb762fe762037610b7601675f2375e3475d4775c5c75b74,
        0x75a8f759ac758cb757ed7571275638755617548c753b9752e97521a7514e7508,
        0x474fbb74ef574e3174d6e74cae74bef74b3274a77749be74906748507479c746,
        0xea7463974589744dc7442f74385742db742347418d740e97404573fa373f0273,
        0xe6373dc573d2873c8c73bf273b5973ac173a2b73995739017386e737dc7374b7,
        0x36bb7362d7359f7351373487733fd73373732eb73263731dd73157730d37304f,
        0x72fcc72f4b72eca72e4a72dca72d4c72ccf72c5272bd672b5b72ae172a68729e,
        0xf72977729007288a72815727a07272c726b972646725d472563724f272483724,
        0x14723a572337722ca7225e721f2721877211c720b27204971fe071f7871f1071,
        0xea971e4371ddd71d7871d1371caf71c4b71be871b8671b2471ac371a6271a017,
        0x19a171942718e37188571827717c97176d71710716b471659715fe715a371549,
        0x714ef714967143d713e57138d71336712df7128871232711dc7118771132710d,
        0xd710897103670fe270f8f70f3d70eeb70e9970e4770df670da670d5570d0570c,
        0xb670c6770c1870bc970b7b70b2d70ae070a9370a46709fa709ae709627091670,
        0x8cb7088170836707ec707a2707597070f706c77067e70636705ee705a67055f7,
        0x0518704d17048a70444703fe703b9703737032e702ea702a5702617021d701d9,
        0x701967015370110700cd7008b70049700076ffc56ff846ff436ff026fec26fe8,
        0x16fe416fe016fdc26fd826fd436fd046fcc66fc876fc496fc0b6fbce6fb906fb,
        0x536fb166fad96fa9d6fa606fa246f9e86f9ad6f9716f9366f8fb6f8c06f8866f,
        0x84b6f8116f7d76f79d6f7646f72a6f6f16f6b86f6806f6476f60f6f5d76f59f6,
        0xf5676f52f6f4f86f4c16f48a6f4536f41c6f3e66f3b06f37a6f3446f30e6f2d9,
        0x6f2a36f26e6f2396f2046f1d06f19b6f1676f1336f0ff6f0cb6f0986f0646f03,
        0x16effe6efcb6ef996ef666ef346ef016eecf6ee9d6ee6c6ee3a6ee096edd76ed,
        0xa66ed756ed456ed146ece46ecb36ec836ec536ec236ebf46ebc46eb956eb656e,
        0xb366eb076ead86eaaa6ea7b6ea4d6ea1f6e9f16e9c36e9956e9676e93a6e90c6,
        0xe8df6e8b26e8856e8586e82c6e7ff6e7d36e7a66e77a6e74e6e7226e6f76e6cb,
        0x6e6a06e6746e6496e61e6e5f36e5c86e59e6e5736e5496e51e6e4f46e4ca6e4a,
        0x06e4766e44d6e4236e3fa6e3d06e3a76e37e6e3556e32c6e3046e2db6e2b36e2,
        0x8a6e2626e23a6e2126e1ea6e1c26e19b6e1736e14c6e1256e0fd6e0d66e0af6e,
        0x0886e0626e03b6e0156dfee6dfc86dfa26df7c6df566df306df0a6dee56debf6,
        0xde9a6de746de4f6de2a6de056dde06ddbb6dd976dd726dd4e6dd296dd056dce1,
        0x6dcbd6dc996dc756dc516dc2e6dc0a6dbe76dbc36dba06db7d6db5a6db376db1,
        0x46daf16dace6daac6da896da676da456da236da006d9de6d9bd6d99b6d9796d9,
        0x576d9366d9146d8f36d8d26d8b16d8906d86f6d84e6d82d6d80c6d7ec6d7cb6d,
        0x7ab6d78a6d76a6d74a6d72a6d70a6d6ea6d6ca6d6ab6d68b6d66b6d64c6d62d6,
        0xd60d6d5ee6d5cf6d5b06d5916d5726d5536d5356d5166d4f86d4d96d4bb6d49c,
        0x6d47e6d4606d4426d4246d4066d3e96d3cb6d3ad6d3906d3726d3556d3386d31,
        0xa6d2fd6d2e06d2c36d2a66d28a6d26d6d2506d2346d2176d1fb6d1de6d1c26d1,
        0xa66d18a6d16e6d1526d1366d11a6d0fe6d0e36d0c76d0ac6d0906d0756d05a6d,
        0x03e6d0236d0086cfed6cfd26cfb76cf9d6cf826cf676cf4d6cf326cf186cefe6,
        0xcee36cec96ceaf6ce956ce7b6ce616ce476ce2e6ce146cdfa6cde16cdc76cdae,
        0x6cd956cd7c6cd626cd496cd306cd176ccfe6cce56cccd6ccb46cc9b6cc836cc6,
        0xa6cc526cc3a6cc216cc096cbf16cbd96cbc16cba96cb916cb796cb616cb4a6cb,
        0x326cb1b6cb036caec6cad46cabd6caa66ca8f6ca786ca616ca4a6ca336ca1c6c,
        0xa056c9ee6c9d86c9c16c9ab6c9946c97e6c9686c9516c93b6c9256c90f6c8f96,
        0xc8e36c8cd6c8b76c8a26c88c6c8766c8616c84b6c8366c8216c80b6c7f66c7e1,
        0x6c7cc6c7b76c7a26c78d6c7786c7636c74e6c73a6c7256c7106c6fc6c6e76c6d,
        0x36c6bf6c6aa6c6966c6826c66e6c65a6c6466c6326c61e6c60a6c5f76c5e36c5,
        0xcf6c5bc6c5a86c5956c5826c56e6c55b6c5486c5356c5226c50e6c4fc6c4e96c,
        0x4d66c4c36c4b06c49e6c48b6c4786c4666c4536c4416c42f6c41c6c40a6c3f86,
        0xc3e66c3d46c3c26c3b06c39e6c38c6c37b6c3696c3576c3466c3346c3236c311,
        0x6c3006c2ef6c2dd6c2cc6c2bb6c2aa6c2996c2886c2776c2666c2556c2446c23,
        0x46c2236c2136c2026c1f26c1e16c1d16c1c06c1b06c1a06c1906c1806c1706c1,
        0x606c1506c1406c1306c1206c1116c1016c0f16c0e26c0d26c0c36c0b46c0a46c,
        0x0956c0866c0776c0676c0586c0496c03a6c02c6c01d6c00e6bfff6bff06bfe26,
        0xbfd36bfc56bfb66bfa86bf996bf8b6bf7d6bf6f6bf616bf526bf446bf366bf28,
        0x6bf1b6bf0d6beff6bef16bee46bed66bec86bebb6bead6bea06be936be856be7,
        0x86be6b6be5e6be516be446be376be2a6be1d6be106be036bdf66bdea6bddd6bd,
        0xd16bdc46bdb86bdab6bd9f6bd936bd866bd7a6bd6e6bd626bd566bd4a6bd3e6b,
        0xd326bd266bd1a6bd0f6bd036bcf76bcec6bce06bcd56bcc96bcbe6bcb36bca76,
        0xbc9c6bc916bc866bc7b6bc706bc656bc5a6bc4f6bc446bc396bc2f6bc246bc19,
        0x6bc0f6bc046bbfa6bbf06bbe56bbdb6bbd16bbc76bbbc6bbb26bba86bb9e6bb9,
        0x46bb8b6bb816bb776bb6d6bb646bb5a6bb506bb476bb3d6bb346bb2b6bb216bb,
        0x186bb0f6bb066bafd6baf46baeb6bae26bad96bad06bac76babf6bab66baad6b,
        0xaa56ba9c6ba946ba8b6ba836ba7b6ba726ba6a6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba326ba2a6ba236ba1b6ba136ba0c6ba046b9fd6b9f56b9ee6b9e76b9df,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a06b99a6b9936b98c6b98,
        0x66b97f6b9796b9726b96c6b9666b95f6b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b9296b9246b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c66b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8336b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf979bdf79ba979b5a79af279a73799dc79930798707979d796b9795c5794c,
        0x4793b67929c791797904e78f1c78de478ca778b6678a22788dd787957864c785,
        0x03783ba782727812b77fe577ea177d5f77c1f77ae1779a67786e777387760677,
        0x4d6773a97727f771587703576f1576df876cdd76bc676ab2769a276894767897,
        0x66817657c7647b7637b7627f761867609075f9c75eab75dbd75cd175be875b01,
        0x75a1d7593b7585c7577f756a4755cc754f6754227535175281751b4750e87501,
        0xf74f5874e9274dcf74d0e74c4e74b9074ad474a1a74962748ab747f674743746,
        0x91745e17453274485743da7433074287741e07413b7409673ff473f5273eb273,
        0xe1373d7673cda73c3f73ba573b0d73a76739e07394b738b77382573793737037,
        0x3674735e673559734cd73442733b87332f732a7732207319a73115730917300d,
        0x72f8b72f0a72e8972e0a72d8b72d0d72c9072c1472b9872b1e72aa472a2b729b,
        0x37293c728c57284f727da72766726f27267f7260d7259b7252b724ba7244b723,
        0xdc7236e723017229472228721bc72151720e77207d7201471fac71f4471edd71,
        0xe7671e1071daa71d4571ce171c7d71c1a71bb771b5571af371a9271a31719d17,
        0x197271912718b471856717f87179b7173e716e2716867162b715d0715767151c,
        0x714c37146a71411713b9713617130a712b37125d71207711b17115c71108710b,
        0x37105f7100c70fb970f6670f1470ec270e7070e1f70dce70d7d70d2d70cde70c,
        0x8e70c3f70bf170ba270b5470b0770ab970a6c70a20709d4709887093c708f170,
        0x8a67085b70811707c77077d70734706eb706a27065a70612705ca705827053b7,
        0x04f4704ae7046770421703db70396703517030c702c7702837023f701fb701b7,
        0x7017470131700ee700ac7006a700286ffe66ffa56ff636ff226fee26fea16fe6,
        0x16fe216fde26fda26fd636fd246fce56fca76fc686fc2a6fbed6fbaf6fb726fb,
        0x356faf86fabb6fa7f6fa426fa066f9cb6f98f6f9546f9196f8de6f8a36f8686f,
        0x82e6f7f46f7ba6f7816f7476f70e6f6d56f69c6f6636f62b6f5f36f5bb6f5836,
        0xf54b6f5146f4dc6f4a56f46e6f4386f4016f3cb6f3956f35f6f3296f2f36f2be,
        0x6f2896f2546f21f6f1ea6f1b66f1816f14d6f1196f0e56f0b26f07e6f04b6f01,
        0x86efe56efb26ef7f6ef4d6ef1a6eee86eeb66ee846ee536ee216edf06edbf6ed,
        0x8e6ed5d6ed2c6ecfc6eccb6ec9b6ec6b6ec3b6ec0b6ebdc6ebac6eb7d6eb4e6e,
        0xb1f6eaf06eac16ea936ea646ea366ea086e9da6e9ac6e97e6e9506e9236e8f66,
        0xe8c96e89c6e86f6e8426e8156e7e96e7bd6e7906e7646e7386e70d6e6e16e6b5,
        0x6e68a6e65f6e6346e6096e5de6e5b36e5886e55e6e5336e5096e4df6e4b56e48,
        0xb6e4626e4386e40e6e3e56e3bc6e3936e36a6e3416e3186e2ef6e2c76e29f6e2,
        0x766e24e6e2266e1fe6e1d66e1af6e1876e1606e1386e1116e0ea6e0c36e09c6e,
        0x0756e04e6e0286e0016dfdb6dfb56df8f6df696df436df1d6def76ded26deac6,
        0xde876de626de3d6de176ddf36ddce6dda96dd846dd606dd3b6dd176dcf36dccf,
        0x6dcab6dc876dc636dc3f6dc1c6dbf86dbd56dbb26db8e6db6b6db486db256db0,
        0x26dae06dabd6da9b6da786da566da346da126d9ef6d9ce6d9ac6d98a6d9686d9,
        0x476d9256d9046d8e36d8c16d8a06d87f6d85e6d83d6d81d6d7fc6d7db6d7bb6d,
        0x79b6d77a6d75a6d73a6d71a6d6fa6d6da6d6ba6d69b6d67b6d65c6d63c6d61d6,
        0xd5fe6d5de6d5bf6d5a06d5826d5636d5446d5256d5076d4e86d4ca6d4ac6d48d,
        0x6d46f6d4516d4336d4156d3f76d3da6d3bc6d39e6d3816d3646d3466d3296d30,
        0xc6d2ef6d2d26d2b56d2986d27b6d25e6d2426d2256d2096d1ec6d1d06d1b46d1,
        0x986d17c6d1606d1446d1286d10c6d0f16d0d56d0b96d09e6d0826d0676d04c6d,
        0x0316d0166cffb6cfe06cfc56cfaa6cf8f6cf756cf5a6cf406cf256cf0b6cef16,
        0xced66cebc6cea26ce886ce6e6ce546ce3b6ce216ce076cdee6cdd46cdbb6cda1,
        0x6cd886cd6f6cd566cd3d6cd246cd0b6ccf26ccd96ccc06cca86cc8f6cc776cc5,
        0xe6cc466cc2d6cc156cbfd6cbe56cbcd6cbb56cb9d6cb856cb6d6cb566cb3e6cb,
        0x266cb0f6caf76cae06cac96cab16ca9a6ca836ca6c6ca556ca3e6ca276ca116c,
        0x9fa6c9e36c9cd6c9b66c9a06c9896c9736c95c6c9466c9306c91a6c9046c8ee6,
        0xc8d86c8c26c8ad6c8976c8816c86c6c8566c8416c82b6c8166c8016c7eb6c7d6,
        0x6c7c16c7ac6c7976c7826c76d6c7596c7446c72f6c71b6c7066c6f26c6dd6c6c,
        0x96c6b56c6a06c68c6c6786c6646c6506c63c6c6286c6146c6016c5ed6c5d96c5,
        0xc66c5b26c59f6c58b6c5786c5656c5516c53e6c52b6c5186c5056c4f26c4df6c,
        0x4cc6c4ba6c4a76c4946c4826c46f6c45d6c44a6c4386c4266c4136c4016c3ef6,
        0xc3dd6c3cb6c3b96c3a76c3956c3836c3726c3606c34e6c33d6c32b6c31a6c308,
        0x6c2f76c2e66c2d56c2c36c2b26c2a16c2906c27f6c26e6c25e6c24d6c23c6c22,
        0xb6c21b6c20a6c1fa6c1e96c1d96c1c96c1b86c1a86c1986c1886c1786c1686c1,
        0x586c1486c1386c1286c1196c1096c0f96c0ea6c0da6c0cb6c0bb6c0ac6c09d6c,
        0x08d6c07e6c06f6c0606c0516c0426c0336c0246c0156c0076bff86bfe96bfdb6,
        0xbfcc6bfbd6bfaf6bfa16bf926bf846bf766bf686bf5a6bf4b6bf3d6bf2f6bf22,
        0x6bf146bf066bef86beea6bedd6becf6bec26beb46bea76be996be8c6be7f6be7,
        0x16be646be576be4a6be3d6be306be236be166be0a6bdfd6bdf06bde36bdd76bd,
        0xca6bdbe6bdb16bda56bd996bd8c6bd806bd746bd686bd5c6bd506bd446bd386b,
        0xd2c6bd206bd146bd096bcfd6bcf16bce66bcda6bccf6bcc46bcb86bcad6bca26,
        0xbc966bc8b6bc806bc756bc6a6bc5f6bc546bc4a6bc3f6bc346bc296bc1f6bc14,
        0x6bc0a6bbff6bbf56bbea6bbe06bbd66bbcc6bbc26bbb76bbad6bba36bb996bb9,
        0x06bb866bb7c6bb726bb686bb5f6bb556bb4c6bb426bb396bb2f6bb266bb1d6bb,
        0x146bb0a6bb016baf86baef6bae66badd6bad46bacc6bac36baba6bab26baa96b,
        0xaa06ba986ba8f6ba876ba7f6ba766ba6e6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2e6ba266ba1f6ba176ba0f6ba086ba006b9f96b9f26b9ea6b9e36b9dc,
        0x6b9d56b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a46b99d6b9966b9906b9896b98,
        0x26b97c6b9756b96f6b9696b9626b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9266b9216b91b6b9166b9106b90a6b9056b9006b8fa6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 199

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
        checkHeight grid (reachTick 142 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 199 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 199 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 199 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 199 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 199 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 199 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P199
