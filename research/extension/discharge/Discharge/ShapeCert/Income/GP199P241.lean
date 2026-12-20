import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843f9843e3843bf8438c8434c84300842a58423f841cd84150840c88403,
        0x783f9c83ef983e4e83d9d83ce583c2883b6583a9e839d283904838338375e836,
        0x88835b1834d7833fd83322832478316c8309182fb682edc82e0182d2882c5082,
        0xb7982aa4829cf828fb8282a8275a8268b825bd824f2824288235f82299821d48,
        0x21118204f81f9081ed281e1681d5b81ca281bec81b3681a83819d18192181873,
        0x817c68171b81671815c9815238147e813db8133981299811fb8115d810c28102,
        0x780f8e80ef780e6180dcc80d3980ca780c1680b8780af980a6c809e080956808,
        0xcd80845807be80738806b480630805ae8052d804ad8042d803af80332802b680,
        0x23b801c180148800d0800597ffe37ff6e7fef97fe867fe137fda27fd317fcc17,
        0xfc527fbe37fb767fb097fa9d7fa327f9c87f95e7f8f57f88d7f8267f7bf7f759,
        0x7f6f47f6907f62c7f5c97f5667f5057f4a47f4437f3e37f3847f3267f2c87f26,
        0xa7f20e7f1b27f1567f0fb7f0a17f0477efee7ef957ef3d7eee67ee8f7ee387ed,
        0xe27ed8d7ed387ece37ec8f7ec3c7ebe97eb977eb457eaf37eaa27ea527ea027e,
        0x9b27e9637e9147e8c67e8787e82b7e7de7e7917e7457e6fa7e6ae7e6647e6197,
        0xe5cf7e5857e53c7e4f37e4ab7e4637e41b7e3d47e38d7e3467e3007e2ba7e275,
        0x7e2307e1eb7e1a67e1627e11e7e0db7e0987e0557e0137dfd17df8f7df4e7df0,
        0xc7decc7de8b7de4b7de0b7ddcc7dd8c7dd4d7dd0f7dcd07dc927dc547dc177db,
        0xda7db9d7db607db247dae87daac7da707da357d9fa7d9bf7d9857d94b7d9117d,
        0x8d77d89e7d8647d82c7d7f37d7ba7d7827d74a7d7137d6db7d6a47d66d7d6367,
        0xd6007d5c97d5937d55d7d5287d4f27d4bd7d4887d4547d41f7d3eb7d3b77d383,
        0x7d34f7d31c7d2e97d2b67d2837d2507d21e7d1ec7d1ba7d1887d1567d1257d0f,
        0x47d0c37d0927d0617d0317d0017cfd17cfa17cf717cf417cf127cee37ceb47ce,
        0x857ce577ce287cdfa7cdcc7cd9e7cd707cd437cd157cce87ccbb7cc8e7cc627c,
        0xc357cc097cbdc7cbb07cb847cb597cb2d7cb027cad67caab7ca807ca567ca2b7,
        0xca007c9d67c9ac7c9827c9587c92e7c9057c8db7c8b27c8897c8607c8377c80e,
        0x7c7e67c7bd7c7957c76d7c7457c71d7c6f57c6ce7c6a67c67f7c6587c6317c60,
        0xa7c5e37c5bc7c5967c56f7c5497c5237c4fd7c4d77c4b17c48b7c4667c4417c4,
        0x1b7c3f67c3d17c3ac7c3877c3637c33e7c31a7c2f67c2d17c2ad7c2897c2667c,
        0x2427c21e7c1fb7c1d77c1b47c1917c16e7c14b7c1287c1067c0e37c0c17c09e7,
        0xc07c7c05a7c0387c0167bff47bfd27bfb17bf8f7bf6e7bf4d7bf2b7bf0a7bee9,
        0x7bec97bea87be877be677be467be267be057bde57bdc57bda57bd857bd667bd4,
        0x67bd267bd077bce87bcc87bca97bc8a7bc6b7bc4c7bc2d7bc0f7bbf07bbd17bb,
        0xb37bb957bb767bb587bb3a7bb1c7bafe7bae07bac37baa57ba887ba6a7ba4d7b,
        0xa2f7ba127b9f57b9d87b9bb7b99e7b9827b9657b9487b92c7b90f7b8f37b8d77,
        0xb8bb7b89f7b8827b8677b84b7b82f7b8137b7f87b7dc7b7c17b7a57b78a7b76f,
        0x7b7547b7397b71e7b7037b6e87b6cd7b6b37b6987b67e7b6637b6497b62f7b61,
        0x47b5fa7b5e07b5c67b5ac7b5927b5797b55f7b5457b52c7b5127b4f97b4e07b4,
        0xc77b4ad7b4947b47b7b4627b4497b4317b4187b3ff7b3e77b3ce7b3b67b39d7b,
        0x3857b36d7b3547b33c7b3247b30c7b2f47b2dd7b2c57b2ad7b2957b27e7b2667,
        0xb24f7b2387b2207b2097b1f27b1db7b1c47b1ad7b1967b17f7b1687b1517b13b,
        0x7b1247b10e7b0f77b0e17b0ca7b0b47b09e7b0887b0727b05c7b0467b0307b01,
        0xa7b0047afee7afd97afc37afae7af987af837af6d7af587af437af2e7af187af,
        0x037aeee7aed97aec57aeb07ae9b7ae867ae727ae5d7ae487ae347ae207ae0b7a,
        0xdf77ade37adce7adba7ada67ad927ad7e7ad6a7ad567ad437ad2f7ad1b7ad087,
        0xacf47ace07accd7acba7aca67ac937ac807ac6c7ac597ac467ac337ac207ac0d,
        0x7abfa7abe87abd57abc27abaf7ab9d7ab8a7ab787ab657ab537ab417ab2e7ab1,
        0xc7ab0a7aaf87aae67aad47aac27aab07aa9e7aa8c7aa7a7aa687aa577aa457aa,
        0x347aa227aa107a9ff7a9ee7a9dc7a9cb7a9ba7a9a97a9987a9867a9757a9647a,
        0x9547a9437a9327a9217a9107a9007a8ef7a8de7a8ce7a8bd7a8ad7a89d7a88c7,
        0xa87c7a86c7a85b7a84b7a83b7a82b7a81b7a80b7a7fb7a7eb7a7db7a7cc7a7bc,
        0x7a7ac7a79d7a78d7a77d7a76e7a75e7a74f7a7407a7307a7217a7127a7037a6f,
        0x47a6e57a6d57a6c67a6b87a6a97a69a7a68b7a67c7a66d7a65f7a6507a6427a6,
        0x337a6247a6167a6087a5f97a5eb7a5dd7a5ce7a5c07a5b27a5a47a5967a5887a,
        0x57a7a56c7a55e7a5507a5427a5357a5277a5197a50c7a4fe7a4f07a4e37a4d67,
        0xa4c87a4bb7a4ad7a4a07a4937a4867a4797a46b7a45e7a4517a4447a4377a42b,
        0x7a41e7a4117a4047a3f77a3eb7a3de7a3d17a3c57a3b87a3ac7a39f7a3937a38,
        0x77a37a7a36e7a3627a3567a3497a33d7a3317a3257a3197a30d7a3017a2f67a2,
        0xea7a2de7a2d27a2c67a2bb7a2af7a2a47a2987a28d7a2817a2767a26a7a25f7a,
        0x2547a2487a23d7a2327a2277a21c7a2117a2067a1fb7a1f07a1e57a1da7a1cf7,
        0xa1c57a1ba7a1af7a1a47a19a7a18f7a1857a17a7a1707a1657a15b7a1517a146,
        0x7a13c7a1327a1287a11e7a1147a1097a0ff7a0f57a0ec7a0e27a0d87a0ce7a0c,
        0x47a0ba7a0b17a0a77a09d7a0947a08a7a0817a0777a06e7a0647a05b7a0527a0,
        0x487a03f7a0367a02d7a0247a01b7a0127a0097a00079ff779fee79fe579fdc79,
        0xfd379fcb79fc279fb979fb179fa879fa079f9779f8f79f8679f7e79f7579f6d7,
        0x9f6579f5d79f5479f4c79f4479f3c79f3479f2c79f2479f1c79f1479f0c79f05,
        0x79efd79ef579eed79ee679ede79ed779ecf79ec779ec079eb979eb179eaa79ea,
        0x379e9b79e9479e8d79e8679e7f79e7779e7079e6979e6279e5c79e5579e4e79e,
        0x4779e4079e3979e3379e2c79e2579e1f79e1879e1279e0b79e0579dff79df879,
        0xdf279dec79de579ddf79dd979dd379dcd79dc779dc179dbb79db579daf79da97,
        0x9da379d9e79d9879d9279d8c79d8779d8179d7c79d7679d7179d6b79d6679d61,
        0x79d5b79d5679d5179d4c79d4679d4179d3c79d3779d3279d2d79d2879d2379d1,
        0xf79d1a79d1579d1079d0c79d0779d0279cfe79cf979cf579cf079cec79ce879c,
        0xe379cdf79cdb79cd679cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcae79cab79ca779ca379ca079c9c79c9879c9579c9179c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fc843ee843d1843a58436c84326842d284272842068418e8410b8407f83fe,
        0x983f4a83ea383df583d4083c8683bc683b0183a378396b8389b837c8836f3836,
        0x1c835438346a8338f832b4831d9830fd8302282f4882e6e82d9482cbc82be482,
        0xb0e82a388296482892827c1826f182623825578248c823c3822fb82236821728,
        0x20af81fef81f3081e7381db881cfe81c4681b9081adc81a2a81979818c98181c,
        0x81770816c58161d81576814d08142c8138a812e981249811ac8110f8107480fd,
        0xb80f4280eac80e1680d8280cf080c5e80bce80b4080ab280a268099b80911808,
        0x88808018077b806f680672805ef8056d804ec8046d803ee80371802f48027980,
        0x1fe801858010c800948001e7ffa87ff337febf7fe4c7fdda7fd697fcf87fc897,
        0xfc1a7fbac7fb3f7fad37fa677f9fd7f9937f92a7f8c17f8597f7f27f78c7f727,
        0x7f6c27f65e7f5fa7f5987f5357f4d47f4737f4137f3b47f3557f2f77f2997f23,
        0xc7f1e07f1847f1297f0ce7f0747f01a7efc17ef697ef117eeba7ee637ee0d7ed,
        0xb77ed627ed0d7ecb97ec667ec127ebc07eb6e7eb1c7eacb7ea7a7ea2a7e9da7e,
        0x98a7e93c7e8ed7e89f7e8517e8047e7b87e76b7e71f7e6d47e6897e63e7e5f47,
        0xe5aa7e5617e5187e4cf7e4877e43f7e3f77e3b07e3697e3237e2dd7e2977e252,
        0x7e20d7e1c87e1847e1407e0fd7e0b97e0777e0347dff27dfb07df6e7df2d7dee,
        0xc7deab7de6b7de2b7ddeb7ddac7dd6d7dd2e7dcef7dcb17dc737dc367dbf87db,
        0xbb7db7e7db427db067daca7da8e7da537da187d9dd7d9a27d9687d92e7d8f47d,
        0x8ba7d8817d8487d80f7d7d77d79e7d7667d72e7d6f77d6bf7d6887d6517d61b7,
        0xd5e47d5ae7d5787d5437d50d7d4d87d4a37d46e7d4397d4057d3d17d39d7d369,
        0x7d3367d3027d2cf7d29c7d26a7d2377d2057d1d37d1a17d16f7d13e7d10c7d0d,
        0xb7d0aa7d07a7d0497d0197cfe87cfb97cf897cf597cf2a7cefb7cecb7ce9d7ce,
        0x6e7ce3f7ce117cde37cdb57cd877cd597cd2c7ccff7ccd27cca57cc787cc4b7c,
        0xc1f7cbf27cbc67cb9a7cb6f7cb437cb177caec7cac17ca967ca6b7ca407ca167,
        0xc9eb7c9c17c9977c96d7c9437c9197c8f07c8c77c89d7c8747c84b7c8237c7fa,
        0x7c7d17c7a97c7817c7597c7317c7097c6e17c6ba7c6927c66b7c6447c61d7c5f,
        0x67c5cf7c5a97c5827c55c7c5367c5107c4ea7c4c47c49e7c4797c4537c42e7c4,
        0x097c3e47c3bf7c39a7c3757c3517c32c7c3087c2e37c2bf7c29b7c2777c2547c,
        0x2307c20d7c1e97c1c67c1a37c1807c15d7c13a7c1177c0f47c0d27c0af7c08d7,
        0xc06b7c0497c0277c0057bfe37bfc27bfa07bf7f7bf5d7bf3c7bf1b7befa7bed9,
        0x7beb87be977be777be567be367be167bdf57bdd57bdb57bd957bd767bd567bd3,
        0x67bd177bcf77bcd87bcb97bc9a7bc7a7bc5c7bc3d7bc1e7bbff7bbe17bbc27bb,
        0xa47bb857bb677bb497bb2b7bb0d7baef7bad27bab47ba967ba797ba5b7ba3e7b,
        0xa217ba047b9e77b9ca7b9ad7b9907b9737b9577b93a7b91e7b9017b8e57b8c97,
        0xb8ad7b8907b8757b8597b83d7b8217b8057b7ea7b7ce7b7b37b7987b77c7b761,
        0x7b7467b72b7b7107b6f57b6db7b6c07b6a57b68b7b6707b6567b63c7b6217b60,
        0x77b5ed7b5d37b5b97b59f7b5867b56c7b5527b5397b51f7b5067b4ec7b4d37b4,
        0xba7b4a17b4887b46f7b4567b43d7b4247b40c7b3f37b3da7b3c27b3a97b3917b,
        0x3797b3617b3487b3307b3187b3007b2e97b2d17b2b97b2a17b28a7b2727b25b7,
        0xb2437b22c7b2157b1fd7b1e67b1cf7b1b87b1a17b18a7b1747b15d7b1467b12f,
        0x7b1197b1027b0ec7b0d67b0bf7b0a97b0937b07d7b0677b0517b03b7b0257b00,
        0xf7aff97afe47afce7afb87afa37af8d7af787af637af4d7af387af237af0e7ae,
        0xf97aee47aecf7aeba7aea57ae917ae7c7ae677ae537ae3e7ae2a7ae157ae017a,
        0xded7add87adc47adb07ad9c7ad887ad747ad607ad4c7ad397ad257ad117acfe7,
        0xacea7acd77acc37acb07ac9d7ac897ac767ac637ac507ac3d7ac2a7ac177ac04,
        0x7abf17abde7abcb7abb97aba67ab937ab817ab6e7ab5c7ab4a7ab377ab257ab1,
        0x37ab017aaef7aadd7aacb7aab97aaa77aa957aa837aa717aa607aa4e7aa3c7aa,
        0x2b7aa197aa087a9f67a9e57a9d47a9c27a9b17a9a07a98f7a97e7a96d7a95c7a,
        0x94b7a93a7a9297a9197a9087a8f77a8e77a8d67a8c67a8b57a8a57a8947a8847,
        0xa8747a8637a8537a8437a8337a8237a8137a8037a7f37a7e37a7d47a7c47a7b4,
        0x7a7a47a7957a7857a7767a7667a7577a7477a7387a7297a71a7a70a7a6fb7a6e,
        0xc7a6dd7a6ce7a6bf7a6b07a6a17a6927a6847a6757a6667a6577a6497a63a7a6,
        0x2c7a61d7a60f7a6007a5f27a5e47a5d57a5c77a5b97a5ab7a59d7a58f7a5817a,
        0x5737a5657a5577a5497a53c7a52e7a5207a5127a5057a4f77a4ea7a4dc7a4cf7,
        0xa4c17a4b47a4a77a49a7a48c7a47f7a4727a4657a4587a44b7a43e7a4317a424,
        0x7a4177a40a7a3fe7a3f17a3e47a3d87a3cb7a3bf7a3b27a3a67a3997a38d7a38,
        0x07a3747a3687a35c7a3507a3437a3377a32b7a31f7a3137a3077a2fb7a2f07a2,
        0xe47a2d87a2cc7a2c17a2b57a2a97a29e7a2927a2877a27b7a2707a2657a2597a,
        0x24e7a2437a2387a22d7a2217a2167a20b7a2007a1f57a1ea7a1e07a1d57a1ca7,
        0xa1bf7a1b47a1aa7a19f7a1957a18a7a1807a1757a16b7a1607a1567a14c7a141,
        0x7a1377a12d7a1237a1197a10e7a1047a0fa7a0f07a0e77a0dd7a0d37a0c97a0b,
        0xf7a0b67a0ac7a0a27a0997a08f7a0857a07c7a0737a0697a0607a0567a04d7a0,
        0x447a03b7a0317a0287a01f7a0167a00d7a00479ffb79ff279fe979fe179fd879,
        0xfcf79fc679fbe79fb579fac79fa479f9b79f9379f8a79f8279f7a79f7179f697,
        0x9f6179f5979f5079f4879f4079f3879f3079f2879f2079f1879f1079f0879f01,
        0x79ef979ef179eea79ee279eda79ed379ecb79ec479ebc79eb579eae79ea679e9,
        0xf79e9879e9079e8979e8279e7b79e7479e6d79e6679e5f79e5879e5179e4a79e,
        0x4479e3d79e3679e2f79e2979e2279e1c79e1579e0f79e0879e0279dfb79df579,
        0xdef79de979de279ddc79dd679dd079dca79dc479dbe79db879db279dac79da67,
        0x9da079d9b79d9579d8f79d8a79d8479d7e79d7979d7379d6e79d6979d6379d5e,
        0x79d5979d5379d4e79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xc79d1779d1379d0e79d0979d0579d0079cfc79cf779cf379cee79cea79ce579c,
        0xe179cdd79cd979cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcad79ca979ca579ca179c9e79c9a79c9779c9379c9079c8c79c8979c8579c827,
        0x9c7f79c7c79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5e79c5b,
        0x79c5879c5579c5379c5079c4d79c4b79c4879c4679c4479c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 241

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
        checkHeight grid (reachTick 199 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P241
