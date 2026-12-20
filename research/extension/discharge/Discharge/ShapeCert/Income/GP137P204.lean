import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afd87af617ae9f7ad967ac4f7aad57a9267a7557a5637a3587a13b79f1,
        0x379ce279aac79874796407940e791e378fbd78d9e78b887897c787777857b783,
        0x89781a277fc277ded77c1f77a5b778a1776ef77545773a4772097707876eee76,
        0xd6a76bef76a7a7690b767a376642764e77639176241760f775fb275e7375d397,
        0x5c0375ad3759a7758807575d7563e755247540d752fb751ed750e274fdb74ed7,
        0x74dd774cda74be174aeb749f7749077481b74730746497456574483743a4742c,
        0x7741ed741167404073f6e73e9d73dcf73d0373c3973b7273aac739e873927738,
        0x68737aa736ee736347357c734c6734117335e732ad731fe73150730a372ff972,
        0xf4f72ea872e0172d5d72cb972c1772b7772ad872a3a7299d7290272868727cf7,
        0x2738726a27260c72579724e672454723c472334722a6722197218d7210272077,
        0x71fee71f6671edf71e5971dd471d5071ccc71c4a71bc971b4871ac871a49719c,
        0xb7194e718d271857717dc71762716e971671715f9715837150d7149771423713,
        0xaf7133c712ca71258711e77117771107710987102a70fbd70f5070ee370e7870,
        0xe0c70da270d3870ccf70c6670bfe70b9770b3070aca70a64709ff7099a709367,
        0x08d3708707080d707ab7074a706e97068970629705ca7056b7050c704af70451,
        0x703f4703987033c702e0702857022b701d0701777011d700c57006c700146ffb,
        0xd6ff666ff0f6feb96fe636fe0d6fdb86fd646fd0f6fcbc6fc686fc156fbc26fb,
        0x706fb1e6facc6fa7b6fa2a6f9da6f98a6f93a6f8eb6f89c6f84d6f7ff6f7b16f,
        0x7636f7166f6c96f67c6f6306f5e46f5986f54d6f5026f4b76f46d6f4236f3d96,
        0xf3906f3466f2fe6f2b56f26d6f2256f1dd6f1966f14f6f1086f0c26f07b6f036,
        0x6eff06efab6ef656ef216eedc6ee986ee546ee106edcd6ed8a6ed476ed046ecc,
        0x26ec7f6ec3e6ebfc6ebba6eb796eb386eaf86eab76ea776ea376e9f86e9b86e9,
        0x796e93a6e8fb6e8bd6e87e6e8406e8036e7c56e7886e74b6e70e6e6d16e6946e,
        0x6586e61c6e5e06e5a56e5696e52e6e4f36e4b86e47e6e4446e4096e3cf6e3966,
        0xe35c6e3236e2ea6e2b16e2786e23f6e2076e1cf6e1976e15f6e1286e0f06e0b9,
        0x6e0826e04b6e0156dfde6dfa86df726df3c6df066ded16de9b6de666de316ddf,
        0xc6ddc76dd936dd5f6dd2a6dcf76dcc36dc8f6dc5c6dc286dbf56dbc26db8f6db,
        0x5d6db2a6daf86dac66da946da626da306d9ff6d9cd6d99c6d96b6d93a6d90a6d,
        0x8d96d8a96d8786d8486d8186d7e86d7b96d7896d75a6d72b6d6fb6d6cc6d69e6,
        0xd66f6d6416d6126d5e46d5b66d5886d55a6d52d6d4ff6d4d26d4a46d4776d44a,
        0x6d41d6d3f16d3c46d3986d36c6d33f6d3136d2e76d2bc6d2906d2656d2396d20,
        0xe6d1e36d1b86d18d6d1626d1386d10d6d0e36d0b96d08f6d0656d03b6d0116cf,
        0xe76cfbe6cf946cf6b6cf426cf196cef06cec76ce9f6ce766ce4e6ce266cdfd6c,
        0xdd56cdad6cd866cd5e6cd366cd0f6cce76ccc06cc996cc726cc4b6cc246cbfe6,
        0xcbd76cbb06cb8a6cb646cb3e6cb186caf26cacc6caa66ca816ca5b6ca366ca10,
        0x6c9eb6c9c66c9a16c97c6c9576c9336c90e6c8ea6c8c56c8a16c87d6c8596c83,
        0x56c8116c7ed6c7ca6c7a66c7836c75f6c73c6c7196c6f66c6d36c6b06c68d6c6,
        0x6a6c6486c6256c6036c5e16c5be6c59c6c57a6c5586c5376c5156c4f36c4d26c,
        0x4b06c48f6c46e6c44c6c42b6c40a6c3e96c3c96c3a86c3876c3676c3466c3266,
        0xc3066c2e56c2c56c2a56c2856c2666c2466c2266c2076c1e76c1c86c1a86c189,
        0x6c16a6c14b6c12c6c10d6c0ee6c0d06c0b16c0926c0746c0566c0376c0196bff,
        0xb6bfdd6bfbf6bfa16bf836bf656bf486bf2a6bf0d6beef6bed26beb56be986be,
        0x7b6be5e6be416be246be076bdea6bdce6bdb16bd956bd786bd5c6bd406bd246b,
        0xd086bcec6bcd06bcb46bc986bc7c6bc616bc456bc2a6bc0e6bbf36bbd86bbbd6,
        0xbba26bb876bb6c6bb516bb366bb1b6bb016bae66bacc6bab16ba976ba7d6ba62,
        0x6ba486ba2e6ba146b9fa6b9e16b9c76b9ad6b9936b97a6b9606b9476b92e6b91,
        0x46b8fb6b8e26b8c96b8b06b8976b87e6b8656b84d6b8346b81c6b8036b7eb6b7,
        0xd26b7ba6b7a26b78a6b7716b7596b7416b72a6b7126b6fa6b6e26b6cb6b6b36b,
        0x69c6b6846b66d6b6556b63e6b6276b6106b5f96b5e26b5cb6b5b46b59e6b5876,
        0xb5706b55a6b5436b52d6b5166b5006b4ea6b4d46b4bd6b4a76b4916b47b6b466,
        0x6b4506b43a6b4246b40f6b3f96b3e46b3ce6b3b96b3a46b38e6b3796b3646b34,
        0xf6b33a6b3256b3106b2fc6b2e76b2d26b2bd6b2a96b2946b2806b26c6b2576b2,
        0x436b22f6b21b6b2076b1f36b1df6b1cb6b1b76b1a36b1906b17c6b1686b1556b,
        0x1416b12e6b11b6b1076b0f46b0e16b0ce6b0bb6b0a86b0956b0826b06f6b05d6,
        0xb04a6b0376b0256b0126b0006afed6afdb6afc96afb66afa46af926af806af6e,
        0x6af5c6af4a6af396af276af156af036aef26aee06aecf6aebd6aeac6ae9b6ae8,
        0xa6ae786ae676ae566ae456ae346ae236ae126ae026adf16ade06add06adbf6ad,
        0xaf6ad9e6ad8e6ad7d6ad6d6ad5d6ad4d6ad3d6ad2d6ad1d6ad0d6acfd6aced6a,
        0xcdd6accd6acbe6acae6ac9f6ac8f6ac806ac706ac616ac526ac436ac336ac246,
        0xac156ac066abf76abe86abda6abcb6abbc6abad6ab9f6ab906ab826ab736ab65,
        0x6ab576ab486ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad86aaca6aabc6aaa,
        0xf6aaa16aa936aa866aa786aa6b6aa5e6aa506aa436aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9db6a9ce6a9c26a9b56a9a86a99c6a98f6a9836a9766a96a6a,
        0x95e6a9526a9456a9396a92d6a9216a9156a9096a8fd6a8f26a8e66a8da6a8cf6,
        0xa8c36a8b76a8ac6a8a16a8956a88a6a87f6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8266a81c6a8116a8066a7fc6a7f16a7e76a7dc6a7d26a7c76a7bd6a7b,
        0x36a7a96a79e6a7946a78a6a7806a7766a76d6a7636a7596a74f6a7466a73c6a7,
        0x326a7296a71f6a7166a70d6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6aa6a6a16a6986a6906a6876a67f6a6766a66e6a6656a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60e6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x36a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5116a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7afec7af9c7aeff7ae197acf17ab907a9fb7a83a7a6587a45a7a2457a02279df,
        0x679bc27998b7975579522792f4790cb78ea978c8f78a7e78875786757847f782,
        0x92780ae77ed477d0377b3a7797b777c57761777472772d47713e76fb076e2a76,
        0xcaa76b32769c076855766f1765937643a762e77619b7605375f1175dd575c9d7,
        0x5b6a75a3c75912757ed756cc755b0754977538375273751667505d74f5874e56,
        0x74d5874c5d74b6574a707497f74890747a5746bc745d6744f374413743357425,
        0x974181740aa73fd673f0573e3673d6973c9e73bd573b0e73a4a73987738c7738,
        0x087374c73691735d8735207346b733b77330573255731a6730f97304e72fa472,
        0xefb72e5472daf72d0b72c6872bc772b2772a88729eb7294f728b57281b727837,
        0x26ec72657725c27252f7249d7240c7237c722ed7225f721d272147720bc72033,
        0x71faa71f2371e9c71e1671d9271d0e71c8b71c0971b8871b0871a8971a0a7198,
        0xd7191071894718197179f71725716ad71635715be71547714d27145d713e9713,
        0x7571303712917121f711af7113f710d07106170ff370f8670f1970ead70e4270,
        0xdd770d6d70d0470c9b70c3270bcb70b6370afd70a9770a31709cd70968709047,
        0x08a17083e707dc7077b7071a706b970659705f97059a7053b704dd7048070423,
        0x703c67036a7030e702b370258701fd701a37014a700f170098700406ffe86ff9,
        0x16ff3a6fee46fe8e6fe386fde36fd8e6fd396fce56fc926fc3e6fbec6fb996fb,
        0x476faf56faa46fa536fa026f9b26f9626f9126f8c36f8746f8266f7d86f78a6f,
        0x73c6f6ef6f6a26f6566f60a6f5be6f5726f5276f4dc6f4926f4486f3fe6f3b46,
        0xf36b6f3226f2d96f2916f2496f2016f1ba6f1726f12b6f0e56f09e6f0586f013,
        0x6efcd6ef886ef436eefe6eeba6ee766ee326edee6edab6ed686ed256ece36eca,
        0x06ec5e6ec1d6ebdb6eb9a6eb596eb186ead86ea976ea576ea176e9d86e9996e9,
        0x596e91b6e8dc6e89e6e85f6e8226e7e46e7a66e7696e72c6e6ef6e6b36e6766e,
        0x63a6e5fe6e5c36e5876e54c6e5116e4d66e49b6e4616e4266e3ec6e3b36e3796,
        0xe33f6e3066e2cd6e2946e25c6e2236e1eb6e1b36e17b6e1436e10c6e0d56e09e,
        0x6e0676e0306dff96dfc36df8d6df576df216deeb6deb66de816de4b6de176dde,
        0x26ddad6dd796dd456dd106dcdd6dca96dc756dc426dc0f6dbdc6dba96db766db,
        0x436db116dadf6daad6da7b6da496da186d9e66d9b56d9846d9536d9226d8f16d,
        0x8c16d8906d8606d8306d8006d7d06d7a16d7716d7426d7136d6e46d6b56d6866,
        0xd6586d6296d5fb6d5cd6d59f6d5716d5436d5166d4e86d4bb6d48e6d4616d434,
        0x6d4076d3da6d3ae6d3826d3556d3296d2fd6d2d26d2a66d27a6d24f6d2246d1f,
        0x86d1cd6d1a26d1786d14d6d1226d0f86d0ce6d0a46d07a6d0506d0266cffc6cf,
        0xd36cfa96cf806cf576cf2e6cf056cedc6ceb36ce8b6ce626ce3a6ce116cde96c,
        0xdc16cd996cd726cd4a6cd236ccfb6ccd46ccad6cc856cc5e6cc386cc116cbea6,
        0xcbc46cb9d6cb776cb516cb2b6cb056cadf6cab96ca936ca6e6ca486ca236c9fe,
        0x6c9d96c9b36c98f6c96a6c9456c9206c8fc6c8d76c8b36c88f6c86b6c8476c82,
        0x36c7ff6c7db6c7b86c7946c7716c74e6c72a6c7076c6e46c6c16c69e6c67c6c6,
        0x596c6376c6146c5f26c5d06c5ad6c58b6c5696c5486c5266c5046c4e26c4c16c,
        0x4a06c47e6c45d6c43c6c41b6c3fa6c3d96c3b86c3986c3776c3576c3366c3166,
        0xc2f66c2d56c2b56c2956c2766c2566c2366c2166c1f76c1d76c1b86c1996c17a,
        0x6c15b6c13c6c11d6c0fe6c0df6c0c06c0a26c0836c0656c0466c0286c00a6bfe,
        0xc6bfce6bfb06bf926bf746bf576bf396bf1c6befe6bee16bec36bea66be896be,
        0x6c6be4f6be326be156bdf96bddc6bdbf6bda36bd876bd6a6bd4e6bd326bd166b,
        0xcfa6bcde6bcc26bca66bc8a6bc6f6bc536bc386bc1c6bc016bbe66bbca6bbaf6,
        0xbb946bb796bb5e6bb446bb296bb0e6baf36bad96babf6baa46ba8a6ba706ba55,
        0x6ba3b6ba216ba076b9ed6b9d46b9ba6b9a06b9876b96d6b9546b93a6b9216b90,
        0x86b8ef6b8d66b8bd6b8a46b88b6b8726b8596b8406b8286b80f6b7f76b7de6b7,
        0xc66b7ae6b7966b77d6b7656b74d6b7356b71e6b7066b6ee6b6d66b6bf6b6a76b,
        0x6906b6786b6616b64a6b6336b61c6b6046b5ed6b5d76b5c06b5a96b5926b57b6,
        0xb5656b54e6b5386b5216b50b6b4f56b4df6b4c86b4b26b49c6b4866b4706b45b,
        0x6b4456b42f6b41a6b4046b3ee6b3d96b3c46b3ae6b3996b3846b36f6b35a6b34,
        0x56b3306b31b6b3066b2f16b2dc6b2c86b2b36b29f6b28a6b2766b2616b24d6b2,
        0x396b2256b2116b1fd6b1e96b1d56b1c16b1ad6b1996b1866b1726b15f6b14b6b,
        0x1386b1246b1116b0fe6b0eb6b0d76b0c46b0b16b09e6b08c6b0796b0666b0536,
        0xb0416b02e6b01b6b0096aff66afe46afd26afc06afad6af9b6af896af776af65,
        0x6af536af416af306af1e6af0c6aefb6aee96aed86aec66aeb56aea36ae926ae8,
        0x16ae706ae5f6ae4e6ae3d6ae2c6ae1b6ae0a6adf96ade96add86adc76adb76ad,
        0xa66ad966ad866ad756ad656ad556ad456ad356ad256ad156ad056acf56ace56a,
        0xcd56acc66acb66aca66ac976ac876ac786ac696ac596ac4a6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd26abc36abb56aba66ab976ab896ab7a6ab6c6ab5e,
        0x6ab4f6ab416ab336ab256ab176ab096aafb6aaed6aadf6aad16aac36aab66aaa,
        0x86aa9a6aa8d6aa7f6aa726aa646aa576aa4a6aa3d6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e16a9d56a9c86a9bb6a9af6a9a26a9966a9896a97d6a9706a9646a,
        0x9586a94c6a93f6a9336a9276a91b6a90f6a9036a8f86a8ec6a8e06a8d46a8c96,
        0xa8bd6a8b26a8a66a89b6a8906a8846a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8166a80c6a8016a7f66a7ec6a7e16a7d76a7cc6a7c26a7b86a7a,
        0xe6a7a36a7996a78f6a7856a77b6a7716a7686a75e6a7546a74a6a7416a7376a7,
        0x2e6a7246a71b6a7116a7086a6ff6a6f66a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b76a6ae6a6a56a69c6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fa6a5f36a5eb,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5886a5826a57b6a5756a56e6a5686a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48b6a4876a4836a480,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 204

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
        checkHeight grid (reachTick 137 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 204 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 204 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 204 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 204 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 204 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 204 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P204
