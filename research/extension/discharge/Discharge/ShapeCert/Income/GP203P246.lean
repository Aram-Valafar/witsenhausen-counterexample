import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857f7857db857ad8576d8571c856bc8564a855ca8553c854a1853f98534,
        0x78528b851c5850f78502284f4784e6784d8184c9784baa84abb849ca848d6847,
        0xe2846ed845f8845028440d8431884225841338404183f5283e6383d7783c8c83,
        0xba383abd839d8838f583814837368365a83580834a8833d3832ff8322e8315f8,
        0x309282fc882f0082e3982d7582cb382bf382b3682a7a829c082909828538279f,
        0x826ed8263d8258f824e38243882390822e982243821a0820fe8205e81fbf81f2,
        0x281e8681ded81d5481cbd81c2881b9481b0181a70819e081951818c481838817,
        0xae817248169c81616815908150b8148881406813858130581287812098118c81,
        0x111810968101d80fa480f2d80eb680e4180dcc80d5880ce680c7480c0380b938,
        0x0b2480ab580a48809db8096f809048089a80830807c880760806f9806928062d,
        0x805c880564805008049d8043b803da8037980319802b98025b801fc8019f8014,
        0x2800e68008a8002f7ffd57ff7b7ff217fec97fe717fe197fdc27fd6b7fd157fc,
        0xc07fc6b7fc177fbc37fb707fb1d7faca7fa797fa277f9d67f9867f9367f8e77f,
        0x8987f8497f7fb7f7ad7f7607f7137f6c77f67b7f6307f5e57f59a7f5507f5067,
        0xf4bd7f4747f42b7f3e37f39b7f3547f30d7f2c67f2807f23a7f1f47f1af7f16a,
        0x7f1267f0e27f09e7f05b7f0187efd57ef927ef507ef0f7eecd7ee8c7ee4b7ee0,
        0xb7edcb7ed8b7ed4c7ed0c7ecce7ec8f7ec517ec137ebd57eb987eb5b7eb1e7ea,
        0xe17eaa57ea697ea2d7e9f27e9b77e97c7e9417e9077e8cd7e8937e85a7e8207e,
        0x7e77e7af7e7767e73e7e7067e6ce7e6977e65f7e6287e5f27e5bb7e5857e54f7,
        0xe5197e4e37e4ae7e4797e4447e40f7e3da7e3a67e3727e33e7e30b7e2d77e2a4,
        0x7e2717e23e7e20c7e1d97e1a77e1757e1437e1127e0e17e0af7e07e7e04e7e01,
        0xd7dfed7dfbd7df8d7df5d7df2d7defe7decf7dea07de717de427de137dde57dd,
        0xb77dd897dd5b7dd2e7dd007dcd37dca67dc797dc4c7dc1f7dbf37dbc77db9b7d,
        0xb6f7db437db177daec7dac17da967da6b7da407da157d9eb7d9c07d9967d96c7,
        0xd9427d9187d8ef7d8c57d89c7d8737d84a7d8217d7f87d7d07d7a77d77f7d757,
        0x7d72f7d7077d6df7d6b87d6907d6697d6427d61b7d5f47d5cd7d5a77d5807d55,
        0xa7d5347d50d7d4e77d4c27d49c7d4767d4517d42b7d4067d3e17d3bc7d3977d3,
        0x737d34e7d32a7d3057d2e17d2bd7d2997d2757d2517d22e7d20a7d1e77d1c37d,
        0x1a07d17d7d15a7d1377d1157d0f27d0d07d0ad7d08b7d0697d0477d0257d0037,
        0xcfe17cfc07cf9e7cf7d7cf5b7cf3a7cf197cef87ced77ceb67ce967ce757ce55,
        0x7ce347ce147cdf47cdd47cdb47cd947cd747cd557cd357cd167ccf67ccd77ccb,
        0x87cc997cc7a7cc5b7cc3c7cc1d7cbff7cbe07cbc27cba37cb857cb677cb497cb,
        0x2b7cb0d7caef7cad27cab47ca967ca797ca5c7ca3e7ca217ca047c9e77c9ca7c,
        0x9ad7c9917c9747c9577c93b7c91f7c9027c8e67c8ca7c8ae7c8927c8767c85a7,
        0xc83e7c8237c8077c7ec7c7d07c7b57c79a7c77f7c7647c7497c72e7c7137c6f8,
        0x7c6dd7c6c37c6a87c68e7c6737c6597c63f7c6257c60b7c5f17c5d77c5bd7c5a,
        0x37c5897c5707c5567c53d7c5237c50a7c4f17c4d77c4be7c4a57c48c7c4737c4,
        0x5b7c4427c4297c4117c3f87c3e07c3c77c3af7c3977c37e7c3667c34e7c3367c,
        0x31e7c3067c2ef7c2d77c2bf7c2a87c2907c2797c2617c24a7c2337c21b7c2047,
        0xc1ed7c1d67c1bf7c1a87c1927c17b7c1647c14e7c1377c1217c10a7c0f47c0de,
        0x7c0c77c0b17c09b7c0857c06f7c0597c0437c02e7c0187c0027bfed7bfd77bfc,
        0x17bfac7bf977bf817bf6c7bf577bf427bf2d7bf187bf037beee7bed97bec47be,
        0xb07be9b7be867be727be5d7be497be347be207be0c7bdf87bde47bdcf7bdbb7b,
        0xda77bd947bd807bd6c7bd587bd447bd317bd1d7bd0a7bcf67bce37bccf7bcbc7,
        0xbca97bc967bc837bc6f7bc5c7bc497bc377bc247bc117bbfe7bbeb7bbd97bbc6,
        0x7bbb47bba17bb8f7bb7c7bb6a7bb587bb457bb337bb217bb0f7bafd7baeb7bad,
        0x97bac77bab57baa37ba927ba807ba6e7ba5d7ba4b7ba3a7ba287ba177ba067b9,
        0xf47b9e37b9d27b9c17b9b07b99f7b98e7b97d7b96c7b95b7b94a7b9397b9297b,
        0x9187b9087b8f77b8e77b8d67b8c67b8b57b8a57b8957b8857b8747b8647b8547,
        0xb8447b8347b8247b8147b8057b7f57b7e57b7d57b7c67b7b67b7a67b7977b787,
        0x7b7787b7697b7597b74a7b73b7b72c7b71d7b70d7b6fe7b6ef7b6e07b6d17b6c,
        0x37b6b47b6a57b6967b6887b6797b66a7b65c7b64d7b63f7b6307b6227b6147b6,
        0x057b5f77b5e97b5db7b5cc7b5be7b5b07b5a27b5947b5877b5797b56b7b55d7b,
        0x54f7b5427b5347b5267b5197b50b7b4fe7b4f07b4e37b4d67b4c87b4bb7b4ae7,
        0xb4a17b4947b4867b4797b46c7b45f7b4527b4467b4397b42c7b41f7b4127b406,
        0x7b3f97b3ed7b3e07b3d37b3c77b3bb7b3ae7b3a27b3967b3897b37d7b3717b36,
        0x57b3597b34d7b3417b3357b3297b31d7b3117b3057b2f97b2ee7b2e27b2d67b2,
        0xcb7b2bf7b2b37b2a87b29c7b2917b2867b27a7b26f7b2647b2597b24d7b2427b,
        0x2377b22c7b2217b2167b20b7b2007b1f57b1eb7b1e07b1d57b1ca7b1c07b1b57,
        0xb1ab7b1a07b1957b18b7b1817b1767b16c7b1627b1577b14d7b1437b1397b12f,
        0x7b1247b11a7b1107b1067b0fd7b0f37b0e97b0df7b0d57b0cc7b0c27b0b87b0a,
        0xf7b0a57b09b7b0927b0887b07f7b0767b06c7b0637b05a7b0517b0477b03e7b0,
        0x357b02c7b0237b01a7b0117b0087afff7aff67afee7afe57afdc7afd37afcb7a,
        0xfc27afb97afb17afa87afa07af987af8f7af877af7e7af767af6e7af667af5e7,
        0xaf557af4d7af457af3d7af357af2d7af267af1e7af167af0e7af067aeff7aef7,
        0x7aeef7aee87aee07aed97aed17aeca7aec27aebb7aeb47aeac7aea57ae9e7ae9,
        0x77ae8f7ae887ae817ae7a7ae737ae6c7ae657ae5e7ae587ae517ae4a7ae437ae,
        0x3d7ae367ae2f7ae297ae227ae1c7ae157ae0f7ae087ae027adfc7adf67adef7a,
        0xde97ade37addd7add77add17adcb7adc57adbf7adb97adb37adad7ada77ada27,
        0xad9c7ad967ad917ad8b7ad857ad807ad7a7ad757ad707ad6a7ad657ad607ad5a,
        0x7ad557ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1e7ad1,
        0x97ad157ad107ad0b7ad077ad027acfe7acf97acf57acf07acec7ace87ace37ac,
        0xdf7acdb7acd77acd37accf7acca7acc67acc27acbf7acbb7acb77acb37acaf7a,
        0xcab7aca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8b7ac887ac857ac817,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5a,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fb857e9857c48578d85744856ec856828560a85583854ee8544d853a0852e,
        0x9852288515d8508c84fb484ed684df384d0b84c2084b3284a428494f8485b847,
        0x66846718457c84486843928429e841ab840b983fc983eda83dec83d0183c1783,
        0xb2f83a498396683884837a5836c7835ec835138343d8336883296831c6830f88,
        0x302c82f6382e9c82dd782d1482c5382b9482ad782a1d82964828ad827f982746,
        0x82695825e6825388248d823e38233c82296821f18214e820ad8200e81f7081ed,
        0x481e3981da081d0881c7281bdd81b4a81ab881a27819988190a8187e817f3817,
        0x69816e081659815d28154d814ca81447813c581345812c681247811ca8114e81,
        0x0d38105980fe080f6880ef180e7b80e0680d9280d1f80cac80c3b80bcb80b5b8,
        0x0aec80a7e80a11809a580939808cf80865807fc807948072c806c58065f805fa,
        0x8059580532804ce8046c8040a803a980349802e98028a8022b801ce801708011,
        0x4800b88005c800027ffa87ff4e7fef57fe9c7fe457fded7fd977fd407fceb7fc,
        0x957fc417fbed7fb997fb467faf37faa17fa507f9ff7f9ae7f95e7f90e7f8bf7f,
        0x8707f8227f7d47f7877f73a7f6ed7f6a17f6557f60a7f5bf7f5757f52b7f4e17,
        0xf4987f44f7f4077f3bf7f3777f3307f2e97f2a37f25d7f2177f1d27f18d7f148,
        0x7f1047f0c07f07c7f0397eff67efb47ef717ef2f7eeee7eead7ee6c7ee2b7ede,
        0xb7edab7ed6b7ed2c7eced7ecae7ec707ec327ebf47ebb67eb797eb3c7eaff7ea,
        0xc37ea877ea4b7ea107e9d47e9997e95f7e9247e8ea7e8b07e8767e83d7e8047e,
        0x7cb7e7927e75a7e7227e6ea7e6b27e67b7e6447e60d7e5d67e5a07e56a7e5347,
        0xe4fe7e4c87e4937e45e7e4297e3f57e3c07e38c7e3587e3247e2f17e2be7e28a,
        0x7e2587e2257e1f27e1c07e18e7e15c7e12b7e0f97e0c87e0977e0667e0357e00,
        0x57dfd57dfa57df757df457df157dee67deb77de887de597de2b7ddfc7ddce7dd,
        0xa07dd727dd447dd177dce97dcbc7dc8f7dc627dc367dc097dbdd7dbb17db857d,
        0xb597db2d7db027dad67daab7da807da557da2a7da007d9d57d9ab7d9817d9577,
        0xd92d7d9047d8da7d8b17d8877d85e7d8357d80d7d7e47d7bc7d7937d76b7d743,
        0x7d71b7d6f37d6cc7d6a47d67d7d6557d62e7d6077d5e17d5ba7d5937d56d7d54,
        0x77d5207d4fa7d4d47d4af7d4897d4647d43e7d4197d3f47d3cf7d3aa7d3857d3,
        0x607d33c7d3177d2f37d2cf7d2ab7d2877d2637d23f7d21c7d1f87d1d57d1b27d,
        0x18f7d16c7d1497d1267d1037d0e17d0be7d09c7d07a7d0587d0367d0147cff27,
        0xcfd07cfaf7cf8d7cf6c7cf4b7cf2a7cf097cee87cec77cea67ce857ce657ce45,
        0x7ce247ce047cde47cdc47cda47cd847cd647cd457cd257cd067cce77ccc77cca,
        0x87cc897cc6a7cc4b7cc2d7cc0e7cbef7cbd17cbb27cb947cb767cb587cb3a7cb,
        0x1c7cafe7cae07cac37caa57ca887ca6a7ca4d7ca307ca137c9f67c9d97c9bc7c,
        0x99f7c9827c9667c9497c92d7c9107c8f47c8d87c8bc7c8a07c8847c8687c84c7,
        0xc8317c8157c7fa7c7de7c7c37c7a77c78c7c7717c7567c73b7c7207c7057c6eb,
        0x7c6d07c6b57c69b7c6817c6667c64c7c6327c6187c5fe7c5e47c5ca7c5b07c59,
        0x67c57d7c5637c5497c5307c5177c4fd7c4e47c4cb7c4b27c4997c4807c4677c4,
        0x4e7c4357c41d7c4047c3ec7c3d37c3bb7c3a37c38a7c3727c35a7c3427c32a7c,
        0x3127c2fa7c2e37c2cb7c2b37c29c7c2847c26d7c2567c23e7c2277c2107c1f97,
        0xc1e27c1cb7c1b47c19d7c1867c1707c1597c1427c12c7c1157c0ff7c0e97c0d2,
        0x7c0bc7c0a67c0907c07a7c0647c04e7c0387c0237c00d7bff77bfe27bfcc7bfb,
        0x77bfa17bf8c7bf777bf627bf4c7bf377bf227bf0d7bef87bee37becf7beba7be,
        0xa57be917be7c7be687be537be3f7be2a7be167be027bdee7bdda7bdc57bdb17b,
        0xd9e7bd8a7bd767bd627bd4e7bd3b7bd277bd137bd007bced7bcd97bcc67bcb37,
        0xbc9f7bc8c7bc797bc667bc537bc407bc2d7bc1a7bc077bbf57bbe27bbcf7bbbd,
        0x7bbaa7bb987bb857bb737bb617bb4e7bb3c7bb2a7bb187bb067baf47bae27bad,
        0x07babe7baac7ba9b7ba897ba777ba667ba547ba427ba317ba207ba0e7b9fd7b9,
        0xec7b9da7b9c97b9b87b9a77b9967b9857b9747b9637b9537b9427b9317b9207b,
        0x9107b8ff7b8ef7b8de7b8ce7b8bd7b8ad7b89d7b88d7b87c7b86c7b85c7b84c7,
        0xb83c7b82c7b81c7b80c7b7fd7b7ed7b7dd7b7cd7b7be7b7ae7b79f7b78f7b780,
        0x7b7707b7617b7527b7427b7337b7247b7157b7067b6f77b6e87b6d97b6ca7b6b,
        0xb7b6ac7b69e7b68f7b6807b6727b6637b6547b6467b6377b6297b61b7b60c7b5,
        0xfe7b5f07b5e27b5d47b5c57b5b77b5a97b59b7b58d7b5807b5727b5647b5567b,
        0x5487b53b7b52d7b5207b5127b5057b4f77b4ea7b4dc7b4cf7b4c27b4b47b4a77,
        0xb49a7b48d7b4807b4737b4667b4597b44c7b43f7b4327b4267b4197b40c7b3ff,
        0x7b3f37b3e67b3da7b3cd7b3c17b3b47b3a87b39c7b38f7b3837b3777b36b7b35,
        0xf7b3537b3477b33b7b32f7b3237b3177b30b7b2ff7b2f37b2e87b2dc7b2d07b2,
        0xc57b2b97b2ae7b2a27b2977b28b7b2807b2757b2697b25e7b2537b2487b23d7b,
        0x2327b2277b21c7b2117b2067b1fb7b1f07b1e57b1da7b1d07b1c57b1ba7b1b07,
        0xb1a57b19b7b1907b1867b17b7b1717b1677b15c7b1527b1487b13e7b1347b12a,
        0x7b11f7b1157b10b7b1027b0f87b0ee7b0e47b0da7b0d07b0c77b0bd7b0b37b0a,
        0xa7b0a07b0977b08d7b0847b07a7b0717b0687b05e7b0557b04c7b0437b03a7b0,
        0x317b0277b01e7b0157b00d7b0047affb7aff27afe97afe07afd87afcf7afc67a,
        0xfbe7afb57afad7afa47af9c7af937af8b7af837af7a7af727af6a7af627af5a7,
        0xaf517af497af417af397af317af297af227af1a7af127af0a7af027aefb7aef3,
        0x7aeeb7aee47aedc7aed57aecd7aec67aebf7aeb77aeb07aea97aea17ae9a7ae9,
        0x37ae8c7ae857ae7e7ae777ae707ae697ae627ae5b7ae547ae4d7ae477ae407ae,
        0x397ae337ae2c7ae267ae1f7ae187ae127ae0c7ae057adff7adf97adf27adec7a,
        0xde67ade07adda7add47adce7adc87adc27adbc7adb67adb07adaa7ada47ad9f7,
        0xad997ad937ad8e7ad887ad837ad7d7ad787ad727ad6d7ad687ad627ad5d7ad58,
        0x7ad537ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad257ad217ad1c7ad1,
        0x77ad127ad0e7ad097ad057ad007acfc7acf77acf37acee7acea7ace67ace17ac,
        0xdd7acd97acd57acd17accc7acc87acc47acc07acbd7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac977ac947ac917ac8d7ac8a7ac867ac837ac807,
        0xac7d7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 246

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
        checkHeight grid (reachTick 203 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P246
