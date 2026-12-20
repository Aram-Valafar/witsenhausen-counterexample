import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffe82ff882fee82fdf82fcd82fb782f9d82f7f82f5e82f3882f0f82ee,
        0x282eb282e7e82e4782e0d82dd082d8f82d4c82d0582cbc82c7182c2282bd182b,
        0x7e82b2982ad182a7782a1b829be8295e828fd8289b82837827d18276a8270282,
        0x6998262f825c382557824ea8247c8240d8239e8232e822be8224d821db821698,
        0x20f7820858201381fa081f2d81eba81e4781dd481d6181cee81c7b81c0881b95,
        0x81b2381ab081a3e819cc8195b818e981878818078179681726816b681647815d,
        0x881569814fa8148c8141f813b281345812d98126d81201811968112c810c2810,
        0x5880fef80f8780f1f80eb780e5080de980d8380d1d80cb880c5380bef80b8b80,
        0xb2880ac580a6380a01809a08093f808df8087f80820807c18076380705806a88,
        0x064b805ee8059280537804dc8048180427803ce803758031c802c48026c80215,
        0x801be8016880112800bc80067800127ffbe7ff6a7ff177fec47fe727fe207fdc,
        0xe7fd7d7fd2c7fcdc7fc8c7fc3c7fbed7fb9e7fb507fb027fab47fa677fa1a7f9,
        0xcd7f9817f9367f8ea7f89f7f8557f80a7f7c17f7777f72e7f6e57f69d7f6557f,
        0x60d7f5c57f57e7f5387f4f17f4ab7f4657f4207f3db7f3967f3527f30e7f2ca7,
        0xf2877f2437f2017f1be7f17c7f13a7f0f87f0b77f0767f0357eff57efb57ef75,
        0x7ef357eef67eeb77ee787ee3a7edfc7edbe7ed807ed437ed067ecc97ec8d7ec5,
        0x07ec147ebd97eb9d7eb627eb277eaec7eab27ea787ea3e7ea047e9ca7e9917e9,
        0x587e91f7e8e77e8af7e8777e83f7e8077e7d07e7997e7627e72b7e6f57e6be7e,
        0x6887e6537e61d7e5e87e5b37e57e7e5497e5157e4e07e4ac7e4787e4457e4117,
        0xe3de7e3ab7e3787e3457e3137e2e17e2af7e27d7e24b7e2197e1e87e1b77e186,
        0x7e1557e1257e0f47e0c47e0947e0647e0357e0057dfd67dfa77df787df497df1,
        0xb7deec7debe7de907de627de347de077ddd97ddac7dd7f7dd527dd267dcf97dc,
        0xcd7dca07dc747dc487dc1c7dbf17dbc57db9a7db6f7db447db197daee7dac47d,
        0xa997da6f7da457da1b7d9f17d9c87d99e7d9757d94b7d9227d8f97d8d17d8a87,
        0xd87f7d8577d82f7d8077d7df7d7b77d78f7d7687d7407d7197d6f27d6cb7d6a4,
        0x7d67d7d6567d6307d6097d5e37d5bd7d5977d5717d54b7d5267d5007d4db7d4b,
        0x57d4907d46b7d4467d4227d3fd7d3d87d3b47d3907d36b7d3477d3237d2ff7d2,
        0xdc7d2b87d2957d2717d24e7d22b7d2087d1e57d1c27d19f7d17d7d15a7d1387d,
        0x1157d0f37d0d17d0af7d08d7d06c7d04a7d0287d0077cfe67cfc47cfa37cf827,
        0xcf617cf407cf207ceff7cedf7cebe7ce9e7ce7e7ce5d7ce3d7ce1e7cdfe7cdde,
        0x7cdbe7cd9f7cd7f7cd607cd417cd227cd027cce37ccc57cca67cc877cc687cc4,
        0xa7cc2c7cc0d7cbef7cbd17cbb37cb957cb777cb597cb3b7cb1e7cb007cae37ca,
        0xc57caa87ca8b7ca6e7ca517ca347ca177c9fa7c9de7c9c17c9a57c9887c96c7c,
        0x94f7c9337c9177c8fb7c8df7c8c37c8a87c88c7c8707c8557c8397c81e7c8037,
        0xc7e77c7cc7c7b17c7967c77b7c7617c7467c72b7c7117c6f67c6dc7c6c17c6a7,
        0x7c68d7c6737c6587c63e7c6257c60b7c5f17c5d77c5be7c5a47c58b7c5717c55,
        0x87c53e7c5257c50c7c4f37c4da7c4c17c4a87c4907c4777c45e7c4467c42d7c4,
        0x157c3fc7c3e47c3cc7c3b47c39c7c3847c36c7c3547c33c7c3247c30d7c2f57c,
        0x2dd7c2c67c2ae7c2977c2807c2697c2517c23a7c2237c20c7c1f57c1df7c1c87,
        0xc1b17c19a7c1847c16d7c1577c1407c12a7c1147c0fe7c0e87c0d17c0bb7c0a5,
        0x7c0907c07a7c0647c04e7c0397c0237c00d7bff87bfe27bfcd7bfb87bfa37bf8,
        0xd7bf787bf637bf4e7bf397bf247bf0f7befb7bee67bed17bebd7bea87be947be,
        0x7f7be6b7be567be427be2e7be1a7be067bdf27bdde7bdca7bdb67bda27bd8e7b,
        0xd7b7bd677bd537bd407bd2c7bd197bd057bcf27bcdf7bccc7bcb87bca57bc927,
        0xbc7f7bc6c7bc597bc477bc347bc217bc0e7bbfc7bbe97bbd77bbc47bbb27bb9f,
        0x7bb8d7bb7b7bb687bb567bb447bb327bb207bb0e7bafc7baea7bad87bac77bab,
        0x57baa37ba927ba807ba6f7ba5d7ba4c7ba3a7ba297ba187ba067b9f57b9e47b9,
        0xd37b9c27b9b17b9a07b98f7b97e7b96e7b95d7b94c7b93c7b92b7b91a7b90a7b,
        0x8f97b8e97b8d97b8c87b8b87b8a87b8987b8887b8777b8677b8577b8477b8387,
        0xb8287b8187b8087b7f87b7e97b7d97b7ca7b7ba7b7ab7b79b7b78c7b77c7b76d,
        0x7b75e7b74f7b7407b7307b7217b7127b7037b6f47b6e57b6d77b6c87b6b97b6a,
        0xa7b69c7b68d7b67e7b6707b6617b6537b6447b6367b6287b61a7b60b7b5fd7b5,
        0xef7b5e17b5d37b5c57b5b77b5a97b59b7b58d7b57f7b5717b5647b5567b5487b,
        0x53b7b52d7b5207b5127b5057b4f77b4ea7b4dd7b4d07b4c27b4b57b4a87b49b7,
        0xb48e7b4817b4747b4677b45a7b44d7b4407b4347b4277b41a7b40e7b4017b3f4,
        0x7b3e87b3db7b3cf7b3c37b3b67b3aa7b39e7b3917b3857b3797b36d7b3617b35,
        0x57b3497b33d7b3317b3257b3197b30e7b3027b2f67b2ea7b2df7b2d37b2c87b2,
        0xbc7b2b17b2a57b29a7b28f7b2837b2787b26d7b2627b2567b24b7b2407b2357b,
        0x22a7b21f7b2147b2097b1ff7b1f47b1e97b1de7b1d47b1c97b1be7b1b47b1a97,
        0xb19f7b1947b18a7b1807b1757b16b7b1617b1567b14c7b1427b1387b12e7b124,
        0x7b11a7b1107b1067b0fc7b0f27b0e97b0df7b0d57b0cb7b0c27b0b87b0af7b0a,
        0x57b09c7b0927b0897b07f7b0767b06d7b0637b05a7b0517b0487b03f7b0367b0,
        0x2d7b0247b01b7b0127b0097b0007aff77afee7afe67afdd7afd47afcc7afc37a,
        0xfbb7afb27afaa7afa17af997af907af887af807af777af6f7af677af5f7af577,
        0xaf4f7af477af3f7af377af2f7af277af1f7af177af107af087af007aef97aef1,
        0x7aee97aee27aeda7aed37aecc7aec47aebd7aeb57aeae7aea77aea07ae997ae9,
        0x17ae8a7ae837ae7c7ae757ae6e7ae687ae617ae5a7ae537ae4c7ae467ae3f7ae,
        0x387ae327ae2b7ae257ae1e7ae187ae117ae0b7ae047adfe7adf87adf27adeb7a,
        0xde57addf7add97add37adcd7adc77adc17adbb7adb57adb07adaa7ada47ad9e7,
        0xad997ad937ad8e7ad887ad827ad7d7ad787ad727ad6d7ad677ad627ad5d7ad58,
        0x7ad537ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad267ad217ad1c7ad1,
        0x77ad137ad0e7ad097ad057ad007acfc7acf77acf37acef7acea7ace67ace27ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb27acae7a,
        0xcaa7aca67aca37ac9f7ac9c7ac987ac957ac917ac8e7ac8a7ac877ac847ac807,
        0xac7d7ac7a7ac777ac747ac717ac6e7ac6b7ac687ac657ac627ac5f7ac5d7ac5a,
        0x7ac577ac547ac527ac4f7ac4d7ac4a7ac487ac457ac437ac417ac3e7ac3c7ac3,
        0xa7ac387ac367ac337ac317ac2f7ac2d7ac2c7ac2a7ac287ac267ac247ac227ac,
        0x217ac1f7ac1e7ac1c7ac1a7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82fff82ffb82ff382fe782fd682fc282faa82f8e82f6e82f4b82f2382ef982ec,
        0xa82e9882e6382e2a82dee82daf82d6d82d2882ce182c9682c4982bfa82ba782b,
        0x5382afd82aa482a49829ec8298e8292e828cc82869828048279d82736826cd82,
        0x663825f98258d82520824b382444823d582366822f68228582214821a2821308,
        0x20be8204c81fd981f6681ef381e8081e0d81d9a81d2781cb481c4181bcf81b5c,
        0x81ae981a7781a058199381922818b08183f817ce8175e816ee8167e8160f815a,
        0x081531814c381455813e88137b8130f812a381237811cc81161810f78108d810,
        0x2480fbb80f5280eeb80e8380e1c80db680d5080cea80c8580c2180bbd80b5a80,
        0xaf780a9480a32809d1809708090f808af80850807f08079280734806d6806798,
        0x061c805c08056580509804af80454803fa803a180348802f08029880240801e9,
        0x801938013d800e7800918003d7ffe87ff947ff417feee7fe9b7fe497fdf77fda,
        0x57fd547fd047fcb37fc647fc147fbc57fb777fb287fadb7fa8d7fa407f9f47f9,
        0xa77f95b7f9107f8c57f87a7f82f7f7e57f79c7f7527f7097f6c17f6787f6317f,
        0x5e97f5a27f55b7f5147f4ce7f4887f4437f3fd7f3b97f3747f3307f2ec7f2a87,
        0xf2657f2227f1df7f19d7f15b7f1197f0d87f0967f0567f0157efd57ef957ef55,
        0x7ef167eed67ee987ee597ee1b7eddd7ed9f7ed627ed247ece77ecab7ec6e7ec3,
        0x27ebf67ebbb7eb7f7eb447eb0a7eacf7ea957ea5b7ea217e9e77e9ae7e9757e9,
        0x3c7e9037e8cb7e8937e85b7e8237e7eb7e7b47e77d7e7467e7107e6da7e6a37e,
        0x66e7e6387e6027e5cd7e5987e5637e52f7e4fa7e4c67e4927e45e7e42b7e3f77,
        0xe3c47e3917e35f7e32c7e2fa7e2c87e2967e2647e2327e2017e1d07e19f7e16e,
        0x7e13d7e10d7e0dc7e0ac7e07c7e04d7e01d7dfee7dfbf7df907df617df327df0,
        0x47ded57dea77de797de4b7de1e7ddf07ddc37dd967dd697dd3c7dd0f7dce37dc,
        0xb67dc8a7dc5e7dc327dc077dbdb7dbb07db847db597db2e7db047dad97daaf7d,
        0xa847da5a7da307da067d9dc7d9b37d9897d9607d9377d90e7d8e57d8bc7d8947,
        0xd86b7d8437d81b7d7f37d7cb7d7a37d77b7d7547d72c7d7057d6de7d6b77d690,
        0x7d66a7d6437d61d7d5f67d5d07d5aa7d5847d55e7d5387d5137d4ed7d4c87d4a,
        0x37d47e7d4597d4347d40f7d3eb7d3c67d3a27d37d7d3597d3357d3117d2ee7d2,
        0xca7d2a67d2837d2607d23c7d2197d1f67d1d37d1b17d18e7d16b7d1497d1277d,
        0x1047d0e27d0c07d09e7d07c7d05b7d0397d0187cff67cfd57cfb47cf937cf727,
        0xcf517cf307cf0f7ceef7cece7ceae7ce8e7ce6e7ce4d7ce2d7ce0e7cdee7cdce,
        0x7cdaf7cd8f7cd707cd507cd317cd127ccf37ccd47ccb57cc967cc787cc597cc3,
        0xb7cc1c7cbfe7cbe07cbc27cba47cb867cb687cb4a7cb2d7cb0f7caf17cad47ca,
        0xb77ca9a7ca7c7ca5f7ca427ca257ca097c9ec7c9cf7c9b37c9967c97a7c95e7c,
        0x9417c9257c9097c8ed7c8d17c8b57c89a7c87e7c8637c8477c82c7c8107c7f57,
        0xc7da7c7bf7c7a47c7897c76e7c7537c7387c71e7c7037c6e97c6ce7c6b47c69a,
        0x7c6807c6657c64b7c6317c6187c5fe7c5e47c5ca7c5b17c5977c57e7c5647c54,
        0xb7c5327c5197c5007c4e77c4ce7c4b57c49c7c4837c46b7c4527c4397c4217c4,
        0x097c3f07c3d87c3c07c3a87c3907c3787c3607c3487c3307c3187c3017c2e97c,
        0x2d27c2ba7c2a37c28b7c2747c25d7c2467c22f7c2187c2017c1ea7c1d37c1bc7,
        0xc1a67c18f7c1797c1627c14c7c1357c11f7c1097c0f37c0dc7c0c67c0b07c09a,
        0x7c0857c06f7c0597c0437c02e7c0187c0037bfed7bfd87bfc27bfad7bf987bf8,
        0x37bf6e7bf597bf447bf2f7bf1a7bf057bef07bedc7bec77beb27be9e7be897be,
        0x757be617be4c7be387be247be107bdfc7bde87bdd47bdc07bdac7bd987bd847b,
        0xd717bd5d7bd4a7bd367bd237bd0f7bcfc7bce97bcd57bcc27bcaf7bc9c7bc897,
        0xbc767bc637bc507bc3d7bc2a7bc187bc057bbf27bbe07bbcd7bbbb7bba87bb96,
        0x7bb847bb727bb5f7bb4d7bb3b7bb297bb177bb057baf37bae17bad07babe7baa,
        0xc7ba9a7ba897ba777ba667ba547ba437ba327ba207ba0f7b9fe7b9ed7b9dc7b9,
        0xcb7b9ba7b9a97b9987b9877b9767b9657b9557b9447b9337b9237b9127b9027b,
        0x8f17b8e17b8d07b8c07b8b07b8a07b8907b87f7b86f7b85f7b84f7b8407b8307,
        0xb8207b8107b8007b7f17b7e17b7d17b7c27b7b27b7a37b7937b7847b7757b766,
        0x7b7567b7477b7387b7297b71a7b70b7b6fc7b6ed7b6de7b6cf7b6c07b6b27b6a,
        0x37b6947b6867b6777b6697b65a7b64c7b63d7b62f7b6217b6127b6047b5f67b5,
        0xe87b5da7b5cc7b5be7b5b07b5a27b5947b5867b5787b56b7b55d7b54f7b5427b,
        0x5347b5277b5197b50c7b4fe7b4f17b4e37b4d67b4c97b4bc7b4af7b4a17b4947,
        0xb4877b47a7b46d7b4617b4547b4477b43a7b42d7b4217b4147b4077b3fb7b3ee,
        0x7b3e27b3d57b3c97b3bc7b3b07b3a47b3987b38b7b37f7b3737b3677b35b7b34,
        0xf7b3437b3377b32b7b31f7b3137b3087b2fc7b2f07b2e57b2d97b2cd7b2c27b2,
        0xb67b2ab7b2a07b2947b2897b27e7b2727b2677b25c7b2517b2467b23b7b2307b,
        0x2257b21a7b20f7b2047b1f97b1ee7b1e47b1d97b1ce7b1c47b1b97b1af7b1a47,
        0xb19a7b18f7b1857b17a7b1707b1667b15c7b1517b1477b13d7b1337b1297b11f,
        0x7b1157b10b7b1017b0f77b0ed7b0e47b0da7b0d07b0c77b0bd7b0b37b0aa7b0a,
        0x07b0977b08d7b0847b07b7b0717b0687b05f7b0567b04c7b0437b03a7b0317b0,
        0x287b01f7b0167b00d7b0047affc7aff37afea7afe17afd97afd07afc77afbf7a,
        0xfb67afae7afa57af9d7af957af8c7af847af7c7af737af6b7af637af5b7af537,
        0xaf4b7af437af3b7af337af2b7af237af1b7af147af0c7af047aefc7aef57aeed,
        0x7aee67aede7aed77aecf7aec87aec07aeb97aeb27aeab7aea37ae9c7ae957ae8,
        0xe7ae877ae807ae797ae727ae6b7ae647ae5d7ae567ae507ae497ae427ae3c7ae,
        0x357ae2e7ae287ae217ae1b7ae147ae0e7ae087ae017adfb7adf57adef7ade87a,
        0xde27addc7add67add07adca7adc47adbe7adb87adb37adad7ada77ada17ad9c7,
        0xad967ad907ad8b7ad857ad807ad7a7ad757ad6f7ad6a7ad657ad607ad5a7ad55,
        0x7ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1e7ad1a7ad1,
        0x57ad107ad0c7ad077ad037acfe7acfa7acf57acf17acec7ace87ace47ace07ac,
        0xdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acb07acac7a,
        0xca87aca57aca17ac9d7ac9a7ac967ac937ac8f7ac8c7ac897ac857ac827ac7f7,
        0xac7c7ac797ac757ac727ac6f7ac6c7ac697ac667ac647ac617ac5e7ac5b7ac58,
        0x7ac567ac537ac517ac4e7ac4b7ac497ac477ac447ac427ac3f7ac3d7ac3b7ac3,
        0x97ac377ac357ac327ac307ac2e7ac2c7ac2b7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac157ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 236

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
        checkHeight grid (reachTick 203 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P236
