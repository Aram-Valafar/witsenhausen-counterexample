import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffd74ff474fe674fd174fb774f9774f7274f4774f1774ee174ea674e6,
        0x674e2174dd774d8874d3574cdd74c8174c2174bbc74b5474ae974a7974a06749,
        0x90749177489b7481c7479a747167468f746077457c744ef74460743d07433e74,
        0x2aa742157417f740e87404f73fb673f1c73e8173de573d4873cab73c0e73b707,
        0x3ad273a3373995738f673857737b8737197367b735dc7353d7349f7340073363,
        0x732c5732287318a730ee7305272fb672f1a72e7f72de572d4b72cb272c1972b8,
        0x172ae972a52729bb7292572890727fb72767726d472641725af7251e7248d723,
        0xfd7236d722de72250721c372136720aa7201f71f9471f0a71e8171df871d7071,
        0xce971c6271bdc71b5771ad271a4f719cb71949718c771846717c571745716c67,
        0x1648715ca7154c714d071454713d87135e712e47126a711f171179711027108b,
        0x7101470f9e70f2970eb570e4170dcd70d5b70ce870c7770c0670b9570b2570ab,
        0x670a47709d97096b708fe7089170825707ba7074f706e47067a70611705a8705,
        0x3f704d77047070409703a37033d702d7702727020e701aa70146700e37008170,
        0x01f6ffbd6ff5c6fefb6fe9b6fe3b6fddb6fd7c6fd1e6fcc06fc626fc056fba86,
        0xfb4c6faf06fa946fa396f9de6f9846f92a6f8d16f8776f81f6f7c66f76e6f717,
        0x6f6c06f6696f6126f5bc6f5676f5116f4bc6f4686f4136f3c06f36c6f3196f2c,
        0x66f2746f2226f1d06f17e6f12d6f0dd6f08c6f03c6efec6ef9d6ef4e6eeff6ee,
        0xb06ee626ee156edc76ed7a6ed2d6ece06ec946ec486ebfc6ebb16eb666eb1b6e,
        0xad16ea876ea3d6e9f36e9aa6e9616e9186e8cf6e8876e83f6e7f86e7b06e7696,
        0xe7226e6dc6e6966e6506e60a6e5c46e57f6e53a6e4f56e4b16e46d6e4296e3e5,
        0x6e3a26e35e6e31b6e2d96e2966e2546e2126e1d06e18f6e14d6e10c6e0cc6e08,
        0xb6e04b6e00a6dfcb6df8b6df4b6df0c6decd6de8e6de506de126ddd36dd966dd,
        0x586dd1a6dcdd6dca06dc636dc276dbea6dbae6db726db366dafb6dabf6da846d,
        0xa496da0e6d9d46d9996d95f6d9256d8eb6d8b26d8786d83f6d8066d7cd6d7946,
        0xd75c6d7236d6eb6d6b36d67c6d6446d60d6d5d66d59e6d5686d5316d4fa6d4c4,
        0x6d48e6d4586d4226d3ed6d3b76d3826d34d6d3186d2e36d2ae6d27a6d2466d21,
        0x26d1de6d1aa6d1766d1436d10f6d0dc6d0a96d0766d0446d0116cfdf6cfad6cf,
        0x7b6cf496cf176cee56ceb46ce836ce526ce216cdf06cdbf6cd8f6cd5e6cd2e6c,
        0xcfe6ccce6cc9e6cc6e6cc3f6cc106cbe06cbb16cb826cb536cb256caf66cac86,
        0xca9a6ca6c6ca3e6ca106c9e26c9b46c9876c95a6c92c6c8ff6c8d36c8a66c879,
        0x6c84d6c8206c7f46c7c86c79c6c7706c7446c7196c6ed6c6c26c6966c66b6c64,
        0x06c6156c5eb6c5c06c5966c56b6c5416c5176c4ed6c4c36c4996c46f6c4466c4,
        0x1d6c3f36c3ca6c3a16c3786c34f6c3266c2fe6c2d56c2ad6c2856c25d6c2346c,
        0x20d6c1e56c1bd6c1956c16e6c1476c11f6c0f86c0d16c0aa6c0836c05d6c0366,
        0xc0106bfe96bfc36bf9d6bf776bf516bf2b6bf056bedf6beba6be946be6f6be4a,
        0x6be256be006bddb6bdb66bd916bd6c6bd486bd236bcff6bcdb6bcb76bc936bc6,
        0xf6bc4b6bc276bc036bbe06bbbc6bb996bb766bb536bb306bb0d6baea6bac76ba,
        0xa46ba826ba5f6ba3d6ba1a6b9f86b9d66b9b46b9926b9706b94f6b92d6b90b6b,
        0x8ea6b8c86b8a76b8866b8656b8446b8236b8026b7e16b7c06b7a06b77f6b75f6,
        0xb73f6b71e6b6fe6b6de6b6be6b69e6b67e6b65f6b63f6b61f6b6006b5e16b5c1,
        0x6b5a26b5836b5646b5456b5266b5076b4e96b4ca6b4ab6b48d6b46e6b4506b43,
        0x26b4146b3f66b3d86b3ba6b39c6b37e6b3616b3436b3256b3086b2eb6b2cd6b2,
        0xb06b2936b2766b2596b23c6b21f6b2036b1e66b1ca6b1ad6b1916b1746b1586b,
        0x13c6b1206b1046b0e86b0cc6b0b06b0946b0796b05d6b0426b0266b00b6aff06,
        0xafd46afb96af9e6af836af686af4d6af336af186aefd6aee36aec86aeae6ae94,
        0x6ae796ae5f6ae456ae2b6ae116adf76addd6adc36adaa6ad906ad776ad5d6ad4,
        0x46ad2a6ad116acf86acdf6acc66acad6ac946ac7b6ac626ac496ac316ac186ac,
        0x006abe76abcf6abb66ab9e6ab866ab6e6ab566ab3e6ab266ab0e6aaf66aadf6a,
        0xac76aaaf6aa986aa806aa696aa526aa3b6aa236aa0c6a9f56a9de6a9c76a9b06,
        0xa99a6a9836a96c6a9566a93f6a9296a9126a8fc6a8e66a8cf6a8b96a8a36a88d,
        0x6a8776a8616a84b6a8366a8206a80a6a7f56a7df6a7ca6a7b46a79f6a78a6a77,
        0x56a7606a74a6a7356a7206a70c6a6f76a6e26a6cd6a6b96a6a46a68f6a67b6a6,
        0x676a6526a63e6a62a6a6166a6026a5ed6a5da6a5c66a5b26a59e6a58a6a5776a,
        0x5636a54f6a53c6a5286a5156a5026a4ee6a4db6a4c86a4b56a4a26a48f6a47c6,
        0xa4696a4576a4446a4316a41f6a40c6a3f96a3e76a3d56a3c26a3b06a39e6a38c,
        0x6a37a6a3686a3566a3446a3326a3206a30e6a2fd6a2eb6a2da6a2c86a2b76a2a,
        0x56a2946a2836a2716a2606a24f6a23e6a22d6a21c6a20b6a1fa6a1ea6a1d96a1,
        0xc86a1b86a1a76a1976a1866a1766a1666a1556a1456a1356a1256a1156a1056a,
        0x0f56a0e56a0d56a0c56a0b66a0a66a0976a0876a0786a0686a0596a0496a03a6,
        0xa02b6a01c6a00d69ffe69fef69fe069fd169fc269fb369fa569f9669f8869f79,
        0x69f6b69f5c69f4e69f3f69f3169f2369f1569f0769ef969eeb69edd69ecf69ec,
        0x169eb369ea669e9869e8a69e7d69e6f69e6269e5469e4769e3a69e2d69e1f69e,
        0x1269e0569df869deb69dde69dd269dc569db869dab69d9f69d9269d8669d7969,
        0xd6d69d6069d5469d4869d3c69d3069d2369d1769d0b69d0069cf469ce869cdc6,
        0x9cd069cc569cb969cae69ca269c9769c8b69c8069c7569c6969c5e69c5369c48,
        0x69c3d69c3269c2769c1c69c1269c0769bfc69bf269be769bdc69bd269bc869bb,
        0xd69bb369ba969b9e69b9469b8a69b8069b7669b6c69b6269b5969b4f69b4569b,
        0x3c69b3269b2869b1f69b1569b0c69b0369af969af069ae769ade69ad569acc69,
        0xac369aba69ab169aa869aa069a9769a8e69a8669a7d69a7569a6c69a6469a5c6,
        0x9a5369a4b69a4369a3b69a3369a2b69a2369a1b69a1369a0c69a04699fc699f5,
        0x699ed699e6699de699d7699d0699c8699c1699ba699b3699ac699a56999e6999,
        0x7699906998a699836997c699766996f69969699626995c699556994f69949699,
        0x436993d69937699316992b699256991f69919699146990e6990869903698fd69,
        0x8f8698f3698ed698e8698e3698de698d9698d4698cf698ca698c5698c0698bb6,
        0x98b7698b2698ad698a9698a4698a06989c69897698936988f6988b6988769883,
        0x6987f6987b6987769874698706986c6986969865698626985e6985b698586985,
        0x4698516984e6984b6984869845698426983f6983d6983a698376983569832698,
        0x306982d6982b69829698276982469822698206981e6981c6981b698196981769,
        0x8156981469812698116980f6980e6980d6980b6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ff974fed74fdb74fc474fa774f8474f5c74f2f74efc74ec374e8674e4,
        0x374dfc74daf74d5e74d0974caf74c5174bee74b8874b1e74ab174a3f749cb749,
        0x53748d97485b747db74758746d27464b745c174535744a77441874386742f474,
        0x25f741ca741337409b7400273f6973ece73e3273d9673cfa73c5c73bbf73b217,
        0x3a82739e473945738a67380773768736ca7362b7358c734ee7344f733b173313,
        0x73276731d97313c7309f7300372f6872ecd72e3272d9872cfe72c6572bcd72b3,
        0x572a9d72a0672970728da72845727b17271d7268a725f872566724d572444723,
        0xb57232672297722097217c720f07206471fd971f4f71ec571e3c71db471d2c71,
        0xca571c1f71b9971b1471a9071a0d7198a7190871886718057178571705716877,
        0x16087158b7150e71492714167139b71320712a77122e711b57113d710c67104f,
        0x70fd970f6470eef70e7b70e0770d9470d2170caf70c3e70bcd70b5d70aed70a7,
        0xe70a10709a270934708c77085b707ef7078470719706af70645705dc70573705,
        0x0b704a47043c703d6703707030a702a570240701dc7017870115700b2700506f,
        0xfee6ff8c6ff2b6fecb6fe6b6fe0b6fdac6fd4d6fcef6fc916fc336fbd66fb7a6,
        0xfb1e6fac26fa676fa0c6f9b16f9576f8fd6f8a46f84b6f7f26f79a6f7426f6eb,
        0x6f6946f63d6f5e76f5916f53c6f4e76f4926f43e6f3e96f3966f3426f2ef6f29,
        0xd6f24b6f1f96f1a76f1566f1056f0b46f0646f0146efc46ef756ef266eed86ee,
        0x896ee3b6edee6eda06ed536ed076ecba6ec6e6ec226ebd76eb8b6eb416eaf66e,
        0xaac6ea626ea186e9ce6e9856e93c6e8f46e8ab6e8636e81b6e7d46e78d6e7466,
        0xe6ff6e6b96e6736e62d6e5e76e5a26e55d6e5186e4d36e48f6e44b6e4076e3c3,
        0x6e3806e33d6e2fa6e2b76e2756e2336e1f16e1af6e16e6e12d6e0ec6e0ab6e06,
        0xb6e02a6dfea6dfab6df6b6df2c6deed6deae6de6f6de316ddf26ddb46dd776dd,
        0x396dcfc6dcbf6dc826dc456dc086dbcc6db906db546db186dadd6daa26da666d,
        0xa2c6d9f16d9b66d97c6d9426d9086d8ce6d8956d85b6d8226d7e96d7b16d7786,
        0xd7406d7076d6cf6d6986d6606d6286d5f16d5ba6d5836d54c6d5166d4df6d4a9,
        0x6d4736d43d6d4076d3d26d39c6d3676d3326d2fd6d2c96d2946d2606d22c6d1f,
        0x86d1c46d1906d15c6d1296d0f66d0c36d0906d05d6d02b6cff86cfc66cf946cf,
        0x626cf306cefe6cecd6ce9b6ce6a6ce396ce086cdd76cda76cd766cd466cd166c,
        0xce66ccb66cc866cc576cc276cbf86cbc96cb9a6cb6b6cb3c6cb0e6cadf6cab16,
        0xca836ca546ca276c9f96c9cb6c99e6c9706c9436c9166c8e96c8bc6c88f6c863,
        0x6c8366c80a6c7de6c7b26c7866c75a6c72e6c7036c6d76c6ac6c6816c6566c62,
        0xb6c6006c5d56c5ab6c5806c5566c52c6c5026c4d86c4ae6c4846c45b6c4316c4,
        0x086c3df6c3b56c38c6c3646c33b6c3126c2ea6c2c16c2996c2716c2486c2206c,
        0x1f96c1d16c1a96c1826c15a6c1336c10c6c0e56c0be6c0976c0706c0496c0236,
        0xbffc6bfd66bfb06bf8a6bf646bf3e6bf186bef26becd6bea76be826be5c6be37,
        0x6be126bded6bdc86bda36bd7f6bd5a6bd366bd116bced6bcc96bca56bc816bc5,
        0xd6bc396bc156bbf26bbce6bbab6bb876bb646bb416bb1e6bafb6bad86bab66ba,
        0x936ba706ba4e6ba2c6ba096b9e76b9c56b9a36b9816b95f6b93e6b91c6b8fb6b,
        0x8d96b8b86b8966b8756b8546b8336b8126b7f16b7d16b7b06b7906b76f6b74f6,
        0xb72e6b70e6b6ee6b6ce6b6ae6b68e6b66f6b64f6b62f6b6106b5f06b5d16b5b2,
        0x6b5936b5736b5546b5356b5176b4f86b4d96b4bb6b49c6b47e6b45f6b4416b42,
        0x36b4056b3e76b3c96b3ab6b38d6b36f6b3526b3346b3176b2f96b2dc6b2bf6b2,
        0xa26b2856b2686b24b6b22e6b2116b1f46b1d86b1bb6b19f6b1826b1666b14a6b,
        0x12e6b1126b0f66b0da6b0be6b0a26b0876b06b6b04f6b0346b0196affd6afe26,
        0xafc76afac6af916af766af5b6af406af256af0b6aef06aed66aebb6aea16ae86,
        0x6ae6c6ae526ae386ae1e6ae046adea6add06adb76ad9d6ad836ad6a6ad506ad3,
        0x76ad1e6ad046aceb6acd26acb96aca06ac876ac6e6ac566ac3d6ac246ac0c6ab,
        0xf36abdb6abc36abaa6ab926ab7a6ab626ab4a6ab326ab1a6ab026aaeb6aad36a,
        0xabb6aaa46aa8c6aa756aa5d6aa466aa2f6aa186aa016a9ea6a9d36a9bc6a9a56,
        0xa98e6a9786a9616a94a6a9346a91d6a9076a8f16a8db6a8c46a8ae6a8986a882,
        0x6a86c6a8566a8416a82b6a8156a8006a7ea6a7d56a7bf6a7aa6a7946a77f6a76,
        0xa6a7556a7406a72b6a7166a7016a6ec6a6d86a6c36a6ae6a69a6a6856a6716a6,
        0x5c6a6486a6346a6206a60c6a5f76a5e36a5d06a5bc6a5a86a5946a5806a56d6a,
        0x5596a5466a5326a51f6a50b6a4f86a4e56a4d26a4bf6a4ac6a4996a4866a4736,
        0xa4606a44d6a43a6a4286a4156a4036a3f06a3de6a3cc6a3b96a3a76a3956a383,
        0x6a3716a35f6a34d6a33b6a3296a3176a3066a2f46a2e26a2d16a2bf6a2ae6a29,
        0xd6a28b6a27a6a2696a2586a2476a2366a2256a2146a2036a1f26a1e16a1d16a1,
        0xc06a1af6a19f6a18e6a17e6a16e6a15d6a14d6a13d6a12d6a11d6a10d6a0fd6a,
        0x0ed6a0dd6a0cd6a0be6a0ae6a09e6a08f6a07f6a0706a0606a0516a0426a0336,
        0xa0236a0146a00569ff669fe769fd869fca69fbb69fac69f9d69f8f69f8069f72,
        0x69f6369f5569f4769f3869f2a69f1c69f0e69f0069ef269ee469ed669ec869eb,
        0xa69eac69e9f69e9169e8469e7669e6969e5b69e4e69e4069e3369e2669e1969e,
        0x0c69dff69df269de569dd869dcb69dbe69db269da569d9869d8c69d7f69d7369,
        0xd6769d5a69d4e69d4269d3669d2969d1d69d1169d0569cfa69cee69ce269cd66,
        0x9ccb69cbf69cb369ca869c9c69c9169c8669c7a69c6f69c6469c5969c4e69c43,
        0x69c3869c2d69c2269c1769c0c69c0269bf769bec69be269bd769bcd69bc269bb,
        0x869bae69ba469b9969b8f69b8569b7b69b7169b6769b5e69b5469b4a69b4069b,
        0x3769b2d69b2469b1a69b1169b0769afe69af569aec69ae269ad969ad069ac769,
        0xabe69ab669aad69aa469a9b69a9369a8a69a8169a7969a7169a6869a6069a586,
        0x9a4f69a4769a3f69a3769a2f69a2769a1f69a1769a1069a0869a00699f9699f1,
        0x699e9699e2699db699d3699cc699c5699be699b6699af699a8699a16999b6999,
        0x46998d699866997f69979699726996c699656995f69959699526994c69946699,
        0x406993a699346992e69928699226991c69916699116990b6990669900698fb69,
        0x8f5698f0698eb698e5698e0698db698d6698d1698cc698c7698c2698be698b96,
        0x98b4698b0698ab698a7698a26989e6989a69895698916988d698896988569881,
        0x6987d6987969875698726986e6986a6986769863698606985d69859698566985,
        0x3698506984d6984a6984769844698416983e6983b69839698366983469831698,
        0x2f6982c6982a698286982669823698216981f6981d6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 180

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
        checkHeight grid (reachTick 134 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 180 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 180 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 180 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 180 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 180 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 180 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P180
