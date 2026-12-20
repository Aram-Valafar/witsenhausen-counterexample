import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffc75ff175fdd75fc275fa075f7675f4575f0d75ece75e8875e3b75de,
        0x875d8e75d2f75cc975c5e75bed75b7875afd75a7e759fa75972758e675856757,
        0xc37572c75692755f575556754b47540f75369752c0752167516a750bd7500e74,
        0xf5e74ead74dfb74d4874c9574be174b2d74a78749c37490e74858747a3746ee7,
        0x463974584744cf7441b74367742b3742007414d7409b73fea73f3973e8873dd9,
        0x73d2a73c7b73bce73b2173a75739ca7391f73876737cd737257367e735d87353,
        0x37348e733eb73348732a67320673166730c77302872f8b72eef72e5372db972d,
        0x1f72c8772bef72b5872ac272a2c729987290572872727e172750726c07263172,
        0x5a27251572488723fd72372722e77225e721d67214e720c77204171fbc71f377,
        0x1eb471e3171dae71d2d71cac71c2c71bad71b2e71ab171a34719b77193c718c1,
        0x71847717cd71754716dc71664715ee71577715027148d71419713a571332712c,
        0x07124e711dd7116d710fd7108d7101f70fb170f4370ed670e6a70dfe70d9370d,
        0x2870cbe70c5470beb70b8370b1b70ab470a4d709e6709817091b708b67085270,
        0x7ee7078b70728706c67066470603705a270541704e17048270423703c4703667,
        0x0308702ab7024e701f2701967013b700e0700857002b6ffd16ff786ff1f6fec6,
        0x6fe6e6fe166fdbf6fd686fd116fcbb6fc656fc106fbbb6fb666fb126fabe6fa6,
        0xa6fa176f9c56f9726f9206f8ce6f87d6f82c6f7db6f78b6f73b6f6eb6f69c6f6,
        0x4d6f5fe6f5b06f5626f5146f4c76f47a6f42d6f3e16f3946f3496f2fd6f2b26f,
        0x2676f21d6f1d26f1886f13f6f0f56f0ac6f0646f01b6efd36ef8b6ef436eefc6,
        0xeeb56ee6e6ee286ede16ed9b6ed566ed106eccb6ec866ec416ebfd6ebb96eb75,
        0x6eb316eaee6eaab6ea686ea256e9e36e9a16e95f6e91d6e8dc6e89b6e85a6e81,
        0x96e7d96e7996e7596e7196e6da6e69a6e65b6e61c6e5de6e5a06e5616e5236e4,
        0xe66e4a86e46b6e42e6e3f16e3b46e3786e33c6e3006e2c46e2896e24d6e2126e,
        0x1d76e19c6e1626e1276e0ed6e0b36e07a6e0406e0076dfcd6df946df5c6df236,
        0xdeeb6deb26de7a6de436de0b6ddd36dd9c6dd656dd2e6dcf76dcc16dc8a6dc54,
        0x6dc1e6dbe86dbb36db7d6db486db136dade6daa96da746da406da0b6d9d76d9a,
        0x36d9706d93c6d9086d8d56d8a26d86f6d83c6d8096d7d76d7a56d7726d7406d7,
        0x0e6d6dd6d6ab6d67a6d6496d6176d5e66d5b66d5856d5546d5246d4f46d4c46d,
        0x4946d4646d4356d4056d3d66d3a76d3786d3496d31a6d2eb6d2bd6d28e6d2606,
        0xd2326d2046d1d76d1a96d17b6d14e6d1216d0f46d0c76d09a6d06d6d0416d014,
        0x6cfe86cfbc6cf906cf646cf386cf0c6cee16ceb56ce8a6ce5f6ce346ce096cdd,
        0xe6cdb46cd896cd5f6cd346cd0a6cce06ccb66cc8c6cc636cc396cc106cbe66cb,
        0xbd6cb946cb6b6cb426cb1a6caf16cac96caa06ca786ca506ca286ca006c9d86c,
        0x9b06c9896c9616c93a6c9136c8ec6c8c56c89e6c8776c8506c82a6c8036c7dd6,
        0xc7b66c7906c76a6c7446c71e6c6f96c6d36c6ad6c6886c6636c63e6c6186c5f3,
        0x6c5cf6c5aa6c5856c5606c53c6c5186c4f36c4cf6c4ab6c4876c4636c43f6c41,
        0xc6c3f86c3d46c3b16c38e6c36b6c3476c3246c3016c2df6c2bc6c2996c2776c2,
        0x546c2326c2106c1ee6c1cb6c1a96c1886c1666c1446c1226c1016c0e06c0be6c,
        0x09d6c07c6c05b6c03a6c0196bff86bfd76bfb76bf966bf766bf556bf356bf156,
        0xbef56bed56beb56be956be756be566be366be176bdf76bdd86bdb96bd9a6bd7a,
        0x6bd5b6bd3d6bd1e6bcff6bce06bcc26bca36bc856bc676bc486bc2a6bc0c6bbe,
        0xe6bbd06bbb26bb956bb776bb596bb3c6bb1f6bb016bae46bac76baaa6ba8d6ba,
        0x706ba536ba366ba196b9fd6b9e06b9c36b9a76b98b6b96f6b9526b9366b91a6b,
        0x8fe6b8e26b8c76b8ab6b88f6b8746b8586b83d6b8216b8066b7eb6b7d06b7b56,
        0xb79a6b77f6b7646b7496b72e6b7146b6f96b6df6b6c46b6aa6b6906b6766b65c,
        0x6b6426b6286b60e6b5f46b5da6b5c06b5a76b58d6b5746b55a6b5416b5286b50,
        0xf6b4f56b4dc6b4c36b4ab6b4926b4796b4606b4486b42f6b4166b3fe6b3e66b3,
        0xcd6b3b56b39d6b3856b36d6b3556b33d6b3256b30d6b2f66b2de6b2c66b2af6b,
        0x2986b2806b2696b2526b23a6b2236b20c6b1f56b1de6b1c86b1b16b19a6b1836,
        0xb16d6b1566b1406b12a6b1136b0fd6b0e76b0d16b0bb6b0a56b08f6b0796b063,
        0x6b04d6b0376b0226b00c6aff76afe16afcc6afb76afa16af8c6af776af626af4,
        0xd6af386af236af0e6aefa6aee56aed06aebc6aea76ae936ae7e6ae6a6ae566ae,
        0x416ae2d6ae196ae056adf16addd6adc96adb66ada26ad8e6ad7b6ad676ad546a,
        0xd406ad2d6ad1a6ad066acf36ace06accd6acba6aca76ac946ac816ac6e6ac5c6,
        0xac496ac366ac246ac116abff6abed6abda6abc86abb66aba46ab926ab806ab6e,
        0x6ab5c6ab4a6ab386ab266ab156ab036aaf16aae06aace6aabd6aaac6aa9a6aa8,
        0x96aa786aa676aa566aa456aa346aa236aa126aa016a9f16a9e06a9d06a9bf6a9,
        0xae6a99e6a98e6a97d6a96d6a95d6a94d6a93d6a92d6a91d6a90d6a8fd6a8ed6a,
        0x8dd6a8ce6a8be6a8ae6a89f6a88f6a8806a8706a8616a8526a8436a8336a8246,
        0xa8156a8066a7f76a7e96a7da6a7cb6a7bc6a7ae6a79f6a7906a7826a7736a765,
        0x6a7576a7486a73a6a72c6a71e6a7106a7026a6f46a6e66a6d86a6ca6a6bd6a6a,
        0xf6a6a16a6946a6866a6796a66b6a65e6a6516a6436a6366a6296a61c6a60f6a6,
        0x026a5f56a5e86a5db6a5cf6a5c26a5b56a5a96a59c6a5906a5836a5776a56a6a,
        0x55e6a5526a5466a53a6a52e6a5226a5166a50a6a4fe6a4f26a4e66a4db6a4cf6,
        0xa4c36a4b86a4ac6a4a16a4966a48a6a47f6a4746a4696a45e6a4536a4486a43d,
        0x6a4326a4276a41c6a4116a4076a3fc6a3f16a3e76a3dc6a3d26a3c86a3bd6a3b,
        0x36a3a96a39f6a3956a38b6a3816a3776a36d6a3636a3596a3506a3466a33c6a3,
        0x336a3296a3206a3166a30d6a3046a2fb6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b36a2aa6a2a16a2986a2906a2876a27f6a2766a26e6a2666a25e6a2556,
        0xa24d6a2456a23d6a2356a22d6a2256a21d6a2166a20e6a2066a1ff6a1f76a1ef,
        0x6a1e86a1e16a1d96a1d26a1cb6a1c46a1bc6a1b56a1ae6a1a76a1a06a19a6a19,
        0x36a18c6a1856a17f6a1786a1726a16b6a1656a15e6a1586a1526a14c6a1456a1,
        0x3f6a1396a1336a12d6a1286a1226a11c6a1166a1116a10b6a1066a1006a0fb6a,
        0x0f56a0f06a0eb6a0e66a0e06a0db6a0d66a0d16a0cc6a0c86a0c36a0be6a0b96,
        0xa0b56a0b06a0ac6a0a76a0a36a09e6a09a6a0966a0926a08e6a0896a0856a082,
        0x6a07e6a07a6a0766a0726a06f6a06b6a0686a0646a0616a05d6a05a6a0576a05,
        0x36a0506a04d6a04a6a0476a0446a0426a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffe75ff675fe775fd075fb175f8b75f5e75f2975eed75eab75e6175e1175db,
        0xb75d5e75cfc75c9375c2675bb375b3a75abd75a3c759b67592c7589e7580c757,
        0x77756df75643755a57550475461753bc753147526b751c0751137506574fb574,
        0xf0574e5474da174cee74c3b74b8774ad274a1d74968748b3747fd74748746937,
        0x45de7452974475743c07430c74259741a6740f47404273f9173ee073e3073d81,
        0x73cd273c2473b7773acb73a1f73974738ca7382173779736d17362b73585734e,
        0x07343c73399732f773256731b5731167307772fda72f3d72ea172e0672d6c72c,
        0xd372c3a72ba372b0c72a77729e27294e728bb72829727987270772678725e972,
        0x55b724ce72442723b77232c722a37221a721927210a7208471ffe71f7971ef57,
        0x1e7271def71d6d71cec71c6c71bec71b6e71aef71a72719f571979718fe71883,
        0x7180a7179071718716a071629715b27153d714c771453713df7136c712f97128,
        0x771215711a571135710c57105670fe870f7a70f0d70ea070e3470dc870d5d70c,
        0xf370c8970c2070bb770b4f70ae770a8070a19709b37094e708e9708847082070,
        0x7bd70759706f77069570633705d27057170511704b170452703f370395703377,
        0x02da7027d70220701c4701687010d700b2700586fffe6ffa46ff4b6fef26fe9a,
        0x6fe426fdea6fd936fd3c6fce66fc906fc3b6fbe56fb906fb3c6fae86fa946fa4,
        0x16f9ee6f99b6f9496f8f76f8a56f8546f8036f7b36f7636f7136f6c36f6746f6,
        0x256f5d76f5896f53b6f4ed6f4a06f4536f4076f3ba6f36f6f3236f2d86f28d6f,
        0x2426f1f76f1ad6f1646f11a6f0d16f0886f03f6eff76efaf6ef676ef206eed86,
        0xee916ee4b6ee046edbe6ed786ed336eced6eca86ec646ec1f6ebdb6eb976eb53,
        0x6eb106eacc6ea896ea476ea046e9c26e9806e93e6e8fd6e8bb6e87a6e83a6e7f,
        0x96e7b96e7796e7396e6f96e6ba6e67b6e63c6e5fd6e5bf6e5806e5426e5056e4,
        0xc76e48a6e44c6e40f6e3d36e3966e35a6e31e6e2e26e2a66e26b6e2306e1f46e,
        0x1ba6e17f6e1456e10a6e0d06e0966e05d6e0236dfea6dfb16df786df3f6df076,
        0xdecf6de966de5e6de276ddef6ddb86dd816dd4a6dd136dcdc6dca66dc6f6dc39,
        0x6dc036dbcd6db986db626db2d6daf86dac36da8e6da5a6da266d9f16d9bd6d98,
        0x96d9566d9226d8ef6d8bb6d8886d8556d8236d7f06d7be6d78b6d7596d7276d6,
        0xf66d6c46d6926d6616d6306d5ff6d5ce6d59d6d56d6d53c6d50c6d4dc6d4ac6d,
        0x47c6d44c6d41d6d3ed6d3be6d38f6d3606d3316d3036d2d46d2a66d2776d2496,
        0xd21b6d1ed6d1c06d1926d1656d1376d10a6d0dd6d0b06d0836d0576d02a6cffe,
        0x6cfd26cfa66cf7a6cf4e6cf226cef66cecb6cea06ce746ce496ce1e6cdf46cdc,
        0x96cd9e6cd746cd496cd1f6ccf56cccb6cca16cc786cc4e6cc256cbfb6cbd26cb,
        0xa96cb806cb576cb2e6cb056cadd6cab46ca8c6ca646ca3c6ca146c9ec6c9c46c,
        0x99d6c9756c94e6c9266c8ff6c8d86c8b16c88a6c8636c83d6c8166c7f06c7ca6,
        0xc7a36c77d6c7576c7316c70c6c6e66c6c06c69b6c6756c6506c62b6c6066c5e1,
        0x6c5bc6c5976c5736c54e6c52a6c5056c4e16c4bd6c4996c4756c4516c42d6c40,
        0xa6c3e66c3c36c39f6c37c6c3596c3366c3136c2f06c2cd6c2ab6c2886c2666c2,
        0x436c2216c1ff6c1dc6c1ba6c1996c1776c1556c1336c1126c0f06c0cf6c0ae6c,
        0x08c6c06b6c04a6c0296c0086bfe86bfc76bfa66bf866bf666bf456bf256bf056,
        0xbee56bec56bea56be856be666be466be266be076bde86bdc86bda96bd8a6bd6b,
        0x6bd4c6bd2d6bd0e6bcf06bcd16bcb36bc946bc766bc586bc396bc1b6bbfd6bbd,
        0xf6bbc16bba46bb866bb686bb4b6bb2d6bb106baf36bad56bab86ba9b6ba7e6ba,
        0x616ba446ba286ba0b6b9ee6b9d26b9b56b9996b97d6b9606b9446b9286b90c6b,
        0x8f06b8d46b8b96b89d6b8816b8666b84a6b82f6b8146b7f86b7dd6b7c26b7a76,
        0xb78c6b7716b7576b73c6b7216b7076b6ec6b6d26b6b76b69d6b6836b6696b64f,
        0x6b6356b61b6b6016b5e76b5cd6b5b46b59a6b5816b5676b54e6b5346b51b6b50,
        0x26b4e96b4d06b4b76b49e6b4856b46d6b4546b43b6b4236b40a6b3f26b3da6b3,
        0xc16b3a96b3916b3796b3616b3496b3316b3196b3026b2ea6b2d26b2bb6b2a36b,
        0x28c6b2756b25d6b2466b22f6b2186b2016b1ea6b1d36b1bc6b1a56b18f6b1786,
        0xb1626b14b6b1356b11e6b1086b0f26b0dc6b0c66b0b06b09a6b0846b06e6b058,
        0x6b0426b02d6b0176b0016afec6afd76afc16afac6af976af826af6c6af576af4,
        0x26af2e6af196af046aeef6aedb6aec66aeb16ae9d6ae886ae746ae606ae4c6ae,
        0x376ae236ae0f6adfb6ade76add36adc06adac6ad986ad846ad716ad5d6ad4a6a,
        0xd376ad236ad106acfd6ace96acd66acc36acb06ac9d6ac8b6ac786ac656ac526,
        0xac406ac2d6ac1b6ac086abf66abe36abd16abbf6abad6ab9b6ab896ab776ab65,
        0x6ab536ab416ab2f6ab1d6ab0c6aafa6aae96aad76aac66aab46aaa36aa926aa8,
        0x16aa6f6aa5e6aa4d6aa3c6aa2c6aa1b6aa0a6a9f96a9e86a9d86a9c76a9b76a9,
        0xa66a9966a9866a9756a9656a9556a9456a9356a9256a9156a9056a8f56a8e56a,
        0x8d56a8c66a8b66a8a66a8976a8886a8786a8696a8596a84a6a83b6a82c6a81d6,
        0xa80e6a7ff6a7f06a7e16a7d26a7c46a7b56a7a66a7986a7896a77b6a76c6a75e,
        0x6a7506a7416a7336a7256a7176a7096a6fb6a6ed6a6df6a6d16a6c46a6b66a6a,
        0x86a69b6a68d6a6806a6726a6656a6576a64a6a63d6a6306a6236a6166a6096a5,
        0xfc6a5ef6a5e26a5d56a5c86a5bc6a5af6a5a26a5966a5896a57d6a5716a5646a,
        0x5586a54c6a5406a5346a5286a51c6a5106a5046a4f86a4ec6a4e06a4d56a4c96,
        0xa4be6a4b26a4a76a49b6a4906a4856a4796a46e6a4636a4586a44d6a4426a437,
        0x6a42c6a4216a4176a40c6a4016a3f76a3ec6a3e26a3d76a3cd6a3c36a3b86a3a,
        0xe6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3546a34b6a3416a3386a3,
        0x2e6a3256a31b6a3126a3086a2ff6a2f66a2ed6a2e46a2db6a2d26a2c96a2c06a,
        0x2b76a2ae6a2a56a29d6a2946a28c6a2836a27b6a2726a26a6a2626a2596a2516,
        0xa2496a2416a2396a2316a2296a2216a2196a2126a20a6a2026a1fb6a1f36a1ec,
        0x6a1e46a1dd6a1d66a1ce6a1c76a1c06a1b96a1b26a1ab6a1a46a19d6a1966a18,
        0xf6a1896a1826a17b6a1756a16e6a1686a1626a15b6a1556a14f6a1496a1426a1,
        0x3c6a1366a1306a12b6a1256a11f6a1196a1136a10e6a1086a1036a0fd6a0f86a,
        0x0f36a0ed6a0e86a0e36a0de6a0d96a0d46a0cf6a0ca6a0c56a0c06a0bc6a0b76,
        0xa0b26a0ae6a0a96a0a56a0a16a09c6a0986a0946a0906a08c6a0876a0846a080,
        0x6a07c6a0786a0746a0706a06d6a0696a0666a0626a05f6a05c6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03d6a03b6a0386a0356a0336a0316a0,
        0x2e6a02c6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 184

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
        checkHeight grid (reachTick 136 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 184 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 184 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 184 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P184
