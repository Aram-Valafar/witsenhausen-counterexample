import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7ea7b7a87b73b7b6a67b5ea7b50d7b40c7b2f07b1ba7b06c7af0b7ad9,
        0xb7ac1d7aa947a9017a76a7a5cd7a42f7a28e7a0ec79f4c79dae79c1279a78798,
        0xe379752795c47943b792b77913878fbe78e4978cd978b6f78a09788a97874f78,
        0x5f8784a87835c78214780d277f9577e5c77d2777bf777acc779a477881777627,
        0x7647775307741d7730d77201770f976ff476ef376df576cfa76c0276b0e76a1d,
        0x7692e768437675a7667476591764b1763d3762f87621f761497607575fa475ed,
        0x575e0875d3d75c7575baf75aea75a2875968758aa757ed757337567a755c4755,
        0x0f7545c753aa752fb7524c751a0750f57504c74fa474efe74e5974db674d1474,
        0xc7474bd574b3774a9b74a0074966748ce74837747a17470c74679745e7745567,
        0x44c674437743a97431d74291742077417d740f57406e73fe873f6273ede73e5b,
        0x73dd873d5773cd673c5773bd873b5a73add73a61739e67396b738f2738797380,
        0x17378a737137369e73629735b573542734cf7345d733ec7337c7330c7329d732,
        0x2f731c173154730e87307c7301172fa772f3d72ed472e6c72e0472d9d72d3672,
        0xcd072c6b72c0672ba272b3e72adb72a7872a16729b572954728f372893728347,
        0x27d57277772719726bb7265f72602725a67254b724f0724967243c723e272389,
        0x72331722d87228172229721d37217c72126720d17207c7202771fd371f7f71f2,
        0xb71ed871e8671e3371de271d9071d3f71cee71c9e71c4e71bfe71baf71b6071b,
        0x1271ac471a7671a29719dc7198f71942718f6718ab7185f71814717ca7177f71,
        0x735716ec716a27165971611715c87158071538714f1714a9714637141c713d67,
        0x13907134a71305712bf7127b71236711f2711ae7116a71127710e3710a17105e,
        0x7101c70fda70f9870f5670f1570ed470e9370e5270e1270dd270d9270d5370d1,
        0x470cd570c9670c5770c1970bdb70b9d70b6070b2270ae570aa870a6b70a2f709,
        0xf3709b77097b7094070904708c97088e7085470819707df707a57076b7073170,
        0x6f8706bf706867064d70615705dc705a47056c70534704fd704c57048e704577,
        0x0420703ea703b37037d7034770311702dc702a6702717023c70207701d27019e,
        0x701697013570101700cd7009a7006670033700006ffcd6ff9a6ff676ff356ff0,
        0x36fed06fe9e6fe6d6fe3b6fe0a6fdd86fda76fd766fd456fd156fce46fcb46fc,
        0x846fc546fc246fbf46fbc46fb956fb666fb376fb086fad96faaa6fa7c6fa4d6f,
        0xa1f6f9f16f9c36f9956f9686f93a6f90d6f8e06f8b36f8866f8596f82c6f8006,
        0xf7d36f7a76f77b6f74f6f7236f6f86f6cc6f6a16f6756f64a6f61f6f5f46f5c9,
        0x6f59f6f5746f54a6f5206f4f66f4cc6f4a26f4786f44e6f4256f3fc6f3d26f3a,
        0x96f3806f3576f32f6f3066f2de6f2b56f28d6f2656f23d6f2156f1ed6f1c56f1,
        0x9e6f1766f14f6f1286f1016f0da6f0b36f08c6f0666f03f6f0196eff26efcc6e,
        0xfa66ef806ef5a6ef356ef0f6eee96eec46ee9f6ee7a6ee546ee2f6ee0b6ede66,
        0xedc16ed9d6ed786ed546ed306ed0b6ece76ecc36eca06ec7c6ec586ec356ec11,
        0x6ebee6ebcb6eba86eb856eb626eb3f6eb1c6eaf96ead76eab46ea926ea706ea4,
        0xe6ea2c6ea0a6e9e86e9c66e9a46e9836e9616e9406e91f6e8fd6e8dc6e8bb6e8,
        0x9a6e87a6e8596e8386e8186e7f76e7d76e7b76e7966e7766e7566e7366e7166e,
        0x6f76e6d76e6b76e6986e6796e6596e63a6e61b6e5fc6e5dd6e5be6e59f6e5806,
        0xe5626e5436e5256e5066e4e86e4ca6e4ac6e48e6e4706e4526e4346e4166e3f9,
        0x6e3db6e3be6e3a06e3836e3666e3496e32c6e30f6e2f26e2d56e2b86e29b6e27,
        0xf6e2626e2466e22a6e20d6e1f16e1d56e1b96e19d6e1816e1656e1496e12e6e1,
        0x126e0f76e0db6e0c06e0a56e0896e06e6e0536e0386e01d6e0026dfe86dfcd6d,
        0xfb26df986df7d6df636df496df2e6df146defa6dee06dec66deac6de926de796,
        0xde5f6de456de2c6de126ddf96dde06ddc66ddad6dd946dd7b6dd626dd496dd30,
        0x6dd186dcff6dce66dcce6dcb56dc9d6dc846dc6c6dc546dc3c6dc246dc0c6dbf,
        0x46dbdc6dbc46dbac6db946db7d6db656db4e6db366db1f6db086daf06dad96da,
        0xc26daab6da946da7d6da666da506da396da226da0c6d9f56d9df6d9c86d9b26d,
        0x99c6d9866d9706d9596d9436d92d6d9186d9026d8ec6d8d66d8c16d8ab6d8966,
        0xd8806d86b6d8556d8406d82b6d8166d8016d7ec6d7d76d7c26d7ad6d7986d784,
        0x6d76f6d75a6d7466d7316d71d6d7096d6f46d6e06d6cc6d6b86d6a46d6906d67,
        0xc6d6686d6546d6406d62d6d6196d6056d5f26d5de6d5cb6d5b86d5a46d5916d5,
        0x7e6d56b6d5586d5456d5326d51f6d50c6d4f96d4e76d4d46d4c16d4af6d49c6d,
        0x48a6d4786d4656d4536d4416d42f6d41d6d40b6d3f96d3e76d3d56d3c36d3b16,
        0xd3a06d38e6d37c6d36b6d3596d3486d3376d3256d3146d3036d2f26d2e16d2d0,
        0x6d2bf6d2ae6d29d6d28c6d27b6d26b6d25a6d2496d2396d2286d2186d2086d1f,
        0x76d1e76d1d76d1c76d1b76d1a76d1976d1876d1776d1676d1576d1476d1386d1,
        0x286d1196d1096d0fa6d0ea6d0db6d0cb6d0bc6d0ad6d09e6d08f6d0806d0716d,
        0x0626d0536d0446d0356d0276d0186d0096cffb6cfec6cfde6cfd06cfc16cfb36,
        0xcfa56cf966cf886cf7a6cf6c6cf5e6cf506cf426cf356cf276cf196cf0b6cefe,
        0x6cef06cee36ced56cec86ceba6cead6cea06ce936ce866ce786ce6b6ce5e6ce5,
        0x16ce456ce386ce2b6ce1e6ce126ce056cdf86cdec6cddf6cdd36cdc66cdba6cd,
        0xae6cda26cd956cd896cd7d6cd716cd656cd596cd4d6cd426cd366cd2a6cd1e6c,
        0xd136cd076ccfc6ccf06cce56ccda6ccce6ccc36ccb86ccad6cca16cc966cc8b6,
        0xcc806cc766cc6b6cc606cc556cc4a6cc406cc356cc2b6cc206cc166cc0b6cc01,
        0x6cbf76cbec6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9c6cb926cb896cb7,
        0xf6cb756cb6c6cb626cb596cb4f6cb466cb3d6cb336cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cad96cad06cac86cabf6cab76caae6caa66ca9d6c,
        0xa956ca8c6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca346,
        0xca2d6ca256ca1d6ca166ca0e6ca076c9ff6c9f86c9f16c9e96c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9ab6c9a46c99d6c9966c9906c9896c9836c97,
        0xc6c9766c9706c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bc6c8b86c8b36c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8696c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f57b7c97b7727b6f07b6477b57b7b48b7b37d7b2537b1117afba7ae517acd,
        0xa7ab567a9c87a8337a6997a4fb7a35b7a1ba7a01979e7a79cde79b43799ab798,
        0x1879688794fd79377791f57907878f0178d8f78c2278aba78957787fa786a278,
        0x54e78400782b6781727803277ef777dc077c8e77b6077a3777912777f0776d37,
        0x75ba774a577394772867717c7707576f7276e7376d7676c7d76b8776a94769a5,
        0x768b8767ce766e6766027652076441763657628b761b4760df7600c75f3c75e6,
        0xe75da275cd975c1175b4c75a89759c8759087584b75790756d67561f75569754,
        0xb57540375352752a3751f67514a750a074ff874f5174eab74e0774d6574cc474,
        0xc2474b8674ae974a4d749b37491a74882747ec74756746c27462f7459e7450d7,
        0x447e743f074363742d77424c741c274139740b17402a73fa573f2073e9c73e19,
        0x73d9773d1673c9673c1773b9973b1b73a9f73a23739a87392e738b57383d737c,
        0x57374e736d973663735ef7357b735087349673425733b473344732d573266731,
        0xf87318b7311e730b27304772fdc72f7272f0972ea072e3872dd072d6972d0372,
        0xc9d72c3872bd472b7072b0c72aa972a47729e57298472923728c372863728047,
        0x27a672748726ea7268d72630725d4725797251d724c3724697240f723b67235d,
        0x72304722ac72255721fe721a772151720fb720a67205171ffd71fa971f5571f0,
        0x271eaf71e5c71e0a71db971d6771d1771cc671c7671c2671bd771b8871b3971a,
        0xeb71a9d71a4f71a02719b5719697191c718d1718857183a717ef717a57175a71,
        0x710716c77167e71635715ec715a47155c71514714cd714867143f713f9713b37,
        0x136d71327712e27129d7125871214711d07118c7114871105710c27107f7103d,
        0x70ffb70fb970f7770f3570ef470eb370e7370e3270df270db270d7370d3370cf,
        0x470cb570c7770c3870bfa70bbc70b7e70b4170b0470ac770a8a70a4d70a11709,
        0xd5709997095d70922708e7708ac7087170836707fc707c2707887074e7071570,
        0x6db706a27066a70631705f8705c0705887055070519704e1704aa704737043c7,
        0x0405703cf70398703627032c702f7702c17028c7025670221701ed701b870184,
        0x7014f7011b700e7700b3700807004c700196ffe66ffb36ff816ff4e6ff1c6fee,
        0x96feb76fe866fe546fe226fdf16fdc06fd8f6fd5e6fd2d6fcfc6fccc6fc9c6fc,
        0x6c6fc3c6fc0c6fbdc6fbad6fb7d6fb4e6fb1f6faf06fac16fa936fa646fa366f,
        0xa086f9da6f9ac6f97e6f9516f9236f8f66f8c96f89c6f86f6f8426f8166f7e96,
        0xf7bd6f7916f7656f7396f70d6f6e26f6b66f68b6f6606f6356f60a6f5df6f5b4,
        0x6f58a6f55f6f5356f50b6f4e16f4b76f48d6f4636f43a6f4106f3e76f3be6f39,
        0x56f36c6f3436f31a6f2f26f2c96f2a16f2796f2516f2296f2016f1d96f1b26f1,
        0x8a6f1636f13b6f1146f0ed6f0c66f0a06f0796f0526f02c6f0066efdf6efb96e,
        0xf936ef6d6ef476ef226eefc6eed76eeb16ee8c6ee676ee426ee1d6edf86edd36,
        0xedaf6ed8a6ed666ed426ed1d6ecf96ecd56ecb26ec8e6ec6a6ec466ec236ec00,
        0x6ebdc6ebb96eb966eb736eb506eb2d6eb0b6eae86eac66eaa36ea816ea5f6ea3,
        0xd6ea1b6e9f96e9d76e9b56e9946e9726e9516e92f6e90e6e8ed6e8cc6e8ab6e8,
        0x8a6e8696e8496e8286e8076e7e76e7c76e7a66e7866e7666e7466e7266e7076e,
        0x6e76e6c76e6a86e6886e6696e64a6e62a6e60b6e5ec6e5cd6e5ae6e5906e5716,
        0xe5526e5346e5166e4f76e4d96e4bb6e49d6e47f6e4616e4436e4256e4086e3ea,
        0x6e3cc6e3af6e3926e3746e3576e33a6e31d6e3006e2e36e2c66e2aa6e28d6e27,
        0x16e2546e2386e21b6e1ff6e1e36e1c76e1ab6e18f6e1736e1576e13c6e1206e1,
        0x046e0e96e0ce6e0b26e0976e07c6e0616e0466e02b6e0106dff56dfda6dfc06d,
        0xfa56df8b6df706df566df3c6df216df076deed6ded36deb96de9f6de866de6c6,
        0xde526de396de1f6de066ddec6ddd36ddba6dda16dd886dd6f6dd566dd3d6dd24,
        0x6dd0b6dcf36dcda6dcc16dca96dc916dc786dc606dc486dc306dc186dc006dbe,
        0x86dbd06dbb86dba06db896db716db5a6db426db2b6db136dafc6dae56dace6da,
        0xb76daa06da896da726da5b6da446da2e6da176da016d9ea6d9d46d9bd6d9a76d,
        0x9916d97b6d9646d94e6d9386d9236d90d6d8f76d8e16d8cc6d8b66d8a06d88b6,
        0xd8756d8606d84b6d8366d8206d80b6d7f66d7e16d7cc6d7b86d7a36d78e6d779,
        0x6d7656d7506d73c6d7276d7136d6fe6d6ea6d6d66d6c26d6ae6d69a6d6866d67,
        0x26d65e6d64a6d6376d6236d60f6d5fc6d5e86d5d56d5c16d5ae6d59b6d5886d5,
        0x746d5616d54e6d53b6d5286d5166d5036d4f06d4dd6d4cb6d4b86d4a66d4936d,
        0x4816d46f6d45c6d44a6d4386d4266d4146d4026d3f06d3de6d3cc6d3ba6d3a86,
        0xd3976d3856d3746d3626d3516d33f6d32e6d31d6d30c6d2fa6d2e96d2d86d2c7,
        0x6d2b66d2a56d2956d2846d2736d2626d2526d2416d2316d2206d2106d1ff6d1e,
        0xf6d1df6d1cf6d1bf6d1af6d19f6d18f6d17f6d16f6d15f6d14f6d1406d1306d1,
        0x206d1116d1016d0f26d0e26d0d36d0c46d0b56d0a56d0966d0876d0786d0696d,
        0x05a6d04c6d03d6d02e6d01f6d0116d0026cff46cfe56cfd76cfc86cfba6cfac6,
        0xcf9e6cf8f6cf816cf736cf656cf576cf496cf3b6cf2e6cf206cf126cf056cef7,
        0x6cee96cedc6cecf6cec16ceb46cea76ce996ce8c6ce7f6ce726ce656ce586ce4,
        0xb6ce3e6ce316ce256ce186ce0b6cdff6cdf26cde56cdd96cdcd6cdc06cdb46cd,
        0xa86cd9c6cd8f6cd836cd776cd6b6cd5f6cd536cd486cd3c6cd306cd246cd196c,
        0xd0d6cd026ccf66cceb6ccdf6ccd46ccc96ccbd6ccb26cca76cc9c6cc916cc866,
        0xcc7b6cc706cc656cc5a6cc506cc456cc3a6cc306cc256cc1b6cc106cc066cbfc,
        0x6cbf16cbe76cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb976cb8e6cb846cb7,
        0xa6cb716cb676cb5d6cb546cb4b6cb416cb386cb2f6cb256cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cade6cad56cacc6cac36cabb6cab26caaa6caa16ca996c,
        0xa916ca886ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca306,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f46c9ed6c9e66c9df6c9d86c9d1,
        0x6c9c96c9c36c9bc6c9b56c9ae6c9a76c9a06c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9146c90f6c90a6c9046c8ff6c8fa6c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 206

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
        checkHeight grid (reachTick 146 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 206 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 206 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 206 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 206 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 206 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 206 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P206
