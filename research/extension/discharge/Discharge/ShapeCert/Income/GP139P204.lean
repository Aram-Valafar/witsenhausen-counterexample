import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afdf7af7c7aed97adfc7ace77aba67aa357a8a47a6f37a5297a34b7a16,
        0x079f6a79d6b79b68799647976079560793627916978f7578d8978ba3789c3787,
        0xec7861d7845478294780db77f2a77d8177be077a45778b377727775a27742577,
        0x2ad7713d76fd376e6e76d1076bb976a6676919767d17668f765527641a762e67,
        0x61b87608d75f6875e4775d2975c1075afb759ea758dd757d4756ce755cb754cc,
        0x753d0752d8751e2750f07500174f1574e2c74d4574c6274b8174aa2749c6748e,
        0xd748167474274670745a0744d3744077433e74277741b2740ef7402e73f6f73e,
        0xb373df773d3e73c8773bd173b1d73a6b739ba7390b7385e737b2737087365f73,
        0x5b8735137346e733cc7332a7328a731ec7314e730b27301872f7e72ee672e4f7,
        0x2dba72d2572c9272c0072b6f72adf72a50729c272935728aa7281f727967270d,
        0x72686725ff7257a724f572471723ef7236d722ec7226c721ed7216f720f17207,
        0x571ff971f7e71f0471e8b71e1271d9a71d2371cad71c3871bc371b4f71adc71a,
        0x6a719f87198771916718a771837717c97175b716ee7168271616715ab7154171,
        0x4d77146d714057139d71335712ce71268712027119d71139710d4710717100e7,
        0x0fac70f4a70ee870e8770e2770dc770d6870d0970cab70c4d70bf070b9370b36,
        0x70ada70a7f70a24709c97096f70916708bd708647080c707b47075c70705706a,
        0xf7065870603705ad7055870504704b07045c70409703b67036370311702bf702,
        0x6e7021d701cc7017c7012c700dc7008d7003e6ffef6ffa16ff536ff066feb96f,
        0xe6c6fe206fdd36fd886fd3c6fcf16fca66fc5c6fc116fbc76fb7e6fb356faec6,
        0xfaa36fa5b6fa136f9cb6f9836f93c6f8f56f8af6f8696f8236f7dd6f7976f752,
        0x6f70d6f6c96f6856f6406f5fd6f5b96f5766f5336f4f06f4ae6f46c6f42a6f3e,
        0x86f3a76f3656f3246f2e46f2a36f2636f2236f1e36f1a46f1656f1266f0e76f0,
        0xa96f06a6f02c6efee6efb16ef736ef366eef96eebd6ee806ee446ee086edcc6e,
        0xd916ed556ed1a6ecdf6eca46ec6a6ec2f6ebf56ebbb6eb826eb486eb0f6ead66,
        0xea9d6ea646ea2c6e9f36e9bb6e9836e94c6e9146e8dd6e8a66e86f6e8386e801,
        0x6e7cb6e7956e75f6e7296e6f36e6be6e6886e6536e61e6e5e96e5b56e5806e54,
        0xc6e5186e4e46e4b06e47d6e4496e4166e3e36e3b06e37e6e34b6e3196e2e66e2,
        0xb46e2826e2516e21f6e1ee6e1bc6e18b6e15a6e1296e0f96e0c86e0986e0686e,
        0x0386e0086dfd86dfa86df796df4a6df1b6deec6debd6de8e6de606de316de036,
        0xddd56dda76dd796dd4b6dd1e6dcf06dcc36dc966dc696dc3c6dc0f6dbe36dbb6,
        0x6db8a6db5e6db326db066dada6daae6da836da576da2c6da016d9d66d9ab6d98,
        0x06d9566d92b6d9016d8d76d8ac6d8826d8596d82f6d8056d7dc6d7b26d7896d7,
        0x606d7376d70e6d6e56d6bd6d6946d66c6d6436d61b6d5f36d5cb6d5a36d57c6d,
        0x5546d52d6d5056d4de6d4b76d4906d4696d4426d41b6d3f56d3ce6d3a86d3826,
        0xd35b6d3356d3106d2ea6d2c46d29e6d2796d2536d22e6d2096d1e46d1bf6d19a,
        0x6d1756d1516d12c6d1086d0e36d0bf6d09b6d0776d0536d02f6d00b6cfe86cfc,
        0x46cfa16cf7d6cf5a6cf376cf146cef16cece6ceab6ce896ce666ce446ce216cd,
        0xff6cddd6cdbb6cd996cd776cd556cd336cd126ccf06cccf6ccae6cc8c6cc6b6c,
        0xc4a6cc296cc086cbe76cbc76cba66cb866cb656cb456cb256cb046cae46cac46,
        0xcaa56ca856ca656ca456ca266ca066c9e76c9c86c9a96c9896c96a6c94b6c92d,
        0x6c90e6c8ef6c8d06c8b26c8946c8756c8576c8396c81b6c7fd6c7df6c7c16c7a,
        0x36c7856c7686c74a6c72d6c70f6c6f26c6d56c6b86c69b6c67e6c6616c6446c6,
        0x276c60b6c5ee6c5d16c5b56c5996c57c6c5606c5446c5286c50c6c4f06c4d46c,
        0x4b96c49d6c4816c4666c44a6c42f6c4146c3f96c3de6c3c26c3a76c38d6c3726,
        0xc3576c33c6c3226c3076c2ed6c2d26c2b86c29e6c2846c2696c24f6c2356c21c,
        0x6c2026c1e86c1ce6c1b56c19b6c1826c1686c14f6c1366c11d6c1046c0eb6c0d,
        0x26c0b96c0a06c0876c06e6c0566c03d6c0256c00c6bff46bfdc6bfc36bfab6bf,
        0x936bf7b6bf636bf4b6bf346bf1c6bf046beed6bed56bebe6bea66be8f6be786b,
        0xe606be496be326be1b6be046bded6bdd66bdc06bda96bd926bd7c6bd656bd4f6,
        0xbd396bd226bd0c6bcf66bce06bcca6bcb46bc9e6bc886bc726bc5c6bc476bc31,
        0x6bc1c6bc066bbf16bbdb6bbc66bbb16bb9c6bb876bb726bb5d6bb486bb336bb1,
        0xe6bb096baf56bae06bacc6bab76baa36ba8e6ba7a6ba666ba526ba3e6ba296ba,
        0x156ba026b9ee6b9da6b9c66b9b26b99f6b98b6b9786b9646b9516b93d6b92a6b,
        0x9176b9046b8f16b8de6b8cb6b8b86b8a56b8926b87f6b86d6b85a6b8476b8356,
        0xb8226b8106b7fe6b7eb6b7d96b7c76b7b56b7a36b7916b77f6b76d6b75b6b749,
        0x6b7386b7266b7146b7036b6f16b6e06b6cf6b6bd6b6ac6b69b6b68a6b6796b66,
        0x86b6576b6466b6356b6246b6136b6036b5f26b5e26b5d16b5c16b5b06b5a06b5,
        0x8f6b57f6b56f6b55f6b54f6b53f6b52f6b51f6b50f6b4ff6b4f06b4e06b4d06b,
        0x4c16b4b16b4a26b4926b4836b4746b4646b4556b4466b4376b4286b4196b40a6,
        0xb3fb6b3ec6b3de6b3cf6b3c06b3b26b3a36b3956b3866b3786b3696b35b6b34d,
        0x6b33f6b3316b3236b3156b3076b2f96b2eb6b2dd6b2cf6b2c26b2b46b2a76b29,
        0x96b28c6b27e6b2716b2646b2566b2496b23c6b22f6b2226b2156b2086b1fb6b1,
        0xee6b1e16b1d56b1c86b1bc6b1af6b1a26b1966b18a6b17d6b1716b1656b1596b,
        0x14c6b1406b1346b1286b11c6b1116b1056b0f96b0ed6b0e26b0d66b0cb6b0bf6,
        0xb0b46b0a86b09d6b0926b0866b07b6b0706b0656b05a6b04f6b0446b0396b02e,
        0x6b0246b0196b00e6b0046aff96afef6afe46afda6afd06afc56afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af616af586af4e6af446af3b6af316af,
        0x286af1f6af156af0c6af036aefa6aef16aee76aede6aed56aecd6aec46aebb6a,
        0xeb26aea96aea16ae986ae906ae876ae7f6ae766ae6e6ae666ae5e6ae566ae4d6,
        0xae456ae3d6ae356ae2e6ae266ae1e6ae166ae0e6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xd6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace26acdd6acd86acd36accf6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7afef7afad7af2a7ae6a7ad707ac457aaec7a96a7a7c97a60b7a4377a2527a06,
        0x179e6779c6579a627985e7965c7945d792627906b78e7c78c9378ab0788d4787,
        0x017853578371781b477fff77e5377cae77b107797a777eb77662774e17736777,
        0x1f37708676f1f76dbe76c6376b0e769be768747672f765ef764b57637f7624e7,
        0x612175ffa75ed675db775c9c75b8575a727596375857757507564b7554b7544d,
        0x753537525c751697507874f8a74ea074db874cd374bf074b1174a34749597488,
        0x1747ab746d874607745397446c743a2742da74214741507408e73fce73f1173e,
        0x5473d9a73ce273c2b73b7673ac373a1273962738b4738087375d736b37360b73,
        0x565734c07341d7337b732da7323b7319d731007306572fcb72f3272e9a72e047,
        0x2d6f72cdb72c4872bb772b2672a9772a097297c728ef72864727da72751726c9,
        0x72642725bc72537724b372430723ae7232c722ac7222c721ad72130720b37203,
        0x771fbb71f4171ec771e4e71dd671d5f71ce871c7271bfd71b8971b1571aa371a,
        0x30719bf7194e718de7186f718007179271725716b87164c715e1715767150c71,
        0x4a271439713d171369713027129b71235711d07116b71106710a37103f70fdd7,
        0x0f7a70f1970eb870e5770df770d9770d3870cda70c7c70c1e70bc170b6470b08,
        0x70aad70a51709f77099c70942708e97089070838707df7078870731706da7068,
        0x37062d705d8705837052e704da7048670432703df7038c7033a702e870296702,
        0x45701f4701a47015470104700b470065700176ffc86ff7a6ff2d6fedf6fe926f,
        0xe466fdf96fdad6fd626fd166fccb6fc816fc366fbec6fba36fb596fb106fac76,
        0xfa7f6fa376f9ef6f9a76f9606f9196f8d26f88c6f8466f8006f7ba6f7756f730,
        0x6f6eb6f6a76f6626f61f6f5db6f5986f5546f5126f4cf6f48d6f44b6f4096f3c,
        0x76f3866f3456f3046f2c36f2836f2436f2036f1c46f1846f1456f1066f0c86f0,
        0x896f04b6f00d6efd06ef926ef556ef186eedb6ee9e6ee626ee266edea6edae6e,
        0xd736ed386ecfd6ecc26ec876ec4d6ec126ebd86eb9f6eb656eb2c6eaf26eab96,
        0xea816ea486ea106e9d76e99f6e9676e9306e8f86e8c16e88a6e8536e81d6e7e6,
        0x6e7b06e77a6e7446e70e6e6d86e6a36e66e6e6396e6046e5cf6e59b6e5666e53,
        0x26e4fe6e4ca6e4976e4636e4306e3fd6e3ca6e3976e3646e3326e2ff6e2cd6e2,
        0x9b6e2696e2386e2066e1d56e1a46e1736e1426e1116e0e06e0b06e0806e0506e,
        0x0206dff06dfc06df916df616df326df036ded46dea56de776de486de1a6ddec6,
        0xddbe6dd906dd626dd346dd076dcda6dcac6dc7f6dc526dc266dbf96dbcc6dba0,
        0x6db746db486db1c6daf06dac46da986da6d6da426da166d9eb6d9c06d9966d96,
        0xb6d9406d9166d8ec6d8c26d8976d86e6d8446d81a6d7f06d7c76d79e6d7756d7,
        0x4b6d7236d6fa6d6d16d6a86d6806d6586d62f6d6076d5df6d5b76d58f6d5686d,
        0x5406d5196d4f26d4ca6d4a36d47c6d4556d42f6d4086d3e16d3bb6d3956d36f6,
        0xd3486d3226d2fd6d2d76d2b16d28c6d2666d2416d21c6d1f66d1d16d1ad6d188,
        0x6d1636d13e6d11a6d0f56d0d16d0ad6d0896d0656d0416d01d6cffa6cfd66cfb,
        0x26cf8f6cf6c6cf496cf256cf026cee06cebd6ce9a6ce776ce556ce336ce106cd,
        0xee6cdcc6cdaa6cd886cd666cd446cd236cd016cce06ccbe6cc9d6cc7c6cc5b6c,
        0xc3a6cc196cbf86cbd76cbb66cb966cb756cb556cb356cb156caf46cad46cab46,
        0xca956ca756ca556ca366ca166c9f76c9d76c9b86c9996c97a6c95b6c93c6c91d,
        0x6c8fe6c8e06c8c16c8a36c8846c8666c8486c82a6c80c6c7ee6c7d06c7b26c79,
        0x46c7766c7596c73b6c71e6c7016c6e36c6c66c6a96c68c6c66f6c6526c6366c6,
        0x196c5fc6c5e06c5c36c5a76c58b6c56e6c5526c5366c51a6c4fe6c4e26c4c76c,
        0x4ab6c48f6c4746c4586c43d6c4216c4066c3eb6c3d06c3b56c39a6c37f6c3646,
        0xc34a6c32f6c3146c2fa6c2e06c2c56c2ab6c2916c2776c25c6c2426c2296c20f,
        0x6c1f56c1db6c1c26c1a86c18f6c1756c15c6c1426c1296c1106c0f76c0de6c0c,
        0x56c0ac6c0936c07b6c0626c0496c0316c0186c0006bfe86bfd06bfb76bf9f6bf,
        0x876bf6f6bf576bf406bf286bf106bef86bee16bec96beb26be9a6be836be6c6b,
        0xe556be3e6be276be106bdf96bde26bdcb6bdb46bd9e6bd876bd716bd5a6bd446,
        0xbd2d6bd176bd016bceb6bcd56bcbf6bca96bc936bc7d6bc676bc526bc3c6bc26,
        0x6bc116bbfc6bbe66bbd16bbbc6bba66bb916bb7c6bb676bb526bb3d6bb296bb1,
        0x46baff6baea6bad66bac16baad6ba996ba846ba706ba5c6ba486ba336ba1f6ba,
        0x0b6b9f86b9e46b9d06b9bc6b9a96b9956b9816b96e6b95a6b9476b9346b9216b,
        0x90d6b8fa6b8e76b8d46b8c16b8ae6b89b6b8896b8766b8636b8516b83e6b82c6,
        0xb8196b8076b7f56b7e26b7d06b7be6b7ac6b79a6b7886b7766b7646b7526b741,
        0x6b72f6b71d6b70c6b6fa6b6e96b6d76b6c66b6b56b6a46b6926b6816b6706b65,
        0xf6b64e6b63d6b62d6b61c6b60b6b5fa6b5ea6b5d96b5c96b5b86b5a86b5986b5,
        0x876b5776b5676b5576b5476b5376b5276b5176b5076b4f76b4e86b4d86b4c86b,
        0x4b96b4a96b49a6b48b6b47b6b46c6b45d6b44e6b43e6b42f6b4206b4116b4036,
        0xb3f46b3e56b3d66b3c86b3b96b3aa6b39c6b38d6b37f6b3716b3626b3546b346,
        0x6b3386b32a6b31c6b30e6b3006b2f26b2e46b2d66b2c96b2bb6b2ad6b2a06b29,
        0x26b2856b2786b26a6b25d6b2506b2436b2356b2286b21b6b20e6b2026b1f56b1,
        0xe86b1db6b1ce6b1c26b1b56b1a96b19c6b1906b1836b1776b16b6b15f6b1536b,
        0x1466b13a6b12e6b1226b1176b10b6b0ff6b0f36b0e76b0dc6b0d06b0c56b0b96,
        0xb0ae6b0a36b0976b08c6b0816b0766b06b6b05f6b0546b04a6b03f6b0346b029,
        0x6b01e6b0146b0096affe6aff46afe96afdf6afd56afca6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af666af5d6af536af496af406af366af2d6af,
        0x236af1a6af116af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae726ae6a6ae626ae5a6ae516ae496,
        0xae416ae396ae316ae2a6ae226ae1a6ae126ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76adcf6adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 204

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
        checkHeight grid (reachTick 139 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 204 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 204 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 204 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 204 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 204 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 204 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P204
