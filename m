Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911907;
	b=mQzbKxhJPqRVJQcqli82Fn1r1KUd9JHPviJZY7KrdQpVwKPLEV3B+xDE7ivzNOCC96HT
	 WRoQ2ckJFgE1xJDiMtm4/hfF/zO0a9gNoarMJaJ86/JXy+8A9gOwh13UkMC3YFohUgQIA
	 JQiikn6p6A/SIEkfZBjJEZQ+NYSWJOuwhPLsQF/YlBqbZr28X6HgSg7FpsTpkf41Akzwj
	 dtmS/TPxqCqCnmOBJKF1Q4+0IkzsXZ6TN6ZzU4prvi1PHVrPP6Mf0a1hrtlgVOmm4VLkp
	 0T9G8Ui0tn2ivwyRZ5WHl8D8/HJGDUKMsaC8xm2Qo93Kzc7gW4IzMxXskWyq/LSMtTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911907;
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
	bh=LnKdgPW8PLdEsJydyF+xTb/0EUEcXxvUZCTValqQ/NY=;
	b=Nz7ZuNZv9ThA3CM6uCV8663F5n0y87Y6cafoGsmQhU6GviKYY5WNVm+wAlOftZYu0LDy
	 EwiqGFmXGqUaMlqWjq3y3OK0Hea5eRyuxrpdrgPUrHDZ7JyWfYtd+gB4WiDs97ikZRXrk
	 pSFS2qyoQv8K4qxDcoVv9cGXrTOtGHiRJdpB1zIXU58ywtwvTZr5CYNEzOEDUxFyeJfle
	 k60BXA/xytpRnFQVJiJwzvS2Qhge8NCN+AHAV3Jve+qnEjmb63KgRTusK1+CIfeoFPgO7
	 7wZC5sbDDYn4uz6MfhSvZFs1Lk59mVlljXCckdmCmUoQ+evw3HCIMzvoAUkZq/28tiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p0ErtJBv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.20
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011020.outbound.protection.outlook.com [52.101.52.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43A8606A325;
	Thu, 10 Dec 2026 14:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p0ErtJBv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZNGeJNEDYFL1nwCqSq6MO6xxkkaW+4icufhL+Xhq/ve5F2M02rS7cRqudcSiMFL5lHojhX2TjMSC+XjLW/wKa2m4mePFHA6SzlJ5mrggo2C0waIRktewJ394cFSsW2/HYR8XWAKMSJQEHBVE6TLQPd+pBgWDmSEuxUZBkoY7iv/VGZpyxkkiKjf/fejZE8SK74jYeNBDmkmdMmXX7nKNlugkeR+FFJh/J4zWAaA2Cymb68aWQ5owU6/Qhuk6+wAEcfNEA/Sd1l1jBaguVoGsN3fZzxq3Li7+GcU/sfFFgLX58OsTrdE0fx/EWlrkHvg+QliEe+ZPaV/RklBHeTRmgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LnKdgPW8PLdEsJydyF+xTb/0EUEcXxvUZCTValqQ/NY=;
 b=PT5Z6f5cOR8WJUUlNezOUjn0AaIrhu6vIIKowBwE4/2I3l0sZkKzo3CSMKIYC2AtJ+GrPtlcWg/nzPcKDlcyv5pxbJyVjkCSfVi6PO4DPl7SdxUxVEh6yVuJjhapsa5uj4bROM5y0c9zTpEBUSTboUaaduRaB7XyyGRER8dkYDq9r+CaYsuZOx4AakjNL9MB3qRV9F7Q7405OJ3T+6n4bsy47QwwTnCw+CM2hcUivVe18lJPeBMGmC3tjJgAFrYco3rxxWg2ZMceIbOan8EVJw0MsbR+EEpEiactiiEhbaWoMj72/zIwaRCw7ikCBcXq6ylVtPjeY9KL6+uaoqV5Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LnKdgPW8PLdEsJydyF+xTb/0EUEcXxvUZCTValqQ/NY=;
 b=p0ErtJBv2wE/h2KPh0wA36OrukT0L85jWdE0sX9UbX7/8R0XVQpFI8eT3+2xyIVnMeP+6KUavEu5PPOhSVmdDAzGgRmRRoZRk5FuVRZ+bOob1tlu5ba9+/iVUIOCaLc2VVISTmyFyRGdrDffSpkuobWQEzr+FT4G5kvjmnjb7Er5lXeE98aTobWk4pT5eRk4+QA2Fap0ieZLPw2RE/ZGnY+7+l4bA9Ehex6P+q3Zz5bZqqhSfDCXhlbk4UIEV7LV7l57qLKgRIk9sDdGTMW6qHD72uQij6Hiw8diHX4LcKPdM0wqdgVqcpdn0lcgGt5MEh7cA1S3hbu3XG7LJkZ5ng==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by SJ5PPFDF5E260D0.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::9a6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 14:11:40 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:11:40 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Richard Cheng <icheng@nvidia.com>
CC: "alex@shazbot.org" <alex@shazbot.org>, Ankit Agrawal <ankita@nvidia.com>,
	"satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>, Krishnakant
 Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: RE: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Thread-Topic: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Thread-Index: AQHdhX6I9o8isopQckeKF1yrOFNGDrdUbS2AgAHmM/A=
Date: Thu, 10 Dec 2026 14:11:40 +0000
Message-ID:
 <IA1PR12MB9030132A7F6D063FD22AE8ACBD542@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
 <20261206123637.1726947-2-mhonap@nvidia.com> <axkOgs7zaCEq5rZ3@MWDK4CY14F>
In-Reply-To: <axkOgs7zaCEq5rZ3@MWDK4CY14F>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|SJ5PPFDF5E260D0:EE_
x-ms-office365-filtering-correlation-id: b7d62b14-ddab-4c29-9b53-08df56c782be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261021123027099003|38070700021|261022105027099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003|11063799006|4143699003|5023799004|6133799003;
x-microsoft-antispam-message-info:
 Ofw0JHl2P+H0PNZ6wTIlDoVJRcNNybye5+LjNUm467ofBv1YGfP9e31dZDOdG9Li3A5PRNef4QG8MZU4Np0hSxtPBu9gVAgGmSuzYu5DeShW0OivrfNEoPuyhegoT2ysbz0U8wAte2v537WIjDLJBiwpcLtGrwiudWGhA8CW9ZIRIbdYi2gpfaoPYpS7H/XKreftYr1oQ4Dd0Iq8GbsVhv0+lCL0Z/CI14Yteh1sHM/201JgJzEn09/+m02BW33JUwPwxAyj/GCmoLkGoAE3s7Nk7x4RGV59ZzyUbAQTwC7S47CsWXUQpA9SNPMHVjYGp3lQjWNW0t4XX3pqwzWC0jiqrAAQ90P2is7eBoOQhEG6MMk5XXxfiaMVoJDw58eGeApMkSxpFMjmxVIuQDY8+pKYbcZJP6n1Vu4gMKE3rHoz7k2HFVq0iIHhyFIDgXDUTchRGEYbxhAIQi4aj3TnTdYQyUliD8zZmuhpjGVcoxDSZgfMjWBuhu5zNzl6U0yjUqORm0xZZH8hCiu2YJFc4svbR11sF9uPGz9VQBniIb0QSGuHQro77KBjn/cPn5i9Ux/xHQSBj7qCbygFF7jFEKWd24zI6IXeZSLIygWAw7gl1jtva9Ql7ead4TghZXrit7KPokBH+u/DN2K2f+r01DmAa9Hny5sDaI47n1bngVq1NpIQKYG1Ed12BgRnWyCW0+eySvLTji5po4QdCZmydXiQCSTuTohHl4a2wVEGnWw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261021123027099003)(38070700021)(261022105027099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003)(5023799004)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?lnra7ddCPS540ojJDQxLilMn6rvJqyjCCdpHQVGZ7xoi7wYhk+rWdO/sTUnp?=
 =?us-ascii?Q?k2fVro6ycjvB5RKfsLDMTNe/7EmKhFThLd349Ayvg8k5g+S5126WimV4iG53?=
 =?us-ascii?Q?Q4nRdxrtKf3TelvIb4FeabIF4rFN980hLVjinlutJb26FiJihop9hkitQ48H?=
 =?us-ascii?Q?/nTLxUSWUYj/vyxSHZkEBQXcwy+9W4VlQoMhNGilUZXMtZun8p3QZWYlYH6I?=
 =?us-ascii?Q?/agG1lyMNkDpoJqpXNQ3JI2kXASmrYFwgKCWkicgxsOGBLappyN2l39Kpni9?=
 =?us-ascii?Q?t+alHZuz0YDUh0B0G/bQ7cw6hwDTuoRpX2mOK9Fm1bP0hv5nqxk7DxugWp4q?=
 =?us-ascii?Q?7XcvLS+JbHckk4K6EDVsGVWgGDwqgm1ffAQLNxIVYZauo0Dp3HMzlxNrJYGI?=
 =?us-ascii?Q?Xk0bLLElLu+9oIXgC2Av425XflkzlIyiZCJxKhrRUFBHZs0uVOnGshU2uEAB?=
 =?us-ascii?Q?EBGjK2zZtPJ3FGOP3kuhfEtCak4gOTlZE+Vp9S/b0WFBDAHN03sS+DjH3r+4?=
 =?us-ascii?Q?61WsqL8/ayvv4ttpcwTfC3PGN+h6a3S6ylylF2nYO6t3cbYddM1Ati5Yh5eF?=
 =?us-ascii?Q?3YEfJualNlx20ZHJlw7X95Qm8IW6HrOT56CYvWuZ8SYBoJnQuirJmu5q06L2?=
 =?us-ascii?Q?N4OIlRVcWl2VR3Ubtgaju+4CMZ9HwGzROMVODcPsL6T3/VwdzE09xSd14RHr?=
 =?us-ascii?Q?+pBj+SfoYUklQuS+sxGi/pt2TuhA2IXIAtQ8Na0iN7CVOdE40jzWK2Jx1cNn?=
 =?us-ascii?Q?0zR1WbGeesiBvN23wuQf+ewBlOSngC6r6zAfc7zhvrU4MltnVePUdo9mtjDU?=
 =?us-ascii?Q?Um/OwMTEtoH5ypwsVkIuky417cJ/O1xgNKp1k4OeiYJ8a9L+eFqg48izGk4a?=
 =?us-ascii?Q?aaZhFf/pdoiyit1N0D/F0wBuSlDk/LNxrcKh2olPbCOrAKf+8iBXI8PQL9st?=
 =?us-ascii?Q?mifj9YGq9AzE24l2WOh4Ntfg+OiH8lsLNqaYBGVsLMginG/v9fZ0RDBGfCqV?=
 =?us-ascii?Q?Q3jEl9ii6FpXITIirWPVSlVN49HrGdcunGx2U3PetjF/Mskaqio3eDzCGD2/?=
 =?us-ascii?Q?j0r+I/YEnOwMNn8I8UEO1NWC3b5NhssWGMZK3rbjlzUPEJyh7/hN70XRfoGG?=
 =?us-ascii?Q?sxnSpuW/Htg9FSHv+1djbw+dF4650MaVhhvVcK//Om7tzsFyDxGfKVk3rAZB?=
 =?us-ascii?Q?AkeCEmFVOY3fmz3dUR7nxrq2ojsBbXoIFl2I9yp3adi22R11CvDMHfT452OZ?=
 =?us-ascii?Q?JV2yzv2ottbyYZd/ibKaQWHfeVJmCeENf8q4mzLVdtTKmypi+GsoDop7CPLw?=
 =?us-ascii?Q?kObJ+lk4OMbi549SH985jZlCRWv410TrDzobpSzfnU7jsx6pZosHT+dj7ZVq?=
 =?us-ascii?Q?mQw3jZeyX+ovmHF09nFMtqLypumwCMKDUAuwKpZyYsbcQsvXecMEsc6MMOxJ?=
 =?us-ascii?Q?D8FkBpZgyyP2sV2f0Y20T8xYCpZzai2s1rDAkVKp8pD8fFb8qISabD8PHt8Y?=
 =?us-ascii?Q?PScyWM368jIDO3zVJNDKGLfgKy1TWXJJ51Q9Xh2lqyaplcXMRwDO570TMBff?=
 =?us-ascii?Q?HVUruiiM0HoNln68co4GUPkPZAGVp/1gu6lkPAjVmGS7TiIz4gmIiTQWPfO3?=
 =?us-ascii?Q?Gg/9027s3xjAL6PnLc0FwjOvnekeLpW9Pf1rPDYHv/2gunJ7O//cfdpS/fA2?=
 =?us-ascii?Q?H9DKxS8g4DPQuFQn1xR80LXWf7P9ZdXlA1xS+ZOf6gsQo/XY?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b7d62b14-ddab-4c29-9b53-08df56c782be
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:11:40.1759
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e3gYwnVhPdmenMH4E8SL9rllp4bAetKUsUf8jTi5mlAsgBNQyKg0A0peJsM4z7OG+n47NJueZfhCoAd3viMROA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFDF5E260D0



> -----Original Message-----
> From: Richard Cheng <icheng@nvidia.com>
> Sent: Wednesday, December 9, 2026 2:33 PM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: alex@shazbot.org; Ankit Agrawal <ankita@nvidia.com>;
> satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> kvm@vger.kernel.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabili=
ties
> with the same ID
>=20
> On Sun, Dec 06, 2026 at 06:06:36PM +0800, mhonap@nvidia.com wrote:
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
> >  	return ret;
> >  }
> >
> > +/* Abutting capabilities with the same ID cannot be told apart in the
> > +map */
> >  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int
> > pos)  {
> > -	u8 cap;
> > -	int base =3D (pos >=3D PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> > -						 PCI_STD_HEADER_SIZEOF;
> > -	cap =3D vdev->pci_config_map[pos];
> > +	int loops =3D (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) /
> > +PCI_CAP_SIZEOF;
>=20
> Hi Manish,
>=20
> How about make this a macro ? e.g.
>=20
> """
> #define VFIO_PCI_CAP_MAX_LOOPS \
>         ((PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF)
> """
>=20
> The expression already appears in several places and since those constant=
s are
> spec-regulated, the max loops should be safe to be a macro.
>=20
> At least for standard CAP's case, it's a constant 48.

Okay, I will replace this with a macro.

>=20
>=20
> > +	u8 *map =3D vdev->pci_config_map;
> > +	u8 cpos =3D vdev->vconfig[PCI_CAPABILITY_LIST];
> > +	int start =3D 0;
> >
> > -	if (cap =3D=3D PCI_CAP_ID_BASIC)
> > -		return 0;
> > +	WARN_ON_ONCE(map[pos] >=3D PCI_CAP_ID_INVALID_VIRT);
> > +
> > +	while (cpos && loops--) {
> > +		if (cpos <=3D pos && cpos > start && map[cpos] =3D=3D map[pos])
> > +			start =3D cpos;
> > +		cpos =3D vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];
> > +	}
> > +
> > +	return start;
> > +}
> > +
> > +static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev,
> > +int pos) {
> > +	int loops =3D (vdev->pdev->cfg_size - PCI_CFG_SPACE_SIZE) /
> PCI_CAP_SIZEOF;
> > +	int epos =3D PCI_CFG_SPACE_SIZE, start =3D 0;
> > +	u8 *map =3D vdev->pci_config_map;
> > +
> > +	WARN_ON_ONCE(map[pos] >=3D PCI_CAP_ID_INVALID_VIRT);
> > +
> > +	while (loops-- && epos >=3D PCI_CFG_SPACE_SIZE) {
> > +		u32 header =3D le32_to_cpu(*(__le32 *)&vdev->vconfig[epos]);
> >
> > -	/* XXX Can we have to abutting capabilities of the same type? */
> > -	while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D cap)
> > -		pos--;
> > +		if (epos <=3D pos && epos > start && map[epos] =3D=3D map[pos])
> > +			start =3D epos;
> > +		epos =3D PCI_EXT_CAP_NEXT(header);
> > +	}
> >
> > -	return pos;
> > +	return start;
> >  }
> >
> >  static int vfio_msi_config_read(struct vfio_pci_core_device *vdev,
> > int pos, @@ -1594,6 +1615,9 @@ static int vfio_cap_init(struct
> vfio_pci_core_device *vdev)
> >  			continue;
> >  		}
> >
> > +		/* vfio_find_cap_start() reads the header from vconfig */
> > +		len =3D max(len, PCI_CAP_SIZEOF);
> > +
> >  		/* Sanity check, do we overlap other capabilities? */
> >  		for (i =3D 0; i < len; i++) {
> >  			if (likely(map[pos + i] =3D=3D PCI_CAP_ID_INVALID)) @@ -
> 1683,6 +1707,8
> > @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
> >  			hidden =3D true;
> >  		}
> >
> > +		len =3D max(len, PCI_CAP_SIZEOF);
> > +
> >  		for (i =3D 0; i < len; i++) {
> >  			if (likely(map[epos + i] =3D=3D PCI_CAP_ID_INVALID))
> >  				continue;
> > @@ -1931,7 +1957,7 @@ ssize_t vfio_pci_config_rw_single(struct
> vfio_pci_core_device *vdev,
> >  			else
> >  				perm =3D &ecap_perms[cap_id];
> >
> > -			cap_start =3D vfio_find_cap_start(vdev, *ppos);
> > +			cap_start =3D vfio_find_ecap_start(vdev, *ppos);
> >  		} else {
> >  			WARN_ON(cap_id > PCI_CAP_ID_MAX);
> >
> > --
> > 2.53.0
> >
> >
>=20
> Best regards,
> Richard Cheng.
