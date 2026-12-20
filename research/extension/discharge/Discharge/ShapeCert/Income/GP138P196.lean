import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff378fca78f8878f2c78eb678e2c78d8878cd178c0678b2978a3b7893,
        0xf788357871f785fe784d5783a37826c7812f77fec77ea777d5f77c1577ac9779,
        0x7c77830776e4775997744f77306771bf7707b76f3876df876cba76b7f76a4876,
        0x912767e1766b1765857645c7633776214760f475fd875ebf75da875c9575b857,
        0x5a787596e75867757637566275564754687536f75279751867509674fa874ebc,
        0x74dd374ced74c0974b2874a497496c74891747b9746e37460f7453e7446e743a,
        0x1742d57420c741447407f73fbb73ef973e3a73d7b73cbf73c0573b4c73a94739,
        0xdf7392b73879737c8737197366c735c0735157346c733c47331e73279731d673,
        0x1347309372ff372f5572eb872e1d72d8272ce972c5172bba72b2572a90729fd7,
        0x296b728da72849727bb7272d726a07261472589724ff72476723ee72367722e1,
        0x7225c721d872155720d37205171fd171f5171ed271e5471dd771d5b71cdf71c6,
        0x471bea71b7171af971a8171a0a719947191f718aa71836717c371750716de716,
        0x6d715fd7158d7151e714af71441713d471368712fc7129071226711bc7115271,
        0x0e9710817101970fb270f4b70ee570e8070e1b70db770d5370cf070c8d70c2b7,
        0x0bc970b6870b0770aa770a47709e8709897092b708cd7087070813707b77075b,
        0x70700706a57064a705f0705977053e704e57048d70435703dd7038670330702d,
        0xa702847022f701da7018570131700dd7008a700376ffe46ff926ff406feee6fe,
        0x9d6fe4c6fdfc6fdac6fd5c6fd0d6fcbe6fc6f6fc216fbd36fb866fb386faeb6f,
        0xa9f6fa526fa066f9bb6f9706f9256f8da6f8906f8466f7fc6f7b26f7696f7206,
        0xf6d86f6906f6486f6006f5b96f5726f52b6f4e56f49e6f4596f4136f3ce6f389,
        0x6f3446f2ff6f2bb6f2776f2336f1f06f1ad6f16a6f1276f0e56f0a36f0616f01,
        0xf6efde6ef9d6ef5c6ef1b6eedb6ee9a6ee5b6ee1b6eddb6ed9c6ed5d6ed1f6ec,
        0xe06eca26ec646ec266ebe86ebab6eb6e6eb316eaf46eab86ea7b6ea3f6ea046e,
        0x9c86e98d6e9516e9166e8dc6e8a16e8676e82d6e7f36e7b96e77f6e7466e70d6,
        0xe6d46e69b6e6636e62a6e5f26e5ba6e5826e54b6e5136e4dc6e4a56e46e6e438,
        0x6e4016e3cb6e3956e35f6e3296e2f46e2be6e2896e2546e21f6e1eb6e1b66e18,
        0x26e14e6e11a6e0e66e0b26e07f6e04b6e0186dfe56dfb36df806df4d6df1b6de,
        0xe96deb76de856de536de226ddf16ddbf6dd8e6dd5d6dd2d6dcfc6dccc6dc9b6d,
        0xc6b6dc3b6dc0b6dbdc6dbac6db7d6db4e6db1f6daf06dac16da926da646da356,
        0xda076d9d96d9ab6d97d6d9506d9226d8f56d8c76d89a6d86d6d8416d8146d7e7,
        0x6d7bb6d78f6d7626d7366d70b6d6df6d6b36d6886d65c6d6316d6066d5db6d5b,
        0x06d5856d55b6d5306d5066d4dc6d4b26d4886d45e6d4346d40a6d3e16d3b86d3,
        0x8e6d3656d33c6d3136d2eb6d2c26d2996d2716d2496d2206d1f86d1d06d1a96d,
        0x1816d1596d1326d10a6d0e36d0bc6d0956d06e6d0476d0216cffa6cfd36cfad6,
        0xcf876cf616cf3b6cf156ceef6cec96cea46ce7e6ce596ce336ce0e6cde96cdc4,
        0x6cd9f6cd7a6cd566cd316cd0d6cce86ccc46cca06cc7c6cc586cc346cc106cbe,
        0xd6cbc96cba66cb826cb5f6cb3c6cb196caf66cad36cab06ca8d6ca6b6ca486ca,
        0x266ca046c9e16c9bf6c99d6c97b6c95a6c9386c9166c8f56c8d36c8b26c8916c,
        0x86f6c84e6c82d6c80c6c7ec6c7cb6c7aa6c78a6c7696c7496c7296c7086c6e86,
        0xc6c86c6a86c6896c6696c6496c62a6c60a6c5eb6c5cb6c5ac6c58d6c56e6c54f,
        0x6c5306c5116c4f36c4d46c4b56c4976c4786c45a6c43c6c41e6c4006c3e26c3c,
        0x46c3a66c3886c36b6c34d6c3306c3126c2f56c2d86c2ba6c29d6c2806c2636c2,
        0x476c22a6c20d6c1f06c1d46c1b76c19b6c17f6c1636c1466c12a6c10e6c0f26c,
        0x0d76c0bb6c09f6c0836c0686c04c6c0316c0166bffb6bfdf6bfc46bfa96bf8e6,
        0xbf736bf596bf3e6bf236bf096beee6bed46beb96be9f6be856be6b6be516be37,
        0x6be1d6be036bde96bdcf6bdb66bd9c6bd836bd696bd506bd376bd1d6bd046bce,
        0xb6bcd26bcb96bca06bc886bc6f6bc566bc3e6bc256bc0d6bbf46bbdc6bbc46bb,
        0xac6bb936bb7b6bb636bb4c6bb346bb1c6bb046baed6bad56babd6baa66ba8f6b,
        0xa776ba606ba496ba326ba1b6ba046b9ed6b9d66b9bf6b9a96b9926b97b6b9656,
        0xb94e6b9386b9226b90b6b8f56b8df6b8c96b8b36b89d6b8876b8716b85b6b846,
        0x6b8306b81b6b8056b7f06b7da6b7c56b7b06b79a6b7856b7706b75b6b7466b73,
        0x16b71d6b7086b6f36b6de6b6ca6b6b56b6a16b68d6b6786b6646b6506b63c6b6,
        0x276b6136b5ff6b5ec6b5d86b5c46b5b06b59d6b5896b5756b5626b54e6b53b6b,
        0x5286b5146b5016b4ee6b4db6b4c86b4b56b4a26b48f6b47d6b46a6b4576b4456,
        0xb4326b4206b40d6b3fb6b3e86b3d66b3c46b3b26b3a06b38e6b37c6b36a6b358,
        0x6b3466b3356b3236b3116b3006b2ee6b2dd6b2cb6b2ba6b2a96b2976b2866b27,
        0x56b2646b2536b2426b2316b2216b2106b1ff6b1ee6b1de6b1cd6b1bd6b1ac6b1,
        0x9c6b18c6b17b6b16b6b15b6b14b6b13b6b12b6b11b6b10b6b0fb6b0eb6b0dc6b,
        0x0cc6b0bd6b0ad6b09d6b08e6b07f6b06f6b0606b0516b0426b0336b0246b0156,
        0xb0066aff76afe86afd96afca6afbc6afad6af9f6af906af826af736af656af57,
        0x6af486af3a6af2c6af1e6af106af026aef46aee66aed86aecb6aebd6aeaf6aea,
        0x26ae946ae876ae796ae6c6ae5f6ae516ae446ae376ae2a6ae1d6ae106ae036ad,
        0xf66ade96addd6add06adc36adb76adaa6ad9d6ad916ad856ad786ad6c6ad606a,
        0xd536ad476ad3b6ad2f6ad236ad176ad0b6ad006acf46ace86acdd6acd16acc56,
        0xacba6acae6aca36ac986ac8c6ac816ac766ac6b6ac606ac556ac4a6ac3f6ac34,
        0x6ac296ac1e6ac146ac096abfe6abf46abe96abdf6abd56abca6abc06abb66aba,
        0xc6aba26ab976ab8d6ab836ab7a6ab706ab666ab5c6ab526ab496ab3f6ab366ab,
        0x2c6ab236ab196ab106ab076aafe6aaf46aaeb6aae26aad96aad06aac76aabf6a,
        0xab66aaad6aaa46aa9c6aa936aa8b6aa826aa7a6aa716aa696aa616aa596aa516,
        0xaa486aa406aa386aa306aa296aa216aa196aa116aa0a6aa026a9fa6a9f36a9eb,
        0x6a9e46a9dd6a9d56a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a99,
        0x06a9896a9826a97c6a9756a96f6a9686a9626a95c6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a91f6a91a6a9146a90e6a9096a9036a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bc6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8906a88c6a8886a8846a880,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ff978fde78fa978f5a78ef178e7178dd978d2c78c6b78b9778ab1789bc788b,
        0x9787a97868d785687843b78306781cc7808c77f4877e0177cb877b6d77a21778,
        0xd5777897763d774f2773a9772617711b76fd876e9776d5876c1b76ae2769ac76,
        0x878767487661a764ef763c8762a4761837606575f4a75e3275d1e75c0c75afe7,
        0x59f2758ea757e4756e2755e2754e5753eb752f4751ff7510d7501e74f3174e47,
        0x74d6074c7a74b9874ab7749d9748fe748257474e74679745a6744d5744077433,
        0xa74270741a8740e17401c73f5a73e9973dda73d1d73c6173ba873af073a39739,
        0x85738d27382073770736c2736157356a734c07341873371732cb732277318473,
        0x0e37304372fa472f0772e6a72dcf72d3672c9d72c0572b6f72ada72a46729b47,
        0x2922728917280272773726e67265a725ce72544724ba72432723ab723247229f,
        0x7221a7219672114720927201171f9171f1171e9371e1571d9971d1d71ca171c2,
        0x771bae71b3571abd71a45719cf71959718e471870717fc7178971717716a6716,
        0x35715c571555714e6714787140b7139e71332712c67125b711f1711877111e71,
        0x0b57104d70fe570f7f70f1870eb370e4d70de970d8570d2170cbe70c5c70bfa7,
        0x0b9870b3770ad770a7770a17709b97095a708fc7089f70842707e5707897072d,
        0x706d2706787061d705c47056a70511704b97046170409703b27035b70305702a,
        0xf7025970204701af7015b70107700b3700607000d6ffbb6ff696ff176fec66fe,
        0x756fe246fdd46fd846fd356fce56fc976fc486fbfa6fbac6fb5f6fb126fac56f,
        0xa786fa2c6f9e16f9956f94a6f8ff6f8b56f86a6f8216f7d76f78e6f7456f6fc6,
        0xf6b46f66c6f6246f5dc6f5956f54e6f5086f4c26f47b6f4366f3f06f3ab6f366,
        0x6f3216f2dd6f2996f2556f2126f1ce6f18b6f1486f1066f0c46f0826f0406eff,
        0xe6efbd6ef7c6ef3b6eefb6eeba6ee7a6ee3b6edfb6edbc6ed7d6ed3e6ecff6ec,
        0xc16ec836ec456ec076ebca6eb8c6eb4f6eb136ead66ea9a6ea5d6ea216e9e66e,
        0x9aa6e96f6e9346e8f96e8be6e8846e84a6e8106e7d66e79c6e7636e7296e6f06,
        0xe6b86e67f6e6466e60e6e5d66e59e6e5676e52f6e4f86e4c16e48a6e4536e41d,
        0x6e3e66e3b06e37a6e3446e30e6e2d96e2a46e26f6e23a6e2056e1d06e19c6e16,
        0x86e1346e1006e0cc6e0986e0656e0326dfff6dfcc6df996df676df346df026de,
        0xd06de9e6de6c6de3b6de096ddd86dda76dd766dd456dd146dce46dcb36dc836d,
        0xc536dc236dbf46dbc46db956db656db366db076dad86daa96da7b6da4c6da1e6,
        0xd9f06d9c26d9946d9666d9396d90b6d8de6d8b16d8846d8576d82a6d7fe6d7d1,
        0x6d7a56d7786d74c6d7206d6f56d6c96d69d6d6726d6476d61b6d5f06d5c56d59,
        0xb6d5706d5456d51b6d4f16d4c76d49d6d4736d4496d41f6d3f66d3cc6d3a36d3,
        0x7a6d3516d3286d2ff6d2d66d2ae6d2856d25d6d2356d20c6d1e46d1bd6d1956d,
        0x16d6d1466d11e6d0f76d0d06d0a86d0826d05b6d0346d00d6cfe76cfc06cf9a6,
        0xcf746cf4e6cf286cf026cedc6ceb66ce916ce6b6ce466ce216cdfc6cdd76cdb2,
        0x6cd8d6cd686cd436cd1f6ccfa6ccd66ccb26cc8e6cc6a6cc466cc226cbfe6cbd,
        0xb6cbb76cb946cb716cb4d6cb2a6cb076cae46cac16ca9f6ca7c6ca5a6ca376ca,
        0x156c9f36c9d06c9ae6c98c6c96b6c9496c9276c9056c8e46c8c36c8a16c8806c,
        0x85f6c83e6c81d6c7fc6c7db6c7bb6c79a6c7796c7596c7396c7196c6f86c6d86,
        0xc6b86c6986c6796c6596c6396c61a6c5fa6c5db6c5bc6c59d6c57d6c55e6c53f,
        0x6c5216c5026c4e36c4c56c4a66c4886c4696c44b6c42d6c40f6c3f16c3d36c3b,
        0x56c3976c3796c35c6c33e6c3216c3046c2e66c2c96c2ac6c28f6c2726c2556c2,
        0x386c21b6c1ff6c1e26c1c66c1a96c18d6c1716c1546c1386c11c6c1006c0e46c,
        0x0c96c0ad6c0916c0766c05a6c03f6c0236c0086bfed6bfd26bfb76bf9c6bf816,
        0xbf666bf4b6bf316bf166befb6bee16bec76beac6be926be786be5e6be446be2a,
        0x6be106bdf66bddc6bdc36bda96bd906bd766bd5d6bd436bd2a6bd116bcf86bcd,
        0xf6bcc66bcad6bc946bc7b6bc636bc4a6bc316bc196bc016bbe86bbd06bbb86bb,
        0xa06bb876bb6f6bb576bb406bb286bb106baf86bae16bac96bab26ba9a6ba836b,
        0xa6c6ba556ba3d6ba266ba0f6b9f86b9e16b9cb6b9b46b99d6b9876b9706b9596,
        0xb9436b92d6b9166b9006b8ea6b8d46b8be6b8a86b8926b87c6b8666b8516b83b,
        0x6b8256b8106b7fa6b7e56b7d06b7ba6b7a56b7906b77b6b7666b7516b73c6b72,
        0x76b7126b6fd6b6e96b6d46b6c06b6ab6b6976b6826b66e6b65a6b6466b6316b6,
        0x1d6b6096b5f56b5e26b5ce6b5ba6b5a66b5936b57f6b56c6b5586b5456b5316b,
        0x51e6b50b6b4f86b4e56b4d26b4bf6b4ac6b4996b4866b4736b4616b44e6b43b6,
        0xb4296b4166b4046b3f26b3df6b3cd6b3bb6b3a96b3976b3856b3736b3616b34f,
        0x6b33d6b32c6b31a6b3086b2f76b2e56b2d46b2c36b2b16b2a06b28f6b27e6b26,
        0xd6b25c6b24b6b23a6b2296b2186b2076b1f76b1e66b1d66b1c56b1b56b1a46b1,
        0x946b1836b1736b1636b1536b1436b1336b1236b1136b1036b0f36b0e46b0d46b,
        0x0c46b0b56b0a56b0966b0866b0776b0686b0586b0496b03a6b02b6b01c6b00d6,
        0xaffe6afef6afe16afd26afc36afb46afa66af976af896af7a6af6c6af5e6af4f,
        0x6af416af336af256af176af096aefb6aeed6aedf6aed26aec46aeb66aea96ae9,
        0xb6ae8e6ae806ae736ae656ae586ae4b6ae3e6ae316ae236ae166ae096adfd6ad,
        0xf06ade36add66adc96adbd6adb06ada46ad976ad8b6ad7e6ad726ad666ad5a6a,
        0xd4d6ad416ad356ad296ad1d6ad116ad066acfa6acee6ace26acd76accb6acc06,
        0xacb46aca96ac9d6ac926ac876ac7c6ac706ac656ac5a6ac4f6ac446ac396ac2f,
        0x6ac246ac196ac0e6ac046abf96abef6abe46abda6abcf6abc56abbb6abb16aba,
        0x76ab9c6ab926ab886ab7f6ab756ab6b6ab616ab576ab4e6ab446ab3a6ab316ab,
        0x286ab1e6ab156ab0b6ab026aaf96aaf06aae76aade6aad56aacc6aac36aaba6a,
        0xab16aaa96aaa06aa976aa8f6aa866aa7e6aa766aa6d6aa656aa5d6aa556aa4c6,
        0xaa446aa3c6aa346aa2d6aa256aa1d6aa156aa0d6aa066a9fe6a9f76a9ef6a9e8,
        0x6a9e06a9d96a9d26a9cb6a9c36a9bc6a9b56a9ae6a9a76a9a06a99a6a9936a98,
        0xc6a9866a97f6a9786a9726a96b6a9656a95f6a9586a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91d6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ac6a8a86a8a46a89f6a89b6a8976a8936a88e6a88a6a8866a8826a87f,
        0x6a87b6a8776a8736a8706a86c6a8686a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 196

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
        checkHeight grid (reachTick 138 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 196 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 196 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 196 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 196 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 196 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 196 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P196
