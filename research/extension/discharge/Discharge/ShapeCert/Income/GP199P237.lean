import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fc833f0833dc833c08339d833728333f83306832c58327d8322f831d,
        0xa831808311f830b98304d82fdd82f6882eee82e7082dee82d6982ce082c5482b,
        0xc582b3482aa082a0a82972828d88283c827a08270182663825c2825228248082,
        0x3de8233c8229a821f782154820b28200f81f6d81ecb81e2a81d8881ce881c478,
        0x1ba781b0881a6a819cc8192f81893817f88175d816c38162a81592814fb81465,
        0x813d08133b812a88121581184810f38106380fd580f4780eba80e2e80da380d1,
        0xa80c9180c0980b8280afb80a76809f28096f808ec8086b807ea8076b806ec806,
        0x6e805f180575804fa80480804068038e803168029f80229801b48013f800cc80,
        0x0597ffe77ff767ff057fe967fe277fdb87fd4b7fcde7fc727fc077fb9d7fb337,
        0xfaca7fa617f9fa7f9937f92c7f8c77f8617f7fd7f7997f7367f6d47f6727f611,
        0x7f5b07f5507f4f17f4927f4347f3d67f3797f31d7f2c17f2667f20b7f1b17f15,
        0x77f0fe7f0a57f04d7eff57ef9e7ef487eef27ee9c7ee477edf37ed9f7ed4b7ec,
        0xf87eca57ec537ec017ebb07eb5f7eb0f7eabf7ea707ea217e9d27e9847e9367e,
        0x8e97e89c7e8507e8037e7b87e76d7e7227e6d77e68d7e6437e5fa7e5b17e5697,
        0xe5217e4d97e4917e44a7e4037e3bd7e3777e3317e2ec7e2a77e2637e21e7e1da,
        0x7e1977e1547e1117e0ce7e08c7e04a7e0087dfc77df867df457df057dec47de8,
        0x57de457de067ddc77dd887dd4a7dd0c7dcce7dc917dc537dc167dbda7db9d7db,
        0x617db257daea7daaf7da747da397d9fe7d9c47d98a7d9507d9177d8dd7d8a47d,
        0x86c7d8337d7fb7d7c37d78b7d7547d71c7d6e57d6ae7d6787d6417d60b7d5d57,
        0xd59f7d56a7d5357d5007d4cb7d4967d4627d42e7d3fa7d3c67d3927d35f7d32c,
        0x7d2f97d2c67d2937d2617d22f7d1fd7d1cb7d19a7d1687d1377d1067d0d57d0a,
        0x57d0747d0447d0147cfe47cfb57cf857cf567cf277cef87cec97ce9a7ce6c7ce,
        0x3e7ce107cde27cdb47cd877cd597cd2c7ccff7ccd27cca57cc797cc4c7cc207c,
        0xbf47cbc87cb9c7cb717cb457cb1a7caef7cac47ca997ca6e7ca447ca1a7c9ef7,
        0xc9c57c99b7c9727c9487c91e7c8f57c8cc7c8a37c87a7c8517c8297c8007c7d8,
        0x7c7b07c7877c7607c7387c7107c6e97c6c17c69a7c6737c64c7c6257c5fe7c5d,
        0x87c5b17c58b7c5657c53f7c5197c4f37c4cd7c4a77c4827c45d7c4377c4127c3,
        0xed7c3c97c3a47c37f7c35b7c3367c3127c2ee7c2ca7c2a67c2827c25f7c23b7c,
        0x2187c1f47c1d17c1ae7c18b7c1687c1457c1237c1007c0de7c0bc7c0997c0777,
        0xc0557c0337c0117bff07bfce7bfad7bf8b7bf6a7bf497bf287bf077bee67bec5,
        0x7bea57be847be647be437be237be037bde37bdc37bda37bd837bd647bd447bd2,
        0x57bd057bce67bcc77bca87bc897bc6a7bc4b7bc2c7bc0e7bbef7bbd17bbb27bb,
        0x947bb767bb587bb3a7bb1c7bafe7bae07bac37baa57ba887ba6a7ba4d7ba307b,
        0xa137b9f67b9d97b9bc7b99f7b9837b9667b94a7b92d7b9117b8f47b8d87b8bc7,
        0xb8a07b8847b8687b84d7b8317b8157b7fa7b7de7b7c37b7a87b78c7b7717b756,
        0x7b73b7b7207b7067b6eb7b6d07b6b67b69b7b6817b6667b64c7b6327b6187b5f,
        0xe7b5e47b5ca7b5b07b5967b57c7b5637b5497b5307b5167b4fd7b4e47b4ca7b4,
        0xb17b4987b47f7b4667b44e7b4357b41c7b4047b3eb7b3d37b3ba7b3a27b3897b,
        0x3717b3597b3417b3297b3117b2f97b2e17b2ca7b2b27b29a7b2837b26b7b2547,
        0xb23d7b2257b20e7b1f77b1e07b1c97b1b27b19b7b1847b16e7b1577b1407b12a,
        0x7b1137b0fd7b0e67b0d07b0ba7b0a47b08e7b0777b0617b04c7b0367b0207b00,
        0xa7aff47afdf7afc97afb47af9e7af897af737af5e7af497af347af1f7af0a7ae,
        0xf57aee07aecb7aeb67aea17ae8d7ae787ae637ae4f7ae3b7ae267ae127adfd7a,
        0xde97add57adc17adad7ad997ad857ad717ad5d7ad497ad367ad227ad0e7acfb7,
        0xace77acd47acc07acad7ac9a7ac877ac737ac607ac4d7ac3a7ac277ac147ac01,
        0x7abef7abdc7abc97abb77aba47ab917ab7f7ab6c7ab5a7ab487ab357ab237ab1,
        0x17aaff7aaed7aadb7aac97aab77aaa57aa937aa827aa707aa5e7aa4d7aa3b7aa,
        0x297aa187aa077a9f57a9e47a9d37a9c17a9b07a99f7a98e7a97d7a96c7a95b7a,
        0x94a7a9397a9297a9187a9077a8f77a8e67a8d57a8c57a8b57a8a47a8947a8837,
        0xa8737a8637a8537a8437a8337a8237a8137a8037a7f37a7e37a7d37a7c47a7b4,
        0x7a7a47a7957a7857a7767a7667a7577a7477a7387a7297a71a7a70a7a6fb7a6e,
        0xc7a6dd7a6ce7a6bf7a6b07a6a17a6937a6847a6757a6667a6587a6497a63b7a6,
        0x2c7a61e7a60f7a6017a5f37a5e47a5d67a5c87a5ba7a5ac7a59e7a5907a5827a,
        0x5747a5667a5587a54a7a53c7a52f7a5217a5137a5067a4f87a4eb7a4dd7a4d07,
        0xa4c27a4b57a4a87a49b7a48d7a4807a4737a4667a4597a44c7a43f7a4327a425,
        0x7a4187a40c7a3ff7a3f27a3e67a3d97a3cc7a3c07a3b37a3a77a39b7a38e7a38,
        0x27a3767a3697a35d7a3517a3457a3397a32d7a3217a3157a3097a2fd7a2f17a2,
        0xe57a2da7a2ce7a2c27a2b77a2ab7a29f7a2947a2897a27d7a2727a2667a25b7a,
        0x2507a2457a2397a22e7a2237a2187a20d7a2027a1f77a1ec7a1e17a1d77a1cc7,
        0xa1c17a1b67a1ac7a1a17a1967a18c7a1817a1777a16c7a1627a1587a14d7a143,
        0x7a1397a12f7a1257a11a7a1107a1067a0fc7a0f27a0e97a0df7a0d57a0cb7a0c,
        0x17a0b87a0ae7a0a47a09b7a0917a0877a07e7a0757a06b7a0627a0587a04f7a0,
        0x467a03d7a0347a02a7a0217a0187a00f7a00679ffd79ff479feb79fe379fda79,
        0xfd179fc879fc079fb779fae79fa679f9d79f9579f8c79f8479f7c79f7379f6b7,
        0x9f6379f5b79f5279f4a79f4279f3a79f3279f2a79f2279f1a79f1279f0b79f03,
        0x79efb79ef379eec79ee479edc79ed579ecd79ec679ebe79eb779eb079ea879ea,
        0x179e9a79e9379e8b79e8479e7d79e7679e6f79e6879e6179e5a79e5379e4c79e,
        0x4679e3f79e3879e3179e2b79e2479e1e79e1779e1179e0a79e0479dfd79df779,
        0xdf179deb79de479dde79dd879dd279dcc79dc679dc079dba79db479dae79da87,
        0x9da279d9d79d9779d9179d8c79d8679d8079d7b79d7579d7079d6b79d6579d60,
        0x79d5a79d5579d5079d4b79d4679d4179d3c79d3679d3279d2d79d2879d2379d1,
        0xe79d1979d1479d1079d0b79d0679d0279cfd79cf979cf479cf079ceb79ce779c,
        0xe379cde79cda79cd679cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcae79caa79ca779ca379c9f79c9c79c9879c9579c9179c8e79c8a79c8779c847,
        0x9c8079c7d79c7a79c7779c7379c7079c6d79c6a79c6779c6479c6279c5f79c5c,
        0x79c5979c5679c5479c5179c4f79c4c79c4979c4779c4579c4279c4079c3d79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833fe833f6833e6833ce833ae833878335983322832e5832a18325683205831a,
        0xd8314f830ec830838301582fa282f2b82eaf82e2f82dab82d2482c9a82c0c82b,
        0x7c82aea82a54829bd829248288a827ee82750826b28261282572824d18242f82,
        0x38d822eb82248821a5821038206081fbe81f1c81e7a81dd881d3781c9781bf78,
        0x1b5781ab981a1b8197d818e181845817aa8171081676815de81546814b08141a,
        0x81385812f18125e811cc8113b810ab8101c80f8d80f0080e7480de980d5e80cd,
        0x580c4c80bc580b3e80ab980a34809b08092d808ab8082a807aa8072b806ad806,
        0x30805b380537804bd80443803ca80352802da80264801ee80179801058009280,
        0x0207ffae7ff3d7fecd7fe5e7fdef7fd827fd147fca87fc3d7fbd27fb687fafe7,
        0xfa957fa2d7f9c67f95f7f8f97f8947f82f7f7cb7f7687f7057f6a37f6417f5e0,
        0x7f5807f5207f4c17f4637f4057f3a87f34b7f2ef7f2937f2387f1de7f1847f12,
        0xa7f0d17f0797f0217efca7ef737ef1d7eec77ee727ee1d7edc87ed757ed217ec,
        0xce7ec7c7ec2a7ebd97eb887eb377eae77ea977ea487e9f97e9ab7e95d7e90f7e,
        0x8c27e8767e8297e7de7e7927e7477e6fc7e6b27e6687e61f7e5d67e58d7e5457,
        0xe4fd7e4b57e46e7e4277e3e07e39a7e3547e30f7e2ca7e2857e2407e1fc7e1b9,
        0x7e1757e1327e0ef7e0ad7e06b7e0297dfe77dfa67df657df257dee47dea47de6,
        0x57de257dde67dda87dd697dd2b7dced7dcaf7dc727dc357dbf87dbbc7db7f7db,
        0x437db087dacc7da917da567da1b7d9e17d9a77d96d7d9337d8fa7d8c17d8887d,
        0x84f7d8177d7df7d7a77d76f7d7387d7017d6ca7d6937d65c7d6267d5f07d5ba7,
        0xd5857d54f7d51a7d4e57d4b07d47c7d4487d4137d3e07d3ac7d3787d3457d312,
        0x7d2df7d2ad7d27a7d2487d2167d1e47d1b27d1817d1507d11f7d0ee7d0bd7d08,
        0xd7d05c7d02c7cffc7cfcc7cf9d7cf6e7cf3e7cf0f7cee07ceb27ce837ce557ce,
        0x277cdf97cdcb7cd9d7cd707cd427cd157cce87ccbc7cc8f7cc627cc367cc0a7c,
        0xbde7cbb27cb867cb5b7cb307cb047cad97caae7ca847ca597ca2f7ca047c9da7,
        0xc9b07c9867c95d7c9337c90a7c8e07c8b77c88e7c8667c83d7c8147c7ec7c7c4,
        0x7c79b7c7737c74c7c7247c6fc7c6d57c6ae7c6867c65f7c6387c6127c5eb7c5c,
        0x47c59e7c5787c5527c52c7c5067c4e07c4ba7c4957c46f7c44a7c4257c4007c3,
        0xdb7c3b67c3927c36d7c3497c3247c3007c2dc7c2b87c2947c2707c24d7c2297c,
        0x2067c1e37c1c07c19d7c17a7c1577c1347c1127c0ef7c0cd7c0aa7c0887c0667,
        0xc0447c0227c0017bfdf7bfbd7bf9c7bf7b7bf5a7bf387bf177bef77bed67beb5,
        0x7be947be747be547be337be137bdf37bdd37bdb37bd937bd747bd547bd347bd1,
        0x57bcf67bcd67bcb77bc987bc797bc5a7bc3c7bc1d7bbfe7bbe07bbc27bba37bb,
        0x857bb677bb497bb2b7bb0d7baef7bad27bab47ba977ba797ba5c7ba3f7ba217b,
        0xa047b9e77b9cb7b9ae7b9917b9747b9587b93b7b91f7b9037b8e67b8ca7b8ae7,
        0xb8927b8767b85a7b83f7b8237b8087b7ec7b7d17b7b57b79a7b77f7b7647b749,
        0x7b72e7b7137b6f87b6dd7b6c37b6a87b68e7b6737b6597b63f7b6257b60b7b5f,
        0x17b5d77b5bd7b5a37b5897b56f7b5567b53c7b5237b50a7b4f07b4d77b4be7b4,
        0xa57b48c7b4737b45a7b4417b4297b4107b3f77b3df7b3c67b3ae7b3967b37d7b,
        0x3657b34d7b3357b31d7b3057b2ed7b2d67b2be7b2a67b28f7b2777b2607b2487,
        0xb2317b21a7b2037b1ec7b1d57b1be7b1a77b1907b1797b1627b14c7b1357b11e,
        0x7b1087b0f27b0db7b0c57b0af7b0997b0837b06c7b0577b0417b02b7b0157aff,
        0xf7afea7afd47afbe7afa97af937af7e7af697af547af3e7af297af147aeff7ae,
        0xea7aed57aec17aeac7ae977ae827ae6e7ae597ae457ae307ae1c7ae087adf37a,
        0xddf7adcb7adb77ada37ad8f7ad7b7ad677ad537ad407ad2c7ad187ad057acf17,
        0xacde7acca7acb77aca37ac907ac7d7ac6a7ac577ac447ac317ac1e7ac0b7abf8,
        0x7abe57abd37abc07abad7ab9b7ab887ab767ab637ab517ab3f7ab2c7ab1a7ab0,
        0x87aaf67aae47aad27aac07aaae7aa9c7aa8a7aa797aa677aa557aa447aa327aa,
        0x217aa0f7a9fe7a9ed7a9db7a9ca7a9b97a9a87a9977a9857a9747a9647a9537a,
        0x9427a9317a9207a9107a8ff7a8ee7a8de7a8cd7a8bd7a8ac7a89c7a88c7a87b7,
        0xa86b7a85b7a84b7a83b7a82b7a81b7a80b7a7fb7a7eb7a7db7a7cb7a7bc7a7ac,
        0x7a79d7a78d7a77d7a76e7a75f7a74f7a7407a7307a7217a7127a7037a6f47a6e,
        0x57a6d67a6c77a6b87a6a97a69a7a68b7a67d7a66e7a65f7a6517a6427a6337a6,
        0x257a6177a6087a5fa7a5eb7a5dd7a5cf7a5c17a5b37a5a57a5977a5897a57b7a,
        0x56d7a55f7a5517a5437a5357a5287a51a7a50d7a4ff7a4f17a4e47a4d77a4c97,
        0xa4bc7a4ae7a4a17a4947a4877a47a7a46d7a45f7a4527a4467a4397a42c7a41f,
        0x7a4127a4057a3f97a3ec7a3df7a3d37a3c67a3ba7a3ad7a3a17a3947a3887a37,
        0xc7a36f7a3637a3577a34b7a33f7a3337a3277a31b7a30f7a3037a2f77a2eb7a2,
        0xdf7a2d47a2c87a2bc7a2b17a2a57a29a7a28e7a2837a2777a26c7a2617a2557a,
        0x24a7a23f7a2347a2297a21e7a2137a2087a1fd7a1f27a1e77a1dc7a1d17a1c67,
        0xa1bc7a1b17a1a67a19c7a1917a1877a17c7a1727a1677a15d7a1537a1487a13e,
        0x7a1347a12a7a1207a1157a10b7a1017a0f77a0ed7a0e47a0da7a0d07a0c67a0b,
        0xc7a0b37a0a97a09f7a0967a08c7a0837a0797a0707a0667a05d7a0547a04b7a0,
        0x417a0387a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79fd579,
        0xfcd79fc479fbb79fb379faa79fa279f9979f9179f8879f8079f7879f6f79f677,
        0x9f5f79f5779f4e79f4679f3e79f3679f2e79f2679f1e79f1679f0f79f0779eff,
        0x79ef779ef079ee879ee079ed979ed179eca79ec279ebb79eb379eac79ea579e9,
        0xd79e9679e8f79e8879e8179e7a79e7379e6c79e6579e5e79e5779e5079e4979e,
        0x4279e3c79e3579e2e79e2879e2179e1a79e1479e0d79e0779e0179dfa79df479,
        0xdee79de779de179ddb79dd579dcf79dc979dc379dbd79db779db179dab79da57,
        0x9d9f79d9a79d9479d8e79d8979d8379d7e79d7879d7379d6d79d6879d6279d5d,
        0x79d5879d5379d4d79d4879d4379d3e79d3979d3479d2f79d2a79d2579d2079d1,
        0xc79d1779d1279d0d79d0979d0479d0079cfb79cf679cf279cee79ce979ce579c,
        0xe179cdc79cd879cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcac79ca879ca579ca179c9d79c9a79c9679c9379c8f79c8c79c8979c8579c827,
        0x9c7f79c7b79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5b,
        0x79c5879c5579c5279c5079c4d79c4b79c4879c4679c4379c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 237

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
        checkHeight grid (reachTick 199 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P237
