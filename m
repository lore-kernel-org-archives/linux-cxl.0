Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334587;
	b=RGlNqJXIENdjdh4Ej27ud+1JQa7PFLNsH9RUnrE8DkckBpnpjsOjHo/OeeqfWoJewXnJ
	 Yi8AvB464yGSdLx+fS5a6boEUjqffXS1wiWPSk9Qd6aapiCZSL6w2rZ17d192CMLD+4SY
	 lFACobMnMeycBeRteFlubc9bYcBu6IQeXxnmcM270l8MexK8qQyxIFBoMjS3bwqA9Hhmj
	 RCbAK6i0BT7Eh/rcyfW4ENex2L51vyn5kasanlBlB3ieNG71W1QXxJ1htvukkugVO1U0X
	 DfI2zv7EeKClRuhd4+amYkWF2++4M0Wdtp8tcHlFXYO50QdpJ3R+lXrbPON22zaXbEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334587;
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
	bh=2w/4xMreWK8wXmpXNVq27XHvfEve2tuNUmq3ZuSpoFc=;
	b=2FZ6H99a2CJuTIKWwJcYz+TAAbuP0NcLHML9piQ0WIU0VPU8nHJ/Zk7/YvPVL1xz31ZY
	 8ld8cVkCPDctPhNp+cUhSjhWiBn/Rb+smHpN64kN8Vci+/10a6Cd/ShIARr36G1b3d8eh
	 fSvtCPkptta+zofAdPe2vGS7kbc/qpqsO3tcWZDNkbesh3yTc4Cn4csOaUDB4GnSydzEj
	 yk3a4rQ3NHOqp2x/ksFlZchMcxPHvkXJQTq/wJp412/XJ3APeJswa7ZLJzVNd4ZfVxM95
	 NaL+YvOMFOzs7Y2aDjBdtka84v0f1aD9omClRzMLTxRY9LqtPKqRUsnsX/R4dnYPaYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FNn+9jXG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.28
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012028.outbound.protection.outlook.com [40.107.200.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927F4606A31D;
	Tue, 15 Dec 2026 11:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FNn+9jXG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eNl7kBGnZJEGrmYFvSNTAoyWqokey77RybvD87POD8OVUd3zTjm1pgwb4P51aXq4sVtXTAyIq3Izwd33yC/8LPzCk69VwmkVo9cJzRDJyQhEH5ntvQ6ATI34GvedCVLFM1B0RrSI5Fzrq3V2fCwaEXwKo5E/xj2rAuWdbCFZZmuvT6Jr8GYhmA06dbjoVkv6NxrlflD+tg9THLIx4syc246qOs6hoTsYpaXrZmQdEppdZEmtZXuYGMj7XQfHqq6YkL8PxoYlybomE2SSX5PZiCcw4ePttuooJgTB0bPyPWaAJn1wYPdfygbxEj+rnnp9AJgdnB2rHQL9zZUYzOHptw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2w/4xMreWK8wXmpXNVq27XHvfEve2tuNUmq3ZuSpoFc=;
 b=IZyKXHLID+uBr2nxjh5DOy2vZRU3nvY2KvgNEFeddZOsIt4lKvgHno39qOsjAHjmOCS5nOdVNUyg3YRmp90ZC39m1p7od5l6vd4dI4jBawuqto535TarLOlTtNbCttjoTV86gbq2pAN6+J54kX/Sc4d1aqmWRE98m6F0teecXm/DumxetOYk2SBN+lwqM4pH90Q0sMDuryh2JgPKGZuGlSf8sM0qSUPKAWCZIvsj14aeBzXk68BqcUj8zzuHNx4GDLM7WbkrAXIK0vXljMu/S9sO/WZwORfL5XLxm5bAZmC5dC7+XF/nfIjtRPH82L+19mwlC5SfamxxqkbzITxuuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2w/4xMreWK8wXmpXNVq27XHvfEve2tuNUmq3ZuSpoFc=;
 b=FNn+9jXGiEJNN5RzH7Y7ZFItxoFC8lHvzBBa4/+Gtx3rfDiza9WVMoX+uRUCweGxJkbQVsVe+BgYCBky524ivA+EHno0UzSTdwWlI4z56XfmEpIuOHe6qFl2uYS3ouo7ZjxOogclrMw9l4fSsrUuL8j02hRMnTI+NKQp+irq0Vt1CCVT1EB84nqAmWquwBtb4U8VUFOHxUiocjmSkrUqSm9ImgyEZnLjYzmXigOI+HBU/8C6Vx6gNQVw9CpbfI3AdUcOqNhYZk+VUAax/rRuwCjPdQW9mVfQkTlTKOXBAfXttrqkpzAwAS5bwb/mBNeZhSkoLwS1yRl5pGhch5D0rA==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by MW6PR12MB8757.namprd12.prod.outlook.com (2603:10b6:303:239::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:36:23 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:36:23 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
	"satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>, Krishnakant
 Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: RE: [PATCH v3 2/2] vfio/pci: Make the CXL DVSECs read-only
Thread-Topic: [PATCH v3 2/2] vfio/pci: Make the CXL DVSECs read-only
Thread-Index: AQHdiwJZvo7591QhKkuzI5N6IT13H7ddIDgAgADZHcA=
Date: Tue, 15 Dec 2026 11:36:23 +0000
Message-ID:
 <IA1PR12MB903061F4130D1D5D40DF2092BD5F2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261213130236.3683937-1-mhonap@nvidia.com>
	<20261213130236.3683937-3-mhonap@nvidia.com>
 <20261214153320.1227075d@shazbot.org>
In-Reply-To: <20261214153320.1227075d@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|MW6PR12MB8757:EE_
x-ms-office365-filtering-correlation-id: 76c7fa6e-6136-48af-4084-08df5a9fa57d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info:
 pcfsx07hIuHQoMAMi7lh+LOTIhW2VQJM07WC+4wENufFC+gPT/HNoIvkDG48bNAZwu+uSKD0yKntjsGm2hZyLB0IDEf/Znwln0MqOGHO0CLyAPBgCJziMw18bB+32e4JszmDiKN6ModidQpCY9WYdKnPGSvq3P4jMfUws2bK+gX8VerxkzB76wvKLk+qDLQQAfSRCmDzFGaw4an41lKi7TpFV0E9LnC0OY5FJiBBIdHRG+NIDY0srZ+MTk2KWkzGdLfyKH2G8Udz7wmvx/Z965iT/uYcJJ/FG7AT5cDLV533rPldoU4IFLgQCq343wbwnjyH+A4j1VmFXNMGQmnICGyG+pTWo+Bj4Q8viUQMbO74/3u4ag8BDn5fxZG+byvRPESS7qI9ZpmXZh0/yHwNIqaa3GkEvNm6A4NKs5EsYT/Pv2BC+0FTND8BL7XeLNYEW63A8iEZMH5KGB/yWKMLlqjjNzpUCq/KSJLD22+IH6IMWIemp8roMJBAnE0pyVa3Xy9u160XGUUjVTuLnrV3iB8r+iow/U3IbR9TKY/mgiovV0HlbavGDCdQSurrScr3uMvWTerLQE2HHtPRzS2WIHp9kGXboY5Oc/CzIPWW433s7ycKhLxLRsGejQd+GR0YQIFG5b1G7yFoHJz0OciVtiYkUWT3h1UBGMpJrt+F7T0rjGkD8JrfWL+ou8z78vrLIjZfikKvPQwfxKYXtCw4/JHNrcRCOHlcUjIGhry4PKg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?BpzEGZSjDmXLgHJws5RojOdbpZ0WXl9Do0g14mG4Y/PYfLHXKPW96oh/oKe4?=
 =?us-ascii?Q?tCbyVR+ylV4D6KReBEfflvgbo4Ll6oSBbOjEmfy2qHn7dSfIyRHlI5IZ9enk?=
 =?us-ascii?Q?t9peXBSr+6jWeZK5ZFvHY0vpI2AtHkf9nuiHhEX/2C6AVeRS622kQFgICOcq?=
 =?us-ascii?Q?LN7BrVsRFANm/qNgYBaO2joTCnNLFLuCXtf9d18sms7oI55zz8N1dzZQ9Zbf?=
 =?us-ascii?Q?SetTcEzm6mSeCH+AP1TOGWby8WNJqnECIQrENiEz/WaSGHXzAmVyHFEVXWWD?=
 =?us-ascii?Q?CqDArbgEQ0f25ryZf3Yj1GVYk0Gt0QlRRDeXxgLgz5/JtYUHO5hX4kHBqcor?=
 =?us-ascii?Q?paWqZDZeSdE2briK5TcSM7KYLFInEYDEQehH0Owl0r+gmyBGVZA+DoMYRM7Y?=
 =?us-ascii?Q?0/PnoKtNDYTMllOZ9Mkx0LFNnHwbaGuFVzrb25Bf4VC/j+4iEnrGDjL2IWRg?=
 =?us-ascii?Q?1Ajcc/GBnKZV1HD5LoDTu20muDmV57ADquR8N5SdYstn+RHkYR4H30TCbVD8?=
 =?us-ascii?Q?ihDfj56rskNLvEorRXsrBqbMO2a/PGnIUYkMdL1hEHRtCcupmVeVDIC1Q8eX?=
 =?us-ascii?Q?N4p8ySRlec15c6QPinOYdEVxeSSzycwp5ORy2jcbf5dWbRhpByuf1YyRug7E?=
 =?us-ascii?Q?vXG/yj9SpkzPuqSitfDOoTZji5cgB+GmuKG35sO4O/+cDkpKeqv+tpgvdU6M?=
 =?us-ascii?Q?tvjJ+fQfRD+JNhBbYFgR6De3RvZjm81ZHaNObzC7CaLPr5+R5kDMEDhAvnCU?=
 =?us-ascii?Q?rkIkGVPwK09hivSJw+20KWYK5RFDRVj3WskblKk1mqXj6FNoXKeBA7JQRIdx?=
 =?us-ascii?Q?GsY0XBeZnh30yz0m0oi7MgrufKqFgqfb29PaZpg26uYrDsE38u0I0OTmY4bG?=
 =?us-ascii?Q?k+i/x6/1csoqcgg0lwH0qvcC15d4rTiJ5s70FvqaSbYrO6ohzLCngMM+mHOQ?=
 =?us-ascii?Q?W1tz/p2ZxPO/ayXkyFsJ3QsanL7kJDgVq/OEEeGrVKOFrpT1D7mAFUMKFOTP?=
 =?us-ascii?Q?4NNfWHpiVKtPr3J6q6jBmfok/sRj0suPG/BQCV5KIbNAzmxlyfwlX5Un91B6?=
 =?us-ascii?Q?uKpoy/C4oZBnP/xVNykMR8SP4NbrFJBesreXdBqcJmNiuHzXm0MkQXCZ+hcF?=
 =?us-ascii?Q?ef9uncyaFEQ7OXpTlZRl4zRSu7HM/4/ZKYgLf6SXgiUn/gN0gPGSK1dvf6pN?=
 =?us-ascii?Q?TUc0TFeMOoybgumjan8pKqLswK8pXyT8iX04jHnFRYLBI9isBlQ0qY71kcJH?=
 =?us-ascii?Q?iXhgwS7j6Rgr9/c9xIWZfFW5ZsmoinA3eVjaLgZepy68gEqyoVnomcjThpXR?=
 =?us-ascii?Q?h2z/Ltri7vWIh15e6/1ubRNAC55UHV+0cnqogm+q663PZKs5JKVTgyPzBaQQ?=
 =?us-ascii?Q?XWrVoF0WbK5htOQWM7aWg2P4/diT4GLrfNX3joTJ2y6Lj5HoVMA0ecX6RyiV?=
 =?us-ascii?Q?2WzOTCEjOYPUb3PKOs5smYOeHqN5mZDax4RGI49CVDKCn8VwMOvngbitkJcn?=
 =?us-ascii?Q?v0hE6m+fq1eSGBp2XmhHSAUoCnp9fFU093Q9pDMarfqZS6EPcVqWHugB9/Fx?=
 =?us-ascii?Q?adMY211UyHvaSi33tMW4Yii8LuNKCspyMxrtHZdhNACtkpXKtYxICl87tJcU?=
 =?us-ascii?Q?XRKwIIgdhg30Pq77rYuh8X4M9zzzAHKGwJlAafj+OBE4t8Vea6ynL3t3BYfs?=
 =?us-ascii?Q?Q8V9fBO2Pu0UaDBFpQ3tBhovCYG5W04Qu+JSpmDSQUPAVPtR?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c7fa6e-6136-48af-4084-08df5a9fa57d
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:36:23.2198
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GEz2lNzbfhKN7FN5icxY3mkBipSVTMah5zmMepYT4hEzkbHEHLloq4blcqjsDCkYPPsT5RSdT7iT8SVvVUgChQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8757



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Tuesday, December 15, 2026 4:03 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; Richard Cheng <icheng@nvidia.com>;
> satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> kvm@vger.kernel.org; linux-cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v3 2/2] vfio/pci: Make the CXL DVSECs read-only
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 13 Dec 2026 18:32:35 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > Capability to user visible list."), user writes to every DVSEC reach
> > the device. Every CXL device has the PCIe DVSEC for CXL Devices (CXL
> > r4.0 Table 8-2), whether it supports CXL.cache, CXL.mem or both.
> >
> > In it the user can:
> > - clear Cache_Enable or Mem_Enable (sec 8.1.3.2),
> > - start a CXL Reset
> > - cache write back and invalidation the host does not know about
> >   (sec 8.1.3.4)
> > - set CONFIG_LOCK, which only a Conventional Reset clears (sec
> > 8.1.3.6)
> > - optional Test Capability DVSEC has writable fields too (sec 14.16.1)
> >
> > vfio-pci does not give the user CXL.cache or CXL.mem resources. Drop
> > writes to every DVSEC with the CXL vendor ID (0x1E98) in the DVSEC writ=
efn.
> > Reads still return the device values.
> >
> > Sashiko review and code analysis show that the placeholder
> > vfio_ecap_init() keeps for a hidden first extended capability can get
> > the DVSEC writefn. The placeholder is mapped with the low byte of the
> > hidden ID, and that byte can equal PCI_EXT_CAP_ID_DVSEC.
> > The writefn then reads the vendor ID from vconfig bytes that the
> > placeholder does not cover. (e.g. a hidden first capability with the
> > unknown ID 0x0123 was mapped as 0x23, and a write to 0x100 read the
> > DVSEC vendor ID from vconfig at 0x104)
> >
> > Map the placeholder with PCI_EXT_CAP_ID_HIDDEN, a fake ID above
> > PCI_EXT_CAP_ID_MAX. vfio_pci_config_rw_single() gives such an ID
> > read-only access that returns the header from vconfig. Every hidden
> > first capability now takes that branch, whether its ID is known or
> > not, so drop "unknown" from its comment.
>=20
> Again, we're solving multiple things:
>=20
>  - Prevent write access to CXL DVSEC
>=20
>  - Prevent an aliased, hidden capability from using the wrong perms
>=20

Agreed. I will only keep the first one as vfio-cxl does not depend on secon=
d
one. I will send second as a separate fix series.

> > Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > Capability to user visible list.")
> > Cc: Ankit Agrawal <ankita@nvidia.com>
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 34
> > +++++++++++++++++++++++++-----
> >  1 file changed, 29 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 3cdcf3c9f516..2b405906cb3c 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -32,6 +32,9 @@
> >  /* Fake capability ID for standard config space */
> >  #define PCI_CAP_ID_BASIC     0
> >
> > +/* Fake capability ID for the placeholder of a hidden first ecap */
> > +#define PCI_EXT_CAP_ID_HIDDEN        0xFD
>=20
> Try to be consistent!  This is following the definitions of:
>=20
> /* Special capability IDs predefined access */
> #define PCI_CAP_ID_INVALID              0xFF    /* default raw access */
> #define PCI_CAP_ID_INVALID_VIRT         0xFE    /* default virt access */
>=20
> These live in vfio_pci_priv.h, not vfio_pci_config.c.  They're not named =
to be
> exclusive for standard or extended capabilities.  They're named (more or =
less)
> for the perms they use, unassigned and virt.
> They're explicitly tested rather than subtly catching that they fall outs=
ide
> ID_MAX.

Understood. I will handle this in a separate patch.

>=20
> > +
> >  #define is_bar(offset)       \
> >       ((offset >=3D PCI_BASE_ADDRESS_0 && offset < PCI_BASE_ADDRESS_5 +=
 4)
> || \
> >        (offset >=3D PCI_ROM_ADDRESS && offset < PCI_ROM_ADDRESS + 4)) @=
@
> > -284,6 +287,26 @@ static int vfio_raw_config_write(struct
> vfio_pci_core_device *vdev, int pos,
> >       return count;
> >  }
> >
> > +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, =
int
> pos,
> > +                                int count, struct perm_bits *perm,
> > +                                int offset, __le32 val) {
> > +     int start =3D pos - offset;
> > +
> > +     /*
> > +      * Writes to a CXL DVSEC can disable CXL.mem or CXL.cache, start =
a
> > +      * CXL Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3).  vfio-pci d=
oes
> > +      * not track any of this, so drop all writes to DVSECs with the C=
XL
> > +      * vendor ID.  vfio_ext_cap_len() includes the whole DVSEC header=
, so
> > +      * the vendor ID is in vconfig.
> > +      */
> > +     if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start +
> PCI_DVSEC_HEADER1]) =3D=3D
> > +         PCI_VENDOR_ID_CXL)
> > +             return count;
> > +
> > +     return vfio_raw_config_write(vdev, pos, count, perm, offset,
> > +val); }
> > +
> >  static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int=
 pos,
> >                               int count, struct perm_bits *perm,
> >                               int offset, __le32 *val) @@ -1122,7
> > +1145,7 @@ int __init vfio_pci_init_perm_bits(void)
> >       ret |=3D init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR=
]);
> >       ret |=3D
> init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
> >       ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn =3D vfio_raw_config_write=
;
> > -     ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn =3D vfio_raw_config_writ=
e;
> > +     ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn =3D
> > + vfio_dvsec_config_write;
> >
> >       if (ret)
> >               vfio_pci_uninit_perm_bits();
>=20
> Above here is the entirety of the CXL DVSEC protection.  Below here is
> something different.
>=20

Agreed. I will separate this.

> > @@ -1720,11 +1743,12 @@ static int vfio_ecap_init(struct
> vfio_pci_core_device *vdev)
> >               /*
> >                * Even though ecap is 2 bytes, we're currently a long wa=
y
> >                * from exceeding 1 byte capabilities.  If we ever make i=
t
> > -              * up to 0xFE we'll need to up this to a two-byte, byte m=
ap.
> > +              * up to 0xFD we'll need to up this to a two-byte, byte m=
ap.
> >                */
> > -             BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >=3D
> PCI_CAP_ID_INVALID_VIRT);
> > +             BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >=3D
> > + PCI_EXT_CAP_ID_HIDDEN);
> >
> > -             vfio_fill_cap_map(vdev, epos, len, ecap);
> > +             vfio_fill_cap_map(vdev, epos, len,
> > +                               hidden ? PCI_EXT_CAP_ID_HIDDEN :
> > + ecap);
>=20
> IMO, it would be far more clear what this is doing if we overrode the eca=
p
> where we set hidden to true.  It would also be more useful if this were
> PCI_CAP_ID_INVALID_RO and vfio_pci_config_rw_single() explicitly handled =
it
> among the other invalid IDs with direct_ro_perms.

Yes, I will handle this with a new PCI_CAP_ID_INVALID_RO which will be
Added in vfio_pci_priv.h next to other two caps. vfio_ecap_init will=20
set ecap to this for hidden caps.

>=20
> >               ret =3D vfio_fill_vconfig_bytes(vdev, epos, len);
> >               if (ret)
> >                       return ret;
> > @@ -1964,7 +1988,7 @@ ssize_t vfio_pci_config_rw_single(struct
> vfio_pci_core_device *vdev,
> >               if (*ppos >=3D PCI_CFG_SPACE_SIZE) {
> >                       /*
> >                        * We can get a cap_id that exceeds PCI_EXT_CAP_I=
D_MAX
> > -                      * if we're hiding an unknown capability at the s=
tart
> > +                      * if we're hiding a capability at the start
> >                        * of the extended capability list.  Use default,=
 ro
> >                        * access, which will virtualize the id and next =
values.
> >                        */
>=20
> Re-wrap the whole thing.  Thanks,

I will make sure this series is not handling the case mentioned here.
It will be a separate patch series.

Thanks,
Manish

>=20
> Alex

