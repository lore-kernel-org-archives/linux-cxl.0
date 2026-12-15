Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334570;
	b=j1aH+CpRvmkmzgT2eDHtn8fk0ZE6uNtPydSkK2lusZheGO72kZHDyZcBhHwbhsfgs5vJ
	 PPZOCjd0YlgqFM08tuUO0xiEeTXiKdoMGx7qlqSF9yAQPS4PVIHqSsebb65Zy0dsAlqP1
	 7tk5Ym3JyptgO9MOlPUgV41XX73P5FL44EijzWtzJP6XeTxr8piq9vQ0vjhra5veSpH5o
	 aa9O8HjO8/hgWuTfQCKH3sDA/uWq1rrgSMR2IVD2a2IkExIwUlPkoclFhWFXv4ZU0piKh
	 t6wIrzyyKQ835TasiU0b3vSw/wVKWhYXpeZI5a5nP4GLY9W8NJZH5tHEjWplaqzJ7TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334570;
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
	bh=NLDuSatRCZBm/ae1fqxCpwccgonKGC2xOQJjOwJFeT8=;
	b=w0aFEZk6bkmmHZldBBYdftKYZgsqjK1J0ZiYHZOxFw6xHTe0WxxCquwT+vDDisYehOhu
	 xCbSrYB+s+N5/vHHL/8aih+S1ONFQ0raCDEGYIWC8QJV/TLw60vyF2usCJ6n146fz1ELx
	 +6hMY3lRoYlEdcXAO5ABMgiQZIdXz3qgwFUU3SxA7XzMFmWqT+wFLdbafhsP5xdvWNkot
	 DhVgtuB2ua/vRiUVSu4qfx/8yE65yvsAIsj36k9TM3a0pir9Dg3a/K19olarErydh1CIS
	 Rj7qfyK5dnltgTKqOeYOImZnkAC6MKIfYkjKlJyzuDTporMb5YcMGICd8ye/ni9kKOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IhlASpEc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.67
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010067.outbound.protection.outlook.com [52.101.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66063606A31D;
	Tue, 15 Dec 2026 11:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66063606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IhlASpEc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W5rBlJmYZkRqk56yzqUAjAhhjREcNJ+AIDQlmE0C0G8K8u63ewQuxU3X9v+XT/oiYOjs+lHMK3i8J/C3F/ubgcRYRkjMCF5zKEQYJyZRik1O4/kVpTr2fjGmz4HOOTF5Yk4ejWypYfscfuB4Vz8SGtM2mGnLqwYB7pXL/r+1zL+zp4zhuPgSc60wuVYEa18NSgFQyHAjupmx1JAY6w+DDz7Udin5uURh1Yy/xuw1X6hOW9MbIDf/WnItwgMIjJ+urzTucRDHjbHBI/Cvk3ijkOjNjtOrhJwL6rgscVy5+UK1wPYNZ6HjalA+ENxBRx+/lUa5784DF28Bk95WRG5Ktg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NLDuSatRCZBm/ae1fqxCpwccgonKGC2xOQJjOwJFeT8=;
 b=C4zX5rVdSa4hR5F69vgXhpbZ+uJ0b+8mWluq/KKvTXqpnuyLaFd/dxmru2GqcE+E+LPVo5pVZ0rlDElIabTNjkTrP4gS/XVYma4xn2+5EA9nquGAlpiollBKL23FoomCwSxXBrSlND1Zxp+Z+XIFkJNgMmNi+UyL58XbV06mBBKnghxXinKFZtoIDp8LlLwpH22fsZd2y5Be6g705PfBg7H+7URagRpLHiQU59xOtHBDSFAgB6prSg7aelBFwWEZOptrPu+NbolugOUDGK8dUwN96rUmHdDAXtu0wOPuvP4czdfVOYBVna3H1J/oOEP/GN5rbal7bF+CX/pyyu0yyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NLDuSatRCZBm/ae1fqxCpwccgonKGC2xOQJjOwJFeT8=;
 b=IhlASpEcV+YWBwzItbKFy7YQ0+BrGZEOfnrkWZoYYpJMFF5cNrvxvx4u3/tTLGVbuX9cHyDVlk2kOmHx8211hzro0zMCu7rZyOVG4KsV0zo0Ce2UBQ9QDZvuMDc9KUQpGku+hMhIrkW+/We0C4Hjxhu9+MzF1EJBFI0RkSvPBteC26XjNKHJ28c1ThSYQH9NQFODDWsezJKz8T9OXi5fiPu985D78v2DAME+veHhIoJX4lkwMoZRD2KU+ZCt9t5EfWbEsvZRJZ/MJpkWSgSj++nr1I5D+M8XU53P2pdTaEBJ+Qzm6nYOTJRnDFeya00uG7JFeQGuRErHcQjaCr4hmg==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by MW6PR12MB8757.namprd12.prod.outlook.com (2603:10b6:303:239::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:36:04 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:36:04 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Ankit Agrawal <ankita@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
	"satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>, Krishnakant
 Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: RE: [PATCH v3 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Thread-Topic: [PATCH v3 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Thread-Index: AQHdiwJUzwThKWvxEkGEQkI1EGcjYbddIC0AgADVsOA=
Date: Tue, 15 Dec 2026 11:36:04 +0000
Message-ID:
 <IA1PR12MB90303AC7342BE21875B510A6BD5F2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261213130236.3683937-1-mhonap@nvidia.com>
	<20261213130236.3683937-2-mhonap@nvidia.com>
 <20261214153310.5e08dec3@shazbot.org>
In-Reply-To: <20261214153310.5e08dec3@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|MW6PR12MB8757:EE_
x-ms-office365-filtering-correlation-id: 46950044-77e5-4c56-0fb9-08df5a9f9a26
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 cQ39gBR3KQAHpfv2XoqbYDE5jqgnips8Ph+qp6WQeqneQ98KPy2TDwLcp5qsAgblMSAAkfY94tJQoq67+uXMd/7fFk0Jq7OdHVhlqzYF3nsxtu9m+rLQGh/LnsoU8VKSeFp4gOvMF8V9aRF32RN8z6Cr2HfpHICQ9ZtIMISooW09/IbescC/dNMHObDslR0g2oSjc9rKx23IIsq2JdvfqJk7J4H2OWr3zMYJt7ZP4fJuzMLLNxXIpCnZ6MvbOtlDim0WWc54b3ga+wpi0IilWzF+GvS5yW7wrgExPtdAsr60qTrE9qtXerwznvMoR4EB6FIyJHGVMpdxfYfO2ZY5qMjQRGvXTfOURtaptUi3mkvRU8MDRvFFfHaYsEhDbrxhmOBJiyiJNHp5DNf/u0hLYnp9Ehp4JNZsuBwmW/YkswBnuoNU8fR48X0h0r5VcvfRUa2O6a8TAIkgN9ypHpjqvLVaAfUaqAcLtdv9scXREPV+O3vpt04sE9lXD2vhHGx5aGiWW+c/2DmVss7vhaszo6bo6LwX1yva5rD12q1bb2soJqSc6T2Tp2XhRYTyPwyP3W4fHiOn3XTGibLnICd1PKK0R8hduG6QZx/WoQsdQZczLblrc2CoXoGxGnNT+jjNVKGelq3C4JW090ABeYm/GEztviHUDLN6+jZAQ5vHVY+n561oK9l4AJeG2aa6N2+7whHT0SkSF2XMxDz5U0pNHG5+IDYhQ53qR5z6z+gezmc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?hhqwa+z60L9mrbQWGN8i9QwFjR20Jb0lKVEhwkOP3+uvnnzzWqT/Ui2pR4de?=
 =?us-ascii?Q?WzydAQz72qVKocNI4fd5bisqpT2GbhdwOJRwqvwl0GujtxqIsCWV81bwbvoq?=
 =?us-ascii?Q?eVBL8h8N1a2S9fToEwpKToLRa8JsYEwd883puq9ZXel7A6W0K9j/NivCLeGx?=
 =?us-ascii?Q?EDC82iVc7GZhiO/A/w9C5Dl/L/K0r8Y4mYyykxxqsemzOKoY5nrW24fzlmr4?=
 =?us-ascii?Q?kfcvF8e1llkMGP0UaNxuw/rLbpflkt+4SQD3kN+C1j9HKP1ylSIOwEJGp2M3?=
 =?us-ascii?Q?hmhlJWlCGBSTNqxI6mc29XQ700RmzE2TT41+VtEBh3iPnH3FJwearBylteZe?=
 =?us-ascii?Q?TbmufYzCoAWTJTSRcMqWxJjxxOjGarjKisnVoqKbrlYEpjxvAUMhWuXiG7Oy?=
 =?us-ascii?Q?4kBVyyrz92XQ+t+sCNUYp94UhUc88KlMRBygbrpDgiWvmqVR1boUAruALwAu?=
 =?us-ascii?Q?UMgMf76XkJ+RCeOKuYXj3D2RsuQR3yQNv+ZXG4mAgF1F9EONcNO2BaYulRHl?=
 =?us-ascii?Q?FZROlKsGHBjiKCvo8+FFuv0350zUIvxx31KQd5PWZDyv9qk2zzv2jSFvbAeL?=
 =?us-ascii?Q?P3LcSmBO3qc1WxoIKtVCf6MsQEeL6N+S2qP/LoZVO5vkamL7p+A19l4bRWxt?=
 =?us-ascii?Q?MNzf0XSFQ4aMO9lQoIM9bGtBfHEG0kv9/uMPwLHs/qrGBJrlHzzWpfAKK07s?=
 =?us-ascii?Q?TZsr2C3dfXXKO4fJzmT8CTJDUD4XOVW2n0gmxdK53mLrhu2TySoUSM1g32cu?=
 =?us-ascii?Q?5d10LS4Xh/scMr3ea1ePH+eM+sWvYcK9PCb8dMB4kSlEIML8Q+C4kT/5MjIo?=
 =?us-ascii?Q?rn48YipbiIDq9f34922k6u6wZ6rUndDQUpYPzXaxjYNbG+IDQj6U0Sp/qmHM?=
 =?us-ascii?Q?9deeCfXa2LY/Z7GZ7yLfKzyrOY2aioyRBy5ey7kUfO86eIkQt+wNTkiqAfDz?=
 =?us-ascii?Q?AzDpFExHU+6NcR3KqEfhaUjUsC8KU/biwYqxoA4qVMY7rMTzz8DqbXyJ7XjN?=
 =?us-ascii?Q?iBHHc1shPRYlLqdAIDjx+iYPYvXvcdoQ3qytFVwDMIUnHc9p9DuKs/r4CmgY?=
 =?us-ascii?Q?hgj+TIJ1FRN37YckJoigLF7IA9WV29elSy1/VVmOA4lV34CY0NQBmloCusp6?=
 =?us-ascii?Q?xsNQUPXFft/RiJqX2E5syyXpXqaHx9DNrW2bBwN+7CiLQ5Pc278c3lQ/Fgmq?=
 =?us-ascii?Q?44juS8Xy0qwpEXkWYCoI3eb7Q7zTgWdMAVx9nVOl9BCYyGJi0avopix1mycQ?=
 =?us-ascii?Q?ObnkzBG0flU9yVAvOtFZSAXx1V1MbJZ+AbwWV6p4AyXtEl2K3pl1+PQt6gJj?=
 =?us-ascii?Q?+PBi6E/nkFuHvE78TpA6G1rA+HgDijNE/r9M7nnBa81fxkJC2Yrd5okD2Uy0?=
 =?us-ascii?Q?xUGkk5Dk0ugwCSVhG9AP9KkKwvuY2JMXP5uJdS1iR5XVyG7U1OuU5Pu9VRvi?=
 =?us-ascii?Q?FPf2qJFf2OqzwoZlr92A2vbC/zvEIvYWjqactim2rG693ZIgwbhVovL0nq05?=
 =?us-ascii?Q?xJ18lMsHFY6OWiIxB+3sXygMa3ClKYI3CZ1Z7yT1zcfM+PtjT2uoywWkp0EZ?=
 =?us-ascii?Q?PYr28PPVKUQh3Y7e3YW6rNCxKCtrIFBCQu7pREgl8SdFQC5Iw4AUj6fDgXNF?=
 =?us-ascii?Q?EgN7V4P27Ac10POx+EgGFvUT/VVqesichvXRwQBWDoQXGSEa4LgzWopjXVBQ?=
 =?us-ascii?Q?x8Q9wMYXP4Dwf3bqtiJmjYu2OXfWKvX9R98mutICGdLeTHFP?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 46950044-77e5-4c56-0fb9-08df5a9f9a26
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:36:04.1542
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: m9f10WVUWl8r9HOU6YZY5VCReECLv7vJTI1OzmA7bQsNz+qZMIaxMNBhzWt+aF7nLS5hOMx70dh31n95lVPRqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8757



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Tuesday, December 15, 2026 4:03 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: Ankit Agrawal <ankita@nvidia.com>; Richard Cheng <icheng@nvidia.com>;
> satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> kvm@vger.kernel.org; linux-cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v3 1/2] vfio/pci: Find the start of abutting capabili=
ties with
> the same ID
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 13 Dec 2026 18:32:34 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_find_cap_start() walks back through pci_config_map to determine
> > the start of a capability. For two capabilities with the same ID back
> > to back such as two DVSECs or two Vendor-Specific capabilities
> > (PCI_CAP_ID_VNDR), it returns the start of the first one for an offset
> > in the second. The header of the second one is then at a non-zero
> > offset, and vfio_direct_config_read() returns its Next pointer from
> > the device instead of vconfig. The user then follows the physical
> > capability chain, which can include the capabilities vfio hides.
> >
> > Mark each capability start in a bitmap while vfio_[cap|ecap]_init fill
> > the map. The start of an offset is then the last mark at or below it.
> > A Next pointer with bits 1:0 set can put two of these capabilities in
> > one dword, so vfio_pci_cap_remaining_dword() also ends an access at a
> > mark.
> >
> > A capability that overlaps an earlier one clears the marks it covers.
> > The bytes of the earlier capability past the end of the later one
> > would then take the later start and index the permission table of
> > their own ID past its end. Map them as PCI_CAP_ID_INVALID_VIRT, so
> > that vfio serves them from vconfig.
>=20
> I don't like this bitmap idea at all.  The cover letter says it protects =
against a
> malformed list or user write.  We have protections against a malformed li=
st.
> We have a loop counter and we have bounds checks.  Besides, we're walking
> the capability lists in PCI-core and building the capability lists, so we=
 need
> robustness regardless.  If we're missing a check, add the check.
>=20
> As for the user writing into the list, we have protections against that. =
 The ID is
> read from the device and the register is defined as read-only.  The next =
pointer
> is virtualized in software.  If there's a gap in that, fix the gap, don't=
 invent a
> parallel mechanism to track capability start markers.
>=20
> A bitmap of config space is another 512 bytes of bloat, for maybe a coupl=
e
> handfuls of bits set, on an access that's not a performance path.

Understood. Sorry for the churn. I will change this back to the chain walk=
=20
as done in v2 for standard and extended capabilities.

>=20
> > vfio_direct_config_read returns the ID and next bytes for a capability
> > from vconfig. vconfig holds these bytes only where the map covers them.
> > Three capability lengths come from the device with no minimum. Map at
> > least:
> > - a word for the Vendor-Specific Capability,
> > - a dword for the Vendor-Specific Extended Capability,
> > - the header up to Header 2 for a DVSEC.
> >
> > Sashiko review and code analysis show that with these minimums, a
> > capability at the end of config space can run past pci_config_map and
> > vconfig. Hide a capability that runs past config space.
>=20
> Nak, it should only be truncated.
>=20
> > Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
>=20
> The patch title doesn't suggest a fix and it's rather hard to pick them o=
ut from
> the commit log.  I think we're fixing:
>=20
>  - Back-to-back capabilities with the same ID - though I'd prefer the
>    chain walk mechanism.
>=20
>  - Setting minimums for capabilities where the length is read from
>    config space.
>=20
>  - Truncating (not hiding) capabilities that extend the capability range.
>=20
> Those clearly map to three separate patches.
>=20

Okay, agreed. I will move these changes to one patch each:

vfio/pci: Fix capabilities extending past config space
vfio/pci: Fix short capability lengths read from the device
vfio/pci: Fix the start of abutting capabilities with the same ID=20

> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_config.c | 78 +++++++++++++++++++++++-------
> >  include/linux/vfio_pci_core.h      |  1 +
> >  2 files changed, 61 insertions(+), 18 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > b/drivers/vfio/pci/vfio_pci_config.c
> > index 9914f3ac69ae..3cdcf3c9f516 100644
> > --- a/drivers/vfio/pci/vfio_pci_config.c
> > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > @@ -20,6 +20,7 @@
> >   * must be negotiated with the underlying OS.
> >   */
> >
> > +#include <linux/bitmap.h>
> >  #include <linux/fs.h>
> >  #include <linux/pci.h>
> >  #include <linux/uaccess.h>
> > @@ -1131,19 +1132,10 @@ int __init vfio_pci_init_perm_bits(void)
> >
> >  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int
> > pos)  {
> > -     u8 cap;
> > -     int base =3D (pos >=3D PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> > -                                              PCI_STD_HEADER_SIZEOF;
> > -     cap =3D vdev->pci_config_map[pos];
> > -
> > -     if (cap =3D=3D PCI_CAP_ID_BASIC)
> > +     if (vdev->pci_config_map[pos] =3D=3D PCI_CAP_ID_BASIC)
> >               return 0;
> >
> > -     /* XXX Can we have to abutting capabilities of the same type? */
> > -     while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D =
cap)
> > -             pos--;
> > -
> > -     return pos;
> > +     return find_last_bit(vdev->pci_config_cap_starts, pos + 1);
> >  }
> >
> >  static int vfio_msi_config_read(struct vfio_pci_core_device *vdev,
> > int pos, @@ -1353,7 +1345,7 @@ static int vfio_cap_len(struct
> vfio_pci_core_device *vdev, u8 cap, u8 pos)
> >               if (ret)
> >                       return pcibios_err_to_errno(ret);
> >
> > -             return byte;
>=20
>                 /* enforce minimum cap length for sizes read from device =
*/
>=20

Okay, I will add this comment to all the three places where this is changed=
.

> > +             return max_t(int, byte, PCI_CAP_FLAGS);
> >       case PCI_CAP_ID_EXP:
> >               if (pdev->cfg_size > PCI_CFG_SPACE_SIZE) {
> >                       /* Test for extended capabilities */ @@ -1410,7
> > +1402,7 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vde=
v,
> u16 ecap, u16 epo
> >               if (ret)
> >                       return pcibios_err_to_errno(ret);
> >
> > -             return PCI_VNDR_HEADER_LEN(dword);
>=20
>                 ditto
>=20
> > +             return max_t(int, PCI_VNDR_HEADER_LEN(dword),
> > + PCI_CAP_SIZEOF);
> >       case PCI_EXT_CAP_ID_VC:
> >       case PCI_EXT_CAP_ID_VC9:
> >       case PCI_EXT_CAP_ID_MFVC:
> > @@ -1467,7 +1459,8 @@ static int vfio_ext_cap_len(struct
> vfio_pci_core_device *vdev, u16 ecap, u16 epo
> >               ret =3D pci_read_config_dword(pdev, epos + PCI_DVSEC_HEAD=
ER1,
> &dword);
> >               if (ret)
> >                       return pcibios_err_to_errno(ret);
> > -             return PCI_DVSEC_HEADER1_LEN(dword);
>=20
>                 ditto
>=20
> > +             return max_t(int, PCI_DVSEC_HEADER1_LEN(dword),
> > +                          PCI_DVSEC_HEADER2 + 2);
> >       default:
> >               pci_warn(pdev, "%s: unknown length for PCI ecap %#x@%#x\n=
",
> >                        __func__, ecap, epos); @@ -1534,10 +1527,31 @@
> > static int vfio_fill_vconfig_bytes(struct vfio_pci_core_device *vdev,
> >       return ret;
> >  }
> >
> > +static void vfio_fill_cap_map(struct vfio_pci_core_device *vdev, int p=
os,
> > +                           int len, u8 id) {
> > +     u8 *map =3D vdev->pci_config_map;
> > +     u8 old =3D map[pos + len - 1];
> > +     int i;
> > +
> > +     bitmap_clear(vdev->pci_config_cap_starts, pos, len);
> > +     __set_bit(pos, vdev->pci_config_cap_starts);
> > +     memset(map + pos, id, len);
> > +
> > +     if (old =3D=3D PCI_CAP_ID_BASIC || old >=3D PCI_CAP_ID_INVALID_VI=
RT)
> > +             return;
> > +
> > +     /* Serve the rest of a capability overlapped here from vconfig */
> > +     for (i =3D pos + len; i < vdev->pdev->cfg_size && map[i] =3D=3D o=
ld &&
> > +          !test_bit(i, vdev->pci_config_cap_starts); i++)
> > +             map[i] =3D PCI_CAP_ID_INVALID_VIRT; }
> > +
> >  static int vfio_cap_init(struct vfio_pci_core_device *vdev)  {
> >       struct pci_dev *pdev =3D vdev->pdev;
> >       u8 *map =3D vdev->pci_config_map;
> > +     int end =3D min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
> >       u16 status;
> >       u8 pos, *prev, cap;
> >       int loops, ret, caps =3D 0;
> > @@ -1586,6 +1600,12 @@ static int vfio_cap_init(struct
> vfio_pci_core_device *vdev)
> >                       }
> >               }
> >
> > +             if (pos + len > end) {
> > +                     pci_warn(pdev, "%s: cap %#x@%#x runs past config =
space\n",
> > +                              __func__, cap, pos);
> > +                     len =3D 0;
> > +             }
>=20
> This can cause visible changes to existing devices, len =3D end - pos.  N=
o warning.
>=20

Okay, I will remove this warning and use only len =3D max(end - pos, 0) for=
 handling
Sashiko.

> > +
> >               if (!len) {
> >                       pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func_=
_,
> >                               cap, pos); @@ -1605,7 +1625,7 @@ static
> > int vfio_cap_init(struct vfio_pci_core_device *vdev)
> >
> >               BUILD_BUG_ON(PCI_CAP_ID_MAX >=3D PCI_CAP_ID_INVALID_VIRT)=
;
> >
> > -             memset(map + pos, cap, len);
> > +             vfio_fill_cap_map(vdev, pos, len, cap);
>=20
> I prefer the walk solution.

Okay.

>=20
> >               ret =3D vfio_fill_vconfig_bytes(vdev, pos, len);
> >               if (ret)
> >                       return ret;
> > @@ -1663,6 +1683,12 @@ static int vfio_ecap_init(struct
> vfio_pci_core_device *vdev)
> >                       }
> >               }
> >
> > +             if (epos + len > pdev->cfg_size) {
> > +                     pci_warn(pdev, "%s: ecap %#x@%#x runs past config=
 space\n",
> > +                              __func__, ecap, epos);
> > +                     len =3D 0;
> > +             }
>=20
> Ditto

Ack.

>=20
> > +
> >               if (!len) {
> >                       pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
> >                               __func__, ecap, epos); @@ -1698,7
> > +1724,7 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
> >                */
> >               BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >=3D
> > PCI_CAP_ID_INVALID_VIRT);
> >
> > -             memset(map + epos, ecap, len);
> > +             vfio_fill_cap_map(vdev, epos, len, ecap);
> >               ret =3D vfio_fill_vconfig_bytes(vdev, epos, len);
> >               if (ret)
> >                       return ret;
> > @@ -1750,6 +1776,7 @@ static const struct pci_device_id
> > known_bogus_vf_intx_pin[] =3D {  int vfio_config_init(struct
> > vfio_pci_core_device *vdev)  {
> >       struct pci_dev *pdev =3D vdev->pdev;
> > +     unsigned long *cap_starts;
> >       u8 *map, *vconfig;
> >       int ret;
> >
> > @@ -1769,8 +1796,16 @@ int vfio_config_init(struct vfio_pci_core_device
> *vdev)
> >               return -ENOMEM;
> >       }
> >
> > +     cap_starts =3D bitmap_zalloc(pdev->cfg_size, GFP_KERNEL_ACCOUNT);
> > +     if (!cap_starts) {
> > +             kfree(vconfig);
> > +             kfree(map);
> > +             return -ENOMEM;
> > +     }
>=20
> I'd prefer we not.  Thanks,

Okay, I will remove this.

Thanks,
Manish

>=20
> Alex
>=20
> > +
> >       vdev->pci_config_map =3D map;
> >       vdev->vconfig =3D vconfig;
> > +     vdev->pci_config_cap_starts =3D cap_starts;
> >
> >       memset(map, PCI_CAP_ID_BASIC, PCI_STD_HEADER_SIZEOF);
> >       memset(map + PCI_STD_HEADER_SIZEOF, PCI_CAP_ID_INVALID, @@
> > -1849,6 +1884,8 @@ int vfio_config_init(struct vfio_pci_core_device *vd=
ev)
> >       vdev->pci_config_map =3D NULL;
> >       kfree(vconfig);
> >       vdev->vconfig =3D NULL;
> > +     bitmap_free(cap_starts);
> > +     vdev->pci_config_cap_starts =3D NULL;
> >       return pcibios_err_to_errno(ret);  }
> >
> > @@ -1858,6 +1895,8 @@ void vfio_config_free(struct vfio_pci_core_device
> *vdev)
> >       vdev->vconfig =3D NULL;
> >       kfree(vdev->pci_config_map);
> >       vdev->pci_config_map =3D NULL;
> > +     bitmap_free(vdev->pci_config_cap_starts);
> > +     vdev->pci_config_cap_starts =3D NULL;
> >       if (vdev->msi_perm) {
> >               free_perm_bits(vdev->msi_perm);
> >               kfree(vdev->msi_perm);
> > @@ -1875,8 +1914,11 @@ static size_t
> vfio_pci_cap_remaining_dword(struct vfio_pci_core_device *vdev,
> >       u8 cap =3D vdev->pci_config_map[pos];
> >       size_t i;
> >
> > -     for (i =3D 1; (pos + i) % 4 && vdev->pci_config_map[pos + i] =3D=
=3D cap; i++)
> > -             /* nop */;
> > +     for (i =3D 1; (pos + i) % 4; i++) {
> > +             if (vdev->pci_config_map[pos + i] !=3D cap ||
> > +                 test_bit(pos + i, vdev->pci_config_cap_starts))
> > +                     break;
> > +     }
> >
> >       return i;
> >  }
> > diff --git a/include/linux/vfio_pci_core.h
> > b/include/linux/vfio_pci_core.h index 2f3fa2787737..3f7ab61050c6
> > 100644
> > --- a/include/linux/vfio_pci_core.h
> > +++ b/include/linux/vfio_pci_core.h
> > @@ -107,6 +107,7 @@ struct vfio_pci_core_device {
> >       bool                    virq_disabled;
> >       bool                    bardirty;
> >       u8                      *pci_config_map;
> > +     unsigned long           *pci_config_cap_starts;
> >       u8                      *vconfig;
> >       struct perm_bits        *msi_perm;
> >       spinlock_t              irqlock;

