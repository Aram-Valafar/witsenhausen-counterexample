import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afeb7afad7af477aebb7ae097ad397ac457ab387aa127a8d47a7837a62,
        0x37a4b57a33a7a1b67a02d79e9d79d0c79b77799e07984a796b67952379392792,
        0x047907a78ef378d7078bf178a77789027879178625784bf7835c781ff780a777,
        0xf5377e0577cba77b7577a34778f8777c07768d7755d774337730c771ea770cb7,
        0x6fb076e9976d8676c7676b6b76a627695d7685c7675d766627656a7647676384,
        0x76295761a9760c075fd975ef675e1575d3675c5a75b8175aaa759d5759037583,
        0x3757667569a755d17550a7544575382752c175201751447508974fcf74f1874e,
        0x6274dae74cfb74c4b74b9c74aee74a4274998748ef74848747a3746fe7465c74,
        0x5ba7451a7447c743de74342742a87420f74176740e07404a73fb673f2273e907,
        0x3e0073d7073ce173c5473bc773b3c73ab173a28739a073919738927380d73789,
        0x73706736837360273581735017348373405733887330c73290732167319c7312,
        0x3730ab7303472fbd72f4872ed372e5e72deb72d7872d0672c9572c2472bb572b,
        0x4572ad772a69729fc7298f72924728b87284e727e47277b72712726aa7264272,
        0x5db725757250f724aa72446723e27237e7231b722b972257721f672195721357,
        0x20d6720767201871fba71f5c71eff71ea271e4671dea71d8f71d3471cda71c80,
        0x71c2771bce71b7571b1d71ac671a6f71a18719c27196c71916718c17186d7181,
        0x8717c5717717171e716cc7167971628715d67158571534714e47149471445713,
        0xf5713a7713587130a712bc7126f71222711d5711897113d710f1710a67105b71,
        0x01070fc670f7b70f3270ee870e9f70e5670e0e70dc670d7e70d3670cef70ca87,
        0x0c6170c1b70bd570b8f70b4a70b0570ac070a7b70a37709f3709af7096b70928,
        0x708e5708a2708607081e707dc7079a7075970717706d7706967065670615705d,
        0x6705967055670517704d87049a7045b7041d703df703a17036470327702ea702,
        0xad7027070234701f8701bc70180701457010a700ce70094700597001f6ffe56f,
        0xfab6ff716ff376fefe6fec56fe8c6fe536fe1b6fde26fdaa6fd726fd3b6fd036,
        0xfccc6fc956fc5e6fc276fbf06fbba6fb846fb4e6fb186fae26faad6fa786fa42,
        0x6fa0e6f9d96f9a46f9706f93c6f9086f8d46f8a06f86d6f8396f8066f7d36f7a,
        0x06f76e6f73b6f7096f6d76f6a56f6736f6416f6106f5df6f5ae6f57d6f54c6f5,
        0x1b6f4ea6f4ba6f48a6f45a6f42a6f3fa6f3cb6f39b6f36c6f33d6f30e6f2df6f,
        0x2b06f2826f2536f2256f1f76f1c96f19b6f16d6f1406f1126f0e56f0b86f08b6,
        0xf05e6f0326f0056efd96efac6ef806ef546ef286eefd6eed16eea56ee7a6ee4f,
        0x6ee246edf96edce6eda36ed796ed4e6ed246ecfa6ecd06eca66ec7c6ec526ec2,
        0x96ebff6ebd66ebad6eb846eb5b6eb326eb0a6eae16eab96ea906ea686ea406ea,
        0x186e9f06e9c86e9a16e9796e9526e92b6e9036e8dc6e8b56e88f6e8686e8416e,
        0x81b6e7f46e7ce6e7a86e7826e75c6e7366e7116e6eb6e6c56e6a06e67b6e6566,
        0xe6316e60c6e5e76e5c26e59d6e5796e5546e5306e50c6e4e86e4c46e4a06e47c,
        0x6e4586e4356e4116e3ee6e3ca6e3a76e3846e3616e33e6e31b6e2f96e2d66e2b,
        0x46e2916e26f6e24d6e22a6e2086e1e66e1c56e1a36e1816e1606e13e6e11d6e0,
        0xfb6e0da6e0b96e0986e0776e0566e0366e0156dff46dfd46dfb46df936df736d,
        0xf536df336df136def36ded36deb46de946de756de556de366de176ddf86ddd96,
        0xddba6dd9b6dd7c6dd5d6dd3f6dd206dd026dce36dcc56dca76dc896dc6a6dc4d,
        0x6dc2f6dc116dbf36dbd56dbb86db9a6db7d6db606db436db256db086daeb6dac,
        0xe6dab26da956da786da5c6da3f6da236da066d9ea6d9ce6d9b26d9966d97a6d9,
        0x5e6d9426d9266d90a6d8ef6d8d36d8b86d89c6d8816d8666d84b6d8306d8156d,
        0x7fa6d7df6d7c46d7aa6d78f6d7746d75a6d73f6d7256d70b6d6f16d6d76d6bd6,
        0xd6a36d6896d66f6d6556d63b6d6226d6086d5ef6d5d56d5bc6d5a36d58a6d570,
        0x6d5576d53e6d5266d50d6d4f46d4db6d4c36d4aa6d4916d4796d4616d4486d43,
        0x06d4186d4006d3e86d3d06d3b86d3a06d3886d3716d3596d3426d32a6d3136d2,
        0xfb6d2e46d2cd6d2b66d29e6d2876d2706d25a6d2436d22c6d2156d1ff6d1e86d,
        0x1d16d1bb6d1a56d18e6d1786d1626d14c6d1366d1206d10a6d0f46d0de6d0c86,
        0xd0b36d09d6d0876d0726d05c6d0476d0326d01c6d0076cff26cfdd6cfc86cfb3,
        0x6cf9e6cf896cf756cf606cf4b6cf376cf226cf0e6cef96cee56ced16cebc6cea,
        0x86ce946ce806ce6c6ce586ce446ce306ce1d6ce096cdf56cde26cdce6cdbb6cd,
        0xa76cd946cd816cd6e6cd5a6cd476cd346cd216cd0e6ccfb6cce96ccd66ccc36c,
        0xcb16cc9e6cc8b6cc796cc676cc546cc426cc306cc1d6cc0b6cbf96cbe76cbd56,
        0xcbc36cbb26cba06cb8e6cb7c6cb6b6cb596cb486cb366cb256cb136cb026caf1,
        0x6cae06cacf6cabe6caad6ca9c6ca8b6ca7a6ca696ca586ca486ca376ca276ca1,
        0x66ca066c9f56c9e56c9d56c9c46c9b46c9a46c9946c9846c9746c9646c9546c9,
        0x446c9356c9256c9156c9066c8f66c8e76c8d76c8c86c8b96c8a96c89a6c88b6c,
        0x87c6c86d6c85e6c84f6c8406c8316c8226c8146c8056c7f66c7e86c7d96c7cb6,
        0xc7bc6c7ae6c7a06c7916c7836c7756c7676c7596c74b6c73d6c72f6c7216c713,
        0x6c7066c6f86c6ea6c6dd6c6cf6c6c26c6b46c6a76c69a6c68d6c67f6c6726c66,
        0x56c6586c64b6c63e6c6316c6246c6186c60b6c5fe6c5f16c5e56c5d86c5cc6c5,
        0xbf6c5b36c5a76c59a6c58e6c5826c5766c56a6c55e6c5526c5466c53a6c52e6c,
        0x5236c5176c50b6c5006c4f46c4e96c4dd6c4d26c4c66c4bb6c4b06c4a56c49a6,
        0xc48e6c4836c4786c46d6c4636c4586c44d6c4426c4386c42d6c4226c4186c40d,
        0x6c4036c3f96c3ee6c3e46c3da6c3d06c3c56c3bb6c3b16c3a76c39e6c3946c38,
        0xa6c3806c3766c36d6c3636c35a6c3506c3476c33d6c3346c32b6c3216c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2d96c2d06c2c86c2bf6c2b66c2ae6c2a56c,
        0x29d6c2946c28c6c2846c27b6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2336c22c6c2246c21c6c2156c20d6c2066c1fe6c1f76c1ef6c1e86c1e16c1da,
        0x6c1d36c1cc6c1c46c1be6c1b76c1b06c1a96c1a26c19b6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e56c0e06c0db6c0d76c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff67afcc7af7a7af017ae617ada07acbe7abbe7aaa47a9717a82a7a6d17a56,
        0xa7a3f57a2767a0ef79f6379dd279c3f79aa9799127977e795ea79458792c8791,
        0x3c78fb478e2f78cae78b32789ba78848786d9785707840c782ac7815177ffb77,
        0xeaa77d5e77c1677ad3779957785b77725775f4774c77739e7727a771597703c7,
        0x6f2376e0e76cfd76bef76ae5769df768db767db766df765e6764ef763fc7630b,
        0x7621e761347604c75f6775e8475da575cc875bed75b1575a3f7596c7589b757c,
        0xc756ff756357556d754a7753e37532175260751a2750e67502c74f7374ebc74e,
        0x0774d5474ca374bf374b4474a98749ed749437489b747f574750746ad7460b74,
        0x56a744cb7442d74390742f57425b741c27412b740947400073f6c73ed973e487,
        0x3db773d2873c9a73c0d73b8173af673a6d739e47395c738d573850737cb73747,
        0x736c473642735c173541734c273443733c673349732ce73253731d97315f730e,
        0x77306f72ff872f8272f0d72e9872e2572db172d3f72ccd72c5d72bec72b7d72b,
        0x0e72aa072a32729c672959728ee7288372819727af72746726de726767260f72,
        0x5a872542724dd7247872414723b07234d722ea7228872227721c672165721057,
        0x20a67204771fe971f8b71f2d71ed071e7471e1871dbd71d6271d0771cad71c53,
        0x71bfa71ba171b4971af171a9a71a43719ed7199771941718ec7189771842717e,
        0xe7179b71748716f5716a271650715ff715ae7155d7150c714bc7146c7141d713,
        0xce7137f71331712e37129671248711fb711af7116371117710cb710807103570,
        0xfeb70fa070f5770f0d70ec470e7b70e3270dea70da270d5a70d1370ccc70c857,
        0x0c3e70bf870bb270b6c70b2770ae270a9d70a5970a15709d17098d7094a70906,
        0x708c4708817083f707fd707bb7077970738706f7706b67067670635705f5705b,
        0x67057670537704f8704b97047a7043c703fe703c0703837034570308702cb702,
        0x8f7025270216701da7019e7016270127700ec700b1700767003c700026ffc86f,
        0xf8e6ff546ff1b6fee16fea86fe706fe376fdfe6fdc66fd8e6fd566fd1f6fce76,
        0xfcb06fc796fc426fc0c6fbd56fb9f6fb696fb336fafd6fac86fa926fa5d6fa28,
        0x6f9f36f9bf6f98a6f9566f9226f8ee6f8ba6f8866f8536f8206f7ed6f7ba6f78,
        0x76f7556f7226f6f06f6be6f68c6f65a6f6296f5f76f5c66f5956f5646f5336f5,
        0x036f4d26f4a26f4726f4426f4126f3e26f3b36f3836f3546f3256f2f66f2c76f,
        0x2996f26a6f23c6f20e6f1e06f1b26f1846f1576f1296f0fc6f0cf6f0a26f0756,
        0xf0486f01b6efef6efc26ef966ef6a6ef3e6ef126eee76eebb6ee906ee646ee39,
        0x6ee0e6ede36edb96ed8e6ed646ed396ed0f6ece56ecbb6ec916ec676ec3e6ec1,
        0x46ebeb6ebc26eb986eb6f6eb476eb1e6eaf56eacd6eaa46ea7c6ea546ea2c6ea,
        0x046e9dc6e9b56e98d6e9656e93e6e9176e8f06e8c96e8a26e87b6e8556e82e6e,
        0x8086e7e16e7bb6e7956e76f6e7496e7236e6fe6e6d86e6b36e68d6e6686e6436,
        0xe61e6e5f96e5d46e5b06e58b6e5676e5426e51e6e4fa6e4d66e4b26e48e6e46a,
        0x6e4466e4236e3ff6e3dc6e3b96e3966e3736e3506e32d6e30a6e2e76e2c56e2a,
        0x26e2806e25e6e23b6e2196e1f76e1d56e1b46e1926e1706e14f6e12d6e10c6e0,
        0xeb6e0ca6e0a96e0886e0676e0466e0256e0056dfe46dfc46dfa36df836df636d,
        0xf436df236df036dee36dec46dea46de846de656de466de266de076dde86ddc96,
        0xddaa6dd8b6dd6d6dd4e6dd2f6dd116dcf26dcd46dcb66dc986dc796dc5b6dc3e,
        0x6dc206dc026dbe46dbc76dba96db8c6db6e6db516db346db176dafa6dadd6dac,
        0x06daa36da866da6a6da4d6da316da146d9f86d9dc6d9c06d9a46d9886d96c6d9,
        0x506d9346d9186d8fd6d8e16d8c66d8aa6d88f6d8746d8586d83d6d8226d8076d,
        0x7ec6d7d26d7b76d79c6d7826d7676d74d6d7326d7186d6fe6d6e46d6ca6d6b06,
        0xd6966d67c6d6626d6486d62f6d6156d5fc6d5e26d5c96d5af6d5966d57d6d564,
        0x6d54b6d5326d5196d5006d4e86d4cf6d4b66d49e6d4856d46d6d4556d43c6d42,
        0x46d40c6d3f46d3dc6d3c46d3ac6d3946d37d6d3656d34d6d3366d31e6d3076d2,
        0xf06d2d86d2c16d2aa6d2936d27c6d2656d24e6d2376d2216d20a6d1f36d1dd6d,
        0x1c66d1b06d1996d1836d16d6d1576d1416d12b6d1156d0ff6d0e96d0d36d0bd6,
        0xd0a86d0926d07d6d0676d0526d03c6d0276d0126cffd6cfe86cfd26cfbd6cfa9,
        0x6cf946cf7f6cf6a6cf556cf416cf2c6cf186cf036ceef6cedb6cec66ceb26ce9,
        0xe6ce8a6ce766ce626ce4e6ce3a6ce276ce136cdff6cdec6cdd86cdc46cdb16cd,
        0x9e6cd8a6cd776cd646cd516cd3e6cd2b6cd186cd056ccf26ccdf6cccc6ccba6c,
        0xca76cc956cc826cc706cc5d6cc4b6cc396cc276cc146cc026cbf06cbde6cbcc6,
        0xcbba6cba96cb976cb856cb746cb626cb506cb3f6cb2d6cb1c6cb0b6cafa6cae8,
        0x6cad76cac66cab56caa46ca936ca826ca716ca616ca506ca3f6ca2f6ca1e6ca0,
        0xe6c9fd6c9ed6c9dd6c9cc6c9bc6c9ac6c99c6c98c6c97c6c96c6c95c6c94c6c9,
        0x3c6c92d6c91d6c90d6c8fe6c8ee6c8df6c8d06c8c06c8b16c8a26c8926c8836c,
        0x8746c8656c8566c8476c8386c82a6c81b6c80c6c7fe6c7ef6c7e06c7d26c7c36,
        0xc7b56c7a76c7986c78a6c77c6c76e6c7606c7526c7446c7366c7286c71a6c70d,
        0x6c6ff6c6f16c6e46c6d66c6c96c6bb6c6ae6c6a06c6936c6866c6796c66c6c65,
        0xf6c6516c6456c6386c62b6c61e6c6116c6046c5f86c5eb6c5df6c5d26c5c66c5,
        0xb96c5ad6c5a16c5946c5886c57c6c5706c5646c5586c54c6c5406c5346c5286c,
        0x51d6c5116c5056c4fa6c4ee6c4e36c4d76c4cc6c4c16c4b56c4aa6c49f6c4946,
        0xc4896c47e6c4736c4686c45d6c4526c4486c43d6c4326c4286c41d6c4136c408,
        0x6c3fe6c3f36c3e96c3df6c3d56c3cb6c3c06c3b66c3ac6c3a26c3996c38f6c38,
        0x56c37b6c3726c3686c35e6c3556c34b6c3426c3396c32f6c3266c31d6c3146c3,
        0x0a6c3016c2f86c2ef6c2e66c2de6c2d56c2cc6c2c36c2bb6c2b26c2aa6c2a16c,
        0x2996c2906c2886c2806c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc22f6c2286c2206c2186c2116c2096c2026c1fa6c1f36c1ec6c1e56c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a66c19f6c1986c1916c18b6c1846c17,
        0xe6c1776c1716c16b6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 204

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
        checkHeight grid (reachTick 144 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 204 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 204 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 204 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 204 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 204 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 204 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P204
