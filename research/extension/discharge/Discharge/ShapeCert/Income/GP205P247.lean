import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf885bdf85bb685b7c85b3385add85a7685a0385983858f68585e857b,
        0xc857118565c8559f854dc85411853428526e85195850b984fda84ef984e1584d,
        0x3084c4a84b6384a7b84993848ac847c5846df845f98451584432843508427084,
        0x190840b383fd783efd83e2583d4f83c7b83ba983ad883a0a8393d83873837aa8,
        0x36e48361f8355d8349c833de8332183266831ad830f68304282f8e82edd82e2e,
        0x82d8082cd482c2a82b8182ada82a3582992828f082850827b18271482679825d,
        0xf82546824af8241a82385822f382261821d182143820b58202981f9e81f1581e,
        0x8d81e0681d8081cfb81c7881bf581b7481af481a75819f78197a818fe8188481,
        0x80a8179181719816a38162d815b881544814d18145f813ee8137e8130e812a08,
        0x1232811c581159810ee810838101a80fb180f4980ee180e7b80e1580db080d4b,
        0x80ce880c8580c2280bc180b6080b0080aa080a41809e38098580928808cc8087,
        0x080815807ba8076080707806ae80655805fe805a780550804fa804a48044f803,
        0xfb803a78035480301802ae8025c8020b801ba8016a8011a800ca8007b8002c7f,
        0xfde7ff917ff437fef77feaa7fe5e7fe137fdc87fd7d7fd337fce97fca07fc577,
        0xfc0e7fbc67fb7e7fb367faef7faa97fa627fa1c7f9d77f9927f94d7f9087f8c4,
        0x7f8807f83d7f7fa7f7b77f7757f7337f6f17f6b07f66f7f62e7f5ed7f5ad7f56,
        0xe7f52e7f4ef7f4b07f4717f4337f3f57f3b87f37a7f33d7f3007f2c47f2887f2,
        0x4c7f2107f1d57f19a7f15f7f1247f0ea7f0b07f0767f03d7f0047efcb7ef927e,
        0xf597ef217eee97eeb17ee7a7ee437ee0c7edd57ed9f7ed687ed327ecfc7ecc77,
        0xec927ec5c7ec287ebf37ebbf7eb8a7eb567eb237eaef7eabc7ea897ea567ea23,
        0x7e9f07e9be7e98c7e95a7e9287e8f77e8c67e8957e8647e8337e8037e7d27e7a,
        0x27e7727e7437e7137e6e47e6b57e6867e6577e6287e5fa7e5cb7e59d7e56f7e5,
        0x427e5147e4e77e4ba7e48d7e4607e4337e4077e3da7e3ae7e3827e3567e32b7e,
        0x2ff7e2d47e2a87e27d7e2527e2287e1fd7e1d37e1a97e17e7e1547e12b7e1017,
        0xe0d87e0ae7e0857e05c7e0337e00a7dfe27dfb97df917df697df417df197def1,
        0x7dec97dea27de7a7de537de2c7de057ddde7ddb87dd917dd6b7dd457dd1e7dcf,
        0x87dcd37dcad7dc877dc627dc3c7dc177dbf27dbcd7dba87db837db5f7db3a7db,
        0x167daf27dacd7daa97da857da627da3e7da1b7d9f77d9d47d9b17d98d7d96b7d,
        0x9487d9257d9027d8e07d8bd7d89b7d8797d8577d8357d8137d7f17d7d07d7ae7,
        0xd78d7d76b7d74a7d7297d7087d6e77d6c67d6a67d6857d6657d6447d6247d604,
        0x7d5e47d5c47d5a47d5847d5657d5457d5257d5067d4e77d4c87d4a97d48a7d46,
        0xb7d44c7d42d7d40f7d3f07d3d27d3b37d3957d3777d3597d33b7d31d7d2ff7d2,
        0xe17d2c47d2a67d2897d26c7d24e7d2317d2147d1f77d1da7d1bd7d1a17d1847d,
        0x1677d14b7d12f7d1127d0f67d0da7d0be7d0a27d0867d06a7d04f7d0337d0177,
        0xcffc7cfe07cfc57cfaa7cf8f7cf747cf597cf3e7cf237cf087ceee7ced37ceb8,
        0x7ce9e7ce847ce697ce4f7ce357ce1b7ce017cde77cdcd7cdb37cd9a7cd807cd6,
        0x77cd4d7cd347cd1a7cd017cce87cccf7ccb67cc9d7cc847cc6b7cc527cc3a7cc,
        0x217cc097cbf07cbd87cbbf7cba77cb8f7cb777cb5f7cb477cb2f7cb177caff7c,
        0xae87cad07cab87caa17ca897ca727ca5b7ca447ca2c7ca157c9fe7c9e77c9d07,
        0xc9b97c9a37c98c7c9757c95f7c9487c9327c91b7c9057c8ef7c8d87c8c27c8ac,
        0x7c8967c8807c86a7c8557c83f7c8297c8137c7fe7c7e87c7d37c7bd7c7a87c79,
        0x37c77e7c7687c7537c73e7c7297c7147c6ff7c6eb7c6d67c6c17c6ac7c6987c6,
        0x837c66f7c65a7c6467c6327c61e7c6097c5f57c5e17c5cd7c5b97c5a57c5917c,
        0x57e7c56a7c5567c5437c52f7c51c7c5087c4f57c4e17c4ce7c4bb7c4a87c4957,
        0xc4817c46e7c45b7c4497c4367c4237c4107c3fd7c3eb7c3d87c3c67c3b37c3a1,
        0x7c38e7c37c7c36a7c3577c3457c3337c3217c30f7c2fd7c2eb7c2d97c2c77c2b,
        0x67c2a47c2927c2817c26f7c25e7c24c7c23b7c2297c2187c2077c1f67c1e47c1,
        0xd37c1c27c1b17c1a07c18f7c17e7c16e7c15d7c14c7c13b7c12b7c11a7c10a7c,
        0x0f97c0e97c0d87c0c87c0b87c0a77c0977c0877c0777c0677c0577c0477c0377,
        0xc0277c0177c0077bff87bfe87bfd87bfc97bfb97bfaa7bf9a7bf8b7bf7b7bf6c,
        0x7bf5d7bf4e7bf3e7bf2f7bf207bf117bf027bef37bee47bed57bec77beb87bea,
        0x97be9a7be8c7be7d7be6f7be607be527be437be357be267be187be0a7bdfc7bd,
        0xed7bddf7bdd17bdc37bdb57bda77bd997bd8b7bd7e7bd707bd627bd547bd477b,
        0xd397bd2c7bd1e7bd117bd037bcf67bce87bcdb7bcce7bcc17bcb37bca67bc997,
        0xbc8c7bc7f7bc727bc657bc587bc4b7bc3f7bc327bc257bc187bc0c7bbff7bbf3,
        0x7bbe67bbda7bbcd7bbc17bbb47bba87bb9c7bb907bb837bb777bb6b7bb5f7bb5,
        0x37bb477bb3b7bb2f7bb237bb187bb0c7bb007baf47bae97badd7bad17bac67ba,
        0xba7baaf7baa37ba987ba8d7ba817ba767ba6b7ba607ba557ba497ba3e7ba337b,
        0xa287ba1d7ba127ba087b9fd7b9f27b9e77b9dd7b9d27b9c77b9bd7b9b27b9a77,
        0xb99d7b9937b9887b97e7b9737b9697b95f7b9557b94b7b9407b9367b92c7b922,
        0x7b9187b90e7b9047b8fa7b8f17b8e77b8dd7b8d37b8ca7b8c07b8b67b8ad7b8a,
        0x37b89a7b8907b8877b87e7b8747b86b7b8627b8597b84f7b8467b83d7b8347b8,
        0x2b7b8227b8197b8107b8077b7fe7b7f67b7ed7b7e47b7db7b7d37b7ca7b7c27b,
        0x7b97b7b17b7a87b7a07b7977b78f7b7877b77e7b7767b76e7b7667b75e7b7567,
        0xb74e7b7457b73e7b7367b72e7b7267b71e7b7167b70e7b7077b6ff7b6f77b6f0,
        0x7b6e87b6e17b6d97b6d27b6ca7b6c37b6bc7b6b47b6ad7b6a67b69f7b6987b69,
        0x07b6897b6827b67b7b6747b66d7b6667b6607b6597b6527b64b7b6457b63e7b6,
        0x377b6317b62a7b6247b61d7b6177b6107b60a7b6047b5fd7b5f77b5f17b5eb7b,
        0x5e47b5de7b5d87b5d27b5cc7b5c67b5c07b5bb7b5b57b5af7b5a97b5a37b59e7,
        0xb5987b5927b58d7b5877b5827b57c7b5777b5717b56c7b5677b5627b55c7b557,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5207b51c7b51,
        0x77b5127b50e7b5097b5047b5007b4fb7b4f77b4f37b4ee7b4ea7b4e67b4e17b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ad7b,
        0x4aa7b4a67b4a27b49f7b49b7b4987b4947b4917b48d7b48a7b4877b4837b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4417b43e7b43c7b43,
        0xa7b4387b4357b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40d7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfc85beb85bca85b9985b5885b0885aa985a3c859c38593c858aa8580d8576,
        0x6856b6855fd8553c85476853a9852d785201851268504984f6984e8684da184c,
        0xbc84bd584aee84a068491f84837847518466b84586844a3843c0842df841ff84,
        0x1218404483f6a83e9183dba83ce483c1183b4083a70839a3838d78380e837468,
        0x3681835bd834fc8343c8337f832c383209831518309b82fe782f3582e8582dd6,
        0x82d2982c7e82bd582b2d82a87829e382941828a08280082762826c68262b8259,
        0x2824fa82464823cf8233c822aa822198218a820fc8206f81fe381f5981ed081e,
        0x4981dc281d3d81cb981c3681bb481b3481ab481a36819b88193c818c18184681,
        0x7cd81755816de81667815f28157e8150a8149881426813b581346812d7812688,
        0x11fb8118f81123810b88104e80fe580f7c80f1580eae80e4880de280d7d80d19,
        0x80cb680c5380bf180b9080b3080ad080a7080a12809b480956808fa8089e8084,
        0x2807e78078d80733806da8068180629805d28057b80525804cf8047a80425803,
        0xd18037d8032a802d78028580233801e28019280141800f2800a280054800057f,
        0xfb77ff6a7ff1d7fed07fe847fe387fded7fda27fd587fd0e7fcc47fc7b7fc327,
        0xfbea7fba27fb5a7fb137facc7fa857fa3f7f9fa7f9b47f96f7f92b7f8e67f8a2,
        0x7f85f7f81b7f7d97f7967f7547f7127f6d07f68f7f64e7f60e7f5cd7f58d7f54,
        0xe7f50e7f4cf7f4917f4527f4147f3d67f3997f35c7f31f7f2e27f2a67f26a7f2,
        0x2e7f1f27f1b77f17c7f1427f1077f0cd7f0937f0597f0207efe77efae7ef767e,
        0xf3d7ef057eecd7ee967ee5e7ee277edf07edba7ed837ed4d7ed177ece27ecac7,
        0xec777ec427ec0d7ebd97eba47eb707eb3c7eb097ead57eaa27ea6f7ea3c7ea0a,
        0x7e9d77e9a57e9737e9417e9107e8de7e8ad7e87c7e84b7e81b7e7ea7e7ba7e78,
        0xa7e75a7e72b7e6fb7e6cc7e69d7e66e7e63f7e6117e5e37e5b47e5867e5597e5,
        0x2b7e4fe7e4d07e4a37e4767e4497e41d7e3f07e3c47e3987e36c7e3407e3157e,
        0x2e97e2be7e2937e2687e23d7e2127e1e87e1be7e1937e1697e1407e1167e0ec7,
        0xe0c37e09a7e0707e0477e01f7dff67dfcd7dfa57df7d7df557df2d7df057dedd,
        0x7deb67de8e7de677de407de197ddf27ddcb7dda47dd7e7dd587dd317dd0b7dce,
        0x57dcc07dc9a7dc747dc4f7dc2a7dc047dbdf7dbba7db967db717db4c7db287db,
        0x047dadf7dabb7da977da747da507da2c7da097d9e57d9c27d99f7d97c7d9597d,
        0x9367d9147d8f17d8cf7d8ac7d88a7d8687d8467d8247d8027d7e07d7bf7d79d7,
        0xd77c7d75b7d73a7d7197d6f87d6d77d6b67d6957d6757d6557d6347d6147d5f4,
        0x7d5d47d5b47d5947d5747d5557d5357d5167d4f67d4d77d4b87d4997d47a7d45,
        0xb7d43c7d41e7d3ff7d3e17d3c27d3a47d3867d3687d34a7d32c7d30e7d2f07d2,
        0xd37d2b57d2987d27a7d25d7d2407d2237d2067d1e97d1cc7d1af7d1927d1767d,
        0x1597d13d7d1207d1047d0e87d0cc7d0b07d0947d0787d05c7d0417d0257d00a7,
        0xcfee7cfd37cfb87cf9c7cf817cf667cf4b7cf307cf167cefb7cee07cec67ceab,
        0x7ce917ce767ce5c7ce427ce287ce0e7cdf47cdda7cdc07cda77cd8d7cd737cd5,
        0xa7cd407cd277cd0e7ccf47ccdb7ccc27cca97cc907cc787cc5f7cc467cc2d7cc,
        0x157cbfc7cbe47cbcc7cbb37cb9b7cb837cb6b7cb537cb3b7cb237cb0b7caf37c,
        0xadc7cac47caad7ca957ca7e7ca667ca4f7ca387ca217ca0a7c9f37c9dc7c9c57,
        0xc9ae7c9977c9817c96a7c9537c93d7c9277c9107c8fa7c8e47c8cd7c8b77c8a1,
        0x7c88b7c8757c85f7c84a7c8347c81e7c8097c7f37c7de7c7c87c7b37c79d7c78,
        0x87c7737c75e7c7497c7347c71f7c70a7c6f57c6e07c6cb7c6b77c6a27c68e7c6,
        0x797c6657c6507c63c7c6287c6137c5ff7c5eb7c5d77c5c37c5af7c59b7c5887c,
        0x5747c5607c54c7c5397c5257c5127c4fe7c4eb7c4d87c4c47c4b17c49e7c48b7,
        0xc4787c4657c4527c43f7c42c7c4197c4077c3f47c3e17c3cf7c3bc7c3aa7c397,
        0x7c3857c3737c3617c34e7c33c7c32a7c3187c3067c2f47c2e27c2d07c2bf7c2a,
        0xd7c29b7c2897c2787c2667c2557c2437c2327c2217c20f7c1fe7c1ed7c1dc7c1,
        0xcb7c1ba7c1a97c1987c1877c1767c1657c1547c1447c1337c1227c1127c1017c,
        0x0f17c0e07c0d07c0c07c0af7c09f7c08f7c07f7c06f7c05f7c04f7c03f7c02f7,
        0xc01f7c00f7c0007bff07bfe07bfd17bfc17bfb17bfa27bf937bf837bf747bf64,
        0x7bf557bf467bf377bf287bf197bf0a7befb7beec7bedd7bece7bebf7beb07bea,
        0x27be937be847be767be677be597be4a7be3c7be2e7be1f7be117be037bdf57bd,
        0xe67bdd87bdca7bdbc7bdae7bda07bd927bd857bd777bd697bd5b7bd4e7bd407b,
        0xd327bd257bd177bd0a7bcfc7bcef7bce27bcd47bcc77bcba7bcad7bca07bc937,
        0xbc867bc797bc6c7bc5f7bc527bc457bc387bc2c7bc1f7bc127bc067bbf97bbec,
        0x7bbe07bbd37bbc77bbbb7bbae7bba27bb967bb8a7bb7d7bb717bb657bb597bb4,
        0xd7bb417bb357bb297bb1d7bb127bb067bafa7baee7bae37bad77bacc7bac07ba,
        0xb57baa97ba9e7ba927ba877ba7c7ba717ba657ba5a7ba4f7ba447ba397ba2e7b,
        0xa237ba187ba0d7ba027b9f77b9ed7b9e27b9d77b9cd7b9c27b9b77b9ad7b9a27,
        0xb9987b98d7b9837b9797b96e7b9647b95a7b9507b9457b93b7b9317b9277b91d,
        0x7b9137b9097b8ff7b8f67b8ec7b8e27b8d87b8cf7b8c57b8bb7b8b27b8a87b89,
        0xf7b8957b88c7b8827b8797b8707b8667b85d7b8547b84b7b8427b8397b8307b8,
        0x277b81e7b8157b80c7b8037b7fa7b7f17b7e97b7e07b7d77b7cf7b7c67b7bd7b,
        0x7b57b7ac7b7a47b79c7b7937b78b7b7837b77a7b7727b76a7b7627b75a7b7527,
        0xb74a7b7427b73a7b7327b72a7b7227b71a7b7127b70b7b7037b6fb7b6f47b6ec,
        0x7b6e47b6dd7b6d67b6ce7b6c77b6bf7b6b87b6b17b6a97b6a27b69b7b6947b68,
        0xd7b6867b67f7b6787b6717b66a7b6637b65c7b6557b64f7b6487b6417b63b7b6,
        0x347b62d7b6277b6207b61a7b6137b60d7b6077b6007b5fa7b5f47b5ee7b5e87b,
        0x5e17b5db7b5d57b5cf7b5c97b5c37b5bd7b5b87b5b27b5ac7b5a67b5a17b59b7,
        0xb5957b5907b58a7b5857b57f7b57a7b5747b56f7b5697b5647b55f7b55a7b554,
        0x7b54f7b54a7b5457b5407b53b7b5367b5317b52c7b5287b5237b51e7b5197b51,
        0x57b5107b50b7b5077b5027b4fe7b4f97b4f57b4f07b4ec7b4e87b4e37b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4af7b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4887b4857b4827b47f7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 247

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
        checkHeight grid (reachTick 205 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P247
