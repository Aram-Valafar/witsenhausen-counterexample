import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfb77bee77bd777bb777b8e77b5e77b2477ae277a9877a45779eb7798,
        0xb77922778b37783d777c17773f776b87762b775997750377468773c977326772,
        0x7f771d5771287707976fc676f1276e5b76da376ce876c2d76b6f76ab1769f376,
        0x93276872767b1766ef7662e7656c764aa763e87632676265761a3760e3760227,
        0x5f6275ea375de475d2675c6875bac75af075a357597a758c175809757517569b,
        0x755e5755317547d753cb7531975269751b97510b7505e74fb274f0674e5c74db,
        0x374d0b74c6474bbe74b1a74a76749d37493274891747f274753746b67461a745,
        0x7e744e47444b743b27431b74285741f07415b740c87403673fa473f1473e8473,
        0xdf573d6873cdb73c4f73bc473b3a73ab173a29739a17391a73895738107378c7,
        0x3709736867360573584735047348573406733897330c73290732147319a73120,
        0x730a77302e72fb772f4072ec972e5472ddf72d6b72cf772c8472c1272ba172b3,
        0x072abf72a50729e17297272905728987282b727bf72754726e97267f72615725,
        0xad72544724dc724757240e723a872342722dd7227972215721b17214e720ec72,
        0x08a7202871fc771f6771f0771ea771e4871dea71d8c71d2e71cd171c7471c187,
        0x1bbc71b6171b0671aac71a52719f87199f71947718ee718967183f717e871791,
        0x7173b716e6716907163b715e7715927153f714eb7149871445713f3713a17135,
        0x0712ff712ae7125d7120d711bd7116e7111f710d0710827103470fe670f9970f,
        0x4c70eff70eb370e6770e1b70dd070d8570d3a70cf070ca670c5c70c1270bc970,
        0xb8070b3870aef70aa770a6070a18709d17098a70944708fe708b8708727082d7,
        0x07e7707a37075e7071a706d6706927064e7060b705c8705867054370501704bf,
        0x7047d7043c703fb703ba7037970339702f8702b87027970239701fa701bb7017,
        0xc7013e700ff700c17008370046700086ffcb6ff8e6ff526ff156fed96fe9d6fe,
        0x616fe256fdea6fdaf6fd746fd396fcfe6fcc46fc8a6fc506fc166fbdd6fba36f,
        0xb6a6fb316faf86fac06fa876fa4f6fa176f9e06f9a86f9716f9396f9026f8cc6,
        0xf8956f85e6f8286f7f26f7bc6f7876f7516f71c6f6e66f6b16f67d6f6486f614,
        0x6f5df6f5ab6f5776f5436f5106f4dc6f4a96f4766f4436f4106f3de6f3ab6f37,
        0x96f3476f3156f2e36f2b16f2806f24f6f21d6f1ec6f1bc6f18b6f15a6f12a6f0,
        0xfa6f0ca6f09a6f06a6f03a6f00b6efdc6efac6ef7d6ef4e6ef206eef16eec36e,
        0xe946ee666ee386ee0a6eddd6edaf6ed826ed546ed276ecfa6eccd6eca06ec746,
        0xec476ec1b6ebef6ebc36eb976eb6b6eb3f6eb146eae86eabd6ea926ea676ea3c,
        0x6ea116e9e66e9bc6e9916e9676e93d6e9136e8e96e8bf6e8966e86c6e8436e81,
        0x96e7f06e7c76e79e6e7756e74d6e7246e6fc6e6d36e6ab6e6836e65b6e6336e6,
        0x0c6e5e46e5bc6e5956e56e6e5476e51f6e4f96e4d26e4ab6e4846e45e6e4376e,
        0x4116e3eb6e3c56e39f6e3796e3536e32e6e3086e2e36e2bd6e2986e2736e24e6,
        0xe2296e2046e1e06e1bb6e1976e1726e14e6e12a6e1066e0e26e0be6e09a6e077,
        0x6e0536e0306e00c6dfe96dfc66dfa36df806df5d6df3a6df176def56ded26deb,
        0x06de8e6de6b6de496de276de056dde36ddc26dda06dd7f6dd5d6dd3c6dd1a6dc,
        0xf96dcd86dcb76dc966dc756dc556dc346dc146dbf36dbd36dbb26db926db726d,
        0xb526db326db126daf36dad36dab36da946da756da556da366da176d9f86d9d96,
        0xd9ba6d99b6d97c6d95e6d93f6d9216d9026d8e46d8c66d8a86d88a6d86c6d84e,
        0x6d8306d8126d7f46d7d76d7b96d79c6d77f6d7616d7446d7276d70a6d6ed6d6d,
        0x06d6b46d6976d67a6d65e6d6416d6256d6096d5ec6d5d06d5b46d5986d57c6d5,
        0x606d5446d5296d50d6d4f26d4d66d4bb6d49f6d4846d4696d44e6d4336d4186d,
        0x3fd6d3e26d3c76d3ad6d3926d3786d35d6d3436d3296d30e6d2f46d2da6d2c06,
        0xd2a66d28c6d2726d2596d23f6d2266d20c6d1f36d1d96d1c06d1a76d18d6d174,
        0x6d15b6d1426d1296d1116d0f86d0df6d0c76d0ae6d0966d07d6d0656d04c6d03,
        0x46d01c6d0046cfec6cfd46cfbc6cfa46cf8d6cf756cf5d6cf466cf2e6cf176cf,
        0x006cee86ced16ceba6cea36ce8c6ce756ce5e6ce476ce306ce1a6ce036cdec6c,
        0xdd66cdbf6cda96cd936cd7c6cd666cd506cd3a6cd246cd0e6ccf86cce26cccd6,
        0xccb76cca16cc8c6cc766cc616cc4b6cc366cc216cc0c6cbf76cbe16cbcc6cbb8,
        0x6cba36cb8e6cb796cb646cb506cb3b6cb276cb126cafe6cae96cad56cac16caa,
        0xd6ca996ca846ca706ca5d6ca496ca356ca216ca0d6c9fa6c9e66c9d36c9bf6c9,
        0xac6c9986c9856c9726c95f6c94c6c9396c9266c9136c9006c8ed6c8da6c8c76c,
        0x8b56c8a26c8906c87d6c86b6c8586c8466c8346c8226c8106c7fd6c7eb6c7d96,
        0xc7c86c7b66c7a46c7926c7806c76f6c75d6c74c6c73a6c7296c7176c7066c6f5,
        0x6c6e46c6d36c6c26c6b16c6a06c68f6c67e6c66d6c65c6c64c6c63b6c62a6c61,
        0xa6c6096c5f96c5e96c5d86c5c86c5b86c5a86c5986c5886c5786c5686c5586c5,
        0x486c5386c5296c5196c5096c4fa6c4ea6c4db6c4cb6c4bc6c4ad6c49e6c48e6c,
        0x47f6c4706c4616c4526c4436c4346c4266c4176c4086c3fa6c3eb6c3dc6c3ce6,
        0xc3c06c3b16c3a36c3956c3866c3786c36a6c35c6c34e6c3406c3326c3246c316,
        0x6c3096c2fb6c2ed6c2e06c2d26c2c56c2b76c2aa6c29d6c28f6c2826c2756c26,
        0x86c25b6c24e6c2416c2346c2276c21a6c20d6c2016c1f46c1e86c1db6c1ce6c1,
        0xc26c1b66c1a96c19d6c1916c1856c1786c16c6c1606c1546c1486c13d6c1316c,
        0x1256c1196c10e6c1026c0f66c0eb6c0df6c0d46c0c96c0bd6c0b26c0a76c09c6,
        0xc0916c0856c07a6c0706c0656c05a6c04f6c0446c03a6c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdc6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xc6bf826bf786bf6e6bf656bf5b6bf526bf486bf3f6bf356bf2c6bf236bf1a6bf,
        0x106bf076befe6bef56beec6bee36bedb6bed26bec96bec06beb86beaf6bea76b,
        0xe9e6be966be8d6be856be7d6be746be6c6be646be5c6be546be4c6be446be3c6,
        0xbe346be2d6be256be1d6be166be0e6be076bdff6bdf86bdf06bde96bde26bddb,
        0x6bdd46bdcc6bdc56bdbe6bdb76bdb16bdaa6bda36bd9c6bd966bd8f6bd886bd8,
        0x26bd7b6bd756bd6f6bd686bd626bd5c6bd566bd506bd4a6bd446bd3e6bd386bd,
        0x326bd2c6bd266bd216bd1b6bd166bd106bd0b6bd056bd006bcfb6bcf56bcf06b,
        0xceb6bce66bce16bcdc6bcd76bcd26bccd6bcc96bcc46bcbf6bcbb6bcb66bcb26,
        0xbcad6bca96bca46bca06bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc786bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc346bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfe77bf577be277bc777ba377b7677b4177b0377abd77a6e77a18779bb7795,
        0x6778eb77878777ff77780776fb77671775e27754e774b57741877377772d2772,
        0x2a7717e770d07701f76f6b76eb676dfe76d4576c8a76bce76b1076a527699276,
        0x8d276811767507668e765cc7650b7644876387762c576204761427608275fc17,
        0x5f0275e4375d8475cc675c0975b4d75a92759d77591d75865757ad756f675640,
        0x7558b754d77542475372752c07521175162750b47500774f5c74eb174e0774d5,
        0xf74cb774c1174b6c74ac874a2474982748e174841747a27470474667745cc745,
        0x3174497743fe74366742d07423a741a5741117407e73fec73f5b73ecc73e3c73,
        0xdae73d2173c9573c0973b7f73af573a6c739e57395e738d773852737ce7374a7,
        0x36c773645735c473544734c473445733c77334a732ce73252731d77315d730e3,
        0x7306a72ff272f7b72f0472e8e72e1972da572d3172cbe72c4b72bd972b6872af,
        0x772a8772a18729aa7293b728ce72861727f5727897271e726b47264a725e1725,
        0x7872510724a872441723db7237572310722ab72247721e3721807211d720bb72,
        0x05971ff871f9771f3771ed771e7871e1971dbb71d5d71cff71ca371c4671bea7,
        0x1b8f71b3471ad971a7f71a25719cc719737191a718c27186b71813717bd71766,
        0x71710716bb7166671611715bc7156871515714c27146f7141c713ca713787132,
        0x7712d67128571235711e57119671146710f8710a97105b7100d70fc070f7270f,
        0x2670ed970e8d70e4170df570daa70d5f70d1570ccb70c8170c3770bee70ba570,
        0xb5c70b1370acb70a8370a3c709f5709ae7096770921708db708957084f7080a7,
        0x07c5707807073c706f8706b4706707062d705ea705a77056470522704e07049e,
        0x7045c7041b703da703997035970318702d870298702597021a701da7019c7015,
        0xd7011e700e0700a270065700276ffea6ffad6ff706ff336fef76febb6fe7f6fe,
        0x436fe086fdcc6fd916fd566fd1c6fce16fca76fc6d6fc336fbf96fbc06fb876f,
        0xb4e6fb156fadc6faa46fa6b6fa336f9fb6f9c46f98c6f9556f91e6f8e76f8b06,
        0xf87a6f8436f80d6f7d76f7a16f76c6f7366f7016f6cc6f6976f6626f62e6f5f9,
        0x6f5c56f5916f55d6f52a6f4f66f4c36f48f6f45c6f42a6f3f76f3c46f3926f36,
        0x06f32e6f2fc6f2ca6f2996f2676f2366f2056f1d46f1a36f1736f1426f1126f0,
        0xe26f0b26f0826f0526f0236eff36efc46ef956ef666ef376ef086eeda6eeab6e,
        0xe7d6ee4f6ee216edf36edc66ed986ed6b6ed3e6ed106ece46ecb76ec8a6ec5d6,
        0xec316ec056ebd96ebad6eb816eb556eb296eafe6ead26eaa76ea7c6ea516ea26,
        0x6e9fc6e9d16e9a76e97c6e9526e9286e8fe6e8d46e8aa6e8816e8576e82e6e80,
        0x56e7dc6e7b36e78a6e7616e7386e7106e6e86e6bf6e6976e66f6e6476e61f6e5,
        0xf86e5d06e5a96e5816e55a6e5336e50c6e4e56e4be6e4986e4716e44b6e4246e,
        0x3fe6e3d86e3b26e38c6e3666e3416e31b6e2f56e2d06e2ab6e2866e2616e23c6,
        0xe2176e1f26e1cd6e1a96e1856e1606e13c6e1186e0f46e0d06e0ac6e0886e065,
        0x6e0416e01e6dffb6dfd76dfb46df916df6e6df4b6df296df066dee36dec16de9,
        0xf6de7c6de5a6de386de166ddf46ddd36ddb16dd8f6dd6e6dd4c6dd2b6dd0a6dc,
        0xe96dcc86dca76dc866dc656dc446dc246dc036dbe36dbc36dba26db826db626d,
        0xb426db226db036dae36dac36daa46da846da656da466da266da076d9e86d9c96,
        0xd9aa6d98c6d96d6d94e6d9306d9116d8f36d8d56d8b76d8996d87b6d85d6d83f,
        0x6d8216d8036d7e66d7c86d7ab6d78d6d7706d7536d7366d7196d6fc6d6df6d6c,
        0x26d6a56d6896d66c6d64f6d6336d6176d5fa6d5de6d5c26d5a66d58a6d56e6d5,
        0x526d5376d51b6d4ff6d4e46d4c86d4ad6d4926d4776d45b6d4406d4256d40a6d,
        0x3f06d3d56d3ba6d39f6d3856d36a6d3506d3366d31b6d3016d2e76d2cd6d2b36,
        0xd2996d27f6d2666d24c6d2326d2196d1ff6d1e66d1cc6d1b36d19a6d1816d168,
        0x6d14f6d1366d11d6d1046d0ec6d0d36d0ba6d0a26d0896d0716d0596d0406d02,
        0x86d0106cff86cfe06cfc86cfb06cf996cf816cf696cf526cf3a6cf236cf0b6ce,
        0xf46cedd6cec56ceae6ce976ce806ce696ce536ce3c6ce256ce0e6cdf86cde16c,
        0xdcb6cdb46cd9e6cd886cd716cd5b6cd456cd2f6cd196cd036cced6ccd86ccc26,
        0xccac6cc976cc816cc6c6cc566cc416cc2c6cc166cc016cbec6cbd76cbc26cbad,
        0x6cb986cb836cb6f6cb5a6cb456cb316cb1c6cb086caf36cadf6cacb6cab76caa,
        0x36ca8e6ca7a6ca666ca536ca3f6ca2b6ca176ca046c9f06c9dc6c9c96c9b56c9,
        0xa26c98f6c97c6c9686c9556c9426c92f6c91c6c9096c8f66c8e46c8d16c8be6c,
        0x8ac6c8996c8866c8746c8626c84f6c83d6c82b6c8196c8066c7f46c7e26c7d06,
        0xc7bf6c7ad6c79b6c7896c7786c7666c7546c7436c7326c7206c70f6c6fe6c6ec,
        0x6c6db6c6ca6c6b96c6a86c6976c6866c6756c6656c6546c6436c6336c6226c61,
        0x26c6016c5f16c5e06c5d06c5c06c5b06c5a06c5906c5806c5706c5606c5506c5,
        0x406c5306c5216c5116c5016c4f26c4e26c4d36c4c46c4b46c4a56c4966c4876c,
        0x4786c4696c45a6c44b6c43c6c42d6c41e6c4106c4016c3f26c3e46c3d56c3c76,
        0xc3b86c3aa6c39c6c38d6c37f6c3716c3636c3556c3476c3396c32b6c31d6c310,
        0x6c3026c2f46c2e76c2d96c2cc6c2be6c2b16c2a36c2966c2896c27c6c26e6c26,
        0x16c2546c2476c23a6c22d6c2216c2146c2076c1fa6c1ee6c1e16c1d56c1c86c1,
        0xbc6c1af6c1a36c1976c18b6c17f6c1726c1666c15a6c14e6c1426c1376c12b6c,
        0x11f6c1136c1086c0fc6c0f16c0e56c0da6c0ce6c0c36c0b86c0ac6c0a16c0966,
        0xc08b6c0806c0756c06a6c05f6c0546c04a6c03f6c0346c02a6c01f6c0156c00a,
        0x6c0006bff56bfeb6bfe16bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf906bf8,
        0x76bf7d6bf736bf6a6bf606bf566bf4d6bf446bf3a6bf316bf276bf1e6bf156bf,
        0x0c6bf036befa6bef16bee86bedf6bed66becd6bec56bebc6beb36beab6bea26b,
        0xe9a6be916be896be816be796be706be686be606be586be506be486be406be386,
        0xbe316be296be216be196be126be0a6be036bdfb6bdf46bded6bde56bdde6bdd7,
        0x6bdd06bdc96bdc26bdbb6bdb46bdad6bda66bda06bd996bd926bd8c6bd856bd7,
        0xf6bd786bd726bd6b6bd656bd5f6bd596bd536bd4d6bd476bd416bd3b6bd356bd,
        0x2f6bd296bd246bd1e6bd186bd136bd0d6bd086bd036bcfd6bcf86bcf36bcee6b,
        0xce86bce36bcde6bcd96bcd56bcd06bccb6bcc66bcc16bcbd6bcb86bcb46bcaf6,
        0xbcab6bca76bca26bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7a,
        0x6bc776bc736bc6f6bc6c6bc686bc656bc616bc5e6bc5b6bc586bc556bc516bc4,
        0xe6bc4b6bc496bc466bc436bc406bc3d6bc3b6bc386bc366bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 191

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
        checkHeight grid (reachTick 143 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 191 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 191 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 191 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 191 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 191 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 191 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P191
