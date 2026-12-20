import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbe77bb9c7bb217ba777b9a37b8aa7b78a7b64d7b4f47b3847b1fe7b06,
        0xb7aecb7ad1f7ab6c7a9b47a7f97a63e7a4827a2c77a10e79f5a79da879bfa79a,
        0x52798af7971079578793e579258790d178f5078dd578c6078af0789867882278,
        0x6c37856b78417782c97817f7803c77efd77dc277c8d77b5c77a3077908777e47,
        0x76c5775aa774937737f77270771647705c76f5876e5776d5976c5f76b6876a74,
        0x7698376896767ab766c3765de764fc7641c7633f762657618d760b775fe475f1,
        0x475e4575d7975cb075be875b2275a5f7599e758de7582175765756ac755f4755,
        0x3e7548a753d87532775278751cb7511f7507574fcc74f2674e8074ddc74d3a74,
        0xc9874bf974b5b74abe74a2274988748ef74857747c17472c7469874605745747,
        0x44e374454743c674339742ad742227419874110740887400173f7b73ef773e73,
        0x73df073d6f73cee73c6e73bef73b7073af373a77739fb73980739077388e7381,
        0x57379e73727736b27363c735c873555734e273470733fe7338e7331e732af732,
        0x40731d273165730f97308d7302272fb772f4d72ee472e7b72e1372dac72d4572,
        0xcdf72c7972c1472bb072b4c72ae972a8672a24729c27296172900728a0728417,
        0x27e27278372725726c87266b7260e725b272557724fc724a172447723ee72394,
        0x7233c722e37228c72234721dd7218772131720db720867203171fdd71f8971f3,
        0x571ee271e8f71e3d71deb71d9a71d4871cf871ca771c5771c0771bb871b6971b,
        0x1b71acd71a7f71a31719e4719977194b718ff718b3718687181c717d27178771,
        0x73d716f3716aa7166171618715d07158771540714f8714b17146a71423713dd7,
        0x1397713517130c712c6712817123d711f8711b4711717112d710ea710a771064,
        0x7102270fe070f9e70f5c70f1b70eda70e9970e5870e1870dd870d9870d5970d1,
        0x970cda70c9c70c5d70c1f70be070ba370b6570b2870aea70aad70a7170a34709,
        0xf8709bc709807094570909708ce70893708597081e707e4707aa707707073670,
        0x6fd706c47068b7065270619705e1705a9705717053970501704ca704937045c7,
        0x0425703ee703b8703827034b70316702e0702aa70275702407020b701d6701a2,
        0x7016d7013970105700d17009d7006a70037700036ffd06ff9e6ff6b6ff396ff0,
        0x66fed46fea26fe706fe3f6fe0d6fddc6fdab6fd7a6fd496fd186fce86fcb76fc,
        0x876fc576fc276fbf76fbc86fb986fb696fb3a6fb0b6fadc6faad6fa7f6fa506f,
        0xa226f9f46f9c66f9986f96b6f93d6f9106f8e36f8b56f8896f85c6f82f6f8036,
        0xf7d66f7aa6f77e6f7526f7266f6fa6f6cf6f6a36f6786f64d6f6226f5f76f5cc,
        0x6f5a16f5776f54d6f5226f4f86f4ce6f4a46f47b6f4516f4276f3fe6f3d56f3a,
        0xc6f3836f35a6f3316f3086f2e06f2b86f28f6f2676f23f6f2176f1ef6f1c86f1,
        0xa06f1796f1516f12a6f1036f0dc6f0b56f08e6f0686f0416f01b6eff56efce6e,
        0xfa86ef826ef5c6ef376ef116eeec6eec66eea16ee7c6ee566ee316ee0d6ede86,
        0xedc36ed9f6ed7a6ed566ed316ed0d6ece96ecc56eca16ec7e6ec5a6ec376ec13,
        0x6ebf06ebcd6eba96eb866eb636eb416eb1e6eafb6ead96eab66ea946ea726ea4,
        0xf6ea2d6ea0b6e9ea6e9c86e9a66e9846e9636e9426e9206e8ff6e8de6e8bd6e8,
        0x9c6e87b6e85a6e83a6e8196e7f96e7d86e7b86e7986e7786e7586e7386e7186e,
        0x6f86e6d86e6b96e6996e67a6e65b6e63b6e61c6e5fd6e5de6e5bf6e5a06e5826,
        0xe5636e5456e5266e5086e4e96e4cb6e4ad6e48f6e4716e4536e4356e4186e3fa,
        0x6e3dc6e3bf6e3a26e3846e3676e34a6e32d6e3106e2f36e2d66e2b96e29d6e28,
        0x06e2636e2476e22b6e20e6e1f26e1d66e1ba6e19e6e1826e1666e14b6e12f6e1,
        0x136e0f86e0dc6e0c16e0a66e08a6e06f6e0546e0396e01e6e0036dfe96dfce6d,
        0xfb36df996df7e6df646df4a6df2f6df156defb6dee16dec76dead6de936de7a6,
        0xde606de466de2d6de136ddfa6dde16ddc76ddae6dd956dd7c6dd636dd4a6dd31,
        0x6dd186dd006dce76dcce6dcb66dc9e6dc856dc6d6dc556dc3d6dc246dc0c6dbf,
        0x46dbdd6dbc56dbad6db956db7e6db666db4f6db376db206db086daf16dada6da,
        0xc36daac6da956da7e6da676da506da3a6da236da0d6d9f66d9e06d9c96d9b36d,
        0x99d6d9866d9706d95a6d9446d92e6d9186d9026d8ed6d8d76d8c16d8ac6d8966,
        0xd8816d86b6d8566d8416d82c6d8166d8016d7ec6d7d76d7c36d7ae6d7996d784,
        0x6d7706d75b6d7466d7326d71e6d7096d6f56d6e16d6cc6d6b86d6a46d6906d67,
        0xc6d6686d6556d6416d62d6d61a6d6066d5f26d5df6d5cc6d5b86d5a56d5926d5,
        0x7f6d56b6d5586d5456d5326d5206d50d6d4fa6d4e76d4d56d4c26d4af6d49d6d,
        0x48a6d4786d4666d4546d4416d42f6d41d6d40b6d3f96d3e76d3d56d3c46d3b26,
        0xd3a06d38e6d37d6d36b6d35a6d3486d3376d3266d3156d3036d2f26d2e16d2d0,
        0x6d2bf6d2ae6d29d6d28c6d27c6d26b6d25a6d24a6d2396d2296d2186d2086d1f,
        0x86d1e76d1d76d1c76d1b76d1a76d1976d1876d1776d1676d1576d1486d1386d1,
        0x286d1196d1096d0fa6d0ea6d0db6d0cc6d0bd6d0ad6d09e6d08f6d0806d0716d,
        0x0626d0536d0446d0366d0276d0186d00a6cffb6cfed6cfde6cfd06cfc16cfb36,
        0xcfa56cf976cf896cf7a6cf6c6cf5e6cf516cf436cf356cf276cf196cf0c6cefe,
        0x6cef06cee36ced56cec86cebb6cead6cea06ce936ce866ce796ce6c6ce5f6ce5,
        0x26ce456ce386ce2b6ce1e6ce126ce056cdf86cdec6cddf6cdd36cdc76cdba6cd,
        0xae6cda26cd966cd896cd7d6cd716cd656cd596cd4e6cd426cd366cd2a6cd1f6c,
        0xd136cd076ccfc6ccf06cce56ccda6ccce6ccc36ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc606cc556cc4b6cc406cc356cc2b6cc206cc166cc0b6cc01,
        0x6cbf76cbec6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9c6cb936cb896cb7,
        0xf6cb756cb6c6cb626cb596cb4f6cb466cb3d6cb336cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cad96cad16cac86cabf6cab76caae6caa66ca9d6c,
        0xa956ca8d6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca346,
        0xca2d6ca256ca1d6ca166ca0e6ca076c9ff6c9f86c9f16c9ea6c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9ab6c9a46c99d6c9976c9906c9896c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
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
        0x7bbf37bbc17bb5e7bacc7ba0c7b9267b8197b6ea7b59f7b43a7b2bf7b1327af9,
        0x87adf27ac427aa8d7a8d47a7197a55d7a3a27a1e87a03179e7e79ccf79b23799,
        0x7e797dd79642794ac7931c791927900e78e9078d1878ba678a39788d27877178,
        0x615784bf7836e78222780dc77f9b77e5e77d2677bf377ac57799b77875777537,
        0x76367751d77408772f7771e9770df76fd976ed676dd776cdb76be376aed769fb,
        0x7690c7682076736766507656c7648b763ad762d1761f8761217604d75f7b75ea,
        0xc75ddf75d1475c4b75b8575ac0759fe7593d7587f757c3757087564f75599754,
        0xe4754307537f752cf7522175174750ca7502074f7974ed274e2e74d8a74ce974,
        0xc4874ba974b0c74a70749d57493b748a37480c74776746e27464e745bc7452b7,
        0x449b7440d7437f742f374267741dd74154740cb7404473fbe73f3973eb573e31,
        0x73daf73d2e73cad73c2e73baf73b3273ab573a39739be73943738ca73851737d,
        0xa73762736ec73677736027358e7351b734a973437733c673356732e673277732,
        0x097319c7312f730c37305772fec72f8272f1972eb072e4772de072d7872d1272,
        0xcac72c4772be272b7e72b1a72ab772a55729f37299172931728d072870728117,
        0x27b272754726f6726997263d725e07258572529724ce724747241a723c172368,
        0x7230f722b77226072209721b27215c72106720b07205b7200771fb371f5f71f0,
        0xc71eb971e6671e1471dc271d7171d2071ccf71c7f71c2f71be071b9171b4271a,
        0xf471aa671a5871a0b719be7197171925718d97188d71842717f7717ac7176271,
        0x718716cf716857163c715f4715ab715637151c714d47148d7144671400713ba7,
        0x13747132e712e9712a47125f7121b711d6711927114f7110c710c87108671043,
        0x7100170fbf70f7d70f3c70efa70eb970e7970e3870df870db870d7870d3970cf,
        0xa70cbb70c7c70c3e70bff70bc170b8470b4670b0970acc70a8f70a5270a16709,
        0xda7099e7096270927708ec708b1708767083b70801707c77078d707537071a70,
        0x6e0706a77066e70635705fd705c57058d705557051d704e6704ae70477704407,
        0x0409703d37039d7036670330702fb702c5702907025b70225701f1701bc70187,
        0x701537011f700eb700b770084700507001d6ffea6ffb76ff846ff526ff1f6fee,
        0xd6febb6fe896fe576fe266fdf46fdc36fd926fd616fd306fd006fccf6fc9f6fc,
        0x6f6fc3f6fc0f6fbdf6fbb06fb816fb516fb226faf36fac56fa966fa686fa396f,
        0xa0b6f9dd6f9af6f9816f9546f9266f8f96f8cc6f89f6f8726f8456f8196f7ec6,
        0xf7c06f7946f7686f73c6f7106f6e46f6b96f68e6f6626f6376f60c6f5e16f5b7,
        0x6f58c6f5626f5376f50d6f4e36f4b96f48f6f4666f43c6f4136f3e96f3c06f39,
        0x76f36e6f3456f31d6f2f46f2cc6f2a36f27b6f2536f22b6f2036f1dc6f1b46f1,
        0x8c6f1656f13e6f1176f0f06f0c96f0a26f07b6f0556f02e6f0086efe16efbb6e,
        0xf956ef6f6ef4a6ef246eefe6eed96eeb36ee8e6ee696ee446ee1f6edfa6edd56,
        0xedb16ed8c6ed686ed446ed1f6ecfb6ecd76ecb36ec906ec6c6ec486ec256ec01,
        0x6ebde6ebbb6eb986eb756eb526eb2f6eb0c6eaea6eac76eaa56ea836ea606ea3,
        0xe6ea1c6e9fa6e9d96e9b76e9956e9746e9526e9316e9106e8ef6e8cd6e8ac6e8,
        0x8c6e86b6e84a6e8296e8096e7e86e7c86e7a86e7886e7686e7486e7286e7086e,
        0x6e86e6c96e6a96e68a6e66a6e64b6e62c6e60d6e5ee6e5cf6e5b06e5916e5726,
        0xe5546e5356e5176e4f96e4da6e4bc6e49e6e4806e4626e4446e4266e4096e3eb,
        0x6e3ce6e3b06e3936e3766e3586e33b6e31e6e3016e2e46e2c86e2ab6e28e6e27,
        0x26e2556e2396e21d6e2006e1e46e1c86e1ac6e1906e1746e1586e13d6e1216e1,
        0x066e0ea6e0cf6e0b36e0986e07d6e0626e0476e02c6e0116dff66dfdb6dfc16d,
        0xfa66df8c6df716df576df3c6df226df086deee6ded46deba6dea06de866de6d6,
        0xde536de3a6de206de076dded6ddd46ddbb6dda26dd886dd6f6dd566dd3e6dd25,
        0x6dd0c6dcf36dcdb6dcc26dcaa6dc916dc796dc616dc496dc306dc186dc006dbe,
        0x86dbd16dbb96dba16db896db726db5a6db436db2b6db146dafd6dae66dacf6da,
        0xb76daa06da8a6da736da5c6da456da2e6da186da016d9eb6d9d46d9be6d9a86d,
        0x9916d97b6d9656d94f6d9396d9236d90d6d8f86d8e26d8cc6d8b76d8a16d88c6,
        0xd8766d8616d84b6d8366d8216d80c6d7f76d7e26d7cd6d7b86d7a36d78f6d77a,
        0x6d7656d7516d73c6d7286d7136d6ff6d6eb6d6d76d6c26d6ae6d69a6d6866d67,
        0x26d65f6d64b6d6376d6236d6106d5fc6d5e96d5d56d5c26d5af6d59b6d5886d5,
        0x756d5626d54f6d53c6d5296d5166d5036d4f16d4de6d4cb6d4b96d4a66d4946d,
        0x4816d46f6d45d6d44a6d4386d4266d4146d4026d3f06d3de6d3cc6d3bb6d3a96,
        0xd3976d3866d3746d3636d3516d3406d32e6d31d6d30c6d2fb6d2ea6d2d96d2c8,
        0x6d2b76d2a66d2956d2846d2736d2636d2526d2426d2316d2216d2106d2006d1f,
        0x06d1df6d1cf6d1bf6d1af6d19f6d18f6d17f6d16f6d15f6d1506d1406d1306d1,
        0x216d1116d1026d0f26d0e36d0d36d0c46d0b56d0a66d0976d0886d0796d06a6d,
        0x05b6d04c6d03d6d02e6d0206d0116d0026cff46cfe56cfd76cfc96cfba6cfac6,
        0xcf9e6cf906cf826cf736cf656cf586cf4a6cf3c6cf2e6cf206cf126cf056cef7,
        0x6ceea6cedc6cecf6cec16ceb46cea76ce9a6ce8c6ce7f6ce726ce656ce586ce4,
        0xb6ce3e6ce326ce256ce186ce0b6cdff6cdf26cde66cdd96cdcd6cdc06cdb46cd,
        0xa86cd9c6cd906cd836cd776cd6b6cd5f6cd546cd486cd3c6cd306cd246cd196c,
        0xd0d6cd026ccf66cceb6ccdf6ccd46ccc96ccbd6ccb26cca76cc9c6cc916cc866,
        0xcc7b6cc706cc656cc5b6cc506cc456cc3b6cc306cc256cc1b6cc116cc066cbfc,
        0x6cbf26cbe76cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb976cb8e6cb846cb7,
        0xa6cb716cb676cb5e6cb546cb4b6cb416cb386cb2f6cb266cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cade6cad56cacc6cac46cabb6cab26caaa6caa16ca996c,
        0xa916ca886ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca306,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f46c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9146c90f6c90a6c9046c8ff6c8fa6c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 207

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
        checkHeight grid (reachTick 146 207) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 146 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 207 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 207 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 207 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 207 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 207 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 207 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P207
