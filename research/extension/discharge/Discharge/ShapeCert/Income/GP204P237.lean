import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fe833f8833ed833df833cc833b68339b8337d8335b833358330b832d,
        0xe832ad832788324083205831c78318683141830fa830b0830638301382fc182f,
        0x6d82f1682ebe82e6382e0682da782d4782ce482c8182c1c82bb582b4d82ae482,
        0xa7982a0e829a182934828c682857827e782777827068269582623825b18253e8,
        0x24cb82458823e582371822fd8228a82216821a28212e820bb8204781fd381f60,
        0x81eed81e7a81e0781d9581d2281cb081c3f81bcd81b5c81aeb81a7b81a0b8199,
        0xc8192c818be8184f817e181774817078169a8162e815c281557814ec81482814,
        0x18813af81346812de812768120e811a881141810db810768101180fad80f4980,
        0xee680e8380e2080dbf80d5d80cfc80c9c80c3c80bdd80b7e80b1f80ac280a648,
        0x0a07809ab8094f808f3808988083e807e48078a80731806d88068080629805d1,
        0x8057a80524804ce8047980424803cf8037b80327802d4802818022f801dd8018,
        0xb8013a800e980099800497fff97ffaa7ff5b7ff0d7febf7fe727fe257fdd87fd,
        0x8b7fd3f7fcf47fca97fc5e7fc137fbc97fb7f7fb367faed7faa47fa5c7fa147f,
        0x9cc7f9857f93e7f8f77f8b17f86b7f8267f7e07f79b7f7577f7127f6cf7f68b7,
        0xf6487f6057f5c27f57f7f53d7f4fc7f4ba7f4797f4387f3f77f3b77f3777f337,
        0x7f2f87f2b97f27a7f23b7f1fd7f1bf7f1817f1447f1077f0ca7f08d7f0517f01,
        0x57efd97ef9d7ef627ef277eeec7eeb27ee777ee3d7ee037edca7ed907ed577ed,
        0x1e7ece67ecad7ec757ec3d7ec067ebce7eb977eb607eb297eaf37eabd7ea867e,
        0xa517ea1b7e9e67e9b07e97b7e9477e9127e8de7e8aa7e8767e8427e80e7e7db7,
        0xe7a87e7757e7427e7107e6dd7e6ab7e6797e6487e6167e5e57e5b47e5837e552,
        0x7e5217e4f17e4c17e4917e4617e4317e4027e3d27e3a37e3747e3457e3177e2e,
        0x87e2ba7e28c7e25e7e2307e2037e1d57e1a87e17b7e14e7e1217e0f57e0c87e0,
        0x9c7e0707e0447e0187dfed7dfc17df967df6b7df407df157deea7debf7de957d,
        0xe6b7de417de177dded7ddc37dd9a7dd707dd477dd1e7dcf57dccc7dca37dc7b7,
        0xdc537dc2a7dc027dbda7dbb27db8b7db637db3c7db147daed7dac67da9f7da78,
        0x7da527da2b7da057d9df7d9b87d9927d96d7d9477d9217d8fc7d8d67d8b17d88,
        0xc7d8677d8427d81d7d7f87d7d47d7af7d78b7d7677d7437d71f7d6fb7d6d77d6,
        0xb47d6907d66d7d64a7d6277d6037d5e17d5be7d59b7d5787d5567d5347d5117d,
        0x4ef7d4cd7d4ab7d4897d4677d4467d4247d4037d3e27d3c07d39f7d37e7d35d7,
        0xd33d7d31c7d2fb7d2db7d2ba7d29a7d27a7d25a7d23a7d21a7d1fa7d1da7d1bb,
        0x7d19b7d17c7d15c7d13d7d11e7d0ff7d0e07d0c17d0a27d0847d0657d0477d02,
        0x87d00a7cfec7cfcd7cfaf7cf917cf747cf567cf387cf1b7cefd7cee07cec27ce,
        0xa57ce887ce6b7ce4e7ce317ce147cdf77cddb7cdbe7cda27cd857cd697cd4d7c,
        0xd317cd147ccf87ccdd7ccc17cca57cc897cc6e7cc527cc377cc1b7cc007cbe57,
        0xcbca7cbaf7cb947cb797cb5e7cb437cb297cb0e7caf47cad97cabf7caa57ca8b,
        0x7ca707ca567ca3c7ca237ca097c9ef7c9d57c9bc7c9a27c9897c96f7c9567c93,
        0xd7c9247c90a7c8f17c8d87c8c07c8a77c88e7c8757c85d7c8447c82c7c8137c7,
        0xfb7c7e37c7cb7c7b27c79a7c7827c76a7c7537c73b7c7237c70b7c6f47c6dc7c,
        0x6c57c6ad7c6967c67f7c6687c6517c6397c6227c60c7c5f57c5de7c5c77c5b07,
        0xc59a7c5837c56d7c5567c5407c52a7c5137c4fd7c4e77c4d17c4bb7c4a57c48f,
        0x7c4797c4647c44e7c4387c4237c40d7c3f87c3e27c3cd7c3b87c3a27c38d7c37,
        0x87c3637c34e7c3397c3247c3107c2fb7c2e67c2d17c2bd7c2a87c2947c27f7c2,
        0x6b7c2577c2437c22e7c21a7c2067c1f27c1de7c1ca7c1b67c1a37c18f7c17b7c,
        0x1687c1547c1417c12d7c11a7c1067c0f37c0e07c0cd7c0b97c0a67c0937c0807,
        0xc06d7c05a7c0487c0357c0227c00f7bffd7bfea7bfd87bfc57bfb37bfa17bf8e,
        0x7bf7c7bf6a7bf587bf467bf337bf217bf107befe7beec7beda7bec87beb77bea,
        0x57be937be827be707be5f7be4d7be3c7be2b7be197be087bdf77bde67bdd57bd,
        0xc47bdb37bda27bd917bd807bd707bd5f7bd4e7bd3e7bd2d7bd1c7bd0c7bcfc7b,
        0xceb7bcdb7bccb7bcba7bcaa7bc9a7bc8a7bc7a7bc6a7bc5a7bc4a7bc3a7bc2a7,
        0xbc1a7bc0b7bbfb7bbeb7bbdc7bbcc7bbbd7bbad7bb9e7bb8e7bb7f7bb707bb61,
        0x7bb517bb427bb337bb247bb157bb067baf77bae87bad97bacb7babc7baad7ba9,
        0xf7ba907ba817ba737ba647ba567ba487ba397ba2b7ba1d7ba0e7ba007b9f27b9,
        0xe47b9d67b9c87b9ba7b9ac7b99e7b9907b9827b9757b9677b9597b94c7b93e7b,
        0x9317b9237b9167b9087b8fb7b8ee7b8e07b8d37b8c67b8b97b8ac7b89e7b8917,
        0xb8847b8777b86b7b85e7b8517b8447b8377b82b7b81e7b8117b8057b7f87b7ec,
        0x7b7df7b7d37b7c67b7ba7b7ae7b7a17b7957b7897b77d7b7717b7657b7597b74,
        0xd7b7417b7357b7297b71d7b7127b7067b6fa7b6ee7b6e37b6d77b6cc7b6c07b6,
        0xb57b6a97b69e7b6937b6877b67c7b6717b6667b65a7b64f7b6447b6397b62e7b,
        0x6237b6187b60e7b6037b5f87b5ed7b5e27b5d87b5cd7b5c37b5b87b5ad7b5a37,
        0xb5997b58e7b5847b5797b56f7b5657b55b7b5507b5467b53c7b5327b5287b51e,
        0x7b5147b50a7b5007b4f77b4ed7b4e37b4d97b4d07b4c67b4bc7b4b37b4a97b4a,
        0x07b4967b48d7b4847b47a7b4717b4687b45e7b4557b44c7b4437b43a7b4317b4,
        0x287b41f7b4167b40d7b4047b3fb7b3f37b3ea7b3e17b3d97b3d07b3c77b3bf7b,
        0x3b67b3ae7b3a57b39d7b3957b38c7b3847b37c7b3747b36b7b3637b35b7b3537,
        0xb34b7b3437b33b7b3337b32b7b3247b31c7b3147b30c7b3057b2fd7b2f57b2ee,
        0x7b2e67b2df7b2d77b2d07b2c87b2c17b2ba7b2b27b2ab7b2a47b29d7b2967b28,
        0xf7b2887b2817b27a7b2737b26c7b2657b25e7b2577b2507b24a7b2437b23c7b2,
        0x367b22f7b2297b2227b21c7b2157b20f7b2097b2027b1fc7b1f67b1ef7b1e97b,
        0x1e37b1dd7b1d77b1d17b1cb7b1c57b1bf7b1b97b1b47b1ae7b1a87b1a27b19d7,
        0xb1977b1917b18c7b1867b1817b17b7b1767b1717b16b7b1667b1617b15b7b156,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b1297b1247b1207b11b7b11,
        0x67b1117b10d7b1087b1047b0ff7b0fb7b0f67b0f27b0ee7b0e97b0e57b0e17b0,
        0xdd7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b57b0b17b0ad7b,
        0x0a97b0a67b0a27b09e7b09b7b0977b0947b0917b08d7b08a7b0867b0837b0807,
        0xb07d7b07a7b0767b0737b0707b06d7b06a7b0677b0657b0627b05f7b05c7b059,
        0x7b0577b0547b0517b04f7b04c7b04a7b0477b0457b0437b0407b03e7b03c7b03,
        0xa7b0377b0357b0337b0317b02f7b02d7b02b7b0297b0287b0267b0247b0227b0,
        0x217b01f7b01d7b01c7b01a7b0197b0177b0167b0157b0137b0127b0117b0107b,
        0x00f7b00e7b00c7b00b7b00a7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833ff833fb833f3833e6833d6833c1833a98338c8336c8334883320832f4832c,
        0x5832938325c83223831e6831a6831638311d830d4830898303b82fea82f9782f,
        0x4282eea82e9082e3482dd682d7782d1582cb282c4e82be882b8182b1882aae82,
        0xa43829d78296a828fd8288e8281f827af8273e826cd8265c825ea82577825048,
        0x24918241e823ab82337822c38224f821dc82168820f4820818200d81f9a81f26,
        0x81eb381e4081dce81d5b81ce981c7781c0681b9481b2481ab381a43819d38196,
        0x4818f58188681818817aa8173d816d081664815f88158c81521814b78144d813,
        0xe38137a81312812aa81242811db811748110e810a98104380fdf80f7b80f1780,
        0xeb480e5180def80d8e80d2d80ccc80c6c80c0c80bad80b4e80af080a9380a368,
        0x09d98097d80921808c68086b80811807b78075e80705806ac80654805fd805a6,
        0x8054f804f9804a38044e803f9803a580351802fd802aa8025880206801b48016,
        0x280111800c180071800217ffd27ff837ff347fee67fe987fe4b7fdfe7fdb27fd,
        0x657fd1a7fcce7fc837fc387fbee7fba47fb5b7fb117fac87fa807fa387f9f07f,
        0x9a87f9617f91b7f8d47f88e7f8487f8037f7be7f7797f7357f6f07f6ad7f6697,
        0xf6267f5e37f5a17f55e7f51c7f4db7f4997f4587f4187f3d77f3977f3577f318,
        0x7f2d87f2997f25b7f21c7f1de7f1a07f1637f1257f0e87f0ac7f06f7f0337eff,
        0x77efbb7ef807ef447ef097eecf7ee947ee5a7ee207ede67edad7ed747ed3b7ed,
        0x027ecca7ec917ec597ec227ebea7ebb37eb7c7eb457eb0e7ead87eaa17ea6c7e,
        0xa367ea007e9cb7e9967e9617e92c7e8f87e8c47e8907e85c7e8287e7f57e7c17,
        0xe78e7e75c7e7297e6f77e6c47e6927e6617e62f7e5fd7e5cc7e59b7e56a7e53a,
        0x7e5097e4d97e4a97e4797e4497e4197e3ea7e3bb7e38c7e35d7e32e7e3007e2d,
        0x17e2a37e2757e2477e21a7e1ec7e1bf7e1927e1657e1387e10b7e0df7e0b27e0,
        0x867e05a7e02e7e0027dfd77dfab7df807df557df2a7deff7ded57deaa7de807d,
        0xe567de2c7de027ddd87ddae7dd857dd5c7dd327dd097dce17dcb87dc8f7dc677,
        0xdc3e7dc167dbee7dbc67db9e7db777db4f7db287db017dada7dab37da8c7da65,
        0x7da3e7da187d9f27d9cb7d9a57d97f7d95a7d9347d90e7d8e97d8c47d89e7d87,
        0x97d8547d82f7d80b7d7e67d7c27d79d7d7797d7557d7317d70d7d6e97d6c67d6,
        0xa27d67f7d65b7d6387d6157d5f27d5cf7d5ac7d58a7d5677d5457d5227d5007d,
        0x4de7d4bc7d49a7d4787d4577d4357d4147d3f27d3d17d3b07d38f7d36e7d34d7,
        0xd32c7d30c7d2eb7d2ca7d2aa7d28a7d26a7d24a7d22a7d20a7d1ea7d1ca7d1ab,
        0x7d18b7d16c7d14d7d12e7d10e7d0ef7d0d07d0b27d0937d0747d0567d0377d01,
        0x97cffb7cfdd7cfbe7cfa07cf837cf657cf477cf297cf0c7ceee7ced17ceb47ce,
        0x967ce797ce5c7ce3f7ce227ce067cde97cdcc7cdb07cd937cd777cd5b7cd3f7c,
        0xd227cd067ccea7cccf7ccb37cc977cc7c7cc607cc447cc297cc0e7cbf37cbd77,
        0xcbbc7cba17cb867cb6c7cb517cb367cb1c7cb017cae77cacc7cab27ca987ca7d,
        0x7ca637ca497ca2f7ca167c9fc7c9e27c9c87c9af7c9957c97c7c9637c9497c93,
        0x07c9177c8fe7c8e57c8cc7c8b37c89a7c8827c8697c8507c8387c8207c8077c7,
        0xef7c7d77c7be7c7a67c78e7c7767c75f7c7477c72f7c7177c7007c6e87c6d17c,
        0x6b97c6a27c68a7c6737c65c7c6457c62e7c6177c6007c5e97c5d27c5bc7c5a57,
        0xc58e7c5787c5617c54b7c5357c51e7c5087c4f27c4dc7c4c67c4b07c49a7c484,
        0x7c46e7c4597c4437c42d7c4187c4027c3ed7c3d87c3c27c3ad7c3987c3837c36,
        0xe7c3597c3447c32f7c31a7c3057c2f07c2dc7c2c77c2b37c29e7c28a7c2757c2,
        0x617c24d7c2397c2247c2107c1fc7c1e87c1d47c1c07c1ad7c1997c1857c1717c,
        0x15e7c14a7c1377c1237c1107c0fd7c0e97c0d67c0c37c0b07c09d7c08a7c0777,
        0xc0647c0517c03e7c02b7c0197c0067bff47bfe17bfcf7bfbc7bfaa7bf977bf85,
        0x7bf737bf617bf4f7bf3c7bf2a7bf187bf077bef57bee37bed17bebf7beae7be9,
        0xc7be8a7be797be677be567be457be337be227be117be007bdef7bddd7bdcc7bd,
        0xbb7bdab7bd9a7bd897bd787bd677bd577bd467bd357bd257bd147bd047bcf37b,
        0xce37bcd37bcc27bcb27bca27bc927bc827bc727bc627bc527bc427bc327bc227,
        0xbc137bc037bbf37bbe47bbd47bbc47bbb57bba57bb967bb877bb777bb687bb59,
        0x7bb4a7bb3b7bb2c7bb1d7bb0e7baff7baf07bae17bad27bac37bab57baa67ba9,
        0x77ba897ba7a7ba6c7ba5d7ba4f7ba407ba327ba247ba157ba077b9f97b9eb7b9,
        0xdd7b9cf7b9c17b9b37b9a57b9977b9897b97c7b96e7b9607b9537b9457b9377b,
        0x92a7b91c7b90f7b9027b8f47b8e77b8da7b8cc7b8bf7b8b27b8a57b8987b88b7,
        0xb87e7b8717b8647b8577b84a7b83e7b8317b8247b8187b80b7b7fe7b7f27b7e5,
        0x7b7d97b7cd7b7c07b7b47b7a87b79b7b78f7b7837b7777b76b7b75f7b7537b74,
        0x77b73b7b72f7b7237b7177b70c7b7007b6f47b6e97b6dd7b6d17b6c67b6ba7b6,
        0xaf7b6a47b6987b68d7b6827b6767b66b7b6607b6557b64a7b63f7b6347b6297b,
        0x61e7b6137b6087b5fd7b5f37b5e87b5dd7b5d27b5c87b5bd7b5b37b5a87b59e7,
        0xb5937b5897b57f7b5747b56a7b5607b5567b54b7b5417b5377b52d7b5237b519,
        0x7b50f7b5057b4fc7b4f27b4e87b4de7b4d47b4cb7b4c17b4b87b4ae7b4a57b49,
        0xb7b4927b4887b47f7b4767b46c7b4637b45a7b4517b4487b43e7b4357b42c7b4,
        0x237b41a7b4127b4097b4007b3f77b3ee7b3e67b3dd7b3d47b3cc7b3c37b3bb7b,
        0x3b27b3aa7b3a17b3997b3917b3887b3807b3787b3707b3677b35f7b3577b34f7,
        0xb3477b33f7b3377b32f7b3277b3207b3187b3107b3087b3017b2f97b2f27b2ea,
        0x7b2e27b2db7b2d37b2cc7b2c57b2bd7b2b67b2af7b2a87b2a07b2997b2927b28,
        0xb7b2847b27d7b2767b26f7b2687b2617b25b7b2547b24d7b2467b2407b2397b2,
        0x327b22c7b2257b21f7b2187b2127b20c7b2057b1ff7b1f97b1f37b1ec7b1e67b,
        0x1e07b1da7b1d47b1ce7b1c87b1c27b1bc7b1b67b1b17b1ab7b1a57b19f7b19a7,
        0xb1947b18f7b1897b1847b17e7b1797b1737b16e7b1697b1637b15e7b1597b154,
        0x7b14e7b1497b1447b13f7b13a7b1357b1307b12c7b1277b1227b11d7b1197b11,
        0x47b10f7b10b7b1067b1017b0fd7b0f97b0f47b0f07b0eb7b0e77b0e37b0df7b0,
        0xda7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b37b0af7b0ab7b,
        0x0a87b0a47b0a07b09d7b0997b0967b0927b08f7b08b7b0887b0857b0827b07e7,
        0xb07b7b0787b0757b0727b06f7b06c7b0697b0667b0637b0607b05e7b05b7b058,
        0x7b0557b0537b0507b04e7b04b7b0497b0467b0447b0427b03f7b03d7b03b7b03,
        0x97b0367b0347b0327b0307b02e7b02c7b02a7b0297b0277b0257b0237b0217b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 237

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
        checkHeight grid (reachTick 204 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P237
