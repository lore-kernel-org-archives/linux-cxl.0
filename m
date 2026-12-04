Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796360134;
	b=lHEblegUbkx2uP1SQ3qfi0/bs/tx5IWLWXBIUMmBwk2sBiGP48V9hnspaIad5vGFNLIY
	 cobxZ6GqwovkmW3L8Fa/5Sr9Lb4WbaGlVm2XjEy2oUV1GbiC42D8z/Hdt/HkB9h7cf5xD
	 y7oQiZqjpN+edi8bz2U3t0V04BDDIfFOEcH7Z5JwaLmkPShM5lSJh5/sFgc2yPWwopFBH
	 +uT9nLubbZhuAv8lEutSTOT+np4Bo3iSHTb2i+fo55WgNjmr5dbVE7vPOJP5MJ9fghah2
	 jD+0EcN8KwH27Gufy70igErHwFmockN+4x3cbkcXDs3kbm7LUC6LXoZRCPkqMONDGfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360134;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=RE0q7NzIAI4P8WkN8QgumDVHH7/qH5CnzvgCJhJAXWA=;
	b=bcMfgZ0FYzg3oYU2Uj8yoOYyltsH2uAUlPY34bN6K6tnB2/FGWl5a8rB87Pbz+5pN9YQ
	 OG1+iPwWsWy+RUYsFjnP2YPQhAmYje/nkPBnNeat0p+VQbOEucgq26QhTO1EC/pO7kaHi
	 7YZbSJ5IKz1N/DWFWGyHJy1/tgpsUlMfvStB0o3x2vQwjFK3X518uwj+UhMQBWeRyH1BR
	 uISgP4hlqQDiAaelGNCFhU+M2BV6aWzfG/kigUQ8uVzITUQZ80iglKi6j0Fy2Q0pd/h7l
	 C4cBt7U6ZblDIOFeTrA4+Zr9AZBIE/Bh0GS8EFwg/Swthru7zGbIxNcTpYEqRR6xjmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xcena.com;
	spf=pass smtp.mailfrom=xcena.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.94
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021094.outbound.protection.outlook.com [40.107.42.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3720606A322;
	Fri,  4 Dec 2026 04:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3720606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xcena.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xcena.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJca7FXDVm2G19wIfp520qQgjf9A1yFnKRAScVPds9TjTa6Sn2AfUwB/gDlr9UtxRwYyCJJTqeEkLYOwwjtt8DYuRS9FsypKD40IODOwIfBiAjz1dr36nvPQp+3U5b8RfqZhyznz1m6wHKz868LUvEPp59A5wjrSlKRn/76XGuPPk2N6Dw6XzNYFKLHoAIJYdrQTwUlM84yNpoi764Oa8LPe6X9EwqY4/Yj+scNNJybzrvYyG55Lu/W9q1rYLC4NJhPLmsJvM7u8+DcDbKpPq5sBiVlRM8j0BWBZVUh0DVxWh7qSY4UKf8fEZkHWrbfcwWeazX6aWvsVgVabN0GKnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RE0q7NzIAI4P8WkN8QgumDVHH7/qH5CnzvgCJhJAXWA=;
 b=bOCVOWdOW/NSC7oZU8UnDVqADlSXkafjCwoUUYdvYmfNYFZ95ndlIMVRIf0raXoIMXqGLvInKVYOFfvk3jkcBB/Y2/CjenjgExkFAjhxpZMjpVU1zYINBoSTy8sIS3XUnvb4yUkUPhG7cjLpIkWbZlN8GXCghEymzwh6GKLP6SBF4aBLFwqmLO0mDbVMuO/19meTNUKoNNld+0SbMTk8KQN98H+2j1pwnPNoNfmhwFmbeiZhuhMLgSgUi8STNOhwc5UWCZh9ZxaeGsYeYAdpIq01xDEf03YS5yk53mjRu0x4TPfXRKcc+gfFThSe0kmhHstROP6wVV5WXwmYVVrAyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=xcena.com; dmarc=pass action=none header.from=xcena.com;
 dkim=pass header.d=xcena.com; arc=none
Received: from SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:30a::12) by SEWP216MB395250.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:309::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:55:31 +0000
Received: from SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
 ([fe80::8e9f:b072:a6c2:d904]) by SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
 ([fe80::8e9f:b072:a6c2:d904%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:55:31 +0000
From: =?ks_c_5601-1987?B?wvfB2Mij?= <junho.cha@xcena.com>
To: Alison Schofield <alison.schofield@intel.com>
CC: Dave Jiang <dave.jiang@intel.com>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Jonathan
 Cameron <jic23@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Ira
 Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Ben Cheatham
	<benjamin.cheatham@amd.com>, Alejandro Lucero <alucerop@amd.com>, Richard
 Cheng <icheng@nvidia.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Sashiko <sashiko-bot@kernel.org>
Subject: RE: [PATCH v3] cxl/region: Fix self-deadlock when
 cxl_memdev_attach_region() fails
Thread-Topic: [PATCH v3] cxl/region: Fix self-deadlock when
 cxl_memdev_attach_region() fails
Thread-Index: AQHdg5JDKTVzYA9DO0qdyntKN07HSLdMNFMAgAAY49A=
Date: Fri, 4 Dec 2026 04:55:31 +0000
Message-ID:
 <SE2P216MB32881640063D31C608E84F380EF64A2@SE2P216MB328816.KORP216.PROD.OUTLOOK.COM>
References:
 <20261204-junhomax-fix-cxl-attach-region-deadlock-v3-1-8008f8f72d4a@xcena.com>
 <axIwWn0VU0LX4SZ3@aschofie-mobl2.lan>
In-Reply-To: <axIwWn0VU0LX4SZ3@aschofie-mobl2.lan>
Accept-Language: ko-KR, en-US
Content-Language: ko-KR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=xcena.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SE2P216MB328816:EE_|SEWP216MB395250:EE_
x-ms-office365-filtering-correlation-id: cf9469c4-8fe7-4990-da2d-08df51c2d2d7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|42112799006|38070700021|56012099006|10067099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 7OkNwLTqcBeX6TYSwx15BmzN1YRd+MLMT3DBGLbz9z3aSIq5fFhXsTIZi/mCt1eWUYnTRP30f8GxoXxCnSp0PVCulayq026bRJ+4WVAY2ttUc4vaI2xEihLdS+MHvxNAeB/2FY24YGB40Jxnl80GUOWmbRzVVJKpG0DQA2oDjOP5RIGOZJjVbR0+fkQ3AoUkrjMBcA8mp3zFpShMJobginMuD9W6oLcpgeCOTfNNi/jXXwhjbhYPobaUWDAazS0M3qRPO4YKNuPMW9fx72gPr8DD7CriBnYvZihRnbtYnc8Beg/oq1vyOimcy3H035m8wP2c11CmH8PSI2t1Dcjtd6M1xlTbYiC/njVEJ8/4Isrc7ikd9AYBLZBYzhrAV29NkUVXMm69EOaP9nMuWIuEYEV/2+3bStmdA7lDfwfM+M9pbGFduNtzZbuYgycx1/FHVC2768DVe/3bwyS648yu2Tp8/i1PMkYFo9q1yCe7xP4sK6XOgALrtDXeONcLPGcPls6XCDTwzfa17+In+PazYU24ylaRmxRna/wKn5GGfjjiVNC+6UjTiw2Z2jSrbFk4gAnxq2gMVj4dPK/W3NUi+7072n2hq5YVtYxrZNzS4JvUDle5sXABTMy0tUDITw2Otc9l1t9hpDwHJ0hDkzps7RLq+Bs5hLS8eJcfWP4wXHg6cUCsAZO0Sm6PrDq6zKCfLqcbPs1tFLnR/DFe69cUqDnnydoaVzakYwcafne75ak=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ko;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SE2P216MB328816.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(42112799006)(38070700021)(56012099006)(10067099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?ks_c_5601-1987?B?YkN3TEtNSVRDTUtTSFZSbElkdnF1WEF1MHNhcU9hcVMxdzJNcldV?=
 =?ks_c_5601-1987?B?amttNTE3dkN0WmxvTTQ4ZzAybzIyQkovV3Rnc3RJRG8rY2NsZ3Er?=
 =?ks_c_5601-1987?B?am1iSHBIZWMwQWVjQ0QxR3c0dnFYV1BhTjd4SkVJUzQ3dzlCZFBy?=
 =?ks_c_5601-1987?B?TzMwR2FaWmtRbW5TYndZQWkvVFZ6d2ExOFRnUmdDVnBuMDhHRlRN?=
 =?ks_c_5601-1987?B?Wk9RcXp1RC96QTYyU1UwNisreGcyWVpSOWFPK1VyVVhWR1NLNCtI?=
 =?ks_c_5601-1987?B?dDVoTXJ6aG1LZDN1VE1TdmRWM2NyRS91aitTT0pGR2lqK0xBZjNv?=
 =?ks_c_5601-1987?B?emdLbGhKb1R3TFZsQmVEYXNaeWh3M3VHRThRQUd0TkZtNTE1c0ky?=
 =?ks_c_5601-1987?B?dTF4ekVnWC90REFOdVZSdHZ3a0U5czVvS085TUFSeGsxTUxxOTQr?=
 =?ks_c_5601-1987?B?bm1OMk0wMFpqb3R5STR6ajdFUGVFbjJmSHhSUndtSmNES05ueFhx?=
 =?ks_c_5601-1987?B?SEZUdDF0UC9Lc205YXdYWVNuZWNWcWc2YWxNZ0tCVmNqamppRmlK?=
 =?ks_c_5601-1987?B?ejFwNTZnTWp0aTE4TFFtem1VZURkOFJ2Tk9vUVFFNTRqR0xGSGVM?=
 =?ks_c_5601-1987?B?VFNUb1ArWlNRSGNJRnkwaTA3MVpLN01kRDhSa2FNWjB5azNiZk5m?=
 =?ks_c_5601-1987?B?NzROaXBmRUthbHAxYWQzaThzNzRpM3FrL0lkK3lVbk53dSt6aWx2?=
 =?ks_c_5601-1987?B?RkthRkMzeGNBemRCVmwxODVhM0hBZ1VXOW1hU0tsS2M0N3FIc2FN?=
 =?ks_c_5601-1987?B?Nnk0c1ROSG81RzFHU3B6N2hCRVVHRllUb2hSQlFEVW1wcUpxdHJC?=
 =?ks_c_5601-1987?B?ZWlBellvajVWdE5Mc0Q5S1FUcDNabFpadDEzQlBtbUhvZ3d1MUJl?=
 =?ks_c_5601-1987?B?QjR5MG9ZSm1SYXQ1d25TUU82U3BmUDlpU3JGTTBTZVZiQ2tkZDVB?=
 =?ks_c_5601-1987?B?MHNBZTE4QnhnK0xJa3pZdHdKRUtqWXFoVGpZSjRQQzgwcFVYVEhu?=
 =?ks_c_5601-1987?B?eHJRUUZCaWtpWFlXWEVMZno0aWY2S2JqaHh2QjE5eTVOdzBxdGd0?=
 =?ks_c_5601-1987?B?SWcvVTJKV1UxSWZ0NEF0RHBXWUgwZWgraitpUWZmelVnUHpBQXFj?=
 =?ks_c_5601-1987?B?aTZFVmdrblZLWTU0NHR2VkhkYWE3cnZldlBjaC8zbWpLVVFGMDlv?=
 =?ks_c_5601-1987?B?QWF1Y1EvWTBWU1hCM2Z3ZmZ6TEZ2Q0pTM0ZjWElrTVdSelRTUEVr?=
 =?ks_c_5601-1987?B?VjZkSDBid1dwcU5OM2JQTTJQY0lyNDlVOWNyRUJDKzVrNVBrSUFM?=
 =?ks_c_5601-1987?B?ZlRLa2kzU3o3K2FHWTRVWUQ2WGtrc001N0tyT0JTeHZPdXhYc2tE?=
 =?ks_c_5601-1987?B?OVJ1VmxSWG9veWxtT1hXNkxlb2IrUWYzSDNzZUFRaTRBQXAxZWdR?=
 =?ks_c_5601-1987?B?S0w1TEEva09OajliRVVZWTE2V1N4L0tZTGFCUDh4UStYb2V2RlFm?=
 =?ks_c_5601-1987?B?enFrNTlQN1IzYWpYaHVkbExML1dGUE9LRVFVZzU1WjNqaVJaMU1i?=
 =?ks_c_5601-1987?B?b2ZHaG9ER3cySGR6em9BMExJekk5NStUcXN1QlhCZ0NiY3JkZEQw?=
 =?ks_c_5601-1987?B?em82Uk9sTDBWTmtmRFFFNnR3UWZPUzhRamwrVUpEaGN1YXVKYkYz?=
 =?ks_c_5601-1987?B?bnEvOWxJYnpwL0IwSEJJZXRDRkJGRmpzaG51RTd6SzNsM2w4SnhB?=
 =?ks_c_5601-1987?B?cEZQQUcyK2ZVUFNYeUN4d3VYRzBMRjdIMTNQRitVbmRrUkNnK0Z4?=
 =?ks_c_5601-1987?B?QUZBVlFnd0xpcnYrT3dTYlZSUlMwblZmckVmU3VuNHovYWxxVjdi?=
 =?ks_c_5601-1987?B?QzNGMDFxY0lyUUFkU2xjcUFXOEVXTkxQK2lwRCtWMm5CdUgwbUg4?=
 =?ks_c_5601-1987?B?TVlIbDZOKzdIL0c4bVRhREptQ3gySUpKZzI2cWx5YlBPOW5wS0Ir?=
 =?ks_c_5601-1987?B?STNSZ1FLbVFKMEFMcmtsZkhveXZZMkROVkFCbk5qL2tlM0RGbXFo?=
 =?ks_c_5601-1987?B?d1JCay9IR3A4NHJEaFdDQ25ibGUwSlV3RXVtMzB4T2V1a3N0L3R1?=
 =?ks_c_5601-1987?B?UmtzaUV3SlJZcDNLd2pLQXRER1Y0VVFQdzZFdVhZTjdPSlRRaEY0?=
 =?ks_c_5601-1987?B?RGdHcHlqcFpNYWdPWDJacnlFNFRvbThTVWZWeFdvaWtEVHplSVMz?=
 =?ks_c_5601-1987?B?S3RnMkozVGRxOWM5WkR3ZXpzcUlCcHJjV05jSGtXVEtXL25zcTh1?=
 =?ks_c_5601-1987?B?RUtaUnN2Wnc2dG9BVHlyRXJPWDAwaDlqMkhJTFYyR0VDUWdKNTVI?=
 =?ks_c_5601-1987?B?TlFXUEt0SEl6MjMxVURqWU4vYkxuOTFZeU1JZmg0cUREeW9DanBU?=
 =?ks_c_5601-1987?B?WnlyNjNSSjZjd2FPNno4QTF6aDBBWDVvUUM5cEw4UWJOakloc0lJ?=
 =?ks_c_5601-1987?B?am1UK2dsb0hCdGFNTGtUU1VYZlRnV3JwY0xIeUUzVXVOejhVenNv?=
 =?ks_c_5601-1987?B?L25QY3RGSWhLcW56UkNudDBWZG1vakJzRllJNTVTUmZRQk9kTlBL?=
 =?ks_c_5601-1987?Q?Z0jezyAojsfh?=
Content-Type: text/plain; charset="ks_c_5601-1987"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: xcena.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: cf9469c4-8fe7-4990-da2d-08df51c2d2d7
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 04:55:31.1904
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b6b27f63-aa52-4904-bb98-c040d01eb7f9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cx26gbcF0YxBrKUTCOwi9jqJk2WaHaKfjyutBGiWeKHzJVklvBKv5a569gi8aq3s+YY44ACf+PNRnvgkHorfRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB395250

SGkgQWxpc29uLA0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcsIGFuZCBmb3IgcG9pbnRpbmcgdGhp
cyBvdXQuIEknbGwga2VlcCB0aGlzDQpldGlxdWV0dGUgaW4gbWluZCBhbmQgcmVwbHkgaW4gdGhl
IHByZXZpb3VzIHRocmVhZCBiZWZvcmUgcG9zdGluZyBhDQpuZXcgcmV2aXNpb24gZnJvbSBub3cg
b24uDQoNClRoYW5rcywNCkp1bmhvDQo=
