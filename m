Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525398;
	b=oPOdudrWEiJoPsfykgKzFvwFlW8skRNGMP6UQ5EENMfGNdPTglr6zdIuPW/GHzxTff4j
	 Iv8gdZq4/TKDVbd6qP6uuGONxF0Kkyw5qcR6UYl0r2m1m7rYVzD6M+IFc6NgeY/QOm0Cz
	 XF7J41zYyJZhaQkPmk6bzPnDwDc6cV4YlIaHX70Nm3M8jVnQtW54pgZXirBiWyWZZmvQB
	 jNLTFxWjMkkM8j0oiIBn1/1TaXksy/bvPuFY86d90IT+K7EGX4tSTtkWf3e8H7W36Erpo
	 z5e4JFYiO156OSR7wnKAGJ35Phi9b7LiuDku9Wm3mtlZZe24T6AdUF3c2i0NTzSN4Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525398;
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
	bh=mby0MOzsAzCrCxfZpSWLeEQl7XpM42Wmdwp6oP1pM7E=;
	b=w4AMU0lAFYpl9PtvTXuWTGwlBBeL9PeGff/iydQfL6+xwV6NIXS8T1jsk7/vV8TmlSYn
	 2cTPOHEbjYWXc8klvdBEzuVWO0nNMBdZmKGAu41bw7e71X0W1x7j5OCbodzS52KbHHCbW
	 w4dgm9fGvoriZsYDn9kVjxmHXNYwU7ZRVbViA6vjzfbtAsCg+557bI7fA72adK0srSJ6z
	 jNIC6Mf6CmXbTGYG8zmC+8+vfvrj1LQMZtVwFJfAUTEjm2k3LoN/X1xK9hZLbd6UprAFC
	 ZpzcnRSyLF4UgFZ79gfYdNtFtGhRe/3zfnOyMVIQ/aOfJY8AILD9PO3wRrA+OdzZ6Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=azqNnmBO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.46
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010046.outbound.protection.outlook.com [52.101.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5751606A323;
	Thu, 17 Dec 2026 16:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5751606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=azqNnmBO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rdd9AwLOQHTprnSQXT6O0t+vbg2/9rCZEi9tWFKLEZtv+YLR159T/rzf0c+iPnqfs0JmVpr7mAEi4wD0/EuS2zt1cZtxv7qYhHqFEMYk3Gn4xF+MF+/7E5f+EWtqlqjri0AYw145ZXS9xQI/mCQvtbYKXVtiCwH7AodK4ZEgZ+83SrMsk02VlWL8rBdoijkVQlJSjTqo3VyC/+85BUpMZ1Tiw12AwRWDVl62vWE+5FYsgVGNqa4HlyTddXDnHG1TpKPask94IpGa+3LCuOtvOjviPqek46VTUuGPwNPlsOYfvT+eOB3lA09XQyLeWlH0PpUzm9ydd+2mySSSMePKow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mby0MOzsAzCrCxfZpSWLeEQl7XpM42Wmdwp6oP1pM7E=;
 b=dVJUe15hy02N07gtOw0hzSWspOd2ILhUHhOkgj2M3T/1KbkrXUyF6wc9wDPrAVCZFuXEcVxej6ew44JnnjKacTPWUO/Cch7tAWVLsjHR4+z3VtLav8PUPSxH64cuLd0UjB6KAXVK4uakk1vabSKNd7bd8FhvPuKQqsASwVyNdzAUT5kged+MsZB3KDUfXXQF5x6pVEdEFKqW5w+t16sv5fLLpJJHYkVK7RFWyE78mdTcYQKaCyXuySapl3mDhzQYqv2qYRrNlCN75kB3caoQC+VoEeBERJYk1MmG5/TjtDW1iVFyay1hAt1N5T4AmZsPv0UK29CcC56lq6ZTKGxIaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mby0MOzsAzCrCxfZpSWLeEQl7XpM42Wmdwp6oP1pM7E=;
 b=azqNnmBOv33petU2WGGACZaXd/mS/0hDED4bQPl5PRElqPjoqNUeO9ygGFkq+u+Q19AStfMqnaqJHUVuwLY5pdzFKUOaQbY4weyYvqXR0A5glE29RoOTQ+vDNwAB1peqfCtR+a1fZNnfPPXECxfIsQatJrgcLKQwvuhyWpe++tQAQZphEW5baAp9MqSITYygXzCpd2MVXf3Kkx68wflBuNQgSu3BuJJOB+G5QtuVvyP1vafoGhcYh1xXXzWZaTDUqOZIbDmcAfH/Klqw9kxjuqLncdfFbqxcVzSDfeD9zgZWGoVRJXWpTBuMLI8cxVxukwiyX90rRz42emBjfOQnSw==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by IA1PR12MB8286.namprd12.prod.outlook.com (2603:10b6:208:3f8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 16:36:31 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:36:31 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
	"satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>, Krishnakant
 Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: RE: [PATCH v4 1/4] vfio/pci: Fix capabilities extending past config
 space
Thread-Topic: [PATCH v4 1/4] vfio/pci: Fix capabilities extending past config
 space
Thread-Index: AQHdjQwgwkKKy+di3U2EC6ZD18+yDrdfzoqAgAGgWvA=
Date: Thu, 17 Dec 2026 16:36:30 +0000
Message-ID:
 <IA1PR12MB90300FB6653AB0C88699C8CFBD5D2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
	<20261216031739.2510285-2-mhonap@nvidia.com>
 <20261216084421.1c8050ef@shazbot.org>
In-Reply-To: <20261216084421.1c8050ef@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|IA1PR12MB8286:EE_
x-ms-office365-filtering-correlation-id: b18d5ddf-905a-4fdb-ab15-08df5c5be7a4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|38070700021|10067099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|56012099006|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 qzkooEKaCO3pEVvFK11lYTSQQhJRyDcRyz/n7/VOIvD+cmCek8wa2b5zdFdOIa/Z0yujUbRU0Eu93rpWQjCZneOnL6e6nG4qG6Z+64quu+s8Y2CAH5r0iiwMXic9VxWQ884d13v1seDo1TuryRvcFcr8TJEaQ7nwaKtVtLBSnWfGO4GIMO2OOYRijE9o7MIkFbKOoXP43VOPRDkhXutHXRq8IKRu9S9KdYVlV7v13HSZT33xC9ENX9cs1bll+0lZsGtZ7nBZrBhEMBDHmLTiKgI27Z+G3l33MEBxcQd4YUsi6/oR3YXzl1vIR+gBSbTJD6EMnsWlETyZtGMvc0v/i5wDof1VQH0M6mjbFXUX9kyI/KIQuRhi9L1y6UtJEZUIy+/r0LesqHIIILhrtCZcI17E/NrMGgh1QAh5GZcdSmTBC9p7zJ9EiEVmTIXU+rKk3Zr7FJRylYufRf0ZRWgJhb0Mrawh2M/Lh/wyi4Vh5OF0beUybbmjmTUqXEtYNCRXJvlrA/duC3BF9cqzB3iDWc+Xv7mJU++sml7Pyu61MSTfhUoVArJ/+woB6G3rqmne4INyWDLJh4UMVeV1uCO7XKU6JtrkOv+qzssldu0Nbiuhlryk3x8o14FB332bdGPvvOvCB7e8JodLIleDwNCW67BxqmvR8dDKVvrSvIecAaRmdTSbzNfsQk4qIMjOtGRhNXySvJJ/GdEGLRc/SryJEBvspA3zRaTq42bXrA5E/9A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(56012099006)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Ame1QhGQTUFFHlOUk2g/AHdUzSjqzPZxNVh+LZNZESoXB9/4cyiFE4529U7q?=
 =?us-ascii?Q?I5aMSomsAl+LXG6e5uT3v0Pk6AEiyNUjlAvPZEppLpRXmS+Y/EUxQ+DE6eqn?=
 =?us-ascii?Q?jxY8OEYBGB3zDT/QH4d3CPFkJrePMt+c5Qk9O99eR1HQ9l4OYeVG/8T09vrm?=
 =?us-ascii?Q?+BKvLBdHAe8xX89vE3DslR7YnIjh5+RQiqu3t5H/IhYf879NCcDC9+xrbVH4?=
 =?us-ascii?Q?N1NIb7ZLFQXy7mhgdObpY7eMsPjC0JJC+8wiomlpskAje1/Fvx2NzyByJauG?=
 =?us-ascii?Q?F0zbnrzi0D+E72CkxuZKRg70ZMDinhAAl/F8QoPFFTnKJsqLKB4FffdWSC4G?=
 =?us-ascii?Q?+jnca8Ar2mnsUfk5mIAo88dREoWwTE83zz40elxTuPkmWbdxiA8b383BSAm6?=
 =?us-ascii?Q?Wf2FTbuBNs+0u/b9OUgvYn5Ej4IBCDJA+02WAp8blrUvNj/vyRGwwBnbRGee?=
 =?us-ascii?Q?wC3MLEZQOgk9omuN1JbmimctpcRtFBUb+JSvr6rz8/wO9U7OOu1OJt4yLJws?=
 =?us-ascii?Q?iMdkFZ7BC2AN2/o3ujgRhDzjhdqCNUcPsbD2vO/GcUYRdSoX+qSImZcxZUS7?=
 =?us-ascii?Q?y2Ypf9NBWuvOsRXZBNCM5Ao4qZhPRv6UAHD5AZg9U187mhxedrEZFyRSmPyl?=
 =?us-ascii?Q?WMC2f3C5BpouE0JCemGc5+PnQB2UcqAtlHtNblnENGLPk6/POsVU6JljLSyL?=
 =?us-ascii?Q?VsJxsAu4DDQhwZeztIc/MNhEjEem6wEpCiNi3agsjGGf9jk/raUqvk+SBj6w?=
 =?us-ascii?Q?7Hx5nPywa5W5EFl+OpR81EQCZJybSnX24w/eR2tsazOmUWHfKg4ImkGfbVbL?=
 =?us-ascii?Q?o0oNnm405DRzqV6jZDblYNCezeft5NKdObY89lfXbhSySXxuyD6yw/dyDnrE?=
 =?us-ascii?Q?AKtcTK5oD5PH9HIO5zOj3CMhP5RBsmmvUK6k7byVG40PgpVMbqX9lijbyWUG?=
 =?us-ascii?Q?sUGDN6zBp9yQoJZOJO7pRFEH0+QzxtIp+QznqED7KCQWlQEvbwMhAtiingE7?=
 =?us-ascii?Q?EqT+wZWxBxFTQRU12NR44wqBQQcDH57utaBqtXWN4OcS4m4pbXb4T5bEvHg3?=
 =?us-ascii?Q?INQLn7LprWno/K9JUpKyxVVTjE0FDcnvx7VeY1p5D2aqF2I6yZQOGwihOPgJ?=
 =?us-ascii?Q?FCBY7gncYSgbUQUZ8Qxdsvt+QJFyP9QZzHumwjU000yLXvJMQDVIqXmV4HPH?=
 =?us-ascii?Q?F/ERcPlstZx02CfqFlLOVP+jTR0MOQxhsaBftzjFDxM01D4NBslQiFpORt6g?=
 =?us-ascii?Q?OlBRpFv7HKJp54CKDKEkbKU/4vkFvhlVi3C7wPDo/H7plNhosrjNh2EZgTGb?=
 =?us-ascii?Q?MtQFYvRuLXYOMzqxDyAdox7IZpwqQTb6oWqRcYRfv4cHNn9N7AFJh5oeS2yX?=
 =?us-ascii?Q?jpSKoWsW3BU2vicAt2/OFLXXtCgkj8QdYY772oMtfjPK523MAaecJ8e84DED?=
 =?us-ascii?Q?nDbuoQeOvLZdx+T1Ae1SHKBRDoIqLE8EIbRoqyvf1LZgJ18JPbwFCYQ9o1fm?=
 =?us-ascii?Q?sowaih8Z8jVVhWGbHGZIaPImx3x6zu1+V43Eu6e1Vibo3G7+GuPQq+Zd4mVd?=
 =?us-ascii?Q?nESt7Mv6QMCeydQRDVEXE7PwavnIP0xlBrI3n7clPgDHKnhm2ZnJNYOnYv6F?=
 =?us-ascii?Q?ESCZddY+ZXkVrLsdITyutfk3TwQFAhJoVF5CnZ7owx8G9QBWIJP+/3tvd7jc?=
 =?us-ascii?Q?yMVKpHlv+jdUn67/CD3JJFAeDxRLz2G7bgawvHT5sfJOoRYO?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b18d5ddf-905a-4fdb-ab15-08df5c5be7a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 16:36:30.6959
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iAoPqpVPKOrBqSQ/PVxW6aIWm3ojWqihyWb8kUnoUTh/fXbCvFuMOP/PadtehyK2aPTnNCr4Q1rSE/ULJhfiiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8286



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Wednesday, December 16, 2026 9:14 PM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; Richard Cheng <icheng@nvidia.com>;
> satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> kvm@vger.kernel.org; linux-cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v4 1/4] vfio/pci: Fix capabilities extending past con=
fig
> space
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 16 Dec 2026 08:47:35 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_cap_init() and vfio_ecap_init() take the length of a capability
> > from pci_cap_length/pci_ext_cap_length or from the device. They do not
> > check it against the size of config space. pci_config_map and vconfig
> > are pdev->cfg_size bytes long. For a capability that runs past the
> > end, the memset() of the map and vfio_fill_vconfig_bytes() write past
> > the end of both. quirk_citrine() and quirk_nfp6000() set cfg_size
> > below the offsets that capability pointers can reach.
> >
> > Truncate the length at the end of config space. For the standard list
> > the end is at most PCI_CFG_SPACE_SIZE. A capability that starts at or
> > past the end gets length 0, and vfio hides it like any other
> > capability without a length.
> >
> > Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 9914f3ac69ae..34d8d617e0cc 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -1538,6 +1538,7 @@ static int vfio_cap_init(struct
> > vfio_pci_core_device *vdev)  {
> >       struct pci_dev *pdev =3D vdev->pdev;
> >       u8 *map =3D vdev->pci_config_map;
> > +     int end =3D min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
> >       u16 status;
> >       u8 pos, *prev, cap;
> >       int loops, ret, caps =3D 0;
> > @@ -1586,6 +1587,9 @@ static int vfio_cap_init(struct vfio_pci_core_dev=
ice
> *vdev)
> >                       }
> >               }
> >
> > +             if (pos + len > end)
> > +                     len =3D max(end - pos, 0);
> > +
>=20
> It's too late in the cycle for patches with the number of sashiko issues =
reported
> on this series.  Additionally this usage of max() is absurd, it's testing=
 exactly the
> condition max() is meant to encompass and then effectively negates one of=
 the
> operands with zero.
>=20
> This is now 7.6 material.  Thanks,

Hello Alex, I will reassess the implementation for fixing these config spac=
e issues
to handle the Sashiko finding correctly. I will address these in next versi=
on.

Thanks,
Manish
>=20
> Alex
>=20
> >               if (!len) {
> >                       pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func_=
_,
> >                               cap, pos); @@ -1663,6 +1667,9 @@ static
> > int vfio_ecap_init(struct vfio_pci_core_device *vdev)
> >                       }
> >               }
> >
> > +             if (epos + len > pdev->cfg_size)
> > +                     len =3D max(pdev->cfg_size - epos, 0);
> > +
> >               if (!len) {
> >                       pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
> >                               __func__, ecap, epos);

