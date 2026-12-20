import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fd753f4753e5753d0753b5753957536e7534375311752da7529e7525,
        0xd75216751cb7517a75125750cc7506e7500c74fa574f3b74ecd74e5c74de774d,
        0x6f74cf374c7574bf474b7074ae974a61749d674949748ba74829747967470274,
        0x66d745d67453e744a47440a7436f742d37423674198740fa7405b73fbc73f1c7,
        0x3e7d73ddd73d3d73c9c73bfc73b5c73abb73a1b7397b738db7383b7379c736fd,
        0x7365e735c07352173484733e77334a732ae7321273176730dc7304272fa872f0,
        0xf72e7672ddf72d4772cb172c1b72b8672af172a5d729ca72937728a572814727,
        0x83726f372664725d672548724bb7242e723a3723187228d722047217b720f372,
        0x06b71fe471f5e71ed971e5471dd071d4d71cca71c4871bc771b4671ac671a477,
        0x19c87194a718cd71850717d471759716de71664715eb71572714fa714827140b,
        0x713957131f712aa71235711c17114e710db7106970ff870f8770f1670ea770e3,
        0x770dc970d5a70ced70c8070c1370ba770b3c70ad170a67709fd709947092b708,
        0xc37085b707f47078d70727706c17065c705f7705927052f704cb704687040670,
        0x3a470343702e27028170221701c17016270103700a5700476ffea6ff8d6ff306,
        0xfed46fe786fe1d6fdc26fd676fd0d6fcb46fc5a6fc026fba96fb516faf96faa2,
        0x6fa4b6f9f46f99e6f9486f8f36f89e6f8496f7f56f7a16f74d6f6fa6f6a76f65,
        0x46f6026f5b06f55f6f50e6f4bd6f46c6f41c6f3cc6f37d6f32e6f2df6f2906f2,
        0x426f1f46f1a76f1596f10c6f0c06f0736f0276efdc6ef906ef456eefa6eeb06e,
        0xe666ee1c6edd26ed896ed406ecf76ecae6ec666ec1e6ebd76eb8f6eb486eb016,
        0xeabb6ea746ea2e6e9e96e9a36e95e6e9196e8d46e8906e84b6e8086e7c46e780,
        0x6e73d6e6fa6e6b86e6756e6336e5f16e5af6e56e6e52c6e4eb6e4ab6e46a6e42,
        0xa6e3ea6e3aa6e36a6e32b6e2eb6e2ad6e26e6e22f6e1f16e1b36e1756e1376e0,
        0xfa6e0bd6e0806e0436e0066dfca6df8e6df526df166dedb6de9f6de646de296d,
        0xdee6ddb46dd796dd3f6dd056dccc6dc926dc596dc1f6dbe66dbae6db756db3d6,
        0xdb046dacc6da946da5d6da256d9ee6d9b76d9806d9496d9126d8dc6d8a66d870,
        0x6d83a6d8046d7cf6d7996d7646d72f6d6fa6d6c56d6916d65c6d6286d5f46d5c,
        0x06d58d6d5596d5266d4f26d4bf6d48c6d45a6d4276d3f56d3c26d3906d35e6d3,
        0x2c6d2fb6d2c96d2986d2676d2366d2056d1d46d1a36d1736d1436d1136d0e36d,
        0x0b36d0836d0536d0246cff56cfc56cf966cf686cf396cf0a6cedc6ceae6ce7f6,
        0xce516ce236cdf66cdc86cd9b6cd6d6cd406cd136cce66ccb96cc8c6cc606cc33,
        0x6cc076cbdb6cbaf6cb836cb576cb2c6cb006cad56caa96ca7e6ca536ca286c9f,
        0xe6c9d36c9a86c97e6c9546c92a6c8ff6c8d66c8ac6c8826c8586c82f6c8066c7,
        0xdc6c7b36c78a6c7626c7396c7106c6e86c6bf6c6976c66f6c6476c61f6c5f76c,
        0x5cf6c5a86c5806c5596c5316c50a6c4e36c4bc6c4956c46f6c4486c4226c3fb6,
        0xc3d56c3af6c3896c3636c33d6c3176c2f16c2cc6c2a66c2816c25c6c2366c211,
        0x6c1ec6c1c86c1a36c17e6c15a6c1356c1116c0ed6c0c86c0a46c0806c05d6c03,
        0x96c0156bff26bfce6bfab6bf886bf646bf416bf1e6befb6bed96beb66be936be,
        0x716be4e6be2c6be0a6bde86bdc66bda46bd826bd606bd3f6bd1d6bcfb6bcda6b,
        0xcb96bc986bc766bc556bc346bc146bbf36bbd26bbb16bb916bb716bb506bb306,
        0xbb106baf06bad06bab06ba906ba706ba516ba316ba126b9f26b9d36b9b46b995,
        0x6b9766b9576b9386b9196b8fa6b8dc6b8bd6b89f6b8806b8626b8446b8266b80,
        0x76b7e96b7cc6b7ae6b7906b7726b7556b7376b71a6b6fd6b6df6b6c26b6a56b6,
        0x886b66b6b64e6b6316b6156b5f86b5db6b5bf6b5a36b5866b56a6b54e6b5326b,
        0x5166b4fa6b4de6b4c26b4a66b48b6b46f6b4546b4386b41d6b4016b3e66b3cb6,
        0xb3b06b3956b37a6b35f6b3456b32a6b30f6b2f56b2da6b2c06b2a66b28b6b271,
        0x6b2576b23d6b2236b2096b1ef6b1d56b1bc6b1a26b1896b16f6b1566b13c6b12,
        0x36b10a6b0f16b0d86b0bf6b0a66b08d6b0746b05b6b0436b02a6b0126aff96af,
        0xe16afc96afb06af986af806af686af506af386af206af096aef16aed96aec26a,
        0xeaa6ae936ae7b6ae646ae4d6ae366ae1e6ae076adf06adda6adc36adac6ad956,
        0xad7f6ad686ad516ad3b6ad256ad0e6acf86ace26accc6acb56ac9f6ac8a6ac74,
        0x6ac5e6ac486ac326ac1d6ac076abf26abdc6abc76abb16ab9c6ab876ab726ab5,
        0xd6ab486ab336ab1e6ab096aaf46aae06aacb6aab66aaa26aa8d6aa796aa656aa,
        0x506aa3c6aa286aa146aa006a9ec6a9d86a9c46a9b06a99c6a9896a9756a9626a,
        0x94e6a93b6a9276a9146a9016a8ed6a8da6a8c76a8b46a8a16a88e6a87c6a8696,
        0xa8566a8436a8316a81e6a80c6a7f96a7e76a7d46a7c26a7b06a79e6a78c6a77a,
        0x6a7686a7566a7446a7326a7206a70f6a6fd6a6ec6a6da6a6c96a6b76a6a66a69,
        0x56a6836a6726a6616a6506a63f6a62e6a61d6a60c6a5fb6a5eb6a5da6a5c96a5,
        0xb96a5a86a5986a5886a5776a5676a5576a5476a5376a5276a5176a5076a4f76a,
        0x4e76a4d76a4c76a4b86a4a86a4996a4896a47a6a46a6a45b6a44c6a43c6a42d6,
        0xa41e6a40f6a4006a3f16a3e26a3d36a3c56a3b66a3a76a3996a38a6a37c6a36d,
        0x6a35f6a3506a3426a3346a3266a3186a30a6a2fc6a2ee6a2e06a2d26a2c46a2b,
        0x66a2a96a29b6a28e6a2806a2736a2656a2586a24a6a23d6a2306a2236a2166a2,
        0x096a1fc6a1ef6a1e26a1d56a1c86a1bc6a1af6a1a26a1966a1896a17d6a1716a,
        0x1646a1586a14c6a1406a1336a1276a11b6a10f6a1036a0f86a0ec6a0e06a0d46,
        0xa0c96a0bd6a0b26a0a66a09b6a08f6a0846a0796a06e6a0626a0576a04c6a041,
        0x6a0366a02c6a0216a0166a00b6a00169ff669feb69fe169fd669fcc69fc269fb,
        0x769fad69fa369f9969f8f69f8569f7b69f7169f6769f5d69f5369f4a69f4069f,
        0x3669f2d69f2369f1a69f1169f0769efe69ef569eec69ee269ed969ed069ec769,
        0xebf69eb669ead69ea469e9b69e9369e8a69e8269e7969e7169e6969e6069e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0869e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc669dbe69db769db069da969da269d9b69d9,
        0x569d8e69d8769d8069d7a69d7369d6d69d6669d6069d5a69d5369d4d69d4769d,
        0x4169d3b69d3569d2f69d2969d2369d1d69d1869d1269d0c69d0769d0169cfc69,
        0xcf669cf169cec69ce769ce169cdc69cd769cd269ccd69cc869cc469cbf69cba6,
        0x9cb569cb169cac69ca869ca369c9f69c9b69c9769c9269c8e69c8a69c8669c82,
        0x69c7e69c7a69c7769c7369c6f69c6c69c6869c6469c6169c5e69c5a69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3c69c3a69c3769c3469c3269c,
        0x3069c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753fe753f8753ec753db753c3753a575382753597532a752f6752bc7527d7523,
        0x9751f0751a275150750f87509d7503d74fd874f7074f0474e9574e2174dab74d,
        0x3174cb474c3474bb274b2c74aa574a1b7498f7490174871747df7474c746b774,
        0x62174589744f174457743bc7432074284741e674149740aa7400b73f6c73ecc7,
        0x3e2c73d8c73cec73c4c73bab73b0b73a6b739cb7392b7388b737eb7374c736ad,
        0x7360e73570734d27343573398732fb7325f731c4731297308e72ff472f5b72ec,
        0x272e2a72d9372cfc72c6672bd072b3b72aa772a1372980728ee7285c727cb727,
        0x3b726ac7261d7258f7250172474723e87235d722d272248721bf72137720af72,
        0x02871fa171f1b71e9671e1271d8e71d0b71c8971c0771b8671b0671a8671a077,
        0x19897190b7188e71812717967171b716a171627715ae71535714be71446713d0,
        0x7135a712e47126f711fb7118871115710a27103070fbf70f4e70ede70e6f70e0,
        0x070d9170d2370cb670c4970bdd70b7170b0670a9c70a32709c87095f708f7708,
        0x8f70827707c07075a706f47068e70629705c470560704fd7049a70437703d570,
        0x37370312702b170251701f17019270133700d470076700186ffbb6ff5e6ff026,
        0xfea66fe4b6fdef6fd956fd3a6fce06fc876fc2e6fbd56fb7d6fb256facd6fa76,
        0x6fa1f6f9c96f9736f91d6f8c86f8736f81f6f7cb6f7776f7236f6d06f67e6f62,
        0xb6f5d96f5876f5366f4e56f4946f4446f3f46f3a46f3556f3066f2b76f2696f2,
        0x1b6f1cd6f1806f1336f0e66f0996f04d6f0016efb66ef6b6ef206eed56ee8b6e,
        0xe416edf76edad6ed646ed1b6ecd36ec8a6ec426ebfa6ebb36eb6c6eb256eade6,
        0xea976ea516ea0b6e9c66e9806e93b6e8f66e8b26e86e6e8296e7e66e7a26e75f,
        0x6e71c6e6d96e6966e6546e6126e5d06e58e6e54d6e50c6e4cb6e48a6e44a6e40,
        0xa6e3ca6e38a6e34a6e30b6e2cc6e28d6e24e6e2106e1d26e1946e1566e1196e0,
        0xdb6e09e6e0616e0256dfe86dfac6df706df346def86debd6de826de476de0c6d,
        0xdd16dd976dd5c6dd226dce86dcaf6dc756dc3c6dc036dbca6db916db596db206,
        0xdae86dab06da796da416da0a6d9d26d99b6d9646d92e6d8f76d8c16d88b6d855,
        0x6d81f6d7e96d7b46d77e6d7496d7146d6e06d6ab6d6776d6426d60e6d5da6d5a,
        0x66d5736d53f6d50c6d4d96d4a66d4736d4406d40e6d3db6d3a96d3776d3456d3,
        0x146d2e26d2b16d27f6d24e6d21d6d1ec6d1bc6d18b6d15b6d12b6d0fb6d0cb6d,
        0x09b6d06b6d03c6d00c6cfdd6cfae6cf7f6cf506cf226cef36cec56ce966ce686,
        0xce3a6ce0d6cddf6cdb16cd846cd576cd296ccfc6ccd06cca36cc766cc4a6cc1d,
        0x6cbf16cbc56cb996cb6d6cb416cb166caea6cabf6ca946ca696ca3e6ca136c9e,
        0x86c9be6c9936c9696c93f6c9146c8ea6c8c16c8976c86d6c8446c81a6c7f16c7,
        0xc86c79f6c7766c74d6c7246c6fc6c6d36c6ab6c6836c65b6c6336c60b6c5e36c,
        0x5bb6c5946c56c6c5456c51e6c4f76c4d06c4a96c4826c45b6c4356c40e6c3e86,
        0xc3c26c39c6c3756c3506c32a6c3046c2de6c2b96c2936c26e6c2496c2246c1ff,
        0x6c1da6c1b56c1906c16c6c1476c1236c0ff6c0da6c0b66c0926c06e6c04b6c02,
        0x76c0036bfe06bfbc6bf996bf766bf536bf306bf0d6beea6bec76bea56be826be,
        0x606be3d6be1b6bdf96bdd76bdb56bd936bd716bd4f6bd2e6bd0c6bceb6bcc96b,
        0xca86bc876bc666bc456bc246bc036bbe26bbc26bba16bb816bb606bb406bb206,
        0xbb006bae06bac06baa06ba806ba616ba416ba216ba026b9e36b9c36b9a46b985,
        0x6b9666b9476b9286b90a6b8eb6b8cc6b8ae6b88f6b8716b8536b8356b8166b7f,
        0x86b7db6b7bd6b79f6b7816b7646b7466b7296b70b6b6ee6b6d16b6b36b6966b6,
        0x796b65d6b6406b6236b6066b5ea6b5cd6b5b16b5946b5786b55c6b5406b5246b,
        0x5086b4ec6b4d06b4b46b4986b47d6b4616b4466b42a6b40f6b3f46b3d96b3be6,
        0xb3a36b3886b36d6b3526b3376b31d6b3026b2e86b2cd6b2b36b2986b27e6b264,
        0x6b24a6b2306b2166b1fc6b1e26b1c96b1af6b1956b17c6b1626b1496b1306b11,
        0x76b0fd6b0e46b0cb6b0b26b0996b0816b0686b04f6b0376b01e6b0066afed6af,
        0xd56afbc6afa46af8c6af746af5c6af446af2c6af146aefd6aee56aecd6aeb66a,
        0xe9e6ae876ae706ae586ae416ae2a6ae136adfc6ade56adce6adb76ada16ad8a6,
        0xad736ad5d6ad466ad306ad196ad036aced6acd76acc16acaa6ac946ac7f6ac69,
        0x6ac536ac3d6ac276ac126abfc6abe76abd16abbc6aba76ab926ab7c6ab676ab5,
        0x26ab3d6ab286ab136aaff6aaea6aad56aac16aaac6aa986aa836aa6f6aa5a6aa,
        0x466aa326aa1e6aa0a6a9f66a9e26a9ce6a9ba6a9a66a9936a97f6a96b6a9586a,
        0x9446a9316a91e6a90a6a8f76a8e46a8d16a8be6a8ab6a8986a8856a8726a85f6,
        0xa84d6a83a6a8276a8156a8026a7f06a7de6a7cb6a7b96a7a76a7956a7836a771,
        0x6a75f6a74d6a73b6a7296a7186a7066a6f46a6e36a6d16a6c06a6ae6a69d6a68,
        0xc6a67b6a66a6a6586a6476a6366a6266a6156a6046a5f36a5e26a5d26a5c16a5,
        0xb16a5a06a5906a57f6a56f6a55f6a54f6a53f6a52f6a51f6a50f6a4ff6a4ef6a,
        0x4df6a4cf6a4c06a4b06a4a06a4916a4816a4726a4636a4536a4446a4356a4266,
        0xa4176a4086a3f96a3ea6a3db6a3cc6a3bd6a3af6a3a06a3916a3836a3746a366,
        0x6a3586a3496a33b6a32d6a31f6a3116a3036a2f56a2e76a2d96a2cb6a2bd6a2b,
        0x06a2a26a2946a2876a2796a26c6a25e6a2516a2446a2376a2296a21c6a20f6a2,
        0x026a1f56a1e86a1dc6a1cf6a1c26a1b56a1a96a19c6a1906a1836a1776a16a6a,
        0x15e6a1526a1466a1396a12d6a1216a1156a1096a0fe6a0f26a0e66a0da6a0cf6,
        0xa0c36a0b76a0ac6a0a06a0956a08a6a07e6a0736a0686a05d6a0526a0476a03c,
        0x6a0316a0266a01b6a0116a00669ffb69ff169fe669fdc69fd169fc769fbc69fb,
        0x269fa869f9e69f9469f8a69f8069f7669f6c69f6269f5869f4e69f4569f3b69f,
        0x3269f2869f1f69f1569f0c69f0369ef969ef069ee769ede69ed569ecc69ec369,
        0xeba69eb169ea969ea069e9769e8f69e8669e7e69e7569e6d69e6469e5c69e546,
        0x9e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0569dfd69df569dee,
        0x69de669ddf69dd869dd069dc969dc269dbb69db469dad69da669d9f69d9869d9,
        0x169d8a69d8469d7d69d7769d7069d6a69d6369d5d69d5669d5069d4a69d4469d,
        0x3e69d3869d3269d2c69d2669d2069d1a69d1569d0f69d0a69d0469cff69cf969,
        0xcf469cee69ce969ce469cdf69cda69cd569cd069ccb69cc669cc169cbc69cb86,
        0x9cb369caf69caa69ca669ca169c9d69c9969c9469c9069c8c69c8869c8469c80,
        0x69c7c69c7869c7569c7169c6d69c6a69c6669c6369c5f69c5c69c5969c5569c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2769c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1469c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 181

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
        checkHeight grid (reachTick 135 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 181 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 181 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 181 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 181 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 181 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 181 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P181
