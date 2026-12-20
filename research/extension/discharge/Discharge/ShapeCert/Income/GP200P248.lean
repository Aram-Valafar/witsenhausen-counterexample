import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085fed85fb685f5a85edb85e3c85d8185ca885bb985ab38599a858708573,
        0xb855fa854af8535d85207850ad84f5284df584c9884b3c849e28488b84735845,
        0xe3844958434a84204840c183f8383e4983d1483be383ab88398f8386c8374d83,
        0x6328351d8340a832fc831f3830ed82fec82eee82df382cfd82c0a82b1b82a2f8,
        0x29478286282781826a2825c6824ee824188234682276821a9820df8201781f52,
        0x81e8f81dcf81d1281c5681b9d81ae781a3281980818cf8182181775816cb8162,
        0x28157c814d78143581394812f581257811bb811218108980ff280f5c80ec880e,
        0x3680da580d1680c8880bfb80b7080ae680a5d809d68094f808cb80847807c480,
        0x743806c380644805c680549804ce80453803da80361802ea80273801fe801898,
        0x0116800a3800317ffc07ff517fee17fe737fe067fd9a7fd2e7fcc37fc597fbf0,
        0x7fb887fb207fab97fa537f9ee7f9897f9257f8c27f85f7f7fe7f79c7f73c7f6d,
        0xc7f67d7f61f7f5c17f5647f5077f4ab7f4507f3f57f39b7f3417f2e87f2907f2,
        0x387f1e17f18a7f1347f0de7f0897f0357efe17ef8d7ef3a7eee87ee967ee447e,
        0xdf37eda37ed537ed037ecb47ec657ec177ebc97eb7c7eb2f7eae37ea977ea4b7,
        0xea007e9b57e96b7e9217e8d77e88e7e8457e7fd7e7b57e76e7e7277e6e07e699,
        0x7e6537e60e7e5c87e5837e53f7e4fb7e4b77e4737e4307e3ed7e3ab7e3697e32,
        0x77e2e57e2a47e2637e2237e1e27e1a37e1637e1247e0e57e0a67e0687e02a7df,
        0xec7dfae7df717df347def87debb7de7f7de437de087ddcd7dd927dd577dd1d7d,
        0xce27dca97dc6f7dc367dbfc7dbc47db8b7db537db1a7dae37daab7da747da3c7,
        0xda067d9cf7d9997d9627d92c7d8f77d8c17d88c7d8577d8227d7ed7d7b97d785,
        0x7d7517d71d7d6ea7d6b67d6837d6507d61e7d5eb7d5b97d5877d5557d5247d4f,
        0x27d4c17d4907d45f7d42e7d3fe7d3cd7d39d7d36d7d33e7d30e7d2df7d2b07d2,
        0x817d2527d2237d1f57d1c77d1997d16b7d13d7d10f7d0e27d0b57d0887d05b7d,
        0x02e7d0027cfd57cfa97cf7d7cf517cf257cefa7cece7cea37ce787ce4d7ce227,
        0xcdf87cdcd7cda37cd797cd4f7cd257ccfb7ccd27cca87cc7f7cc567cc2d7cc04,
        0x7cbdc7cbb37cb8b7cb627cb3a7cb127caea7cac37ca9b7ca747ca4d7ca257c9f,
        0xe7c9d77c9b17c98a7c9647c93d7c9177c8f17c8cb7c8a57c8807c85a7c8347c8,
        0x0f7c7ea7c7c57c7a07c77b7c7567c7327c70d7c6e97c6c57c6a17c67d7c6597c,
        0x6357c6117c5ee7c5ca7c5a77c5847c5617c53e7c51b7c4f87c4d67c4b37c4917,
        0xc46f7c44d7c42a7c4097c3e77c3c57c3a37c3827c3607c33f7c31e7c2fd7c2dc,
        0x7c2bb7c29a7c2797c2597c2387c2187c1f87c1d87c1b77c1977c1787c1587c13,
        0x87c1197c0f97c0da7c0ba7c09b7c07c7c05d7c03e7c01f7c0017bfe27bfc37bf,
        0xa57bf877bf687bf4a7bf2c7bf0e7bef07bed27beb57be977be7a7be5c7be3f7b,
        0xe217be047bde77bdca7bdad7bd907bd747bd577bd3a7bd1e7bd017bce57bcc97,
        0xbcad7bc917bc757bc597bc3d7bc217bc057bbea7bbce7bbb37bb987bb7c7bb61,
        0x7bb467bb2b7bb107baf57bada7bac07baa57ba8a7ba707ba567ba3b7ba217ba0,
        0x77b9ed7b9d37b9b97b99f7b9857b96b7b9527b9387b91f7b9057b8ec7b8d27b8,
        0xb97b8a07b8877b86e7b8557b83c7b8237b80b7b7f27b7da7b7c17b7a97b7907b,
        0x7787b7607b7487b72f7b7177b7007b6e87b6d07b6b87b6a07b6897b6717b65a7,
        0xb6427b62b7b6147b5fc7b5e57b5ce7b5b77b5a07b5897b5737b55c7b5457b52e,
        0x7b5187b5017b4eb7b4d57b4be7b4a87b4927b47c7b4667b4507b43a7b4247b40,
        0xe7b3f87b3e37b3cd7b3b77b3a27b38c7b3777b3627b34c7b3377b3227b30d7b2,
        0xf87b2e37b2ce7b2b97b2a47b2907b27b7b2667b2527b23d7b2297b2147b2007b,
        0x1ec7b1d87b1c37b1af7b19b7b1877b1737b15f7b14c7b1387b1247b1107b0fd7,
        0xb0e97b0d67b0c27b0af7b09c7b0887b0757b0627b04f7b03c7b0297b0167b003,
        0x7aff07afdd7afcb7afb87afa57af937af807af6e7af5b7af497af377af247af1,
        0x27af007aeee7aedc7aeca7aeb87aea67ae947ae827ae717ae5f7ae4d7ae3c7ae,
        0x2a7ae197ae077adf67ade57add37adc27adb17ada07ad8f7ad7e7ad6d7ad5c7a,
        0xd4b7ad3a7ad297ad187ad087acf77ace67acd67acc57acb57aca47ac947ac847,
        0xac737ac637ac537ac437ac337ac237ac137ac037abf37abe37abd37abc47abb4,
        0x7aba47ab957ab857ab767ab667ab577ab477ab387ab297ab197ab0a7aafb7aae,
        0xc7aadd7aace7aabf7aab07aaa17aa927aa847aa757aa667aa587aa497aa3a7aa,
        0x2c7aa1d7aa0f7aa017a9f27a9e47a9d67a9c77a9b97a9ab7a99d7a98f7a9817a,
        0x9737a9657a9577a94a7a93c7a92e7a9207a9137a9057a8f87a8ea7a8dd7a8cf7,
        0xa8c27a8b57a8a77a89a7a88d7a8807a8737a8657a8587a84b7a83e7a8327a825,
        0x7a8187a80b7a7fe7a7f27a7e57a7d87a7cc7a7bf7a7b37a7a67a79a7a78e7a78,
        0x17a7757a7697a75c7a7507a7447a7387a72c7a7207a7147a7087a6fc7a6f07a6,
        0xe57a6d97a6cd7a6c27a6b67a6aa7a69f7a6937a6887a67c7a6717a6667a65a7a,
        0x64f7a6447a6397a62e7a6227a6177a60c7a6017a5f67a5ec7a5e17a5d67a5cb7,
        0xa5c07a5b67a5ab7a5a07a5967a58b7a5817a5767a56c7a5617a5577a54d7a542,
        0x7a5387a52e7a5247a51a7a5107a5067a4fc7a4f27a4e87a4de7a4d47a4ca7a4c,
        0x17a4b77a4ad7a4a47a49a7a4907a4877a47d7a4747a46b7a4617a4587a44f7a4,
        0x457a43c7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3eb7a3e27a3d97a,
        0x3d17a3c87a3bf7a3b77a3ae7a3a57a39d7a3947a38c7a3847a37b7a3737a36b7,
        0xa3627a35a7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30a7a302,
        0x7a2fb7a2f37a2eb7a2e47a2dc7a2d47a2cd7a2c57a2be7a2b77a2af7a2a87a2a,
        0x17a2997a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2,
        0x457a23e7a2387a2317a22a7a2247a21d7a2177a2107a20a7a2037a1fd7a1f77a,
        0x1f07a1ea7a1e47a1de7a1d87a1d27a1cb7a1c57a1bf7a1b97a1b47a1ae7a1a87,
        0xa1a27a19c7a1977a1917a18b7a1867a1807a17b7a1757a1707a16a7a1657a160,
        0x7a15a7a1557a1507a14b7a1457a1407a13b7a1367a1317a12c7a1277a1237a11,
        0xe7a1197a1147a10f7a10b7a1067a1027a0fd7a0f97a0f47a0f07a0eb7a0e77a0,
        0xe37a0de7a0da7a0d67a0d27a0ce7a0c97a0c57a0c17a0bd7a0b97a0b67a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09c7a0987a0947a0917a08e7a08a7a0877a0837,
        0xa0807a07d7a07a7a0777a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ff785fd185f8885f1a85e8b85dde85d1485c2f85b3585a2585904857d48569,
        0x88555285404852b08515884ffd84ea184d4484be784a8d84934847de8468a845,
        0x3a843ee842a5841608402083ee483dad83c7a83b4c83a22838fc837db836be83,
        0x5a68349283382832768316f8306b82f6b82e6f82d7782c8382b9282aa4829ba8,
        0x28d4827f082710826338255982482823ae822dd8220f821438207a81fb481ef0,
        0x81e2f81d7081cb381bf981b4181a8c819d88192781878817cb8171f81676815c,
        0xf8152981486813e481344812a5812098116e810d48103d80fa780f1280e7f80d,
        0xed80d5d80cce80c4180bb580b2a80aa180a19809928090d80888808058078480,
        0x7038068380605805888050b80490804168039d80325802ae80238801c38014f8,
        0x00dc8006a7fff97ff887ff197feaa7fe3c7fdd07fd647fcf87fc8e7fc247fbbc,
        0x7fb547faec7fa867fa207f9bb7f9577f8f37f8907f82e7f7cd7f76c7f70c7f6a,
        0xd7f64e7f5f07f5927f5357f4d97f47d7f4227f3c87f36e7f3157f2bc7f2647f2,
        0x0d7f1b57f15f7f1097f0b47f05f7f00b7efb77ef647ef117eebf7ee6d7ee1c7e,
        0xdcb7ed7a7ed2b7ecdb7ec8c7ec3e7ebf07eba27eb557eb097eabc7ea717ea257,
        0xe9da7e9907e9467e8fc7e8b37e86a7e8217e7d97e7917e74a7e7037e6bc7e676,
        0x7e6307e5eb7e5a67e5617e51d7e4d97e4957e4527e40f7e3cc7e38a7e3487e30,
        0x67e2c57e2847e2437e2027e1c27e1837e1437e1047e0c57e0877e0497e00b7df,
        0xcd7df907df537df167ded97de9d7de617de267ddea7ddaf7dd747dd3a7dcff7d,
        0xcc57dc8c7dc527dc197dbe07dba77db6f7db367dafe7dac77da8f7da587da217,
        0xd9ea7d9b47d97d7d9477d9117d8dc7d8a67d8717d83c7d8087d7d37d79f7d76b,
        0x7d7377d7037d6d07d69d7d66a7d6377d6057d5d27d5a07d56e7d53c7d50b7d4d,
        0x97d4a87d4777d4477d4167d3e67d3b57d3857d3567d3267d2f77d2c77d2987d2,
        0x697d23b7d20c7d1de7d1b07d1827d1547d1267d0f97d0cb7d09e7d0717d0447d,
        0x0187cfeb7cfbf7cf937cf677cf3b7cf107cee47ceb97ce8e7ce637ce387ce0d7,
        0xcde37cdb87cd8e7cd647cd3a7cd107cce77ccbd7cc947cc6b7cc417cc197cbf0,
        0x7cbc77cb9f7cb767cb4e7cb267cafe7cad77caaf7ca877ca607ca397ca127c9e,
        0xb7c9c47c99d7c9777c9507c92a7c9047c8de7c8b87c8927c86d7c8477c8227c7,
        0xfd7c7d77c7b27c78d7c7697c7447c7207c6fb7c6d77c6b37c68f7c66b7c6477c,
        0x6237c6007c5dc7c5b97c5967c5727c54f7c52d7c50a7c4e77c4c57c4a27c4807,
        0xc45e7c43b7c4197c3f87c3d67c3b47c3937c3717c3507c32e7c30d7c2ec7c2cb,
        0x7c2aa7c28a7c2697c2497c2287c2087c1e87c1c77c1a77c1877c1687c1487c12,
        0x87c1097c0e97c0ca7c0ab7c08c7c06d7c04e7c02f7c0107bff17bfd37bfb47bf,
        0x967bf777bf597bf3b7bf1d7beff7bee17bec47bea67be887be6b7be4d7be307b,
        0xe137bdf67bdd97bdbc7bd9f7bd827bd657bd497bd2c7bd107bcf37bcd77bcbb7,
        0xbc9f7bc837bc677bc4b7bc2f7bc137bbf87bbdc7bbc17bba57bb8a7bb6f7bb54,
        0x7bb387bb1d7bb037bae87bacd7bab27ba987ba7d7ba637ba487ba2e7ba147b9f,
        0xa7b9e07b9c67b9ac7b9927b9787b95e7b9457b92b7b9127b8f87b8df7b8c67b8,
        0xad7b8947b87b7b8627b8497b8307b8177b7fe7b7e67b7cd7b7b57b79c7b7847b,
        0x76c7b7547b73c7b7237b70b7b6f47b6dc7b6c47b6ac7b6957b67d7b6657b64e7,
        0xb6377b61f7b6087b5f17b5da7b5c37b5ac7b5957b57e7b5677b5507b53a7b523,
        0x7b50d7b4f67b4e07b4c97b4b37b49d7b4877b4717b45b7b4457b42f7b4197b40,
        0x37b3ed7b3d87b3c27b3ad7b3977b3827b36c7b3577b3427b32d7b3177b3027b2,
        0xed7b2d87b2c47b2af7b29a7b2857b2717b25c7b2477b2337b21f7b20a7b1f67b,
        0x1e27b1cd7b1b97b1a57b1917b17d7b1697b1557b1427b12e7b11a7b1077b0f37,
        0xb0e07b0cc7b0b97b0a57b0927b07f7b06c7b0587b0457b0327b01f7b00c7affa,
        0x7afe77afd47afc17afaf7af9c7af897af777af657af527af407af2e7af1b7af0,
        0x97aef77aee57aed37aec17aeaf7ae9d7ae8b7ae7a7ae687ae567ae457ae337ae,
        0x217ae107adff7aded7addc7adcb7adb97ada87ad977ad867ad757ad647ad537a,
        0xd427ad317ad217ad107acff7acef7acde7acce7acbd7acad7ac9c7ac8c7ac7c7,
        0xac6b7ac5b7ac4b7ac3b7ac2b7ac1b7ac0b7abfb7abeb7abdb7abcc7abbc7abac,
        0x7ab9c7ab8d7ab7d7ab6e7ab5e7ab4f7ab407ab307ab217ab127ab037aaf47aae,
        0x57aad57aac67aab87aaa97aa9a7aa8b7aa7c7aa6e7aa5f7aa507aa427aa337aa,
        0x257aa167aa087a9f97a9eb7a9dd7a9cf7a9c07a9b27a9a47a9967a9887a97a7a,
        0x96c7a95e7a9517a9437a9357a9277a91a7a90c7a8fe7a8f17a8e37a8d67a8c97,
        0xa8bb7a8ae7a8a17a8937a8867a8797a86c7a85f7a8527a8457a8387a82b7a81e,
        0x7a8117a8057a7f87a7eb7a7df7a7d27a7c57a7b97a7ad7a7a07a7947a7877a77,
        0xb7a76f7a7637a7567a74a7a73e7a7327a7267a71a7a70e7a7027a6f67a6eb7a6,
        0xdf7a6d37a6c77a6bc7a6b07a6a57a6997a68e7a6827a6777a66b7a6607a6557a,
        0x6497a63e7a6337a6287a61d7a6127a6077a5fc7a5f17a5e67a5db7a5d07a5c67,
        0xa5bb7a5b07a5a67a59b7a5907a5867a57b7a5717a5677a55c7a5527a5487a53d,
        0x7a5337a5297a51f7a5157a50b7a5017a4f77a4ed7a4e37a4d97a4cf7a4c57a4b,
        0xc7a4b27a4a87a49f7a4957a48c7a4827a4797a46f7a4667a45c7a4537a44a7a4,
        0x417a4377a42e7a4257a41c7a4137a40a7a4017a3f87a3ef7a3e67a3de7a3d57a,
        0x3cc7a3c37a3bb7a3b27a3aa7a3a17a3997a3907a3887a37f7a3777a36f7a3667,
        0xa35e7a3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3067a2fe,
        0x7a2f77a2ef7a2e77a2e07a2d87a2d17a2c97a2c27a2ba7a2b37a2ab7a2a47a29,
        0xd7a2967a28e7a2877a2807a2797a2727a26b7a2647a25d7a2567a24f7a2497a2,
        0x427a23b7a2347a22e7a2277a2217a21a7a2147a20d7a2077a2007a1fa7a1f47a,
        0x1ed7a1e77a1e17a1db7a1d57a1ce7a1c87a1c27a1bc7a1b77a1b17a1ab7a1a57,
        0xa19f7a1997a1947a18e7a1887a1837a17d7a1787a1727a16d7a1687a1627a15d,
        0x7a1587a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1177a1127a10d7a1087a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cb7a0c77a0c37a0bf7a0bb7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0327a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 248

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
        checkHeight grid (reachTick 200 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P248
