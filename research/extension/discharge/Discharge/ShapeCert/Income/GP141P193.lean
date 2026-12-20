import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783f9783e4783c1783907835278307782af7824b781db78160780d97804,
        0x977faf77f0c77e6077dac77cf177c3077b6877a9a779c7778f07781477735776,
        0x527756c774847739a772ae771c0770d276fe276ef276e0276d1076c2076b2f76,
        0xa3f7694f76860767717668476597764ac763c1762d8761f07610a7602575f407,
        0x5e5e75d7d75c9e75bc175ae475a0a759317585a75784756b0755de7550d7543e,
        0x75371752a5751db751127504b74f8674ec274e0074d4074c8174bc374b0874a4,
        0xd74994748dd7482774773746c07460e7455e744af7440274356742ab74202741,
        0x5a740b47400e73f6a73ec873e2673d8673ce773c4973bac73b1173a76739dd73,
        0x945738ae7381873784736f07365d735cc7353b734ac7341d7339073304732787,
        0x31ee73164730db7305472fcd72f4772ec272e3e72dbb72d3972cb772c3772bb7,
        0x72b3872aba72a3d729c172945728ca72850727d67275e726e67266f725f97258,
        0x37250e7249a72426723b372341722d07225f721ef7218072111720a37203571f,
        0xc871f5c71ef071e8571e1b71db171d4871cdf71c7771c0f71ba871b4271adc71,
        0xa7771a12719ae7194a718e77188571823717c171760717007169f71640715e17,
        0x158271524714c77146a7140d713b171355712fa7129f71245711eb7119171138,
        0x710df710877102f70fd870f8170f2b70ed570e7f70e2a70dd570d8070d2c70cd,
        0x870c8570c3270be070b8d70b3c70aea70a9970a49709f8709a87095970909708,
        0xba7086c7081e707d07078270735706e87069c7064f70604705b87056d7052270,
        0x4d77048d70443703f9703b0703677031e702d67028e70246701fe701b7701707,
        0x012a700e37009d70057700126ffcd6ff886ff436fefe6feba6fe766fe336fdef,
        0x6fdac6fd696fd276fce56fca36fc616fc1f6fbde6fb9d6fb5c6fb1c6fadb6fa9,
        0xb6fa5b6fa1c6f9dc6f99d6f95e6f9206f8e16f8a36f8656f8286f7ea6f7ad6f7,
        0x706f7336f6f66f6ba6f67e6f6426f6066f5cb6f58f6f5546f51a6f4df6f4a46f,
        0x46a6f4306f3f66f3bd6f3836f34a6f3116f2d86f2a06f2676f22f6f1f76f1bf6,
        0xf1876f1506f1196f0e26f0ab6f0746f03d6f0076efd16ef9b6ef656ef306eefa,
        0x6eec56ee906ee5b6ee266edf26edbd6ed896ed556ed216ecee6ecba6ec876ec5,
        0x46ec216ebee6ebbb6eb896eb566eb246eaf26eac06ea8e6ea5d6ea2b6e9fa6e9,
        0xc96e9986e9676e9376e9066e8d66e8a66e8766e8466e8166e7e76e7b86e7886e,
        0x7596e72a6e6fb6e6cd6e69e6e6706e6426e6146e5e66e5b86e58a6e55d6e52f6,
        0xe5026e4d56e4a86e47b6e44f6e4226e3f66e3c96e39d6e3716e3456e3196e2ee,
        0x6e2c26e2976e26c6e2416e2166e1eb6e1c06e1966e16b6e1416e1176e0ed6e0c,
        0x36e0996e06f6e0456e01c6dff36dfc96dfa06df776df4e6df266defd6ded56de,
        0xac6de846de5c6de346de0c6dde46ddbc6dd956dd6d6dd466dd1f6dcf86dcd16d,
        0xcaa6dc836dc5c6dc366dc0f6dbe96dbc36db9d6db776db516db2b6db056dae06,
        0xdaba6da956da6f6da4a6da256da006d9db6d9b76d9926d96e6d9496d9256d901,
        0x6d8dc6d8b86d8956d8716d84d6d8296d8066d7e26d7bf6d79c6d7796d7566d73,
        0x36d7106d6ed6d6cb6d6a86d6866d6636d6416d61f6d5fd6d5db6d5b96d5976d5,
        0x756d5546d5326d5116d4f06d4ce6d4ad6d48c6d46b6d44a6d42a6d4096d3e86d,
        0x3c86d3a76d3876d3676d3476d3276d3076d2e76d2c76d2a76d2886d2686d2496,
        0xd2296d20a6d1eb6d1cc6d1ad6d18e6d16f6d1506d1316d1136d0f46d0d66d0b8,
        0x6d0996d07b6d05d6d03f6d0216d0036cfe56cfc86cfaa6cf8d6cf6f6cf526cf3,
        0x46cf176cefa6cedd6cec06cea36ce866ce6a6ce4d6ce306ce146cdf86cddb6cd,
        0xbf6cda36cd876cd6b6cd4f6cd336cd176ccfb6cce06ccc46cca86cc8d6cc726c,
        0xc566cc3b6cc206cc056cbea6cbcf6cbb46cb996cb7f6cb646cb4a6cb2f6cb156,
        0xcafa6cae06cac66caac6ca926ca786ca5e6ca446ca2a6ca116c9f76c9de6c9c4,
        0x6c9ab6c9916c9786c95f6c9466c92d6c9146c8fb6c8e26c8c96c8b06c8986c87,
        0xf6c8676c84e6c8366c81e6c8056c7ed6c7d56c7bd6c7a56c78d6c7756c75e6c7,
        0x466c72e6c7176c6ff6c6e86c6d16c6b96c6a26c68b6c6746c65d6c6466c62f6c,
        0x6186c6016c5ea6c5d46c5bd6c5a76c5906c57a6c5646c54d6c5376c5216c50b6,
        0xc4f56c4df6c4c96c4b36c49d6c4886c4726c45d6c4476c4326c41c6c4076c3f2,
        0x6c3dc6c3c76c3b26c39d6c3886c3736c35f6c34a6c3356c3206c30c6c2f76c2e,
        0x36c2ce6c2ba6c2a66c2926c27d6c2696c2556c2416c22d6c21a6c2066c1f26c1,
        0xde6c1cb6c1b76c1a46c1906c17d6c1696c1566c1436c1306c11d6c10a6c0f76c,
        0x0e46c0d16c0be6c0ab6c0996c0866c0736c0616c04e6c03c6c02a6c0176c0056,
        0xbff36bfe16bfcf6bfbd6bfab6bf996bf876bf756bf646bf526bf406bf2f6bf1d,
        0x6bf0c6befb6bee96bed86bec76beb66bea56be936be826be726be616be506be3,
        0xf6be2e6be1e6be0d6bdfd6bdec6bddc6bdcb6bdbb6bdab6bd9b6bd8a6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2b6bd1b6bd0b6bcfb6bcec6bcdc6bccd6bcbd6bcae6b,
        0xc9f6bc8f6bc806bc716bc626bc536bc446bc356bc266bc176bc086bbf96bbeb6,
        0xbbdc6bbcd6bbbf6bbb06bba26bb946bb856bb776bb696bb5b6bb4d6bb3f6bb31,
        0x6bb236bb156bb076baf96baeb6bade6bad06bac36bab56baa86ba9a6ba8d6ba7,
        0xf6ba726ba656ba586ba4b6ba3e6ba316ba246ba176ba0a6b9fd6b9f16b9e46b9,
        0xd76b9cb6b9be6b9b26b9a56b9996b98d6b9806b9746b9686b95c6b9506b9446b,
        0x9386b92c6b9206b9146b9096b8fd6b8f16b8e66b8da6b8cf6b8c36b8b86b8ad6,
        0xb8a16b8966b88b6b8806b8756b86a6b85f6b8546b8496b83e6b8346b8296b81e,
        0x6b8146b8096b7ff6b7f46b7ea6b7df6b7d56b7cb6b7c16b7b76b7ad6b7a36b79,
        0x96b78f6b7856b77b6b7716b7686b75e6b7546b74b6b7416b7386b72e6b7256b7,
        0x1c6b7136b7096b7006b6f76b6ee6b6e56b6dc6b6d36b6cb6b6c26b6b96b6b06b,
        0x6a86b69f6b6976b68e6b6866b67d6b6756b66d6b6656b65d6b6556b64c6b6446,
        0xb63d6b6356b62d6b6256b61d6b6166b60e6b6076b5ff6b5f86b5f06b5e96b5e1,
        0x6b5da6b5d36b5cc6b5c56b5be6b5b76b5b06b5a96b5a26b59b6b5956b58e6b58,
        0x76b5816b57a6b5746b56e6b5676b5616b55b6b5546b54e6b5486b5426b53c6b5,
        0x366b5306b52b6b5256b51f6b51a6b5146b50e6b5096b5046b4fe6b4f96b4f46b,
        0x4ee6b4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c76b4c26b4bd6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a26b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4766b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fc783ee783d2783a8783717832c782db7827d782137819d7811c7809177ff,
        0xc77f5d77eb677e0677d4e77c9077bcb77b0077a307795b77881777a4776c2775,
        0xde774f87740e7732377236771487705976f6976e7976d8876c9776ba776ab676,
        0x9c6768d7767e8766fa7660d76521764367634c762637617c7609675fb275ecf7,
        0x5ded75d0d75c2f75b5275a777599d758c5757ee7571a7564775575754a5753d7,
        0x7530a7523f75176750ae74fe874f2474e6174da074ce074c2274b6574aaa749f,
        0x07493874882747cc7471974667745b67450674458743ac7430074256741ae741,
        0x077406173fbc73f1973e7673dd573d3673c9773bfa73b5e73ac373a297399173,
        0x8f973863737ce73739736a67361473583734f373464733d67334a732be732337,
        0x31a973120730977301072f8a72f0572e8072dfd72d7a72cf872c7772bf772b78,
        0x72af972a7b729ff72982729077288d728137279a72722726aa72634725be7254,
        0x8724d472460723ed7237a723087229772227721b772148720da7206c71ffe71f,
        0x9271f2671ebb71e5071de671d7c71d1371cab71c4371bdc71b7571b0f71aa971,
        0xa44719e07197c71919718b671854717f27179071730716cf7167071610715b27,
        0x1553714f5714987143b713df7138371327712cc7127271217711be711647110c,
        0x710b37105b7100470fad70f5670f0070eaa70e5470dff70daa70d5670d0270ca,
        0xf70c5c70c0970bb670b6570b1370ac270a7170a20709d07098070931708e2708,
        0x9370845707f7707a97075c7070f706c27067570629705de7059270547704fd70,
        0x4b2704687041e703d57038c70343702fa702b27026a70222701db701947014d7,
        0x0106700c07007a700346ffef6ffaa6ff656ff216fedc6fe986fe556fe116fdce,
        0x6fd8b6fd486fd066fcc46fc826fc406fbff6fbbd6fb7c6fb3c6fafb6fabb6fa7,
        0xb6fa3c6f9fc6f9bd6f97e6f93f6f9016f8c26f8846f8466f8096f7cb6f78e6f7,
        0x516f7156f6d86f69c6f6606f6246f5e86f5ad6f5726f5376f4fc6f4c26f4876f,
        0x44d6f4136f3d96f3a06f3676f32e6f2f56f2bc6f2836f24b6f2136f1db6f1a36,
        0xf16c6f1346f0fd6f0c66f08f6f0596f0226efec6efb66ef806ef4a6ef156eee0,
        0x6eeaa6ee756ee416ee0c6edd76eda36ed6f6ed3b6ed076ecd46eca06ec6d6ec3,
        0xa6ec076ebd46eba26eb6f6eb3d6eb0b6ead96eaa76ea766ea446ea136e9e26e9,
        0xb16e9806e94f6e91f6e8ee6e8be6e88e6e85e6e82e6e7ff6e7cf6e7a06e7716e,
        0x7426e7136e6e46e6b66e6876e6596e62b6e5fd6e5cf6e5a16e5736e5466e5196,
        0xe4ec6e4bf6e4926e4656e4386e40c6e3df6e3b36e3876e35b6e32f6e3046e2d8,
        0x6e2ad6e2816e2566e22b6e2006e1d66e1ab6e1806e1566e12c6e1026e0d86e0a,
        0xe6e0846e05a6e0316e0076dfde6dfb56df8c6df636df3a6df116dee96dec06de,
        0x986de706de486de206ddf86ddd06dda96dd816dd5a6dd326dd0b6dce46dcbd6d,
        0xc966dc706dc496dc226dbfc6dbd66dbb06db8a6db646db3e6db186daf26dacd6,
        0xdaa76da826da5d6da386da136d9ee6d9c96d9a46d9806d95b6d9376d9136d8ee,
        0x6d8ca6d8a66d8836d85f6d83b6d8186d7f46d7d16d7ad6d78a6d7676d7446d72,
        0x16d6ff6d6dc6d6b96d6976d6746d6526d6306d60e6d5ec6d5ca6d5a86d5866d5,
        0x656d5436d5226d5006d4df6d4be6d49d6d47c6d45b6d43a6d4196d3f96d3d86d,
        0x3b86d3976d3776d3576d3376d3176d2f76d2d76d2b76d2976d2786d2586d2396,
        0xd21a6d1fa6d1db6d1bc6d19d6d17e6d1606d1416d1226d1046d0e56d0c76d0a8,
        0x6d08a6d06c6d04e6d0306d0126cff46cfd76cfb96cf9b6cf7e6cf606cf436cf2,
        0x66cf096ceec6cecf6ceb26ce956ce786ce5b6ce3f6ce226ce066cde96cdcd6cd,
        0xb16cd956cd796cd5d6cd416cd256cd096cced6ccd26ccb66cc9b6cc7f6cc646c,
        0xc496cc2e6cc126cbf76cbdc6cbc26cba76cb8c6cb716cb576cb3c6cb226cb086,
        0xcaed6cad36cab96ca9f6ca856ca6b6ca516ca376ca1e6ca046c9ea6c9d16c9b7,
        0x6c99e6c9856c96b6c9526c9396c9206c9076c8ee6c8d66c8bd6c8a46c88c6c87,
        0x36c85b6c8426c82a6c8126c7f96c7e16c7c96c7b16c7996c7816c76a6c7526c7,
        0x3a6c7236c70b6c6f46c6dc6c6c56c6ae6c6966c67f6c6686c6516c63a6c6236c,
        0x60d6c5f66c5df6c5c96c5b26c59c6c5856c56f6c5586c5426c52c6c5166c5006,
        0xc4ea6c4d46c4be6c4a86c4936c47d6c4676c4526c43c6c4276c4126c3fc6c3e7,
        0x6c3d26c3bd6c3a86c3936c37e6c3696c3546c33f6c32b6c3166c3026c2ed6c2d,
        0x96c2c46c2b06c29c6c2886c2736c25f6c24b6c2376c2236c2106c1fc6c1e86c1,
        0xd46c1c16c1ad6c19a6c1866c1736c1606c14d6c1396c1266c1136c1006c0ed6c,
        0x0da6c0c76c0b56c0a26c08f6c07d6c06a6c0586c0456c0336c0216c00e6bffc6,
        0xbfea6bfd86bfc66bfb46bfa26bf906bf7e6bf6d6bf5b6bf496bf386bf266bf15,
        0x6bf036bef26bee16becf6bebe6bead6be9c6be8b6be7a6be696be586be476be3,
        0x76be266be156be056bdf46bde46bdd36bdc36bdb36bda36bd926bd826bd726bd,
        0x626bd526bd426bd326bd236bd136bd036bcf46bce46bcd46bcc56bcb66bca66b,
        0xc976bc886bc786bc696bc5a6bc4b6bc3c6bc2d6bc1e6bc106bc016bbf26bbe36,
        0xbbd56bbc66bbb86bba96bb9b6bb8d6bb7e6bb706bb626bb546bb466bb386bb2a,
        0x6bb1c6bb0e6bb006baf26bae56bad76bac96babc6baae6baa16ba936ba866ba7,
        0x96ba6c6ba5e6ba516ba446ba376ba2a6ba1d6ba106ba046b9f76b9ea6b9de6b9,
        0xd16b9c46b9b86b9ab6b99f6b9936b9866b97a6b96e6b9626b9566b94a6b93e6b,
        0x9326b9266b91a6b90e6b9036b8f76b8ec6b8e06b8d46b8c96b8be6b8b26b8a76,
        0xb89c6b8916b8856b87a6b86f6b8646b8596b84f6b8446b8396b82e6b8246b819,
        0x6b80e6b8046b7f96b7ef6b7e56b7da6b7d06b7c66b7bc6b7b26b7a86b79e6b79,
        0x46b78a6b7806b7766b76c6b7636b7596b7506b7466b73d6b7336b72a6b7206b7,
        0x176b70e6b7056b6fc6b6f36b6ea6b6e16b6d86b6cf6b6c66b6bd6b6b56b6ac6b,
        0x6a36b69b6b6926b68a6b6826b6796b6716b6696b6616b6596b6506b6486b6416,
        0xb6396b6316b6296b6216b61a6b6126b60a6b6036b5fb6b5f46b5ec6b5e56b5de,
        0x6b5d76b5cf6b5c86b5c16b5ba6b5b36b5ac6b5a66b59f6b5986b5916b58b6b58,
        0x46b57e6b5776b5716b56a6b5646b55e6b5586b5516b54b6b5456b53f6b5396b5,
        0x336b52e6b5286b5226b51c6b5176b5116b50c6b5066b5016b4fc6b4f66b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c46b4c06b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a56b4a06b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46d6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4366b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 193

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
        checkHeight grid (reachTick 141 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 193 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 193 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 193 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 193 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 193 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 193 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P193
