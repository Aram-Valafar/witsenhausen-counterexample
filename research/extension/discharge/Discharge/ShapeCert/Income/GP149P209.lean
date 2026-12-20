import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3e87c39f7c3287c2857c1b77c0c67bfaf7be7c7bd2d7bbc77ba4d7b8c,
        0x57b72f7b58e7b3e57b2397b0887aed77ad257ab737a9c37a8187a66f7a4c97a3,
        0x287a18d79ff779e6579cd979b53799d379858796e3795757940a792a67914878,
        0xfef78e9b78d4d78c0378abf789807884678710785df784b37838b78267781487,
        0x802c77f1577e0277cf377be777adf779da778da777dc776e2775eb774f877407,
        0x7731a7722f771487706376f8176ea176dc576ceb76c1376b3f76a6c7699c768c,
        0xe768027673976672765ad764ea764297636b762ae761f37613a7608375fce75f,
        0x1a75e6875db875d0a75c5d75bb275b0975a61759bb7591675873757d17573175,
        0x692755f575558754be754247538c752f575260751cb75138750a67501574f867,
        0x4ef774e6a74dde74d5374cc974c4074bb874b3174aab74a26749a2749207489e,
        0x7481d7479d7471d7469f74622745a57452a744af74435743bc74344742cd7425,
        0x6741e07416b740f7740847401173f9f73f2e73ebd73e4e73ddf73d7073d0373c,
        0x9673c2973bbe73b5373ae873a7f73a16739ad73945738de7387873812737ac73,
        0x748736e3736807361d735ba73558734f77349673436733d67337773318732ba7,
        0x325c731ff731a373146730eb730907303572fdb72f8172f2872ecf72e7672e1f,
        0x72dc772d7072d1a72cc372c6e72c1972bc472b6f72b1b72ac872a7572a22729d,
        0x07297e7292c728db7288a7283a727ea7279a7274b726fc726ad7265f72611725,
        0xc4725777252a724de7249272446723fb723b0723657231b722d1722877223e72,
        0x1f5721ac721647211c720d47208d7204671fff71fb871f7271f2c71ee771ea17,
        0x1e5c71e1871dd371d8f71d4b71d0771cc471c8171c3e71bfc71bba71b7871b36,
        0x71af571ab371a7371a32719f2719b17197271932718f3718b37187571836717f,
        0x8717ba7177c7173e71701716c3716867164a7160d715d171595715597151e714,
        0xe2714a77146c71432713f7713bd713837134971310712d67129d712647122b71,
        0x1f3711ba711827114a71113710db710a47106d7103670fff70fc870f9270f5c7,
        0x0f2670ef070eba70e8570e5070e1b70de670db170d7d70d4870d1470ce070cad,
        0x70c7970c4670c1270bdf70bac70b7a70b4770b1570ae270ab070a7f70a4d70a1,
        0xb709ea709b9709887095770926708f6708c570895708657083570805707d6707,
        0xa6707777074870719706ea706bb7068d7065e7063070602705d4705a67057870,
        0x54b7051d704f0704c370496704697043d70410703e4703b87038c70360703347,
        0x0308702dd702b1702867025b7023070205701da701af701857015b7013070106,
        0x700dc700b3700897005f700367000c6ffe36ffba6ff916ff686ff406ff176fee,
        0xf6fec66fe9e6fe766fe4e6fe266fdfe6fdd76fdaf6fd886fd616fd396fd126fc,
        0xeb6fcc56fc9e6fc776fc516fc2a6fc046fbde6fbb86fb926fb6c6fb476fb216f,
        0xafc6fad66fab16fa8c6fa676fa426fa1d6f9f86f9d46f9af6f98b6f9676f9426,
        0xf91e6f8fa6f8d66f8b36f88f6f86b6f8486f8256f8016f7de6f7bb6f7986f775,
        0x6f7536f7306f70d6f6eb6f6c86f6a66f6846f6626f6406f61e6f5fc6f5db6f5b,
        0x96f5976f5766f5556f5346f5126f4f16f4d06f4b06f48f6f46e6f44e6f42d6f4,
        0x0d6f3ec6f3cc6f3ac6f38c6f36c6f34c6f32c6f30d6f2ed6f2ce6f2ae6f28f6f,
        0x2706f2516f2326f2136f1f46f1d56f1b66f1976f1796f15a6f13c6f11e6f1006,
        0xf0e16f0c36f0a56f0886f06a6f04c6f02e6f0116eff36efd66efb96ef9b6ef7e,
        0x6ef616ef446ef276ef0a6eeee6eed16eeb46ee986ee7c6ee5f6ee436ee276ee0,
        0xb6edef6edd36edb76ed9b6ed7f6ed636ed486ed2c6ed116ecf66ecda6ecbf6ec,
        0xa46ec896ec6e6ec536ec386ec1d6ec036ebe86ebce6ebb36eb996eb7e6eb646e,
        0xb4a6eb306eb166eafc6eae26eac86eaae6ea956ea7b6ea626ea486ea2f6ea156,
        0xe9fc6e9e36e9ca6e9b16e9986e97f6e9666e94d6e9356e91c6e9046e8eb6e8d3,
        0x6e8ba6e8a26e88a6e8726e85a6e8416e82a6e8126e7fa6e7e26e7ca6e7b36e79,
        0xb6e7846e76c6e7556e73e6e7266e70f6e6f86e6e16e6ca6e6b36e69c6e6866e6,
        0x6f6e6586e6426e62b6e6156e5fe6e5e86e5d26e5bc6e5a56e58f6e5796e5636e,
        0x54e6e5386e5226e50c6e4f76e4e16e4cc6e4b66e4a16e48b6e4766e4616e44c6,
        0xe4376e4226e40d6e3f86e3e36e3ce6e3b96e3a56e3906e37c6e3676e3536e33e,
        0x6e32a6e3166e3026e2ee6e2da6e2c66e2b26e29e6e28a6e2766e2626e24f6e23,
        0xb6e2286e2146e2016e1ed6e1da6e1c76e1b46e1a06e18d6e17a6e1676e1556e1,
        0x426e12f6e11c6e10a6e0f76e0e46e0d26e0bf6e0ad6e09b6e0886e0766e0646e,
        0x0526e0406e02e6e01c6e00a6dff86dfe66dfd56dfc36dfb16dfa06df8e6df7d6,
        0xdf6c6df5a6df496df386df276df156df046def36dee26ded16dec16deb06de9f,
        0x6de8e6de7e6de6d6de5d6de4c6de3c6de2c6de1b6de0b6ddfb6ddeb6dddb6ddc,
        0xa6ddbb6ddab6dd9b6dd8b6dd7b6dd6b6dd5c6dd4c6dd3d6dd2d6dd1e6dd0e6dc,
        0xff6dcf06dce06dcd16dcc26dcb36dca46dc956dc866dc776dc686dc5a6dc4b6d,
        0xc3c6dc2e6dc1f6dc106dc026dbf46dbe56dbd76dbc96dbba6dbac6db9e6db906,
        0xdb826db746db666db586db4b6db3d6db2f6db226db146db076daf96daec6dade,
        0x6dad16dac46dab66daa96da9c6da8f6da826da756da686da5b6da4e6da426da3,
        0x56da286da1c6da0f6da036d9f66d9ea6d9dd6d9d16d9c56d9b86d9ac6d9a06d9,
        0x946d9886d97c6d9706d9646d9596d94d6d9416d9356d92a6d91e6d9136d9076d,
        0x8fc6d8f06d8e56d8da6d8cf6d8c46d8b86d8ad6d8a26d8976d88c6d8826d8776,
        0xd86c6d8616d8576d84c6d8416d8376d82c6d8226d8186d80d6d8036d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d79f6d7956d78c6d7826d7796d76,
        0xf6d7666d75c6d7536d74a6d7406d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e66d6de6d6d56d6cc6d6c46d6bb6d6b36d6aa6d6a26d69a6d6916d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6416d63a6d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fe6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5aa6d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5076d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cb6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3f47c3c37c3647c2d67c21d7c13e7c0397bf147bdd37bc787bb087b9867b7f,
        0x77b65c7b4b77b30c7b15e7afad7adfb7ac497aa987a8eb7a7417a5997a3f67a2,
        0x587a0bf79f2c79d9d79c1479a91799137979c7962a794bd79356791f57909a78,
        0xf4378df278ca678b6078a1e788e2787aa78676785487841e782f8781d6780b97,
        0x7fa077e8b77d7977c6c77b6277a5c779597785a7775e77666775717747f77390,
        0x772a4771bb770d476ff176f1076e3376d5776c7f76ba876ad576a03769347686,
        0x87679d766d57660f7654b76489763ca7630c7625076196760de7602875f7375e,
        0xc175e1075d6175cb375c0875b5d75ab575a0e75968758c47582275781756e175,
        0x643755a67550b75471753d875340752aa7521575181750ef7505d74fcd74f3e7,
        0x4eb074e2474d9874d0e74c8474bfc74b7474aee74a68749e474961748de7485d,
        0x747dc7475d746de74660745e374567744ec74472743f97438074308742917421,
        0xb741a674131740bd7404a73fd873f6673ef573e8573e1673da773d3973ccc73c,
        0x5f73bf373b8873b1d73ab373a4a739e17397973912738ab73845737df7377a73,
        0x715736b17364e735eb7358973527734c67346673406733a673347732e97328b7,
        0x322e731d17317473118730bd730627300872fae72f5472efb72ea372e4a72df3,
        0x72d9c72d4572cee72c9972c4372bee72b9972b4572af172a9e72a4b729f9729a,
        0x67295572903728b27286272812727c27277272723726d57268672638725eb725,
        0x9d7255172504724b87246c72421723d57238b72340722f6722ac722637221972,
        0x1d17218872140720f8720b0720697202271fdc71f9571f4f71f0971ec471e7f7,
        0x1e3a71df571db171d6d71d2971ce671ca371c6071c1d71bdb71b9971b5771b15,
        0x71ad471a9371a5271a12719d1719917195271912718d3718947185571817717d,
        0x97179b7175d7171f716e2716a5716687162b715ef715b3715777153b71500714,
        0xc57148a7144f71414713da713a0713667132c712f3712ba71280712487120f71,
        0x1d67119e711667112e710f7710bf71088710517101a70fe470fad70f7770f417,
        0x0f0b70ed570ea070e6a70e3570e0070dcb70d9770d6370d2e70cfa70cc670c93,
        0x70c5f70c2c70bf970bc670b9370b6070b2e70afc70ac970a9770a6670a3470a0,
        0x3709d1709a07096f7093e7090e708dd708ad7087d7084d7081d707ed707be707,
        0x8e7075f7073070701706d2706a4706757064770619705eb705bd7058f7056270,
        0x53470507704da704ad704807045370427703fa703ce703a2703767034a7031e7,
        0x02f2702c77029b70270702457021a701ef701c57019a70170701457011b700f1,
        0x700c77009e700747004a700216fff86ffcf6ffa66ff7d6ff546ff2b6ff036fed,
        0xa6feb26fe8a6fe626fe3a6fe126fdea6fdc36fd9b6fd746fd4d6fd266fcff6fc,
        0xd86fcb16fc8b6fc646fc3e6fc176fbf16fbcb6fba56fb7f6fb596fb346fb0e6f,
        0xae96fac46fa9e6fa796fa546fa2f6fa0b6f9e66f9c26f99d6f9796f9546f9306,
        0xf90c6f8e86f8c56f8a16f87d6f85a6f8366f8136f7f06f7cd6f7aa6f7876f764,
        0x6f7416f71f6f6fc6f6da6f6b76f6956f6736f6516f62f6f60d6f5eb6f5ca6f5a,
        0x86f5876f5656f5446f5236f5026f4e16f4c06f49f6f47e6f45e6f43d6f41d6f3,
        0xfd6f3dc6f3bc6f39c6f37c6f35c6f33c6f31d6f2fd6f2dd6f2be6f29f6f27f6f,
        0x2606f2416f2226f2036f1e46f1c56f1a76f1886f16a6f14b6f12d6f10f6f0f06,
        0xf0d26f0b46f0966f0796f05b6f03d6f0206f0026efe56efc76efaa6ef8d6ef70,
        0x6ef536ef366ef196eefc6eedf6eec36eea66ee8a6ee6d6ee516ee356ee196edf,
        0xd6ede16edc56eda96ed8d6ed716ed566ed3a6ed1f6ed036ece86eccd6ecb26ec,
        0x966ec7b6ec606ec466ec2b6ec106ebf56ebdb6ebc06eba66eb8c6eb716eb576e,
        0xb3d6eb236eb096eaef6ead56eabb6eaa26ea886ea6e6ea556ea3b6ea226ea096,
        0xe9f06e9d66e9bd6e9a46e98b6e9736e95a6e9416e9286e9106e8f76e8df6e8c6,
        0x6e8ae6e8966e87e6e8666e84e6e8366e81e6e8066e7ee6e7d66e7bf6e7a76e78,
        0xf6e7786e7616e7496e7326e71b6e7046e6ed6e6d66e6bf6e6a86e6916e67a6e6,
        0x646e64d6e6376e6206e60a6e5f36e5dd6e5c76e5b16e59a6e5846e56e6e5596e,
        0x5436e52d6e5176e5016e4ec6e4d66e4c16e4ab6e4966e4816e46c6e4566e4416,
        0xe42c6e4176e4026e3ed6e3d96e3c46e3af6e39b6e3866e3716e35d6e3496e334,
        0x6e3206e30c6e2f86e2e46e2d06e2bc6e2a86e2946e2806e26c6e2596e2456e23,
        0x16e21e6e20a6e1f76e1e46e1d06e1bd6e1aa6e1976e1846e1716e15e6e14b6e1,
        0x386e1266e1136e1006e0ee6e0db6e0c96e0b66e0a46e0926e07f6e06d6e05b6e,
        0x0496e0376e0256e0136e0016dfef6dfde6dfcc6dfba6dfa96df976df866df746,
        0xdf636df526df406df2f6df1e6df0d6defc6deeb6deda6dec96deb86dea76de97,
        0x6de866de766de656de546de446de346de236de136de036ddf36dde36ddd36ddc,
        0x26ddb36dda36dd936dd836dd736dd646dd546dd446dd356dd256dd166dd076dc,
        0xf76dce86dcd96dcca6dcba6dcab6dc9c6dc8d6dc7f6dc706dc616dc526dc436d,
        0xc356dc266dc186dc096dbfb6dbec6dbde6dbd06dbc26dbb36dba56db976db896,
        0xdb7b6db6d6db5f6db526db446db366db286db1b6db0d6db006daf26dae56dad8,
        0x6daca6dabd6dab06daa36da966da896da7c6da6f6da626da556da486da3b6da2,
        0xf6da226da156da096d9fc6d9f06d9e36d9d76d9cb6d9bf6d9b26d9a66d99a6d9,
        0x8e6d9826d9766d96a6d95e6d9536d9476d93b6d9306d9246d9186d90d6d9026d,
        0x8f66d8eb6d8e06d8d46d8c96d8be6d8b36d8a86d89d6d8926d8876d87c6d8716,
        0xd8676d85c6d8516d8476d83c6d8326d8276d81d6d8136d8086d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a46d79a6d7916d7876d77d6d7746d76,
        0xa6d7616d7586d74e6d7456d73c6d7326d7296d7206d7176d70e6d7056d6fc6d6,
        0xf36d6eb6d6e26d6d96d6d16d6c86d6bf6d6b76d6ae6d6a66d69e6d6956d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63d6d6366d62e6d6266,
        0xd61f6d6176d6106d6096d6016d5fa6d5f36d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x256d5206d51a6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 209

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
        checkHeight grid (reachTick 149 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 209 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 209 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 209 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 209 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P209
