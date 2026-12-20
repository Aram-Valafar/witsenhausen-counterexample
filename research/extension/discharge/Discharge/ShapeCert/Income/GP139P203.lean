import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abe37ab8b7aafc7aa377a9427a8237a6d87a56f7a3e77a2457a08f79ec,
        0xc79cfb79b21799407975d7957779394791b178fd078df478c1d78a4b7887e786,
        0xb8784f97833f7818d77fe177e3c77c9f77b0877978777ef7766b774ef7737977,
        0x209770a076f3c76ddd76c8576b33769e57689d7675a7661c764e3763af7627e7,
        0x61537602c75f0a75dec75cd275bbb75aa97599a7588f75788756847558475487,
        0x7538d75296751a3750b274fc574eda74df274d0d74c2b74b4c74a6e74994748b,
        0xc747e6747137464274573744a7743dc743147424e7418a740c87400873f4a73e,
        0x8e73dd373d1b73c6473baf73afb73a4a7399a738ec7383f73794736ea7364273,
        0x59b734f673453733b07330f73270731d2731357309972fff72f6672ece72e387,
        0x2da372d0e72c7b72bea72b5972ac972a3b729ad72921728967280c72782726fa,
        0x72673725ed72567724e372460723dd7235c722db7225b721dc7215e720e17206,
        0x571fe971f6e71ef571e7b71e0371d8c71d1571c9f71c2a71bb571b4171ace71a,
        0x5c719ea71979719097189a7182b717bd7174f716e2716767160a7159f7153571,
        0x4cb71462713fa713927132a712c37125d711f8711937112e710ca71067710047,
        0x0fa270f4070ede70e7e70e1d70dbe70d5f70d0070ca270c4470be770b8a70b2d,
        0x70ad270a7670a1b709c1709677090d708b47085c70803707ac70754706fd706a,
        0x770651705fb705a670551704fc704a87045570401703af7035c7030a702b8702,
        0x6770216701c57017570125700d670086700386ffe96ff9b6ff4d6ff006feb36f,
        0xe666fe196fdcd6fd826fd366fceb6fca06fc566fc0c6fbc26fb786fb2f6fae66,
        0xfa9e6fa556fa0d6f9c66f97e6f9376f8f06f8aa6f8636f81e6f7d86f7926f74d,
        0x6f7096f6c46f6806f63c6f5f86f5b46f5716f52e6f4ec6f4a96f4676f4256f3e,
        0x36f3a26f3616f3206f2df6f29f6f25f6f21f6f1df6f1a06f1616f1226f0e36f0,
        0xa46f0666f0286efea6efad6ef706ef326eef66eeb96ee7c6ee406ee046edc86e,
        0xd8d6ed526ed166ecdb6eca16ec666ec2c6ebf26ebb86eb7e6eb456eb0b6ead26,
        0xea9a6ea616ea286e9f06e9b86e9806e9486e9116e8da6e8a26e86b6e8356e7fe,
        0x6e7c86e7926e75c6e7266e6f06e6bb6e6856e6506e61b6e5e66e5b26e57d6e54,
        0x96e5156e4e16e4ae6e47a6e4476e4136e3e06e3ae6e37b6e3486e3166e2e46e2,
        0xb26e2806e24e6e21c6e1eb6e1ba6e1896e1586e1276e0f66e0c66e0956e0656e,
        0x0356e0056dfd66dfa66df776df476df186dee96deba6de8c6de5d6de2f6de016,
        0xddd26dda56dd776dd496dd1b6dcee6dcc16dc946dc676dc3a6dc0d6dbe16dbb4,
        0x6db886db5c6db306db046dad86daac6da816da556da2a6d9ff6d9d46d9a96d97,
        0xe6d9546d9296d8ff6d8d56d8ab6d8816d8576d82d6d8036d7da6d7b16d7876d7,
        0x5e6d7356d70c6d6e46d6bb6d6926d66a6d6426d61a6d5f16d5ca6d5a26d57a6d,
        0x5526d52b6d5046d4dc6d4b56d48e6d4676d4406d41a6d3f36d3cd6d3a66d3806,
        0xd35a6d3346d30e6d2e86d2c26d29d6d2776d2526d22d6d2086d1e36d1be6d199,
        0x6d1746d14f6d12b6d1066d0e26d0be6d09a6d0766d0526d02e6d00a6cfe66cfc,
        0x36cf9f6cf7c6cf596cf366cf136cef06cecd6ceaa6ce876ce656ce426ce206cd,
        0xfe6cddc6cdba6cd986cd766cd546cd326cd116ccef6ccce6ccac6cc8b6cc6a6c,
        0xc496cc286cc076cbe66cbc66cba56cb856cb646cb446cb246cb036cae36cac36,
        0xcaa36ca846ca646ca446ca256ca056c9e66c9c76c9a76c9886c9696c94a6c92c,
        0x6c90d6c8ee6c8cf6c8b16c8936c8746c8566c8386c81a6c7fc6c7de6c7c06c7a,
        0x26c7846c7676c7496c72c6c70e6c6f16c6d46c6b76c69a6c67d6c6606c6436c6,
        0x266c60a6c5ed6c5d16c5b46c5986c57c6c55f6c5436c5276c50b6c4ef6c4d46c,
        0x4b86c49c6c4816c4656c44a6c42e6c4136c3f86c3dd6c3c26c3a76c38c6c3716,
        0xc3566c33c6c3216c3066c2ec6c2d26c2b76c29d6c2836c2696c24f6c2356c21b,
        0x6c2016c1e76c1ce6c1b46c19b6c1816c1686c14e6c1356c11c6c1036c0ea6c0d,
        0x16c0b86c09f6c0866c06e6c0556c03d6c0246c00c6bff36bfdb6bfc36bfab6bf,
        0x936bf7b6bf636bf4b6bf336bf1b6bf046beec6bed46bebd6bea66be8e6be776b,
        0xe606be496be326be1b6be046bded6bdd66bdbf6bda96bd926bd7b6bd656bd4e6,
        0xbd386bd226bd0c6bcf56bcdf6bcc96bcb36bc9d6bc886bc726bc5c6bc466bc31,
        0x6bc1b6bc066bbf06bbdb6bbc66bbb16bb9b6bb866bb716bb5c6bb476bb336bb1,
        0xe6bb096baf46bae06bacb6bab76baa26ba8e6ba7a6ba656ba516ba3d6ba296ba,
        0x156ba016b9ed6b9d96b9c66b9b26b99e6b98b6b9776b9646b9506b93d6b92a6b,
        0x9176b9036b8f06b8dd6b8ca6b8b76b8a56b8926b87f6b86c6b85a6b8476b8356,
        0xb8226b8106b7fd6b7eb6b7d96b7c76b7b56b7a36b7916b77f6b76d6b75b6b749,
        0x6b7376b7266b7146b7036b6f16b6e06b6ce6b6bd6b6ac6b69b6b68a6b6786b66,
        0x76b6566b6466b6356b6246b6136b6026b5f26b5e16b5d16b5c06b5b06b59f6b5,
        0x8f6b57f6b56f6b55f6b54f6b53f6b52f6b51f6b50f6b4ff6b4ef6b4e06b4d06b,
        0x4c06b4b16b4a16b4926b4836b4736b4646b4556b4466b4376b4286b4196b40a6,
        0xb3fb6b3ec6b3dd6b3cf6b3c06b3b16b3a36b3946b3866b3786b3696b35b6b34d,
        0x6b33f6b3316b3226b3146b3076b2f96b2eb6b2dd6b2cf6b2c26b2b46b2a66b29,
        0x96b28b6b27e6b2716b2636b2566b2496b23c6b22f6b2226b2156b2086b1fb6b1,
        0xee6b1e16b1d56b1c86b1bb6b1af6b1a26b1966b1896b17d6b1716b1656b1586b,
        0x14c6b1406b1346b1286b11c6b1106b1056b0f96b0ed6b0e26b0d66b0ca6b0bf6,
        0xb0b36b0a86b09d6b0916b0866b07b6b0706b0656b05a6b04f6b0446b0396b02e,
        0x6b0246b0196b00e6b0046aff96afef6afe46afda6afcf6afc56afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af616af586af4e6af446af3b6af316af,
        0x286af1f6af156af0c6af036aefa6aef06aee76aede6aed56aecd6aec46aebb6a,
        0xeb26aea96aea16ae986ae906ae876ae7f6ae766ae6e6ae666ae5e6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae266ae1e6ae166ae0e6ae076adff6adf86adf06ade9,
        0x6ade16adda6add36adcc6adc56adbd6adb66adaf6ada96ada26ad9b6ad946ad8,
        0xd6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad076ad026acfd6acf76a,
        0xcf26aced6ace86ace26acdd6acd86acd36accf6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf17abb77ab437aa997a9bc7a8b17a77c7a6217a4a87a3137a16779faa79de,
        0x079c0b79a2d7984b79667794827929f790bd78ede78d0578b317896278798785,
        0xd67841978264780b577f0c77d6b77bd177a3e778b17772b775ab77432772bf77,
        0x15376fec76e8b76d3076bda76a8a7693f767fa766b97657e7644776315761e87,
        0x60bf75f9a75e7a75d5e75c4575b3175a20759147580b75705756037550475409,
        0x753117521c7512a7503b74f4f74e6674d7f74c9c74bbb74adc74a00749277485,
        0x07477c746aa745da7450c7444174378742b0741eb741287406773fa873eeb73e,
        0x3073d7673cbf73c0973b5573aa2739f17394273895737e97373e73696735ee73,
        0x548734a47340173360732bf7322173183730e77304c72fb272f1a72e8372ded7,
        0x2d5872cc572c3272ba172b1172a82729f472967728db72850727c77273e726b6,
        0x72630725aa72525724a17241e7239c7231b7229b7221b7219d7211f720a37202,
        0x771fac71f3171eb871e3f71dc771d5071cda71c6471bef71b7b71b0871a9571a,
        0x23719b271941718d171862717f47178671718716ac71640715d57156a7150071,
        0x4967142e713c57135e712f7712907122a711c571160710fc710987103570fd37,
        0x0f7170f0f70eae70e4d70dee70d8e70d2f70cd170c7370c1570bb870b5c70aff,
        0x70aa470a49709ee709947093a708e1708887082f707d77078070729706d27067,
        0xc70626705d07057b70527704d27047e7042b703d87038570333702e17028f702,
        0x3e701ed7019d7014d700fd700ae7005f700106ffc26ff746ff266fed96fe8c6f,
        0xe406fdf36fda76fd5c6fd116fcc66fc7b6fc316fbe76fb9d6fb546fb0b6fac26,
        0xfa796fa316f9e96f9a26f95b6f9146f8cd6f8876f8406f7fb6f7b56f7706f72b,
        0x6f6e66f6a26f65e6f61a6f5d66f5936f5506f50d6f4ca6f4886f4466f4046f3c,
        0x36f3816f3406f3006f2bf6f27f6f23f6f1ff6f1bf6f1806f1416f1026f0c46f0,
        0x856f0476f0096efcc6ef8e6ef516ef146eed76ee9b6ee5e6ee226ede66edab6e,
        0xd6f6ed346ecf96ecbe6ec836ec496ec0f6ebd56eb9b6eb616eb286eaef6eab66,
        0xea7d6ea456ea0c6e9d46e99c6e9646e92d6e8f56e8be6e8876e8506e8196e7e3,
        0x6e7ad6e7776e7416e70b6e6d56e6a06e66b6e6366e6016e5cc6e5986e5636e52,
        0xf6e4fb6e4c76e4946e4606e42d6e3fa6e3c76e3946e3626e32f6e2fd6e2cb6e2,
        0x996e2676e2356e2046e1d26e1a16e1706e13f6e10f6e0de6e0ae6e07d6e04d6e,
        0x01d6dfed6dfbe6df8e6df5f6df306df016ded26dea36de746de466de186ddea6,
        0xddbb6dd8e6dd606dd326dd056dcd76dcaa6dc7d6dc506dc236dbf76dbca6db9e,
        0x6db726db466db1a6daee6dac26da966da6b6da406da156d9e96d9bf6d9946d96,
        0x96d93f6d9146d8ea6d8c06d8966d86c6d8426d8186d7ef6d7c56d79c6d7736d7,
        0x4a6d7216d6f86d6cf6d6a76d67e6d6566d62e6d6056d5dd6d5b66d58e6d5666d,
        0x53f6d5176d4f06d4c96d4a26d47b6d4546d42d6d4066d3e06d3ba6d3936d36d6,
        0xd3476d3216d2fb6d2d56d2b06d28a6d2656d23f6d21a6d1f56d1d06d1ab6d186,
        0x6d1626d13d6d1186d0f46d0d06d0ac6d0886d0646d0406d01c6cff86cfd56cfb,
        0x16cf8e6cf6a6cf476cf246cf016cede6cebc6ce996ce766ce546ce316ce0f6cd,
        0xed6cdcb6cda96cd876cd656cd436cd216cd006ccde6ccbd6cc9c6cc7b6cc596c,
        0xc386cc186cbf76cbd66cbb56cb956cb746cb546cb346cb136caf36cad36cab36,
        0xca946ca746ca546ca356ca156c9f66c9d66c9b76c9986c9796c95a6c93b6c91c,
        0x6c8fd6c8df6c8c06c8a26c8836c8656c8476c8296c80b6c7ed6c7cf6c7b16c79,
        0x36c7766c7586c73a6c71d6c7006c6e26c6c56c6a86c68b6c66e6c6516c6356c6,
        0x186c5fb6c5df6c5c26c5a66c58a6c56d6c5516c5356c5196c4fd6c4e16c4c66c,
        0x4aa6c48e6c4736c4576c43c6c4216c4056c3ea6c3cf6c3b46c3996c37e6c3646,
        0xc3496c32e6c3146c2f96c2df6c2c46c2aa6c2906c2766c25c6c2426c2286c20e,
        0x6c1f46c1db6c1c16c1a76c18e6c1746c15b6c1426c1296c10f6c0f66c0dd6c0c,
        0x46c0ac6c0936c07a6c0616c0496c0306c0186c0006bfe76bfcf6bfb76bf9f6bf,
        0x876bf6f6bf576bf3f6bf276bf0f6bef86bee06bec96beb16be9a6be836be6b6b,
        0xe546be3d6be266be0f6bdf86bde16bdcb6bdb46bd9d6bd876bd706bd5a6bd436,
        0xbd2d6bd176bd006bcea6bcd46bcbe6bca86bc926bc7d6bc676bc516bc3c6bc26,
        0x6bc116bbfb6bbe66bbd06bbbb6bba66bb916bb7c6bb676bb526bb3d6bb286bb1,
        0x36baff6baea6bad56bac16baac6ba986ba846ba706ba5b6ba476ba336ba1f6ba,
        0x0b6b9f76b9e36b9d06b9bc6b9a86b9956b9816b96e6b95a6b9476b9336b9206b,
        0x90d6b8fa6b8e76b8d46b8c16b8ae6b89b6b8886b8766b8636b8506b83e6b82b6,
        0xb8196b8076b7f46b7e26b7d06b7be6b7ac6b79a6b7886b7766b7646b7526b740,
        0x6b72f6b71d6b70b6b6fa6b6e86b6d76b6c66b6b46b6a36b6926b6816b6706b65,
        0xf6b64e6b63d6b62c6b61b6b60b6b5fa6b5ea6b5d96b5c86b5b86b5a86b5976b5,
        0x876b5776b5676b5576b5476b5376b5276b5176b5076b4f76b4e76b4d86b4c86b,
        0x4b96b4a96b49a6b48a6b47b6b46c6b45d6b44d6b43e6b42f6b4206b4116b4026,
        0xb3f46b3e56b3d66b3c76b3b96b3aa6b39c6b38d6b37f6b3706b3626b3546b346,
        0x6b3386b3296b31b6b30d6b3006b2f26b2e46b2d66b2c86b2bb6b2ad6b2a06b29,
        0x26b2856b2776b26a6b25d6b2506b2426b2356b2286b21b6b20e6b2016b1f56b1,
        0xe86b1db6b1ce6b1c26b1b56b1a96b19c6b1906b1836b1776b16b6b15f6b1526b,
        0x1466b13a6b12e6b1226b1166b10b6b0ff6b0f36b0e76b0dc6b0d06b0c56b0b96,
        0xb0ae6b0a26b0976b08c6b0816b0766b06a6b05f6b0546b0496b03f6b0346b029,
        0x6b01e6b0146b0096affe6aff46afe96afdf6afd56afca6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af666af5c6af536af496af406af366af2d6af,
        0x236af1a6af116af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb66a,
        0xeae6aea56ae9d6ae946ae8b6ae836ae7b6ae726ae6a6ae626ae5a6ae516ae496,
        0xae416ae396ae316ae2a6ae226ae1a6ae126ae0b6ae036adfb6adf46aded6ade5,
        0x6adde6add76adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 203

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
        checkHeight grid (reachTick 139 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 203 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 203 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 203 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 203 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 203 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 203 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P203
