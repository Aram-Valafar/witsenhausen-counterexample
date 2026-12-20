import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfe76bf876bef76be176bd076bbb76ba376b8676b6776b4376b1c76af,
        0x276ac476a9376a5e76a26769eb769ad7696c76928768e1768987684c767fd767,
        0xab7675876701766a97664e765f17659276532764cf7646b764047639c7633376,
        0x2c87625c761ee7617f7610f7609e7602c75fb875f4475ecf75e5975de275d6a7,
        0x5cf275c7975c0075b8675b0c75a9175a167599a7591e758a275826757a97572d,
        0x756b075633755b675539754bc7543f753c275346752c97524c751d075153750d,
        0x77505b74fdf74f6474ee974e6d74df374d7874cfe74c8474c0b74b9174b1874a,
        0xa074a28749b074938748c17484a747d47475e746e974674745ff7458b7451774,
        0x4a374430743be7434c742da74269741f87418874118740a87403973fcb73f5d7,
        0x3eef73e8273e1573da973d3d73cd273c6773bfc73b9273b2973ac073a57739ef,
        0x7398773920738b973852737ec7378773722736bd73659735f5735927352f734c,
        0xc7346a73409733a773347732e67328673227731c8731697310b730ad7305072f,
        0xf372f9672f3a72ede72e8272e2772dcd72d7272d1972cbf72c6672c0d72bb572,
        0xb5d72b0572aae72a5772a01729ab7295572900728ab7285672802727ae7275a7,
        0x2707726b47266272610725be7256c7251b724ca7247a7242a723da7238a7233b,
        0x722ec7229e7225072202721b4721677211a720cd720817203571fe971f9e71f5,
        0x371f0871ebe71e7371e2971de071d9671d4d71d0571cbc71c7471c2c71be471b,
        0x9d71b5671b0f71ac971a8271a3c719f7719b17196c71927718e37189e7185a71,
        0x816717d37178f7174c71709716c7716847164271600715bf7157d7153c714fb7,
        0x14ba7147a7143a713fa713ba7137b7133b712fc712be7127f7124171203711c5,
        0x71187711497110c710cf71092710567101970fdd70fa170f6570f2a70eef70eb,
        0x370e7970e3e70e0370dc970d8f70d5570d1b70ce270ca870c6f70c3670bfe70b,
        0xc570b8d70b5570b1d70ae570aad70a7670a3f70a08709d17099a709647092d70,
        0x8f7708c17088c7085670821707eb707b6707817074d70718706e4706b07067c7,
        0x064870614705e0705ad7057a7054770514704e1704af7047c7044a70418703e6,
        0x703b5703837035270320702ef702be7028d7025d7022c701fc701cc7019c7016,
        0xc7013c7010c700dd700ae7007f7004f700216fff26ffc36ff956ff676ff386ff,
        0x0a6fedd6feaf6fe816fe546fe266fdf96fdcc6fd9f6fd736fd466fd196fced6f,
        0xcc16fc956fc696fc3d6fc116fbe66fbba6fb8f6fb646fb396fb0e6fae36fab86,
        0xfa8e6fa636fa396fa0f6f9e56f9bb6f9916f9676f93e6f9146f8eb6f8c26f899,
        0x6f8706f8476f81e6f7f56f7cd6f7a56f77c6f7546f72c6f7046f6dc6f6b56f68,
        0xd6f6666f63e6f6176f5f06f5c96f5a26f57b6f5556f52e6f5086f4e16f4bb6f4,
        0x956f46f6f4496f4236f3fd6f3d86f3b26f38d6f3686f3426f31d6f2f86f2d46f,
        0x2af6f28a6f2666f2416f21d6f1f96f1d46f1b06f18c6f1696f1456f1216f0fe6,
        0xf0da6f0b76f0946f0706f04d6f02a6f0086efe56efc26efa06ef7d6ef5b6ef38,
        0x6ef166eef46eed26eeb06ee8e6ee6d6ee4b6ee296ee086ede76edc56eda46ed8,
        0x36ed626ed416ed206ed006ecdf6ecbe6ec9e6ec7d6ec5d6ec3d6ec1d6ebfd6eb,
        0xdd6ebbd6eb9d6eb7e6eb5e6eb3f6eb1f6eb006eae16eac16eaa26ea836ea646e,
        0xa456ea276ea086e9e96e9cb6e9ad6e98e6e9706e9526e9346e9166e8f86e8da6,
        0xe8bc6e89e6e8816e8636e8466e8296e80b6e7ee6e7d16e7b46e7976e77a6e75d,
        0x6e7406e7246e7076e6eb6e6ce6e6b26e6966e6796e65d6e6416e6256e6096e5e,
        0xd6e5d26e5b66e59a6e57f6e5636e5486e52d6e5116e4f66e4db6e4c06e4a56e4,
        0x8a6e4706e4556e43a6e4206e4056e3eb6e3d06e3b66e39c6e3826e3686e34e6e,
        0x3346e31a6e3006e2e66e2cd6e2b36e2996e2806e2676e24d6e2346e21b6e2026,
        0xe1e96e1d06e1b76e19e6e1856e16c6e1546e13b6e1236e10a6e0f26e0da6e0c1,
        0x6e0a96e0916e0796e0616e0496e0316e01a6e0026dfea6dfd36dfbb6dfa46df8,
        0xc6df756df5e6df476df2f6df186df016deea6ded36debd6dea66de8f6de796de,
        0x626de4c6de356de1f6de086ddf26dddc6ddc66ddb06dd9a6dd846dd6e6dd586d,
        0xd426dd2d6dd176dd026dcec6dcd76dcc16dcac6dc976dc816dc6c6dc576dc426,
        0xdc2d6dc186dc036dbef6dbda6dbc56dbb16db9c6db886db736db5f6db4a6db36,
        0x6db226db0e6dafa6dae66dad26dabe6daaa6da966da836da6f6da5b6da486da3,
        0x46da216da0d6d9fa6d9e76d9d36d9c06d9ad6d99a6d9876d9746d9616d94f6d9,
        0x3c6d9296d9166d9046d8f16d8df6d8cc6d8ba6d8a86d8956d8836d8716d85f6d,
        0x84d6d83b6d8296d8176d8056d7f46d7e26d7d06d7bf6d7ad6d79c6d78a6d7796,
        0xd7676d7566d7456d7346d7236d7126d7016d6f06d6df6d6ce6d6bd6d6ac6d69c,
        0x6d68b6d67a6d66a6d65a6d6496d6396d6286d6186d6086d5f86d5e86d5d86d5c,
        0x86d5b86d5a86d5986d5886d5796d5696d5596d54a6d53a6d52b6d51b6d50c6d4,
        0xfd6d4ed6d4de6d4cf6d4c06d4b16d4a26d4936d4846d4756d4666d4586d4496d,
        0x43a6d42c6d41d6d40f6d4006d3f26d3e46d3d56d3c76d3b96d3ab6d39d6d38f6,
        0xd3816d3736d3656d3576d3496d33c6d32e6d3206d3136d3056d2f86d2eb6d2dd,
        0x6d2d06d2c36d2b56d2a86d29b6d28e6d2816d2746d2676d25a6d24e6d2416d23,
        0x46d2276d21b6d20e6d2026d1f56d1e96d1dd6d1d06d1c46d1b86d1ac6d1a06d1,
        0x946d1886d17c6d1706d1646d1586d14c6d1416d1356d1296d11e6d1126d1076d,
        0x0fb6d0f06d0e56d0da6d0ce6d0c36d0b86d0ad6d0a26d0976d08c6d0816d0776,
        0xd06c6d0616d0566d04c6d0416d0376d02c6d0226d0186d00d6d0036cff96cfef,
        0x6cfe46cfda6cfd06cfc66cfbd6cfb36cfa96cf9f6cf956cf8c6cf826cf796cf6,
        0xf6cf666cf5c6cf536cf496cf406cf376cf2e6cf256cf1c6cf136cf0a6cf016ce,
        0xf86ceef6cee66cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce9a6ce916c,
        0xe896ce816ce796ce716ce696ce616ce596ce516ce496ce416ce3a6ce326ce2a6,
        0xce236ce1b6ce146ce0c6ce056cdfe6cdf66cdef6cde86cde16cdda6cdd36cdcc,
        0x6cdc56cdbe6cdb76cdb06cdaa6cda36cd9c6cd966cd8f6cd896cd826cd7c6cd7,
        0x66cd706cd696cd636cd5d6cd576cd516cd4b6cd456cd3f6cd396cd346cd2e6cd,
        0x286cd236cd1d6cd186cd126cd0d6cd086cd026ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc806cc7c6cc78,
        0x6cc756cc716cc6e6cc6a6cc676cc636cc606cc5d6cc5a6cc576cc536cc506cc4,
        0xd6cc4b6cc486cc456cc426cc3f6cc3d6cc3a6cc386cc356cc336cc306cc2e6cc,
        0x2c6cc2a6cc286cc256cc236cc216cc206cc1e6cc1c6cc1a6cc186cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc096cc086cc076cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bff76bfb76bf476be876bd976bc676baf76b9576b7776b5576b3076b0776ad,
        0xb76aab76a7876a4276a09769cc7698d7694a76905768bd7687276824767d4767,
        0x817672c766d57667b76620765c276562765007649d76437763d076368762fd76,
        0x29276225761b776147760d67606575ff275f7e75f0975e9375e1d75da675d2e7,
        0x5cb575c3c75bc375b4975ace75a53759d87595c758e075864757e77576b756ee,
        0x75671755f475577754fb7547e7540175384753077528a7520e75191751157509,
        0x97501d74fa174f2674eab74e3074db574d3b74cc174c4774bce74b5574adc74a,
        0x64749ec74974748fd748867480f7479974723746ae74639745c574551744dd74,
        0x46a743f77438574313742a174230741c074150740e0740717400273f9473f267,
        0x3eb873e4b73ddf73d7373d0773c9c73c3173bc773b5d73af473a8b73a23739bb,
        0x73953738ec738857381f737b973754736ef7368b73627735c373560734fd7349,
        0xb73439733d87337773316732b673257731f7731987313a730dc7307e7302172f,
        0xc472f6872f0c72eb072e5572dfa72d9f72d4572cec72c9272c3a72be172b8972,
        0xb3172ada72a8372a2c729d6729807292a728d5728807282c727d872784727317,
        0x26de7268b72639725e77259572544724f3724a27245272402723b27236372314,
        0x722c57227772229721db7218e72140720f4720a77205b7200f71fc471f7871f2,
        0xd71ee371e9871e4e71e0571dbb71d7271d2971ce071c9871c5071c0871bc171b,
        0x7a71b3371aec71aa671a5f71a1a719d47198f7194a71905718c07187c7183871,
        0x7f4717b17176e7172b716e8716a57166371621715df7159e7155d7151c714db7,
        0x149a7145a7141a713da7139a7135b7131c712dd7129e7126071222711e3711a6,
        0x711687112b710ee710b1710747103770ffb70fbf70f8370f4870f0c70ed170e9,
        0x670e5b70e2170de670dac70d7270d3870cfe70cc570c8c70c5370c1a70be170b,
        0xa970b7170b3970b0170ac970a9270a5a70a23709ec709b57097f709487091270,
        0x8dc708a6708717083b70806707d17079c7076770732706fe706ca70696706627,
        0x062e705fa705c770594705607052d704fb704c8704967046370431703ff703cd,
        0x7039c7036a7033970308702d7702a6702757024470214701e4701b4701847015,
        0x470124700f5700c5700967006770038700096ffdb6ffac6ff7e6ff4f6ff216fe,
        0xf36fec66fe986fe6a6fe3d6fe106fde36fdb66fd896fd5c6fd306fd036fcd76f,
        0xcab6fc7f6fc536fc276fbfb6fbd06fba46fb796fb4e6fb236faf86facd6faa36,
        0xfa786fa4e6fa246f9fa6f9d06f9a66f97c6f9526f9296f8ff6f8d66f8ad6f884,
        0x6f85b6f8326f80a6f7e16f7b96f7906f7686f7406f7186f6f06f6c96f6a16f67,
        0x96f6526f62b6f6046f5dc6f5b56f58f6f5686f5416f51b6f4f46f4ce6f4a86f4,
        0x826f45c6f4366f4106f3eb6f3c56f3a06f37a6f3556f3306f30b6f2e66f2c16f,
        0x29c6f2786f2536f22f6f20b6f1e66f1c26f19e6f17a6f1576f1336f10f6f0ec6,
        0xf0c96f0a56f0826f05f6f03c6f0196eff66efd36efb16ef8e6ef6c6ef496ef27,
        0x6ef056eee36eec16ee9f6ee7d6ee5c6ee3a6ee196edf76edd66edb56ed946ed7,
        0x26ed526ed316ed106ecef6eccf6ecae6ec8e6ec6d6ec4d6ec2d6ec0d6ebed6eb,
        0xcd6ebad6eb8d6eb6e6eb4e6eb2f6eb0f6eaf06ead16eab26ea936ea746ea556e,
        0xa366ea176e9f96e9da6e9bc6e99d6e97f6e9616e9436e9256e9076e8e96e8cb6,
        0xe8ad6e8906e8726e8556e8376e81a6e7fd6e7df6e7c26e7a56e7886e76c6e74f,
        0x6e7326e7156e6f96e6dc6e6c06e6a46e6876e66b6e64f6e6336e6176e5fb6e5e,
        0x06e5c46e5a86e58d6e5716e5566e53a6e51f6e5046e4e96e4ce6e4b36e4986e4,
        0x7d6e4626e4486e42d6e4126e3f86e3dd6e3c36e3a96e38f6e3756e35b6e3416e,
        0x3276e30d6e2f36e2d96e2c06e2a66e28d6e2736e25a6e2416e2276e20e6e1f56,
        0xe1dc6e1c36e1aa6e1926e1796e1606e1486e12f6e1176e0fe6e0e66e0ce6e0b5,
        0x6e09d6e0856e06d6e0556e03d6e0256e00e6dff66dfde6dfc76dfaf6df986df8,
        0x16df696df526df3b6df246df0d6def66dedf6dec86deb16de9b6de846de6d6de,
        0x576de406de2a6de146ddfd6dde76ddd16ddbb6dda56dd8f6dd796dd636dd4d6d,
        0xd386dd226dd0c6dcf76dce16dccc6dcb76dca16dc8c6dc776dc626dc4d6dc386,
        0xdc236dc0e6dbf96dbe46dbd06dbbb6dba66db926db7d6db696db556db406db2c,
        0x6db186db046daf06dadc6dac86dab46daa06da8c6da796da656da516da3e6da2,
        0xa6da176da046d9f06d9dd6d9ca6d9b76d9a46d9916d97e6d96b6d9586d9456d9,
        0x326d9206d90d6d8fb6d8e86d8d66d8c36d8b16d89f6d88c6d87a6d8686d8566d,
        0x8446d8326d8206d80e6d7fc6d7eb6d7d96d7c76d7b66d7a46d7936d7816d7706,
        0xd75f6d74e6d73c6d72b6d71a6d7096d6f86d6e76d6d66d6c66d6b56d6a46d693,
        0x6d6836d6726d6626d6516d6416d6316d6206d6106d6006d5f06d5e06d5d06d5c,
        0x06d5b06d5a06d5906d5806d5716d5616d5516d5426d5326d5236d5146d5046d4,
        0xf56d4e66d4d76d4c76d4b86d4a96d49a6d48b6d47d6d46e6d45f6d4506d4426d,
        0x4336d4246d4166d4086d3f96d3eb6d3dc6d3ce6d3c06d3b26d3a46d3966d3886,
        0xd37a6d36c6d35e6d3506d3436d3356d3276d31a6d30c6d2ff6d2f16d2e46d2d6,
        0x6d2c96d2bc6d2af6d2a26d2956d2886d27b6d26e6d2616d2546d2476d23a6d22,
        0xe6d2216d2156d2086d1fc6d1ef6d1e36d1d66d1ca6d1be6d1b26d1a66d19a6d1,
        0x8e6d1826d1766d16a6d15e6d1526d1466d13b6d12f6d1246d1186d10d6d1016d,
        0x0f66d0ea6d0df6d0d46d0c96d0be6d0b36d0a86d09d6d0926d0876d07c6d0716,
        0xd0666d05c6d0516d0476d03c6d0326d0276d01d6d0126d0086cffe6cff46cfea,
        0x6cfdf6cfd56cfcb6cfc26cfb86cfae6cfa46cf9a6cf916cf876cf7d6cf746cf6,
        0xa6cf616cf576cf4e6cf456cf3c6cf326cf296cf206cf176cf0e6cf056cefc6ce,
        0xf36ceeb6cee26ced96ced16cec86cebf6ceb76ceaf6cea66ce9e6ce956ce8d6c,
        0xe856ce7d6ce756ce6d6ce656ce5d6ce556ce4d6ce456ce3d6ce366ce2e6ce276,
        0xce1f6ce176ce106ce096ce016cdfa6cdf36cdec6cde46cddd6cdd66cdcf6cdc8,
        0x6cdc16cdbb6cdb46cdad6cda66cda06cd996cd936cd8c6cd866cd7f6cd796cd7,
        0x36cd6c6cd666cd606cd5a6cd546cd4e6cd486cd426cd3c6cd376cd316cd2b6cd,
        0x266cd206cd1a6cd156cd106cd0a6cd056cd006ccfa6ccf56ccf06cceb6cce66c,
        0xce16ccdc6ccd76ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb36ccae6ccaa6,
        0xcca66cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7e6cc7a6cc76,
        0x6cc736cc6f6cc6c6cc686cc656cc626cc5e6cc5b6cc586cc556cc526cc4f6cc4,
        0xc6cc496cc466cc446cc416cc3e6cc3c6cc396cc366cc346cc326cc2f6cc2d6cc,
        0x2b6cc296cc276cc246cc226cc206cc1f6cc1d6cc1b6cc196cc186cc166cc146c,
        0xc136cc116cc106cc0f6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 187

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
        checkHeight grid (reachTick 147 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 187 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 187 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 187 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P187
