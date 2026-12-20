import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3db7d36c7d2b77d1c17d0907cf307cd9d7cbea7ca187c82e7c6317c42,
        0xb7c21b7c0067bdee7bbda7b9c77b7bb7b5b37b3b17b1b87afc77adde7abfd7aa,
        0x257a8577a6907a4d27a31d7a17079fcc79e3079c9c79b107998a7980d7969779,
        0x527793bf7925d7910178fab78e5c78d1278bce78a8f7895678821786f3785c87,
        0x84a278381782657814d7803977f2977e1d77d1577c1077b1077a137791977823,
        0x7773077641775547746b77385772a1771c0770e37700776f2f76e5976d8676cb,
        0x576be676b1a76a5076989768c3768007673f76680765c3765087644f76398762,
        0xe27622f7617d760cd7601f75f7375ec875e1f75d7775cd175c2d75b8a75ae975,
        0xa49759aa7590d75871757d77573e756a6756107557b754e775454753c3753327,
        0x52a37521575189750fd7507374fe974f6174ed974e5374dce74d4974cc674c44,
        0x74bc374b4274ac374a44749c77494a748ce74853747d974760746e774670745f,
        0x9745837450e7449a74426743b374341742d07425f741ef7418074112740a4740,
        0x3773fcb73f5f73ef473e8973e2073db773d4e73ce773c7f73c1973bb373b4d73,
        0xae973a8573a21739be7395c738fa7389873838737d77377873719736ba7365c7,
        0x35fe735a173545734e97348d73432733d77337d73324732ca7327273219731c2,
        0x7316a73113730bd730677301172fbc72f6872f1372ec072e6c72e1972dc672d7,
        0x472d2372cd172c8072c2f72bdf72b8f72b4072af172aa272a5472a06729b8729,
        0x6b7291e728d17288572839727ee727a3727587270e726c37267a72630725e772,
        0x59e725567250d724c67247e72437723f0723a9723637231d722d7722927224d7,
        0x2208721c37217f7213b720f7720b4720717202e71feb71fa971f6771f2571ee4,
        0x71ea371e6271e2171de071da071d6071d2171ce171ca271c6371c2471be671ba,
        0x871b6a71b2c71aef71ab271a7571a38719fb719bf71983719477190c718d0718,
        0x957185a71820717e5717ab7177171737716fd716c47168b7165271619715e071,
        0x5a8715707153871500714c9714917145a71423713ed713b67138071349713137,
        0x12de712a8712737123d71208711d47119f7116a7113671102710ce7109a71067,
        0x710337100070fcd70f9a70f6870f3570f0370ed170e9f70e6d70e3b70e0970dd,
        0x870da770d7670d4570d1470ce470cb370c8370c5370c2370bf470bc470b9570b,
        0x6570b3670b0770ad870aaa70a7b70a4d70a1f709f1709c370995709677093a70,
        0x90d708df708b270885708597082c70800707d3707a77077b7074f70723706f87,
        0x06cc706a1706767064b70620705f5705ca7059f705757054b70521704f7704cd,
        0x704a3704797045070426703fd703d4703ab70382703597033070308702df702b,
        0x77028f702677023f70217701f0701c8701a170179701527012b70104700dd700,
        0xb67009070069700437001c6fff66ffd06ffaa6ff846ff5f6ff396ff136feee6f,
        0xec96fea46fe7e6fe596fe356fe106fdeb6fdc76fda26fd7e6fd5a6fd366fd116,
        0xfcee6fcca6fca66fc826fc5f6fc3c6fc186fbf56fbd26fbaf6fb8c6fb696fb47,
        0x6fb246fb016fadf6fabd6fa9a6fa786fa566fa346fa136f9f16f9cf6f9ae6f98,
        0xc6f96b6f94a6f9296f9076f8e66f8c66f8a56f8846f8636f8436f8236f8026f7,
        0xe26f7c26f7a26f7826f7626f7426f7226f7036f6e36f6c46f6a56f6856f6666f,
        0x6476f6286f6096f5ea6f5cb6f5ad6f58e6f5706f5516f5336f5156f4f76f4d96,
        0xf4bb6f49d6f47f6f4616f4436f4266f4086f3eb6f3ce6f3b06f3936f3766f359,
        0x6f33c6f31f6f3036f2e66f2c96f2ad6f2906f2746f2586f23b6f21f6f2036f1e,
        0x76f1cb6f1b06f1946f1786f15d6f1416f1266f10a6f0ef6f0d46f0b96f09d6f0,
        0x826f0686f04d6f0326f0176effd6efe26efc86efad6ef936ef796ef5e6ef446e,
        0xf2a6ef106eef66eedd6eec36eea96ee8f6ee766ee5c6ee436ee2a6ee106edf76,
        0xedde6edc56edac6ed936ed7a6ed626ed496ed306ed186ecff6ece76ecce6ecb6,
        0x6ec9e6ec866ec6e6ec566ec3e6ec266ec0e6ebf66ebde6ebc76ebaf6eb986eb8,
        0x06eb696eb526eb3a6eb236eb0c6eaf56eade6eac76eab06ea9a6ea836ea6c6ea,
        0x566ea3f6ea296ea126e9fc6e9e66e9cf6e9b96e9a36e98d6e9776e9616e94b6e,
        0x9366e9206e90a6e8f56e8df6e8ca6e8b46e89f6e88a6e8746e85f6e84a6e8356,
        0xe8206e80b6e7f66e7e26e7cd6e7b86e7a46e78f6e77b6e7666e7526e73d6e729,
        0x6e7156e7016e6ed6e6d96e6c56e6b16e69d6e6896e6766e6626e64e6e63b6e62,
        0x76e6146e6006e5ed6e5da6e5c76e5b46e5a06e58d6e57a6e5686e5556e5426e5,
        0x2f6e51c6e50a6e4f76e4e56e4d26e4c06e4ae6e49b6e4896e4776e4656e4536e,
        0x4416e42f6e41d6e40b6e3f96e3e76e3d66e3c46e3b36e3a16e3906e37e6e36d6,
        0xe35b6e34a6e3396e3286e3176e3066e2f56e2e46e2d36e2c26e2b26e2a16e290,
        0x6e2806e26f6e25f6e24e6e23e6e22d6e21d6e20d6e1fd6e1ed6e1dd6e1cd6e1b,
        0xd6e1ad6e19d6e18d6e17d6e16e6e15e6e14f6e13f6e1306e1206e1116e1016e0,
        0xf26e0e36e0d46e0c56e0b66e0a76e0986e0896e07a6e06b6e05c6e04e6e03f6e,
        0x0306e0226e0136e0056dff76dfe86dfda6dfcc6dfbe6dfb06dfa16df936df856,
        0xdf786df6a6df5c6df4e6df406df336df256df186df0a6defd6deef6dee26ded4,
        0x6dec76deba6dead6dea06de936de866de796de6c6de5f6de526de456de396de2,
        0xc6de1f6de136de066ddfa6ddee6dde16ddd56ddc96ddbc6ddb06dda46dd986dd,
        0x8c6dd806dd746dd696dd5d6dd516dd456dd3a6dd2e6dd226dd176dd0c6dd006d,
        0xcf56dce96dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc706,
        0xdc666dc5b6dc506dc466dc3b6dc316dc276dc1c6dc126dc086dbfd6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbad6dba46db9a6db906db876db7d6db746db6,
        0xa6db616db576db4e6db456db3c6db326db296db206db176db0e6db056dafc6da,
        0xf46daeb6dae26dad96dad16dac86dac06dab76daaf6daa66da9e6da966da8e6d,
        0xa856da7d6da756da6d6da656da5d6da556da4e6da466da3e6da366da2f6da276,
        0xda206da186da116da096da026d9fb6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b56d9ae6d9a76d9a16d99a6d9936d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91c6d9166d9116d90b6d9066d9016d8fc6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d96d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3ed7d3a37d3117d23b7d1277cfde7ce647ccc17cafe7c91f7c72b7c52a7c31,
        0xf7c10c7bef67bce07bacc7b8bd7b6b37b4ae7b2b07b0bc7aecf7acea7ab0e7a9,
        0x3a7a7707a5ae7a3f57a2447a09b79efb79d6379bd479a4b798c979750795dd79,
        0x4717930c791ad7905478f0278db578c6e78b2d789f1788ba787897865c785347,
        0x8411782f2781d8780c177fb077ea277d9877c9277b8f77a91779957789e777a9,
        0x776b8775ca774df773f77731277230771517707476f9b76ec376def76d1d76c4,
        0xd76b7f76ab5769ec76925768617679f766df7662176565764ab763f37633d762,
        0x88761d6761257607675fc975f1d75e7375dcb75d2475c7f75bdb75b3975a9875,
        0x9f97595b758bf758247578a756f27565b755c5755307549d7540b7537a752eb7,
        0x525c751cf75143750b77502e74fa574f1d74e9674e1074d8b74d0874c8574c03,
        0x74b8274b0274a8374a05749887490c74890748167479c74723746ab74634745b,
        0xe74548744d474460743ec7437a743087429774227741b874149740db7406d740,
        0x0173f9573f2973ebf73e5473deb73d8273d1a73cb373c4c73be673b8073b1b73,
        0xab673a53739ef7398d7392a738c97386873807737a773748736e97368b7362d7,
        0x35d07357373516734bb7345f73404733aa73350732f77329e73245731ed73196,
        0x7313f730e8730927303c72fe772f9272f3d72ee972e9672e4372df072d9d72d4,
        0xb72cfa72ca972c5872c0772bb772b6872b1872ac972a7b72a2d729df72991729,
        0x44728f8728ab7285f72814727c87277d72733726e87269e726557260b725c272,
        0x57a72531724e9724a27245a72413723cc7238672340722fa722b47226f7222a7,
        0x21e5721a17215d72119720d5720927204f7200d71fca71f8871f4671f0471ec3,
        0x71e8271e4171e0171dc071d8071d4071d0171cc271c8371c4471c0571bc771b8,
        0x971b4b71b0e71ad071a9371a5671a1a719dd719a17196571929718ee718b3718,
        0x787183d71802717c87178e717547171a716e1716a77166e71635715fd715c471,
        0x58c715547151c714e4714ad714767143f71408713d17139b713657132e712f97,
        0x12c37128d7125871223711ee711b971185711507111c710e8710b4710817104d,
        0x7101a70fe770fb470f8170f4e70f1c70eea70eb770e8670e5470e2270df170dc,
        0x070d8e70d5d70d2d70cfc70ccc70c9b70c6b70c3b70c0b70bdc70bac70b7d70b,
        0x4e70b1f70af070ac170a9270a6470a3670a08709da709ac7097e709517092370,
        0x8f6708c97089c7086f7084270816707e9707bd7079170765707397070e706e27,
        0x06b77068b70660706357060a705df705b57058a70560705367050c704e2704b8,
        0x7048e704647043b70412703e8703bf703967036d703457031c702f4702cb702a,
        0x37027b702537022b70203701dc701b47018d701667013e70117700f0700ca700,
        0xa37007c7005670030700096ffe36ffbd6ff976ff716ff4c6ff266ff016fedb6f,
        0xeb66fe916fe6c6fe476fe226fdfd6fdd96fdb46fd906fd6c6fd486fd236fd006,
        0xfcdc6fcb86fc946fc716fc4d6fc2a6fc076fbe36fbc06fb9d6fb7b6fb586fb35,
        0x6fb136faf06face6faac6fa896fa676fa456fa246fa026f9e06f9be6f99d6f97,
        0xc6f95a6f9396f9186f8f76f8d66f8b56f8946f8746f8536f8336f8126f7f26f7,
        0xd26f7b26f7926f7726f7526f7326f7136f6f36f6d46f6b46f6956f6766f6576f,
        0x6376f6196f5fa6f5db6f5bc6f59e6f57f6f5616f5426f5246f5066f4e86f4ca6,
        0xf4ac6f48e6f4706f4526f4356f4176f3fa6f3dc6f3bf6f3a26f3856f3686f34b,
        0x6f32e6f3116f2f46f2d86f2bb6f29f6f2826f2666f24a6f22d6f2116f1f56f1d,
        0x96f1bd6f1a26f1866f16a6f14f6f1336f1186f0fd6f0e16f0c66f0ab6f0906f0,
        0x756f05a6f03f6f0256f00a6efef6efd56efba6efa06ef866ef6b6ef516ef376e,
        0xf1d6ef036eee96eed06eeb66ee9c6ee836ee696ee506ee366ee1d6ee046edeb6,
        0xedd26edb96eda06ed876ed6e6ed556ed3d6ed246ed0b6ecf36ecdb6ecc26ecaa,
        0x6ec926ec7a6ec626ec4a6ec326ec1a6ec026ebea6ebd36ebbb6eba36eb8c6eb7,
        0x56eb5d6eb466eb2f6eb186eb016eaea6ead36eabc6eaa56ea8e6ea776ea616ea,
        0x4a6ea346ea1d6ea076e9f16e9da6e9c46e9ae6e9986e9826e96c6e9566e9416e,
        0x92b6e9156e8ff6e8ea6e8d46e8bf6e8aa6e8946e87f6e86a6e8556e8406e82b6,
        0xe8166e8016e7ec6e7d76e7c36e7ae6e7996e7856e7706e75c6e7486e7336e71f,
        0x6e70b6e6f76e6e36e6cf6e6bb6e6a76e6936e67f6e66c6e6586e6456e6316e61,
        0xe6e60a6e5f76e5e46e5d06e5bd6e5aa6e5976e5846e5716e55e6e54b6e5396e5,
        0x266e5136e5016e4ee6e4dc6e4c96e4b76e4a46e4926e4806e46e6e45c6e44a6e,
        0x4386e4266e4146e4026e3f06e3df6e3cd6e3bb6e3aa6e3986e3876e3756e3646,
        0xe3536e3426e3306e31f6e30e6e2fd6e2ec6e2dc6e2cb6e2ba6e2a96e2996e288,
        0x6e2776e2676e2566e2466e2366e2256e2156e2056e1f56e1e56e1d56e1c56e1b,
        0x56e1a56e1956e1856e1766e1666e1566e1476e1376e1286e1186e1096e0fa6e0,
        0xeb6e0db6e0cc6e0bd6e0ae6e09f6e0906e0816e0736e0646e0556e0466e0386e,
        0x0296e01b6e00c6dffe6dfef6dfe16dfd36dfc56dfb76dfa86df9a6df8c6df7e6,
        0xdf716df636df556df476df3a6df2c6df1e6df116df036def66dee86dedb6dece,
        0x6dec16deb36dea66de996de8c6de7f6de726de656de596de4c6de3f6de326de2,
        0x66de196de0d6de006ddf46dde76dddb6ddcf6ddc36ddb66ddaa6dd9e6dd926dd,
        0x866dd7a6dd6e6dd636dd576dd4b6dd3f6dd346dd286dd1d6dd116dd066dcfa6d,
        0xcef6dce46dcd96dccd6dcc26dcb76dcac6dca16dc966dc8b6dc816dc766dc6b6,
        0xdc606dc566dc4b6dc416dc366dc2c6dc216dc176dc0d6dc026dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba96db9f6db956db8c6db826db786db6f6db6,
        0x56db5c6db536db496db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae66dade6dad56dacd6dac46dabb6dab36daab6daa26da9a6da926da8a6d,
        0xa816da796da716da696da616da596da516da4a6da426da3a6da336da2b6da236,
        0xda1c6da146da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93b6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 213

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
        checkHeight grid (reachTick 150 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 213 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 213 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 213 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P213
