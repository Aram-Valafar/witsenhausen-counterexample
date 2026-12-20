import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fe753f7753ec753dc753c7753af75392753707534b75321752f3752c,
        0x17528b7525175213751d17518c75143750f7750a77505474fff74fa674f4a74e,
        0xeb74e8974e2574dbe74d5574cea74c7c74c0c74b9a74b2774ab174a3a749c174,
        0x946748cb7484d747cf7474f746ce7464c745c974545744c07443a743b47432d7,
        0x42a67421d741957410c7408373ff973f6f73ee573e5a73dd073d4573cbb73c30,
        0x73ba573b1a73a9073a057397b738f073866737dc73753736c973640735b77352,
        0xf734a67341e733977330f73289732027317c730f67307172fec72f6872ee472e,
        0x6172dde72d5b72cd972c5872bd772b5672ad672a57729d872959728db7285e72,
        0x7e172764726e87266d725f272578724fe724857240c723947231d722a57222f7,
        0x21b972143720ce7205a71fe671f7371f0071e8d71e1c71daa71d3a71cc971c5a,
        0x71bea71b7c71b0d71aa071a33719c67195a718ee7188371818717ae71744716d,
        0xb716727160a715a27153b714d47146e71408713a27133d712d97127571211711,
        0xae7114b710e9710877102670fc570f6570f0570ea570e4670de770d8970d2b70,
        0xccd70c7070c1370bb770b5b70b0070aa570a4a709f0709967093c708e37088a7,
        0x0832707da707837072b706d47067e70628705d27057d70528704d37047f7042b,
        0x703d77038470331702df7028c7023b701e97019870147700f7700a6700567000,
        0x76ffb86ff696ff1a6fecc6fe7e6fe306fde36fd966fd496fcfd6fcb16fc656fc,
        0x1a6fbce6fb836fb396faef6faa46fa5b6fa116f9c86f97f6f9376f8ee6f8a66f,
        0x85e6f8176f7d06f7896f7426f6fc6f6b66f6706f62a6f5e56f59f6f55b6f5166,
        0xf4d26f48e6f44a6f4066f3c36f3806f33d6f2fa6f2b86f2766f2346f1f26f1b1,
        0x6f1706f12f6f0ee6f0ae6f06d6f02d6efee6efae6ef6f6ef306eef16eeb26ee7,
        0x46ee356edf76edba6ed7c6ed3f6ed026ecc56ec886ec4b6ec0f6ebd36eb976eb,
        0x5b6eb206eae56eaaa6ea6f6ea346e9f96e9bf6e9856e94b6e9126e8d86e89f6e,
        0x8666e82d6e7f46e7bb6e7836e74b6e7136e6db6e6a36e66c6e6356e5fe6e5c76,
        0xe5906e5596e5236e4ed6e4b76e4816e44b6e4166e3e06e3ab6e3766e3416e30d,
        0x6e2d86e2a46e2706e23c6e2086e1d46e1a16e16e6e13a6e1076e0d46e0a26e06,
        0xf6e03d6e00b6dfd96dfa76df756df436df126dee16deaf6de7e6de4e6de1d6dd,
        0xec6ddbc6dd8c6dd5c6dd2c6dcfc6dccc6dc9d6dc6d6dc3e6dc0f6dbe06dbb16d,
        0xb826db546db256daf76dac96da9b6da6d6da406da126d9e56d9b76d98a6d95d6,
        0xd9306d9036d8d76d8aa6d87e6d8526d8256d7f96d7ce6d7a26d7766d74b6d71f,
        0x6d6f46d6c96d69e6d6736d6496d61e6d5f36d5c96d59f6d5756d54b6d5216d4f,
        0x76d4ce6d4a46d47b6d4516d4286d3ff6d3d66d3ad6d3856d35c6d3346d30b6d2,
        0xe36d2bb6d2936d26b6d2436d21c6d1f46d1cd6d1a56d17e6d1576d1306d1096d,
        0x0e26d0bb6d0956d06e6d0486d0226cffc6cfd66cfb06cf8a6cf646cf3e6cf196,
        0xcef46cece6cea96ce846ce5f6ce3a6ce156cdf16cdcc6cda76cd836cd5f6cd3b,
        0x6cd166ccf26cccf6ccab6cc876cc636cc406cc1d6cbf96cbd66cbb36cb906cb6,
        0xd6cb4a6cb276cb056cae26cac06ca9d6ca7b6ca596ca376ca156c9f36c9d16c9,
        0xaf6c98e6c96c6c94b6c9296c9086c8e76c8c66c8a56c8846c8636c8426c8226c,
        0x8016c7e16c7c06c7a06c7806c7606c7406c7206c7006c6e06c6c06c6a16c6816,
        0xc6626c6436c6236c6046c5e56c5c66c5a76c5886c5696c54b6c52c6c50e6c4ef,
        0x6c4d16c4b36c4946c4766c4586c43a6c41c6c3ff6c3e16c3c36c3a66c3886c36,
        0xb6c34e6c3306c3136c2f66c2d96c2bc6c29f6c2836c2666c2496c22d6c2106c1,
        0xf46c1d86c1bb6c19f6c1836c1676c14b6c12f6c1146c0f86c0dc6c0c16c0a56c,
        0x08a6c06e6c0536c0386c01d6c0026bfe76bfcc6bfb16bf966bf7c6bf616bf476,
        0xbf2c6bf126bef86bedd6bec36bea96be8f6be756be5b6be416be286be0e6bdf4,
        0x6bddb6bdc16bda86bd8f6bd756bd5c6bd436bd2a6bd116bcf86bcdf6bcc66bca,
        0xe6bc956bc7c6bc646bc4b6bc336bc1b6bc036bbea6bbd26bbba6bba26bb8a6bb,
        0x726bb5b6bb436bb2b6bb146bafc6bae56bacd6bab66ba9f6ba886ba716ba596b,
        0xa426ba2c6ba156b9fe6b9e76b9d06b9ba6b9a36b98d6b9766b9606b94a6b9346,
        0xb91d6b9076b8f16b8db6b8c56b8b06b89a6b8846b86e6b8596b8436b82e6b818,
        0x6b8036b7ee6b7d86b7c36b7ae6b7996b7846b76f6b75a6b7466b7316b71c6b70,
        0x86b6f36b6de6b6ca6b6b66b6a16b68d6b6796b6656b6516b63d6b6296b6156b6,
        0x016b5ed6b5d96b5c66b5b26b59f6b58b6b5786b5646b5516b53e6b52b6b5176b,
        0x5046b4f16b4de6b4cb6b4b96b4a66b4936b4806b46e6b45b6b4496b4366b4246,
        0xb4126b3ff6b3ed6b3db6b3c96b3b76b3a56b3936b3816b36f6b35e6b34c6b33a,
        0x6b3296b3176b3066b2f46b2e36b2d26b2c06b2af6b29e6b28d6b27c6b26b6b25,
        0xa6b2496b2386b2286b2176b2066b1f66b1e56b1d56b1c46b1b46b1a46b1936b1,
        0x836b1736b1636b1536b1436b1336b1236b1136b1046b0f46b0e46b0d56b0c56b,
        0x0b66b0a66b0976b0876b0786b0696b05a6b04b6b03c6b02d6b01e6b00f6b0006,
        0xaff16afe36afd46afc56afb76afa86af9a6af8b6af7d6af6f6af606af526af44,
        0x6af366af286af1a6af0c6aefe6aef06aee36aed56aec76aeba6aeac6ae9f6ae9,
        0x16ae846ae776ae696ae5c6ae4f6ae426ae356ae286ae1b6ae0e6ae016adf46ad,
        0xe76addb6adce6adc16adb56ada86ad9c6ad906ad836ad776ad6b6ad5f6ad526a,
        0xd466ad3a6ad2e6ad226ad176ad0b6acff6acf36ace86acdc6acd16acc56acba6,
        0xacae6aca36ac986ac8c6ac816ac766ac6b6ac606ac556ac4a6ac3f6ac356ac2a,
        0x6ac1f6ac146ac0a6abff6abf56abea6abe06abd66abcb6abc16abb76abad6aba,
        0x36ab996ab8f6ab856ab7b6ab716ab676ab5e6ab546ab4a6ab416ab376ab2e6ab,
        0x256ab1b6ab126ab096ab006aaf66aaed6aae46aadb6aad26aaca6aac16aab86a,
        0xaaf6aaa76aa9e6aa966aa8d6aa856aa7c6aa746aa6c6aa636aa5b6aa536aa4b6,
        0xaa436aa3b6aa336aa2b6aa236aa1c6aa146aa0c6aa056a9fd6a9f66a9ee6a9e7,
        0x6a9e06a9d86a9d16a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a06a9996a9936a98,
        0xc6a9856a97f6a9786a9726a96b6a9656a95f6a9586a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91d6a9176a9126a90c6a9066a9016a8fc6a8f66a,
        0x8f16a8ec6a8e76a8e26a8dd6a8d86a8d36a8ce6a8c96a8c46a8bf6a8bb6a8b66,
        0xa8b26a8ad6a8a96a8a46a8a06a89c6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8786a8746a8706a86d6a8696a8666a8626a85f6a85c6a8586a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8406a83e6a83b6a8386a8366a8336a8316a8,
        0x2e6a82c6a82a6a8286a8266a8236a8216a81f6a81e6a81c6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753fa753f1753e4753d1753bb753a0753817535d753367530a752da752a,
        0x67526e75232751f2751ae751677511d750cf7507e7502a74fd274f7874f1a74e,
        0xba74e5774df274d8a74d1f74cb374c4474bd374b6174aec74a75749fd7498474,
        0x9087488c7480e7478e7470e7468d7460a74586745027447d743f774370742e97,
        0x4261741d974150740c77403e73fb473f2a73e9f73e1573d8a73d0073c7573bea,
        0x73b6073ad573a4a739c073935738ab73821737977370e73684735fb73573734e,
        0xa73462733da73353732cc73245731bf73139730b47302f72faa72f2672ea272e,
        0x1f72d9c72d1a72c9872c1772b9672b1672a9672a17729987291a7289c7281f72,
        0x7a272726726ab7262f725b57253b724c172448723d072358722e17226a721f47,
        0x217e72109720947202071fac71f3971ec671e5471de371d7271d0171c9171c22,
        0x71bb371b4471ad671a69719fc7199071924718b87184d717e37177971710716a,
        0x77163e715d67156e71507714a17143b713d5713707130b712a771243711e0711,
        0x7d7111a710b87105770ff570f9570f3470ed570e7570e1670db870d5970cfc70,
        0xc9e70c4270be570b8970b2d70ad270a7770a1d709c37096970910708b77085e7,
        0x0806707ae7075770700706a970653705fd705a770552704fd704a97045570401,
        0x703ae7035b70308702b57026370212701c07016f7011f700ce7007e7002f6ffd,
        0xf6ff906ff416fef36fea56fe576fe0a6fdbd6fd706fd236fcd76fc8b6fc3f6fb,
        0xf46fba96fb5e6fb146fac96fa806fa366f9ed6f9a46f95b6f9126f8ca6f8826f,
        0x83b6f7f36f7ac6f7656f71f6f6d96f6926f64d6f6076f5c26f57d6f5386f4f46,
        0xf4b06f46c6f4286f3e46f3a16f35e6f31c6f2d96f2976f2556f2136f1d26f190,
        0x6f14f6f10e6f0ce6f08d6f04d6f00d6efce6ef8e6ef4f6ef106eed16ee936ee5,
        0x46ee166edd86ed9b6ed5d6ed206ece36eca66ec6a6ec2d6ebf16ebb56eb796eb,
        0x3e6eb026eac76ea8c6ea516ea176e9dc6e9a26e9686e92e6e8f56e8bb6e8826e,
        0x8496e8106e7d86e79f6e7676e72f6e6f76e6bf6e6886e6506e6196e5e26e5ab6,
        0xe5756e53e6e5086e4d26e49c6e4666e4306e3fb6e3c66e3916e35c6e3276e2f3,
        0x6e2be6e28a6e2566e2226e1ee6e1bb6e1876e1546e1216e0ee6e0bb6e0886e05,
        0x66e0246dff26dfc06df8e6df5c6df2b6def96dec86de976de666de356de056dd,
        0xd46dda46dd746dd446dd146dce46dcb46dc856dc566dc266dbf76dbc86db9a6d,
        0xb6b6db3d6db0e6dae06dab26da846da566da296d9fb6d9ce6d9a16d9746d9476,
        0xd91a6d8ed6d8c06d8946d8686d83c6d80f6d7e46d7b86d78c6d7616d7356d70a,
        0x6d6df6d6b46d6896d65e6d6336d6096d5de6d5b46d58a6d5606d5366d50c6d4e,
        0x26d4b96d48f6d4666d43d6d4146d3eb6d3c26d3996d3706d3486d31f6d2f76d2,
        0xcf6d2a76d27f6d2576d22f6d2086d1e06d1b96d1926d16a6d1436d11c6d0f66d,
        0x0cf6d0a86d0826d05b6d0356d00f6cfe96cfc36cf9d6cf776cf516cf2c6cf066,
        0xcee16cebc6ce966ce716ce4c6ce286ce036cdde6cdba6cd956cd716cd4d6cd28,
        0x6cd046cce06ccbd6cc996cc756cc526cc2e6cc0b6cbe86cbc46cba16cb7e6cb5,
        0xb6cb396cb166caf36cad16caae6ca8c6ca6a6ca486ca266ca046c9e26c9c06c9,
        0x9f6c97d6c95b6c93a6c9196c8f76c8d66c8b56c8946c8746c8536c8326c8116c,
        0x7f16c7d16c7b06c7906c7706c7506c7306c7106c6f06c6d06c6b16c6916c6726,
        0xc6526c6336c6146c5f56c5d56c5b66c5986c5796c55a6c53b6c51d6c4fe6c4e0,
        0x6c4c26c4a36c4856c4676c4496c42b6c40e6c3f06c3d26c3b56c3976c37a6c35,
        0xc6c33f6c3226c3056c2e86c2cb6c2ae6c2916c2746c2586c23b6c21e6c2026c1,
        0xe66c1c96c1ad6c1916c1756c1596c13d6c1216c1066c0ea6c0ce6c0b36c0976c,
        0x07c6c0616c0466c02a6c00f6bff46bfd96bfbf6bfa46bf896bf6e6bf546bf396,
        0xbf1f6bf056beea6bed06beb66be9c6be826be686be4e6be346be1b6be016bde7,
        0x6bdce6bdb56bd9b6bd826bd696bd4f6bd366bd1d6bd046bcec6bcd36bcba6bca,
        0x16bc896bc706bc586bc3f6bc276bc0f6bbf66bbde6bbc66bbae6bb966bb7e6bb,
        0x676bb4f6bb376bb206bb086baf16bad96bac26baaa6ba936ba7c6ba656ba4e6b,
        0xa376ba206ba096b9f36b9dc6b9c56b9af6b9986b9826b96b6b9556b93f6b9286,
        0xb9126b8fc6b8e66b8d06b8ba6b8a56b88f6b8796b8646b84e6b8386b8236b80e,
        0x6b7f86b7e36b7ce6b7b96b7a46b78f6b77a6b7656b7506b73b6b7266b7126b6f,
        0xd6b6e96b6d46b6c06b6ab6b6976b6836b66f6b65b6b6476b6336b61f6b60b6b5,
        0xf76b5e36b5d06b5bc6b5a86b5956b5816b56e6b55b6b5476b5346b5216b50e6b,
        0x4fb6b4e86b4d56b4c26b4af6b49c6b48a6b4776b4656b4526b4406b42d6b41b6,
        0xb4086b3f66b3e46b3d26b3c06b3ae6b39c6b38a6b3786b3666b3556b3436b331,
        0x6b3206b30e6b2fd6b2eb6b2da6b2c96b2b86b2a66b2956b2846b2736b2626b25,
        0x26b2416b2306b21f6b20f6b1fe6b1ed6b1dd6b1cc6b1bc6b1ac6b19b6b18b6b1,
        0x7b6b16b6b15b6b14b6b13b6b12b6b11b6b10b6b0fc6b0ec6b0dc6b0cd6b0bd6b,
        0x0ae6b09e6b08f6b0806b0716b0616b0526b0436b0346b0256b0166b0076aff96,
        0xafea6afdb6afcd6afbe6afaf6afa16af936af846af766af686af596af4b6af3d,
        0x6af2f6af216af136af056aef76aeea6aedc6aece6aec16aeb36aea56ae986ae8,
        0xb6ae7d6ae706ae636ae556ae486ae3b6ae2e6ae216ae146ae076adfa6adee6ad,
        0xe16add46adc86adbb6adaf6ada26ad966ad896ad7d6ad716ad656ad586ad4c6a,
        0xd406ad346ad286ad1d6ad116ad056acf96acee6ace26acd66accb6acbf6acb46,
        0xaca96ac9d6ac926ac876ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f6ac24,
        0x6ac1a6ac0f6ac056abfa6abf06abe56abdb6abd16abc66abbc6abb26aba86ab9,
        0xe6ab946ab8a6ab806ab766ab6c6ab636ab596ab4f6ab466ab3c6ab336ab296ab,
        0x206ab176ab0d6ab046aafb6aaf26aae96aae06aad76aace6aac56aabc6aab46a,
        0xaab6aaa26aa9a6aa916aa896aa806aa786aa706aa676aa5f6aa576aa4f6aa476,
        0xaa3f6aa376aa2f6aa276aa206aa186aa106aa096aa016a9f96a9f26a9eb6a9e3,
        0x6a9dc6a9d56a9ce6a9c66a9bf6a9b86a9b16a9aa6a9a36a99d6a9966a98f6a98,
        0x96a9826a97b6a9756a96e6a9686a9626a95b6a9556a94f6a9496a9436a93d6a9,
        0x376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a8f46a,
        0x8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c26a8bd6a8b86a8b46,
        0xa8af6a8ab6a8a66a8a26a89e6a89a6a8956a8916a88d6a8896a8856a8816a87d,
        0x6a87a6a8766a8726a86f6a86b6a8676a8646a8616a85d6a85a6a8576a8546a85,
        0x06a84d6a84a6a8486a8456a8426a83f6a83c6a83a6a8376a8356a8326a8306a8,
        0x2d6a82b6a8296a8276a8246a8226a8206a81e6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a8096a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 181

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
        checkHeight grid (reachTick 138 181) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 138 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 181 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 181 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 181 :=
    (Slice.join 141759
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 181 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 181 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 181 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P181
