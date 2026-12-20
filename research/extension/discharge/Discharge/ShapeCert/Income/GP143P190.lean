import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fc777f0777dc777bf7779b777707773c77702776bf7767677626775c,
        0xf775727750e774a477435773c077346772c777243771ba7712e7709d7700876f,
        0x7076ed576e3776d9676cf276c4b76ba376af976a4c7699f768ef7683e7678c76,
        0x6d97662676571764bc764067635076299761e37612c7607575fbe75f0875e517,
        0x5d9b75ce575c3075b7a75ac675a127595e758ac757f97574875697755e775538,
        0x75489753dc7532f75283751d87512d7508474fdc74f3474e8d74de874d4374c9,
        0xf74bfc74b5a74ab974a197497a748dc7483f747a2747077466d745d37453b744,
        0xa37440d74377742e27424e741bb74129740987400873f7973eea73e5d73dd073,
        0xd4473cb973c2f73ba673b1d73a9673a0f739897390473880737fc7377a736f87,
        0x3677735f673577734f87347a733fd7338073304732897320f731957311d730a4,
        0x7302d72fb672f4072ecb72e5672de272d6e72cfb72c8972c1872ba772b3772ac,
        0x772a58729ea7297c7290f728a272836727cb72760726f67268d72623725bb725,
        0x53724ec724857241e723b972353722ef7228b72227721c472161720ff7209d72,
        0x03c71fdc71f7c71f1c71ebd71e5e71e0071da271d4571ce871c8b71c2f71bd47,
        0x1b7971b1e71ac471a6a71a11719b87196071908718b07185971802717ac71756,
        0x71700716ab7165671602715ad7155a71507714b4714617140f713bd7136c7131,
        0xb712ca7127a7122a711da7118b7113c710ed7109f710517100470fb670f6970f,
        0x1d70ed170e8570e3970dee70da370d5870d0e70cc470c7a70c3170be770b9f70,
        0xb5670b0e70ac670a7e70a37709f0709a9709637091c708d7708917084c708067,
        0x07c27077d70739706f5706b17066e7062a705e7705a57056270520704de7049c,
        0x7045b7041a703d9703987035870318702d8702987025970219701da7019c7015,
        0xd7011f700e1700a370065700286ffeb6ffae6ff716ff346fef86febc6fe806fe,
        0x456fe096fdce6fd936fd586fd1d6fce36fca96fc6f6fc356fbfc6fbc26fb896f,
        0xb506fb176fadf6faa66fa6e6fa366f9ff6f9c76f9906f9586f9216f8ea6f8b46,
        0xf87d6f8476f8116f7db6f7a56f7706f73a6f7056f6d06f69b6f6676f6326f5fe,
        0x6f5ca6f5966f5626f52e6f4fb6f4c76f4946f4616f42e6f3fc6f3c96f3976f36,
        0x56f3336f3016f2cf6f29e6f26d6f23b6f20a6f1d96f1a96f1786f1486f1176f0,
        0xe76f0b76f0886f0586f0286eff96efca6ef9b6ef6c6ef3d6ef0e6eee06eeb26e,
        0xe836ee556ee276edfa6edcc6ed9f6ed716ed446ed176ecea6ecbd6ec906ec646,
        0xec386ec0b6ebdf6ebb36eb876eb5c6eb306eb056ead96eaae6ea836ea586ea2d,
        0x6ea026e9d86e9ad6e9836e9596e92f6e9056e8db6e8b16e8886e85e6e8356e80,
        0xc6e7e36e7ba6e7916e7686e7406e7176e6ef6e6c76e69e6e6766e64f6e6276e5,
        0xff6e5d86e5b06e5896e5626e53a6e5136e4ed6e4c66e49f6e4796e4526e42c6e,
        0x4066e3e06e3ba6e3946e36e6e3486e3236e2fd6e2d86e2b36e28d6e2686e2436,
        0xe21f6e1fa6e1d56e1b16e18c6e1686e1446e1206e0fc6e0d86e0b46e0906e06d,
        0x6e0496e0266e0026dfdf6dfbc6df996df766df536df316df0e6deeb6dec96dea,
        0x76de846de626de406de1e6ddfc6dddb6ddb96dd976dd766dd546dd336dd126dc,
        0xf16dcd06dcaf6dc8e6dc6d6dc4c6dc2c6dc0b6dbeb6dbcb6dbaa6db8a6db6a6d,
        0xb4a6db2a6db0a6daeb6dacb6daac6da8c6da6d6da4e6da2e6da0f6d9f06d9d16,
        0xd9b26d9946d9756d9566d9386d9196d8fb6d8dd6d8bf6d8a16d8836d8656d847,
        0x6d8296d80b6d7ee6d7d06d7b36d7956d7786d75b6d73e6d7216d7046d6e76d6c,
        0xa6d6ad6d6906d6746d6576d63b6d61f6d6026d5e66d5ca6d5ae6d5926d5766d5,
        0x5a6d53f6d5236d5076d4ec6d4d06d4b56d49a6d47e6d4636d4486d42d6d4126d,
        0x3f76d3dd6d3c26d3a76d38d6d3726d3586d33e6d3236d3096d2ef6d2d56d2bb6,
        0xd2a16d2876d26d6d2546d23a6d2206d2076d1ee6d1d46d1bb6d1a26d1896d170,
        0x6d1576d13e6d1256d10c6d0f36d0db6d0c26d0a96d0916d0796d0606d0486d03,
        0x06d0186d0006cfe86cfd06cfb86cfa06cf886cf716cf596cf426cf2a6cf136ce,
        0xfb6cee46cecd6ceb66ce9f6ce886ce716ce5a6ce436ce2c6ce166cdff6cde96c,
        0xdd26cdbc6cda56cd8f6cd796cd636cd4c6cd366cd206cd0b6ccf56ccdf6ccc96,
        0xccb36cc9e6cc886cc736cc5d6cc486cc336cc1d6cc086cbf36cbde6cbc96cbb4,
        0x6cb9f6cb8b6cb766cb616cb4c6cb386cb236cb0f6cafb6cae66cad26cabe6caa,
        0xa6ca956ca816ca6d6ca5a6ca466ca326ca1e6ca0a6c9f76c9e36c9d06c9bc6c9,
        0xa96c9966c9826c96f6c95c6c9496c9366c9236c9106c8fd6c8ea6c8d86c8c56c,
        0x8b26c8a06c88d6c87b6c8686c8566c8446c8316c81f6c80d6c7fb6c7e96c7d76,
        0xc7c56c7b36c7a26c7906c77e6c76d6c75b6c7496c7386c7276c7156c7046c6f3,
        0x6c6e26c6d16c6bf6c6ae6c69d6c68d6c67c6c66b6c65a6c64a6c6396c6286c61,
        0x86c6076c5f76c5e76c5d66c5c66c5b66c5a66c5966c5866c5766c5666c5566c5,
        0x466c5366c5276c5176c5086c4f86c4e86c4d96c4ca6c4ba6c4ab6c49c6c48d6c,
        0x47e6c46f6c4606c4516c4426c4336c4246c4156c4076c3f86c3e96c3db6c3cc6,
        0xc3be6c3b06c3a16c3936c3856c3776c3696c35b6c34d6c33f6c3316c3236c315,
        0x6c3076c2fa6c2ec6c2df6c2d16c2c46c2b66c2a96c29b6c28e6c2816c2746c26,
        0x76c25a6c24d6c2406c2336c2266c2196c20c6c2006c1f36c1e66c1da6c1cd6c1,
        0xc16c1b56c1a86c19c6c1906c1846c1776c16b6c15f6c1536c1476c13c6c1306c,
        0x1246c1186c10d6c1016c0f56c0ea6c0de6c0d36c0c86c0bc6c0b16c0a66c09b6,
        0xc0906c0856c07a6c06f6c0646c0596c04e6c0436c0396c02e6c0246c0196c00f,
        0x6c0046bffa6bfef6bfe56bfdb6bfd16bfc76bfbd6bfb26bfa96bf9f6bf956bf8,
        0xb6bf816bf776bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2c6bf226bf196bf,
        0x106bf076befe6bef56beec6bee36beda6bed16bec96bec06beb76beaf6bea66b,
        0xe9e6be956be8d6be856be7c6be746be6c6be646be5c6be546be4c6be446be3c6,
        0xbe346be2c6be256be1d6be156be0e6be066bdff6bdf76bdf06bde96bde26bdda,
        0x6bdd36bdcc6bdc56bdbe6bdb76bdb06bda96bda36bd9c6bd956bd8f6bd886bd8,
        0x26bd7b6bd756bd6e6bd686bd626bd5c6bd556bd4f6bd496bd436bd3d6bd386bd,
        0x326bd2c6bd266bd216bd1b6bd156bd106bd0a6bd056bd006bcfa6bcf56bcf06b,
        0xceb6bce66bce16bcdc6bcd76bcd26bccd6bcc86bcc46bcbf6bcba6bcb66bcb16,
        0xbcad6bca96bca46bca06bc9c6bc986bc946bc8f6bc8b6bc886bc846bc806bc7c,
        0x6bc786bc756bc716bc6d6bc6a6bc666bc636bc606bc5c6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc416bc3f6bc3c6bc396bc376bc346bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fe777f6777e6777cd777ad77785777567771f776e07769b7764e775fa775a,
        0x077540774d97746d773fa773837730677284771fe77174770e57705276fbc76f,
        0x2276e8676de676d4376c9e76bf776b4d76aa2769f57694676896767e57673276,
        0x67f765cb7651676460763aa762f47623d76187760d07601975f6275eac75df57,
        0x5d3f75c8a75bd575b2075a6b759b87590475852757a0756ef7563f7558f754e0,
        0x7543275385752d87522d75182750d87502f74f8774ee074e3a74d9574cf174c4,
        0xd74bab74b0974a69749c97492b7488d747f074754746ba7462074587744ef744,
        0x58743c17432c742987420474172740e07405073fc073f3173ea373e1673d8a73,
        0xcfe73c7473bea73b6173ad973a52739cc73946738c27383e737bb73739736b77,
        0x3636735b673537734b97343b733be73342732c77324c731d273159730e073068,
        0x72ff172f7b72f0572e9072e1b72da872d3572cc272c5072bdf72b6f72aff72a8,
        0xf72a21729b372945728d97286c72801727967272b726c172658725ef72587725,
        0x1f724b872451723eb7238672321722bd72259721f57219272130720ce7206d72,
        0x00c71fab71f4c71eec71e8d71e2f71dd171d7371d1671cb971c5d71c0271ba67,
        0x1b4b71af171a9771a3e719e47198c71934718dc718847182d717d7717807172b,
        0x716d5716807162c715d77158471530714dd7148a71438713e67139471343712f,
        0x2712a27125271202711b27116371115710c6710787102a70fdd70f9070f4370e,
        0xf770eab70e5f70e1370dc870d7d70d3370ce970c9f70c5570c0c70bc370b7a70,
        0xb3270aea70aa270a5b70a13709cc709867093f708f9708b47086e70829707e47,
        0x079f7075b70717706d37068f7064c70609705c67058370541704ff704bd7047c,
        0x7043a703f9703b97037870338702f8702b87027870239701fa701bb7017c7013,
        0xe70100700c27008470046700096ffcc6ff8f6ff536ff166feda6fe9e6fe626fe,
        0x276fdeb6fdb06fd756fd3b6fd006fcc66fc8c6fc526fc186fbdf6fba66fb6d6f,
        0xb346fafb6fac36fa8a6fa526fa1a6f9e36f9ab6f9746f93d6f9066f8cf6f8996,
        0xf8626f82c6f7f66f7c06f78a6f7556f7206f6eb6f6b66f6816f64c6f6186f5e4,
        0x6f5b06f57c6f5486f5146f4e16f4ae6f47b6f4486f4156f3e36f3b06f37e6f34,
        0xc6f31a6f2e86f2b76f2856f2546f2236f1f26f1c16f1906f1606f1306f0ff6f0,
        0xcf6f09f6f0706f0406f0116efe16efb26ef836ef546ef266eef76eec96ee9a6e,
        0xe6c6ee3e6ee116ede36edb56ed886ed5b6ed2d6ed006ecd46eca76ec7a6ec4e6,
        0xec216ebf56ebc96eb9d6eb716eb466eb1a6eaef6eac46ea986ea6d6ea436ea18,
        0x6e9ed6e9c36e9986e96e6e9446e91a6e8f06e8c66e89d6e8736e84a6e8206e7f,
        0x76e7ce6e7a56e77d6e7546e72b6e7036e6db6e6b36e68a6e6626e63b6e6136e5,
        0xeb6e5c46e59c6e5756e54e6e5276e5006e4d96e4b26e48c6e4656e43f6e4196e,
        0x3f36e3cc6e3a76e3816e35b6e3356e3106e2ea6e2c56e2a06e27b6e2566e2316,
        0xe20c6e1e86e1c36e19e6e17a6e1566e1326e10e6e0ea6e0c66e0a26e07e6e05b,
        0x6e0376e0146dff16dfce6dfab6df886df656df426df1f6defd6deda6deb86de9,
        0x56de736de516de2f6de0d6ddeb6ddca6dda86dd866dd656dd446dd226dd016dc,
        0xe06dcbf6dc9e6dc7d6dc5d6dc3c6dc1c6dbfb6dbdb6dbba6db9a6db7a6db5a6d,
        0xb3a6db1a6dafb6dadb6dabb6da9c6da7c6da5d6da3e6da1f6da006d9e16d9c26,
        0xd9a36d9846d9666d9476d9296d90a6d8ec6d8ce6d8b06d8926d8746d8566d838,
        0x6d81a6d7fc6d7df6d7c16d7a46d7876d7696d74c6d72f6d7126d6f56d6d86d6b,
        0xb6d69f6d6826d6666d6496d62d6d6106d5f46d5d86d5bc6d5a06d5846d5686d5,
        0x4c6d5316d5156d4f96d4de6d4c36d4a76d48c6d4716d4566d43b6d4206d4056d,
        0x3ea6d3cf6d3b56d39a6d3806d3656d34b6d3306d3166d2fc6d2e26d2c86d2ae6,
        0xd2946d27a6d2616d2476d22d6d2146d1fa6d1e16d1c86d1ae6d1956d17c6d163,
        0x6d14a6d1316d1186d1006d0e76d0ce6d0b66d09d6d0856d06c6d0546d03c6d02,
        0x46d00c6cff46cfdc6cfc46cfac6cf946cf7d6cf656cf4d6cf366cf1e6cf076ce,
        0xf06ced96cec16ceaa6ce936ce7c6ce656ce4f6ce386ce216ce0a6cdf46cddd6c,
        0xdc76cdb06cd9a6cd846cd6e6cd586cd416cd2b6cd156cd006ccea6ccd46ccbe6,
        0xcca96cc936cc7e6cc686cc536cc3d6cc286cc136cbfe6cbe96cbd46cbbf6cbaa,
        0x6cb956cb806cb6b6cb576cb426cb2e6cb196cb056caf06cadc6cac86cab46caa,
        0x06ca8b6ca776ca646ca506ca3c6ca286ca146ca016c9ed6c9da6c9c66c9b36c9,
        0x9f6c98c6c9796c9666c9526c93f6c92c6c9196c9076c8f46c8e16c8ce6c8bc6c,
        0x8a96c8966c8846c8716c85f6c84d6c83b6c8286c8166c8046c7f26c7e06c7ce6,
        0xc7bc6c7aa6c7996c7876c7756c7646c7526c7416c72f6c71e6c70d6c6fb6c6ea,
        0x6c6d96c6c86c6b76c6a66c6956c6846c6736c6636c6526c6416c6316c6206c61,
        0x06c5ff6c5ef6c5df6c5ce6c5be6c5ae6c59e6c58e6c57e6c56e6c55e6c54e6c5,
        0x3e6c52f6c51f6c50f6c5006c4f06c4e16c4d16c4c26c4b36c4a36c4946c4856c,
        0x4766c4676c4586c4496c43a6c42b6c41d6c40e6c3ff6c3f16c3e26c3d46c3c56,
        0xc3b76c3a96c39a6c38c6c37e6c3706c3626c3546c3466c3386c32a6c31c6c30e,
        0x6c3016c2f36c2e56c2d86c2ca6c2bd6c2af6c2a26c2956c2886c27a6c26d6c26,
        0x06c2536c2466c2396c22c6c21f6c2136c2066c1f96c1ed6c1e06c1d46c1c76c1,
        0xbb6c1ae6c1a26c1966c18a6c17d6c1716c1656c1596c14d6c1426c1366c12a6c,
        0x11e6c1126c1076c0fb6c0f06c0e46c0d96c0cd6c0c26c0b76c0ac6c0a06c0956,
        0xc08a6c07f6c0746c0696c05e6c0546c0496c03e6c0336c0296c01e6c0146c009,
        0x6bfff6bff56bfea6bfe06bfd66bfcc6bfc26bfb76bfad6bfa46bf9a6bf906bf8,
        0x66bf7c6bf736bf696bf5f6bf566bf4c6bf436bf3a6bf306bf276bf1e6bf156bf,
        0x0b6bf026bef96bef06bee76bedf6bed66becd6bec46bebc6beb36beaa6bea26b,
        0xe996be916be896be806be786be706be686be606be586be506be486be406be386,
        0xbe306be286be216be196be126be0a6be036bdfb6bdf46bdec6bde56bdde6bdd7,
        0x6bdd06bdc96bdc26bdbb6bdb46bdad6bda66bd9f6bd996bd926bd8b6bd856bd7,
        0xe6bd786bd726bd6b6bd656bd5f6bd596bd526bd4c6bd466bd406bd3b6bd356bd,
        0x2f6bd296bd236bd1e6bd186bd136bd0d6bd086bd026bcfd6bcf86bcf36bced6b,
        0xce86bce36bcde6bcd96bcd46bcd06bccb6bcc66bcc16bcbd6bcb86bcb46bcaf6,
        0xbcab6bca66bca26bc9e6bc9a6bc966bc916bc8d6bc896bc866bc826bc7e6bc7a,
        0x6bc766bc736bc6f6bc6c6bc686bc656bc616bc5e6bc5b6bc586bc556bc516bc4,
        0xe6bc4b6bc496bc466bc436bc406bc3d6bc3b6bc386bc366bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 190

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
        checkHeight grid (reachTick 143 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 190 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 190 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 190 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 190 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 190 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 190 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P190
