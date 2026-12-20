import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ff876fe076fb776f7f76f3876ee276e7d76e0a76d8a76cfe76c6476bc,
        0x076b1176a5876995768cb767f87671e7663e765577646c7637c762877618f760,
        0x9475f9675e9675d9475c9075b8b75a86759807587a757747566d755677546275,
        0x35e7525a751587505674f5674e5874d5a74c5e74b6474a6b749747487f7478b7,
        0x4699745a9744bb743cf742e5741fc741157403173f4e73e6d73d8e73cb073bd5,
        0x73afc73a247394e7387a737a8736d7736097353c73471733a7732e07321a7315,
        0x57309272fd272f1272e5472d9872cdd72c2472b6c72ab672a027294e7289d727,
        0xed7273e72690725e47253972490723e8723417229c721f772154720b37201271,
        0xf7371ed571e3871d9c71d0271c6871bd071b3971aa371a0e7197a718e7718557,
        0x17c471734716a5716187158b714ff71474713ea71361712d971251711cb71145,
        0x710c17103d70fba70f3870eb770e3770db770d3870cbb70c3d70bc170b4570ac,
        0xb70a50709d77095f708e77086f707f9707837070e7069a70626705b370541704,
        0xcf7045e703ee7037e7030f702a070233701c570159700ed70081700166ffac6f,
        0xf426fed96fe716fe096fda16fd3a6fcd46fc6e6fc096fba46fb406fadc6fa796,
        0xfa176f9b46f9536f8f16f8916f8316f7d16f7726f7136f6b56f6576f5f96f59c,
        0x6f5406f4e46f4886f42d6f3d26f3786f31e6f2c56f26c6f2136f1bb6f1636f10,
        0xc6f0b56f05e6f0086efb36ef5d6ef086eeb46ee5f6ee0c6edb86ed656ed126ec,
        0xc06ec6e6ec1c6ebcb6eb7a6eb296ead96ea896ea3a6e9eb6e99c6e94d6e8ff6e,
        0x8b16e8646e8166e7ca6e77d6e7316e6e56e6996e64e6e6036e5b86e56e6e5246,
        0xe4da6e4916e4476e3ff6e3b66e36e6e3266e2de6e2966e24f6e2086e1c26e17b,
        0x6e1356e0f06e0aa6e0656e0206dfdb6df976df526df0f6decb6de876de446de0,
        0x16ddbf6dd7c6dd3a6dcf86dcb76dc756dc346dbf36dbb26db726db326daf26da,
        0xb26da726da336d9f46d9b56d9776d9386d8fa6d8bc6d87e6d8416d8046d7c66d,
        0x78a6d74d6d7116d6d46d6986d65d6d6216d5e66d5aa6d56f6d5356d4fa6d4c06,
        0xd4866d44c6d4126d3d86d39f6d3666d32d6d2f46d2bb6d2836d24b6d2136d1db,
        0x6d1a36d16c6d1346d0fd6d0c66d08f6d0596d0236cfec6cfb66cf806cf4b6cf1,
        0x56cee06ceab6ce766ce416ce0c6cdd86cda36cd6f6cd3b6cd086ccd46cca06cc,
        0x6d6cc3a6cc076cbd46cba16cb6f6cb3d6cb0a6cad86caa66ca756ca436ca126c,
        0x9e06c9af6c97e6c94e6c91d6c8ec6c8bc6c88c6c85c6c82c6c7fc6c7cc6c79d6,
        0xc76e6c73e6c70f6c6e16c6b26c6836c6556c6266c5f86c5ca6c59c6c56e6c541,
        0x6c5136c4e66c4b96c48b6c45e6c4326c4056c3d86c3ac6c3806c3536c3276c2f,
        0xb6c2d06c2a46c2786c24d6c2226c1f76c1cc6c1a16c1766c14b6c1216c0f66c0,
        0xcc6c0a26c0786c04e6c0246bffa6bfd16bfa76bf7e6bf556bf2c6bf036beda6b,
        0xeb16be896be606be386be106bde76bdbf6bd976bd706bd486bd206bcf96bcd16,
        0xbcaa6bc836bc5c6bc356bc0e6bbe86bbc16bb9a6bb746bb4e6bb286bb026badc,
        0x6bab66ba906ba6a6ba456ba1f6b9fa6b9d56b9b06b98b6b9666b9416b91c6b8f,
        0x86b8d36b8af6b88b6b8666b8426b81e6b7fa6b7d76b7b36b78f6b76c6b7486b7,
        0x256b7026b6df6b6bc6b6996b6766b6536b6316b60e6b5ec6b5c96b5a76b5856b,
        0x5636b5416b51f6b4fd6b4db6b4ba6b4986b4776b4556b4346b4136b3f26b3d16,
        0xb3b06b38f6b36f6b34e6b32e6b30d6b2ed6b2cc6b2ac6b28c6b26c6b24c6b22c,
        0x6b20d6b1ed6b1cd6b1ae6b18f6b16f6b1506b1316b1126b0f36b0d46b0b56b09,
        0x66b0786b0596b03b6b01c6affe6afe06afc26afa46af866af686af4a6af2c6af,
        0x0f6aef16aed46aeb66ae996ae7b6ae5e6ae416ae246ae076adea6adce6adb16a,
        0xd946ad786ad5b6ad3f6ad236ad066acea6acce6acb26ac966ac7a6ac5e6ac436,
        0xac276ac0c6abf06abd56abb96ab9e6ab836ab686ab4d6ab326ab176aafc6aae1,
        0x6aac76aaac6aa926aa776aa5d6aa436aa286aa0e6a9f46a9da6a9c06a9a66a98,
        0xc6a9736a9596a9406a9266a90d6a8f36a8da6a8c16a8a86a88e6a8756a85c6a8,
        0x446a82b6a8126a7f96a7e16a7c86a7b06a7976a77f6a7676a74f6a7366a71e6a,
        0x7066a6ef6a6d76a6bf6a6a76a6906a6786a6606a6496a6326a61a6a6036a5ec6,
        0xa5d56a5be6a5a76a5906a5796a5626a54b6a5356a51e6a5086a4f16a4db6a4c4,
        0x6a4ae6a4986a4826a46c6a4566a4406a42a6a4146a3fe6a3e96a3d36a3bd6a3a,
        0x86a3936a37d6a3686a3536a33d6a3286a3136a2fe6a2e96a2d46a2c06a2ab6a2,
        0x966a2826a26d6a2596a2446a2306a21b6a2076a1f36a1df6a1cb6a1b76a1a36a,
        0x18f6a17b6a1676a1546a1406a12c6a1196a1056a0f26a0df6a0cb6a0b86a0a56,
        0xa0926a07f6a06c6a0596a0466a0336a0216a00e69ffb69fe969fd669fc469fb1,
        0x69f9f69f8d69f7b69f6869f5669f4469f3269f2069f0f69efd69eeb69ed969ec,
        0x869eb669ea569e9369e8269e7069e5f69e4e69e3d69e2c69e1b69e0a69df969d,
        0xe869dd769dc669db669da569d9469d8469d7369d6369d5369d4269d3269d2269,
        0xd1269d0269cf269ce269cd269cc269cb269ca269c9369c8369c7469c6469c556,
        0x9c4569c3669c2769c1769c0869bf969bea69bdb69bcc69bbd69bae69ba069b91,
        0x69b8269b7469b6569b5769b4869b3a69b2b69b1d69b0f69b0169af369ae569ad,
        0x769ac969abb69aad69a9f69a9169a8469a7669a6969a5b69a4e69a4069a3369a,
        0x2669a1869a0b699fe699f1699e4699d7699ca699bd699b1699a4699976998b69,
        0x97e6997169965699596994c6994069934699286991b6990f69903698f7698eb6,
        0x98e0698d4698c8698bc698b1698a56989a6988e69883698776986c6986169856,
        0x6984a6983f69834698296981e6981469809697fe697f3697e9697de697d3697c,
        0x9697bf697b4697aa697a0697956978b69781697776976d69763697596974f697,
        0x466973c69732697296971f697166970c69703696f9696f0696e7696de696d569,
        0x6cc696c3696ba696b1696a86969f696966968e696856967c696746966b696636,
        0x965b696526964a696426963a696326962a696226961a696126960a69603695fb,
        0x695f3695ec695e4695dd695d5695ce695c7695bf695b8695b1695aa695a36959,
        0xc695956958e69588695816957a695736956d69566695606955a695536954d695,
        0x47695416953a695346952e69528695236951d69517695116950c695066950069,
        0x4fb694f6694f0694eb694e6694e0694db694d6694d1694cc694c7694c2694be6,
        0x94b9694b4694b0694ab694a6694a26949e6949969495694916948d6948969485,
        0x694816947d6947969475694716946e6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffc76fec76fcb76f9b76f5b76f0d76eaf76e4376dca76d4476cb176c1276b6,
        0x876ab4769f676930768617678a766ad765ca764e1763f3763017620a76110760,
        0x1475f1575e1475d1175c0d75b0875a02758fc757f6756ef755e9754e4753df75,
        0x2db751d8750d674fd574ed674dd874cdb74be074ae6749ef748f974804747117,
        0x46207453274444743597427074188740a273fbe73edd73dfd73d1e73c4273b68,
        0x73a8f739b8738e3738107373f7366f735a2734d67340b733437327c731b7730f,
        0x37303172f7172eb372df672d3a72c8072bc872b1172a5c729a8728f572844727,
        0x95726e77263a7258e724e47243b72394722ee72249721a6721037206271fc271,
        0xf2471e8671dea71d4f71cb571c1c71b8471aed71a58719c3719307189e7180c7,
        0x177c716ed7165e715d171545714b97142f713a57131c712957120e7118871103,
        0x7107f70ffc70f7970ef870e7770df770d7870cf970c7c70bff70b8370b0870a8,
        0xd70a147099b70922708ab70834707be70749706d470660705ed7057a70508704,
        0x9770426703b670346702d870269701fc7018f70123700b77004c6ffe16ff776f,
        0xf0e6fea56fe3d6fdd56fd6e6fd076fca16fc3c6fbd76fb726fb0e6faab6fa486,
        0xf9e56f9836f9226f8c16f8616f8016f7a16f7426f6e46f6856f6286f5cb6f56e,
        0x6f5126f4b66f45b6f4006f3a56f34b6f2f16f2986f23f6f1e76f18f6f1386f0e,
        0x06f08a6f0336efdd6ef886ef336eede6ee896ee356ede26ed8e6ed3c6ece96ec,
        0x976ec456ebf46eba26eb526eb016eab16ea626ea126e9c36e9746e9266e8d86e,
        0x88a6e83d6e7f06e7a36e7576e70b6e6bf6e6746e6286e5de6e5936e5496e4ff6,
        0xe4b56e46c6e4236e3da6e3926e34a6e3026e2ba6e2736e22c6e1e56e19f6e158,
        0x6e1126e0cd6e0876e0426dffd6dfb96df746df306deed6dea96de666de236dde,
        0x06dd9d6dd5b6dd196dcd76dc966dc556dc136dbd36db926db526db126dad26da,
        0x926da536da136d9d56d9966d9576d9196d8db6d89d6d8606d8226d7e56d7a86d,
        0x76b6d72f6d6f26d6b66d67a6d63f6d6036d5c86d58d6d5526d5176d4dd6d4a36,
        0xd4686d42f6d3f56d3bb6d3826d3496d3106d2d86d29f6d2676d22f6d1f76d1bf,
        0x6d1876d1506d1196d0e26d0ab6d0746d03e6d0076cfd16cf9b6cf666cf306cef,
        0xb6cec56ce906ce5b6ce276cdf26cdbe6cd896cd556cd216ccee6ccba6cc876cc,
        0x536cc206cbed6cbbb6cb886cb566cb236caf16cabf6ca8e6ca5c6ca2a6c9f96c,
        0x9c86c9976c9666c9356c9056c8d46c8a46c8746c8446c8146c7e46c7b56c7856,
        0xc7566c7276c6f86c6c96c69a6c66c6c63d6c60f6c5e16c5b36c5856c5576c52a,
        0x6c4fc6c4cf6c4a26c4756c4486c41b6c3ef6c3c26c3966c3696c33d6c3116c2e,
        0x66c2ba6c28e6c2636c2376c20c6c1e16c1b66c18b6c1616c1366c10c6c0e16c0,
        0xb76c08d6c0636c0396c00f6bfe66bfbc6bf936bf6a6bf406bf176beee6bec66b,
        0xe9d6be746be4c6be246bdfb6bdd36bdab6bd836bd5c6bd346bd0d6bce56bcbe6,
        0xbc976bc706bc496bc226bbfb6bbd46bbae6bb876bb616bb3b6bb156baef6bac9,
        0x6baa36ba7d6ba586ba326ba0d6b9e86b9c26b99d6b9786b9546b92f6b90a6b8e,
        0x66b8c16b89d6b8786b8546b8306b80c6b7e86b7c56b7a16b77e6b75a6b7376b7,
        0x136b6f06b6cd6b6aa6b6876b6656b6426b61f6b5fd6b5da6b5b86b5966b5746b,
        0x5526b5306b50e6b4ec6b4cb6b4a96b4886b4666b4456b4246b4036b3e26b3c16,
        0xb3a06b37f6b35e6b33e6b31d6b2fd6b2dd6b2bc6b29c6b27c6b25c6b23c6b21d,
        0x6b1fd6b1dd6b1be6b19e6b17f6b1606b1406b1216b1026b0e36b0c56b0a66b08,
        0x76b0696b04a6b02c6b00d6afef6afd16afb36af956af776af596af3b6af1d6af,
        0x006aee26aec56aea76ae8a6ae6d6ae506ae336ae166adf96addc6adbf6ada36a,
        0xd866ad696ad4d6ad316ad146acf86acdc6acc06aca46ac886ac6c6ac516ac356,
        0xac196abfe6abe26abc76abac6ab916ab756ab5a6ab3f6ab246ab0a6aaef6aad4,
        0x6aab96aa9f6aa846aa6a6aa506aa356aa1b6aa016a9e76a9cd6a9b36a9996a98,
        0x06a9666a94c6a9336a9196a9006a8e76a8cd6a8b46a89b6a8826a8696a8506a8,
        0x376a81e6a8066a7ed6a7d56a7bc6a7a46a78b6a7736a75b6a7436a72a6a7126a,
        0x6fa6a6e36a6cb6a6b36a69b6a6846a66c6a6556a63d6a6266a60f6a5f76a5e06,
        0xa5c96a5b26a59b6a5846a56e6a5576a5406a5296a5136a4fc6a4e66a4d06a4b9,
        0x6a4a36a48d6a4776a4616a44b6a4356a41f6a4096a3f36a3de6a3c86a3b36a39,
        0xd6a3886a3726a35d6a3486a3336a31e6a3096a2f46a2df6a2ca6a2b56a2a16a2,
        0x8c6a2776a2636a24e6a23a6a2266a2116a1fd6a1e96a1d56a1c16a1ad6a1996a,
        0x1856a1716a15d6a14a6a1366a1236a10f6a0fc6a0e86a0d56a0c26a0af6a09b6,
        0xa0886a0756a0626a0506a03d6a02a6a0176a00569ff269fdf69fcd69fbb69fa8,
        0x69f9669f8469f7169f5f69f4d69f3b69f2969f1769f0669ef469ee269ed069eb,
        0xf69ead69e9c69e8a69e7969e6869e5769e4569e3469e2369e1269e0169df069d,
        0xdf69dcf69dbe69dad69d9d69d8c69d7c69d6b69d5b69d4a69d3a69d2a69d1a69,
        0xd0a69cfa69cea69cda69cca69cba69caa69c9b69c8b69c7b69c6c69c5c69c4d6,
        0x9c3e69c2e69c1f69c1069c0169bf269be369bd469bc569bb669ba769b9869b8a,
        0x69b7b69b6c69b5e69b4f69b4169b3369b2469b1669b0869afa69aec69ade69ad,
        0x069ac269ab469aa669a9869a8b69a7d69a6f69a6269a5469a4769a3a69a2c69a,
        0x1f69a1269a05699f8699eb699de699d1699c4699b7699aa6999d699916998469,
        0x9786996b6995f69952699466993a6992e699216991569909698fd698f1698e66,
        0x98da698ce698c2698b7698ab6989f69894698886987d69872698666985b69850,
        0x698456983a6982f69824698196980e69803697f9697ee697e3697d9697ce697c,
        0x4697b9697af697a56979a69790697866977c69772697686975e697546974b697,
        0x41697376972d697246971a6971169707696fe696f5696ec696e2696d9696d069,
        0x6c7696be696b5696ac696a36969b6969269689696816967869670696676965f6,
        0x96576964e696466963e696366962e696266961e696166960e69606695ff695f7,
        0x695ef695e8695e0695d9695d2695ca695c3695bc695b5695ae695a7695a06959,
        0x9695926958b695846957d69577695706956a695636955d69556695506954a695,
        0x446953d69537695316952b69525695206951a695146950e6950969503694fe69,
        0x4f8694f3694ed694e8694e3694de694d9694d4694cf694ca694c5694c0694bb6,
        0x94b7694b2694ad694a9694a4694a06949b69497694936948f6948b6948769483,
        0x6947f6947b69477694736946f6946c6946869465694616945e6945a694576945,
        0x4694516944d6944a6944769445694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 188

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
        checkHeight grid (reachTick 133 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 188 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 188 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 188 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 188 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 188 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 188 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P188
