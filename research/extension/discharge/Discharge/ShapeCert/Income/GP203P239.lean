import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfd83bf383be383bcd83bb183b8e83b6683b3783b0383ac983a8a83a4,
        0x6839fc839ae8395a83902838a683846837e1837798370d8369e8362c835b7835,
        0x3f834c483447833c883346832c38323e831b88312f830a68301c82f9082f0482,
        0xe7682de882d5a82ccb82c3b82bab82b1b82a8b829fb8296b828da8284a827ba8,
        0x272a8269b8260c8257d824ef82461823d382346822ba8222e821a3821188208e,
        0x8200581f7c81ef481e6d81de681d6081cdb81c5681bd381b5081acd81a4c819c,
        0xb8194b818cc8184d817d081753816d78165b815e181567814ee81476813fe813,
        0x87813118129c81227811b481141810ce8105d80fec80f7c80f0c80e9e80e3080,
        0xdc280d5680cea80c7f80c1480baa80b4180ad980a7180a0a809a38093d808d88,
        0x08738080f807ac80749806e78068580624805c48056480505804a680448803eb,
        0x8038e80332802d68027b80220801c68016c80113800ba800628000b7ffb47ff5,
        0xd7ff077feb27fe5c7fe087fdb47fd607fd0d7fcba7fc687fc167fbc57fb747fb,
        0x247fad47fa847fa357f9e77f9987f94a7f8fd7f8b07f8647f8177f7cc7f7807f,
        0x7357f6eb7f6a07f6577f60d7f5c47f57c7f5337f4eb7f4a47f45d7f4167f3cf7,
        0xf3897f3447f2fe7f2b97f2747f2307f1ec7f1a87f1657f1227f0df7f09d7f05b,
        0x7f0197efd77ef967ef557ef157eed57ee957ee557ee167edd77ed987ed5a7ed1,
        0xc7ecde7eca07ec637ec267ebe97ebad7eb707eb357eaf97eabe7ea827ea487ea,
        0x0d7e9d37e9997e95f7e9257e8ec7e8b37e87a7e8417e8097e7d17e7997e7627e,
        0x72a7e6f37e6bc7e6857e64f7e6197e5e37e5ad7e5777e5427e50d7e4d87e4a47,
        0xe46f7e43b7e4077e3d37e39f7e36c7e3397e3067e2d37e2a17e26e7e23c7e20a,
        0x7e1d87e1a77e1757e1447e1137e0e27e0b27e0817e0517e0217dff17dfc27df9,
        0x27df637df347df057ded67dea77de797de4b7de1d7ddef7ddc17dd947dd667dd,
        0x397dd0c7dcdf7dcb27dc867dc597dc2d7dc017dbd57dbaa7db7e7db537db277d,
        0xafc7dad17daa67da7c7da517da277d9fd7d9d37d9a97d97f7d9567d92c7d9037,
        0xd8da7d8b17d8887d85f7d8367d80e7d7e67d7be7d7967d76e7d7467d71e7d6f7,
        0x7d6cf7d6a87d6817d65a7d6337d60d7d5e67d5c07d5997d5737d54d7d5277d50,
        0x27d4dc7d4b67d4917d46c7d4477d4227d3fd7d3d87d3b37d38f7d36a7d3467d3,
        0x227d2fe7d2da7d2b67d2927d26f7d24b7d2287d2047d1e17d1be7d19b7d1797d,
        0x1567d1337d1117d0ee7d0cc7d0aa7d0887d0667d0447d0237d0017cfdf7cfbe7,
        0xcf9d7cf7b7cf5a7cf397cf197cef87ced77ceb77ce967ce767ce557ce357ce15,
        0x7cdf57cdd57cdb57cd967cd767cd577cd377cd187ccf97ccda7ccbb7cc9c7cc7,
        0xd7cc5e7cc407cc217cc037cbe47cbc67cba87cb8a7cb6c7cb4e7cb307cb127ca,
        0xf57cad77caba7ca9c7ca7f7ca627ca457ca287ca0b7c9ee7c9d17c9b47c9987c,
        0x97b7c95f7c9427c9267c90a7c8ee7c8d27c8b67c89a7c87e7c8637c8477c82b7,
        0xc8107c7f57c7d97c7be7c7a37c7887c76d7c7527c7377c71c7c7027c6e77c6cd,
        0x7c6b27c6987c67e7c6637c6497c62f7c6157c5fb7c5e17c5c87c5ae7c5947c57,
        0xb7c5617c5487c52f7c5157c4fc7c4e37c4ca7c4b17c4987c47f7c4677c44e7c4,
        0x357c41d7c4047c3ec7c3d47c3bb7c3a37c38b7c3737c35b7c3437c32b7c3137c,
        0x2fc7c2e47c2cc7c2b57c29d7c2867c26f7c2577c2407c2297c2127c1fb7c1e47,
        0xc1cd7c1b67c1a07c1897c1727c15c7c1457c12f7c1187c1027c0ec7c0d67c0c0,
        0x7c0aa7c0947c07e7c0687c0527c03c7c0267c0117bffb7bfe67bfd07bfbb7bfa,
        0x67bf907bf7b7bf667bf517bf3c7bf277bf127befd7bee87bed47bebf7beaa7be,
        0x967be817be6d7be587be447be307be1c7be077bdf37bddf7bdcb7bdb77bda37b,
        0xd907bd7c7bd687bd547bd417bd2d7bd1a7bd067bcf37bcdf7bccc7bcb97bca67,
        0xbc937bc807bc6d7bc5a7bc477bc347bc217bc0e7bbfc7bbe97bbd67bbc47bbb1,
        0x7bb9f7bb8d7bb7a7bb687bb567bb437bb317bb1f7bb0d7bafb7bae97bad87bac,
        0x67bab47baa27ba917ba7f7ba6d7ba5c7ba4a7ba397ba287ba167ba057b9f47b9,
        0xe37b9d17b9c07b9af7b99e7b98d7b97d7b96c7b95b7b94a7b93a7b9297b9187b,
        0x9087b8f77b8e77b8d67b8c67b8b67b8a57b8957b8857b8757b8657b8557b8457,
        0xb8357b8257b8157b8057b7f67b7e67b7d67b7c77b7b77b7a87b7987b7897b779,
        0x7b76a7b75b7b74c7b73c7b72d7b71e7b70f7b7007b6f17b6e27b6d37b6c47b6b,
        0x67b6a77b6987b68a7b67b7b66c7b65e7b64f7b6417b6327b6247b6167b6087b5,
        0xf97b5eb7b5dd7b5cf7b5c17b5b37b5a57b5977b5897b57b7b56d7b5607b5527b,
        0x5447b5377b5297b51c7b50e7b5017b4f37b4e67b4d97b4cb7b4be7b4b17b4a47,
        0xb4977b48a7b47d7b4707b4637b4567b4497b43c7b42f7b4237b4167b4097b3fd,
        0x7b3f07b3e37b3d77b3ca7b3be7b3b27b3a57b3997b38d7b3817b3747b3687b35,
        0xc7b3507b3447b3387b32c7b3207b3157b3097b2fd7b2f17b2e67b2da7b2ce7b2,
        0xc37b2b77b2ac7b2a07b2957b28a7b27e7b2737b2687b25d7b2517b2467b23b7b,
        0x2307b2257b21a7b20f7b2047b1fa7b1ef7b1e47b1d97b1cf7b1c47b1b97b1af7,
        0xb1a47b19a7b18f7b1857b17a7b1707b1667b15c7b1517b1477b13d7b1337b129,
        0x7b11f7b1157b10b7b1017b0f77b0ed7b0e37b0da7b0d07b0c67b0bd7b0b37b0a,
        0x97b0a07b0967b08d7b0847b07a7b0717b0687b05e7b0557b04c7b0437b03a7b0,
        0x317b0287b01f7b0167b00d7b0047affb7aff27afe97afe17afd87afcf7afc77a,
        0xfbe7afb57afad7afa57af9c7af947af8b7af837af7b7af737af6a7af627af5a7,
        0xaf527af4a7af427af3a7af327af2a7af227af1a7af137af0b7af037aefb7aef4,
        0x7aeec7aee57aedd7aed67aece7aec77aebf7aeb87aeb17aea97aea27ae9b7ae9,
        0x47ae8d7ae867ae7f7ae787ae717ae6a7ae637ae5c7ae557ae4e7ae487ae417ae,
        0x3a7ae347ae2d7ae277ae207ae1a7ae137ae0d7ae067ae007adfa7adf37aded7a,
        0xde77ade17addb7add57adcf7adc97adc37adbd7adb77adb17adab7ada67ada07,
        0xad9a7ad957ad8f7ad897ad847ad7e7ad797ad737ad6e7ad697ad637ad5e7ad59,
        0x7ad547ad4f7ad497ad447ad3f7ad3a7ad357ad307ad2c7ad277ad227ad1d7ad1,
        0x87ad147ad0f7ad0a7ad067ad017acfd7acf87acf47acef7aceb7ace77ace37ac,
        0xde7acda7acd67acd27acce7acca7acc67acc27acbe7acba7acb67acb27acae7a,
        0xcab7aca77aca37aca07ac9c7ac997ac957ac927ac8e7ac8b7ac887ac847ac817,
        0xac7e7ac7b7ac777ac747ac717ac6e7ac6b7ac687ac657ac627ac607ac5d7ac5a,
        0x7ac577ac557ac527ac507ac4d7ac4a7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bfe83bf883beb83bd883bbf83b9f83b7a83b4e83b1d83ae683aaa83a6883a2,
        0x1839d5839848392e838d48387683813837ad83743836d683665835f18357a835,
        0x018348583407833878330483280831fb83173830eb8306182fd582f4982ebd82,
        0xe2f82da182d1282c8282bf382b6382ad382a43829b2829228289282802827728,
        0x26e282653825c482536824a78241a8238d8230082274821e88215d820d382049,
        0x81fc081f3881eb081e2981da381d1d81c9881c1481b9181b0e81a8c81a0b8198,
        0xb8190b8188c8180e8179181715816998161e815a48152a814b28143a813c2813,
        0x4c812d681262811ed8117a81107810958102480fb480f4480ed580e6680df980,
        0xd8c80d2080cb480c4980bdf80b7680b0d80aa580a3d809d6809708090a808a58,
        0x0841807dd8077a80718806b680655805f48059480534804d68047780419803bc,
        0x8036080304802a88024d801f3801998013f800e78008e800367ffdf7ff887ff3,
        0x27fedc7fe877fe327fdde7fd8a7fd367fce47fc917fc3f7fbee7fb9c7fb4c7fa,
        0xfc7faac7fa5d7fa0e7f9bf7f9717f9247f8d67f88a7f83d7f7f17f7a67f75b7f,
        0x7107f6c57f67c7f6327f5e97f5a07f5577f50f7f4c87f4807f4397f3f37f3ac7,
        0xf3667f3217f2dc7f2977f2527f20e7f1ca7f1867f1437f1007f0be7f07c7f03a,
        0x7eff87efb77ef767ef357eef57eeb57ee757ee357edf67edb77ed797ed3b7ecf,
        0xd7ecbf7ec817ec447ec077ebcb7eb8e7eb527eb177eadb7eaa07ea657ea2a7e9,
        0xf07e9b67e97c7e9427e9087e8cf7e8967e85e7e8257e7ed7e7b57e77d7e7467e,
        0x70f7e6d77e6a17e66a7e6347e5fe7e5c87e5927e55d7e5287e4f37e4be7e4897,
        0xe4557e4217e3ed7e3b97e3867e3527e31f7e2ed7e2ba7e2877e2557e2237e1f1,
        0x7e1c07e18e7e15d7e12c7e0fb7e0ca7e09a7e0697e0397e0097dfd97dfaa7df7,
        0xb7df4b7df1c7deed7debf7de907de627de347de067ddd87ddaa7dd7d7dd507dd,
        0x227dcf67dcc97dc9c7dc707dc437dc177dbeb7dbbf7db947db687db3d7db127d,
        0xae77dabc7da917da677da3c7da127d9e87d9be7d9947d96a7d9417d9177d8ee7,
        0xd8c57d89c7d8737d84b7d8227d7fa7d7d27d7aa7d7827d75a7d7327d70b7d6e3,
        0x7d6bc7d6957d66e7d6477d6207d5f97d5d37d5ad7d5867d5607d53a7d5147d4e,
        0xf7d4c97d4a47d47e7d4597d4347d40f7d3ea7d3c67d3a17d37c7d3587d3347d3,
        0x107d2ec7d2c87d2a47d2807d25d7d2397d2167d1f37d1d07d1ad7d18a7d1677d,
        0x1457d1227d1007d0dd7d0bb7d0997d0777d0557d0337d0127cff07cfcf7cfad7,
        0xcf8c7cf6b7cf4a7cf297cf087cee77cec77cea67ce867ce657ce457ce257ce05,
        0x7cde57cdc57cda67cd867cd667cd477cd287cd087cce97ccca7ccab7cc8c7cc6,
        0xe7cc4f7cc307cc127cbf37cbd57cbb77cb997cb7b7cb5d7cb3f7cb217cb037ca,
        0xe67cac87caab7ca8e7ca707ca537ca367ca197c9fc7c9df7c9c37c9a67c9897c,
        0x96d7c9517c9347c9187c8fc7c8e07c8c47c8a87c88c7c8707c8557c8397c81e7,
        0xc8027c7e77c7cc7c7b07c7957c77a7c75f7c7457c72a7c70f7c6f47c6da7c6bf,
        0x7c6a57c68b7c6707c6567c63c7c6227c6087c5ee7c5d47c5bb7c5a17c5887c56,
        0xe7c5557c53b7c5227c5097c4f07c4d77c4be7c4a57c48c7c4737c45a7c4427c4,
        0x297c4107c3f87c3e07c3c77c3af7c3977c37f7c3677c34f7c3377c31f7c3077c,
        0x2f07c2d87c2c17c2a97c2927c27a7c2637c24c7c2357c21d7c2067c1ef7c1d97,
        0xc1c27c1ab7c1947c17e7c1677c1507c13a7c1247c10d7c0f77c0e17c0cb7c0b5,
        0x7c09f7c0897c0737c05d7c0477c0317c01c7c0067bff17bfdb7bfc67bfb07bf9,
        0xb7bf867bf717bf5b7bf467bf317bf1c7bf087bef37bede7bec97beb57bea07be,
        0x8b7be777be637be4e7be3a7be267be117bdfd7bde97bdd57bdc17bdad7bd997b,
        0xd867bd727bd5e7bd4b7bd377bd237bd107bcfd7bce97bcd67bcc37bcaf7bc9c7,
        0xbc897bc767bc637bc507bc3d7bc2a7bc187bc057bbf27bbe07bbcd7bbbb7bba8,
        0x7bb967bb837bb717bb5f7bb4d7bb3a7bb287bb167bb047baf27bae07bacf7bab,
        0xd7baab7ba997ba887ba767ba657ba537ba427ba307ba1f7ba0e7b9fc7b9eb7b9,
        0xda7b9c97b9b87b9a77b9967b9857b9747b9637b9537b9427b9317b9217b9107b,
        0x8ff7b8ef7b8df7b8ce7b8be7b8ae7b89d7b88d7b87d7b86d7b85d7b84d7b83d7,
        0xb82d7b81d7b80d7b7fe7b7ee7b7de7b7cf7b7bf7b7af7b7a07b7917b7817b772,
        0x7b7627b7537b7447b7357b7267b7177b7087b6f97b6ea7b6db7b6cc7b6bd7b6a,
        0xe7b6a07b6917b6827b6747b6657b6577b6487b63a7b62b7b61d7b60f7b6007b5,
        0xf27b5e47b5d67b5c87b5ba7b5ac7b59e7b5907b5827b5747b5677b5597b54b7b,
        0x53e7b5307b5227b5157b5077b4fa7b4ed7b4df7b4d27b4c57b4b87b4aa7b49d7,
        0xb4907b4837b4767b4697b45c7b44f7b4427b4367b4297b41c7b40f7b4037b3f6,
        0x7b3ea7b3dd7b3d17b3c47b3b87b3ac7b39f7b3937b3877b37b7b36e7b3627b35,
        0x67b34a7b33e7b3327b3267b31b7b30f7b3037b2f77b2ec7b2e07b2d47b2c97b2,
        0xbd7b2b27b2a67b29b7b28f7b2847b2797b26d7b2627b2577b24c7b2417b2367b,
        0x22b7b2207b2157b20a7b1ff7b1f47b1e97b1df7b1d47b1c97b1bf7b1b47b1aa7,
        0xb19f7b1957b18a7b1807b1757b16b7b1617b1567b14c7b1427b1387b12e7b124,
        0x7b11a7b1107b1067b0fc7b0f27b0e87b0df7b0d57b0cb7b0c17b0b87b0ae7b0a,
        0x57b09b7b0927b0887b07f7b0767b06c7b0637b05a7b0507b0477b03e7b0357b0,
        0x2c7b0237b01a7b0117b0087afff7aff67afee7afe57afdc7afd47afcb7afc27a,
        0xfba7afb17afa97afa07af987af907af877af7f7af777af6e7af667af5e7af567,
        0xaf4e7af467af3e7af367af2e7af267af1e7af167af0f7af077aeff7aef87aef0,
        0x7aee87aee17aed97aed27aeca7aec37aebc7aeb47aead7aea67ae9f7ae977ae9,
        0x07ae897ae827ae7b7ae747ae6d7ae667ae5f7ae597ae527ae4b7ae447ae3e7ae,
        0x377ae307ae2a7ae237ae1d7ae167ae107ae0a7ae037adfd7adf77adf07adea7a,
        0xde47adde7add87add27adcc7adc67adc07adba7adb47adae7ada87ada37ad9d7,
        0xad977ad927ad8c7ad877ad817ad7c7ad767ad717ad6b7ad667ad617ad5c7ad56,
        0x7ad517ad4c7ad477ad427ad3d7ad387ad337ad2e7ad297ad247ad1f7ad1b7ad1,
        0x67ad117ad0d7ad087ad047acff7acfb7acf67acf27aced7ace97ace57ace07ac,
        0xdc7acd87acd47acd07accc7acc87acc47acc07acbc7acb87acb47acb07acad7a,
        0xca97aca57aca27ac9e7ac9a7ac977ac937ac907ac8d7ac897ac867ac837ac7f7,
        0xac7c7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5e7ac5c7ac59,
        0x7ac567ac537ac517ac4e7ac4c7ac497ac477ac447ac427ac407ac3d7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 239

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
        checkHeight grid (reachTick 203 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P239
