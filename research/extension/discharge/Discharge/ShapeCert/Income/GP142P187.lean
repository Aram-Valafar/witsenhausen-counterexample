import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfd76bf376be476bce76bb276b9176b6976b3b76b0876acf76a9076a4,
        0xc76a03769b57696176909768ad7684c767e67677d7670f7669e76629765b1765,
        0x35764b676435763b0763297629f7621376186760f57606475fd075f3a75ea475,
        0xe0b75d7275cd775c3c75b9f75b0275a64759c57592675886757e675746756a57,
        0x560475563754c27542175380752df7523e7519d750fd7505d74fbd74f1e74e7f,
        0x74de074d4274ca474c0774b6a74ace74a3274997748fd74863747ca747317469,
        0x9746027456b744d574440743ab7431774284741f274160740cf7403e73faf73f,
        0x2073e9273e0573d7873cec73c6173bd673b4d73ac473a3b739b47392d738a773,
        0x8217379d73719736967361373591735107349073410733917331373295732187,
        0x319c73120730a57302b72fb272f3972ec072e4972dd272d5b72ce672c7172bfc,
        0x72b8872b1572aa272a30729bf7294e728de7286f727ff7279172723726b67264,
        0x9725dd72572725077249c72432723c972360722f87229072229721c27215c720,
        0xf6720917202c71fc871f6471f0171e9e71e3c71dda71d7971d1871cb871c5871,
        0xbf971b9a71b3b71add71a8071a23719c67196a7190e718b371858717fd717a37,
        0x174a716f0716987163f715e77159071538714e17148b71435713df7138a71335,
        0x712e17128d71239711e67119371140710ee7109c7104a70ff970fa870f5870f0,
        0x870eb870e6870e1970dca70d7c70d2e70ce070c9370c4570bf970bac70b6070b,
        0x1470ac970a7d70a32709e87099d709537090a708c0708777082e707e67079e70,
        0x7567070e706c77068070639705f2705ac7056670520704db70496704517040c7,
        0x03c87038470340702fd702b97027670234701f1701af7016d7012b700e9700a8,
        0x70067700266ffe66ffa56ff656ff256fee66fea66fe676fe286fdea6fdab6fd6,
        0xd6fd2f6fcf16fcb46fc766fc396fbfc6fbc06fb836fb476fb0b6facf6fa946fa,
        0x586fa1d6f9e26f9a76f96d6f9326f8f86f8be6f8846f84b6f8116f7d86f79f6f,
        0x7676f72e6f6f66f6bd6f6856f64e6f6166f5df6f5a76f5706f5396f5036f4cc6,
        0xf4966f4606f42a6f3f46f3be6f3896f3546f31f6f2ea6f2b56f2816f24c6f218,
        0x6f1e46f1b06f17c6f1496f1156f0e26f0af6f07c6f04a6f0176efe56efb26ef8,
        0x06ef4e6ef1d6eeeb6eeba6ee886ee576ee266edf56edc56ed946ed646ed346ed,
        0x046ecd46eca46ec746ec456ec166ebe76ebb76eb896eb5a6eb2b6eafd6eacf6e,
        0xaa06ea726ea456ea176e9e96e9bc6e98e6e9616e9346e9076e8da6e8ae6e8816,
        0xe8556e8296e7fd6e7d16e7a56e7796e74d6e7226e6f76e6cb6e6a06e6756e64b,
        0x6e6206e5f56e5cb6e5a16e5766e54c6e5226e4f96e4cf6e4a56e47c6e4536e42,
        0x96e4006e3d76e3ae6e3866e35d6e3356e30c6e2e46e2bc6e2946e26c6e2446e2,
        0x1c6e1f56e1cd6e1a66e17f6e1586e1316e10a6e0e36e0bc6e0966e06f6e0496e,
        0x0236dffc6dfd66dfb06df8b6df656df3f6df1a6def46decf6deaa6de856de606,
        0xde3b6de166ddf26ddcd6dda96dd846dd606dd3c6dd186dcf46dcd06dcac6dc89,
        0x6dc656dc426dc1e6dbfb6dbd86dbb56db926db6f6db4c6db296db076dae46dac,
        0x26daa06da7d6da5b6da396da176d9f66d9d46d9b26d9916d96f6d94e6d92d6d9,
        0x0b6d8ea6d8c96d8a86d8886d8676d8466d8266d8056d7e56d7c46d7a46d7846d,
        0x7646d7446d7246d7056d6e56d6c56d6a66d6866d6676d6486d6296d60a6d5ea6,
        0xd5cc6d5ad6d58e6d56f6d5516d5326d5146d4f66d4d76d4b96d49b6d47d6d45f,
        0x6d4416d4236d4066d3e86d3cb6d3ad6d3906d3736d3556d3386d31b6d2fe6d2e,
        0x16d2c56d2a86d28b6d26f6d2526d2366d2196d1fd6d1e16d1c56d1a96d18d6d1,
        0x716d1556d1396d11e6d1026d0e76d0cb6d0b06d0956d0796d05e6d0436d0286d,
        0x00d6cff26cfd86cfbd6cfa26cf886cf6d6cf536cf386cf1e6cf046ceea6ced06,
        0xceb66ce9c6ce826ce686ce4f6ce356ce1b6ce026cde96cdcf6cdb66cd9d6cd84,
        0x6cd6a6cd516cd396cd206cd076ccee6ccd56ccbd6cca46cc8c6cc736cc5b6cc4,
        0x36cc2b6cc136cbfb6cbe36cbcb6cbb36cb9b6cb836cb6c6cb546cb3c6cb256cb,
        0x0e6caf66cadf6cac86cab16ca9a6ca836ca6c6ca556ca3e6ca276ca116c9fa6c,
        0x9e36c9cd6c9b66c9a06c98a6c9736c95d6c9476c9316c91b6c9056c8ef6c8da6,
        0xc8c46c8ae6c8996c8836c86d6c8586c8436c82d6c8186c8036c7ee6c7d96c7c4,
        0x6c7af6c79a6c7856c7706c75c6c7476c7326c71e6c7096c6f56c6e16c6cc6c6b,
        0x86c6a46c6906c67c6c6686c6546c6406c62c6c6196c6056c5f16c5de6c5ca6c5,
        0xb76c5a36c5906c57d6c56a6c5566c5436c5306c51d6c50a6c4f76c4e56c4d26c,
        0x4bf6c4ac6c49a6c4876c4756c4626c4506c43e6c42c6c4196c4076c3f56c3e36,
        0xc3d16c3bf6c3ad6c39c6c38a6c3786c3676c3556c3446c3326c3216c30f6c2fe,
        0x6c2ed6c2dc6c2cb6c2b96c2a86c2986c2876c2766c2656c2546c2446c2336c22,
        0x26c2126c2016c1f16c1e16c1d06c1c06c1b06c1a06c1906c1806c1706c1606c1,
        0x506c1406c1306c1216c1116c1016c0f26c0e26c0d36c0c46c0b46c0a56c0966c,
        0x0876c0776c0686c0596c04a6c03c6c02d6c01e6c00f6c0006bff26bfe36bfd56,
        0xbfc66bfb86bfa96bf9b6bf8d6bf7f6bf716bf626bf546bf466bf386bf2b6bf1d,
        0x6bf0f6bf016bef36bee66bed86becb6bebd6beb06bea26be956be886be7b6be6,
        0xe6be606be536be466be396be2c6be206be136be066bdf96bded6bde06bdd46bd,
        0xc76bdbb6bdae6bda26bd966bd896bd7d6bd716bd656bd596bd4d6bd416bd356b,
        0xd2a6bd1e6bd126bd066bcfb6bcef6bce46bcd86bccd6bcc26bcb66bcab6bca06,
        0xbc956bc8a6bc7f6bc746bc696bc5e6bc536bc486bc3d6bc336bc286bc1d6bc13,
        0x6bc086bbfe6bbf46bbe96bbdf6bbd56bbcb6bbc16bbb76bbad6bba36bb996bb8,
        0xf6bb856bb7b6bb726bb686bb5e6bb556bb4b6bb426bb386bb2f6bb266bb1c6bb,
        0x136bb0a6bb016baf86baef6bae66badd6bad46bacc6bac36baba6bab26baa96b,
        0xaa16ba986ba906ba876ba7f6ba776ba6e6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2f6ba276ba1f6ba186ba106ba086ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a56b99e6b9976b9906b98a6b98,
        0x36b97d6b9766b9706b96a6b9636b95d6b9576b9516b94b6b9456b93f6b9396b9,
        0x336b92d6b9286b9226b91c6b9176b9116b90c6b9066b9016b8fb6b8f66b8f16b,
        0x8ec6b8e76b8e26b8dd6b8d86b8d36b8ce6b8c96b8c56b8c06b8bb6b8b76b8b26,
        0xb8ae6b8a96b8a56b8a16b89c6b8986b8946b8906b88c6b8886b8846b8806b87d,
        0x6b8796b8756b8716b86e6b86a6b8676b8646b8606b85d6b85a6b8566b8536b85,
        0x06b84d6b84a6b8476b8456b8426b83f6b83c6b83a6b8376b8356b8326b8306b8,
        0x2d6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfe76bf876bec76bd976bc076ba176b7d76b5276b2176aeb76aaf76a6e76a2,
        0x8769dc7698b76935768db7687c76819767b176746766d676663765ed76573764,
        0xf576475763f27636c762e476259761cc7613d760ac7601975f8575eef75e5775,
        0xdbe75d2475c8975bed75b5075ab375a1475975758d67583675796756f5756547,
        0x55b37551275471753d07532f7528e751ed7514d750ad7500d74f6d74ece74e2f,
        0x74d9174cf374c5574bb874b1c74a80749e47494a748af748167477d746e57464,
        0xd745b6745207448a743f574361742cd7423b741a8741177408673ff673f6773e,
        0xd973e4b73dbe73d3273ca673c1b73b9173b0873a7f739f773970738ea7386473,
        0x7df7375b736d773654735d273550734d073450733d073352732d473256731da7,
        0x315e730e37306872fee72f7572efc72e8472e0d72d9672d2072cab72c3672bc2,
        0x72b4e72adc72a69729f87298672916728a672837727c87275a726ec7267f7261,
        0x3725a77253c724d172467723fd723947232c722c47225c721f57218f72129720,
        0xc37205e71ffa71f9671f3271ecf71e6d71e0b71daa71d4971ce871c8871c2871,
        0xbc971b6b71b0c71aaf71a51719f4719987193c718e0718857182b717d0717767,
        0x171d716c47166b71613715bb715647150d714b6714607140a713b5713607130b,
        0x712b7712637120f711bc7116971117710c5710737102270fd170f8070f3070ee,
        0x070e9070e4170df270da370d5570d0770cb970c6c70c1f70bd270b8670b3a70a,
        0xee70aa370a5870a0d709c3709787092f708e57089c708537080a707c27077a70,
        0x732706ea706a37065c70616705cf7058970543704fe704b8704737042f703ea7,
        0x03a6703627031e702db702987025570212701d07018e7014c7010a700c970087,
        0x70047700066ffc56ff856ff456ff066fec66fe876fe486fe096fdca6fd8c6fd4,
        0xe6fd106fcd26fc956fc586fc1b6fbde6fba16fb656fb296faed6fab16fa766fa,
        0x3a6f9ff6f9c56f98a6f94f6f9156f8db6f8a16f8686f82e6f7f56f7bc6f7836f,
        0x74a6f7126f6da6f6a16f66a6f6326f5fa6f5c36f58c6f5556f51e6f4e76f4b16,
        0xf47b6f4456f40f6f3d96f3a46f36e6f3396f3046f2cf6f29b6f2666f2326f1fe,
        0x6f1ca6f1966f1626f12f6f0fc6f0c96f0966f0636f0306effe6efcb6ef996ef6,
        0x76ef366ef046eed26eea16ee706ee3f6ee0e6eddd6edad6ed7c6ed4c6ed1c6ec,
        0xec6ecbc6ec8c6ec5d6ec2d6ebfe6ebcf6eba06eb716eb436eb146eae66eab76e,
        0xa896ea5b6ea2e6ea006e9d26e9a56e9786e94b6e91e6e8f16e8c46e8986e86b6,
        0xe83f6e8136e7e76e7bb6e78f6e7636e7386e70c6e6e16e6b66e68b6e6606e635,
        0x6e60b6e5e06e5b66e58c6e5616e5376e50e6e4e46e4ba6e4916e4676e43e6e41,
        0x56e3ec6e3c36e39a6e3716e3496e3206e2f86e2d06e2a86e2806e2586e2306e2,
        0x096e1e16e1ba6e1926e16b6e1446e11d6e0f66e0cf6e0a96e0826e05c6e0366e,
        0x00f6dfe96dfc36df9e6df786df526df2d6df076dee26debd6de976de726de4d6,
        0xde296de046dddf6ddbb6dd966dd726dd4e6dd2a6dd066dce26dcbe6dc9a6dc77,
        0x6dc536dc306dc0d6dbe96dbc66dba36db806db5d6db3b6db186daf66dad36dab,
        0x16da8f6da6c6da4a6da286da066d9e56d9c36d9a16d9806d95e6d93d6d91c6d8,
        0xfb6d8da6d8b96d8986d8776d8566d8366d8156d7f56d7d56d7b46d7946d7746d,
        0x7546d7346d7146d6f56d6d56d6b66d6966d6776d6576d6386d6196d5fa6d5db6,
        0xd5bc6d59d6d57f6d5606d5426d5236d5056d4e66d4c86d4aa6d48c6d46e6d450,
        0x6d4326d4156d3f76d3d96d3bc6d39f6d3816d3646d3476d32a6d30d6d2f06d2d,
        0x36d2b66d29a6d27d6d2606d2446d2286d20b6d1ef6d1d36d1b76d19b6d17f6d1,
        0x636d1476d12c6d1106d0f46d0d96d0bd6d0a26d0876d06c6d0516d0366d01b6d,
        0x0006cfe56cfca6cfb06cf956cf7a6cf606cf466cf2b6cf116cef76cedd6cec36,
        0xcea96ce8f6ce756ce5b6ce426ce286ce0f6cdf56cddc6cdc36cda96cd906cd77,
        0x6cd5e6cd456cd2c6cd136ccfa6cce26ccc96ccb16cc986cc806cc676cc4f6cc3,
        0x76cc1f6cc076cbef6cbd76cbbf6cba76cb8f6cb776cb606cb486cb316cb196cb,
        0x026caeb6cad36cabc6caa56ca8e6ca776ca606ca496ca336ca1c6ca056c9ef6c,
        0x9d86c9c26c9ab6c9956c97f6c9686c9526c93c6c9266c9106c8fa6c8e46c8cf6,
        0xc8b96c8a36c88e6c8786c8636c84d6c8386c8236c80e6c7f86c7e36c7ce6c7b9,
        0x6c7a46c7906c77b6c7666c7516c73d6c7286c7146c6ff6c6eb6c6d76c6c26c6a,
        0xe6c69a6c6866c6726c65e6c64a6c6366c6226c60f6c5fb6c5e76c5d46c5c06c5,
        0xad6c59a6c5866c5736c5606c54d6c53a6c5276c5146c5016c4ee6c4db6c4c86c,
        0x4b66c4a36c4916c47e6c46c6c4596c4476c4356c4226c4106c3fe6c3ec6c3da6,
        0xc3c86c3b66c3a56c3936c3816c36f6c35e6c34c6c33b6c3296c3186c3076c2f5,
        0x6c2e46c2d36c2c26c2b16c2a06c28f6c27e6c26d6c25d6c24c6c23b6c22b6c21,
        0xa6c20a6c1f96c1e96c1d86c1c86c1b86c1a86c1986c1886c1786c1686c1586c1,
        0x486c1386c1286c1196c1096c0fa6c0ea6c0db6c0cb6c0bc6c0ad6c09d6c08e6c,
        0x07f6c0706c0616c0526c0436c0346c0256c0176c0086bff96bfeb6bfdc6bfcd6,
        0xbfbf6bfb16bfa26bf946bf866bf786bf696bf5b6bf4d6bf3f6bf316bf246bf16,
        0x6bf086befa6beed6bedf6bed16bec46beb76bea96be9c6be8f6be816be746be6,
        0x76be5a6be4d6be406be336be266be196be0c6be006bdf36bde66bdda6bdcd6bd,
        0xc16bdb56bda86bd9c6bd906bd836bd776bd6b6bd5f6bd536bd476bd3b6bd2f6b,
        0xd246bd186bd0c6bd016bcf56bce96bcde6bcd36bcc76bcbc6bcb16bca56bc9a6,
        0xbc8f6bc846bc796bc6e6bc636bc586bc4d6bc436bc386bc2d6bc236bc186bc0e,
        0x6bc036bbf96bbef6bbe46bbda6bbd06bbc66bbbc6bbb26bba86bb9e6bb946bb8,
        0xa6bb806bb766bb6d6bb636bb596bb506bb466bb3d6bb346bb2a6bb216bb186bb,
        0x0f6bb066bafd6baf46baeb6bae26bad96bad06bac76babf6bab66baad6baa56b,
        0xa9c6ba946ba8b6ba836ba7b6ba736ba6a6ba626ba5a6ba526ba4a6ba426ba3a6,
        0xba336ba2b6ba236ba1b6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e06b9d9,
        0x6b9d26b9cb6b9c46b9bd6b9b66b9af6b9a86b9a16b99a6b9946b98d6b9876b98,
        0x06b97a6b9736b96d6b9676b9606b95a6b9546b94e6b9486b9426b93c6b9366b9,
        0x306b92a6b9256b91f6b9196b9146b90e6b9096b9036b8fe6b8f96b8f46b8ee6b,
        0x8e96b8e46b8df6b8da6b8d56b8d06b8cc6b8c76b8c26b8be6b8b96b8b46b8b06,
        0xb8ac6b8a76b8a36b89f6b89a6b8966b8926b88e6b88a6b8866b8826b87e6b87b,
        0x6b8776b8736b8706b86c6b8696b8656b8626b85f6b85b6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8406b83e6b83b6b8386b8366b8336b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 187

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
        checkHeight grid (reachTick 142 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 187 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 187 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 187 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 187 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 187 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 187 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P187
