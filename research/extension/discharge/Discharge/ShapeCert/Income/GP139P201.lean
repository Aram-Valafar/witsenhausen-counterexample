import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3e97a3a57a3357a29b7a1d97a0f579fec79ec879d8879c3179ac57994,
        0xa797c17962c7948e792ea7914278f9778deb78c3d78a91788e8787407859a783,
        0xf97825d780c477f3177da177c1777a93779147779a77626774b67734c771e777,
        0x08876f2e76dd876c8876b3c769f6768b4767777663e7650b763db762b0761887,
        0x606575f4675e2b75d1475c0075af0759e4758db757d6756d4755d5754da753e1,
        0x752ec751fa7510a7501e74f3474e4d74d6974c8774ba874acc749f27491a7484,
        0x574772746a2745d3745077443d74375742af741eb741297406973fab73eef73e,
        0x3473d7c73cc573c1073b5c73aab739fb7394c7389f737f47374a736a2735fb73,
        0x556734b2734107336f732cf7323073193730f87305d72fc472f2c72e9572dff7,
        0x2d6b72cd872c4672bb572b2572a9672a087297c728f072866727dc72753726cc,
        0x72645725c07253b724b772435723b372332722b272232721b472137720ba7203,
        0xe71fc371f4971ed071e5771ddf71d6871cf271c7c71c0771b9371b2071aad71a,
        0x3b719ca7195a718ea7187b7180c7179e71731716c571659715ed715837151971,
        0x4af71446713de7137771310712a971243711de7117971115710b17104e70feb7,
        0x0f8970f2870ec770e6670e0670da770d4870ce970c8b70c2e70bd170b7470b18,
        0x70abd70a6170a07709ac70953708f9708a070848707f07079870741706ea7069,
        0x47063e705e9705947053f704eb7049770443703f07039d7034b702f9702a7702,
        0x5670205701b57016570115700c670077700286ffda6ff8c6ff3e6fef16fea46f,
        0xe576fe0b6fdbf6fd736fd286fcdd6fc926fc486fbfe6fbb46fb6b6fb226fad96,
        0xfa906fa486fa006f9b96f9716f92a6f8e46f89d6f8576f8116f7cc6f7866f741,
        0x6f6fd6f6b86f6746f6306f5ec6f5a96f5666f5236f4e06f49e6f45c6f41a6f3d,
        0x96f3976f3566f3156f2d56f2946f2546f2156f1d56f1966f1576f1186f0d96f0,
        0x9b6f05c6f01e6efe16efa36ef666ef296eeec6eeb06ee736ee376edfb6edbf6e,
        0xd846ed496ed0d6ecd36ec986ec5e6ec236ebe96ebaf6eb766eb3c6eb036eaca6,
        0xea916ea596ea206e9e86e9b06e9786e9406e9096e8d26e89b6e8646e82d6e7f7,
        0x6e7c06e78a6e7546e71e6e6e96e6b36e67e6e6496e6146e5df6e5ab6e5776e54,
        0x26e50e6e4da6e4a76e4736e4406e40d6e3da6e3a76e3746e3426e30f6e2dd6e2,
        0xab6e2796e2486e2166e1e56e1b46e1826e1526e1216e0f06e0c06e08f6e05f6e,
        0x02f6e0006dfd06dfa06df716df426df136dee46deb56de866de586de296ddfb6,
        0xddcd6dd9f6dd716dd446dd166dce96dcbc6dc8e6dc626dc356dc086dbdb6dbaf,
        0x6db836db576db2b6daff6dad36daa76da7c6da516da256d9fa6d9cf6d9a46d97,
        0xa6d94f6d9256d8fa6d8d06d8a66d87c6d8526d8296d7ff6d7d66d7ac6d7836d7,
        0x5a6d7316d7086d6df6d6b76d68e6d6666d63e6d6156d5ed6d5c56d59e6d5766d,
        0x54e6d5276d5006d4d86d4b16d48a6d4636d43d6d4166d3ef6d3c96d3a36d37c6,
        0xd3566d3306d30a6d2e56d2bf6d2996d2746d24e6d2296d2046d1df6d1ba6d195,
        0x6d1706d14c6d1276d1036d0df6d0ba6d0966d0726d04e6d02b6d0076cfe36cfc,
        0x06cf9c6cf796cf566cf336cf106ceed6ceca6cea76ce846ce626ce3f6ce1d6cd,
        0xfb6cdd96cdb76cd956cd736cd516cd2f6cd0e6ccec6cccb6ccaa6cc886cc676c,
        0xc466cc256cc046cbe46cbc36cba26cb826cb616cb416cb216cb016cae16cac16,
        0xcaa16ca816ca616ca426ca226ca036c9e36c9c46c9a56c9866c9676c9486c929,
        0x6c90a6c8ec6c8cd6c8af6c8906c8726c8546c8356c8176c7f96c7db6c7be6c7a,
        0x06c7826c7656c7476c72a6c70c6c6ef6c6d26c6b56c6986c67b6c65e6c6416c6,
        0x246c6086c5eb6c5cf6c5b26c5966c57a6c55d6c5416c5256c5096c4ed6c4d26c,
        0x4b66c49a6c47f6c4636c4486c42d6c4116c3f66c3db6c3c06c3a56c38a6c36f6,
        0xc3546c33a6c31f6c3056c2ea6c2d06c2b66c29b6c2816c2676c24d6c2336c219,
        0x6c1ff6c1e66c1cc6c1b26c1996c1806c1666c14d6c1346c11a6c1016c0e86c0c,
        0xf6c0b66c09e6c0856c06c6c0546c03b6c0236c00a6bff26bfda6bfc16bfa96bf,
        0x916bf796bf616bf496bf326bf1a6bf026beeb6bed36bebc6bea46be8d6be766b,
        0xe5e6be476be306be196be026bdeb6bdd56bdbe6bda76bd916bd7a6bd646bd4d6,
        0xbd376bd216bd0a6bcf46bcde6bcc86bcb26bc9c6bc866bc716bc5b6bc456bc30,
        0x6bc1a6bc056bbef6bbda6bbc56bbaf6bb9a6bb856bb706bb5b6bb466bb316bb1,
        0xd6bb086baf36badf6baca6bab66baa16ba8d6ba796ba646ba506ba3c6ba286ba,
        0x146ba006b9ec6b9d86b9c56b9b16b99d6b98a6b9766b9636b9506b93c6b9296b,
        0x9166b9036b8ef6b8dc6b8c96b8b76b8a46b8916b87e6b86b6b8596b8466b8346,
        0xb8216b80f6b7fd6b7ea6b7d86b7c66b7b46b7a26b7906b77e6b76c6b75a6b748,
        0x6b7376b7256b7136b7026b6f06b6df6b6ce6b6bc6b6ab6b69a6b6896b6786b66,
        0x76b6566b6456b6346b6236b6126b6026b5f16b5e16b5d06b5c06b5af6b59f6b5,
        0x8f6b57e6b56e6b55e6b54e6b53e6b52e6b51e6b50e6b4fe6b4ef6b4df6b4cf6b,
        0x4c06b4b06b4a16b4916b4826b4736b4646b4546b4456b4366b4276b4186b4096,
        0xb3fa6b3ec6b3dd6b3ce6b3c06b3b16b3a26b3946b3856b3776b3696b35b6b34c,
        0x6b33e6b3306b3226b3146b3066b2f86b2ea6b2dd6b2cf6b2c16b2b46b2a66b29,
        0x96b28b6b27e6b2706b2636b2566b2496b23b6b22e6b2216b2146b2076b1fb6b1,
        0xee6b1e16b1d46b1c86b1bb6b1ae6b1a26b1966b1896b17d6b1716b1646b1586b,
        0x14c6b1406b1346b1286b11c6b1106b1046b0f96b0ed6b0e16b0d66b0ca6b0bf6,
        0xb0b36b0a86b09c6b0916b0866b07b6b0706b0656b05a6b04f6b0446b0396b02e,
        0x6b0236b0196b00e6b0036aff96afee6afe46afda6afcf6afc56afbb6afb16afa,
        0x66af9c6af926af886af7e6af756af6b6af616af576af4e6af446af3b6af316af,
        0x286af1e6af156af0c6af036aef96aef06aee76aede6aed56aecc6aec36aebb6a,
        0xeb26aea96aea16ae986ae906ae876ae7f6ae766ae6e6ae666ae5d6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae256ae1e6ae166ae0e6ae076adff6adf86adf06ade9,
        0x6ade16adda6add36adcc6adc46adbd6adb66adaf6ada86ada26ad9b6ad946ad8,
        0xd6ad876ad806ad796ad736ad6d6ad666ad606ad5a6ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad076ad026acfd6acf76a,
        0xcf26aced6ace86ace26acdd6acd86acd36acce6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca06ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f57a3c77a36d7a2e87a23a7a1667a07079f5979e2779cdb79b7979a057988,
        0x3796f47955a793b9792137906a78ebe78d1178b64789b9788117866a784c7783,
        0x297818e77ff877e6777cda77b53779d177855776de7756c773ff772987713676,
        0xfd976e8176d2e76be076a987695476814766d9765a376471763447621b760f57,
        0x5fd475eb775d9e75c8975b7775a697595e758577575475654755577545d75366,
        0x75272751817509374fa874ec074ddb74cf874c1774b3a74a5e74986748af747d,
        0xb747097463a7456c744a1743d8743117424c74189740c97400a73f4c73e9173d,
        0xd873d2073c6a73bb673b0373a52739a3738f5738497379f736f67364e735a873,
        0x50473460733bf7331e7327f731e273145730aa7301072f7772ee072e4a72db57,
        0x2d2172c8e72bfd72b6c72add72a4f729c272936728ab72820727977270f72688,
        0x726027257d724f972476723f372372722f172272721f372175720f87207c7200,
        0x071f8671f0c71e9371e1b71da371d2d71cb771c4271bcd71b5971ae671a7471a,
        0x037199271922718b271843717d571768716fb7168e71623715b87154e714e471,
        0x47b71412713aa71343712dc7127671210711ab71147710e37107f7101d70fba7,
        0x0f5870ef770e9670e3670dd670d7770d1870cba70c5c70bff70ba270b4670aea,
        0x70a8f70a34709d97097f70926708cd708747081c707c47076d70716706bf7066,
        0x970613705be7056970515704c17046d7041a703c77037470322702d07027f702,
        0x2e701dd7018d7013d700ed7009e7004f700016ffb26ff656ff176feca6fe7d6f,
        0xe316fde56fd996fd4d6fd026fcb76fc6d6fc236fbd96fb8f6fb466fafd6fab46,
        0xfa6c6fa246f9dc6f9956f94e6f9076f8c06f87a6f8346f7ee6f7a96f7646f71f,
        0x6f6da6f6966f6526f60e6f5cb6f5876f5446f5026f4bf6f47d6f43b6f3f96f3b,
        0x86f3776f3366f2f56f2b56f2746f2346f1f56f1b56f1766f1376f0f86f0ba6f0,
        0x7b6f03d6f0006efc26ef856ef476ef0a6eece6ee916ee556ee196eddd6eda26e,
        0xd666ed2b6ecf06ecb56ec7b6ec406ec066ebcc6eb936eb596eb206eae76eaae6,
        0xea756ea3c6ea046e9cc6e9946e95c6e9256e8ed6e8b66e87f6e8486e8126e7db,
        0x6e7a56e76f6e7396e7046e6ce6e6996e6646e62f6e5fa6e5c56e5916e55c6e52,
        0x86e4f46e4c16e48d6e45a6e4266e3f36e3c06e38e6e35b6e3296e2f66e2c46e2,
        0x926e2606e22f6e1fd6e1cc6e19b6e16a6e1396e1086e0d86e0a86e0776e0476e,
        0x0176dfe86dfb86df896df596df2a6defb6decc6de9e6de6f6de416de126dde46,
        0xddb66dd886dd5a6dd2d6dcff6dcd26dca56dc786dc4b6dc1e6dbf26dbc56db99,
        0x6db6d6db416db156dae96dabd6da926da666da3b6da106d9e56d9ba6d98f6d96,
        0x46d93a6d9106d8e56d8bb6d8916d8676d83d6d8146d7ea6d7c16d7986d76e6d7,
        0x456d71c6d6f46d6cb6d6a26d67a6d6526d6296d6016d5d96d5b26d58a6d5626d,
        0x53b6d5136d4ec6d4c56d49e6d4776d4506d4296d4036d3dc6d3b66d38f6d3696,
        0xd3436d31d6d2f76d2d26d2ac6d2876d2616d23c6d2176d1f26d1cd6d1a86d183,
        0x6d15e6d13a6d1156d0f16d0cc6d0a86d0846d0606d03c6d0196cff56cfd16cfa,
        0xe6cf8b6cf676cf446cf216cefe6cedb6ceb86ce966ce736ce516ce2e6ce0c6cd,
        0xea6cdc86cda66cd846cd626cd406cd1f6ccfd6ccdc6ccba6cc996cc786cc576c,
        0xc366cc156cbf46cbd36cbb36cb926cb726cb516cb316cb116caf16cad16cab16,
        0xca916ca716ca526ca326ca136c9f36c9d46c9b56c9956c9766c9576c9396c91a,
        0x6c8fb6c8dc6c8be6c89f6c8816c8636c8456c8266c8086c7ea6c7cc6c7af6c79,
        0x16c7736c7566c7386c71b6c6fe6c6e06c6c36c6a66c6896c66c6c64f6c6336c6,
        0x166c5f96c5dd6c5c06c5a46c5886c56b6c54f6c5336c5176c4fb6c4e06c4c46c,
        0x4a86c48d6c4716c4566c43a6c41f6c4046c3e86c3cd6c3b26c3976c37d6c3626,
        0xc3476c32d6c3126c2f76c2dd6c2c36c2a86c28e6c2746c25a6c2406c2266c20c,
        0x6c1f36c1d96c1bf6c1a66c18c6c1736c1596c1406c1276c10e6c0f56c0dc6c0c,
        0x36c0aa6c0916c0796c0606c0476c02f6c0166bffe6bfe66bfce6bfb56bf9d6bf,
        0x856bf6d6bf556bf3e6bf266bf0e6bef66bedf6bec76beb06be996be816be6a6b,
        0xe536be3c6be256be0e6bdf76bde06bdc96bdb36bd9c6bd856bd6f6bd586bd426,
        0xbd2c6bd156bcff6bce96bcd36bcbd6bca76bc916bc7b6bc666bc506bc3a6bc25,
        0x6bc0f6bbfa6bbe56bbcf6bbba6bba56bb906bb7b6bb666bb516bb3c6bb276bb1,
        0x26bafe6bae96bad46bac06baab6ba976ba836ba6f6ba5a6ba466ba326ba1e6ba,
        0x0a6b9f66b9e26b9cf6b9bb6b9a76b9946b9806b96d6b9596b9466b9336b91f6b,
        0x90c6b8f96b8e66b8d36b8c06b8ad6b89a6b8876b8756b8626b8506b83d6b82b6,
        0xb8186b8066b7f36b7e16b7cf6b7bd6b7ab6b7996b7876b7756b7636b7516b740,
        0x6b72e6b71c6b70b6b6f96b6e86b6d66b6c56b6b46b6a36b6916b6806b66f6b65,
        0xe6b64d6b63c6b62c6b61b6b60a6b5f96b5e96b5d86b5c86b5b76b5a76b5976b5,
        0x866b5766b5666b5566b5466b5366b5266b5166b5066b4f76b4e76b4d76b4c86b,
        0x4b86b4a96b4996b48a6b47a6b46b6b45c6b44d6b43e6b42f6b4206b4116b4026,
        0xb3f36b3e46b3d66b3c76b3b86b3aa6b39b6b38d6b37e6b3706b3626b3536b345,
        0x6b3376b3296b31b6b30d6b2ff6b2f16b2e36b2d66b2c86b2ba6b2ad6b29f6b29,
        0x26b2846b2776b26a6b25c6b24f6b2426b2356b2286b21b6b20e6b2016b1f46b1,
        0xe76b1db6b1ce6b1c16b1b56b1a86b19c6b18f6b1836b1776b16a6b15e6b1526b,
        0x1466b13a6b12e6b1226b1166b10a6b0fe6b0f36b0e76b0db6b0d06b0c46b0b96,
        0xb0ad6b0a26b0976b08c6b0806b0756b06a6b05f6b0546b0496b03e6b0336b029,
        0x6b01e6b0136b0096affe6aff46afe96afdf6afd46afca6afc06afb66afab6afa,
        0x16af976af8d6af836af7a6af706af666af5c6af536af496af3f6af366af2c6af,
        0x236af1a6af106af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb66a,
        0xeae6aea56ae9c6ae946ae8b6ae836ae7a6ae726ae6a6ae626ae596ae516ae496,
        0xae416ae396ae316ae296ae226ae1a6ae126ae0a6ae036adfb6adf46adec6ade5,
        0x6adde6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 201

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
        checkHeight grid (reachTick 139 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 201 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 201 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 201 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 201 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 201 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 201 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P201
