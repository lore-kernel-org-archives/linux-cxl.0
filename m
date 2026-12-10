Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911914;
	b=Ebd+c87hWKGTDZpVOerkgiUIjyh0QN5wN1nknH5YT6nPmNqe3zYdUOrXBgR2FgbrdyLy
	 z/fbHgOQql4j5LEefN9GVcQgWlrIFa8GapoBPOYMyRuevcjwdcZiCBbFPCr/CdEDrRtum
	 bXZaqrSsmbznrnNS/oZ+FQzR112IuQdIlI+Fdr7e/UhPhQt+XG9Io/EtEaiirSggScX6c
	 eA26MouxU0sbuOafr2vgj+Kswhlnsc7U6/AqkB/xjti5MdH5nxVLkIJb4+ICquSs5nrdb
	 d86CSULFLnHXCdO5/IBohTaQPrsPpy96w4UNa1DTzrUqnRLR/Ga4kZQMkkG1SNWl+SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911914;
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
	bh=VR94FpHhU0b5ggXnaY9JBIlEsYj8CRX+odzX82ssmqg=;
	b=Rt7RvpQKanCzxV1Zz//lxtg/Zi7O5E+GsL+r6caTtMJfClhir6MvoSaKVmTW7XPH8ia7
	 UqkcIXQQhS0ltnHpDBtoY70vPlUrKqnivr2dfBV+j6KEAvbWOqGvocf+OSrXkesV/uLF6
	 WP9GgSrcrwUtnp+Aa4zWDAK/TxOG9DRaLQqImJpwY47P6BoDnKDMCRKRHK0NAfyXaKZT0
	 HvZEZEkLIFAkem1NjDr/HkTCKElknfhIsj6/Iis2zk8p72rkiLjPmVVempF12OijVZQ0x
	 5tgCPOmtuBaVX9lE+dwyFwUdps+dr5D9TF4AVMoRjKCNZOIr8VMl2f94KRI7MPMpGWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uZAVLLq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.9
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011009.outbound.protection.outlook.com [52.101.57.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D123F606A33B;
	Thu, 10 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D123F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uZAVLLq2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VOJUM3Q8SuTgNHff0f/C3EVn0a+uSpgUy6/NCtXkfuX4foAUhcGnDpcTRqH3WcAzjtfjsyOOpl7URIfzHN7F7bjsdz0XRzeJlzfVJnzpe5IKcAA9gyrC7vD1yAJNxb8qHXJfhpZEGTDR+SSF8TpMu0r0LOHjJ9QlfQGGnk4nj65QxMF7WZh34vfYR6V5cSk37MVHf7kyztrPHITVa73uJaRJg4iSdLFzQKKGcGjJigEVLJaXkMsbMFESCxFYzSNGJKjF+uT4Wl3ZKfRnA5aCkQpkrriJIoFm/473sF4Pld6gwn1TQ8lN48FeXxE0/xd6GBngKthBhnLo2dQ3spB15Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VR94FpHhU0b5ggXnaY9JBIlEsYj8CRX+odzX82ssmqg=;
 b=luZIoTL0rYF7gwB1115uEOZ2gd/oUS7TuAepECXhSY3er8r0v//mxzL2MxxiRs8IdeNkkTwivt+pves+QxFIstbmz8A4NGBjeChPixtJtJ3ODkvEQtAwy1tXG1Teb2CyIdNIdv4G2rTfhYpi57asBGBXyhUa6KeKm7HtMcmyrqHinRrvIubjcsxcX440Ob8N01KqDVMpu0IQSrXsRNKNGeuQgaxdJdmC7kWJKszDcxx95HhKGOuwFhs9J2lG+g9pA78u4JpwYy3Fl6AHR5cSElC4BhcNV8nLPjblPZ0s2NXxiCjfZ3Z037RFHNbagLQ/G6CRzD2wwhwHi/Unkunznw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VR94FpHhU0b5ggXnaY9JBIlEsYj8CRX+odzX82ssmqg=;
 b=uZAVLLq23MfudHoji4lFw+67NLcqCOeK1VIgUmAde5lzR5/p2nfdB4wdZQkYkiOVyFCTV5Ma4dZs1lZmWyW7MGYGc1i20cTkQv5Md3EIOu8BJS83Q/swE1OgwEf64hPADceJ1VZ0ZKY2DszbUuXd4Zm51WGjgaq+Gklj3bbSrA6dkbgiKFtJfhpG2T2FcZgOKKltDr2XhzNjE7X7hlHzxfwB+MoT1ESlEDSq+AxY0CG9Sk6q6hCYtyMn5QP954sD0Ghqi8pung6aUh/PamrPt8ZquneDrOqEg//5h+GnQet98zaH726Een1grfYRskYViYe1D+SLpSfNZdxFeHiAbg==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by SJ5PPFDF5E260D0.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::9a6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 14:11:51 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:11:51 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Richard Cheng <icheng@nvidia.com>
CC: "alex@shazbot.org" <alex@shazbot.org>, Ankit Agrawal <ankita@nvidia.com>,
	"satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>, Krishnakant
 Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: RE: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Thread-Topic: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Thread-Index: AQHdhX6LOMyv+xCDZUC1svB7AD9S+LdUcRaAgAHjOfA=
Date: Thu, 10 Dec 2026 14:11:50 +0000
Message-ID:
 <IA1PR12MB9030874C67FD0697B768F8C5BD542@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
 <20261206123637.1726947-3-mhonap@nvidia.com> <axka5ROm-WPxLe2x@MWDK4CY14F>
In-Reply-To: <axka5ROm-WPxLe2x@MWDK4CY14F>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|SJ5PPFDF5E260D0:EE_
x-ms-office365-filtering-correlation-id: fc5aa7d9-1796-4930-0ea8-08df56c78926
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261021123027099003|38070700021|261022105027099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 oL0zjerEY1j5eMQ+nT5dc+Q6/0ZsqWz456egizIIDt/4PmpDSij+HWgb/lKwTfun4mzM6SIpfydALfDWYysO8cW8/CSrg8x8lfyzd7CCOUfiyvdIhb1hw90jWxlw+etBM4+2s1yDoUcjz9eTc4Y6nXZxJv6az7h1Gpk4Rz40B7Wq7H+p1AqjdvqFtbcY1tgKubrzVlMiQFiWC7rk/V3GSDOCzj9P3rTzytUuJ97tED9dusBI0TjMkiO5tB3Turl/1jlI7V2GP+gm1djphbuwU6zL68YjCsH70+L/hJI0YND22jGU35xya9q5Pk1uPAteHZ1vOGLdJ4Hc+Exm7MzQQPRBSlwXS6/lX7ZkbJOvYhFXjQzogbUFVrnSpskE8Lw+s/K8N4HOZz052j2VFqfPC64PcoPek4C3AHfB2D2Ie3J92AsBa9SwzGM/vqVp9HLsR5ARBE+t/kARBEjZ73oGyi6uPDwzLAmnOHj2v6ToiN2JB505w8szY4ctheFcc+ez0123e33Hcf4Df96eLtjpIWIrts4l20bMUD/wOl2ugiXlLHEmNeUK9bJnUAzceHO9q+GSgwR7ocjZGAkAptybpc8SS7A1mh0K+Xcmu6meAUQ8mld2UjTCsWD38BWKGb+OkieDn2zfhad5WayVUbs+qf4uJvWvFcCsS+PfR/oFlK6SHgRul9FUca+o4NS526GcJWTXJsliV3zmwm6iUnnYys1J0vMrGAXTe/ALOqbBR9E=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9030.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261021123027099003)(38070700021)(261022105027099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2/JSy5NNHi0nsZHBP3i74rK3xZK6BzllHP4WXq9s/1pTltAaPfgCCx2Jb0wr?=
 =?us-ascii?Q?mnImj61cJ8Csno0MKAesxE/nBTuEsrvDVspTgghqk2N3KgkZxng95bDgel4p?=
 =?us-ascii?Q?abbW1G7/tCKhsGeIDil0T1HLw2utRjtYu57Tqfke4ad5xXeNFf1bGIhvZgpt?=
 =?us-ascii?Q?nj14Q57iMeUxRPVk8iWTgMs8LieE45c4SjJ3K8zmMAHA274SnDln0Vi1Po0b?=
 =?us-ascii?Q?vQvpt4BFeGWO6dMLT7Jh+3K3eIzlCCAbqQhyR01qC+YGRIEBq0mRvFH4ibDz?=
 =?us-ascii?Q?HWjtuhzAzSFeU0xvifgaX8dXGPHLHTsZaC+7VT+bl6z+YUqlvdb+afeDW/Ua?=
 =?us-ascii?Q?6ofaZ/K/KG+ZXiosb9VSE8iAJyeY/gR9Avtu70AQUukjI5HIwxhLD/zlMrPs?=
 =?us-ascii?Q?sClDyZgBfAKeyNX7hScPQhr1LLVFRZqOdzsaxsKyYZossLmvmDaIwAqtbtLs?=
 =?us-ascii?Q?3bY9R9DD0r5rfaY3a9ANuX9u0/1AJ8E+I/blQkuLE/fjk6X5tUQ/7fymH83n?=
 =?us-ascii?Q?Nemer+3/rCUx2rCT0km6hZV5DKAXyy/nXD51qTSraCj7/47QzOLDjmk1kL8h?=
 =?us-ascii?Q?x1GVXM7H3TNtS7LNQ6EShnu8aR7PdLa5Vs/ixe6RpQGinU1rOJwpHtEpU+6o?=
 =?us-ascii?Q?YKnIAJfICIItDDd0gqlhCBU7Nvt2NFun5A/CwIGjy3hAk6mi5FbLlcyqv/Ga?=
 =?us-ascii?Q?ewZX2i/7fvLIItnBU0fWDygkftpZyBfmXH6PZJf20b3x0LjdJmgNtSUcOF4N?=
 =?us-ascii?Q?/xxdJ0hkvTdBvm6y4krOTF5JNWID5nctxuZhHDYC4ciBjBffZI5+y4EvwplU?=
 =?us-ascii?Q?P2Rszx2iwxN4yiJinqxT1dHb4FUq8wT1L03Hkq7G2cVLnPxk6gT8iQ28ATYd?=
 =?us-ascii?Q?/xH8ECT8OdOmEVTwS2YETSswHEqV5WTgA3dkWMvUTjwi2BS0cYVBx0PxsAKC?=
 =?us-ascii?Q?OJMADfkpP3XUfFRvMF+9PfVlTKmof5Gwn2Yp+Q7Rg3hd1fbo/9MTudUmOfM4?=
 =?us-ascii?Q?1h0PemkeUw1zDzzJxkibe+TOmWGAZt8T6Ln75S3AmJMeIFSgfCQTQD2r7tJC?=
 =?us-ascii?Q?uC2rtWsXlQvyOJz37vzIyWAwXzdSeKWXLa+ZrnHG29RlPMzB2vCuKKGnzoEG?=
 =?us-ascii?Q?cnsOQ73R/8KkGGYLDdTw+VTEoq+rjeFw6eAQGPwbXMyblA+zyYzUA2bU4+To?=
 =?us-ascii?Q?vNPVMgaWQQETRhFdI3E/9L+DG2h9Zf7ZA/a2qp6PRKy6R/wKGXzNwZWy0qcq?=
 =?us-ascii?Q?d1TcLlmYcwZvpaH+zhjhPxDcajFw5YY2IBy8/K4O9UxcwEBwDjupYn0Tly5c?=
 =?us-ascii?Q?qqj1euSfAiRhEJ9X+lfqPlIwdjdNoj1JfUufc+l4rAU0o7BRen5Vv6/pLRi7?=
 =?us-ascii?Q?d84W4PH3TXITC2qlEOyhudwOKVFwA9Jl7dfhk3MlbOFi6eEQ0Ne4F2Yy4Fj+?=
 =?us-ascii?Q?/SLg/6JmhaW7R97YwETZBW4QtLjez9yVIuzypSIs7mN0yI5Yd6GcGyVj7oqj?=
 =?us-ascii?Q?1aQvravBsHND38W7Ls6lUqflNeDiZijkV8FZcpJLcJRs74ynHYcglS0fZDM9?=
 =?us-ascii?Q?kPSlyhGHxNRBsodNHrtmmCyV7mGa1xY8S8XZsJuZQwUA8zsGqWr/wNEx2VJq?=
 =?us-ascii?Q?y/6DwsX7OAx997JLLtpaVtI38m6PWEEMQ0VrTdpYHyalGWzH7/04cwFMOmag?=
 =?us-ascii?Q?CVzSPo44uhavA29dpaV+IUYs1g1umfT55Pxj0yz6aeY6HJFV?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fc5aa7d9-1796-4930-0ea8-08df56c78926
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:11:50.8145
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Vz9XFNwTJGFOsMqtkenb3uVNo3UtF9bj7XRxMPt5Sy6EkmQvKV6vi3v8h0enMDZGn+rmWTOY5C8X0I+yjTADiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFDF5E260D0



> -----Original Message-----
> From: Richard Cheng <icheng@nvidia.com>
> Sent: Wednesday, December 9, 2026 2:47 PM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: alex@shazbot.org; Ankit Agrawal <ankita@nvidia.com>;
> satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> kvm@vger.kernel.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
>=20
> On Sun, Dec 06, 2026 at 06:06:37PM +0800, mhonap@nvidia.com wrote:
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
> >  	return count;
> >  }
> >
> > +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, =
int
> pos,
> > +				   int count, struct perm_bits *perm,
> > +				   int offset, __le32 val)
> > +{
> > +	int start =3D pos - offset;
> > +
> > +	/*
> > +	 * Writes to CXL DVSECs can disable CXL.mem or CXL.cache, start a CXL
> > +	 * Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3); vfio-pci does not
> > +	 * track this.
> > +	 */
> > +	if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start +
> PCI_DVSEC_HEADER1]) =3D=3D
> > +	    PCI_VENDOR_ID_CXL)
> > +		return count;
> > +
> > +	return vfio_raw_config_write(vdev, pos, count, perm, offset, val); }
> > +
> >  static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int=
 pos,
> >  				int count, struct perm_bits *perm,
> >  				int offset, __le32 *val)
> > @@ -1121,7 +1139,7 @@ int __init vfio_pci_init_perm_bits(void)
> >  	ret |=3D
> init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
> >  	ret |=3D
> init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
> >  	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn =3D vfio_raw_config_write;
> > -	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn =3D
> vfio_raw_config_write;
> > +	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn =3D
> vfio_dvsec_config_write;
> >
> >  	if (ret)
> >  		vfio_pci_uninit_perm_bits();
> > @@ -1709,6 +1727,10 @@ static int vfio_ecap_init(struct
> > vfio_pci_core_device *vdev)
> >
> >  		len =3D max(len, PCI_CAP_SIZEOF);
> >
> > +		/* vfio_dvsec_config_write() reads the vendor ID from vconfig
> */
> > +		if ((u8)ecap =3D=3D PCI_EXT_CAP_ID_DVSEC)
> > +			len =3D max(len, PCI_DVSEC_HEADER1 + 2);
> > +
> >  		for (i =3D 0; i < len; i++) {
> >  			if (likely(map[epos + i] =3D=3D PCI_CAP_ID_INVALID))
> >  				continue;
> > --
> > 2.53.0
> >
> >
>=20
> No objection to this, just wonder if silently drop is what we expect ?
> If the write operation is explicitly raise shouldn't it get warning messa=
ge ?

I would like to keep it silent. vfio-pci drops writes to read-only and
virtualized config bits without a message in other parts of the vfio code.

Also, I think, adding a log in this path will require a rate-limit. If ther=
e is no
issue from Alex, I think we can add a pci_info_once() in writefn.

Thanks,
Manish

>=20
> Best regards,
> Richard Cheng.
>=20
