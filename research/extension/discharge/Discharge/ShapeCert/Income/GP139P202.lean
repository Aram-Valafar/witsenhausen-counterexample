import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7e67a7997a71b7a66c7a5927a4927a36a7a2257a0c279f4779db779c1,
        0x979a6d798b6796f7795347936d791a678fde78e1778c5278a92788d57871c785,
        0x68783b9782107806d77ecf77d3777ba577a1a77895777167759c77428772bb77,
        0x15276ff076e9376d3c76be976a9d7695576812766d47659b76466763367620a7,
        0x60e375fc075ea175d8675c6f75b5c75a4c759407583875733756327553475439,
        0x753417524d7515b7506d74f8174e9874db274cce74bee74b1074a347495b7488,
        0x4747af746de7460e7454074475743ac742e57421f7415c7409b73fdc73f1f73e,
        0x6473daa73cf273c3c73b8873ad573a2573975738c87381c73771736c87362173,
        0x57b734d67343373391732f173252731b4731187307d72fe372f4b72eb372e1d7,
        0x2d8872cf572c6272bd172b4072ab172a23729967290a7287f727f57276c726e4,
        0x7265e725d872553724cf7244b723c972348722c872248721c97214c720cf7205,
        0x371fd771f5d71ee371e6a71df271d7b71d0471c8f71c1a71ba571b3271abf71a,
        0x4d719db7196b718fb7188b7181c717ae71741716d471668715fd715927152871,
        0x4be71455713ed713857131e712b771251711ec7118771122710be7105b70ff87,
        0x0f9670f3570ed370e7370e1370db370d5470cf570c9770c3a70bdc70b8070b23,
        0x70ac870a6c70a12709b77095d70904708ab70852707fa707a37074b706f47069,
        0xe70648705f27059d70548704f4704a07044c703f9703a67035470302702b0702,
        0x5f7020e701be7016d7011e700ce7007f700306ffe26ff946ff466fef96feac6f,
        0xe5f6fe136fdc76fd7b6fd2f6fce46fc9a6fc4f6fc056fbbb6fb726fb296fae06,
        0xfa976fa4f6fa076f9bf6f9786f9316f8ea6f8a46f85e6f8186f7d26f78d6f748,
        0x6f7036f6be6f67a6f6366f5f26f5af6f56c6f5296f4e66f4a46f4626f4206f3d,
        0xe6f39d6f35c6f31b6f2da6f29a6f25a6f21a6f1da6f19b6f15c6f11d6f0de6f0,
        0xa06f0626f0246efe66efa86ef6b6ef2e6eef16eeb46ee786ee3c6ee006edc46e,
        0xd896ed4d6ed126ecd76ec9d6ec626ec286ebee6ebb46eb7a6eb416eb086eacf6,
        0xea966ea5d6ea256e9ec6e9b46e97c6e9456e90d6e8d66e89f6e8686e8316e7fb,
        0x6e7c46e78e6e7586e7226e6ed6e6b76e6826e64d6e6186e5e36e5af6e57a6e54,
        0x66e5126e4de6e4aa6e4776e4446e4106e3dd6e3aa6e3786e3456e3136e2e16e2,
        0xaf6e27d6e24b6e2196e1e86e1b76e1866e1556e1246e0f36e0c36e0936e0626e,
        0x0326e0036dfd36dfa36df746df456df166dee76deb86de896de5b6de2c6ddfe6,
        0xddd06dda26dd746dd476dd196dcec6dcbe6dc916dc646dc376dc0b6dbde6dbb2,
        0x6db856db596db2d6db016dad66daaa6da7e6da536da286d9fd6d9d26d9a76d97,
        0xc6d9526d9276d8fd6d8d36d8a86d87f6d8556d82b6d8016d7d86d7af6d7856d7,
        0x5c6d7336d70a6d6e26d6b96d6906d6686d6406d6186d5f06d5c86d5a06d5786d,
        0x5516d5296d5026d4da6d4b36d48c6d4656d43f6d4186d3f16d3cb6d3a56d37e6,
        0xd3586d3326d30c6d2e66d2c16d29b6d2766d2506d22b6d2066d1e16d1bc6d197,
        0x6d1726d14e6d1296d1056d0e06d0bc6d0986d0746d0506d02c6d0096cfe56cfc,
        0x16cf9e6cf7b6cf576cf346cf116ceee6cecb6cea96ce866ce646ce416ce1f6cd,
        0xfc6cdda6cdb86cd966cd746cd536cd316cd0f6ccee6cccc6ccab6cc8a6cc696c,
        0xc486cc276cc066cbe56cbc46cba46cb836cb636cb436cb226cb026cae26cac26,
        0xcaa26ca826ca636ca436ca246ca046c9e56c9c66c9a66c9876c9686c9496c92a,
        0x6c90c6c8ed6c8ce6c8b06c8916c8736c8556c8376c8196c7fb6c7dd6c7bf6c7a,
        0x16c7836c7666c7486c72b6c70d6c6f06c6d36c6b66c6996c67c6c65f6c6426c6,
        0x256c6096c5ec6c5d06c5b36c5976c57b6c55e6c5426c5266c50a6c4ee6c4d36c,
        0x4b76c49b6c4806c4646c4496c42e6c4126c3f76c3dc6c3c16c3a66c38b6c3706,
        0xc3556c33b6c3206c3066c2eb6c2d16c2b66c29c6c2826c2686c24e6c2346c21a,
        0x6c2006c1e76c1cd6c1b36c19a6c1806c1676c14e6c1346c11b6c1026c0e96c0d,
        0x06c0b76c09e6c0866c06d6c0546c03c6c0236c00b6bff36bfda6bfc26bfaa6bf,
        0x926bf7a6bf626bf4a6bf326bf1b6bf036beeb6bed46bebc6bea56be8e6be766b,
        0xe5f6be486be316be1a6be036bdec6bdd56bdbf6bda86bd916bd7b6bd646bd4e6,
        0xbd386bd216bd0b6bcf56bcdf6bcc96bcb36bc9d6bc876bc716bc5b6bc466bc30,
        0x6bc1b6bc056bbf06bbdb6bbc56bbb06bb9b6bb866bb716bb5c6bb476bb326bb1,
        0xd6bb096baf46badf6bacb6bab66baa26ba8d6ba796ba656ba516ba3d6ba296ba,
        0x156ba016b9ed6b9d96b9c56b9b26b99e6b98a6b9776b9636b9506b93d6b9296b,
        0x9166b9036b8f06b8dd6b8ca6b8b76b8a46b8916b87f6b86c6b8596b8476b8346,
        0xb8226b80f6b7fd6b7eb6b7d86b7c66b7b46b7a26b7906b77e6b76c6b75b6b749,
        0x6b7376b7256b7146b7026b6f16b6df6b6ce6b6bd6b6ac6b69a6b6896b6786b66,
        0x76b6566b6456b6346b6246b6136b6026b5f26b5e16b5d06b5c06b5b06b59f6b5,
        0x8f6b57f6b56e6b55e6b54e6b53e6b52e6b51e6b50f6b4ff6b4ef6b4df6b4d06b,
        0x4c06b4b16b4a16b4926b4826b4736b4646b4556b4466b4366b4276b4186b40a6,
        0xb3fb6b3ec6b3dd6b3ce6b3c06b3b16b3a36b3946b3866b3776b3696b35b6b34d,
        0x6b33e6b3306b3226b3146b3066b2f86b2eb6b2dd6b2cf6b2c16b2b46b2a66b29,
        0x96b28b6b27e6b2716b2636b2566b2496b23c6b22f6b2226b2156b2086b1fb6b1,
        0xee6b1e16b1d46b1c86b1bb6b1af6b1a26b1966b1896b17d6b1716b1646b1586b,
        0x14c6b1406b1346b1286b11c6b1106b1056b0f96b0ed6b0e16b0d66b0ca6b0bf6,
        0xb0b36b0a86b09d6b0916b0866b07b6b0706b0656b05a6b04f6b0446b0396b02e,
        0x6b0236b0196b00e6b0046aff96afee6afe46afda6afcf6afc56afbb6afb16afa,
        0x76af9c6af926af896af7f6af756af6b6af616af586af4e6af446af3b6af316af,
        0x286af1e6af156af0c6af036aef96aef06aee76aede6aed56aecc6aec46aebb6a,
        0xeb26aea96aea16ae986ae906ae876ae7f6ae766ae6e6ae666ae5e6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae266ae1e6ae166ae0e6ae076adff6adf86adf06ade9,
        0x6ade16adda6add36adcc6adc56adbd6adb66adaf6ada96ada26ad9b6ad946ad8,
        0xd6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad076ad026acfd6acf76a,
        0xcf26aced6ace86ace26acdd6acd86acd36acce6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f37a7c07a75a7a6c37a5fe7a5117a3fd7a2c67a1727a00379e7d79ce679b4,
        0x17998f797d4796127944d79286790bf78ef778d3278b6f789b1787f57863f784,
        0x8e782e27813c77f9b77e0077c6c77ade77955777d377657774e0773707720577,
        0x0a076f4076de676c9176b42769f8768b27677276636764ff763cd7629f761757,
        0x605075f2f75e1275cf975be475ad3759c5758bb757b5756b2755b2754b5753bc,
        0x752c6751d3750e374ff674f0c74e2474d3f74c5d74b7e74aa1749c7748ef7481,
        0x97474674675745a6744da744107434874281741bd740fb7403b73f7d73ec173e,
        0x0673d4e73c9773be273b2e73a7d739cd7391e73871737c67371c73674735cd73,
        0x52873484733e273341732a17320373166730ca7303072f9772eff72e6872dd37,
        0x2d3e72cab72c1972b8872af972a6a729dc72950728c47283a727b172728726a1,
        0x7261a72595725107248d7240a723887230872288722087218a7210d720907201,
        0x571f9a71f2071ea771e2e71db671d3f71cc971c5471bdf71b6b71af871a8671a,
        0x14719a371932718c371854717e5717787170b7169e71632715c77155d714f371,
        0x48971421713b971351712ea712847121e711b971154710f07108d7102a70fc77,
        0x0f6570f0470ea370e4370de370d8370d2470cc670c6870c0b70bae70b5170af6,
        0x70a9a70a3f709e47098a70931708d77087f70826707ce7077770720706c97067,
        0x37061d705c8705737051e704ca7047670423703d07037d7032b702d970288702,
        0x36701e67019570145700f6700a670058700096ffbb6ff6d6ff1f6fed26fe856f,
        0xe396fdec6fda16fd556fd0a6fcbf6fc746fc2a6fbe06fb976fb4d6fb046fabc6,
        0xfa736fa2b6f9e36f99c6f9556f90e6f8c76f8816f83b6f7f56f7af6f76a6f725,
        0x6f6e16f69c6f6586f6146f5d16f58d6f54a6f5086f4c56f4836f4416f3ff6f3b,
        0xe6f37c6f33b6f2fb6f2ba6f27a6f23a6f1fa6f1bb6f17b6f13c6f0fe6f0bf6f0,
        0x816f0436f0056efc76ef8a6ef4c6ef106eed36ee966ee5a6ee1e6ede26eda66e,
        0xd6b6ed306ecf56ecba6ec7f6ec456ec0b6ebd16eb976eb5e6eb246eaeb6eab26,
        0xea796ea416ea086e9d06e9986e9606e9296e8f26e8ba6e8836e84c6e8166e7df,
        0x6e7a96e7736e73d6e7076e6d26e69d6e6676e6326e5fe6e5c96e5946e5606e52,
        0xc6e4f86e4c46e4916e45d6e42a6e3f76e3c46e3916e35e6e32c6e2fa6e2c86e2,
        0x966e2646e2326e2016e1cf6e19e6e16d6e13c6e10c6e0db6e0ab6e07b6e04a6e,
        0x01b6dfeb6dfbb6df8c6df5c6df2d6defe6decf6dea06de726de436de156dde76,
        0xddb96dd8b6dd5d6dd306dd026dcd56dca86dc7b6dc4e6dc216dbf46dbc86db9c,
        0x6db6f6db436db176daeb6dac06da946da696da3d6da126d9e76d9bc6d9926d96,
        0x76d93c6d9126d8e86d8be6d8936d86a6d8406d8166d7ed6d7c36d79a6d7716d7,
        0x486d71f6d6f66d6cd6d6a56d67c6d6546d62c6d6046d5dc6d5b46d58c6d5646d,
        0x53d6d5156d4ee6d4c76d4a06d4796d4526d42b6d4056d3de6d3b86d3916d36b6,
        0xd3456d31f6d2f96d2d46d2ae6d2886d2636d23e6d2186d1f36d1ce6d1a96d185,
        0x6d1606d13b6d1176d0f36d0ce6d0aa6d0866d0626d03e6d01a6cff76cfd36cfb,
        0x06cf8c6cf696cf466cf236cf006cedd6ceba6ce976ce756ce526ce306ce0e6cd,
        0xeb6cdc96cda76cd856cd636cd426cd206ccff6ccdd6ccbc6cc9a6cc796cc586c,
        0xc376cc166cbf56cbd56cbb46cb946cb736cb536cb326cb126caf26cad26cab26,
        0xca926ca736ca536ca336ca146c9f46c9d56c9b66c9976c9786c9596c93a6c91b,
        0x6c8fc6c8de6c8bf6c8a16c8826c8646c8466c8286c80a6c7ec6c7ce6c7b06c79,
        0x26c7756c7576c7396c71c6c6ff6c6e16c6c46c6a76c68a6c66d6c6506c6346c6,
        0x176c5fa6c5de6c5c16c5a56c5896c56d6c5506c5346c5186c4fc6c4e16c4c56c,
        0x4a96c48e6c4726c4576c43b6c4206c4056c3e96c3ce6c3b36c3986c37e6c3636,
        0xc3486c32d6c3136c2f86c2de6c2c46c2a96c28f6c2756c25b6c2416c2276c20d,
        0x6c1f36c1da6c1c06c1a76c18d6c1746c15a6c1416c1286c10f6c0f66c0dd6c0c,
        0x46c0ab6c0926c0796c0616c0486c0306c0176bfff6bfe76bfce6bfb66bf9e6bf,
        0x866bf6e6bf566bf3e6bf276bf0f6bef76bee06bec86beb16be996be826be6b6b,
        0xe546be3d6be256be0f6bdf86bde16bdca6bdb36bd9d6bd866bd706bd596bd436,
        0xbd2c6bd166bd006bcea6bcd46bcbe6bca86bc926bc7c6bc666bc516bc3b6bc25,
        0x6bc106bbfb6bbe56bbd06bbbb6bba56bb906bb7b6bb666bb516bb3c6bb286bb1,
        0x36bafe6baea6bad56bac06baac6ba986ba836ba6f6ba5b6ba476ba336ba1f6ba,
        0x0b6b9f76b9e36b9cf6b9bb6b9a86b9946b9816b96d6b95a6b9466b9336b9206b,
        0x90d6b8f96b8e66b8d36b8c06b8ae6b89b6b8886b8756b8636b8506b83d6b82b6,
        0xb8196b8066b7f46b7e26b7cf6b7bd6b7ab6b7996b7876b7756b7636b7526b740,
        0x6b72e6b71d6b70b6b6fa6b6e86b6d76b6c56b6b46b6a36b6926b6816b6706b65,
        0xf6b64e6b63d6b62c6b61b6b60a6b5fa6b5e96b5d96b5c86b5b86b5a76b5976b5,
        0x876b5776b5666b5566b5466b5366b5266b5166b5076b4f76b4e76b4d86b4c86b,
        0x4b86b4a96b4996b48a6b47b6b46b6b45c6b44d6b43e6b42f6b4206b4116b4026,
        0xb3f36b3e46b3d66b3c76b3b86b3aa6b39b6b38d6b37f6b3706b3626b3546b345,
        0x6b3376b3296b31b6b30d6b2ff6b2f26b2e46b2d66b2c86b2bb6b2ad6b29f6b29,
        0x26b2856b2776b26a6b25d6b24f6b2426b2356b2286b21b6b20e6b2016b1f46b1,
        0xe86b1db6b1ce6b1c26b1b56b1a86b19c6b1906b1836b1776b16b6b15e6b1526b,
        0x1466b13a6b12e6b1226b1166b10a6b0ff6b0f36b0e76b0dc6b0d06b0c56b0b96,
        0xb0ae6b0a26b0976b08c6b0816b0756b06a6b05f6b0546b0496b03e6b0346b029,
        0x6b01e6b0136b0096affe6aff46afe96afdf6afd56afca6afc06afb66afac6afa,
        0x26af976af8d6af846af7a6af706af666af5c6af536af496af406af366af2d6af,
        0x236af1a6af106af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb66a,
        0xeae6aea56ae9c6ae946ae8b6ae836ae7b6ae726ae6a6ae626ae596ae516ae496,
        0xae416ae396ae316ae296ae226ae1a6ae126ae0b6ae036adfb6adf46adec6ade5,
        0x6adde6add76adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb56,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 202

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
        checkHeight grid (reachTick 139 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 202 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 202 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 202 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 202 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 202 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 202 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P202
