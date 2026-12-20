import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbae7cabc7c9397c73a7c4d77c2317bf4a7bc487b9307b60e7b2ed7afd,
        0x77accb7a9ce7a6e07a4087a14279e9179bf279964796eb794857922e78fe878d,
        0xb278b8d789757876c7856f7837f7819d77fc677dfa77c3a77a83778d77773477,
        0x5997740977280770ff76f8676e1576caa76b47769ea7689476744765fa764b57,
        0x63767623d7610975fda75eb075d8a75c6975b4d75a35759217581175705755fd,
        0x754f9753f8752fb752017510b7501874f2874e3b74d5174c6a74b8674aa4749c,
        0x6748ea74810747397466574593744c4743f67432b742627419c740d77401573f,
        0x5473e9673dd973d1f73c6673baf73afa73a4773995738e5738377378a736df73,
        0x6367358e734e8734437339f732fd7325d731bd7311f7308372fe872f4e72eb57,
        0x2e1e72d8872cf372c5f72bcd72b3b72aab72a1c7298e7290172875727ea72761,
        0x726d872650725c972544724bf7243b723b872336722b572235721b672137720b,
        0xa7203d71fc171f4671ecc71e5371dda71d6371cec71c7571c0071b8b71b1771a,
        0xa471a32719c07194f718de7186f718007179171724716b77164a715de7157371,
        0x5097149f71436713cd71365712fe7129771231711cb71166711017109d7103a7,
        0x0fd770f7570f1370eb170e5170df070d9170d3170cd370c7470c1770bb970b5d,
        0x70b0070aa470a49709ee709947093a708e0708877082e707d67077f70727706d,
        0x07067a70624705ce7057970524704d07047b70428703d5703827032f702dd702,
        0x8c7023a701e97019970148700f9700a97005a7000b6ffbd6ff6f6ff216fed46f,
        0xe876fe3a6fded6fda16fd566fd0a6fcbf6fc756fc2a6fbe06fb966fb4d6fb046,
        0xfabb6fa726fa2a6f9e26f99a6f9536f90c6f8c56f87f6f8396f7f36f7ad6f768,
        0x6f7236f6de6f69a6f6556f6116f5ce6f58a6f5476f5046f4c26f47f6f43d6f3f,
        0xb6f3ba6f3796f3376f2f76f2b66f2766f2366f1f66f1b66f1776f1386f0f96f0,
        0xba6f07c6f03e6f0006efc26ef856ef476ef0a6eecd6ee916ee546ee186eddc6e,
        0xda16ed656ed2a6ecef6ecb46ec796ec3f6ec056ebcb6eb916eb576eb1e6eae56,
        0xeaac6ea736ea3a6ea026e9ca6e9926e95a6e9226e8eb6e8b36e87c6e8456e80f,
        0x6e7d86e7a26e76c6e7366e7006e6cb6e6956e6606e62b6e5f66e5c16e58d6e55,
        0x96e5246e4f06e4bd6e4896e4556e4226e3ef6e3bc6e3896e3576e3246e2f26e2,
        0xc06e28e6e25c6e22a6e1f96e1c76e1966e1656e1346e1036e0d36e0a36e0726e,
        0x0426e0126dfe26dfb36df836df546df256def66dec76de986de696de3b6de0d6,
        0xddde6ddb06dd826dd556dd276dcfa6dccc6dc9f6dc726dc456dc186dbec6dbbf,
        0x6db936db676db3a6db0e6dae36dab76da8b6da606da356da096d9de6d9b36d98,
        0x96d95e6d9336d9096d8df6d8b56d88a6d8616d8376d80d6d7e46d7ba6d7916d7,
        0x686d73f6d7166d6ed6d6c46d69c6d6736d64b6d6236d5fa6d5d26d5ab6d5836d,
        0x55b6d5346d50c6d4e56d4be6d4976d4706d4496d4226d3fb6d3d56d3af6d3886,
        0xd3626d33c6d3166d2f06d2ca6d2a56d27f6d25a6d2356d20f6d1ea6d1c56d1a0,
        0x6d17b6d1576d1326d10e6d0e96d0c56d0a16d07d6d0596d0356d0116cfed6cfc,
        0xa6cfa66cf836cf606cf3d6cf1a6cef76ced46ceb16ce8e6ce6c6ce496ce276ce,
        0x046cde26cdc06cd9e6cd7c6cd5a6cd396cd176ccf56ccd46ccb36cc916cc706c,
        0xc4f6cc2e6cc0d6cbec6cbcc6cbab6cb8a6cb6a6cb4a6cb296cb096cae96cac96,
        0xcaa96ca896ca6a6ca4a6ca2a6ca0b6c9eb6c9cc6c9ad6c98e6c96f6c9506c931,
        0x6c9126c8f36c8d56c8b66c8986c8796c85b6c83d6c81f6c8016c7e36c7c56c7a,
        0x76c7896c76c6c74e6c7316c7136c6f66c6d96c6bb6c69e6c6816c6646c6486c6,
        0x2b6c60e6c5f26c5d56c5b96c59c6c5806c5646c5486c52c6c5106c4f46c4d86c,
        0x4bc6c4a06c4856c4696c44e6c4326c4176c3fc6c3e16c3c66c3ab6c3906c3756,
        0xc35a6c33f6c3256c30a6c2f06c2d56c2bb6c2a16c2876c26c6c2526c2386c21f,
        0x6c2056c1eb6c1d16c1b86c19e6c1856c16b6c1526c1396c11f6c1066c0ed6c0d,
        0x46c0bb6c0a36c08a6c0716c0586c0406c0276c00f6bff76bfde6bfc66bfae6bf,
        0x966bf7e6bf666bf4e6bf366bf1e6bf076beef6bed76bec06bea96be916be7a6b,
        0xe636be4c6be346be1d6be066bdf06bdd96bdc26bdab6bd956bd7e6bd686bd516,
        0xbd3b6bd246bd0e6bcf86bce26bccc6bcb66bca06bc8a6bc746bc5f6bc496bc33,
        0x6bc1e6bc086bbf36bbdd6bbc86bbb36bb9e6bb896bb746bb5f6bb4a6bb356bb2,
        0x06bb0b6baf76bae26bacd6bab96baa46ba906ba7c6ba686ba536ba3f6ba2b6ba,
        0x176ba036b9ef6b9dc6b9c86b9b46b9a06b98d6b9796b9666b9526b93f6b92c6b,
        0x9196b9056b8f26b8df6b8cc6b8b96b8a66b8946b8816b86e6b85b6b8496b8366,
        0xb8246b8116b7ff6b7ed6b7db6b7c86b7b66b7a46b7926b7806b76e6b75d6b74b,
        0x6b7396b7276b7166b7046b6f36b6e16b6d06b6bf6b6ad6b69c6b68b6b67a6b66,
        0x96b6586b6476b6366b6256b6156b6046b5f36b5e36b5d26b5c26b5b16b5a16b5,
        0x916b5806b5706b5606b5506b5406b5306b5206b5106b5006b4f16b4e16b4d16b,
        0x4c26b4b26b4a36b4936b4846b4756b4656b4566b4476b4386b4296b41a6b40b6,
        0xb3fc6b3ed6b3de6b3d06b3c16b3b26b3a46b3956b3876b3796b36a6b35c6b34e,
        0x6b3406b3326b3236b3156b3076b2fa6b2ec6b2de6b2d06b2c36b2b56b2a76b29,
        0xa6b28c6b27f6b2726b2646b2576b24a6b23d6b2306b2236b2166b2096b1fc6b1,
        0xef6b1e26b1d56b1c96b1bc6b1b06b1a36b1976b18a6b17e6b1726b1656b1596b,
        0x14d6b1416b1356b1296b11d6b1116b1056b0fa6b0ee6b0e26b0d76b0cb6b0c06,
        0xb0b46b0a96b09d6b0926b0876b07c6b0716b0656b05a6b04f6b0456b03a6b02f,
        0x6b0246b0196b00f6b0046affa6afef6afe56afda6afd06afc66afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6c6af626af586af4e6af456af3b6af326af,
        0x286af1f6af166af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae996ae906ae886ae7f6ae776ae6e6ae666ae5e6ae566ae4e6,
        0xae466ae3e6ae366ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf16ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xe6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad2a6ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace36acdd6acd86acd46accf6acca6acc56acc06acbc6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac756ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbd77cb347c9f87c8367c6037c37d7c0b57bdbf7bab27b7957b4737b1587ae4,
        0x87ab437a84e7a56c7a29d79fe279d3a79aa479821795b2793547910678ec878c,
        0x9b78a7c7886c78669784737828b780ae77edd77d1777b5c779aa778037766477,
        0x4cf77342771bd7704076ecb76d5e76bf776a977693d767ea7669d76556764147,
        0x62d8761a27607075f4475e1c75cf975bda75ac0759aa758987578a756807557a,
        0x75478753797527d751857509074f9f74eb074dc574cdd74bf774b1474a347495,
        0x77487c747a4746cf745fb7452b7445c74390742c6741ff741397407573fb473e,
        0xf573e3773d7c73cc273c0a73b5473aa0739ed7393d7388e737e0737347368a73,
        0x5e17353a73495733f17334e732ad7320d7316e730d17303572f9b72f0172e697,
        0x2dd372d3d72ca972c1672b8472af372a63729d572947728bb7282f727a57271c,
        0x726947260d72586725017247d723f972377722f572275721f572176720f87207,
        0xb71fff71f8471f0971e8f71e1671d9e71d2771cb071c3b71bc571b5171ade71a,
        0x6b719f87198771916718a671837717c87175a716ed7168071614715a97153e71,
        0x4d47146a714017139971331712ca71264711fe7119871133710cf7106b710087,
        0x0fa670f4370ee270e8170e2070dc070d6170d0270ca370c4570be870b8b70b2e,
        0x70ad270a7770a1c709c1709677090d708b47085b70802707aa70753706fc706a,
        0x57064f705f9705a37054e704fa704a570452703fe703ab7035870306702b4702,
        0x6370212701c17017070120700d170081700336ffe46ff966ff486fefa6fead6f,
        0xe606fe146fdc76fd7c6fd306fce56fc9a6fc4f6fc056fbbb6fb726fb286fadf6,
        0xfa976fa4e6fa066f9be6f9776f9306f8e96f8a26f85c6f8166f7d06f78b6f745,
        0x6f7006f6bc6f6776f6336f5f06f5ac6f5696f5266f4e36f4a16f45e6f41c6f3d,
        0xb6f3996f3586f3176f2d66f2966f2566f2166f1d66f1976f1576f1186f0da6f0,
        0x9b6f05d6f01f6efe16efa36ef666ef296eeec6eeaf6ee736ee366edfa6edbe6e,
        0xd836ed476ed0c6ecd16ec976ec5c6ec226ebe86ebae6eb746eb3a6eb016eac86,
        0xea8f6ea566ea1e6e9e66e9ae6e9766e93e6e9066e8cf6e8986e8616e82a6e7f4,
        0x6e7bd6e7876e7516e71b6e6e56e6b06e67b6e6456e6106e5dc6e5a76e5736e53,
        0xe6e50a6e4d66e4a36e46f6e43c6e4096e3d56e3a36e3706e33d6e30b6e2d96e2,
        0xa76e2756e2436e2116e1e06e1af6e17e6e14d6e11c6e0eb6e0bb6e08a6e05a6e,
        0x02a6dffa6dfcb6df9b6df6c6df3c6df0d6dede6deaf6de816de526de246ddf56,
        0xddc76dd996dd6c6dd3e6dd106dce36dcb66dc896dc5c6dc2f6dc026dbd56dba9,
        0x6db7d6db506db246daf96dacd6daa16da766da4a6da1f6d9f46d9c96d99e6d97,
        0x36d9496d91e6d8f46d8ca6d89f6d8766d84c6d8226d7f86d7cf6d7a56d77c6d7,
        0x536d72a6d7016d6d86d6b06d6876d65f6d6376d60e6d5e66d5be6d5976d56f6d,
        0x5476d5206d4f96d4d16d4aa6d4836d45c6d4356d40f6d3e86d3c26d39b6d3756,
        0xd34f6d3296d3036d2dd6d2b86d2926d26d6d2476d2226d1fd6d1d86d1b36d18e,
        0x6d1696d1446d1206d0fb6d0d76d0b36d08f6d06b6d0476d0236cfff6cfdc6cfb,
        0x86cf956cf716cf4e6cf2b6cf086cee56cec26cea06ce7d6ce5a6ce386ce166cd,
        0xf36cdd16cdaf6cd8d6cd6b6cd496cd286cd066cce56ccc36cca26cc816cc606c,
        0xc3f6cc1e6cbfd6cbdc6cbbb6cb9b6cb7a6cb5a6cb396cb196caf96cad96cab96,
        0xca996ca796ca5a6ca3a6ca1b6c9fb6c9dc6c9bc6c99d6c97e6c95f6c9406c921,
        0x6c9036c8e46c8c56c8a76c8886c86a6c84c6c82e6c8106c7f26c7d46c7b66c79,
        0x86c77a6c75d6c73f6c7226c7046c6e76c6ca6c6ad6c6906c6736c6566c6396c6,
        0x1d6c6006c5e36c5c76c5aa6c58e6c5726c5566c53a6c51e6c5026c4e66c4ca6c,
        0x4ae6c4936c4776c45c6c4406c4256c40a6c3ee6c3d36c3b86c39d6c3826c3686,
        0xc34d6c3326c3186c2fd6c2e36c2c86c2ae6c2946c27a6c25f6c2456c22c6c212,
        0x6c1f86c1de6c1c46c1ab6c1916c1786c15f6c1456c12c6c1136c0fa6c0e16c0c,
        0x86c0af6c0966c07d6c0656c04c6c0346c01b6c0036bfea6bfd26bfba6bfa26bf,
        0x8a6bf726bf5a6bf426bf2a6bf126befb6bee36becc6beb46be9d6be866be6e6b,
        0xe576be406be296be126bdfb6bde46bdcd6bdb76bda06bd896bd736bd5c6bd466,
        0xbd306bd196bd036bced6bcd76bcc16bcab6bc956bc7f6bc696bc546bc3e6bc28,
        0x6bc136bbfe6bbe86bbd36bbbe6bba86bb936bb7e6bb696bb546bb3f6bb2a6bb1,
        0x66bb016baec6bad86bac36baaf6ba9a6ba866ba726ba5d6ba496ba356ba216ba,
        0x0d6b9f96b9e56b9d26b9be6b9aa6b9976b9836b9706b95c6b9496b9356b9226b,
        0x90f6b8fc6b8e96b8d66b8c36b8b06b89d6b88a6b8776b8656b8526b8406b82d6,
        0xb81b6b8086b7f66b7e46b7d16b7bf6b7ad6b79b6b7896b7776b7656b7546b742,
        0x6b7306b71f6b70d6b6fc6b6ea6b6d96b6c76b6b66b6a56b6946b6826b6716b66,
        0x06b64f6b63f6b62e6b61d6b60c6b5fc6b5eb6b5da6b5ca6b5b96b5a96b5996b5,
        0x886b5786b5686b5586b5486b5386b5286b5186b5086b4f86b4e96b4d96b4c96b,
        0x4ba6b4aa6b49b6b48c6b47c6b46d6b45e6b44f6b43f6b4306b4216b4126b4036,
        0xb3f56b3e66b3d76b3c86b3ba6b3ab6b39d6b38e6b3806b3716b3636b3556b347,
        0x6b3396b32a6b31c6b30e6b3016b2f36b2e56b2d76b2c96b2bc6b2ae6b2a16b29,
        0x36b2866b2786b26b6b25e6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe96b1dc6b1cf6b1c26b1b66b1a96b19d6b1906b1846b1786b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b0ff6b0f46b0e86b0dc6b0d16b0c56b0ba6,
        0xb0ae6b0a36b0986b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01f6b0146b0096afff6aff46afea6afdf6afd56afcb6afc16afb66afac6afa,
        0x26af986af8e6af846af7a6af706af676af5d6af536af4a6af406af376af2d6af,
        0x246af1a6af116af086aeff6aef56aeec6aee36aeda6aed16aec86aec06aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae736ae6a6ae626ae5a6ae526ae4a6,
        0xae426ae3a6ae326ae2a6ae226ae1a6ae136ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76add06adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad776ad706ad6a6ad636ad5d6ad576ad516ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad166ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2e6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 211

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
        checkHeight grid (reachTick 139 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 211 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P211
