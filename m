Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525501;
	b=u7VDmFmhdHKAUAJRaJA3DYrfzOhv4rrVIfcJa0dpKPB/qO1BkUHH2gW2Mi3OTpefI7iV
	 /tIo8NT5AWbzF7cHGksJAzHhZD1XI3CXAqHn9EsOjc8hiVHQItV1VwYiPTngN8dZNbxKR
	 pRJOTV3cOMQBDIYKGnUwvPjlYchlZahiNA05bRHO6wdI/jDqnYkxWKX8lvVr3bpFTG+NS
	 r1nBIlIYcN6suH1l6OzLVjLIvZreHDXz9lcLJGJgqTDHDAH6p4iy2YCsujjJXGA/kruO8
	 tV0NRIunq51xEyJh+WU01aN8hAWc+OUv9QtnuhhmB28mWOn1B6uEnQYOpvFUUTYrJRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525501;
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
	bh=h+TFHPPGSVGIrtRBFN8Pr3m26EPsQ72hK6/Eakbbsm8=;
	b=RMRR8bNkPBV2GECwImtNuKr6ctqjdcnZ1C9/pLUlIy6P1AASUrjBP/Kwj6kp/q6OLkj2
	 VC0+j3+wG7LcbTIAMQ2jGgZQC5Qta2osUxIGD/tmkf9VgDC/lirBw9lRy8/xEUQQyoO7q
	 PBtwZFE++vNJXKs5ZbkcwI/u63PS0FeWnchKKQ6o1KJ/JKbsPlA7mqAcxDaKpTgmyNycQ
	 AaItiHbM8Rr3As38EOKGsjVwUZs/9PoSSUkh9nJoLNx2477CpDtcyuUEwozmkGbDn3PNx
	 Ae1K7E70zHCKQmTG7Zh0dAvKPhk2qigN0nFbMA4U2wj4u9aG9BCdp6EGxN7V4VRLHjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AdAqYu3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.14
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012014.outbound.protection.outlook.com [52.101.48.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C863B606A31D;
	Thu, 17 Dec 2026 16:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C863B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AdAqYu3A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HueuNWIo7LxQUxF1Lj48INrP/nuOsgDOYpZVRwqcN6UegMmmKywX0yryLUObiPUdVqKu2x194AiUQGE1OicspJ/zyBhfgbcqcl/FQeyleM3+/8i+T3VgR7QRj5i9zhNxgvLJQWbyEAihpO5ktaRqFrVP2djCeN9LJ0kiSLIQk0i0g2MsueyQscO6vMuKhFkK1uzln6e24G5SOmFpxJzeFWg8SyyOsW3m9PedtAaVIRgg4+2rU7B8QXJ1yBPW6PyyzzhhBSoPOKLKRUWVrksCDzrNZAhKvTC47KZsV2qcv9VP99r8RNOqeuFgXGBqgFi33PcTsa/RcCfQrnNLt55UgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+TFHPPGSVGIrtRBFN8Pr3m26EPsQ72hK6/Eakbbsm8=;
 b=sGypfN91xECt1ukbrlXO8g9bSvJHI+sHV4HTY632k55hmWlqtsr171UmzYlm50lDK9WU7SgfVx9VLQ5m79dWroEQsl1Bsewu6WrbmeulTm5/m9R0PMd0cVYoUyMZCZLJ8TyzBqwMWFZh+LIrDwcaXhTKb2FA+HJSrrDFHYfpvqijlTEH3NhVNmOROXjKwzS3EkC+j5CYpg23at9EeXBqwAXVdTEbE/tFXqFUxo9l5NkroSmrH92+W6yAgaoX4eBcOZsu6HJgFv7KUC4u2yya9D586z/5feO1f5hmBtzAbEo1DzWmWzZyjJBioeS6hgIAi8JQ7fedwecsSfRZaRrzng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h+TFHPPGSVGIrtRBFN8Pr3m26EPsQ72hK6/Eakbbsm8=;
 b=AdAqYu3Am6hQvMHRkJRo8bAEIiBY4WoeYKNkz9HzrlEzEnLa0HqYD75fc/KUIKdDr6CLq/pK3tYR8oLUVaqsHSGcXRLM5Wd0QYO0qCg82MZ7WtBnY0S6nFXqNm7hvYN89I4BV0KwyhwhWX2HTO1tZDkVP6XNztdxuWKbkZsCyV7lUziraQHgJFk3a+CqMdTSbf+eQI6wiLJHT0U3HnvcnX+gP0FE7T8m6sIEeLWPeL/s1jOPoXAP8CkuqO6GbB1KPK+yGgxd8K0joXYqLR3JJ19/yfiBG9UCMyQA6j/2nMj9x6mnTtCVzC0aPdzgSatoUqrLKtdWZ6/JkS2+mLWNMw==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by IA1PR12MB8286.namprd12.prod.outlook.com (2603:10b6:208:3f8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 16:38:16 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:38:13 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Richard Cheng <icheng@nvidia.com>
CC: "alex@shazbot.org" <alex@shazbot.org>, Ankit Agrawal <ankita@nvidia.com>,
	"satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>, Krishnakant
 Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: RE: [PATCH v4 3/4] vfio/pci: Fix the start of abutting capabilities
 with the same ID
Thread-Topic: [PATCH v4 3/4] vfio/pci: Fix the start of abutting capabilities
 with the same ID
Thread-Index: AQHdjQwiN28pgKsTF0qINYnUaXBQFbdfwKYAgAGu4SA=
Date: Thu, 17 Dec 2026 16:38:13 +0000
Message-ID:
 <IA1PR12MB90308DE35D5ACC0CFB0A7F7FBD5D2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
 <20261216031739.2510285-4-mhonap@nvidia.com> <ayKlTjgj3p4E2ZMf@MWDK4CY14F>
In-Reply-To: <ayKlTjgj3p4E2ZMf@MWDK4CY14F>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|IA1PR12MB8286:EE_
x-ms-office365-filtering-correlation-id: 08457c9e-1baa-4ee3-36bb-08df5c5c24f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|38070700021|10067099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|56012099006|6133799003|11063799006|5023799004|4143699003;
x-microsoft-antispam-message-info:
 NRYTXdR7qJ7V4BHM17/mfEc8EFfUqTTFlHEd8DjGvyLS0je+z9V5TYY2vG2rKfOdpq/B7ZuOTsxV7DRrZc2EGKzXPHzi1p9FIfjry/1pMUvaNZTKWmBIs4ToFhnOFeHlyoKZKGI2kjJ6sUp5x1wjv0NL8eEOvCoJeAmGdjBdQsE+zuWMmPIPhl45Cr1QcGA6uo641nKmYn1sJZYb0xjmXkdXtxSjeNSx5SoiaMC3344CesyX6OziPNECQtknS9g3Z89dYO2ipS23+RpPLMn8rob7kIzNlDy7ZWjrBT1hN1jDOFDspxvdQ0iPgqsq2hpwIRnh7Olil0DR3uLbZ5UtKGSV8hPjEifUPEMxy1IuC6nDu1xiC2zHDwk5FTEKyF7hv+3uJRNfoYTA6jht8vcPGyt6KoO/s8ZAj0sM6yPqva04UrLNmT8A8BjmlwI9en4yGM5CY4LZBtQ/3GAto1a4E7yv/JzXwwPlTBs0dzEwNQR1hsOSzs5NThHljR5Rv1WU0WB1WfEBPTAbkKhKjMTNns9Td3VHi5MzsiF3P8EizFxorG4iR/y/SJ+qcdUwAQsutRbzZaJjSQodGLIwLyQr0pyJ730QDhkv8Ss/PTlw/xqS1r2XC03ZtSpEDUKvzbU6k/OlgJSHAr4zjr0CDexEb8N3+M9ezBoEKAGQXcIxjD6/4h8XwUJWkzmwHthaORzs26hhFdC+H78ag2AAHoo1w6jWub4u0F6JEMJR7N6W6kY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(56012099006)(6133799003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?0ATAi7HOH+ZfAAzWuKKnEilEsLf8XfoHvUWckxuRAp47sJOsX+8By/oqRznF?=
 =?us-ascii?Q?aS7Hy+4+CfjmOSBzZ9g9k/uS7WHc0yXTnYuYoFJdHUSYhELf7JIaW8CjyNPS?=
 =?us-ascii?Q?iYs7cSWc7sGDmFfQ0WtHsF4koKAMYZSiVYMDD+ngJrRl3jiAWd3lzu5i3rGr?=
 =?us-ascii?Q?pvErFNHpW8wkGYYkdUHixS7HUgN9uB+cGSf3ozrGinBdRs1WYsYi9ZiND8AO?=
 =?us-ascii?Q?VE0MjC5xvbOenUYDU0H/t7LWAveYStC7jK5GmnpwyUi59MFaNByfj01+dIw8?=
 =?us-ascii?Q?XohMWQLwNwYobJYfCC1zSdYe9P8VPWeoIed44a5in0/W0ojQ4fB39+qXTEPa?=
 =?us-ascii?Q?flvN8NZArMUg+KGolrjIPGmgc6JfGJH2qg/INqFp/dHHhfp8rDiCL+UA3tKt?=
 =?us-ascii?Q?Rc0OgTewfoE3958qWAcm2j/72fEx/OytXdXoGCECJkrZHJsTX/gkOCvkNFdW?=
 =?us-ascii?Q?S9wfZFsAJ4e/z+005QUvhqPs1h4PNfPwqGaf5Q9rTL4FVU8HmMIVrXA9cNaY?=
 =?us-ascii?Q?ES0ed76aQTY7RUluCdFijI2mtXHAMqrYicqBy1+6Nm+gXfJjLwhuZ0u+sOKK?=
 =?us-ascii?Q?tnKxvwBL4eSyMtPAMNVI/bam1iFI1JyUjRVz+RnkkwBguygI7ueqt0eKPXCu?=
 =?us-ascii?Q?DbgbijQ2HxpE0YWHtIzVayl2jlnrTfcnRni0WdjkMYYSCtf8Skpr4QFBDBUT?=
 =?us-ascii?Q?GltHyKmsBvo239AgzeTk+npSiJKUXcBpt4VPCYGxXdgE7sn6oi3MJTD+X3Jv?=
 =?us-ascii?Q?uLEFZ0vIDwi+dRhtORJTxWLronKX7L9oHnIGiLSa0AC7RbGhe/VG798OLWWG?=
 =?us-ascii?Q?PoeYi4FYWhbNBj6QYtkZ7jHugqj8MiGNCpzRFCyI3Put6b4c6be7aewcfkAo?=
 =?us-ascii?Q?cON9wUPCwbAQGn1vNinN3lewf334Fz95P3v65gkvb8CuDfJmz6S3SM+GBkG8?=
 =?us-ascii?Q?+ieATFmVFBUIGYmhRNuMJYt5zyv2U3cnYdLkoTpgTbJRKQASHUuM2NChWC2/?=
 =?us-ascii?Q?kr3YyYJpFxN4VpXX1ol03aCiMZbpqA+7LYd3TxXd0r9HzuF7ivZng1adqSFX?=
 =?us-ascii?Q?7n7VtjhfqkCf0ikRMwpzlmkdMR/WPW5TqBA4Mnd7vLTo6AN/uZYGVgWJAvP5?=
 =?us-ascii?Q?9zka9YaCc9Oy+vypKxbYvcZGTmk9+8BeVfyfLPgAOqAtjbYbh9lv+7sKoCbg?=
 =?us-ascii?Q?n3aPWGPu8gOg92jlb8qVY+LaO+vHuVqFXzRYvvxfeXUWlQ4M1a4PHnCbZTSi?=
 =?us-ascii?Q?WlzxOV30l2BL8qU5CD/LUKidchRuRo0NyS5MuoEBbdyHb1S5H4ySdUHWBFKq?=
 =?us-ascii?Q?Uj+68ZQt0tUAIQlKli7znqg+TnkjGrZ9yChZ6woOmp+gj4Ps8Nc+C1n0jYiw?=
 =?us-ascii?Q?cEheT0h8E9D4YpVZ4LsVwCEGGySPZgzGGJkDCsgE8eaVM/ZV8gMfelX3ae7I?=
 =?us-ascii?Q?IIgsspg26O98o6GtPDab6oG8e+4cXiuCGXckq4VEYB5xS9xGFB5RqhVV4icK?=
 =?us-ascii?Q?dG7FRC6pqN8oBM9VuFDUOdoeSKpInhEtmz7Aqcmb5esN7En7MRBMnGVfVFbd?=
 =?us-ascii?Q?AEmdosZ85E3fKc7Gwd2UhtQzOk/ixQmvG4c/jqyb2zJpjS1xHMcwAK4bVQL4?=
 =?us-ascii?Q?4vuJJuHvfsBgxiQseW9889Vw25o1xH37y8lARa+bOq+LjE3Kh0NwAkOpZqyw?=
 =?us-ascii?Q?ECmd+bkkwIfbO8rpcGkSMe2ctOFuq/BYEelVpNBwX+/djp+6?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 08457c9e-1baa-4ee3-36bb-08df5c5c24f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 16:38:13.6206
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9dvuipaJdGWNd+P5ll4S7hmyQMq4+vsdLr9zevS2/Zo2dPi5P3DWm3flRfjrcU2zkQ82dlC4K9/eAL1bMLEHqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8286



> -----Original Message-----
> From: Richard Cheng <icheng@nvidia.com>
> Sent: Wednesday, December 16, 2026 8:25 PM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: alex@shazbot.org; Ankit Agrawal <ankita@nvidia.com>;
> satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> kvm@vger.kernel.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v4 3/4] vfio/pci: Fix the start of abutting capabilit=
ies with
> the same ID
>=20
> On Wed, Dec 16, 2026 at 08:47:37AM +0800, mhonap@nvidia.com wrote:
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
> > can include the capabilities vfio hides.
> >
> > Take the start from the capability chains in vconfig, which skip
> > hidden capabilities.
> >
>=20
> Hi Manish,
>=20
> I quickly browse through the series, major concern here is that you use v=
config
> to determine the capability start, and patch 4 use it to decide whether a=
 DVSEC
> write should be discarded or not.
>=20
> How can you guarantee the virtual capability chain can't be modified by
> userspace ? e.g. an unknown extended capability whose low ID byte aliases
> PCI_CAP_ID_INVALID_VIRT would appear to allow writes to the virtualized
> Next pointer.
>=20
> I think we should address this before introducing the dependency on the v=
irtual
> capability chain.
>=20

Hello Richard, I think one of the Sashiko finding also pointed around this.=
 I will
check the series to handle the issue you have raised.

Thanks,
Manish

> Best regards,
> Richard Cheng.
>=20
>=20
>=20
> > Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 48
> > ++++++++++++++++++++++--------
> >  1 file changed, 36 insertions(+), 12 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 1127e246b786..ab0b7c82eef7 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -31,6 +31,9 @@
> >  /* Fake capability ID for standard config space */
> >  #define PCI_CAP_ID_BASIC	0
> >
> > +#define VFIO_PCI_CAP_MAX_LOOPS	\
> > +	((PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF)
> > +
> >  #define is_bar(offset)	\
> >  	((offset >=3D PCI_BASE_ADDRESS_0 && offset < PCI_BASE_ADDRESS_5 +
> 4) || \
> >  	 (offset >=3D PCI_ROM_ADDRESS && offset < PCI_ROM_ADDRESS + 4))
> @@
> > -1129,21 +1132,42 @@ int __init vfio_pci_init_perm_bits(void)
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
> > +	int loops =3D VFIO_PCI_CAP_MAX_LOOPS;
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
> >
> > -	/* XXX Can we have to abutting capabilities of the same type? */
> > -	while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D cap)
> > -		pos--;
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
> > +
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
> > int pos, @@ -1563,7 +1587,7 @@ static int vfio_cap_init(struct
> vfio_pci_core_device *vdev)
> >  	prev =3D &vdev->vconfig[PCI_CAPABILITY_LIST];
> >
> >  	/* We can bound our loop, capabilities are dword aligned */
> > -	loops =3D (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) /
> PCI_CAP_SIZEOF;
> > +	loops =3D VFIO_PCI_CAP_MAX_LOOPS;
> >  	while (pos && loops--) {
> >  		u8 next;
> >  		int i, len =3D 0;
> > @@ -1942,7 +1966,7 @@ ssize_t vfio_pci_config_rw_single(struct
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
