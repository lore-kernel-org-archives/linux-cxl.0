Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796358617;
	b=SbIeL37LLfZMnWkoYRwnu8+u4UOki629LRUw92HM63fUS+AMPxoX6XmAJ6XkjuPcw9Ry
	 GkgKVbptPoTcemsr727sZc/pdTt2ibZHBBKFdhySYogDoFY08Zi7ZHcHmL6p2Sndk9wdE
	 L/14HtL0m4q2ymuLNerUXVchANuIKEp/QO4JQ7w4BqBhWkImP5mGWYoaFtS6hOiMC2rUo
	 80rdqFbiYDl7AajP9X8Q2Kttjmf3NCOBISC0V658NW/P6jm0YEai2SbEJV+KgMPsTTKC5
	 bPp8RuxZFUc/LsDO3LmPfuiXaicXcRuPRfEa4/gDT75jM4aNf/Ot7TwjN3PQvetv5vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358617;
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
	bh=NVhC1NqqRzCkNq9XH1NRQMk+ZOy35dh2GZwQGoOKC5c=;
	b=SmjwTCSmxSKQzE7RpXLGcD5zyVh02rKVicQv71Nel8TV8Ho0qhMs2tICuAkg2KJq3gTa
	 gkbkYWO1mHu7Q7BxRDcW0boHS5aAxM5iSBnuxBtozxf1Pij2K1gXOYOotsuhTkDg7EZYL
	 xpIteZUMdicrsRkEDrXkFuKmmsau/6t9Fs+azI83px8rhYtK96hAhdQVVYk/yCeCSlM0r
	 GdYtVozGHULatP63Krkmt24i38y5YlE52SQx3XdT3cMc9Agl3yuRdfV3ibO4AGyVg/TF4
	 fx6DFP1pmLXspogUc9Nekp1wSH9RkM8iZYooQ6HMBrDIo+aC/Ab2CsFKj2YF+UIfSlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ChiVizjC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.5
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010005.outbound.protection.outlook.com [52.101.46.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75824606A68D;
	Fri,  4 Dec 2026 04:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75824606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ChiVizjC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CSY9veXEv0ctdmT5mhO5syvAF81bALwFeMlSUqA+bwyb0lP3il+jXW9Kbly5A2V1nKtkislTQX0EiNFLd4BVyJ0R3nRjSzam3KDHeT6rIyOAl7FP39+Chs+NmBzNGQM1ao9Q3FwU/r2dxLdjTsiP9h7Gnzqk61i3Ab2RHHKeOk/I2dNGN8v1K6Oz8OGR+yCNmNi7pHSD/9AW82fEGeyNuHJpM0CqTLd3DrUu7tYyL5NM/froEhqq4sV6Qc4sLzi0gs6VfkHLmdZG/QA1ISqZ7gI7R/sZwayxaWURQvswuGfpLOPqw4GXfrFT3AAm8Nz1636PmyDJolXv0xfBQ9R/fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NVhC1NqqRzCkNq9XH1NRQMk+ZOy35dh2GZwQGoOKC5c=;
 b=bP1s3aVa8pSJHl0L0xsjJi1isyZw3X9WwJZ3JXJ1HevI2DQhmkZLvvzmlynbKlJePhGZ6bAN/AwSDf0ui0jMkYU32QmiaJsJnMwy6jarNuN7SMl++ExQkqVH3TZSohYTJ0tDMRoUip4MMQnn5PArEG/ypoV1QCxkY5NSR+q0api3sArGDh6yEyxdlBw1CVxxLJW8HQXAbjsiDl/LlAKKqfhM5JEAb4GIOK9iAwk0JgV/7jVBjhJ4k5IMeyiV5AqUqR69LMDfgqxRBKfywOb5eL7Nq+U3bTZwnkk1hVvKkDnx+1zZMmGNHozdS5HyG6f9K3vEkqgLFOBeC5teolXR/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NVhC1NqqRzCkNq9XH1NRQMk+ZOy35dh2GZwQGoOKC5c=;
 b=ChiVizjCkVUnH+ke8GMlNXxFM6uI9KaLRm8NrDmgYGr1cSiTsvR0w98wauSy7Kv4Mmul9Qzhs0h8k5tLWYTqiyoX9XufCh0cQh2CaPQTrfc59+ybwjhvIB7Al7FLVIx89Tv8J7wF7+6BKFqkEwJewWHjL8792K144D7N1rfrixu7BcOi5BpGKFkXFBVXY0+A4UJ3+5C7q+n9j80mE+7DDmAeR0qR3+0KgpK31Z2ajHJMgO7DizwsAGswNiZ/fu5M+OK4xwSzB1RQriA0QAZEAPBbXosNmGBapjCTzo2UHsxiM556KBhk/YLHzZyvwsvlmg5m0CVlzaLqIuBrdLxqNA==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by DM4PR12MB6541.namprd12.prod.outlook.com (2603:10b6:8:88::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:30:12 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:30:12 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, "satyanarayana.k.v.p@intel.com"
	<satyanarayana.k.v.p@intel.com>, Krishnakant Jaju <kjaju@nvidia.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH 1/2] vfio/pci: Find the start of an abutting extended
 capability
Thread-Topic: [PATCH 1/2] vfio/pci: Find the start of an abutting extended
 capability
Thread-Index: AQHdgj0tB04DM15GZE6L/6ezkUU90bdLzMeAgAB8lOA=
Date: Fri, 4 Dec 2026 04:30:11 +0000
Message-ID:
 <IA1PR12MB9030AD0EAF182A371F2C9EC0BD4A2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202091105.1674275-1-mhonap@nvidia.com>
	<20261202091105.1674275-2-mhonap@nvidia.com>
 <20261203135529.2f28ff30@shazbot.org>
In-Reply-To: <20261203135529.2f28ff30@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|DM4PR12MB6541:EE_
x-ms-office365-filtering-correlation-id: 0a8f3e98-fd75-4a9d-2abb-08df51bf4944
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|38070700021|261026140227099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261022075727099003|10067099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 Hs7RANDKmxDXCB4bmLXyOBs36iKbu6WGhLZz9lcqS5rze66k2I3oIkFttCp8HxgU8xjsLEhBOh3V19sekLgAjFSCrP3z8/6iekQMgXh0yUdbHNNnrJvupVEuHey69HTjIiaCGfFgzxP6+a+R0YaprUS33Ia1pC2ogbecKcdSoC0uPpwf0hOFzMPpxD51xCDueSjBABN/5A16JRyA4ODA80R9TXsMADBM9hgAPl/xAIX/LiHo0sAUkUvild5bzdGlkXbLOHFw6jy9lOyr3Jrn36lCVI9MVBk206MVMLJh+ZyMZ+OYx2hQnMFQLK1Y7TTzPTukEZDb76pgiy8kRzMhvJ04ju/gHv0FmkiBuYwLuLHtwLjadeGF58YR24A9+s8iA4fIEeje6A2NeJbTkbNcg5XUWxh+5Ctht3esCq0IENRUATn3NG4QAjqo0j/zk+4dn4WrKHu2gj6oPuKgPfJJ7T65cSW1byovuFLoYu8LT5Hohxbcq4OyZP9RDSZaRM9oP0G4elyrkREfMSSc6uV6PNBDfEdYv5VSV7sSHdHOwgH5HjXQKL1vagnh0hzgyWIqAUPSAiCiGmiKI2e+nTw8bTcWM0nb86SyZVpoOZBrYugkd47rNG7fkMtzLQv1q7TNflL4q+UcAqkKslu8yNg7pB18Tey269IHHTnUrRalA7C+6Hajb5iF0fyXPizulJR2r2A2dHc3uVx5LfvcWhkOWoRKSmYtJh+X5f8H/laYjdI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(38070700021)(261026140227099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022075727099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Ml3NAG7ZzFlNe0iZn4BF2+oHixEJ/lVv4zrTQP2VvxJS+7lvDDv4WGOh0+Q/?=
 =?us-ascii?Q?RLHgY6SMBDMf8uSH6wppbEbkfPqhKnWhn2FMit0rHPfXRc2VaIv7KdXyPFhz?=
 =?us-ascii?Q?OhNwUfbQx/xdwYJX3BTL0Aw2uPzJ1NQMcRjXlzWnDwaSWJMJHGekq+eLDY6W?=
 =?us-ascii?Q?t7Pg+OBiJuQ27nJmTkIOskF1wPtLW1t8Kxt1eJW7oHsmZvMWsCiI7z4PTP74?=
 =?us-ascii?Q?rcDV74IqgGGCK81uW/kLxqnsTCuQnsoPbXWuT/QB0elyALI674u1Hs0trb0a?=
 =?us-ascii?Q?DrWFRJywKN1xJC1hu4PaLxvHHG9T736coz5NnzdFeYHVD12dPy5LWAbWwu/8?=
 =?us-ascii?Q?s2y4uCidXYzw5rCH9c8v+sDUsh0/8ilmyCM12xLcJP7rlMSkjVEOvE2xSPOI?=
 =?us-ascii?Q?pGHKBvfpe9eCGxMWf7h7NayiF3yedHfZ5YUWTF1XDGlkPRF2NdJBJLsM+byG?=
 =?us-ascii?Q?YeSeM9qCrGNj3YNlnWyg0081Aekw/r7GgKFcDrNKshbnZSbi/lO/qaChFjl3?=
 =?us-ascii?Q?TFX5d1m/qnyj8z98zCn5BfVu6hJPMajK6ENWXE3V2w2K/5ElkdxR+9AVs5/0?=
 =?us-ascii?Q?mOx6SrdagQbnVmYrwFH4v4TnaTmqAij+Tpl6Dr/aAbRQVslWucsvnWJuNGM7?=
 =?us-ascii?Q?6VGotiYfDkxJtwl4V1lb2wR2fHjOpSFRR8eJb5pSS5DImRMqifJEtX+twnzj?=
 =?us-ascii?Q?AwVQsatfcHGVJT3kN7c5Tz/74fECUSj+IeQO+slwuzI7xv7r1JMereGwRrP8?=
 =?us-ascii?Q?JCpMi1i2ymA7D+XPY3myXC5FIe62ZppuL36KkvGr1TN2fZDyOJewKLAq6eyw?=
 =?us-ascii?Q?DQDF5BOj5y7HOa3mKOxuC8SSwK9hD/TFJM+6+ByT7wXN3HCZj7Ne8vAuMRwN?=
 =?us-ascii?Q?YBquYNWgFu0arOCgevx3AX116xwvZu0HwpuAuEbicvJYoe7288kG1MWfufeP?=
 =?us-ascii?Q?C7eVQc34bHoKejcNQQrENU6GWGbwcDBlB87a4GG/8q4VFf06l3YMDJx6FFEe?=
 =?us-ascii?Q?5tGhgbpLgl5XTulg+Vrp4UFmkLsUKT78ASuX1Kj2o2N8v2ymQrtqnanrpFUT?=
 =?us-ascii?Q?LQK1z20bRM8tXb9kLcP8WORsyQ4NSgwUAp88MXlvKwlsHbwTycdBlv26lVwg?=
 =?us-ascii?Q?xfr0KopEhWxxsnEtMEzFcbOKfZUNSkR/ql3w/v3a6UOm5xgmRpco0fL6BQXR?=
 =?us-ascii?Q?v3u+EneTXxrR38wFAZ6C+nzElSUHusouc72i9o2xZDIN+uy5vctkYYUlw4Mq?=
 =?us-ascii?Q?47w8fVYT9Si9hlYVNb/tSJDq4j6bMy2bJzh1MnbtJNHHkSxoWA5Oyvw+Pnrq?=
 =?us-ascii?Q?BAhuu+ciKffnU6cDNrAs6kdtmSF7mcNr8mEe97g3T/eBDiTUxY/Il9wZ/Ys7?=
 =?us-ascii?Q?Y2hXVqOMsEXUw0t2qwu3iKlFG5p4rX+vle7AFz246ar+gdyqgfprKIzZ1THM?=
 =?us-ascii?Q?tmksObKc9AchjwH6vU0HIznti+a6lWoubNGZuycAiBg+5RlIspQwp8rUJfpb?=
 =?us-ascii?Q?k/g0UlkUyuQbpKOoLSruQXuww5FIZbV3/7ysl2N9xZfWSVB0UhlxiNIMAt2r?=
 =?us-ascii?Q?xe5khgK4i62SjmfLR19wsWvfwmcPZcTvmLEWcdJaZANKacrVKfmwxfgbwY/1?=
 =?us-ascii?Q?HYeRw4q/Lqs96kONrIGTNXq0Ucfs/abGD73axHMZftNNb07LLycJtJhSJ+vi?=
 =?us-ascii?Q?50i63BNeANghidnpYmd+tqR6DGXng2GEaKZh5WPXcPCrUE5N?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a8f3e98-fd75-4a9d-2abb-08df51bf4944
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 04:30:11.9056
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yStZVaOG2oPCCHcpdPSRGiD5QBoEQ9EoSCBh4ApGgffLyjHXbUYXZDZU6DyrOpnI0YS5HtZc8xP9RocZTHSsEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6541



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Friday, December 4, 2026 2:25 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; satyanarayana.k.v.p@intel.com;
> Krishnakant Jaju <kjaju@nvidia.com>; kvm@vger.kernel.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH 1/2] vfio/pci: Find the start of an abutting extended
> capability
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 14:41:04 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_find_cap_start() walks through pci_config_map while the bytes
> > hold same capability ID. When two DVSEC's are back-to-back, we cannot
> > correctly tell what is the start of second capability. Due to this the
> > offset into the second capability resolves to the start of first
> > capability.
>=20
> Yes, but what issue results from that?  AIUI, it breaks virtualization of=
 the next
> cap offset, so we don't provide the capability chain we intended to.  Con=
fig
> space outside a capability has direct access, and so does the DVSEC capab=
ility,
> so the bug is that we've jumped from the virtualized to the physical capa=
bility
> chain.
>=20
> > For above case, walk the extended vconfig capability chain for
> > determining the correct start of the abutting capabilities.
> >
> > Standard capabilities keep the walk back through the map.
>=20
> Why, it has the same problem and we're even ignoring the comment that rai=
ses
> this exact question.  Standard config space has fewer options where a
> capability can have multiple instances, but the vendor specific capabilit=
y is at
> least one that could generate the same issue.
>=20

Agreed. For v2, I will walk the standard chain in vconfig the same way, and=
 remove the=20
walk back loop and the XXX comment. Both walks take the highest start at or=
 below the
offset whose map ID matches. =20

> Needs a Fixes: tag, probably pointing back to the original XXX comment be=
low
> 89e1f7d4c66d.

Okay, I will add: Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")

>=20
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 21 +++++++++++++++++++++
> >  1 file changed, 21 insertions(+)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 9914f3ac69ae..dd0b899fbdfd 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -1129,6 +1129,23 @@ int __init vfio_pci_init_perm_bits(void)
> >       return ret;
> >  }
> >
> > +static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev,
> > +int pos) {
> > +     struct pci_dev *pdev =3D vdev->pdev;
> > +     int loops =3D (pdev->cfg_size - PCI_CFG_SPACE_SIZE) / PCI_CAP_SIZ=
EOF;
> > +     int epos =3D PCI_CFG_SPACE_SIZE, start =3D PCI_CFG_SPACE_SIZE;
> > +
> > +     while (loops-- && epos >=3D PCI_CFG_SPACE_SIZE) {
> > +             u32 header =3D le32_to_cpu(*(__le32
> > + *)&vdev->vconfig[epos]);
> > +
> > +             if (epos <=3D pos && epos > start)
> > +                     start =3D epos;
> > +             epos =3D PCI_EXT_CAP_NEXT(header);
> > +     }
> > +
> > +     return start;
> > +}
> > +
> >  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int
> > pos)  {
> >       u8 cap;
> > @@ -1139,6 +1156,10 @@ static int vfio_find_cap_start(struct
> vfio_pci_core_device *vdev, int pos)
> >       if (cap =3D=3D PCI_CAP_ID_BASIC)
> >               return 0;
> >
> > +     /* Abutting DVSECs share one map ID */
>=20
> Any abutting capability shares the same ID in the map.  Don't focus on on=
ly the
> capability you're tripping on.

Okay, I will update this.

>=20
> > +     if (pos >=3D PCI_CFG_SPACE_SIZE)
> > +             return vfio_find_ecap_start(vdev, pos);
> > +
> >       /* XXX Can we have to abutting capabilities of the same type? */
> >       while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D =
cap)
> >               pos--;
>=20
> Address this with a standard capability version of the same.  The loop ca=
n then
> go away.

Okay.

>=20
> It might also be worth adding a WARN_ON_ONCE(cap >=3D
> PCI_CAP_ID_INVALID_VIRT) prior to either since those dummy IDs live outsi=
de
> capability chains.

Okay, I will update this.

Thanks,
Manish

> Thanks,
>=20
> Alex

