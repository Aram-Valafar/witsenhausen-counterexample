import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3d37b34c7b2707b1467afd67ae317ac537aa527a8317a5f77a3ad7a15,
        0xb79f0279ca779a4c797f8795a8793627912378eed78cc278aa27888c78680784,
        0x7f782897809d77ebb77ce377b157795177796775e47743b7729a7710176f7176,
        0xde876c6776aed7697a7680d766a876549763ef7629c7614f7600775ec475d877,
        0x5c4f75b1c759ee758c47579f7567e75562754497533575225751197501074f0b,
        0x74e0974d0b74c1074b1974a2574933748457475a746727458c744a9743c9742e,
        0xc74211741397406373f8f73ebe73def73d2273c5873b9073ac973a0573943738,
        0x83737c5737097364e73595734df7342a73376732c57321573166730ba7300e72,
        0xf6572ebd72e1672d7172ccd72c2b72b8a72aeb72a4c729b0729147287a727e17,
        0x2749726b27261d72589724f672464723d372344722b5722287219b7211072086,
        0x71ffc71f7471eed71e6771de171d5d71cd971c5771bd571b5471ad471a55719d,
        0x77195a718de71862717e77176d716f47167c716047158d71517714a27142d713,
        0xb971346712d371262711f17118071111710a27103370fc570f5870eec70e8070,
        0xe1570dab70d4170cd770c6f70c0670b9f70b3870ad270a6c70a07709a27093e7,
        0x08da7087770815707b370751706f07069070630705d07057270513704b570458,
        0x703fb7039e70342702e67028b70231701d77017d70123700cb700727001a6ffc,
        0x36ff6b6ff156febe6fe686fe136fdbe6fd696fd156fcc16fc6d6fc1a6fbc76fb,
        0x756fb236fad16fa806fa2f6f9df6f98f6f93f6f8f06f8a06f8526f8036f7b56f,
        0x7686f71a6f6cd6f6816f6346f5e86f59d6f5516f5066f4bb6f4716f4276f3dd6,
        0xf3946f34a6f3026f2b96f2716f2296f1e16f19a6f1536f10c6f0c56f07f6f039,
        0x6eff46efae6ef696ef246eee06ee9b6ee576ee146edd06ed8d6ed4a6ed076ecc,
        0x56ec836ec416ebff6ebbe6eb7d6eb3c6eafb6eabb6ea7a6ea3a6e9fb6e9bb6e9,
        0x7c6e93d6e8fe6e8c06e8816e8436e8066e7c86e78b6e74d6e7106e6d46e6976e,
        0x65b6e61f6e5e36e5a76e56c6e5316e4f66e4bb6e4806e4466e40c6e3d26e3986,
        0xe35f6e3256e2ec6e2b36e27a6e2426e20a6e1d16e1996e1626e12a6e0f36e0bb,
        0x6e0846e04d6e0176dfe06dfaa6df746df3e6df086ded36de9d6de686de336ddf,
        0xe6ddca6dd956dd616dd2d6dcf96dcc56dc916dc5e6dc2a6dbf76dbc46db916db,
        0x5f6db2c6dafa6dac86da966da646da326da016d9cf6d99e6d96d6d93c6d90b6d,
        0x8db6d8aa6d87a6d84a6d81a6d7ea6d7ba6d78b6d75b6d72c6d6fd6d6ce6d69f6,
        0xd6716d6426d6146d5e66d5b86d58a6d55c6d52e6d5016d4d36d4a66d4796d44c,
        0x6d41f6d3f26d3c66d3996d36d6d3416d3156d2e96d2bd6d2926d2666d23b6d20,
        0xf6d1e46d1b96d18e6d1646d1396d10f6d0e46d0ba6d0906d0666d03c6d0126cf,
        0xe96cfbf6cf966cf6d6cf436cf1a6cef26cec96cea06ce786ce4f6ce276cdff6c,
        0xdd76cdaf6cd876cd5f6cd376cd106cce96ccc16cc9a6cc736cc4c6cc256cbff6,
        0xcbd86cbb26cb8b6cb656cb3f6cb196caf36cacd6caa76ca826ca5c6ca376ca11,
        0x6c9ec6c9c76c9a26c97d6c9586c9346c90f6c8eb6c8c66c8a26c87e6c85a6c83,
        0x66c8126c7ee6c7cb6c7a76c7846c7606c73d6c71a6c6f76c6d46c6b16c68e6c6,
        0x6b6c6496c6266c6046c5e26c5bf6c59d6c57b6c5596c5376c5166c4f46c4d36c,
        0x4b16c4906c46e6c44d6c42c6c40b6c3ea6c3c96c3a96c3886c3686c3476c3276,
        0xc3066c2e66c2c66c2a66c2866c2666c2476c2276c2076c1e86c1c96c1a96c18a,
        0x6c16b6c14c6c12d6c10e6c0ef6c0d06c0b26c0936c0756c0566c0386c01a6bff,
        0xc6bfde6bfc06bfa26bf846bf666bf486bf2b6bf0d6bef06bed36beb56be986be,
        0x7b6be5e6be416be246be086bdeb6bdce6bdb26bd956bd796bd5d6bd406bd246b,
        0xd086bcec6bcd06bcb46bc996bc7d6bc616bc466bc2a6bc0f6bbf46bbd96bbbd6,
        0xbba26bb876bb6c6bb516bb376bb1c6bb016bae76bacc6bab26ba976ba7d6ba63,
        0x6ba496ba2f6ba156b9fb6b9e16b9c76b9ae6b9946b97a6b9616b9476b92e6b91,
        0x56b8fc6b8e36b8c96b8b06b8986b87f6b8666b84d6b8356b81c6b8036b7eb6b7,
        0xd36b7ba6b7a26b78a6b7726b75a6b7426b72a6b7126b6fa6b6e36b6cb6b6b36b,
        0x69c6b6856b66d6b6566b63f6b6276b6106b5f96b5e26b5cb6b5b56b59e6b5876,
        0xb5716b55a6b5436b52d6b5176b5006b4ea6b4d46b4be6b4a86b4926b47c6b466,
        0x6b4506b43a6b4256b40f6b3fa6b3e46b3cf6b3b96b3a46b38f6b37a6b3646b34,
        0xf6b33a6b3256b3116b2fc6b2e76b2d26b2be6b2a96b2956b2806b26c6b2586b2,
        0x436b22f6b21b6b2076b1f36b1df6b1cb6b1b76b1a46b1906b17c6b1696b1556b,
        0x1426b12e6b11b6b1086b0f46b0e16b0ce6b0bb6b0a86b0956b0826b0706b05d6,
        0xb04a6b0376b0256b0126b0006afee6afdb6afc96afb76afa56af926af806af6e,
        0x6af5c6af4b6af396af276af156af046aef26aee16aecf6aebe6aeac6ae9b6ae8,
        0xa6ae796ae676ae566ae456ae346ae246ae136ae026adf16ade16add06adbf6ad,
        0xaf6ad9e6ad8e6ad7e6ad6d6ad5d6ad4d6ad3d6ad2d6ad1d6ad0d6acfd6aced6a,
        0xcdd6acce6acbe6acae6ac9f6ac8f6ac806ac716ac616ac526ac436ac346ac246,
        0xac156ac066abf76abe96abda6abcb6abbc6abae6ab9f6ab906ab826ab736ab65,
        0x6ab576ab486ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad86aaca6aabd6aaa,
        0xf6aaa16aa946aa866aa796aa6b6aa5e6aa516aa436aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9db6a9ce6a9c26a9b56a9a86a99c6a98f6a9836a9776a96a6a,
        0x95e6a9526a9466a9396a92d6a9216a9156a9096a8fe6a8f26a8e66a8da6a8cf6,
        0xa8c36a8b86a8ac6a8a16a8956a88a6a87f6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8276a81c6a8116a8066a7fc6a7f16a7e76a7dc6a7d26a7c76a7bd6a7b,
        0x36a7a96a79e6a7946a78a6a7806a7766a76d6a7636a7596a74f6a7466a73c6a7,
        0x326a7296a71f6a7166a70d6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6aa6a6a16a6986a6906a6876a67f6a6766a66e6a6666a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60e6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x36a58c6a5856a57f6a5786a5716a56b6a5656a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5116a50b6a5056a5006a4fb6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4426a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3e97b38f7b2dd7b1d97b08c7af017ad3e7ab4e7a93d7a70f7a4cd7a27e7a02,
        0x979dcf79b747991c796cb794807923d7900378dd378bae78993787827857b783,
        0x807818f77fa977dcc77bf977a3077871776ba7750d77368771cb7703776eaa76,
        0xd2676ba876a31768c276759765f77649a76344761f4760a975f6475e2475cea7,
        0x5bb475a8475958758307570d755ef754d4753be752ac7519e7509374f8d74e89,
        0x74d8974c8d74b9474a9e749ab748bc747cf746e5745fe7451a744397435a7427,
        0xe741a4740cd73ff873f2673e5673d8873cbd73bf373b2c73a67739a4738e3738,
        0x2373766736ab735f17353a73484733cf7331d7326c731bd731107306472fb972,
        0xf1072e6972dc372d1f72c7c72bda72b3a72a9b729fe72961728c77282d727957,
        0x26fd72667725d37253f724ad7241b7238b722fc7226e721e172155720cb72041,
        0x71fb871f3071ea971e2471d9f71d1b71c9871c1671b9471b1471a9571a167199,
        0x87191c718a071824717aa71730716b871640715c871552714dc71467713f3713,
        0x7f7130c7129a71229711b871148710d97106a70ffc70f8f70f2270eb670e4a70,
        0xde070d7570d0c70ca370c3a70bd370b6b70b0570a9f70a39709d4709707090c7,
        0x08a970846707e37078270721706c07066070600705a170542704e47048670429,
        0x703cc7037070314702b97025e70204701aa70150700f77009e700466ffee6ff9,
        0x76ff406fee96fe936fe3e6fde86fd936fd3f6fceb6fc976fc446fbf16fb9e6fb,
        0x4c6fafa6faa96fa586fa076f9b76f9676f9176f8c86f8796f82a6f7dc6f78e6f,
        0x7416f6f46f6a76f65a6f60e6f5c26f5776f52c6f4e16f4966f44c6f4026f3b86,
        0xf36f6f3266f2dd6f2956f24d6f2056f1bd6f1766f12f6f0e96f0a26f05c6f016,
        0x6efd16ef8c6ef476ef026eebd6ee796ee356edf26edaf6ed6b6ed296ece66eca,
        0x46ec626ec206ebde6eb9d6eb5c6eb1b6eadb6ea9a6ea5a6ea1b6e9db6e99c6e9,
        0x5c6e91e6e8df6e8a16e8626e8246e7e76e7a96e76c6e72f6e6f26e6b56e6796e,
        0x63d6e6016e5c56e58a6e54e6e5136e4d86e49e6e4636e4296e3ef6e3b56e37b6,
        0xe3426e3096e2d06e2976e25e6e2266e1ed6e1b56e17d6e1466e10e6e0d76e0a0,
        0x6e0696e0326dffc6dfc56df8f6df596df236deed6deb86de836de4e6de196dde,
        0x46ddaf6dd7b6dd476dd136dcdf6dcab6dc776dc446dc116dbde6dbab6db786db,
        0x456db136dae16daaf6da7d6da4b6da196d9e86d9b76d9856d9556d9246d8f36d,
        0x8c26d8926d8626d8326d8026d7d26d7a36d7736d7446d7156d6e66d6b76d6886,
        0xd6596d62b6d5fd6d5cf6d5a16d5736d5456d5176d4ea6d4bd6d48f6d4626d435,
        0x6d4096d3dc6d3b06d3836d3576d32b6d2ff6d2d36d2a76d27c6d2506d2256d1f,
        0xa6d1cf6d1a46d1796d14e6d1246d0f96d0cf6d0a56d07b6d0516d0276cffd6cf,
        0xd46cfaa6cf816cf586cf2f6cf066cedd6ceb46ce8c6ce636ce3b6ce136cdeb6c,
        0xdc36cd9b6cd736cd4b6cd246ccfc6ccd56ccae6cc876cc606cc396cc126cbeb6,
        0xcbc56cb9e6cb786cb526cb2c6cb066cae06caba6ca946ca6f6ca496ca246c9ff,
        0x6c9da6c9b56c9906c96b6c9466c9216c8fd6c8d86c8b46c8906c86c6c8486c82,
        0x46c8006c7dc6c7b96c7956c7726c74f6c72b6c7086c6e56c6c26c69f6c67d6c6,
        0x5a6c6376c6156c5f36c5d06c5ae6c58c6c56a6c5486c5276c5056c4e36c4c26c,
        0x4a06c47f6c45e6c43d6c41c6c3fb6c3da6c3b96c3986c3786c3576c3376c3176,
        0xc2f66c2d66c2b66c2966c2766c2576c2376c2176c1f86c1d86c1b96c19a6c17a,
        0x6c15b6c13c6c11d6c0fe6c0e06c0c16c0a26c0846c0656c0476c0296c00b6bfe,
        0xd6bfcf6bfb16bf936bf756bf576bf3a6bf1c6beff6bee16bec46bea76be8a6be,
        0x6d6be506be336be166bdf96bddd6bdc06bda46bd876bd6b6bd4f6bd326bd166b,
        0xcfa6bcde6bcc26bca76bc8b6bc6f6bc546bc386bc1d6bc016bbe66bbcb6bbb06,
        0xbb956bb7a6bb5f6bb446bb296bb0f6baf46bad96babf6baa56ba8a6ba706ba56,
        0x6ba3c6ba226ba086b9ee6b9d46b9ba6b9a16b9876b96e6b9546b93b6b9226b90,
        0x86b8ef6b8d66b8bd6b8a46b88b6b8726b85a6b8416b8286b8106b7f76b7df6b7,
        0xc66b7ae6b7966b77e6b7666b74e6b7366b71e6b7066b6ee6b6d76b6bf6b6a86b,
        0x6906b6796b6626b64a6b6336b61c6b6056b5ee6b5d76b5c06b5a96b5936b57c6,
        0xb5656b54f6b5386b5226b50b6b4f56b4df6b4c96b4b36b49d6b4876b4716b45b,
        0x6b4456b4306b41a6b4046b3ef6b3d96b3c46b3af6b3996b3846b36f6b35a6b34,
        0x56b3306b31b6b3066b2f16b2dd6b2c86b2b36b29f6b28b6b2766b2626b24e6b2,
        0x396b2256b2116b1fd6b1e96b1d56b1c16b1ad6b19a6b1866b1726b15f6b14b6b,
        0x1386b1256b1116b0fe6b0eb6b0d86b0c56b0b26b09f6b08c6b0796b0666b0536,
        0xb0416b02e6b01c6b0096aff76afe46afd26afc06afae6af9b6af896af776af65,
        0x6af546af426af306af1e6af0c6aefb6aee96aed86aec66aeb56aea46ae926ae8,
        0x16ae706ae5f6ae4e6ae3d6ae2c6ae1b6ae0a6adfa6ade96add86adc86adb76ad,
        0xa76ad966ad866ad766ad656ad556ad456ad356ad256ad156ad056acf56ace56a,
        0xcd66acc66acb66aca76ac976ac886ac786ac696ac5a6ac4a6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd26abc46abb56aba66ab986ab896ab7b6ab6c6ab5e,
        0x6ab506ab416ab336ab256ab176ab096aafb6aaed6aadf6aad16aac36aab66aaa,
        0x86aa9a6aa8d6aa7f6aa726aa656aa576aa4a6aa3d6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e26a9d56a9c86a9bb6a9af6a9a26a9966a9896a97d6a9706a9646a,
        0x9586a94c6a93f6a9336a9276a91b6a90f6a9046a8f86a8ec6a8e06a8d56a8c96,
        0xa8bd6a8b26a8a66a89b6a8906a8846a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8166a80c6a8016a7f66a7ec6a7e16a7d76a7cd6a7c26a7b86a7a,
        0xe6a7a46a7996a78f6a7856a77b6a7726a7686a75e6a7546a74a6a7416a7376a7,
        0x2e6a7246a71b6a7116a7086a6ff6a6f66a6ec6a6e36a6da6a6d16a6c86a6c06a,
        0x6b76a6ae6a6a56a69d6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fa6a5f36a5eb,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5886a5826a57b6a5756a56e6a5686a5616a55b6a5556a54f6a5486a5426a5,
        0x3c6a5366a5306a52a6a5256a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f36a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48b6a4876a4836a480,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 205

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
        checkHeight grid (reachTick 137 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 205 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 205 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 205 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 205 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 205 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 205 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P205
