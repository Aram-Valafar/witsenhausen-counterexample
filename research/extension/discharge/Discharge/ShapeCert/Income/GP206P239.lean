import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfe83bf783bed83bde83bcb83bb483b9883b7983b5683b2e83b0383ad,
        0x483aa283a6c83a32839f5839b5839728392b838e28389683847837f5837a1837,
        0x4a836f28369683639835da8357983516834b28344c833e48337b83311832a683,
        0x239831cc8315d830ed8307d8300c82f9b82f2882eb582e4282dce82d5a82ce68,
        0x2c7182bfc82b8782b1282a9d82a28829b28293d828c882853827de82769826f5,
        0x826808260c8259882524824b18243e823cb82359822e78227582204821938212,
        0x3820b38204381fd481f6681ef781e8a81e1d81db081d4381cd881c6c81c0281b,
        0x9781b2e81ac481a5c819f38198c81924818be81858817f28178d81728816c481,
        0x660815fd8159b81539814d78147681416813b681356812f7812998123b811dd8,
        0x118081124810c88106c8101180fb780f5d80f0380eaa80e5280df980da280d4a,
        0x80cf480c9d80c4880bf280b9d80b4980af580aa180a4e809fb809a9809578090,
        0x6808b58086480814807c48077580726806d7806898063b805ee805a180554805,
        0x08804bc8047180426803db8039180347802fe802b48026c80223801db8019380,
        0x14c80105800be80078800327ffec7ffa77ff627ff1d7fed97fe947fe517fe0d7,
        0xfdca7fd887fd457fd037fcc17fc807fc3e7fbfe7fbbd7fb7d7fb3d7fafd7fabd,
        0x7fa7e7fa3f7fa017f9c37f9857f9477f9097f8cc7f88f7f8537f8167f7da7f79,
        0xe7f7637f7287f6ec7f6b27f6777f63d7f6037f5c97f5907f5567f51d7f4e47f4,
        0xac7f4747f43b7f4047f3cc7f3957f35d7f3277f2f07f2b97f2837f24d7f2177f,
        0x1e27f1ac7f1777f1427f10e7f0d97f0a57f0717f03d7f0097efd67efa37ef707,
        0xef3d7ef0a7eed87eea67ee747ee427ee107eddf7edae7ed7c7ed4c7ed1b7ecea,
        0x7ecba7ec8a7ec5a7ec2a7ebfb7ebcb7eb9c7eb6d7eb3e7eb107eae17eab37ea8,
        0x57ea577ea297e9fb7e9ce7e9a07e9737e9467e91a7e8ed7e8c07e8947e8687e8,
        0x3c7e8107e7e47e7b97e78e7e7627e7377e70c7e6e27e6b77e68d7e6627e6387e,
        0x60e7e5e47e5bb7e5917e5687e53f7e5157e4ec7e4c47e49b7e4727e44a7e4227,
        0xe3fa7e3d27e3aa7e3827e35a7e3337e30c7e2e57e2bd7e2977e2707e2497e223,
        0x7e1fc7e1d67e1b07e18a7e1647e13e7e1197e0f37e0ce7e0a87e0837e05e7e03,
        0x97e0157dff07dfcb7dfa77df837df5f7df3b7df177def37decf7deac7de887de,
        0x657de417de1e7ddfb7ddd87ddb67dd937dd707dd4e7dd2c7dd097dce77dcc57d,
        0xca37dc817dc607dc3e7dc1d7dbfb7dbda7dbb97db987db777db567db357db147,
        0xdaf47dad37dab37da937da737da527da327da137d9f37d9d37d9b47d9947d975,
        0x7d9557d9367d9177d8f87d8d97d8ba7d89c7d87d7d85e7d8407d8227d8037d7e,
        0x57d7c77d7a97d78b7d76d7d7507d7327d7147d6f77d6da7d6bc7d69f7d6827d6,
        0x657d6487d62b7d60e7d5f27d5d57d5b97d59c7d5807d5647d5477d52b7d50f7d,
        0x4f37d4d77d4bc7d4a07d4847d4697d44d7d4327d4177d3fb7d3e07d3c57d3aa7,
        0xd38f7d3757d35a7d33f7d3257d30a7d2f07d2d57d2bb7d2a17d2877d26c7d252,
        0x7d2397d21f7d2057d1eb7d1d27d1b87d19f7d1857d16c7d1537d1397d1207d10,
        0x77d0ee7d0d57d0bd7d0a47d08b7d0727d05a7d0417d0297d0117cff87cfe07cf,
        0xc87cfb07cf987cf807cf687cf507cf397cf217cf097cef27ceda7cec37ceac7c,
        0xe947ce7d7ce667ce4f7ce387ce217ce0a7cdf37cddc7cdc67cdaf7cd997cd827,
        0xcd6c7cd557cd3f7cd297cd127ccfc7cce67ccd07ccba7cca47cc8f7cc797cc63,
        0x7cc4d7cc387cc227cc0d7cbf77cbe27cbcd7cbb87cba27cb8d7cb787cb637cb4,
        0xe7cb3a7cb257cb107cafb7cae77cad27cabd7caa97ca957ca807ca6c7ca587ca,
        0x437ca2f7ca1b7ca077c9f37c9df7c9cc7c9b87c9a47c9907c97d7c9697c9567c,
        0x9427c92f7c91b7c9087c8f57c8e27c8ce7c8bb7c8a87c8957c8827c86f7c85d7,
        0xc84a7c8377c8247c8127c7ff7c7ed7c7da7c7c87c7b57c7a37c7917c77f7c76d,
        0x7c75a7c7487c7367c7247c7137c7017c6ef7c6dd7c6cb7c6ba7c6a87c6977c68,
        0x57c6747c6627c6517c6407c62e7c61d7c60c7c5fb7c5ea7c5d97c5c87c5b77c5,
        0xa67c5957c5847c5747c5637c5527c5427c5317c5217c5107c5007c4f07c4df7c,
        0x4cf7c4bf7c4af7c49f7c48e7c47e7c46f7c45f7c44f7c43f7c42f7c41f7c4107,
        0xc4007c3f07c3e17c3d17c3c27c3b27c3a37c3947c3847c3757c3667c3577c348,
        0x7c3397c32a7c31b7c30c7c2fd7c2ee7c2df7c2d07c2c27c2b37c2a47c2967c28,
        0x77c2797c26a7c25c7c24e7c23f7c2317c2237c2157c2067c1f87c1ea7c1dc7c1,
        0xce7c1c07c1b27c1a57c1977c1897c17b7c16e7c1607c1527c1457c1377c12a7c,
        0x11c7c10f7c1027c0f47c0e77c0da7c0cd7c0c07c0b37c0a57c0987c08c7c07f7,
        0xc0727c0657c0587c04b7c03f7c0327c0257c0197c00c7c0007bff37bfe77bfda,
        0x7bfce7bfc27bfb57bfa97bf9d7bf917bf857bf797bf6c7bf607bf557bf497bf3,
        0xd7bf317bf257bf197bf0e7bf027bef67beeb7bedf7bed47bec87bebd7beb17be,
        0xa67be9b7be8f7be847be797be6e7be637be577be4c7be417be367be2c7be217b,
        0xe167be0b7be007bdf57bdeb7bde07bdd57bdcb7bdc07bdb67bdab7bda17bd967,
        0xbd8c7bd827bd787bd6d7bd637bd597bd4f7bd457bd3b7bd317bd277bd1d7bd13,
        0x7bd097bcff7bcf57bcec7bce27bcd87bccf7bcc57bcbb7bcb27bca87bc9f7bc9,
        0x67bc8c7bc837bc7a7bc707bc677bc5e7bc557bc4c7bc437bc3a7bc317bc287bc,
        0x1f7bc167bc0d7bc047bbfb7bbf37bbea7bbe17bbd97bbd07bbc87bbbf7bbb77b,
        0xbae7bba67bb9d7bb957bb8d7bb847bb7c7bb747bb6c7bb647bb5c7bb547bb4c7,
        0xbb447bb3c7bb347bb2c7bb247bb1d7bb157bb0d7bb057bafe7baf67baef7bae7,
        0x7bae07bad87bad17baca7bac27babb7bab47baac7baa57ba9e7ba977ba907ba8,
        0x97ba827ba7b7ba747ba6d7ba667ba5f7ba597ba527ba4b7ba457ba3e7ba377ba,
        0x317ba2a7ba247ba1d7ba177ba117ba0a7ba047b9fe7b9f87b9f17b9eb7b9e57b,
        0x9df7b9d97b9d37b9cd7b9c77b9c17b9bb7b9b67b9b07b9aa7b9a47b99f7b9997,
        0xb9937b98e7b9887b9837b97d7b9787b9737b96d7b9687b9637b95e7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9277b9227b91d7b9187b91,
        0x47b90f7b90b7b9067b9017b8fd7b8f97b8f47b8f07b8eb7b8e77b8e37b8df7b8,
        0xdb7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8bb7b8b77b8b37b8af7b8ac7b,
        0x8a87b8a47b8a17b89d7b89a7b8967b8937b88f7b88c7b8897b8857b8827b87f7,
        0xb87c7b8797b8757b8727b86f7b86c7b8697b8677b8647b8617b85e7b85b7b859,
        0x7b8567b8537b8517b84e7b84c7b8497b8477b8447b8427b8407b83e7b83b7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8257b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bff83bfb83bf283be583bd483bbf83ba683b8883b6783b4283b1983aec83ab,
        0xb83a8783a4f83a14839d5839938394f83907838bc8386e8381e837cb83775837,
        0x1e836c48366883609835a983547834e48347f83418833b083346832db8326f83,
        0x2028319483125830b58304482fd382f6182eef82e7c82e0882d9482d2082cab8,
        0x2c3782bc282b4d82ad782a62829ed82978829028288d82818827a38272f826ba,
        0x82646825d28255e824ea82477824048239282320822ae8223c821cb8215b820e,
        0xb8207b8200c81f9d81f2e81ec081e5381de681d7981d0d81ca281c3781bcc81b,
        0x6281af981a9081a27819bf81958818f18188a81825817bf8175a816f68169281,
        0x62f815cc8156a81508814a781446813e68138681327812c88126a8120c811af8,
        0x1152810f68109a8103f80fe480f8a80f3080ed780e7e80e2580dcd80d7680d1f,
        0x80cc880c7280c1d80bc880b7380b1f80acb80a7780a24809d2809808092e808d,
        0xd8088c8083c807ec8079c8074d806fe806b08066280614805c78057b8052e804,
        0xe2804978044b80401803b68036c80322802d98029080247801ff801b78016f80,
        0x128800e18009b800558000f7ffc97ff847ff3f7fefb7feb67fe737fe2f7fdec7,
        0xfda97fd667fd247fce27fca07fc5f7fc1e7fbdd7fb9d7fb5d7fb1d7fadd7fa9e,
        0x7fa5f7fa207f9e27f9a47f9667f9287f8eb7f8ae7f8717f8347f7f87f7bc7f78,
        0x17f7457f70a7f6cf7f6947f65a7f6207f5e67f5ac7f5737f53a7f5017f4c87f4,
        0x907f4577f41f7f3e87f3b07f3797f3427f30b7f2d57f29e7f2687f2327f1fd7f,
        0x1c77f1927f15d7f1287f0f37f0bf7f08b7f0577f0237eff07efbc7ef897ef567,
        0xef247eef17eebf7ee8d7ee5b7ee297edf77edc67ed957ed647ed337ed037ecd2,
        0x7eca27ec727ec427ec127ebe37ebb47eb857eb567eb277eaf87eaca7ea9c7ea6,
        0xe7ea407ea127e9e47e9b77e98a7e95d7e9307e9037e8d77e8aa7e87e7e8527e8,
        0x267e7fa7e7cf7e7a37e7787e74d7e7227e6f77e6cc7e6a27e6777e64d7e6237e,
        0x5f97e5d07e5a67e57c7e5537e52a7e5017e4d87e4af7e4877e45e7e4367e40e7,
        0xe3e67e3be7e3967e36e7e3477e31f7e2f87e2d17e2aa7e2837e25c7e2367e20f,
        0x7e1e97e1c37e19d7e1777e1517e12b7e1067e0e07e0bb7e0967e0717e04c7e02,
        0x77e0027dfde7dfb97df957df717df4d7df297df057dee17debd7de9a7de767de,
        0x537de307de0d7ddea7ddc77dda47dd827dd5f7dd3d7dd1a7dcf87dcd67dcb47d,
        0xc927dc717dc4f7dc2d7dc0c7dbeb7dbc97dba87db877db667db457db257db047,
        0xdae47dac37daa37da837da627da427da237da037d9e37d9c37d9a47d9847d965,
        0x7d9467d9277d9087d8e97d8ca7d8ab7d88c7d86e7d84f7d8317d8127d7f47d7d,
        0x67d7b87d79a7d77c7d75e7d7417d7237d7067d6e87d6cb7d6ae7d6917d6737d6,
        0x567d63a7d61d7d6007d5e37d5c77d5aa7d58e7d5727d5557d5397d51d7d5017d,
        0x4e57d4ca7d4ae7d4927d4777d45b7d4407d4247d4097d3ee7d3d37d3b87d39d7,
        0xd3827d3677d34c7d3327d3177d2fd7d2e27d2c87d2ae7d2947d2797d25f7d246,
        0x7d22c7d2127d1f87d1de7d1c57d1ab7d1927d1797d15f7d1467d12d7d1147d0f,
        0xb7d0e27d0c97d0b07d0977d07f7d0667d04e7d0357d01d7d0057cfec7cfd47cf,
        0xbc7cfa47cf8c7cf747cf5c7cf447cf2d7cf157cefe7cee67cecf7ceb77cea07c,
        0xe897ce727ce5a7ce437ce2c7ce157cdff7cde87cdd17cdba7cda47cd8d7cd777,
        0xcd607cd4a7cd347cd1e7cd077ccf17ccdb7ccc57ccaf7cc997cc847cc6e7cc58,
        0x7cc437cc2d7cc187cc027cbed7cbd87cbc27cbad7cb987cb837cb6e7cb597cb4,
        0x47cb2f7cb1a7cb067caf17cadc7cac87cab37ca9f7ca8a7ca767ca627ca4e7ca,
        0x397ca257ca117c9fd7c9e97c9d57c9c27c9ae7c99a7c9867c9737c95f7c94c7c,
        0x9387c9257c9127c8fe7c8eb7c8d87c8c57c8b27c89f7c88c7c8797c8667c8537,
        0xc8407c82e7c81b7c8097c7f67c7e37c7d17c7bf7c7ac7c79a7c7887c7767c763,
        0x7c7517c73f7c72d7c71b7c70a7c6f87c6e67c6d47c6c37c6b17c69f7c68e7c67,
        0xc7c66b7c65a7c6487c6377c6267c6157c6037c5f27c5e17c5d07c5bf7c5ae7c5,
        0x9e7c58d7c57c7c56b7c55b7c54a7c53a7c5297c5197c5087c4f87c4e77c4d77c,
        0x4c77c4b77c4a77c4977c4867c4767c4677c4577c4477c4377c4277c4177c4087,
        0xc3f87c3e97c3d97c3ca7c3ba7c3ab7c39b7c38c7c37d7c36e7c35e7c34f7c340,
        0x7c3317c3227c3137c3047c2f57c2e77c2d87c2c97c2ba7c2ac7c29d7c28f7c28,
        0x07c2727c2637c2557c2467c2387c22a7c21c7c20e7c1ff7c1f17c1e37c1d57c1,
        0xc77c1b97c1ac7c19e7c1907c1827c1747c1677c1597c14c7c13e7c1317c1237c,
        0x1167c1087c0fb7c0ee7c0e17c0d37c0c67c0b97c0ac7c09f7c0927c0857c0787,
        0xc06b7c05e7c0527c0457c0387c02c7c01f7c0127c0067bff97bfed7bfe07bfd4,
        0x7bfc87bfbb7bfaf7bfa37bf977bf8b7bf7f7bf727bf667bf5a7bf4f7bf437bf3,
        0x77bf2b7bf1f7bf137bf087befc7bef07bee57bed97bece7bec27beb77beac7be,
        0xa07be957be8a7be7e7be737be687be5d7be527be477be3c7be317be267be1b7b,
        0xe107be067bdfb7bdf07bde57bddb7bdd07bdc67bdbb7bdb17bda67bd9c7bd917,
        0xbd877bd7d7bd727bd687bd5e7bd547bd4a7bd407bd367bd2c7bd227bd187bd0e,
        0x7bd047bcfa7bcf07bce77bcdd7bcd37bcca7bcc07bcb77bcad7bca47bc9a7bc9,
        0x17bc887bc7e7bc757bc6c7bc637bc597bc507bc477bc3e7bc357bc2c7bc237bc,
        0x1a7bc117bc097bc007bbf77bbee7bbe67bbdd7bbd47bbcc7bbc37bbbb7bbb27b,
        0xbaa7bba27bb997bb917bb897bb807bb787bb707bb687bb607bb587bb507bb487,
        0xbb407bb387bb307bb287bb207bb197bb117bb097bb027bafa7baf37baeb7bae3,
        0x7badc7bad57bacd7bac67babf7bab77bab07baa97baa27ba9b7ba937ba8c7ba8,
        0x57ba7e7ba777ba717ba6a7ba637ba5c7ba557ba4f7ba487ba417ba3b7ba347ba,
        0x2e7ba277ba217ba1a7ba147ba0d7ba077ba017b9fb7b9f47b9ee7b9e87b9e27b,
        0x9dc7b9d67b9d07b9ca7b9c47b9be7b9b87b9b37b9ad7b9a77b9a17b99c7b9967,
        0xb9917b98b7b9867b9807b97b7b9757b9707b96b7b9657b9607b95b7b9567b951,
        0x7b94c7b9477b9427b93d7b9387b9337b92e7b9297b9247b91f7b91b7b9167b91,
        0x17b90d7b9087b9047b8ff7b8fb7b8f67b8f27b8ee7b8e97b8e57b8e17b8dd7b8,
        0xd97b8d47b8d07b8cc7b8c87b8c47b8c07b8bd7b8b97b8b57b8b17b8ad7b8aa7b,
        0x8a67b8a27b89f7b89b7b8987b8947b8917b88e7b88a7b8877b8847b8807b87d7,
        0xb87a7b8777b8747b8717b86e7b86b7b8687b8657b8627b85f7b85d7b85a7b857,
        0x7b8557b8527b84f7b84d7b84a7b8487b8467b8437b8417b83f7b83c7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8267b8257b8237b8217b8,
        0x207b81e7b81c7b81b7b8197b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 239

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
        checkHeight grid (reachTick 206 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P239
