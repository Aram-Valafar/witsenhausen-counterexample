import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bde86b7986ad5869f5868e1867a386638864b2863118615c85f9885dc,
        0xd85bfb85a26858508567d854ae852e58512284f6484dae84c0184a5c848bd847,
        0x278459a84415842978412183fb383e4d83cee83b9583a45838fa837b68367983,
        0x54183411832e5831bf8309e82f8382e6d82d5c82c4f82b4882a44829458284a8,
        0x2754826618257382488823a1822bd821dc821008202681f5081e7c81dac81cde,
        0x81c1481b4c81a87819c481904818478178c816d38161d81569814b7814088135,
        0xa812af812058115e810b88101580f7380ed380e3580d9880cfe80c6480bcd80b,
        0x3780aa380a108097f808ef80860807d380748806be80635805ad80527804a280,
        0x41e8039c8031a8029a8021b8019d80120800a58002a7ffb17ff387fec17fe4a7,
        0xfdd57fd607fced7fc7a7fc097fb987fb287fab97fa4b7f9de7f9717f9067f89b,
        0x7f8317f7c87f7607f6f97f6927f62c7f5c77f5627f4fe7f49b7f4397f3d77f37,
        0x67f3167f2b67f2577f1f97f19c7f13e7f0e27f0867f02b7efd17ef777ef1d7ee,
        0xc47ee6c7ee147edbd7ed677ed117ecbb7ec667ec127ebbe7eb6b7eb187eac67e,
        0xa747ea227e9d17e9817e9317e8e27e8937e8447e7f67e7a97e75b7e70f7e6c27,
        0xe6767e62b7e5e07e5957e54b7e5017e4b87e46f7e4277e3de7e3977e34f7e308,
        0x7e2c27e27b7e2357e1f07e1ab7e1667e1217e0dd7e09a7e0567e0137dfd07df8,
        0xe7df4c7df0a7dec97de887de477de077ddc77dd877dd477dd087dcc97dc8b7dc,
        0x4c7dc0e7dbd17db937db567db197dadd7daa17da657da297d9ee7d9b37d9787d,
        0x93d7d9037d8c97d88f7d8557d81c7d7e37d7aa7d7727d7397d7017d6ca7d6927,
        0xd65b7d6247d5ed7d5b67d5807d54a7d5147d4de7d4a97d4747d43f7d40a7d3d6,
        0x7d3a17d36d7d3397d3067d2d27d29f7d26c7d2397d2077d1d47d1a27d1707d13,
        0xe7d10d7d0db7d0aa7d0797d0487d0187cfe77cfb77cf877cf577cf287cef87ce,
        0xc97ce9a7ce6b7ce3c7ce0d7cddf7cdb17cd837cd557cd277ccfa7cccd7cc9f7c,
        0xc727cc467cc197cbec7cbc07cb947cb687cb3c7cb107cae57caba7ca8e7ca637,
        0xca387ca0e7c9e37c9b97c98e7c9647c93a7c9117c8e77c8bd7c8947c86b7c842,
        0x7c8197c7f07c7c77c79f7c7777c74e7c7267c6fe7c6d77c6af7c6877c6607c63,
        0x97c6127c5eb7c5c47c59d7c5777c5507c52a7c5047c4de7c4b87c4927c46c7c4,
        0x477c4217c3fc7c3d77c3b27c38d7c3687c3437c31f7c2fa7c2d67c2b27c28e7c,
        0x26a7c2467c2227c1fe7c1db7c1b87c1947c1717c14e7c12b7c1087c0e67c0c37,
        0xc0a17c07e7c05c7c03a7c0187bff67bfd47bfb27bf917bf6f7bf4e7bf2d7bf0b,
        0x7beea7bec97bea87be887be677be467be267be067bde57bdc57bda57bd857bd6,
        0x57bd467bd267bd067bce77bcc77bca87bc897bc6a7bc4b7bc2c7bc0d7bbef7bb,
        0xd07bbb17bb937bb757bb567bb387bb1a7bafc7bade7bac17baa37ba857ba687b,
        0xa4a7ba2d7ba107b9f27b9d57b9b87b99b7b97f7b9627b9457b9297b90c7b8f07,
        0xb8d37b8b77b89b7b87f7b8637b8477b82b7b8107b7f47b7d87b7bd7b7a17b786,
        0x7b76b7b7507b7347b7197b6ff7b6e47b6c97b6ae7b6947b6797b65f7b6447b62,
        0xa7b6107b5f57b5db7b5c17b5a77b58d7b5747b55a7b5407b5277b50d7b4f47b4,
        0xda7b4c17b4a87b48f7b4767b45d7b4447b42b7b4127b3fa7b3e17b3c87b3b07b,
        0x3977b37f7b3677b34f7b3367b31e7b3067b2ee7b2d67b2bf7b2a77b28f7b2787,
        0xb2607b2497b2317b21a7b2037b1eb7b1d47b1bd7b1a67b18f7b1787b1617b14b,
        0x7b1347b11d7b1077b0f07b0da7b0c47b0ad7b0977b0817b06b7b0557b03f7b02,
        0x97b0137affd7afe77afd27afbc7afa67af917af7b7af667af517af3b7af267af,
        0x117aefc7aee77aed27aebd7aea87ae947ae7f7ae6a7ae557ae417ae2c7ae187a,
        0xe047adef7addb7adc77adb37ad9f7ad8a7ad777ad637ad4f7ad3b7ad277ad137,
        0xad007acec7acd97acc57acb27ac9e7ac8b7ac787ac657ac517ac3e7ac2b7ac18,
        0x7ac057abf27abe07abcd7abba7aba77ab957ab827ab707ab5d7ab4b7ab387ab2,
        0x67ab147ab027aaf07aade7aacb7aab97aaa87aa967aa847aa727aa607aa4f7aa,
        0x3d7aa2b7aa1a7aa087a9f77a9e67a9d47a9c37a9b27a9a17a98f7a97e7a96d7a,
        0x95c7a94b7a93a7a92a7a9197a9087a8f77a8e77a8d67a8c67a8b57a8a57a8947,
        0xa8847a8747a8637a8537a8437a8337a8237a8137a8037a7f37a7e37a7d37a7c3,
        0x7a7b47a7a47a7947a7857a7757a7667a7567a7477a7377a7287a7197a70a7a6f,
        0xa7a6eb7a6dc7a6cd7a6be7a6af7a6a07a6927a6837a6747a6657a6577a6487a6,
        0x397a62b7a61c7a60e7a5ff7a5f17a5e37a5d47a5c67a5b87a5aa7a59c7a58e7a,
        0x5807a5727a5647a5567a5487a53a7a52d7a51f7a5117a5047a4f67a4e87a4db7,
        0xa4cd7a4c07a4b37a4a57a4987a48b7a47e7a4717a4637a4567a4497a43c7a42f,
        0x7a4237a4167a4097a3fc7a3ef7a3e37a3d67a3c97a3bd7a3b07a3a47a3977a38,
        0xb7a37f7a3727a3667a35a7a34e7a3427a3367a3297a31d7a3117a3067a2fa7a2,
        0xee7a2e27a2d67a2ca7a2bf7a2b37a2a87a29c7a2907a2857a27a7a26e7a2637a,
        0x2577a24c7a2417a2367a22b7a21f7a2147a2097a1fe7a1f37a1e87a1de7a1d37,
        0xa1c87a1bd7a1b27a1a87a19d7a1927a1887a17d7a1737a1697a15e7a1547a149,
        0x7a13f7a1357a12b7a1217a1167a10c7a1027a0f87a0ee7a0e47a0da7a0d17a0c,
        0x77a0bd7a0b37a0aa7a0a07a0967a08d7a0837a07a7a0707a0677a05e7a0547a0,
        0x4b7a0427a0387a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79,
        0xfd679fcd79fc479fbb79fb379faa79fa279f9979f9179f8879f8079f7779f6f7,
        0x9f6779f5e79f5679f4e79f4679f3e79f3679f2e79f2679f1e79f1679f0e79f06,
        0x79efe79ef779eef79ee779ee079ed879ed179ec979ec279eba79eb379eab79ea,
        0x479e9d79e9579e8e79e8779e8079e7979e7279e6b79e6479e5d79e5679e4f79e,
        0x4879e4179e3b79e3479e2d79e2779e2079e1a79e1379e0d79e0679e0079df979,
        0xdf379ded79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa7,
        0x9da479d9e79d9979d9379d8d79d8879d8279d7d79d7779d7279d6c79d6779d61,
        0x79d5c79d5779d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1679d1179d0c79d0879d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379ccf79cca79cc679cc279cbe79cba79cb779cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7e79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5a79c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bef86bac86b2786a648696a86840866eb86572863de862338607685eae85ce,
        0x085b0c859378576385592853c6852008503f84e8584cd584b2b84989847ef846,
        0x5e844d584353841da8406883efd83d9b83c3f83aeb8399e8385683716835dc83,
        0x4a783379832508312d8300f82ef782de382cd482bca82ac5829c4828c7827ce8,
        0x26da825e9824fc824138232e8224c8216d8209281fba81ee581e1381d4481c78,
        0x81baf81ae981a2581964818a5817e98172f81678815c3815108145f813b08130,
        0x481259811b18110b8106680fc380f2380e8380de680d4b80cb180c1880b8280a,
        0xed80a59809c780936808a78081a8078d8070280679805f18056a804e48046080,
        0x3dd8035b802da8025a801dc8015e800e2800677ffed7ff747fefc7fe857fe0f7,
        0xfd9a7fd267fcb37fc417fbd07fb607faf07fa827fa147f9a77f93b7f8d07f866,
        0x7f7fd7f7947f72c7f6c57f65f7f5f97f5947f5307f4cd7f46a7f4087f3a77f34,
        0x67f2e67f2877f2287f1ca7f16d7f1107f0b47f0597effe7efa37ef4a7eef17ee,
        0x987ee407ede97ed927ed3c7ece67ec917ec3c7ebe87eb947eb417eaef7ea9d7e,
        0xa4b7e9fa7e9a97e9597e9097e8ba7e86b7e81d7e7cf7e7827e7357e6e87e69c7,
        0xe6517e6057e5bb7e5707e5267e4dd7e4947e44b7e4027e3ba7e3737e32c7e2e5,
        0x7e29e7e2587e2137e1cd7e1887e1447e0ff7e0bb7e0787e0357dff27dfaf7df6,
        0xd7df2b7dee97dea87de677de277dde77dda77dd677dd287dce97dcaa7dc6b7dc,
        0x2d7dbf07dbb27db757db387dafb7dabf7da837da477da0b7d9d07d9957d95a7d,
        0x9207d8e67d8ac7d8727d8397d8007d7c77d78e7d7567d71d7d6e67d6ae7d6767,
        0xd63f7d6087d5d27d59b7d5657d52f7d4f97d4c47d48e7d4597d4247d3f07d3bb,
        0x7d3877d3537d3207d2ec7d2b97d2867d2537d2207d1ed7d1bb7d1897d1577d12,
        0x57d0f47d0c37d0927d0617d0307cfff7cfcf7cf9f7cf6f7cf3f7cf107cee07ce,
        0xb17ce827ce537ce257cdf67cdc87cd9a7cd6c7cd3e7cd117cce37ccb67cc897c,
        0xc5c7cc2f7cc037cbd67cbaa7cb7e7cb527cb267cafb7cacf7caa47ca797ca4e7,
        0xca237c9f87c9ce7c9a47c9797c94f7c9257c8fc7c8d27c8a97c87f7c8567c82d,
        0x7c8047c7dc7c7b37c78b7c7627c73a7c7127c6ea7c6c37c69b7c6747c64c7c62,
        0x57c5fe7c5d77c5b07c58a7c5637c53d7c5177c4f17c4cb7c4a57c47f7c4597c4,
        0x347c40e7c3e97c3c47c39f7c37a7c3567c3317c30c7c2e87c2c47c2a07c27c7c,
        0x2587c2347c2107c1ed7c1c97c1a67c1837c1607c13d7c11a7c0f77c0d47c0b27,
        0xc08f7c06d7c04b7c0297c0077bfe57bfc37bfa27bf807bf5f7bf3d7bf1c7befb,
        0x7beda7beb97be987be777be577be367be167bdf67bdd57bdb57bd957bd757bd5,
        0x57bd367bd167bcf77bcd77bcb87bc997bc797bc5a7bc3b7bc1d7bbfe7bbdf7bb,
        0xc17bba27bb847bb657bb477bb297bb0b7baed7bacf7bab27ba947ba767ba597b,
        0xa3c7ba1e7ba017b9e47b9c77b9aa7b98d7b9707b9547b9377b91a7b8fe7b8e27,
        0xb8c57b8a97b88d7b8717b8557b8397b81d7b8027b7e67b7cb7b7af7b7947b778,
        0x7b75d7b7427b7277b70c7b6f17b6d67b6bc7b6a17b6867b66c7b6517b6377b61,
        0xd7b6027b5e87b5ce7b5b47b59a7b5817b5677b54d7b5347b51a7b5017b4e77b4,
        0xce7b4b57b49b7b4827b4697b4507b4377b41f7b4067b3ed7b3d57b3bc7b3a47b,
        0x38b7b3737b35b7b3427b32a7b3127b2fa7b2e27b2cb7b2b37b29b7b2837b26c7,
        0xb2547b23d7b2267b20e7b1f77b1e07b1c97b1b27b19b7b1847b16d7b1567b13f,
        0x7b1297b1127b0fc7b0e57b0cf7b0b87b0a27b08c7b0767b0607b04a7b0347b01,
        0xe7b0087aff27afdc7afc77afb17af9c7af867af717af5b7af467af317af1c7af,
        0x077aef27aedd7aec87aeb37ae9e7ae897ae747ae607ae4b7ae377ae227ae0e7a,
        0xdf97ade57add17adbd7ada97ad957ad807ad6d7ad597ad457ad317ad1d7ad0a7,
        0xacf67ace27accf7acbb7aca87ac957ac817ac6e7ac5b7ac487ac357ac227ac0f,
        0x7abfc7abe97abd67abc37abb17ab9e7ab8c7ab797ab667ab547ab427ab2f7ab1,
        0xd7ab0b7aaf97aae77aad47aac27aab07aa9f7aa8d7aa7b7aa697aa577aa467aa,
        0x347aa237aa117aa007a9ee7a9dd7a9cc7a9ba7a9a97a9987a9877a9767a9657a,
        0x9547a9437a9327a9217a9107a9007a8ef7a8de7a8ce7a8bd7a8ad7a89c7a88c7,
        0xa87c7a86b7a85b7a84b7a83b7a82b7a81b7a80b7a7fb7a7eb7a7db7a7cb7a7bc,
        0x7a7ac7a79c7a78d7a77d7a76d7a75e7a74f7a73f7a7307a7217a7117a7027a6f,
        0x37a6e47a6d57a6c67a6b77a6a87a6997a68a7a67b7a66d7a65e7a64f7a6417a6,
        0x327a6237a6157a6077a5f87a5ea7a5dc7a5cd7a5bf7a5b17a5a37a5957a5877a,
        0x5797a56b7a55d7a54f7a5417a5337a5267a5187a50a7a4fd7a4ef7a4e27a4d47,
        0xa4c77a4b97a4ac7a49f7a4917a4847a4777a46a7a45d7a4507a4437a4367a429,
        0x7a41c7a40f7a4027a3f67a3e97a3dc7a3d07a3c37a3b77a3aa7a39e7a3917a38,
        0x57a3797a36c7a3607a3547a3487a33c7a32f7a3237a3177a30b7a3007a2f47a2,
        0xe87a2dc7a2d07a2c57a2b97a2ad7a2a27a2967a28b7a27f7a2747a2687a25d7a,
        0x2527a2477a23b7a2307a2257a21a7a20f7a2047a1f97a1ee7a1e37a1d87a1cd7,
        0xa1c37a1b87a1ad7a1a27a1987a18d7a1837a1787a16e7a1637a1597a14f7a144,
        0x7a13a7a1307a1267a11b7a1117a1077a0fd7a0f37a0e97a0df7a0d67a0cc7a0c,
        0x27a0b87a0ae7a0a57a09b7a0927a0887a07f7a0757a06c7a0627a0597a0507a0,
        0x467a03d7a0347a02b7a0227a0187a00f7a00679ffd79ff579fec79fe379fda79,
        0xfd179fc879fc079fb779fae79fa679f9d79f9579f8c79f8479f7c79f7379f6b7,
        0x9f6379f5a79f5279f4a79f4279f3a79f3279f2a79f2279f1a79f1279f0a79f02,
        0x79efb79ef379eeb79ee479edc79ed479ecd79ec579ebe79eb679eaf79ea879ea,
        0x079e9979e9279e8b79e8379e7c79e7579e6e79e6779e6079e5979e5279e4c79e,
        0x4579e3e79e3779e3179e2a79e2379e1d79e1679e1079e0979e0379dfc79df679,
        0xdf079dea79de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da179d9c79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5f,
        0x79d5979d5479d4f79d4a79d4579d3f79d3a79d3579d3079d2b79d2679d2279d1,
        0xd79d1879d1379d0f79d0a79d0579d0179cfc79cf879cf379cef79cea79ce679c,
        0xe279cdd79cd979cd579cd179ccd79cc879cc479cc079cbc79cb879cb579cb179,
        0xcad79ca979ca579ca279c9e79c9b79c9779c9379c9079c8d79c8979c8679c827,
        0x9c7f79c7c79c7979c7679c7279c6f79c6c79c6979c6679c6379c6179c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4979c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 251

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
        checkHeight grid (reachTick 199 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P251
