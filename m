Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796358614;
	b=y9NchDLJGHhuPfANGZ3DqToK8FMjJWYt+ix1btz+hgrAsyU3GxkM3ord2wvZWswsGgob
	 w3+nNpmjHrowL8upl+6ecv6+VVyg0QUQfvZFKZBrLbEC6DN0Kr0hznJO402NnxrsB1Uyj
	 GRaT6G+GD6t5uY0S2xtIGSRwYkGKYkjRcIomU6Q5Nkdl8PZo712ag4ja83jRBeWh+u640
	 7uKPQq4bqPU9uJIThIRi2WT3ThTqxi52xdOTRDAsKeNywxpQGJH8dvns5/JPhdoWG/LbU
	 i0S3mfYTLZFTT8uda7wFbGFYXDVC/VF4r5LjWve845yN1hxCNCo64XSGpxALRYNVkvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358614;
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
	bh=mYg7JJmjUP0DOwhEim9xqsCVpJFkf3l41hPDWtIgdOQ=;
	b=qej5E1vXrrFcHgJ8yxJUmoLZAT8GXSrZKTjSCiUrKNLx4tVpaamsnv74X/iMYK4bgiHN
	 v3qpX3RU0Qq+k2fr4za3TdlDZv7xnXNIhPmLNZE5K8rmDhJsv0xzjbjM2f5RTLoaSWMPJ
	 8iiEO21RqEidmY7YlD8FmXTqS6H/jNx+bnqYkLAda+R1jjDZNphOTX0IKhlpXaEFkeEd9
	 tPfxgOlUXiegLg5Bscet7ou2G27UdJQQ9htdnOT76bYWyx4H4sD21FIPWOwD3HA/IGWRY
	 GRFMV+T5cJdnaZHYsvgx9XmgV3o15UFFRia5WoDqFzPEOD8vJbIioDG75nyXKWjBIPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qj422ahJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.55
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010055.outbound.protection.outlook.com [52.101.46.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8731E606A33B;
	Fri,  4 Dec 2026 04:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8731E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qj422ahJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JjLWJVi8O6oSdJ+ANyrZJPRcmSU6S5nXLkzD5IRLGNj6j3IhX12zrjnfEAdkOFt1HXqgj6j6NxdbYaow/Wk/iB8i/H3gPHU0ZWf1heUPhZspV6dfu3gYqB5RJlUqavQEGnhlvNurz91FxU13ZrHSgoF/gpqy8vSEm+G34Y8Ascc5SztALfkBFBfltUwEXRO0GwdmHi88/SuSe1sUimisJ0mVul0fuTidhyTwgdDjirTEcIoB0vfRz/BS0+6FJJ8fzOmdWpSNahFcv3GJB+OGadMGSOrl/kuVy9JEVqW8Ly67aamXO26jP2K1OT3ThoFT3WkPcIpL5nofywJJQfF8LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mYg7JJmjUP0DOwhEim9xqsCVpJFkf3l41hPDWtIgdOQ=;
 b=FAbQvtZmtdTb9OIMpOYhYAzjFyoqV/sqfBgnCE75FfUl3sp/L9gpQ7yTKmhtE8PECQU1yFB1iy5xPAbNnhAiO2kbTpgufXd56HIXsRuMFHD3uFLYmrBQaL+cprUFPddn4l/lQB/kwOwrXyAtUcJG0j8eytoxgFxKpvOYL40gRMaG3M7Gg17k9pKBBRctWtywfX+r4H8KHvXROI/7+vvwPysVeY8+Y932Da4qKllSyO2miF8bvWKzKlMY+JS33bWztEFtsWgGEND/bKmVfR0viYvMzlwE6d47efy9E5QWWnoNOba9YYl+/ZpsD1zdCIYzfJvYtUigkJg/fB6DisJ6Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mYg7JJmjUP0DOwhEim9xqsCVpJFkf3l41hPDWtIgdOQ=;
 b=qj422ahJN7aXSzTg3dA7fzAQwSUnGpZU7/wXytKrLZ/H3OUBTkAIv/ajCNJsK0BINTJgPKHEpLeNBYZ4qQJ3p7uS0IGXmPFFAifVXubq7S+8qP5UX6EaGdWcQnlBbrd7VvT/9YEawxjQosuWsuVrM8/L6SFo2qSWol84y+uu3oJUyLYuJTXcm4V1qgNH/X4F57sZ+fdcmsPojMawUNk4xlMpNKVGsOzw0ULF5tjm2kMr3j2bn3Y/3BVmAWy67PJhHzhM3/LLR4KaBPqL7eZKAcQY8i/iYGBthhMBFOIJMt1ANzdx4Sso1MVefK1bs5vVIVlPU7VvdaolsbFwU9kalQ==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by DM4PR12MB6541.namprd12.prod.outlook.com (2603:10b6:8:88::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:30:08 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:30:08 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, "satyanarayana.k.v.p@intel.com"
	<satyanarayana.k.v.p@intel.com>, Krishnakant Jaju <kjaju@nvidia.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH 2/2] vfio/pci: Make the CXL DVSEC read-only
Thread-Topic: [PATCH 2/2] vfio/pci: Make the CXL DVSEC read-only
Thread-Index: AQHdgj0tlB8rNbklFEmDX7F4WPQLNbdLzM8AgAB9s6A=
Date: Fri, 4 Dec 2026 04:30:08 +0000
Message-ID:
 <IA1PR12MB9030BD5528589539514DD05FBD4A2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202091105.1674275-1-mhonap@nvidia.com>
	<20261202091105.1674275-3-mhonap@nvidia.com>
 <20261203135536.7bd80320@shazbot.org>
In-Reply-To: <20261203135536.7bd80320@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|DM4PR12MB6541:EE_
x-ms-office365-filtering-correlation-id: 1ccb4904-8923-4baf-4891-08df51bf472e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|38070700021|261026140227099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261022075727099003|10067099003|261009223027099003|5023799004|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 j49AK6S94KSvKmBC+udqwdNWB46vTb0NjVvF4wkJ0ARMVMMEnoOofsQ8LJG6j4zCtEGJcMqmr7nKl8TtNLsq58mU3W2QqJ1FTxnto8uocX+9jlKcia1ELsLU9KUGdJkA3jJt8nEqSDCu3p2JSwjp69utmNfu/h1HJ1FBkGkyQH+k5aBP3PZuSEf75120EBrq67tSpAR3TPLktk02K82DJW3FdzQHdRXScU2v2AAO5iY0M5cNBpD4zh+V9TZgIM3c7bVJnrQHFw3O9DjeyWRVSF15ORWoW3Z9cFf2sM6qs7c7cytUkVYqev+UdGxLLe/bhwNnZeAcLuwX3xs4QjCD1eGOGmfVbJm4WaQTfVBV4RGlB52YaOiZ9emfi/M2ge6Ue+vDVvvzVUXNGgDPDN7OnnIhRX6WKOqTdgTvI0/tPlGmUKX56fDIW+JyayhYB4vKDchZhN/fI+YErPVLpLKC8aYO0k2oBOIy4ugnjryS4ApqAM/jeMIaKlbUfb7dUkxS9JlisZ1wa/h3SkFPIcnSjh8WMLzjySOxD8cRJedlfGwDVogcmMjCB5PPc7GxQCtK6DqlCY36vWCFgxnJtPpxzqM32Dy/VDCSeXWknRhu3g52OzUUdEDxuE6vauD8jmcHJvVXb9I9odehhU5jjz05hwUf3RkEMyLXxhWTHuPnDO/p9TgOE1RPO87ScPLof89y+mYaA91j6GBkgo9y70BW+KHSFTflmnf/AnNccg5zmgM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(38070700021)(261026140227099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022075727099003)(10067099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?b15O0bRu6ZJltj8AwKYilLS8ZIEy300VLM2vgAzLdf7c6zgmbY8g4XSO+PeN?=
 =?us-ascii?Q?ovSru+NcBIT6e0WJOJJe2hlKBeDDL3OHrhiw2E9Lp4EtY5wKcuh8kroMK/cU?=
 =?us-ascii?Q?FYlOPhOI4J78rpKgWT/NuM+KGzhsrF4ZfA5eDdqKNvDF+rJFYAFCPXNyWjyP?=
 =?us-ascii?Q?xAmpqVXLmDbDW/mGtETuijT7Gxwe9Lv3ppPVNlLZEZzz0eKwIgWEER/OhTKj?=
 =?us-ascii?Q?MbJjSudKxHo4Tnsniu8INt+SHPJ3Xz7fSe4pfASaP1awR4D47iwAK+Of/wFP?=
 =?us-ascii?Q?Gmwi/ffXKS0j6jkW33961tk7OgxJe94VAKXMvHn32V2RaCrQr6FfujHmexZJ?=
 =?us-ascii?Q?wi9Wq7CNJsOOaKS2nWlFEbpU4F+lR4z1aESTUQo2ZlKv/kbnGohn3NL+lwTx?=
 =?us-ascii?Q?3HFR+eL8hXYJIkiSNHfkMELBTFhZz1dtLaHafuJdOU1m6FUUsHqTzgTvaD0E?=
 =?us-ascii?Q?ukM0C9GN81zys5UwtFaOmu5ZfovDAOEpf4v1iqvk1G7pZHQ0GreSXvGqg+UF?=
 =?us-ascii?Q?qGF3UA424pWzaZGjXup/f4Z1f0m+wFt5ISDkX/2jNsoqs4upv/mX2t3z4vlr?=
 =?us-ascii?Q?6I2EvN1nTspqRbwu3pvOMitRMtqNUUr5c4zfjWyObuAOqJBjOZHFKB7Ru3zs?=
 =?us-ascii?Q?WbJcNEe0RsQ6FkPmUrRw1KUcUab7Sd+uylni4FyhzM6KpuffnYwInn3yKzSA?=
 =?us-ascii?Q?TMPX4Vi7CYqRBEKP14jERvKTXVdx/KJW4Uorczuc26UTm+cd8Gj1kIfU1k1Q?=
 =?us-ascii?Q?CFbcxYaZDAs1glGEvmi2ctslWAr3rCqZ7Efzz9woMDS7/HxyUTK29JsCkUi2?=
 =?us-ascii?Q?nkFm/+XTS/98JP9pNBSH6zA79o/FmS4dJ6QSVeOAjpIb33SrIjVjhoIgSU9+?=
 =?us-ascii?Q?VC/8h+blK9N2ziUrDz1vOaa7PdY3HewzyQwDboAIjMwSMY+PHJKDcC5ElPHE?=
 =?us-ascii?Q?HIAw6OUOAkeZ7wdILrZjVDbDwpx38QBls3e8wLblFFK0eZGJK8I2PmeHOq9L?=
 =?us-ascii?Q?hYX2O5gleLTE+IXxFcL3jcrnirivx97EhIbmNVdrjPeGYFlOybW8CMw6kGTo?=
 =?us-ascii?Q?fzb1YYQEhtsVXLAKUwp6+EmKdzis+m6pX7OuFwWVLd1EiH9Kwuhz99exlkVh?=
 =?us-ascii?Q?jOEQaPoTocbSsq8BU+j+3XRp7hO30uoR2W/s8ndMrBMt/OAAdGfwfiSB3Ain?=
 =?us-ascii?Q?kaXVtiZ4CVs/kLt7IFj74jpTjkDfPET8I6Yfar9emzT6JX/LKxEKJtkAhCKD?=
 =?us-ascii?Q?cOEjj2Qx95cKMT4AjHXFT21oNrhnq0Q47QRQHO2yPf25BAqCFF7aL+f3UMv5?=
 =?us-ascii?Q?GqO/6nLuYdjHu7WIQzVtBCl/XlF1tHnNPmfxhbxX5nKKAmyaXVGhIjDPwfn1?=
 =?us-ascii?Q?DNBRgFgKXusZKrnX08V27viIHVI452xoerVFH2DvFluSqbPYZ1GRAvu1tk/D?=
 =?us-ascii?Q?zW86CWwmuyECYsROKDv/OcLQvBs3ZKLwjakIlduMS0LkrjbFXYq0Rh1la2y8?=
 =?us-ascii?Q?jeZiossD+oQBNLezOyM3/hZUrwJ195FWYcm5oqFYZpC0isspzhVf9e9p3met?=
 =?us-ascii?Q?RsSwNuz4BzuZCPXEsqdkbg8+p6F9wVetKpVdrBPjwOXDyaP0GH3SqJ+Pr967?=
 =?us-ascii?Q?dxOMscw3jOBducVfrAFekcEmY7/Y3q+gHHP/Kjvq6wcu14uQImK3ubulycW4?=
 =?us-ascii?Q?dATOuBytJeDgSZXDDF2OpOVfqNnTms3sbcen1E+KglvNCubf?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ccb4904-8923-4baf-4891-08df51bf472e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 04:30:08.4462
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rQqQC3Cm2Ju8ABpf3Zbopk6V3A3IeJfW7R/gr33gk2NiiW9771bHn45ta1SoSNayoVUOC4OQP6JQsrnrBwqYfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6541



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Friday, December 4, 2026 2:26 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; satyanarayana.k.v.p@intel.com;
> Krishnakant Jaju <kjaju@nvidia.com>; kvm@vger.kernel.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH 2/2] vfio/pci: Make the CXL DVSEC read-only
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 14:41:05 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > Capability to user visible list."), vfio-pci passes user writes to
> > every DVSEC through to the device. Before that commit DVSECs were
> > hidden.
> >
> > For a function that is CXL.cache and CXL.mem capable, the user can then=
:
> > - clear Cache_Enable or Mem_Enable in DVSEC Control,
> > - set Initiate CXL Reset or Initiate Cache Writeback and Invalidation
> >   in DVSEC Control2, which the host does not see or handle,
> > - write the DVSEC Range registers,
> > - set Config Lock, after which the host cannot change the locked
> >   registers.
> >
> > This change keeps the CXL Device DVSEC visible and makes it read-only:
> > reads return the device values and writes are dropped. The capability
> > is matched by its start, so a CXL DVSEC that directly follows another
> > DVSEC relies on the earlier patch to correctly calculate start of
> > abutting capabilities.
>=20
> "earlier patch" is only relevant to the series on the mailing list, not t=
o the
> commit once merged.
>=20
> > Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > Capability to user visible list.")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 23 +++++++++++++++++++++++
> >  include/linux/vfio_pci_core.h      |  1 +
> >  2 files changed, 24 insertions(+)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index dd0b899fbdfd..2bc0c7cbc4b7 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -1746,6 +1746,23 @@ static int vfio_ecap_init(struct
> vfio_pci_core_device *vdev)
> >       return 0;
> >  }
> >
> > +static u16 vfio_pci_cxl_dvsec(struct pci_dev *pdev) {
> > +     u16 dvsec, cap;
> > +
> > +     dvsec =3D pci_find_dvsec_capability(pdev, PCI_VENDOR_ID_CXL,
> > +                                       PCI_DVSEC_CXL_DEVICE);
> > +     if (!dvsec ||
> > +         pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CAP, &cap))
> > +             return 0;
> > +
> > +     if (!(cap & PCI_DVSEC_CXL_CACHE_CAPABLE) ||
> > +         !(cap & PCI_DVSEC_CXL_MEM_CAPABLE))
> > +             return 0;
>=20
> Have we actually checked whether type 1 or 3 expose unsafe accesses throu=
gh
> the CXL DVSEC or are we only focused on type 2?
>=20

Yes, sashiko review also pointed this. I will remove this check and make ev=
ery CXL
Device DVSEC read-only.=20

> > +
> > +     return dvsec;
> > +}
> > +
> >  /*
> >   * Nag about hardware bugs, hopefully to have vendors fix them, but at=
 least
> >   * to collect a list of dependencies for the VF INTx pin quirk below.
> > @@ -1863,6 +1880,8 @@ int vfio_config_init(struct vfio_pci_core_device
> *vdev)
> >       if (ret)
> >               goto out;
> >
> > +     vdev->cxl_dvsec =3D vfio_pci_cxl_dvsec(vdev->pdev);
> > +
>=20
> This belongs in vfio_ecap_init(), probably after we've checked for collis=
ion in
> the pci_config_map:

Okay; I will add this and also add a warning for a second CXL DVSEC.

>=20
>         if (ecap =3D=3D PCI_EXT_CAP_ID_DVSEC) {
>                 u16 cxl_dvsec =3D vfio_pci_probe_cxl_dvsec(pdev, epos);
>=20
>                 if (cxl_dvsec) {
>                         if (vdev->cxl_dvsec)
>                                 pci_warn(pdev, "Device contains multiple =
CXL DVSEC
> capabilities\n");
>=20
>                         vdev->cxl_dvsec =3D cxl_dvsec;
>                 }
>         }
>=20
> The suggested probe would unfortunately duplicate the read and check of t=
he
> DVSEC headers, but this seems like the logical place to test and add sinc=
e we've
> already got a DVSEC in hand.

Okay, agreed.
>=20
> >       return 0;
> >
> >  out:
> > @@ -1953,6 +1972,10 @@ ssize_t vfio_pci_config_rw_single(struct
> vfio_pci_core_device *vdev,
> >                               perm =3D &ecap_perms[cap_id];
> >
> >                       cap_start =3D vfio_find_cap_start(vdev, *ppos);
> > +
> > +                     if (cap_id =3D=3D PCI_EXT_CAP_ID_DVSEC &&
> > +                         cap_start =3D=3D vdev->cxl_dvsec)
> > +                             perm =3D &direct_ro_perms;
>=20
> This is basically just open coding in the rw dispatch handler what should=
 be
> done in a perm writefn.  Define a writefn for this:
>=20
> static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int=
 pos,
>                                    int count, struct perm_bits *perm,
>                                    int offset, __le32 val) {
>         if (pos - offset =3D=3D vdev->cxl_dvsec)
>                 return count;
>=20
>         return vfio_raw_config_write(vdev, pos, count, perm, offset, val)=
; }
>=20
> Set the PCI_EXT_CAP_ID_DVSEC writefn to this new function.
>=20
> >               } else {
> >                       WARN_ON(cap_id > PCI_CAP_ID_MAX);
> >

Okay, I will update accordingly.

> > diff --git a/include/linux/vfio_pci_core.h
> > b/include/linux/vfio_pci_core.h index 2f3fa2787737..dc25f737fe93
> > 100644
> > --- a/include/linux/vfio_pci_core.h
> > +++ b/include/linux/vfio_pci_core.h
> > @@ -109,6 +109,7 @@ struct vfio_pci_core_device {
> >       u8                      *pci_config_map;
> >       u8                      *vconfig;
> >       struct perm_bits        *msi_perm;
> > +     u16                     cxl_dvsec;
> >       spinlock_t              irqlock;
> >       struct mutex            igate;
> >       struct xarray           ctx;
>=20
> This adds a hole in the structure.  There's an existing gap after ioevent=
fds_nr.

Okay, I will update the variable location.

Thanks,
Manish
> Thanks,
>=20
> Alex
