Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911913;
	b=nbZ8aoS+GaExXAq4JZeUnzGMvqzKNC82jngnnzYw/jw+94DuwqQ3W9r8TzVcjc+uGNlm
	 YPKxbg3nESv+CSlJEv6GqhvbISLri2Muk3xAYCBZHdsFwX19SMRqRXUQcxyZMM2JdWwNn
	 sKfv57/5wTCDcjq1Vk8+WnQfX4R6AWX011LhqCmH1GWLOI1vBGUAuly5d6l2FEAHCNgvs
	 SMgy4VH1i5iKFPsNG6iz6FYIjShIGbcK05CplZXmfN6VkNDn+aBBE3FYwAvOdIqr3Q/Re
	 1ul/NWJ2mYH3FIx7Uf/Uui2g/emaGA7XCDxASSdYWzTeidi0Eki1pSRfbENOl7Dc2qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911913;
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
	bh=SuEdr0wBKJQDRPN3iBS2ftM0W2U4e4lMf+4p15PCwxM=;
	b=hBh6EBGCHlNKDTaxPa6w4Db4mOdqtlkD1/M5BveWxRzFrwyOOstGarbnYvyHwtrILMAL
	 MwZki0nAAQpZXI7b4Zv4hrZvrUJ8SpYFTDPxHtKHjxdIGte2o0ywzunpqr2M+/f6/AYNl
	 fAw4YhQ3dlotVMC/wyfCVNjq2BZro5xW9noRBMEqGMgxDrsetIQ2bJRIlwDG65ODSua+w
	 vFDqElSCEcDN7iiCf9zUnxrA51sS0xAwASyci2bB6DK+kaKPOG2AvdioL12AV/J2DcvQG
	 K3m9JJ8nev8itDR/Y19HrMjSTUaVX/Q5gvbMR5QsvRT9aIKPAmsAhmVNPKm5erBUr6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DGdxti2R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.9
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011009.outbound.protection.outlook.com [52.101.57.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD6E606A31D;
	Thu, 10 Dec 2026 14:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DGdxti2R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gCvJbovkDqpqRYARrUqXtCSEE8sySw6Tebpl4YpU5b7ZVAobrkMoN1ckvvQPp+8+Ei/mpiGgZFn1ZoXZxFMhMLa1+dJqTOuAyyfWzHDTLzW5v/TCWeLJr6HBICNrYo+UY3fjZGvqNbOpx54MpOOvwQmaOIhLMZrTZilo6HNwhljbgGq/jXXhPkGXk+UJnnsFARqDa0kYuIy774NAELNg0TxRXbbNkGvf0UxoRQGQyZB5eEhMzeb0icCOO1TGmgbXiILERhvX/BhXPZ2PJkmMDWqVK9rZGFu4MfgH7J50HNGm+6mTjZc1dDfisMZS39gJjMJDEHCn10GCBRYyFXQcKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SuEdr0wBKJQDRPN3iBS2ftM0W2U4e4lMf+4p15PCwxM=;
 b=nBSfbkf/xeeDXQA9i9gm98+qZ1YOTdtgl3YTfYl5HZfrn5IYtjVrXo954/YFIAy1RclpjBFWz7mvNY9GRj5Wb6g8+R+ccS2uVPL0dzpTGo4UZS7QPR3YYsAcDbS+O7vjVFgPdN9TzI8p7dTUDNwE8Vcf0GhLCjeGUJJ07eFakUsC1Sgw5oW0z/4KQkVhFQ3y7F10zxVYUxOEuCKWknhwOwFlfFgXp/mnitnDnr5clXfdN9gCKQT+PgiCHGOpDOi7IqLLhRge6css/O/P1XhS77bRoQwLx/EV69r1kKpvHls2OgjiUvsjfaU/UtON73HcNZzgJbP+mDEyp3wh7J3QPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SuEdr0wBKJQDRPN3iBS2ftM0W2U4e4lMf+4p15PCwxM=;
 b=DGdxti2RhAdDF8h2dQn5SJ4A9TCNqEz8vDFYSsNl1xuFXSddaTMFxdu1SNud5BAgfpeHMHH3WOxaidsZ9jSvjk94NLQli4LXzAFdtWFIYd+59a2Ipeeo46csUrSbwIVsBPNpOSsKWBvSSUaCJF6hiDVxjhMBqKfNNLfdFFgiEn+IYCnLiFy5q2j3fT005IEXwoTpPG+Zel+Ag3oGvjeWYDbHmLDtH4lrvIdKV4VQJ3i6A+wmo/VnYtmZKusgOIiL/Vx/htLnQs5MZNlgCOXJK0HOxby26wV5EoyyrzebUbosFrHl50mzb73i1JMiMfQ4oMaiepUJEUNx0cxMCCxu0Q==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by SJ5PPFDF5E260D0.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::9a6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 14:11:48 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:11:48 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, "satyanarayana.k.v.p@intel.com"
	<satyanarayana.k.v.p@intel.com>, Krishnakant Jaju <kjaju@nvidia.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Thread-Topic: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Thread-Index: AQHdhX6LOMyv+xCDZUC1svB7AD9S+LdTujmAgAKZhdA=
Date: Thu, 10 Dec 2026 14:11:48 +0000
Message-ID:
 <IA1PR12MB9030C62D2D865C49FA3A6472BD542@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
	<20261206123637.1726947-3-mhonap@nvidia.com>
 <20261208152227.09903963@shazbot.org>
In-Reply-To: <20261208152227.09903963@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|SJ5PPFDF5E260D0:EE_
x-ms-office365-filtering-correlation-id: bc7baad6-ced4-4f81-d3a7-08df56c787c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261021123027099003|38070700021|261022105027099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 ji945koE5N9yBhRSZeFK4817YFMbUmEngFmaYsSEPbMkcU4cEDvS/oa2bYoObN74fKLFCpgLPozoBHZOixx9dNAny87JSgpw3+WnfBrAaZWHNXGtEoaKrz9XmkJaLel+6RSArmL1kulda9xzZneqNr3HTMuJmCZWICyRp0hpc0TRFEceZt5LMpycieIQs65pW8avn0JJ0P3HvvRnOvT8xr23ZjzLK63aKpxjO1CjhqHqlnIIx0CTInSaBEgYO+L9HZ0GEjwg8D+TQt2ufbwxcLlaJJ8CcIHlg2C/Oatl3RYX7XVA+UV56ZMTZeE0C1Lulnysu/lI15k9l0n+EEX8LZe0ADd65e83GSVayDHMJpspbC502bUrTbh373AXsFR6QKsWvhKbkSQnH3+pCbXY/lm2MQ40YKOTO32HcEkR8jDwP0Yi/9dX6XqrtMy/uL4F79zpB/SceGc0XfO3j3HXRvy41ZvTTEvP6/U/AnD5mEsi6QNPV/vDmanHNgHSdyS+6tQ2z83+btga+O/JroOYkSPdchYaRriMzupY8jOWNl1FKZIuNgW7a71o0KasnV7k31glhRZKYrsYky5Jz072IWafJqftLIUz2kcbVBI4kt1u+YwHRXSPHVZnl3oYkfadoNQtW25V5207Uoj8ka3lVaQpf5P7rTyVBkHkqRxT3wDnnNsUrCGhG0ZfLLawxtg8nBLp9wIuAwaZd6kez3Bx7vhfedjLzWz10LBz6/J/Vlg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261021123027099003)(38070700021)(261022105027099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nFriYLP4riOa2H0tiYHOACvWiCGGRViJP7ydMLrSoY4mlfirPfxu2K+LHB7Y?=
 =?us-ascii?Q?/Bnukxi2t8Fon35LM9ppzW9FMwVkyNNGqcEMqDScy/W1f0qvL91fLe75ErxN?=
 =?us-ascii?Q?xvXqUb0ip+phqv3GnEeIp1SUCkqMyCY9+VewjbrgnRrf05SaEAePuJoYpStj?=
 =?us-ascii?Q?/IrA1j2/7DAiG4pH5oGQ3AbWbcY73sD4zsXrc32ip0a/MllYPX+98d5nd2OR?=
 =?us-ascii?Q?3LXPah/6NinsLeSPXaVfAjiCkOHoi9+MC7PpJtTpeECuPHMxHHL107iwjRGU?=
 =?us-ascii?Q?q1VWdDMMotrt3QI0LKHmEnshoXzOViffFPTJbrlShDBvtHGQ3d6GAniBPLy7?=
 =?us-ascii?Q?44KqCGkRLuCdH5VCL8um2HF0In8cofR5yTw3LFNldW659aRRpEQ2b6DV6j7c?=
 =?us-ascii?Q?GCsaofNyaSq/wFJeZ7WbyzacKOpMtgCsrs11luoB8nRwLIlwAyeqBxjNtqa0?=
 =?us-ascii?Q?p3WtGImlpr7HZ/iVJ5Q2OW0O89mpouhmFSJZlbIhFzPcf+HH8sXafKio0Plk?=
 =?us-ascii?Q?SBMnmaZtzt/rK6hAuVq1yrNzw0qvmZOxxNoMCI9UuDoB0BN7C7AXTZOjvXOS?=
 =?us-ascii?Q?p2yEuPxX1C6UOTthKOkOFn4UF+HVpxNo8cpj1FNa6ksiuPddbDWzv6KkSHpz?=
 =?us-ascii?Q?L9DCrwy3ROTTNU0AKY5ZDT/9ePmGExnQRnMUQb/p8bOFssqZlOgiCapXHhwe?=
 =?us-ascii?Q?vcEhty88lNeLkD1UQmL6uQ0vCHQAmA97s7kJXyYq2XFSaKwk4qzmmZ+wiVJB?=
 =?us-ascii?Q?tu2l2YYddplKgGblFVbvURysBAPqXvAPKDnqBQukTBPBfhHy+VjC/HWEyRsI?=
 =?us-ascii?Q?XpXomI2r3alqEK12tnvtr3IiHEiOE+Iv+ctLbI+vVwf2FC0WIW5izvfeXzG2?=
 =?us-ascii?Q?ZaPcsplqIoM3oWyvSwSew8xfCSle/BW24kkmqG0j7lHSmbgm7DdLh7XSMan2?=
 =?us-ascii?Q?reR71F9wwA5OB1YF63UqbBeb/XJb+NB/fFNQnbGJNMnZvUx+9bK5YqGK+Cax?=
 =?us-ascii?Q?1Dw/6HSCRyQHObW1SjBnjbZpqb7ttW0Xkr5WBXtNt7wg6yxdndz0G/sijq0M?=
 =?us-ascii?Q?qnd7W3y0kYoQesJBY7dWeG8Dw0a6QS8zs5TXFapHtcfhfb+gZx2AjobIHyXg?=
 =?us-ascii?Q?4QdkPx0+OxSGfSJbYfKngvaQHVJ8skmIXaCFI77VtCnoiwSjVtyVnNh67JJm?=
 =?us-ascii?Q?v9IFzX7Hy60lFfZekaLgL5SyZPGZZhtfpqSlQpcZV/UKz+s5qh8QdswgGoEO?=
 =?us-ascii?Q?zBAy55nM+3nqsuL99ZZoP5QHJ/iccvKJCuITT+qoOSS44TzMt+F1+LvFSykI?=
 =?us-ascii?Q?ISDxnfZENzXduc/4CbJ4vPfBWctSG+3iwb8uBEjs9bw14Esjqf885DhTxQhK?=
 =?us-ascii?Q?zOy31NBxpEZV0yVcBfOaeX5uZjB2zdkSAQDAHdqsKq0WJ2Xku5sfYulQldAY?=
 =?us-ascii?Q?vXNTp5ubd5ITDDNeYsXmOsT9Qkj6uMRt4PEBdVsBvKifksQbVY1/GkGUJSkA?=
 =?us-ascii?Q?1pV+txGMdLt45Vc0oYxJlNhVRdD8FGKD5HWaLyks+uBpZ4sGD8y9iBFoSrIC?=
 =?us-ascii?Q?lgHwe6P8TUY2lI8jZG4Q/HyGiaQi6eF7BSlRX1Mi/0w7W2xR0Wk0zjEp//9y?=
 =?us-ascii?Q?wd79X9WUGkSByU/CsNiBxQhoh6vT9ZracCjF4VSz6ubScN3ddDtIQ16j72Dk?=
 =?us-ascii?Q?2Xl67kZIlkJVK3r9jbCNSm9UQmT9OrfIJCVdiMGY0lvywBaL?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bc7baad6-ced4-4f81-d3a7-08df56c787c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:11:48.5603
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bOuTsUJnKQo3dPuUC7SNpRoGAnpgzroY474TVr9m8RNsfnYFVRcemT/YRzuffNfsEgYrRQy0vxgurD0Iv0yvCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFDF5E260D0



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Wednesday, December 9, 2026 3:52 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; satyanarayana.k.v.p@intel.com;
> Krishnakant Jaju <kjaju@nvidia.com>; kvm@vger.kernel.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:06:37 +0530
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
> > vfio-pci gives the user no CXL.cache or CXL.mem resources. Drop writes
> > to every DVSEC with the CXL vendor ID in the DVSEC writefn. Map at
> > least up to the vendor ID of a DVSEC that reports a shorter length, so
> > that the vendor ID is in vconfig. Reads still return the device values.
> >
> > Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > Capability to user visible list.")
> > Cc: Ankit Agrawal <ankita@nvidia.com>
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 24 +++++++++++++++++++++++-
> >  1 file changed, 23 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 7eb174b6d5fc..44494b33ebab 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -283,6 +283,24 @@ static int vfio_raw_config_write(struct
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
> > +      * Writes to CXL DVSECs can disable CXL.mem or CXL.cache, start a=
 CXL
> > +      * Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3); vfio-pci does n=
ot
> > +      * track this.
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
> >                               int offset, __le32 *val) @@ -1121,7
> > +1139,7 @@ int __init vfio_pci_init_perm_bits(void)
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
> >               vfio_pci_uninit_perm_bits(); @@ -1709,6 +1727,10 @@
> > static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
> >
> >               len =3D max(len, PCI_CAP_SIZEOF);
> >
> > +             /* vfio_dvsec_config_write() reads the vendor ID from vco=
nfig */
> > +             if ((u8)ecap =3D=3D PCI_EXT_CAP_ID_DVSEC)
> > +                     len =3D max(len, PCI_DVSEC_HEADER1 + 2);
> > +
>=20
> This should be in the PCI_EXT_CAP_ID_DVSEC case of vfio_ext_cap_len(),
> where we could generically impose a minimum size covering HEADER2.
> This chunk could actually be folded into patch 1 as part of auditing the =
length
> sources derived from the device.

Okay. for v3, vfio_ext_cap_len() will return at least PCI_DVSEC_HEADER2 + 2
for every DVSEC. I will move this into patch 1 and keep this patch only for=
 write fn.

>=20
> In general for the comments like the one immediately above, think about h=
ow
> it reads two years from now when you don't have the implicit dependencies
> between the DVSEC write function, the vendor ID, and the vconfig all acti=
ve in
> your brain.  The previous comment has a good foundation, but could also g=
o
> on to be explicit that as a result, we're dropping writes.  Thanks,

Okay, I will add comment in writefn and remove the comment in ecap_init.

>=20
> Alex
>=20
> >               for (i =3D 0; i < len; i++) {
> >                       if (likely(map[epos + i] =3D=3D PCI_CAP_ID_INVALI=
D))
> >                               continue;

