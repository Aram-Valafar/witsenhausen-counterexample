import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bf976be676bc576b9776b5d76b1776ac476a66769fd769897690a7688,
        0x2767f176756766b376608765567649e763df763197624f76181760ae75fd675e,
        0xfb75e1e75d3d75c5a75b7475a8d759a5758bb757d0756e5755f97550c7542075,
        0x333752477515b7507074f8574e9b74db174cc974be174afb74a15749317484e7,
        0x476c7468c745ad744cf743f3743187423f741677409073fbc73ee873e1673d46,
        0x73c7773baa73ade73a147394c73884737bf736fb7363873577734b7733f97333,
        0xd73281731c77310f7305872fa372eee72e3c72d8a72cda72c2b72b7e72ad272a,
        0x277297e728d57282e72788726e4726417259f724fe7245e723bf723227228672,
        0x1ea72150720b77202071f8971ef371e5e71dcb71d3871ca671c1671b8671af77,
        0x1a6a719dd71951718c67183c717b37172b716a47161e7159871514714907140d,
        0x7138b7130a712897120a7118b7110d7108f7101370f9770f1c70ea270e2870db,
        0x070d3770cc070c4a70bd470b5e70aea70a7670a03709907091e708ad7083c707,
        0xcd7075d706ee7068070613705a67053a704ce70463703f97038f70325702bc70,
        0x254701ec701857011f700b9700536ffee6ff8a6ff266fec26fe5f6fdfd6fd9b6,
        0xfd3a6fcd96fc786fc186fbb96fb5a6fafb6fa9d6fa406f9e26f9866f9296f8ce,
        0x6f8726f8176f7bd6f7636f7096f6b06f6576f5ff6f5a76f54f6f4f86f4a16f44,
        0xb6f3f56f39f6f34a6f2f56f2a16f24d6f1f96f1a66f1536f1006f0ae6f05c6f0,
        0x0b6efb96ef696ef186eec86ee786ee296edda6ed8b6ed3d6ecef6eca16ec546e,
        0xc076ebba6eb6d6eb216ead66ea8a6ea3f6e9f46e9a96e95f6e9156e8cc6e8826,
        0xe8396e7f06e7a86e7606e7186e6d06e6896e6426e5fb6e5b56e56e6e5286e4e3,
        0x6e49d6e4586e4136e3cf6e38a6e3466e3026e2bf6e27c6e2396e1f66e1b36e17,
        0x16e12f6e0ed6e0ab6e06a6e0296dfe86dfa86df676df276dee76dea86de686de,
        0x296ddea6ddab6dd6d6dd2e6dcf06dcb36dc756dc376dbfa6dbbd6db816db446d,
        0xb086dacc6da906da546da186d9dd6d9a26d9676d92d6d8f26d8b86d87e6d8446,
        0xd80a6d7d16d7976d75e6d7256d6ed6d6b46d67c6d6446d60c6d5d46d59c6d565,
        0x6d52e6d4f76d4c06d4896d4536d41d6d3e66d3b06d37b6d3456d3106d2da6d2a,
        0x56d2706d23c6d2076d1d36d19f6d16a6d1376d1036d0cf6d09c6d0696d0366d0,
        0x036cfd06cf9d6cf6b6cf396cf076ced56cea36ce716ce406ce0e6cddd6cdac6c,
        0xd7b6cd4b6cd1a6ccea6ccb96cc896cc596cc296cbfa6cbca6cb9b6cb6b6cb3c6,
        0xcb0d6cadf6cab06ca816ca536ca256c9f76c9c96c99b6c96d6c93f6c9126c8e5,
        0x6c8b86c88b6c85e6c8316c8046c7d86c7ab6c77f6c7536c7276c6fb6c6d06c6a,
        0x46c6786c64d6c6226c5f76c5cc6c5a16c5766c54c6c5216c4f76c4cd6c4a36c4,
        0x796c44f6c4256c3fc6c3d26c3a96c3806c3566c32d6c3046c2dc6c2b36c28b6c,
        0x2626c23a6c2126c1ea6c1c26c19a6c1726c14a6c1236c0fb6c0d46c0ad6c0866,
        0xc05f6c0386c0116bfeb6bfc46bf9e6bf776bf516bf2b6bf056bedf6beb96be94,
        0x6be6e6be496be236bdfe6bdd96bdb46bd8f6bd6a6bd456bd216bcfc6bcd86bcb,
        0x46bc8f6bc6b6bc476bc236bbff6bbdc6bbb86bb946bb716bb4e6bb2a6bb076ba,
        0xe46bac16ba9e6ba7c6ba596ba366ba146b9f26b9cf6b9ad6b98b6b9696b9476b,
        0x9256b9036b8e26b8c06b89f6b87d6b85c6b83b6b81a6b7f96b7d86b7b76b7966,
        0xb7766b7556b7356b7146b6f46b6d46b6b46b6946b6746b6546b6346b6156b5f5,
        0x6b5d56b5b66b5976b5776b5586b5396b51a6b4fb6b4dc6b4be6b49f6b4806b46,
        0x26b4436b4256b4076b3e96b3cb6b3ad6b38f6b3716b3536b3356b3186b2fa6b2,
        0xdd6b2bf6b2a26b2856b2686b24b6b22e6b2116b1f46b1d76b1bb6b19e6b1826b,
        0x1656b1496b12d6b1106b0f46b0d86b0bc6b0a06b0856b0696b04d6b0326b0166,
        0xaffb6afdf6afc46afa96af8e6af736af586af3d6af226af076aeed6aed26aeb7,
        0x6ae9d6ae836ae686ae4e6ae346ae1a6ae006ade66adcc6adb26ad986ad7f6ad6,
        0x56ad4b6ad326ad196acff6ace66accd6acb46ac9b6ac826ac696ac506ac376ac,
        0x1e6ac066abed6abd56abbc6aba46ab8c6ab736ab5b6ab436ab2b6ab136aafb6a,
        0xae46aacc6aab46aa9c6aa856aa6d6aa566aa3f6aa276aa106a9f96a9e26a9cb6,
        0xa9b46a99d6a9866a9706a9596a9426a92c6a9156a8ff6a8e86a8d26a8bc6a8a6,
        0x6a8906a87a6a8646a84e6a8386a8226a80c6a7f76a7e16a7cb6a7b66a7a16a78,
        0xb6a7766a7616a74c6a7366a7216a70c6a6f86a6e36a6ce6a6b96a6a56a6906a6,
        0x7b6a6676a6536a63e6a62a6a6166a6016a5ed6a5d96a5c56a5b16a59e6a58a6a,
        0x5766a5626a54f6a53b6a5286a5146a5016a4ed6a4da6a4c76a4b46a4a16a48e6,
        0xa47b6a4686a4556a4426a4306a41d6a40a6a3f86a3e56a3d36a3c06a3ae6a39c,
        0x6a38a6a3786a3656a3536a3416a3306a31e6a30c6a2fa6a2e96a2d76a2c56a2b,
        0x46a2a26a2916a2806a26e6a25d6a24c6a23b6a22a6a2196a2086a1f76a1e66a1,
        0xd66a1c56a1b46a1a46a1936a1836a1726a1626a1526a1416a1316a1216a1116a,
        0x1016a0f16a0e16a0d16a0c26a0b26a0a26a0936a0836a0736a0646a0556a0456,
        0xa0366a0276a0186a00969ff969fea69fdb69fcd69fbe69faf69fa069f9269f83,
        0x69f7469f6669f5769f4969f3b69f2c69f1e69f1069f0269ef469ee669ed869ec,
        0xa69ebc69eae69ea169e9369e8569e7869e6a69e5d69e4f69e4269e3569e2769e,
        0x1a69e0d69e0069df369de669dd969dcc69dc069db369da669d9969d8d69d8069,
        0xd7469d6769d5b69d4f69d4269d3669d2a69d1e69d1269d0669cfa69cee69ce26,
        0x9cd769ccb69cbf69cb469ca869c9d69c9169c8669c7a69c6f69c6469c5969c4e,
        0x69c4369c3869c2d69c2269c1769c0c69c0169bf769bec69be169bd769bcc69bc,
        0x269bb869bad69ba369b9969b8f69b8569b7b69b7169b6769b5d69b5369b4969b,
        0x4069b3669b2c69b2369b1969b1069b0769afd69af469aeb69ae269ad869acf69,
        0xac669abd69ab569aac69aa369a9a69a9269a8969a8069a7869a6f69a6769a5f6,
        0x9a5669a4e69a4669a3e69a3669a2e69a2669a1e69a1669a0e69a07699ff699f7,
        0x699f0699e8699e1699d9699d2699cb699c3699bc699b5699ae699a7699a06999,
        0x9699926998b699856997e69977699716996a699646995d69957699516994b699,
        0x446993e69938699326992c69926699206991b699156990f6990a69904698ff69,
        0x8f9698f4698ee698e9698e4698df698da698d5698d0698cb698c6698c1698bc6,
        0x98b8698b3698ae698aa698a5698a16989c6989869894698906988c6988869884,
        0x698806987c6987869874698706986d6986969866698626985f6985b698586985,
        0x5698526984e6984b698486984569843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698206981e6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfd76bf076bd576bae76b7a76b3a76aed76a9576a32769c376949768c67683,
        0x9767a3767047665d765af764f97643e7637b762b4761e8761177604175f6875e,
        0x8c75dad75ccb75be675b0075a187592f758457575a7566e7558275496753a975,
        0x2bd751d1750e574ffa74f0f74e2574d3c74c5474b6d74a87749a3748bf747dc7,
        0x46fb7461c7453d7446074385742ab741d2740fb7402573f5173e7f73dae73cde,
        0x73c1073b4473a79739af738e7738217375c73699735d773517734587339a732d,
        0xe732247316b730b372ffd72f4872e9572de272d3272c8272bd472b2772a7c729,
        0xd27292972881727db7273672692725ef7254e724ad7240e72370722d37223872,
        0x19d721047206b71fd471f3e71ea871e1471d8171cef71c5e71bce71b3e71ab07,
        0x1a23719977190c71881717f87176f716e771661715db71556714d17144e713cc,
        0x7134a712c971249711ca7114b710ce7105170fd570f5970edf70e6570dec70d7,
        0x370cfc70c8570c0e70b9970b2470ab070a3c709c970957708e57087570804707,
        0x9570726706b770649705dc7057070504704987042e703c37035a702f17028870,
        0x220701b970152700ec70086700216ffbc6ff586fef46fe916fe2e6fdcc6fd6a6,
        0xfd096fca86fc486fbe96fb896fb2a6facc6fa6e6fa116f9b46f9576f8fb6f8a0,
        0x6f8456f7ea6f7906f7366f6dc6f6836f62b6f5d36f57b6f5236f4cc6f4766f42,
        0x06f3ca6f3746f31f6f2cb6f2776f2236f1cf6f17c6f1296f0d76f0856f0336ef,
        0xe26ef916ef406eef06eea06ee516ee016edb36ed646ed166ecc86ec7a6ec2d6e,
        0xbe06eb946eb476eafb6eab06ea646ea196e9cf6e9846e93a6e8f06e8a76e85e6,
        0xe8156e7cc6e7846e73c6e6f46e6ac6e6656e61e6e5d86e5916e54b6e5066e4c0,
        0x6e47b6e4366e3f16e3ac6e3686e3246e2e16e29d6e25a6e2176e1d46e1926e15,
        0x06e10e6e0cc6e08b6e04a6e0096dfc86df876df476df076dec76de886de496de,
        0x096ddcb6dd8c6dd4e6dd0f6dcd16dc946dc566dc196dbdc6db9f6db626db266d,
        0xaea6daae6da726da366d9fb6d9c06d9856d94a6d90f6d8d56d89b6d8616d8276,
        0xd7ed6d7b46d77b6d7426d7096d6d06d6986d6606d6286d5f06d5b86d5816d549,
        0x6d5126d4db6d4a56d46e6d4386d4016d3cb6d3966d3606d32a6d2f56d2c06d28,
        0xb6d2566d2216d1ed6d1b96d1846d1516d11d6d0e96d0b66d0826d04f6d01c6cf,
        0xe96cfb76cf846cf526cf206ceee6cebc6ce8a6ce586ce276cdf66cdc56cd946c,
        0xd636cd326cd026ccd16cca16cc716cc416cc116cbe26cbb26cb836cb546cb256,
        0xcaf66cac76ca996ca6a6ca3c6ca0e6c9e06c9b26c9846c9566c9296c8fb6c8ce,
        0x6c8a16c8746c8476c81b6c7ee6c7c26c7956c7696c73d6c7116c6e56c6ba6c68,
        0xe6c6636c6386c60c6c5e16c5b66c58c6c5616c5376c50c6c4e26c4b86c48e6c4,
        0x646c43a6c4106c3e76c3bd6c3946c36b6c3426c3196c2f06c2c76c29f6c2766c,
        0x24e6c2266c1fe6c1d56c1ae6c1866c15e6c1376c10f6c0e86c0c06c0996c0726,
        0xc04b6c0256bffe6bfd76bfb16bf8b6bf646bf3e6bf186bef26becc6bea76be81,
        0x6be5b6be366be116bdec6bdc66bda16bd7d6bd586bd336bd0f6bcea6bcc66bca,
        0x16bc7d6bc596bc356bc116bbed6bbca6bba66bb836bb5f6bb3c6bb196baf66ba,
        0xd36bab06ba8d6ba6a6ba486ba256ba036b9e06b9be6b99c6b97a6b9586b9366b,
        0x9146b8f36b8d16b8b06b88e6b86d6b84c6b82a6b8096b7e86b7c86b7a76b7866,
        0xb7666b7456b7256b7046b6e46b6c46b6a46b6846b6646b6446b6246b6056b5e5,
        0x6b5c66b5a66b5876b5686b5496b52a6b50b6b4ec6b4cd6b4ae6b4906b4716b45,
        0x36b4346b4166b3f86b3da6b3bc6b39e6b3806b3626b3446b3276b3096b2ec6b2,
        0xce6b2b16b2946b2766b2596b23c6b21f6b2036b1e66b1c96b1ac6b1906b1736b,
        0x1576b13b6b11f6b1026b0e66b0ca6b0ae6b0936b0776b05b6b03f6b0246b0086,
        0xafed6afd26afb76af9b6af806af656af4a6af2f6af156aefa6aedf6aec56aeaa,
        0x6ae906ae756ae5b6ae416ae276ae0d6adf36add96adbf6ada56ad8b6ad726ad5,
        0x86ad3f6ad256ad0c6acf36acd96acc06aca76ac8e6ac756ac5c6ac436ac2b6ac,
        0x126abf96abe16abc86abb06ab986ab806ab676ab4f6ab376ab1f6ab076aaef6a,
        0xad86aac06aaa86aa916aa796aa626aa4a6aa336aa1c6aa056a9ed6a9d66a9bf6,
        0xa9a96a9926a97b6a9646a94e6a9376a9206a90a6a8f46a8dd6a8c76a8b16a89b,
        0x6a8856a86f6a8596a8436a82d6a8176a8016a7ec6a7d66a7c16a7ab6a7966a78,
        0x16a76b6a7566a7416a72c6a7176a7026a6ed6a6d86a6c46a6af6a69a6a6866a6,
        0x716a65d6a6486a6346a6206a60c6a5f76a5e36a5cf6a5bb6a5a76a5946a5806a,
        0x56c6a5596a5456a5316a51e6a50a6a4f76a4e46a4d16a4bd6a4aa6a4976a4846,
        0xa4716a45e6a44c6a4396a4266a4146a4016a3ee6a3dc6a3ca6a3b76a3a56a393,
        0x6a3816a36f6a35c6a34a6a3396a3276a3156a3036a2f16a2e06a2ce6a2bd6a2a,
        0xb6a29a6a2886a2776a2666a2556a2446a2336a2216a2116a2006a1ef6a1de6a1,
        0xcd6a1bd6a1ac6a19b6a18b6a17b6a16a6a15a6a14a6a1396a1296a1196a1096a,
        0x0f96a0e96a0d96a0c96a0ba6a0aa6a09a6a08b6a07b6a06c6a05c6a04d6a03e6,
        0xa02e6a01f6a0106a00169ff269fe369fd469fc569fb669fa869f9969f8a69f7c,
        0x69f6d69f5f69f5069f4269f3469f2569f1769f0969efb69eed69edf69ed169ec,
        0x369eb569ea769e9a69e8c69e7f69e7169e6369e5669e4969e3b69e2e69e2169e,
        0x1469e0769dfa69ded69de069dd369dc669db969dac69da069d9369d8769d7a69,
        0xd6e69d6169d5569d4969d3c69d3069d2469d1869d0c69d0069cf469ce869cdd6,
        0x9cd169cc569cb969cae69ca269c9769c8b69c8069c7569c6a69c5e69c5369c48,
        0x69c3d69c3269c2769c1c69c1169c0769bfc69bf169be769bdc69bd269bc769bb,
        0xd69bb369ba869b9e69b9469b8a69b8069b7669b6c69b6269b5869b4e69b4469b,
        0x3b69b3169b2869b1e69b1569b0b69b0269af969aef69ae669add69ad469acb69,
        0xac269ab969ab069aa769a9f69a9669a8d69a8569a7c69a7469a6b69a6369a5b6,
        0x9a5269a4a69a4269a3a69a3269a2a69a2269a1a69a1269a0a69a03699fb699f3,
        0x699ec699e4699dd699d6699ce699c7699c0699b9699b2699aa699a36999d6999,
        0x66998f69988699816997b699746996e69967699616995a699546994e69947699,
        0x416993b699356992f69929699236991e69918699126990c6990769901698fc69,
        0x8f6698f1698ec698e7698e1698dc698d7698d2698cd698c8698c3698bf698ba6,
        0x98b5698b1698ac698a8698a36989f6989a69896698926988e6988a6988669882,
        0x6987e6987a69876698726986f6986b6986769864698606985d6985a698566985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982c6982a698286982669824698216981f6981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 187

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
        checkHeight grid (reachTick 134 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 187 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 187 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 187 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 187 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 187 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 187 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P187
