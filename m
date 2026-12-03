Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796278786;
	b=4kEm6Cj65xfMhZZcaSfJXwXVwr3oJNazzVIZEZQyFBUxDEao0/UMIbl724fhi4/Ay49N
	 h46+2+yFXc7hRdTq2EDUHgGnezov0RyBqpmmbZzZG4ZVRo3ZzaiSlw67uV6putyMK/gqa
	 aFx+QRUN5fvJPcjs+lGzmUtAwUdGIce9sWpF/Dll2+oxU7R/TTVHHFwQYSuJI1q9shNpH
	 JM1lkFlr0X+bJxizN48Dk7AK98fUXP2yNVkvCQbi3vQZrZsIS0MXcmBOEFf1qOvN6G2nj
	 UUWwu7RsYMQXrHqT0vJTYtaGgYfd5sWGT2hN/aZUSy0gEJekPIPOKYUNOs/yc+Sw3ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278786;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nONFocyFi+Z/b7V7UKEURmaQ2v3owAwCgsN3bVkck70=;
	b=TjiLjjy4de/sfULnurCQcH4UwUjYVJo/Hcc+klQ7CtO+YT6gUH1wwFd6cuu6VB/wk07D
	 PWIQ/WlgxByI7b1kMQOHZgedD4w4IMd0dJKRYW9WC+iGQJYbgMTOOu1l9/dc/82nlWDVR
	 B6Il4iQWXPF3CchFfy+8mYKzR846zbsTYTvVvdHHkPx2wPfKSo5tK7ueSANAStkSKbXXC
	 3ZHZjc88L3ZbHJBF8lfv03DFF3oRD+yeZc223wL4KEnZvknO922t36Lbgm9oxqhX2ww28
	 b/ghGt9mZRrgaAWeSnuNWoCobypOXhMkESzG80nzIYyIiv6sLBllrmnANk0rfPRma7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hI3SjNRQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.45
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010045.outbound.protection.outlook.com [52.101.56.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D100606A32C;
	Thu,  3 Dec 2026 06:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D100606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hI3SjNRQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LNh8AxzvfXT9/tKkPni8ddHNu8jt+B84hiQW6H6srZP/Djlau6NoOVWlsFeMH/qNfbdLbjYZ5RyB29/+GcvfbfXWicK20OpS+mMzScfnRQyyNHjnnaJRtoRg9HLtuTEtdvEtFOaEMFYoNfXxuz0LWog19SJQ+nJ/tmuatAB+7mVE5VTGzDHKVkt14wKPJs/LYLanAxshFhM3kRxCIV9qNWO05ki1sy9MewEF9LFJWg55a0civUbMeJ0cJ3vWoEYom4QtEZDosm0Fu2+fgve6KlXNtxO7tzMThuKe3Vokr4DhtMMnuFysaweR/SxL4DtzUU2ow6Wz9brxHX/ApIpDFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nONFocyFi+Z/b7V7UKEURmaQ2v3owAwCgsN3bVkck70=;
 b=WodAhY0c9NoZJdozPfxBvZppk572Qq5EilWqsZ7HsFobSgDBTXuE+kB2jrPNrmMeygJuLEvrBBVW24B4yI9m4GlqDOsncSiQIEwnF82ptFu9Qxtr+ON5aq/EyI5T4coqiBIRFf3W0FGHID8DAmfKP1tdzSAFbpLdCu03117NpSE+zqwXMOacSyEBYSLOnW2AUYxxINh+kre5wQnw3NpNNSIgKz90pcvRQDUTXAoEMGMTYomi+0LoU8EgTaXiFFdIc7EC/KwWqxk4dl9dRbVUTCUpcQwsaz78en6Op6+BrW+lNAi+eG90VfVVvFZy1MO090LSND/D+H/j6o/kPLGw8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nONFocyFi+Z/b7V7UKEURmaQ2v3owAwCgsN3bVkck70=;
 b=hI3SjNRQWIl3t+OQdv4rgbbG0y5eFAXcCQtv6bwH1hKG+4xY7PXLdh9QL8Ikdag+/PZ4JyyLkJoBbOZEnrL2logXLFBzzhNKC9ffwBmY0UHx5hXJ504f7+1OGZtGjbWfsCbzkkcaOJNnAzuatbbUNdX4ranP2FZwETIIMCrR2JairB2+GBcLSWP4n5aN9nwBdlVmSRjDzTA8YGoS1mlkTWzWby6WvXwvxfA3H4WLSY/KIv2th41Dsu+SvUs1qQ09bIkBDgjUmKpuN0rDPaVkcEg3iwOiO4IX6dwRKMgVt2pINQO3i8jcRUJgUcxNtQpRjdjbrflxmSDLCiqmzC/+bw==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BL3PR12MB6548.namprd12.prod.outlook.com (2603:10b6:208:38f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 06:19:42 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 06:19:42 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
	Krishnakant Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH 1/1] vfio/pci: Refuse peer-to-peer mapping of dma-bufs
 that are not BAR memory
Thread-Topic: [PATCH 1/1] vfio/pci: Refuse peer-to-peer mapping of dma-bufs
 that are not BAR memory
Thread-Index: AQHdgj4vPDh1OX9JEUGd+9nTz5XiMrdKwPyAgAAWekA=
Date: Thu, 3 Dec 2026 06:19:42 +0000
Message-ID:
 <IA1PR12MB9030D537E4556CC2D52C421CBD4B2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202091834.1677881-1-mhonap@nvidia.com>
 <20261202215703.116ce5b4@shazbot.org>
In-Reply-To: <20261202215703.116ce5b4@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BL3PR12MB6548:EE_
x-ms-office365-filtering-correlation-id: 40356721-1ef6-4f4c-8a0e-08df51056b5c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261021121427099003|11063799006|261009223027099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 pGvMhZo5bJ77Dg7Bnq6+OqY66QRrnIy0275/xsYEICBm1CNy72u39WpHg/71Y+k1QdaJNmU8WoSE0qdHIihpHHxv9bO6MiNH3eWHsLjA4jm1NA26cEAS6rQBBZXNP6eRfHVa5RyaRDtZWyqlk+1IKTTCVnLvux9OAB9xJg8Q1hctny4+W9PaNY3JofJW+XqTEEMbFKfoU5ICvfSJlfOjJEeevVS0VafKCxd4OMPWiaMJq8m8sfH9sAdJhQCACBXVteVsE/GNctubI1prA9CTfDHpLULYGHlYR661kdEE1Le878ZQrkmUGk2YGRwzJv1BWWUBMV9zyLRVsitYlYVB+ILsd+iLJKhLWxtcifPHuQP8GIrLHTNbqYfufv1VkU8kLwmW9FU1AAu+a2/FjMsWiPwmI2egk+N8bnEheDsxCKy1TtQmLL13qHzRHhKs5p/rcP0l/U14v+ogFsCI+635oO8Dyed4aQa4A/BCTz7CRQbQNKuO1nF7khsFvRjFS8rjpsTdYhqffPTzxbBIP4K2iO0We5egwANbyKle8DKfx6goqq0DbFnGnQgJIVPt9ezzI3L504nMHuQsci2IS5ysswfviUj0AKkk2TMM1BcQ2qY96W9d+oEzrGdBMLdlgzEAIbpqZrxVLoWn4aEXfBw08yDtn7ONWouXtIYOcXDdmrU7/8I1WgaVbToJjPLhkwm2wishMxUdtJLmmtGU9uJIpKZQhBQ8dRjxW09TgMHHLjM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261021121427099003)(11063799006)(261009223027099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?OBxNWgukb4q4RkZMZhrOHvyQe7bk2l+gV52+wIQO5xsCmz37ztaT00FLv/cV?=
 =?us-ascii?Q?o5a4ooxOIwPejw4EpxGYN3VRYyXQBAdKa5laler4FtFF1xPeSWbIP9hAbNem?=
 =?us-ascii?Q?8zWl5JCGYhkCAklaIK1gklX6z9Uy9GZ6j1DR9c+GjdF4wGF9mMWhsOtQ4xeI?=
 =?us-ascii?Q?gdgDAC6wxRFRicaZ8GjO2drWpbebV4QsuDBgpJ4UzGSbms7U9Oy1yicrCAhH?=
 =?us-ascii?Q?QQUOZqTC/u6TeC5An36EGHyo0vBuHEeY287WBINGHT/yQHTLvjFRKtRPnuPD?=
 =?us-ascii?Q?zyyRgs0738TFBn6hvbM90RHyCyFGV0IY0Fg641uID9kdl+BL/HtGG0wsJL2V?=
 =?us-ascii?Q?muAwPf2kTb55hqJqIECKQqx7ZnftdKSlDqsr0m9fiiymZNZ0WnzgkSDNhvLv?=
 =?us-ascii?Q?NA0kXKZs6Ag3qSVMnQ0vmfIAcJ1TUTJMfz+lmchhHw3YaU2fr5nrtnfCTzVF?=
 =?us-ascii?Q?iDUY4FZstgXxwEiz2usWbW472M3tikeyJBjz5syvcYtA7mijp11b57XM9CdT?=
 =?us-ascii?Q?a5T2mE3BeZhdMn1Fgs19l1v7Wwcu1fYimHikKvzaAz+tOuxPBUyw1U8FPSGm?=
 =?us-ascii?Q?EIfUDIebRzAHfZzarVsjJ6DvfHidfmU8CFdjMjoDZU+9pEfg2GpH6Zo0cfpa?=
 =?us-ascii?Q?0pyq36RQeOwu6DW4bNQdJUhm/g9GJUnmdRnULEyP759LbPjOBZHki04/bURV?=
 =?us-ascii?Q?0KaiEOCZHDiRfTI3tdOCeBXEF7LBRLMs86W01usmKMIYlsPjRjt/VQLGFR4+?=
 =?us-ascii?Q?RihWd0D0cP49hOk7p7GzegFz4b9Ph3sXlAqGX1bn5RAww3pitwJOoDKE9DsS?=
 =?us-ascii?Q?TDA/Rn1hmXA03haaQbSwMfnO0CCZ/wxApZVubh2phAJXMU38oqlEppnFibjY?=
 =?us-ascii?Q?coPi0uzbF7A6G0WKX4qPlTHvQNyO5siXfi69iL2GhAny6ENDg51KW1zwdftQ?=
 =?us-ascii?Q?92PKzAn8iNzQp/DY3J9bn3PJve8LQ3m5zPD1MbpytsVlWZrIs/GqJA3PsR17?=
 =?us-ascii?Q?EaONg+OL5WUagVZWlBL9VLd4krM2v0gerfQps4JRKyO7qHxTHqRvfa1HBHk7?=
 =?us-ascii?Q?hfJH2kauh5oM+Ndwq78Pe5EpKeyevVj2bEVxt/m7h1dIxa8qGhQi1e8OJQQ9?=
 =?us-ascii?Q?iE2EIGvGR94n/Q3+RFbOo+Rjizh/UfBl4Ct3E5TejhK7kGnjClCcfO+h0+fz?=
 =?us-ascii?Q?lxqR9dtZQv1a/G0ONw8kcXSW/s9j5eNaiJ4MbCUvsRdDMSMJYXVXLRXa19Rz?=
 =?us-ascii?Q?ALJ/NjwTMuD7agxokZrQvBKe4c/Vlr+q+8cDu5CnirHnUpv2Id9s9A4hhx2Q?=
 =?us-ascii?Q?Nf1JQRrAASLz5FLBNrxwrsLdE8dbkb8/Ek9gUI+cONRZGuHSsIbTm+1WSh5p?=
 =?us-ascii?Q?xbDVjCIGf7BhkezZpNKduhIOmaKSc4g5ye77yYxBpL6xVNOAhhT/IL21c4jT?=
 =?us-ascii?Q?tEWZldZYrupZsQ63o7Hsz8SQW4bAKg4ghNmjmts7bkfb61huRUQuf9S9QaQv?=
 =?us-ascii?Q?yuKl8rQdnWHoJp6uFguWtCv7NHksGSZIqXGL/saDnODlvMInHJRwYt8Jhm3C?=
 =?us-ascii?Q?SmxI/4AgIAZsd5v1g6BxCnW9Uv1g7JTmVs7bSeEGEMRnyGIBkj7CXQyUVYcf?=
 =?us-ascii?Q?Lo4/IiZH3+1I1g4WyWyw5/thZWSDKCTCZ46deGPmO4Bi2lt9bScS0CK0R1im?=
 =?us-ascii?Q?2IZE4paYcd4sbim0vIyt+54NwsOQnFwrQ0sqoaLKb6vr9byK?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40356721-1ef6-4f4c-8a0e-08df51056b5c
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:19:42.7273
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kxiOP7HNuA0pBld+OjQTrvl5EDdb7eSyNoyQAvOYGSPSTHPI0rVQ7NdkuaBLASqpeBkAtcVH1/+7N4UmS8EUOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6548



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Thursday, December 3, 2026 10:27 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; Richard Cheng <icheng@nvidia.com>;
> Krishnakant Jaju <kjaju@nvidia.com>; kvm@vger.kernel.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH 1/1] vfio/pci: Refuse peer-to-peer mapping of dma-buf=
s
> that are not BAR memory
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 14:48:34 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio-cxl will export the HDM memory of a CXL device as a dma-buf. That
> > memory is not inside a BAR, but each dma-buf carries a struct
> > p2pdma_provider, and these exist only per BAR. vfio-cxl uses the one
> > of BAR0, as nvgrace-gpu already does for its device memory.
> >
> > The bus_offset of a p2pdmap_provider is valid only for addresses
> > inside its BAR. When an importer maps such a dma-buf on the
> > PCI_P2PDMA_MAP_BUS_ADDR path, pci_p2pdma_bus_addr_map() adds
> the
> > bus_offset of BAR0 to the physical address of the memory. The peer
> > gets a bus address that does not fall into BAR decode range.
> >
> > Mark a dma-buf whose p2pdma_provider is not the one of its region
> > index, and fail vfio_pci_dma_buf_map() for it with -EOPNOTSUPP. The
> > host bridge path does not use bus_offset, but vfio-pci cannot tell
> > which path an importer will take, since pci_p2pdma_map_type() is not
> > exported. So refuse both.
>=20
> So we're misappropriating a PCI BAR for the coherent memory range so we
> can invent a p2pdma provider that then fails because the BAR bus_offset i=
s
> irrelevant and the coherent memory doesn't fall within the decoder anyway=
.
> And we want to fix this by adding another layer that detects whether the
> provider is bogus.  Ugly.
>=20
> How about just letting .get_dmabuf_phys set provider to NULL and fail in
> vfio_pci_dma_buf_map(), before hitting the WARN_ON in
> dma_buf_phys_vec_to_sgt()?
>=20
> This patch is also not being very forthcoming that it's actually fixing t=
he same
> bug in nvgrace-gpu.  We don't need vfio-cxl to justify this, it's already=
 broken
> for nvgrace-gpu.
>=20
> Skip the misappropriated BAR0 provider in nvgrace-gpu, add the 'if (!priv=
-
> >provider)' test in vfio_pci_dma_buf_map(), and add a Fixes:
> tag.

Okay, agreed. I will update v2 as nvgrace-gpu fix:
nvgrace_get_dmabuf_phys() sets the provider to NULL for the usemem and
resmem regions, vfio_pci_dma_buf_map() returns -EOPNOTSUPP for a
dma-buf without a provider. I will remove no_peer2peer flag

v2 series will carry:
Fixes: 5415d887db0e ("vfio/nvgrace: Support get_dmabuf_phys")

vfio-cxl will return a NULL provider for its HDM region in the same way.

>=20
> > Testing:
> >  - Series applies cleanly to v7.4-rc4 (b6a9fa34ce41)
> >  - Tested with a passthrough guest on VR-NVL72 system with running
> >    CUDA/UVM workloads in guest.
> >  - Ran a host function profile of above run to confirm dma-buf
> >    exports through vfio_pci_core_feature_dma_buf()
> >  - No vfio selftests, kmemleak or sparse were run.
>=20
> This belongs below the --- separator.  Thanks,

Okay, I will update this.

Thanks,
Manish

>=20
> Alex
>=20
> > Reported-by: Richard Cheng <icheng@nvidia.com>
> > Link: https://lore.kernel.org/all/aquaxVHh2O8SUCvj@MWDK4CY14F/
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_dmabuf.c | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c
> > b/drivers/vfio/pci/vfio_pci_dmabuf.c
> > index c16f460c01d6..7d1d34029b95 100644
> > --- a/drivers/vfio/pci/vfio_pci_dmabuf.c
> > +++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
> > @@ -20,6 +20,7 @@ struct vfio_pci_dma_buf {
> >       struct kref kref;
> >       struct completion comp;
> >       u8 revoked : 1;
> > +     u8 no_peer2peer : 1;
> >  };
> >
> >  static int vfio_pci_dma_buf_attach(struct dma_buf *dmabuf, @@ -59,6
> > +60,9 @@ vfio_pci_dma_buf_map(struct dma_buf_attachment
> *attachment,
> >       if (priv->revoked)
> >               return ERR_PTR(-ENODEV);
> >
> > +     if (priv->no_peer2peer)
> > +             return ERR_PTR(-EOPNOTSUPP);
> > +
> >       ret =3D dma_buf_phys_vec_to_sgt(attachment, priv->provider,
> >                                     priv->phys_vec, priv->nr_ranges,
> >                                     priv->size, dir); @@ -281,6 +285,9
> > @@ int vfio_pci_core_feature_dma_buf(struct vfio_pci_core_device *vdev,
> u32 flags,
> >       if (ret)
> >               goto err_free_phys;
> >
> > +     priv->no_peer2peer =3D priv->provider !=3D
> > +             pcim_p2pdma_provider(vdev->pdev,
> > + get_dma_buf.region_index);
> > +
> >       kfree(dma_ranges);
> >       dma_ranges =3D NULL;
> >

