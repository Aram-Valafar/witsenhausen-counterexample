import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bfc84bf084bdd84bc184b9e84b7584b4384b0a84acb84a8484a37849e,
        0x58498c8492d848c88485f847f08477e847068468b8460b845898450384479843,
        0xed8435f842ce8423b841a58410f8407783fdd83f4283ea783e0a83d6c83ccf83,
        0xc3083b9183af283a53839b48391583876837d7837398369b835fd83560834c38,
        0x34278338b832f183256831bd831248308c82ff582f5f82eca82e3582da182d0f,
        0x82c7d82bec82b5c82acd82a3f829b1829258289a8280f82786826fd82676825e,
        0xf8256a824e582461823de8235c822db8225b821dc8215e820e08206481fe881f,
        0x6d81ef481e7b81e0281d8b81d1581c9f81c2a81bb681b4381ad181a5f819ef81,
        0x97f8190f818a181833817c78175a816ef816848161a815b181549814e18147a8,
        0x1413813ae81349812e4812808121d811bb81159810f8810978103780fd880f79,
        0x80f1b80ebe80e6180e0580da980d4e80cf380c9980c3f80be680b8e80b3680ad,
        0xf80a8880a32809dc8098780932808de8088a80837807e48079180740806ee806,
        0x9d8064d805fd805ad8055e80510804c18047480426803d98038d80341802f580,
        0x2aa8025f80215801cb8018180138800ef800a68005e800177ffcf7ff887ff427,
        0xfefc7feb67fe707fe2b7fde67fda27fd5e7fd1a7fcd77fc937fc517fc0e7fbcc,
        0x7fb8a7fb497fb087fac77fa877fa467fa067f9c77f9887f9497f90a7f8cc7f88,
        0xe7f8507f8127f7d57f7987f75c7f71f7f6e37f6a77f66c7f6317f5f67f5bb7f5,
        0x807f5467f50c7f4d37f4997f4607f4277f3ef7f3b67f37e7f3467f30e7f2d77f,
        0x2a07f2697f2327f1fc7f1c57f18f7f15a7f1247f0ef7f0ba7f0857f0507f01c7,
        0xefe77efb37ef807ef4c7ef197eee67eeb37ee807ee4d7ee1b7ede97edb77ed85,
        0x7ed547ed237ecf17ecc07ec907ec5f7ec2f7ebff7ebcf7eb9f7eb6f7eb407eb1,
        0x17eae27eab37ea847ea567ea277e9f97e9cb7e99d7e9707e9427e9157e8e87e8,
        0xbb7e88e7e8627e8357e8097e7dd7e7b17e7857e75a7e72e7e7037e6d87e6ad7e,
        0x6827e6577e62d7e6037e5d87e5ae7e5847e55b7e5317e5087e4de7e4b57e48c7,
        0xe4637e43b7e4127e3ea7e3c17e3997e3717e3497e3227e2fa7e2d27e2ab7e284,
        0x7e25d7e2367e20f7e1e97e1c27e19c7e1757e14f7e1297e1047e0de7e0b87e09,
        0x37e06d7e0487e0237dffe7dfd97dfb47df907df6b7df477df237deff7dedb7de,
        0xb77de937de6f7de4c7de287de057dde27ddbf7dd9c7dd797dd567dd347dd117d,
        0xcef7dccc7dcaa7dc887dc667dc447dc237dc017dbdf7dbbe7db9d7db7b7db5a7,
        0xdb397db187daf87dad77dab67da967da757da557da357da157d9f57d9d57d9b5,
        0x7d9967d9767d9577d9377d9187d8f97d8da7d8ba7d89c7d87d7d85e7d83f7d82,
        0x17d8027d7e47d7c67d7a87d78a7d76c7d74e7d7307d7127d6f57d6d77d6ba7d6,
        0x9c7d67f7d6627d6457d6287d60b7d5ee7d5d17d5b47d5987d57b7d55f7d5437d,
        0x5267d50a7d4ee7d4d27d4b67d49a7d47f7d4637d4477d42c7d4107d3f57d3da7,
        0xd3bf7d3a47d3897d36e7d3537d3387d31d7d3037d2e87d2ce7d2b37d2997d27f,
        0x7d2647d24a7d2307d2167d1fc7d1e37d1c97d1af7d1967d17c7d1637d1497d13,
        0x07d1177d0fe7d0e57d0cc7d0b37d09a7d0817d0697d0507d0377d01f7d0067cf,
        0xee7cfd67cfbe7cfa57cf8d7cf757cf5d7cf457cf2e7cf167cefe7cee77cecf7c,
        0xeb87cea07ce897ce727ce5a7ce437ce2c7ce157cdfe7cde77cdd07cdba7cda37,
        0xcd8c7cd767cd5f7cd497cd327cd1c7cd067ccf07ccda7ccc37ccad7cc987cc82,
        0x7cc6c7cc567cc407cc2b7cc157cc007cbea7cbd57cbbf7cbaa7cb957cb807cb6,
        0xb7cb567cb417cb2c7cb177cb027caed7cad97cac47cab07ca9b7ca877ca727ca,
        0x5e7ca4a7ca357ca217ca0d7c9f97c9e57c9d17c9bd7c9a97c9957c9827c96e7c,
        0x95a7c9477c9337c9207c90d7c8f97c8e67c8d37c8c07c8ac7c8997c8867c8737,
        0xc8607c84e7c83b7c8287c8157c8037c7f07c7de7c7cb7c7b97c7a67c7947c782,
        0x7c76f7c75d7c74b7c7397c7277c7157c7037c6f17c6df7c6ce7c6bc7c6aa7c69,
        0x97c6877c6767c6647c6537c6417c6307c61f7c60d7c5fc7c5eb7c5da7c5c97c5,
        0xb87c5a77c5967c5857c5757c5647c5537c5437c5327c5217c5117c5017c4f07c,
        0x4e07c4cf7c4bf7c4af7c49f7c48f7c47f7c46f7c45f7c44f7c43f7c42f7c41f7,
        0xc40f7c4007c3f07c3e07c3d17c3c17c3b27c3a27c3937c3847c3747c3657c356,
        0x7c3477c3387c3297c31a7c30b7c2fc7c2ed7c2de7c2cf7c2c17c2b27c2a37c29,
        0x57c2867c2777c2697c25a7c24c7c23e7c22f7c2217c2137c2057c1f77c1e87c1,
        0xda7c1cc7c1be7c1b17c1a37c1957c1877c1797c16c7c15e7c1507c1437c1357c,
        0x1287c11a7c10d7c0ff7c0f27c0e57c0d77c0ca7c0bd7c0b07c0a37c0967c0897,
        0xc07c7c06f7c0627c0557c0497c03c7c02f7c0227c0167c0097bffd7bff07bfe4,
        0x7bfd77bfcb7bfbf7bfb27bfa67bf9a7bf8e7bf817bf757bf697bf5d7bf517bf4,
        0x57bf397bf2e7bf227bf167bf0a7beff7bef37bee77bedc7bed07bec57beb97be,
        0xae7bea27be977be8c7be807be757be6a7be5f7be547be497be3e7be337be287b,
        0xe1d7be127be077bdfc7bdf27bde77bddc7bdd27bdc77bdbc7bdb27bda77bd9d7,
        0xbd937bd887bd7e7bd747bd697bd5f7bd557bd4b7bd417bd377bd2d7bd237bd19,
        0x7bd0f7bd057bcfb7bcf17bce77bcde7bcd47bcca7bcc17bcb77bcae7bca47bc9,
        0xb7bc917bc887bc7f7bc757bc6c7bc637bc5a7bc517bc477bc3e7bc357bc2c7bc,
        0x237bc1a7bc127bc097bc007bbf77bbee7bbe67bbdd7bbd47bbcc7bbc37bbbb7b,
        0xbb27bbaa7bba17bb997bb917bb887bb807bb787bb707bb687bb607bb577bb4f7,
        0xbb477bb3f7bb387bb307bb287bb207bb187bb117bb097bb017bafa7baf27baea,
        0x7bae37badb7bad47bacd7bac57babe7bab77baaf7baa87baa17ba9a7ba937ba8,
        0xc7ba857ba7e7ba777ba707ba697ba627ba5b7ba557ba4e7ba477ba407ba3a7ba,
        0x337ba2d7ba267ba207ba197ba137ba0d7ba067ba007b9fa7b9f37b9ed7b9e77b,
        0x9e17b9db7b9d57b9cf7b9c97b9c37b9bd7b9b77b9b27b9ac7b9a67b9a07b99b7,
        0xb9957b9907b98a7b9847b97f7b97a7b9747b96f7b96a7b9647b95f7b95a7b955,
        0x7b9507b94a7b9457b9407b93b7b9367b9327b92d7b9287b9237b91e7b91a7b91,
        0x57b9107b90c7b9077b9037b8fe7b8fa7b8f57b8f17b8ec7b8e87b8e47b8e07b8,
        0xdc7b8d77b8d37b8cf7b8cb7b8c77b8c37b8bf7b8bb7b8b87b8b47b8b07b8ac7b,
        0x8a97b8a57b8a17b89e7b89a7b8977b8937b8907b88c7b8897b8867b8837b87f7,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85e7b85c7b859,
        0x7b8567b8547b8517b84f7b84c7b84a7b8477b8457b8427b8407b83e7b83c7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfe84bf684be684bcf84bb084b8984b5c84b2684aea84aa784a5e84a0e849b,
        0x88495c848fa8489384827847b784742846c88464b845ca84545844be84433843,
        0xa68431684284841f08415a840c28402983f8f83ef483e5883dbb83d1d83c7f83,
        0xbe083b4183aa283a0383964838c58382683787836e98364b835ae83511834748,
        0x33d98333e832a38320983170830d88304082faa82f1482e7f82deb82d5882cc5,
        0x82c3482ba482b1482a85829f88296b828df82854827ca82741826b982632825a,
        0xc82527824a38241f8239d8231b8229b8221b8219c8211f820a28202681faa81f,
        0x3081eb781e3e81dc781d5081cda81c6481bf081b7d81b0a81a9881a27819b681,
        0x947818d88186a817fd8179081725816ba8164f815e68157d81515814ad814468,
        0x13e08137b81316812b28124f811ec8118a81128810c7810678100880fa980f4a,
        0x80eec80e8f80e3380dd780d7b80d2080cc680c6c80c1380bba80b6280b0a80ab,
        0x380a5d80a07809b18095c80908808b4808608080d807bb8076880717806c6806,
        0x7580625805d58058680537804e88049a8044d80400803b3803678031b802cf80,
        0x2848023a801f0801a68015c80113800cb800828003a7fff37ffac7ff657ff1f7,
        0xfed97fe937fe4e7fe097fdc47fd807fd3c7fcf87fcb57fc727fc2f7fbed7fbab,
        0x7fb6a7fb287fae77faa77fa667fa267f9e77f9a77f9687f9297f8eb7f8ad7f86,
        0xf7f8317f7f47f7b77f77a7f73d7f7017f6c57f68a7f64e7f6137f5d87f59e7f5,
        0x637f5297f4ef7f4b67f47d7f4447f40b7f3d27f39a7f3627f32a7f2f37f2bb7f,
        0x2847f24d7f2177f1e07f1aa7f1747f13f7f1097f0d47f09f7f06a7f0367f0027,
        0xefcd7ef9a7ef667ef327eeff7eecc7ee997ee677ee347ee027edd07ed9e7ed6d,
        0x7ed3b7ed0a7ecd97eca87ec777ec477ec177ebe77ebb77eb877eb587eb287eaf,
        0x97eaca7ea9b7ea6d7ea3f7ea107e9e27e9b47e9877e9597e92c7e8ff7e8d27e8,
        0xa57e8787e84c7e81f7e7f37e7c77e79b7e76f7e7447e7197e6ed7e6c27e6977e,
        0x66d7e6427e6187e5ed7e5c37e5997e56f7e5467e51c7e4f37e4ca7e4a17e4787,
        0xe44f7e4267e3fe7e3d57e3ad7e3857e35d7e3357e30e7e2e67e2bf7e2987e270,
        0x7e2497e2237e1fc7e1d57e1af7e1897e1627e13c7e1167e0f17e0cb7e0a57e08,
        0x07e05b7e0367e0107dfec7dfc77dfa27df7e7df597df357df117deed7dec97de,
        0xa57de817de5e7de3a7de177ddf37ddd07ddad7dd8a7dd687dd457dd227dd007d,
        0xcde7dcbb7dc997dc777dc557dc337dc127dbf07dbcf7dbad7db8c7db6b7db4a7,
        0xdb297db087dae77dac77daa67da867da657da457da257da057d9e57d9c57d9a5,
        0x7d9867d9667d9477d9277d9087d8e97d8ca7d8ab7d88c7d86d7d84f7d8307d81,
        0x27d7f37d7d57d7b77d7997d77b7d75d7d73f7d7217d7037d6e67d6c87d6ab7d6,
        0x8e7d6707d6537d6367d6197d5fc7d5df7d5c37d5a67d58a7d56d7d5517d5347d,
        0x5187d4fc7d4e07d4c47d4a87d48d7d4717d4557d43a7d41e7d4037d3e77d3cc7,
        0xd3b17d3967d37b7d3607d3457d32b7d3107d2f57d2db7d2c07d2a67d28c7d272,
        0x7d2577d23d7d2237d2097d1f07d1d67d1bc7d1a37d1897d1707d1567d13d7d12,
        0x47d10a7d0f17d0d87d0bf7d0a67d08e7d0757d05c7d0447d02b7d0137cffa7cf,
        0xe27cfca7cfb17cf997cf817cf697cf517cf3a7cf227cf0a7cef27cedb7cec37c,
        0xeac7ce947ce7d7ce667ce4f7ce387ce217ce0a7cdf37cddc7cdc57cdae7cd987,
        0xcd817cd6b7cd547cd3e7cd277cd117ccfb7cce57cccf7ccb87cca37cc8d7cc77,
        0x7cc617cc4b7cc367cc207cc0a7cbf57cbe07cbca7cbb57cba07cb8a7cb757cb6,
        0x07cb4b7cb367cb217cb0d7caf87cae37cace7caba7caa57ca917ca7c7ca687ca,
        0x547ca3f7ca2b7ca177ca037c9ef7c9db7c9c77c9b37c99f7c98c7c9787c9647c,
        0x9517c93d7c92a7c9167c9037c8f07c8dc7c8c97c8b67c8a37c8907c87d7c86a7,
        0xc8577c8447c8317c81f7c80c7c7f97c7e77c7d47c7c27c7af7c79d7c78b7c779,
        0x7c7667c7547c7427c7307c71e7c70c7c6fa7c6e87c6d77c6c57c6b37c6a17c69,
        0x07c67e7c66d7c65b7c64a7c6397c6277c6167c6057c5f47c5e37c5d27c5c17c5,
        0xb07c59f7c58e7c57d7c56c7c55c7c54b7c53a7c52a7c5197c5097c4f87c4e87c,
        0x4d87c4c77c4b77c4a77c4977c4877c4777c4677c4577c4477c4377c4277c4177,
        0xc4087c3f87c3e87c3d97c3c97c3ba7c3aa7c39b7c38b7c37c7c36d7c35e7c34e,
        0x7c33f7c3307c3217c3127c3037c2f47c2e57c2d77c2c87c2b97c2aa7c29c7c28,
        0xd7c27f7c2707c2627c2537c2457c2377c2287c21a7c20c7c1fe7c1f07c1e17c1,
        0xd37c1c57c1b77c1aa7c19c7c18e7c1807c1727c1657c1577c1497c13c7c12e7c,
        0x1217c1137c1067c0f97c0eb7c0de7c0d17c0c47c0b77c0a97c09c7c08f7c0827,
        0xc0757c0697c05c7c04f7c0427c0357c0297c01c7c00f7c0037bff67bfea7bfdd,
        0x7bfd17bfc57bfb87bfac7bfa07bf947bf877bf7b7bf6f7bf637bf577bf4b7bf3,
        0xf7bf337bf287bf1c7bf107bf047bef97beed7bee17bed67beca7bebf7beb37be,
        0xa87be9d7be917be867be7b7be707be647be597be4e7be437be387be2d7be227b,
        0xe177be0d7be027bdf77bdec7bde27bdd77bdcc7bdc27bdb77bdad7bda27bd987,
        0xbd8d7bd837bd797bd6e7bd647bd5a7bd507bd467bd3c7bd327bd287bd1e7bd14,
        0x7bd0a7bd007bcf67bcec7bce37bcd97bccf7bcc67bcbc7bcb27bca97bca07bc9,
        0x67bc8d7bc837bc7a7bc717bc677bc5e7bc557bc4c7bc437bc3a7bc317bc287bc,
        0x1f7bc167bc0d7bc047bbfb7bbf37bbea7bbe17bbd97bbd07bbc77bbbf7bbb67b,
        0xbae7bba67bb9d7bb957bb8d7bb847bb7c7bb747bb6c7bb647bb5b7bb537bb4b7,
        0xbb437bb3c7bb347bb2c7bb247bb1c7bb147bb0d7bb057bafd7baf67baee7bae7,
        0x7badf7bad87bad07bac97bac27baba7bab37baac7baa57ba9d7ba967ba8f7ba8,
        0x87ba817ba7a7ba737ba6c7ba667ba5f7ba587ba517ba4a7ba447ba3d7ba377ba,
        0x307ba297ba237ba1c7ba167ba107ba097ba037b9fd7b9f77b9f07b9ea7b9e47b,
        0x9de7b9d87b9d27b9cc7b9c67b9c07b9ba7b9b47b9af7b9a97b9a37b99e7b9987,
        0xb9927b98d7b9877b9827b97c7b9777b9727b96c7b9677b9627b95c7b9577b952,
        0x7b94d7b9487b9437b93e7b9397b9347b92f7b92a7b9257b9217b91c7b9177b91,
        0x37b90e7b9097b9057b9007b8fc7b8f77b8f37b8ef7b8ea7b8e67b8e27b8de7b8,
        0xd97b8d57b8d17b8cd7b8c97b8c57b8c17b8bd7b8b97b8b67b8b27b8ae7b8aa7b,
        0x8a77b8a37b8a07b89c7b8987b8957b8927b88e7b88b7b8877b8847b8817b87e7,
        0xb87b7b8777b8747b8717b86e7b86b7b8687b8667b8637b8607b85d7b85a7b858,
        0x7b8557b8527b8507b84d7b84b7b8487b8467b8447b8417b83f7b83d7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b8197b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 243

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
        checkHeight grid (reachTick 206 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P243
