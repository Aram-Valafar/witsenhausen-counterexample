import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffb77feb77fd277fae77f8077f4977f0877ebe77e6b77e0f77daa77d3,
        0xd77cc977c4d77bca77b4077ab077a1a7797f778dd778387778e776df7762c775,
        0x76774bd774017734277280771bc770f77703076f6776e9e76dd276d0676c3a76,
        0xb6d76aa0769d27690476836767697669b765ce7650176435763697629f761d47,
        0x610a7604275f7a75eb375ded75d2875c6475ba175adf75a1e7595e758a0757e2,
        0x757267566b755b1754f8754407538a752d5752217516e750bd7500c74f5d74ea,
        0xf74e0374d5774cad74c0474b5c74ab574a0f7496b748c77482574784746e4746,
        0x45745a87450b7446f743d57433b742a37420c74176740e07404c73fb973f2773,
        0xe9673e0573d7673ce873c5a73bce73b4373ab873a2f739a67391e73897738117,
        0x378c73708736847360273580734ff7347f734007338173303732867320a7318f,
        0x731147309b7302172fa972f3172eba72e4472dcf72d5a72ce672c7272c0072b8,
        0xd72b1c72aab72a3b729cc7295d728ef7288172814727a87273c726d172667725,
        0xfd725937252a724c27245b723f47238d72327722c27225d721f9721957213272,
        0x0cf7206d7200b71faa71f4971ee971e8971e2a71dcb71d6d71d0f71cb271c557,
        0x1bf971b9d71b4171ae671a8c71a32719d87197f71926718ce718767181e717c7,
        0x717707171a716c47166f7161a715c5715717151d714c97147671423713d17137,
        0xf7132d712dc7128b7123b711eb7119b7114b710fc710ad7105f7101170fc370f,
        0x7670f2970edc70e9070e4470df870dad70d6270d1770ccc70c8270c3970bef70,
        0xba670b5d70b1470acc70a8470a3c709f5709ae7096770921708da708947084f7,
        0x0809707c47077f7073b706f6706b27066f7062b705e8705a57056270520704de,
        0x7049c7045a70419703d7703977035670315702d5702957025670216701d77019,
        0x8701597011b700dc7009e70061700236ffe66ffa86ff6c6ff2f6fef26feb66fe,
        0x7a6fe3e6fe036fdc76fd8c6fd516fd166fcdc6fca26fc676fc2e6fbf46fbba6f,
        0xb816fb486fb0f6fad66fa9e6fa666fa2d6f9f56f9be6f9866f94f6f9186f8e16,
        0xf8aa6f8736f83d6f8076f7d16f79b6f7656f7306f6fa6f6c56f6906f65c6f627,
        0x6f5f26f5be6f58a6f5566f5226f4ef6f4bc6f4886f4556f4226f3f06f3bd6f38,
        0xb6f3586f3266f2f46f2c36f2916f2606f22e6f1fd6f1cc6f19c6f16b6f13a6f1,
        0x0a6f0da6f0aa6f07a6f04a6f01b6efeb6efbc6ef8d6ef5e6ef2f6ef006eed26e,
        0xea36ee756ee476ee196edeb6edbe6ed906ed636ed356ed086ecdb6ecae6ec826,
        0xec556ec296ebfc6ebd06eba46eb786eb4d6eb216eaf56eaca6ea9f6ea746ea49,
        0x6ea1e6e9f36e9c86e99e6e9746e9496e91f6e8f56e8cb6e8a26e8786e84f6e82,
        0x56e7fc6e7d36e7aa6e7816e7586e7306e7076e6df6e6b76e68e6e6666e63e6e6,
        0x176e5ef6e5c76e5a06e5796e5516e52a6e5036e4dc6e4b56e48f6e4686e4426e,
        0x41b6e3f56e3cf6e3a96e3836e35d6e3386e3126e2ed6e2c76e2a26e27d6e2586,
        0xe2336e20e6e1e96e1c56e1a06e17c6e1576e1336e10f6e0eb6e0c76e0a36e07f,
        0x6e05c6e0386e0156dff26dfce6dfab6df886df656df426df206defd6dedb6deb,
        0x86de966de746de516de2f6de0d6ddeb6ddca6dda86dd866dd656dd436dd226dd,
        0x016dce06dcbf6dc9e6dc7d6dc5c6dc3c6dc1b6dbfa6dbda6dbba6db996db796d,
        0xb596db396db196dafa6dada6daba6da9b6da7b6da5c6da3d6da1e6d9fe6d9df6,
        0xd9c06d9a26d9836d9646d9466d9276d9096d8ea6d8cc6d8ae6d8906d8726d854,
        0x6d8366d8186d7fb6d7dd6d7bf6d7a26d7856d7676d74a6d72d6d7106d6f36d6d,
        0x66d6b96d69d6d6806d6636d6476d62a6d60e6d5f26d5d66d5b96d59d6d5816d5,
        0x666d54a6d52e6d5126d4f76d4db6d4c06d4a56d4896d46e6d4536d4386d41d6d,
        0x4026d3e76d3cc6d3b26d3976d37c6d3626d3486d32d6d3136d2f96d2df6d2c56,
        0xd2ab6d2916d2776d25d6d2446d22a6d2106d1f76d1de6d1c46d1ab6d1926d179,
        0x6d1606d1476d12e6d1156d0fc6d0e36d0cb6d0b26d09a6d0816d0696d0506d03,
        0x86d0206d0086cff06cfd86cfc06cfa86cf906cf796cf616cf4a6cf326cf1b6cf,
        0x036ceec6ced56cebe6cea66ce8f6ce786ce616ce4b6ce346ce1d6ce066cdf06c,
        0xdd96cdc36cdac6cd966cd806cd6a6cd536cd3d6cd276cd116ccfb6cce66ccd06,
        0xccba6cca56cc8f6cc796cc646cc4f6cc396cc246cc0f6cbfa6cbe46cbcf6cbba,
        0x6cba66cb916cb7c6cb676cb526cb3e6cb296cb156cb006caec6cad86cac36caa,
        0xf6ca9b6ca876ca736ca5f6ca4b6ca376ca246ca106c9fc6c9e96c9d56c9c26c9,
        0xae6c99b6c9886c9746c9616c94e6c93b6c9286c9156c9026c8ef6c8dc6c8ca6c,
        0x8b76c8a46c8926c87f6c86d6c85b6c8486c8366c8246c8126c8006c7ee6c7dc6,
        0xc7ca6c7b86c7a66c7946c7826c7716c75f6c74e6c73c6c72b6c7196c7086c6f7,
        0x6c6e66c6d56c6c36c6b26c6a16c6916c6806c66f6c65e6c64d6c63d6c62c6c61,
        0xc6c60b6c5fb6c5ea6c5da6c5ca6c5ba6c5a96c5996c5896c5796c5696c5596c5,
        0x4a6c53a6c52a6c51a6c50b6c4fb6c4ec6c4dc6c4cd6c4be6c4ae6c49f6c4906c,
        0x4816c4726c4636c4546c4456c4366c4276c4186c40a6c3fb6c3ec6c3de6c3cf6,
        0xc3c16c3b26c3a46c3966c3886c3796c36b6c35d6c34f6c3416c3336c3256c318,
        0x6c30a6c2fc6c2ef6c2e16c2d36c2c66c2b86c2ab6c29e6c2906c2836c2766c26,
        0x96c25c6c24f6c2426c2356c2286c21b6c20e6c2026c1f56c1e96c1dc6c1cf6c1,
        0xc36c1b76c1aa6c19e6c1926c1856c1796c16d6c1616c1556c1496c13d6c1326c,
        0x1266c11a6c10e6c1036c0f76c0ec6c0e06c0d56c0c96c0be6c0b36c0a86c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c0506c0456c03a6c0306c0256c01a6c010,
        0x6c0056bffb6bff16bfe66bfdc6bfd26bfc86bfbe6bfb46bfaa6bfa06bf966bf8,
        0xc6bf826bf796bf6f6bf656bf5c6bf526bf496bf3f6bf366bf2d6bf236bf1a6bf,
        0x116bf086beff6bef66beed6bee46bedb6bed26beca6bec16beb86beb06bea76b,
        0xe9f6be966be8e6be856be7d6be756be6d6be656be5c6be546be4c6be446be3d6,
        0xbe356be2d6be256be1e6be166be0e6be076bdff6bdf86bdf16bde96bde26bddb,
        0x6bdd46bdcd6bdc66bdbf6bdb86bdb16bdaa6bda36bd9d6bd966bd8f6bd896bd8,
        0x26bd7c6bd756bd6f6bd696bd626bd5c6bd566bd506bd4a6bd446bd3e6bd386bd,
        0x326bd2c6bd276bd216bd1b6bd166bd106bd0b6bd056bd006bcfb6bcf56bcf06b,
        0xceb6bce66bce16bcdc6bcd76bcd26bccd6bcc96bcc46bcbf6bcbb6bcb66bcb26,
        0xbcad6bca96bca46bca06bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc786bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc346bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffd77ff377fdf77fc077f9777f6577f2877ee377e9477e3c77ddc77d7377d0,
        0x377c8b77c0b77b8577af877a65779cc7792e7788a777e27773677685775d1775,
        0x197745e773a1772e07721d771597709376fcb76f0276e3776d6c76ca076bd376,
        0xb0676a387696a7689c767cf7670176634765677649b763cf76303762397616f7,
        0x60a575fdd75f1675e4f75d8a75cc575c0275b3f75a7e759be758fe7584075783,
        0x756c87560d755547549c753e57532f7527b751c7751157506474fb474f0674e5,
        0x974dac74d0274c5874baf74b0874a62749bd7491974876747d47473474694745,
        0xf674559744bd7442274388742ef74257741c07412b740967400273f7073ede73,
        0xe4d73dbd73d2f73ca173c1473b8873afd73a73739ea73962738da73854737ce7,
        0x374a736c673643735c17353f734bf7343f733c073342732c573248731cc73151,
        0x730d77305e72fe572f6d72ef672e7f72e0972d9472d2072cac72c3972bc672b5,
        0x572ae372a7372a037299472926728b87284a727de72772727067269c72631725,
        0xc87255f724f67248e72427723c07235a722f47228f7222b721c7721637210072,
        0x09e7203c71fda71f7971f1971eb971e5971dfa71d9c71d3e71ce071c8371c277,
        0x1bcb71b6f71b1471ab971a5f71a05719ab71952718fa718a17184a717f27179b,
        0x71745716ef7169971644715ef7159b71547714f3714a07144d713fa713a87135,
        0x671305712b47126371213711c37117371124710d5710867103870fea70f9d70f,
        0x4f70f0370eb670e6a70e1e70dd270d8770d3c70cf270ca770c5d70c1470bca70,
        0xb8170b3970af070aa870a6070a19709d17098a70944708fd708b7708717082c7,
        0x07e7707a27075d70719706d4706907064d70609705c67058470541704ff704bd,
        0x7047b70439703f8703b77037670336702f5702b57027570236701f7701b77017,
        0x97013a700fc700bd7007f70042700046ffc76ff8a6ff4d6ff116fed46fe986fe,
        0x5c6fe206fde56fdaa6fd6f6fd346fcf96fcbf6fc856fc4a6fc116fbd76fb9e6f,
        0xb646fb2b6faf36faba6fa826fa496fa116f9da6f9a26f96b6f9336f8fc6f8c56,
        0xf88f6f8586f8226f7ec6f7b66f7806f74a6f7156f6e06f6ab6f6766f6416f60d,
        0x6f5d86f5a46f5706f53c6f5096f4d56f4a26f46f6f43c6f4096f3d66f3a46f37,
        0x26f33f6f30d6f2dc6f2aa6f2786f2476f2166f1e56f1b46f1836f1536f1226f0,
        0xf26f0c26f0926f0626f0326f0036efd46efa46ef756ef466ef186eee96eebb6e,
        0xe8c6ee5e6ee306ee026edd46eda76ed796ed4c6ed1f6ecf26ecc56ec986ec6b6,
        0xec3f6ec136ebe66ebba6eb8e6eb626eb376eb0b6eae06eab46ea896ea5e6ea33,
        0x6ea086e9de6e9b36e9896e95e6e9346e90a6e8e06e8b76e88d6e8636e83a6e81,
        0x16e7e86e7be6e7966e76d6e7446e71b6e6f36e6cb6e6a26e67a6e6526e62a6e6,
        0x036e5db6e5b46e58c6e5656e53e6e5176e4f06e4c96e4a26e47b6e4556e42f6e,
        0x4086e3e26e3bc6e3966e3706e34a6e3256e2ff6e2da6e2b56e28f6e26a6e2456,
        0xe2206e1fc6e1d76e1b26e18e6e1696e1456e1216e0fd6e0d96e0b56e0916e06e,
        0x6e04a6e0276e0036dfe06dfbd6df9a6df776df546df316df0e6deec6dec96dea,
        0x76de856de626de406de1e6ddfc6dddb6ddb96dd976dd766dd546dd336dd126dc,
        0xf06dccf6dcae6dc8d6dc6d6dc4c6dc2b6dc0b6dbea6dbca6dbaa6db896db696d,
        0xb496db296db0a6daea6daca6daab6da8b6da6c6da4c6da2d6da0e6d9ef6d9d06,
        0xd9b16d9926d9746d9556d9366d9186d8f96d8db6d8bd6d89f6d8816d8636d845,
        0x6d8276d8096d7ec6d7ce6d7b16d7936d7766d7596d73c6d71e6d7016d6e46d6c,
        0x86d6ab6d68e6d6726d6556d6396d61c6d6006d5e46d5c86d5ab6d58f6d5746d5,
        0x586d53c6d5206d5056d4e96d4ce6d4b26d4976d47c6d4606d4456d42a6d40f6d,
        0x3f56d3da6d3bf6d3a46d38a6d36f6d3556d33a6d3206d3066d2ec6d2d26d2b86,
        0xd29e6d2846d26a6d2506d2376d21d6d2046d1ea6d1d16d1b86d19e6d1856d16c,
        0x6d1536d13a6d1216d1086d0f06d0d76d0be6d0a66d08d6d0756d05d6d0446d02,
        0xc6d0146cffc6cfe46cfcc6cfb46cf9c6cf856cf6d6cf556cf3e6cf266cf0f6ce,
        0xf86cee06cec96ceb26ce9b6ce846ce6d6ce566ce3f6ce286ce126cdfb6cde56c,
        0xdce6cdb86cda16cd8b6cd756cd5f6cd486cd326cd1c6cd066ccf16ccdb6ccc56,
        0xccaf6cc9a6cc846cc6f6cc596cc446cc2f6cc196cc046cbef6cbda6cbc56cbb0,
        0x6cb9b6cb866cb726cb5d6cb486cb346cb1f6cb0b6caf66cae26cace6cab96caa,
        0x56ca916ca7d6ca696ca556ca416ca2e6ca1a6ca066c9f26c9df6c9cb6c9b86c9,
        0xa56c9916c97e6c96b6c9586c9446c9316c91e6c90c6c8f96c8e66c8d36c8c06c,
        0x8ae6c89b6c8896c8766c8646c8516c83f6c82d6c81b6c8096c7f76c7e56c7d36,
        0xc7c16c7af6c79d6c78b6c77a6c7686c7566c7456c7346c7226c7116c7006c6ee,
        0x6c6dd6c6cc6c6bb6c6aa6c6996c6886c6776c6666c6566c6456c6346c6246c61,
        0x36c6036c5f36c5e26c5d26c5c26c5b16c5a16c5916c5816c5716c5616c5516c5,
        0x426c5326c5226c5136c5036c4f36c4e46c4d56c4c56c4b66c4a76c4976c4886c,
        0x4796c46a6c45b6c44c6c43d6c42e6c4206c4116c4026c3f46c3e56c3d76c3c86,
        0xc3ba6c3ab6c39d6c38f6c3816c3726c3646c3566c3486c33a6c32c6c31f6c311,
        0x6c3036c2f56c2e86c2da6c2cd6c2bf6c2b26c2a46c2976c28a6c27d6c26f6c26,
        0x26c2556c2486c23b6c22e6c2226c2156c2086c1fb6c1ef6c1e26c1d66c1c96c1,
        0xbd6c1b06c1a46c1986c18c6c17f6c1736c1676c15b6c14f6c1436c1376c12c6c,
        0x1206c1146c1096c0fd6c0f16c0e66c0da6c0cf6c0c46c0b86c0ad6c0a26c0976,
        0xc08c6c0816c0766c06b6c0606c0556c04a6c0406c0356c02a6c0206c0156c00b,
        0x6c0006bff66bfec6bfe16bfd76bfcd6bfc36bfb96bfaf6bfa56bf9b6bf916bf8,
        0x76bf7d6bf746bf6a6bf616bf576bf4d6bf446bf3b6bf316bf286bf1f6bf166bf,
        0x0c6bf036befa6bef16bee86bee06bed76bece6bec56bebc6beb46beab6bea36b,
        0xe9a6be926be8a6be816be796be716be696be606be586be506be486be416be396,
        0xbe316be296be216be1a6be126be0b6be036bdfc6bdf46bded6bde66bddf6bdd7,
        0x6bdd06bdc96bdc26bdbb6bdb46bdad6bda76bda06bd996bd936bd8c6bd856bd7,
        0xf6bd786bd726bd6c6bd656bd5f6bd596bd536bd4d6bd476bd416bd3b6bd356bd,
        0x2f6bd296bd246bd1e6bd196bd136bd0e6bd086bd036bcfd6bcf86bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc66bcc26bcbd6bcb86bcb46bcaf6,
        0xbcab6bca76bca26bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7a,
        0x6bc776bc736bc6f6bc6c6bc686bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3d6bc3b6bc386bc366bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 192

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
        checkHeight grid (reachTick 143 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 192 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 192 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 192 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 192 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 192 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 192 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P192
