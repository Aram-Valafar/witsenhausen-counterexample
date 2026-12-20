import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fd847f3847e2847ca847ac847888475d8472c846f6846b9846768462,
        0xe845e18458e84537844da8447a84415843ac8433f842cf8425b841e48416a840,
        0xed8406e83fec83f6883ee183e5983dd083d4583cb883c2b83b9c83b0c83a7c83,
        0x9ea83958838c683833837a08370d8367a835e683552834bf8342c83399833068,
        0x3274831e283150830bf8302f82f9e82f0f82e8082df282d6482cd782c4a82bbf,
        0x82b3482aaa82a20829978290f82888828028277c826f782673825f08256e824e,
        0xc8246b823ec8236c822ee82270821f482178820fd820828200981f9081f1881e,
        0xa181e2b81db581d4181ccd81c5981be781b7581b0481a9481a25819b68194881,
        0x8db8186e81802817978172c816c38165a815f18158a81523814bc81456813f18,
        0x138d81329812c68126381202811a081140810e0810808102180fc380f6580f08,
        0x80eac80e5080df480d9980d3f80ce580c8c80c3380bdb80b8380b2c80ad580a7,
        0xf80a2a809d5809808092c808d88088580832807e08078e8073d806ec8069c806,
        0x4c805fc805ad8055f80511804c38047580429803dc8039080344802f9802ae80,
        0x2648021a801d0801878013e800f5800ad800658001e7ffd77ff907ff4a7ff047,
        0xfebf7fe797fe347fdf07fdac7fd687fd247fce17fc9e7fc5c7fc1a7fbd87fb96,
        0x7fb557fb147fad37fa937fa537fa137f9d47f9957f9567f9187f8da7f89c7f85,
        0xe7f8217f7e47f7a77f76a7f72e7f6f27f6b77f67b7f6407f6057f5cb7f5907f5,
        0x567f51c7f4e37f4aa7f4707f4387f3ff7f3c77f38f7f3577f31f7f2e87f2b17f,
        0x27a7f2437f20d7f1d77f1a17f16b7f1367f1017f0cc7f0977f0627f02e7effa7,
        0xefc67ef927ef5e7ef2b7eef87eec57ee927ee607ee2e7edfc7edca7ed987ed67,
        0x7ed357ed047ecd37eca37ec727ec427ec127ebe27ebb27eb837eb537eb247eaf,
        0x57eac67ea987ea697ea3b7ea0d7e9df7e9b17e9837e9567e9297e8fc7e8cf7e8,
        0xa27e8757e8497e81d7e7f17e7c57e7997e76d7e7427e7177e6ec7e6c17e6967e,
        0x66b7e6417e6167e5ec7e5c27e5987e56e7e5457e51b7e4f27e4c97e4a07e4777,
        0xe44e7e4267e3fd7e3d57e3ad7e3857e35d7e3357e30e7e2e67e2bf7e2987e271,
        0x7e24a7e2237e1fc7e1d67e1af7e1897e1637e13d7e1177e0f27e0cc7e0a67e08,
        0x17e05c7e0377e0127dfed7dfc87dfa47df7f7df5b7df367df127deee7deca7de,
        0xa77de837de5f7de3c7de197ddf57ddd27ddaf7dd8c7dd6a7dd477dd257dd027d,
        0xce07dcbe7dc9b7dc7a7dc587dc367dc147dbf37dbd17dbb07db8f7db6e7db4d7,
        0xdb2c7db0b7daea7dac97daa97da897da687da487da287da087d9e87d9c87d9a9,
        0x7d9897d9697d94a7d92b7d90b7d8ec7d8cd7d8ae7d8907d8717d8527d8347d81,
        0x57d7f77d7d87d7ba7d79c7d77e7d7607d7427d7257d7077d6e97d6cc7d6af7d6,
        0x917d6747d6577d63a7d61d7d6007d5e37d5c77d5aa7d58e7d5717d5557d5387d,
        0x51c7d5007d4e47d4c87d4ac7d4917d4757d4597d43e7d4227d4077d3ec7d3d07,
        0xd3b57d39a7d37f7d3647d34a7d32f7d3147d2fa7d2df7d2c57d2aa7d2907d276,
        0x7d25c7d2427d2287d20e7d1f47d1da7d1c17d1a77d18e7d1747d15b7d1417d12,
        0x87d10f7d0f67d0dd7d0c47d0ab7d0927d0797d0617d0487d0307d0177cfff7cf,
        0xe77cfce7cfb67cf9e7cf867cf6e7cf567cf3e7cf267cf0f7cef77cee07cec87c,
        0xeb17ce997ce827ce6b7ce547ce3c7ce257ce0e7cdf77cde17cdca7cdb37cd9c7,
        0xcd867cd6f7cd597cd427cd2c7cd167cd007cce97ccd37ccbd7cca77cc917cc7c,
        0x7cc667cc507cc3a7cc257cc0f7cbfa7cbe47cbcf7cbba7cba57cb8f7cb7a7cb6,
        0x57cb507cb3b7cb267cb117cafd7cae87cad37cabf7caaa7ca967ca817ca6d7ca,
        0x597ca447ca307ca1c7ca087c9f47c9e07c9cc7c9b87c9a47c9917c97d7c9697c,
        0x9567c9427c92f7c91b7c9087c8f57c8e17c8ce7c8bb7c8a87c8957c8827c86f7,
        0xc85c7c8497c8367c8247c8117c7fe7c7ec7c7d97c7c77c7b47c7a27c7907c77d,
        0x7c76b7c7597c7477c7357c7237c7117c6ff7c6ed7c6db7c6ca7c6b87c6a67c69,
        0x57c6837c6727c6607c64f7c63e7c62c7c61b7c60a7c5f97c5e87c5d67c5c57c5,
        0xb57c5a47c5937c5827c5717c5607c5507c53f7c52f7c51e7c50e7c4fd7c4ed7c,
        0x4dc7c4cc7c4bc7c4ac7c49c7c48c7c47b7c46b7c45b7c44c7c43c7c42c7c41c7,
        0xc40c7c3fd7c3ed7c3dd7c3ce7c3be7c3af7c3a07c3907c3817c3727c3627c353,
        0x7c3447c3357c3267c3177c3087c2f97c2ea7c2db7c2cd7c2be7c2af7c2a17c29,
        0x27c2837c2757c2667c2587c24a7c23b7c22d7c21f7c2107c2027c1f47c1e67c1,
        0xd87c1ca7c1bc7c1ae7c1a07c1927c1857c1777c1697c15c7c14e7c1407c1337c,
        0x1257c1187c10b7c0fd7c0f07c0e37c0d57c0c87c0bb7c0ae7c0a17c0947c0877,
        0xc07a7c06d7c0607c0537c0477c03a7c02d7c0207c0147c0077bffb7bfee7bfe2,
        0x7bfd57bfc97bfbd7bfb07bfa47bf987bf8c7bf807bf747bf687bf5c7bf507bf4,
        0x47bf387bf2c7bf207bf147bf097befd7bef17bee67beda7becf7bec37beb87be,
        0xac7bea17be967be8a7be7f7be747be697be5d7be527be477be3c7be317be267b,
        0xe1b7be117be067bdfb7bdf07bde67bddb7bdd07bdc67bdbb7bdb17bda67bd9c7,
        0xbd917bd877bd7d7bd727bd687bd5e7bd547bd4a7bd3f7bd357bd2b7bd217bd18,
        0x7bd0e7bd047bcfa7bcf07bce67bcdd7bcd37bcc97bcc07bcb67bcad7bca37bc9,
        0xa7bc907bc877bc7e7bc747bc6b7bc627bc597bc507bc467bc3d7bc347bc2b7bc,
        0x227bc1a7bc117bc087bbff7bbf67bbed7bbe57bbdc7bbd47bbcb7bbc27bbba7b,
        0xbb17bba97bba17bb987bb907bb887bb7f7bb777bb6f7bb677bb5f7bb577bb4f7,
        0xbb477bb3f7bb377bb2f7bb277bb1f7bb187bb107bb087bb017baf97baf17baea,
        0x7bae27badb7bad37bacc7bac57babd7bab67baaf7baa87baa07ba997ba927ba8,
        0xb7ba847ba7d7ba767ba6f7ba687ba627ba5b7ba547ba4d7ba477ba407ba397ba,
        0x337ba2c7ba267ba1f7ba197ba127ba0c7ba067b9ff7b9f97b9f37b9ed7b9e77b,
        0x9e17b9db7b9d57b9cf7b9c97b9c37b9bd7b9b77b9b17b9ab7b9a67b9a07b99a7,
        0xb9957b98f7b98a7b9847b97f7b9797b9747b96f7b9697b9647b95f7b95a7b954,
        0x7b94f7b94a7b9457b9407b93b7b9367b9317b92c7b9287b9237b91e7b9197b91,
        0x57b9107b90b7b9077b9027b8fe7b8f97b8f57b8f17b8ec7b8e87b8e47b8e07b8,
        0xdb7b8d77b8d37b8cf7b8cb7b8c77b8c37b8bf7b8bb7b8b77b8b47b8b07b8ac7b,
        0x8a87b8a57b8a17b89e7b89a7b8977b8937b8907b88c7b8897b8867b8827b87f7,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85e7b85c7b859,
        0x7b8567b8547b8517b84e7b84c7b84a7b8477b8457b8427b8407b83e7b83b7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fe847f8847ea847d6847bb8479a847738474584711846d784697846528460,
        0x7845b78456284508844aa84447843e08437584307842958421f841a78412b840,
        0xad8402c83fa983f2483e9d83e1483d8a83cfe83c7183be383b5483ac383a3383,
        0x9a18390f8387c837e983756836c38362f8359c8350883475833e28334f832bd8,
        0x322b83199831078307782fe682f5682ec782e3882daa82d1d82c9082c0482b79,
        0x82aee82a65829db82953828cb82845827bf82739826b582632825af8252d824a,
        0xc8242b823ac8232d822af82232821b68213a820bf8204581fcc81f5481edd81e,
        0x6681df081d7b81d0681c9381c2081bae81b3d81acc81a5c819ed8197f8191181,
        0x8a481838817cc81762816f78168e81625815bd81556814ef8148981424813bf8,
        0x135b812f78129581232811d1811708110f810b08105180ff280f9480f3680eda,
        0x80e7d80e2280dc780d6c80d1280cb880c5f80c0780baf80b5880b0180aaa80a5,
        0x4809ff809aa8095680902808ae8085c80809807b78076680715806c480674806,
        0x24805d58058680538804ea8049c8044f80402803b68036a8031f802d48028980,
        0x23f801f5801ab801628011a800d180089800427fffa7ffb47ff6d7ff277fee17,
        0xfe9c7fe577fe127fdce7fd8a7fd467fd037fcc07fc7d7fc3b7fbf97fbb77fb75,
        0x7fb347faf47fab37fa737fa337f9f47f9b47f9767f9377f8f97f8ba7f87d7f83,
        0xf7f8027f7c57f7897f74c7f7107f6d47f6997f65e7f6237f5e87f5ad7f5737f5,
        0x397f5007f4c67f48d7f4547f41b7f3e37f3ab7f3737f33b7f3047f2cc7f2957f,
        0x25f7f2287f1f27f1bc7f1867f1507f11b7f0e67f0b17f07c7f0487f0147efe07,
        0xefac7ef787ef457ef127eedf7eeac7ee797ee477ee157ede37edb17ed7f7ed4e,
        0x7ed1d7ecec7ecbb7ec8a7ec5a7ec2a7ebfa7ebca7eb9a7eb6b7eb3c7eb0c7ead,
        0xe7eaaf7ea807ea527ea247e9f67e9c87e99a7e96d7e93f7e9127e8e57e8b87e8,
        0x8c7e85f7e8337e8077e7db7e7af7e7837e7587e72c7e7017e6d67e6ab7e6807e,
        0x6567e62b7e6017e5d77e5ad7e5837e55a7e5307e5077e4dd7e4b47e48b7e4637,
        0xe43a7e4127e3e97e3c17e3997e3717e3497e3227e2fa7e2d37e2ab7e2847e25d,
        0x7e2367e2107e1e97e1c37e19c7e1767e1507e12a7e1047e0df7e0b97e0947e06,
        0xe7e0497e0247dfff7dfda7dfb67df917df6d7df487df247df007dedc7deb87de,
        0x957de717de4e7de2a7de077dde47ddc17dd9e7dd7b7dd587dd367dd137dcf17d,
        0xccf7dcad7dc8a7dc697dc477dc257dc037dbe27dbc17db9f7db7e7db5d7db3c7,
        0xdb1b7dafa7dada7dab97da997da787da587da387da187d9f87d9d87d9b87d999,
        0x7d9797d95a7d93a7d91b7d8fc7d8dd7d8be7d89f7d8807d8617d8437d8247d80,
        0x67d7e87d7c97d7ab7d78d7d76f7d7517d7337d7167d6f87d6db7d6bd7d6a07d6,
        0x837d6667d6487d62b7d60f7d5f27d5d57d5b87d59c7d57f7d5637d5477d52a7d,
        0x50e7d4f27d4d67d4ba7d49e7d4837d4677d44c7d4307d4157d3f97d3de7d3c37,
        0xd3a87d38d7d3727d3577d33c7d3227d3077d2ec7d2d27d2b87d29d7d2837d269,
        0x7d24f7d2357d21b7d2017d1e77d1cd7d1b47d19a7d1817d1677d14e7d1357d11,
        0xc7d1027d0e97d0d07d0b77d09f7d0867d06d7d0557d03c7d0237d00b7cff37cf,
        0xda7cfc27cfaa7cf927cf7a7cf627cf4a7cf327cf1b7cf037ceeb7ced47cebc7c,
        0xea57ce8e7ce767ce5f7ce487ce317ce1a7ce037cdec7cdd57cdbe7cda87cd917,
        0xcd7b7cd647cd4e7cd377cd217cd0b7ccf57ccde7ccc87ccb27cc9c7cc877cc71,
        0x7cc5b7cc457cc307cc1a7cc057cbef7cbda7cbc47cbaf7cb9a7cb857cb707cb5,
        0xb7cb467cb317cb1c7cb077caf27cade7cac97cab47caa07ca8c7ca777ca637ca,
        0x4e7ca3a7ca267ca127c9fe7c9ea7c9d67c9c27c9ae7c99a7c9877c9737c95f7c,
        0x94c7c9387c9257c9127c8fe7c8eb7c8d87c8c57c8b17c89e7c88b7c8787c8657,
        0xc8537c8407c82d7c81a7c8087c7f57c7e37c7d07c7be7c7ab7c7997c7877c774,
        0x7c7627c7507c73e7c72c7c71a7c7087c6f67c6e47c6d37c6c17c6af7c69e7c68,
        0xc7c67a7c6697c6587c6467c6357c6247c6127c6017c5f07c5df7c5ce7c5bd7c5,
        0xac7c59b7c58a7c57a7c5697c5587c5487c5377c5267c5167c5057c4f57c4e57c,
        0x4d47c4c47c4b47c4a47c4947c4837c4737c4637c4547c4447c4347c4247c4147,
        0xc4057c3f57c3e57c3d67c3c67c3b77c3a77c3987c3897c3797c36a7c35b7c34c,
        0x7c33d7c32d7c31e7c30f7c3017c2f27c2e37c2d47c2c57c2b77c2a87c2997c28,
        0xb7c27c7c26e7c25f7c2517c2427c2347c2267c2187c2097c1fb7c1ed7c1df7c1,
        0xd17c1c37c1b57c1a77c1997c18c7c17e7c1707c1627c1557c1477c13a7c12c7c,
        0x11f7c1117c1047c0f77c0e97c0dc7c0cf7c0c27c0b47c0a77c09a7c08d7c0807,
        0xc0737c0677c05a7c04d7c0407c0337c0277c01a7c00e7c0017bff47bfe87bfdc,
        0x7bfcf7bfc37bfb77bfaa7bf9e7bf927bf867bf7a7bf6e7bf627bf567bf4a7bf3,
        0xe7bf327bf267bf1a7bf0e7bf037bef77beeb7bee07bed47bec97bebd7beb27be,
        0xa77be9b7be907be857be797be6e7be637be587be4d7be427be377be2c7be217b,
        0xe167be0b7be007bdf67bdeb7bde07bdd67bdcb7bdc07bdb67bdab7bda17bd967,
        0xbd8c7bd827bd777bd6d7bd637bd597bd4f7bd457bd3a7bd307bd267bd1c7bd13,
        0x7bd097bcff7bcf57bceb7bce27bcd87bcce7bcc57bcbb7bcb17bca87bc9e7bc9,
        0x57bc8c7bc827bc797bc707bc677bc5d7bc547bc4b7bc427bc397bc307bc277bc,
        0x1e7bc157bc0c7bc037bbfb7bbf27bbe97bbe07bbd87bbcf7bbc77bbbe7bbb67b,
        0xbad7bba57bb9c7bb947bb8c7bb847bb7b7bb737bb6b7bb637bb5b7bb537bb4b7,
        0xbb437bb3b7bb337bb2b7bb237bb1b7bb147bb0c7bb047bafd7baf57baee7bae6,
        0x7badf7bad77bad07bac87bac17baba7bab27baab7baa47ba9d7ba967ba8f7ba8,
        0x87ba817ba7a7ba737ba6c7ba657ba5e7ba577ba517ba4a7ba437ba3d7ba367ba,
        0x2f7ba297ba227ba1c7ba167ba0f7ba097ba037b9fc7b9f67b9f07b9ea7b9e47b,
        0x9de7b9d87b9d27b9cc7b9c67b9c07b9ba7b9b47b9ae7b9a97b9a37b99d7b9987,
        0xb9927b98c7b9877b9817b97c7b9777b9717b96c7b9677b9617b95c7b9577b952,
        0x7b94d7b9487b9437b93e7b9397b9347b92f7b92a7b9257b9207b91c7b9177b91,
        0x27b90e7b9097b9057b9007b8fc7b8f77b8f37b8ee7b8ea7b8e67b8e27b8dd7b8,
        0xd97b8d57b8d17b8cd7b8c97b8c57b8c17b8bd7b8b97b8b67b8b27b8ae7b8aa7b,
        0x8a77b8a37b89f7b89c7b8987b8957b8917b88e7b88b7b8877b8847b8817b87e7,
        0xb87a7b8777b8747b8717b86e7b86b7b8687b8657b8637b8607b85d7b85a7b858,
        0x7b8557b8527b8507b84d7b84b7b8487b8467b8437b8417b83f7b83d7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8267b8257b8237b8217b8,
        0x207b81e7b81c7b81b7b8197b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 242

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
        checkHeight grid (reachTick 206 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P242
