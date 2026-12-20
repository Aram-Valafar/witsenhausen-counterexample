import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fa783e9783cc783a37837078332782e87829578238781d178160780e,
        0x77806577fdb77f4977eb077e1177d6b77cbf77c0e77b5877a9d779de7791b778,
        0x547778b776be775ef7751d7744a773757729f771c8770f07701676f3c76e6276,
        0xd8876cae76bd376af976a1f769467686d76795766bd765e7765117643c763677,
        0x6295761c3760f27602275f5475e8775dbb75cf075c2775b5f75a98759d37590f,
        0x7584c7578b756cb7560c7554f75493753d87531f75267751b1750fb7504874f9,
        0x574ee474e3474d8574cd874c2c74b8274ad874a3074989748e37483f7479b746,
        0xf974658745b97451a7447d743e074345742ab742127417b740e47404e73fba73,
        0xf2673e9373e0273d7173ce273c5373bc673b3a73aae73a237399a73911738897,
        0x38027377c736f773673735ef7356d734eb7346a733ea7336b732ed7326f731f2,
        0x73177730fb730817300772f8e72f1672e9f72e2872db272d3d72cc872c5572be,
        0x172b6f72afd72a8c72a1c729ac7293d728ce72860727f3727867271a726af726,
        0x44725da72570725077249f72437723d072369723037229e72238721d47217072,
        0x10d720aa7204771fe671f8471f2371ec371e6371e0471da571d4771ce971c8b7,
        0x1c2e71bd271b7671b1a71abf71a6571a0b719b171957718ff718a67184e717f7,
        0x7179f71749716f27169c71647715f27159d71549714f5714a17144e713fb713a,
        0x97135771305712b47126371213711c37117371123710d4710867103770fe970f,
        0x9b70f4e70f0170eb470e6870e1c70dd070d8570d3a70cef70ca570c5b70c1170,
        0xbc770b7e70b3570aed70aa470a5c70a15709cd7098670940708f9708b37086d7,
        0x0827707e27079d7075870714706cf7068b7064870604705c17057e7053b704f9,
        0x704b77047570433703f2703b1703707032f702ef702af7026f7022f701f0701b,
        0x17017270133700f5700b6700787003b6fffd6ffc06ff836ff466ff096fecd6fe,
        0x916fe556fe196fddd6fda26fd676fd2c6fcf16fcb76fc7d6fc426fc096fbcf6f,
        0xb956fb5c6fb236faea6fab26fa796fa416fa096f9d16f9996f9626f92b6f8f46,
        0xf8bd6f8866f84f6f8196f7e36f7ad6f7776f7416f70c6f6d76f6a26f66d6f638,
        0x6f6046f5cf6f59b6f5676f5336f4ff6f4cc6f4996f4656f4326f4006f3cd6f39,
        0xa6f3686f3366f3046f2d26f2a06f26f6f23e6f20c6f1db6f1aa6f17a6f1496f1,
        0x196f0e86f0b86f0886f0586f0296eff96efca6ef9b6ef6c6ef3d6ef0e6eedf6e,
        0xeb16ee826ee546ee266edf86edcb6ed9d6ed6f6ed426ed156ece86ecbb6ec8e6,
        0xec616ec356ec096ebdc6ebb06eb846eb586eb2d6eb016ead66eaaa6ea7f6ea54,
        0x6ea296e9fe6e9d46e9a96e97f6e9546e92a6e9006e8d66e8ad6e8836e8596e83,
        0x06e8076e7dd6e7b46e78b6e7636e73a6e7116e6e96e6c16e6986e6706e6486e6,
        0x206e5f96e5d16e5aa6e5826e55b6e5346e50d6e4e66e4bf6e4986e4716e44b6e,
        0x4256e3fe6e3d86e3b26e38c6e3666e3406e31b6e2f56e2d06e2ab6e2856e2606,
        0xe23b6e2166e1f26e1cd6e1a86e1846e15f6e13b6e1176e0f36e0cf6e0ab6e087,
        0x6e0646e0406e01d6dff96dfd66dfb36df906df6d6df4a6df276df046dee26deb,
        0xf6de9d6de7b6de596de366de146ddf36ddd16ddaf6dd8d6dd6c6dd4a6dd296dd,
        0x086dce76dcc56dca56dc846dc636dc426dc216dc016dbe06dbc06dba06db806d,
        0xb606db406db206db006dae06dac06daa16da816da626da436da246da046d9e56,
        0xd9c66d9a76d9896d96a6d94b6d92d6d90e6d8f06d8d26d8b36d8956d8776d859,
        0x6d83b6d81e6d8006d7e26d7c56d7a76d78a6d76d6d74f6d7326d7156d6f86d6d,
        0xb6d6be6d6a26d6856d6686d64c6d62f6d6136d5f76d5da6d5be6d5a26d5866d5,
        0x6a6d54e6d5336d5176d4fb6d4e06d4c46d4a96d48e6d4736d4576d43c6d4216d,
        0x4066d3eb6d3d16d3b66d39b6d3816d3666d34c6d3316d3176d2fd6d2e36d2c96,
        0xd2af6d2956d27b6d2616d2486d22e6d2146d1fb6d1e16d1c86d1af6d1966d17c,
        0x6d1636d14a6d1316d1196d1006d0e76d0ce6d0b66d09d6d0856d06c6d0546d03,
        0xc6d0246d00b6cff36cfdb6cfc36cfac6cf946cf7c6cf646cf4d6cf356cf1e6cf,
        0x076ceef6ced86cec16ceaa6ce936ce7c6ce656ce4e6ce376ce206ce096cdf36c,
        0xddc6cdc66cdaf6cd996cd836cd6d6cd566cd406cd2a6cd146ccfe6cce86ccd36,
        0xccbd6cca76cc926cc7c6cc676cc516cc3c6cc276cc116cbfc6cbe76cbd26cbbd,
        0x6cba86cb936cb7e6cb6a6cb556cb406cb2c6cb176cb036caee6cada6cac66cab,
        0x26ca9e6ca896ca756ca616ca4e6ca3a6ca266ca126c9ff6c9eb6c9d76c9c46c9,
        0xb06c99d6c98a6c9776c9636c9506c93d6c92a6c9176c9046c8f16c8df6c8cc6c,
        0x8b96c8a66c8946c8816c86f6c85d6c84a6c8386c8266c8146c8016c7ef6c7dd6,
        0xc7cb6c7ba6c7a86c7966c7846c7736c7616c74f6c73e6c72d6c71b6c70a6c6f9,
        0x6c6e76c6d66c6c56c6b46c6a36c6926c6816c6706c6606c64f6c63e6c62e6c61,
        0xd6c60d6c5fc6c5ec6c5dc6c5cb6c5bb6c5ab6c59b6c58b6c57b6c56b6c55b6c5,
        0x4b6c53b6c52b6c51c6c50c6c4fd6c4ed6c4de6c4ce6c4bf6c4b06c4a06c4916c,
        0x4826c4736c4646c4556c4466c4376c4286c4196c40b6c3fc6c3ee6c3df6c3d06,
        0xc3c26c3b46c3a56c3976c3896c37b6c36c6c35e6c3506c3426c3346c3276c319,
        0x6c30b6c2fd6c2f06c2e26c2d46c2c76c2b96c2ac6c29f6c2916c2846c2776c26,
        0xa6c25d6c2506c2436c2366c2296c21c6c20f6c2036c1f66c1e96c1dd6c1d06c1,
        0xc46c1b76c1ab6c19f6c1926c1866c17a6c16e6c1626c1566c14a6c13e6c1326c,
        0x1276c11b6c10f6c1036c0f86c0ec6c0e16c0d56c0ca6c0bf6c0b36c0a86c09d6,
        0xc0926c0876c07c6c0716c0666c05b6c0506c0466c03b6c0306c0266c01b6c011,
        0x6c0066bffc6bff16bfe76bfdd6bfd36bfc86bfbe6bfb46bfaa6bfa06bf966bf8,
        0xd6bf836bf796bf6f6bf666bf5c6bf536bf496bf406bf366bf2d6bf246bf1b6bf,
        0x116bf086beff6bef66beed6bee46bedb6bed36beca6bec16beb96beb06bea76b,
        0xe9f6be966be8e6be866be7d6be756be6d6be656be5d6be556be4d6be456be3d6,
        0xbe356be2d6be266be1e6be166be0f6be076be006bdf86bdf16bdea6bde26bddb,
        0x6bdd46bdcd6bdc66bdbf6bdb86bdb16bdaa6bda36bd9d6bd966bd8f6bd896bd8,
        0x26bd7c6bd756bd6f6bd696bd626bd5c6bd566bd506bd4a6bd446bd3e6bd386bd,
        0x326bd2d6bd276bd216bd1b6bd166bd106bd0b6bd066bd006bcfb6bcf66bcf06b,
        0xceb6bce66bce16bcdc6bcd76bcd26bcce6bcc96bcc46bcbf6bcbb6bcb66bcb26,
        0xbcad6bca96bca56bca06bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fd783f1783da783b87838a783517830d782bf78267782047819878123780a,
        0x67802077f9277efc77e6077dbd77d1577c6677bb277afa77a3d7797c778b7777,
        0xef777247765677585774b3773df7730a772337715b7708276fa876ecf76df476,
        0xd1a76c4076b6576a8b769b2768d97680076728766517657b764a5763d1762fd7,
        0x622b7615a7608a75fbb75eed75e2075d5575c8b75bc275afb75a3575970758ad,
        0x757eb7572a7566b755ad754f0754357537b752c37520b75156750a174fee74f3,
        0xc74e8c74ddc74d2e74c8274bd674b2c74a84749dc7493674891747ed7474a746,
        0xa97460874569744cb7442e74392742f87425e741c67412f740997400473f6f73,
        0xedc73e4a73db973d2973c9a73c0d73b8073af373a68739de73955738cd738457,
        0x37bf73739736b573631735ae7352c734ab7342a733ab7332c732ae73231731b4,
        0x73139730be7304472fcb72f5272eda72e6372ded72d7772d0272c8e72c1b72ba,
        0x872b3672ac472a54729e372974729057289772829727bd72750726e572679726,
        0x0f725a57253c724d37246b724037239c72336722d07226b72206721a27213e72,
        0x0db720787201671fb571f5471ef371e9371e3371dd471d7671d1871cba71c5d7,
        0x1c0071ba471b4871aed71a9271a38719de719847192b718d27187a71822717cb,
        0x717747171d716c7716727161c715c7715737151f714cb7147871425713d27138,
        0x07132e712dd7128c7123b711eb7119b7114b710fc710ad7105e7101070fc270f,
        0x7570f2770edb70e8e70e4270df670daa70d5f70d1470cca70c8070c3670bec70,
        0xba370b5a70b1170ac870a8070a39709f1709aa709637091c708d6708907084a7,
        0x0805707bf7077a70736706f1706ad7066970626705e27059f7055d7051a704d8,
        0x704967045470413703d170390703507030f702cf7028f7024f70210701d07019,
        0x17015270114700d570097700597001c6ffde6ffa16ff646ff276feeb6feaf6fe,
        0x736fe376fdfb6fdc06fd846fd496fd0f6fcd46fc9a6fc5f6fc256fbec6fbb26f,
        0xb796fb406fb076face6fa956fa5d6fa256f9ed6f9b56f97e6f9466f90f6f8d86,
        0xf8a16f86b6f8346f7fe6f7c86f7926f75c6f7276f6f16f6bc6f6876f6526f61e,
        0x6f5e96f5b56f5816f54d6f5196f4e66f4b26f47f6f44c6f4196f3e66f3b46f38,
        0x16f34f6f31d6f2eb6f2b96f2886f2566f2256f1f46f1c36f1926f1616f1316f1,
        0x006f0d06f0a06f0706f0416f0116efe26efb26ef836ef546ef256eef76eec86e,
        0xe9a6ee6b6ee3d6ee0f6ede16edb46ed866ed596ed2b6ecfe6ecd16eca56ec786,
        0xec4b6ec1f6ebf26ebc66eb9a6eb6e6eb436eb176eaeb6eac06ea956ea6a6ea3f,
        0x6ea146e9e96e9be6e9946e96a6e93f6e9156e8eb6e8c16e8986e86e6e8456e81,
        0xb6e7f26e7c96e7a06e7776e74e6e7266e6fd6e6d56e6ac6e6846e65c6e6346e6,
        0x0d6e5e56e5bd6e5966e56e6e5476e5206e4f96e4d26e4ab6e4856e45e6e4386e,
        0x4116e3eb6e3c56e39f6e3796e3536e32e6e3086e2e36e2bd6e2986e2736e24e6,
        0xe2296e2046e1df6e1bb6e1966e1726e14d6e1296e1056e0e16e0bd6e0996e075,
        0x6e0526e02e6e00b6dfe86dfc46dfa16df7e6df5b6df396df166def36ded16dea,
        0xe6de8c6de6a6de476de256de036dde26ddc06dd9e6dd7d6dd5b6dd3a6dd186dc,
        0xf76dcd66dcb56dc946dc736dc526dc326dc116dbf16dbd06dbb06db906db706d,
        0xb506db306db106daf06dad06dab16da916da726da526da336da146d9f56d9d66,
        0xd9b76d9986d9796d95b6d93c6d91e6d8ff6d8e16d8c36d8a46d8866d8686d84a,
        0x6d82d6d80f6d7f16d7d36d7b66d7996d77b6d75e6d7416d7246d7076d6ea6d6c,
        0xd6d6b06d6936d6776d65a6d63e6d6216d6056d5e96d5cc6d5b06d5946d5786d5,
        0x5c6d5416d5256d5096d4ee6d4d26d4b76d49b6d4806d4656d44a6d42f6d4146d,
        0x3f96d3de6d3c36d3a96d38e6d3746d3596d33f6d3246d30a6d2f06d2d66d2bc6,
        0xd2a26d2886d26e6d2546d23b6d2216d2086d1ee6d1d56d1bb6d1a26d1896d170,
        0x6d1576d13e6d1256d10c6d0f36d0db6d0c26d0a96d0916d0796d0606d0486d03,
        0x06d0186cfff6cfe76cfcf6cfb86cfa06cf886cf706cf596cf416cf2a6cf126ce,
        0xfb6cee46cecc6ceb56ce9e6ce876ce706ce596ce426ce2c6ce156cdfe6cde86c,
        0xdd16cdbb6cda46cd8e6cd786cd616cd4b6cd356cd1f6cd096ccf36ccde6ccc86,
        0xccb26cc9c6cc876cc716cc5c6cc476cc316cc1c6cc076cbf26cbdd6cbc86cbb3,
        0x6cb9e6cb896cb746cb5f6cb4b6cb366cb226cb0d6caf96cae46cad06cabc6caa,
        0x86ca946ca7f6ca6b6ca586ca446ca306ca1c6ca086c9f56c9e16c9ce6c9ba6c9,
        0xa76c9936c9806c96d6c95a6c9476c9346c9216c90e6c8fb6c8e86c8d56c8c26c,
        0x8b06c89d6c88b6c8786c8666c8536c8416c82f6c81d6c80b6c7f86c7e66c7d46,
        0xc7c36c7b16c79f6c78d6c77b6c76a6c7586c7476c7356c7246c7136c7016c6f0,
        0x6c6df6c6ce6c6bd6c6ac6c69b6c68a6c6796c6686c6576c6476c6366c6256c61,
        0x56c6046c5f46c5e46c5d36c5c36c5b36c5a36c5936c5836c5736c5636c5536c5,
        0x436c5336c5246c5146c5046c4f56c4e56c4d66c4c76c4b76c4a86c4996c48a6c,
        0x47a6c46b6c45c6c44d6c43f6c4306c4216c4126c4036c3f56c3e66c3d86c3c96,
        0xc3bb6c3ac6c39e6c3906c3826c3736c3656c3576c3496c33b6c32d6c3206c312,
        0x6c3046c2f66c2e96c2db6c2ce6c2c06c2b36c2a56c2986c28b6c27e6c2706c26,
        0x36c2566c2496c23c6c22f6c2236c2166c2096c1fc6c1f06c1e36c1d76c1ca6c1,
        0xbe6c1b16c1a56c1996c18c6c1806c1746c1686c15c6c1506c1446c1386c12c6c,
        0x1216c1156c1096c0fe6c0f26c0e76c0db6c0d06c0c46c0b96c0ae6c0a36c0986,
        0xc08c6c0816c0766c06b6c0616c0566c04b6c0406c0366c02b6c0206c0166c00b,
        0x6c0016bff66bfec6bfe26bfd86bfcd6bfc36bfb96bfaf6bfa56bf9b6bf926bf8,
        0x86bf7e6bf746bf6b6bf616bf576bf4e6bf446bf3b6bf326bf286bf1f6bf166bf,
        0x0d6bf046befb6bef26bee96bee06bed76bece6bec66bebd6beb46beac6bea36b,
        0xe9b6be926be8a6be826be796be716be696be616be596be516be496be416be396,
        0xbe316be296be226be1a6be136be0b6be036bdfc6bdf56bded6bde66bddf6bdd8,
        0x6bdd16bdc96bdc26bdbb6bdb56bdae6bda76bda06bd996bd936bd8c6bd866bd7,
        0xf6bd796bd726bd6c6bd666bd5f6bd596bd536bd4d6bd476bd416bd3b6bd356bd,
        0x2f6bd2a6bd246bd1e6bd196bd136bd0e6bd086bd036bcfe6bcf86bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc66bcc26bcbd6bcb86bcb46bcb06,
        0xbcab6bca76bca26bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7a,
        0x6bc776bc736bc6f6bc6c6bc686bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 193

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
        checkHeight grid (reachTick 143 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 193 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 193 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 193 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 193 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 193 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 193 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P193
