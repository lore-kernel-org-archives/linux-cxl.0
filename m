Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911903;
	b=hMXTpjR0Stfr2MCm0eG/tTUQapnVC3XRMYcPQZiNUQrr4BGE+DDRcsX5g9bnLHuI09Oz
	 i8CMM9qaEoIZA0bdJzgO2eI2i3hipMFt9K2es+TXIf43snN5ND7qS5drS+GCzTvBuOjyO
	 lX9bolG/G/ooGKzyw9kzAoMbPQUy5ffSod57S38T6Tp3mXeOkGT8KBCPYEksN939o2ZfT
	 k4RB5XmN2t4p4vUjRXSIKDbupN2rXxPFVhOVMVlvHYmD3jIrWv74h7+yO5ywbvvi5JhoC
	 kN9HfZwU8O9fKWG33pLiAKKvrSne0Tawq+b3OeYVCTZvZIbBvQeeQJ3PRtjla8JWqFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911903;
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
	bh=OSkGf3aJY/7CKwbGd65vCu9Y+pAHRyJKezOXMVI6eZQ=;
	b=BfEWdITKdUAaCouJMxfimMF0PAoVCRF8gKz0JjEL3YWxmg4eTwIycXzSYMyY34VwX0yH
	 mpnVqei14GuvzoOMB+5yjcLIiNErJk+c7GMKa+p7O+6PuuNsRFJdT0IzuFXBGiIOrejIZ
	 R56Nt1zq+3ltiZvQE1ApcOH2u8bKCapxjV6zPxMBoLyu7iSISqiQa5AtkwmcwSVOT/uMM
	 r/lxcLyDiTY0nMbTesfqDi2B4qYao+bGXDWG+eGo2QmTkcFCc7dRWCgUAVYMS9D4FOT+t
	 O9jSx0h7XPW8PC57b2d80ijwx/onmOWi6X5ZOTxd9OFJpbYZUVe3D4rpVH6mPayJqWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pnhLRdn4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BDE606A31A;
	Thu, 10 Dec 2026 14:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pnhLRdn4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GqM3zGyCIAqI7rwNPzbNnEU7RK6E1lc4m5BNKAgGSGslJsopIlt0od1zAArJIZrDOH/Jl/vAhD2ZU48C1lINuzZKVm8UbsKT4NNb8XuMNCCv+kGELghjn6+Lm4HOwrdPQRoX/we8329zsqv2HWaGlHT8/KNgnofJOmj/NfhuYGZP90eeHZoLnI93FkUeayr4QNrt8L9GSWogYGYYtoB1Ykk//RE78DVfAMLc6/DHWf5gokV6vEGzj2fPCAlbubYfdLjheC9uYgayIo8sqR2w/J8ZJANktly+XB2VrDYAPI65F6Dv5ZVg9DKLNjZp7n72RrGtJHjX0+ZdyIaJbftxEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OSkGf3aJY/7CKwbGd65vCu9Y+pAHRyJKezOXMVI6eZQ=;
 b=sjIOIcpgeUj7lunbmFN0J0fkm+rM+wzqVJtvC7YUP3g/rUHnqNOrwQ9pZijXZWTVaDLSXjQOcThXYemyfbFXsZznln5DLcJB8vtdpo6gyqMH316Yo8EsVC9H4GROZHl8yY6GaYYIDuQh+FwYvl4HHbDSpocdiqa+CI33j2ULXQ77Een0CgLjOsriMaCqCweRXXf4QvWau9oxZaXiMmV1++1W7XkTFnuE9MQz2kETOzlstwNZIJrSKspO+uJf2wM2sRtgOzkQsdbghXlDjQtEV2CoL3PiE6hLkczbZYqPwAJfKKpO02YzB8AKsT4fLuyMFLpuRtZRfBG3fMf4rLS7mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OSkGf3aJY/7CKwbGd65vCu9Y+pAHRyJKezOXMVI6eZQ=;
 b=pnhLRdn4IaYkNot18Xc4H93NE+s/yWcrruZNY1EvKIO0Nf5BViTjq1FFVzuMnXebwaLFsfC0rpdP7yPDBWklh14JMhYoAvb9/TEB3nOGLUdbTIs4N8gjzlciWjdRufx5G/hzViIcM3mHa0yqRav9SjibgcQlnocYm4qYq5y6k5Yj+6je0NjgD1wF9lCY+DAchzG+Fztzy+X36zpPCTeP6NsBTD/BhcsJf4Li2iu4zQgLHG0C1Dt+Ny8+x4bLojM5o8CTLk5/1RtfdVOsoI7d8hgkD3YwMcwsscuEpwrxShM8Guyyhme957r944nbvIXol4X0ei6E+0xp914Mfv3Cmw==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by SJ5PPFDF5E260D0.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::9a6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 14:11:34 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:11:34 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, "satyanarayana.k.v.p@intel.com"
	<satyanarayana.k.v.p@intel.com>, Krishnakant Jaju <kjaju@nvidia.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Thread-Topic: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Thread-Index: AQHdhX6I9o8isopQckeKF1yrOFNGDrdTulIAgAI0eVA=
Date: Thu, 10 Dec 2026 14:11:33 +0000
Message-ID:
 <IA1PR12MB903018FF91BDAD8DC59A7B72BD542@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
	<20261206123637.1726947-2-mhonap@nvidia.com>
 <20261208152248.6b148970@shazbot.org>
In-Reply-To: <20261208152248.6b148970@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|SJ5PPFDF5E260D0:EE_
x-ms-office365-filtering-correlation-id: 59a4efda-8ed8-430d-053d-08df56c77f07
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261021123027099003|38070700021|261022105027099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|18002099003|22082099003|11063799006|4143699003|5023799004|6133799003;
x-microsoft-antispam-message-info:
 mf4GX3ZYGRKX2tq3HIbWkrUff8eSyjs8691Ps3PppjOyQzEiA20C0sYulvEyiht47JNMCC+4cznpcBWa4uZDpjrzC/dbEfl9+hjehME1Z1EWBP+PCf5tA+qLkMhnrBZ3oPV77BNN7M9AFppva0fh71nMMK2hIcsFZvlfc0GGXvp5SCdwy8EVj7UJUKBMkQISbI97lNbRbaCvbS7npNpt/0d8oJkLpdEcsoy1rqGnOwVeDVVBwX9QYGemQ6LXj1rhU44v0+ozS9EH7rq1lB5pZAJn8z/Ab3X4MINuqgyCDkd7wNUDj2K0TGCIgwvmB722q2wciS/Bpru87fcU9Jd+y0zJE3bG90gQh9i7qOXFKnM84QhDW8QWdBIpEHSatN55qMW1+HPyeEfF+AXfNMaBJFDYNpH99I/juIl0T54q3K4XoK9IVMEwcO1taRPihxRRprWx0lSz+JdSecTLeOPAw66hfBH4XqU/fb6UXlAPAZSs8cdmOisAEF9uETQmAAYNqDrhfXsdqi6ZfTfnuEVKltry9GFxwxU7rqykXZ5Y2/VVmOj1rTutlg83SWTvlf6MUxwHCkEBl+zVHysV1oQkddLrSjaq/9gqhlFv7vnPz9ADRD0fOEkIlxYMf/1R3JBn9V6qGculGAfMF8orgMZ+Sk3Lo5O6ehBI1o5K39eMPBI48p9M9dnbrqg/padzoC4yBApF47+a8WJ4OJ+4xweir3IXkL/49VuL0b3UrroDdkw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261021123027099003)(38070700021)(261022105027099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003)(5023799004)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?KIC5uSCrGOBNohms2hXpE5yRb7i4yS0b99O+L5wvPx/cuo3wK6jzwmxgFV/h?=
 =?us-ascii?Q?kKskjwgcfWo3bPtNqU52Er+r8fLMVvUH4gt2mSH7m5lqZxqDinSODcczyNp3?=
 =?us-ascii?Q?cWOnrcC+dNA/q9cZcAyjSTOayskTWDGeQXIhQAtj7/AkivsV/muEON68UzSu?=
 =?us-ascii?Q?TmoN4gkEnOCaIP/ndDlVTH3ypPiC5kXrAikDiSeb1Ob50cYFg4AX47U1LMwB?=
 =?us-ascii?Q?ZF/4em9n8sKdGhqCcW4q82LFYje1AKuG+GllQGirxkB/49i3lXFLkH+4vtOK?=
 =?us-ascii?Q?gU6eOMqHV++nw6NkWNhiZGMNEuiDVcDSi4btWLvHHmG/ThIP9rPS1oW4JqH3?=
 =?us-ascii?Q?Wcj07E6j6dzaYqcpkubQtwZ3XeXe2xSKi7aGOzI5fJ4zk6Dma8Y1cCx5/5/K?=
 =?us-ascii?Q?Ix6Ryba0JWpMsef3vLPE4PwZsA+nYASdJGMvLtZNe4qVKfLj8cMHSqvP2JXC?=
 =?us-ascii?Q?Yank4Stj1A5wwNerWKYRj7IlZS8fWxgxV67cPuocbyR0jR75qVBiacY800De?=
 =?us-ascii?Q?FdLuJApMRnmf09XnYyMQH/ZFIRW74pZYT6oYNB45EqRF3wE7PuMqoKXBqzLT?=
 =?us-ascii?Q?W38xUzFwLynBHn2RS4xddvTxgRkAgVd7arBuMVWGG658A0t+NDJlzuJll79E?=
 =?us-ascii?Q?V7g0Pble0Epdhywltkg/jWDYtSkqbaioI7Fckmd9KBs2kJLb5HFLIJ81yaMD?=
 =?us-ascii?Q?JRHSv5Ytgje8SCShXfjzeHIjd79nL41nBPKmyCoAH0hWJinayDZMAGhseFti?=
 =?us-ascii?Q?+W7BX57v6FLpgYCeBY550hXzxFDKFEbjyw/bW6MHDamZAZAPw9sooYR1vgu5?=
 =?us-ascii?Q?Gd6obqP5nEissXtos3RYTmT5Jacwf36K3wn6jcVBp0y1mESEpYpeISeVqyiV?=
 =?us-ascii?Q?uzrWsP/S5o0sOf4owzx/4Ju3rqU/tJkz+lvoRBGUOP+uKmW9jbz/n7SF1BzJ?=
 =?us-ascii?Q?45+D48e4IDKBTQN5qpbW790UPShECQ4GF0ObF9jCs7q7RAtjx1uEdlmQ4bQF?=
 =?us-ascii?Q?WD3YIQApXqeJ63KNsNGawcdcaDUm3K4o4ZoEl2n0hQ20zz8zMkT3ZqxJ+8hu?=
 =?us-ascii?Q?k0+mfZ+a4GnlWetsLTgOjvtVk/N2EOLQmOLgCFiOxlvO2CPzmNU2etV6F4dw?=
 =?us-ascii?Q?LwwrPy7mHtIWG6H/sIHVDAYRA/Mp+pFYIM3MUcDZ07RDa+Re/cvWoyG5ZLv+?=
 =?us-ascii?Q?ZN+hBARRef9Gvw/MQfa4ng3FvE9UhU8CMY3Bw4RiiUAmyTTj+sqfZXbU+Cwl?=
 =?us-ascii?Q?zFUfEySWxfkQ1EnqiD1pvxO8DFouvETxNUJbmvIZpkTSCkuOgZklMqMfj3gU?=
 =?us-ascii?Q?08M03sqAevL140sgO/YGbj+ivz6uHAgG2AMSngWOHIhtw3c3SaRcr0CwBgvb?=
 =?us-ascii?Q?TnVi0JB348uyTzTcjoZMscX9MEr0oW+hVs8frEAPQjEiyzK8K+tnP9N+AZEI?=
 =?us-ascii?Q?7TnMHJtx8d/zds1o3pbeebSqOW4659S5ESOL64uxnE62v3qeEV3nYDKKQ96e?=
 =?us-ascii?Q?2vQkx212jGOBPhejtJu8oLmJScvS9BWS9803StWUtKLgrujzGSXr/VQm1vSx?=
 =?us-ascii?Q?wAhpQ4Gyl52yYEJ5GOEzJO1ZJqXYnmmrcYOOJcXQ8z/PfUpijXI0V3xpf4GW?=
 =?us-ascii?Q?t7ery0VSRe88MCUPWhycU0JpgmtVXeLpMQk6C+tRyNJ7CjUZonuP3wjGTHuj?=
 =?us-ascii?Q?5rWvS4Yt7IOCmcAPWRm1g/Eoll/l+hgivp1pZO7u1+vsP3xT?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 59a4efda-8ed8-430d-053d-08df56c77f07
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:11:33.9183
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0FDwuFqJlX/cNX0jfSNScvBtTEae6pUdUTTyhmDwaSerlAatewGAo28TAlvrY40SABRZVKHrMgGEovdZBWf0kA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFDF5E260D0



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Wednesday, December 9, 2026 3:53 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; satyanarayana.k.v.p@intel.com;
> Krishnakant Jaju <kjaju@nvidia.com>; kvm@vger.kernel.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabili=
ties
> with the same ID
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:06:36 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_find_cap_start() walks back through pci_config_map while the
> > bytes hold the same capability ID. For two capabilities with the same
> > ID back to back, such as two DVSECs or two Vendor-Specific
> > capabilities (PCI_CAP_ID_VNDR), it returns the start of the first one
> > for an offset in the second. The header of the second one is then at a
> > non-zero offset, and vfio_direct_config_read() returns its ID and Next
> > pointer from the device instead of vconfig. The user leaves the
> > virtualized capability chain there and follows the physical one, which
> > includes the capabilities vfio hides.
> >
> > Take the start from the capability chains in vconfig, which skip
> > hidden capabilities as pci_config_map does. Map at least a full header
> > for a capability that reports a shorter length, so that the chain in
> > vconfig is complete.
> >
> > Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 48
> > +++++++++++++++++++++++-------
> >  1 file changed, 37 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 9914f3ac69ae..7eb174b6d5fc 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -1129,21 +1129,42 @@ int __init vfio_pci_init_perm_bits(void)
> >       return ret;
> >  }
> >
> > +/* Abutting capabilities with the same ID cannot be told apart in the
> > +map */
> >  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int
> > pos)  {
> > -     u8 cap;
> > -     int base =3D (pos >=3D PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> > -                                              PCI_STD_HEADER_SIZEOF;
> > -     cap =3D vdev->pci_config_map[pos];
> > +     int loops =3D (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) /
> PCI_CAP_SIZEOF;
> > +     u8 *map =3D vdev->pci_config_map;
> > +     u8 cpos =3D vdev->vconfig[PCI_CAPABILITY_LIST];
> > +     int start =3D 0;
> >
> > -     if (cap =3D=3D PCI_CAP_ID_BASIC)
> > -             return 0;
> > +     WARN_ON_ONCE(map[pos] >=3D PCI_CAP_ID_INVALID_VIRT);
> > +
> > +     while (cpos && loops--) {
> > +             if (cpos <=3D pos && cpos > start && map[cpos] =3D=3D map=
[pos])
> > +                     start =3D cpos;
> > +             cpos =3D vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];
> > +     }
> > +
> > +     return start;
> > +}
> > +
> > +static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev,
> > +int pos) {
> > +     int loops =3D (vdev->pdev->cfg_size - PCI_CFG_SPACE_SIZE) /
> PCI_CAP_SIZEOF;
> > +     int epos =3D PCI_CFG_SPACE_SIZE, start =3D 0;
> > +     u8 *map =3D vdev->pci_config_map;
> > +
> > +     WARN_ON_ONCE(map[pos] >=3D PCI_CAP_ID_INVALID_VIRT);
> > +
> > +     while (loops-- && epos >=3D PCI_CFG_SPACE_SIZE) {
> > +             u32 header =3D le32_to_cpu(*(__le32
> > + *)&vdev->vconfig[epos]);
> >
> > -     /* XXX Can we have to abutting capabilities of the same type? */
> > -     while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D =
cap)
> > -             pos--;
> > +             if (epos <=3D pos && epos > start && map[epos] =3D=3D map=
[pos])
> > +                     start =3D epos;
> > +             epos =3D PCI_EXT_CAP_NEXT(header);
> > +     }
> >
> > -     return pos;
> > +     return start;
> >  }
> >
> >  static int vfio_msi_config_read(struct vfio_pci_core_device *vdev,
> > int pos, @@ -1594,6 +1615,9 @@ static int vfio_cap_init(struct
> vfio_pci_core_device *vdev)
> >                       continue;
> >               }
> >
> > +             /* vfio_find_cap_start() reads the header from vconfig */
> > +             len =3D max(len, PCI_CAP_SIZEOF);
> > +
>=20
> My best guess is that this comment is trying to describe that the capabil=
ity ID
> and next field need to be filled in vconfig in order to have a valid capa=
bility
> chain to walk in vconfig.  However, it's conflating the dword alignment
> requirement of the capability with the minimum size of a capability.  It'=
s
> entirely possible that the capability is only word length and the second =
word
> should be accessed as unassigned config space rather than fall within the
> capability mapping.
>=20
> I don't think we have any examples where that could be a regression, but
> that's in part due to the virtue that capabilities that describe their ow=
n length
> happen to have writefns that allow full access, the same as an unassigned
> offset would.
>=20
> The more accurate map representation is to make sure the length is at lea=
st a
> word, but I think that's probably better done by auditing the sources whe=
re
> length is read from the device to enforce a minimum size, rather than a b=
lanket
> catch-all here.

Yes, that was my intent. I will remove the catch-all length used here.

>=20
> >               /* Sanity check, do we overlap other capabilities? */
> >               for (i =3D 0; i < len; i++) {
> >                       if (likely(map[pos + i] =3D=3D PCI_CAP_ID_INVALID=
))
> > @@ -1683,6 +1707,8 @@ static int vfio_ecap_init(struct
> vfio_pci_core_device *vdev)
> >                       hidden =3D true;
> >               }
> >
> > +             len =3D max(len, PCI_CAP_SIZEOF);
> > +
>=20
> For the same reason, we should audit where we read the length from the
> device and enforce a minimum rather than apply a catch-all.  Extended
> capabilities do of course have a dword minimum.  Thanks,
>=20

I see three lengths are coming from the device: the Vendor-Specific capabil=
ity
length byte, PCI_VNDR_HEADER_LEN() and PCI_DVSEC_HEADER1_LEN(). The
other lengths based on LLM review seem to come from the tables or are compu=
ted
from fields with a fixed floor that already covers the header.

In v3, I will adjust vfio_cap_len() so that it returns:
- at least a word for PCI_CAP_ID_VNDR, the ID and Next bytes
- at least a dword for PCI_EXT_CAP_ID_VNDR
- at least up to Header 2 for PCI_EXT_CAP_ID_DVSEC

This series has also two Sashiko reviews:
- For an unknown ID ending in 0x23, the DVSEC writefn reads unfilled vconfi=
g
bytes; for an ID ending in 0xfe, the user can rewrite the vconfig header th=
at
vfio_find_ecap_start() walks. For v3 I will map the placeholder with a fixe=
d
value above PCI_EXT_CAP_ID_MAX, so vfio_pci_config_rw_single() uses
direct_ro_perms for it.

- map and vconfig are cfg_size bytes, but neither vfio_cap_init() nor
vfio_ecap_init() checks a capability's end against it, so a reported length
can run past both. I will add a size check and treat capabilities that run
past the config space as having length 0.

Thanks,
Manish

> Alex
>=20
> >               for (i =3D 0; i < len; i++) {
> >                       if (likely(map[epos + i] =3D=3D PCI_CAP_ID_INVALI=
D))
> >                               continue; @@ -1931,7 +1957,7 @@ ssize_t
> > vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
> >                       else
> >                               perm =3D &ecap_perms[cap_id];
> >
> > -                     cap_start =3D vfio_find_cap_start(vdev, *ppos);
> > +                     cap_start =3D vfio_find_ecap_start(vdev, *ppos);
> >               } else {
> >                       WARN_ON(cap_id > PCI_CAP_ID_MAX);
> >

