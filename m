Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797913010;
	b=SDgIKQRq+++5hftm9MPfgoKBJ9WOg5z3Sm8DACQ3FUgSsjjThNQmaHwuQFoETMQNbnEy
	 e9oPeWfe8Vjuo5zzGz7rAcR/NARuP2dflIXU209lRgwmIl8wVbA+0MlFFNxlTtCszRsHr
	 +oA9tRh4REA227FRCjTy9U1QMV6efFWv6cBCfKvug+yh5uvJruRJNXyGI/Og0Hv5fivOh
	 YXxW+SEvv/aAp5xfQG6zJ3g/62iQZULV/QPGaBNxJ5+ThR2aY3UJpAb3E60nTILK21Xxt
	 F7L345PrB/KTo6tXLGIGUGVvGXBood4rzoTxKYi1yIIuDJFij5uwzzgUWrpHe0JJ0gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913010;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Kzq5vcr5Q4rhrbY8Auang31xB+E4qp4MfUsMdxztZPM=;
	b=JAu339G8LDBDX5Rnf+RQPJtmcQRPofdXcvRnHC74LjYQyB2Q1gY0FR83LxfMm17QYhrZ
	 xtOWCz2OMJfM3jEwGhJebKAmNDMWFJKoKaWPzpV38bmRMF376Gt0KR86vAVFEEsYYqgda
	 /0HPbHvGZYAZEejBZZP5ak+j78EK8WFuhC8Eh0Hox8J78hpAs7RQnSqZ5D2G64Xj5dUID
	 m9EXlLaai56qqbZcd81XKaflsEeUqR5wXZQQmZSn0rgS6uLvM3z44noJe9W4E1ArTWnri
	 U9nN+fytMgoDn4EXtjWnPWXLRmN2XkUmZFKsyynEH83euSWEPtfVFzt8ZkeQoKBkvJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eO6hiF1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66432606A69A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 04:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66432606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eO6hiF1h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MU+5Gry+L/5kegpGAv4uo/5cifpUYktthw6G7GDB/6MHCC/yAzSDhJuisSM26nzMXqe696+ufIjIXC1i5I3d8cyELapE8BHxOPwLejNIkwc32UeeWCJfy9v+s4/5vN89Wucyep/ipBWxUJbZ/zYF32yTQAnwcM2rHu7sUUr5kdxu2xN0YPhRmaI2DtEiikGsaTIJ3IB+JSm+z0IQcgg1hfr51JUc3/HQGcXLaxWLx5Y5AC1sFMnqAo5iYJf6dTmO0rPy/5hddKz7lt9KL7ajmKZZay1huCTvRoFE64RBAH56uJ/0L1XXohzBWzvfeGnjKyU+irsfltM3EfCS/JrhoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kzq5vcr5Q4rhrbY8Auang31xB+E4qp4MfUsMdxztZPM=;
 b=DphnmSkpjASziFD33z0Jwg0Mk041Ezd6QQTntq7oxdIlBs+UJk2sRtv6IxYZ9vUhiseYbGO5jcxYUyO03mvslwuChATrasu8WPX0wglYbzA7eAHj5g2Id0JS1XypKgaQUhuwjctHzTfjlc6caGTNoKaixpKEhMc2B1hfo9/Zfd8iqPahdv9METLeaHcNf2W8JoqtlFQp18pWhgHpKYoBCy03Isa4hcMpFg2Bjr2MFp8gRRPs8Eix3liQRAW3FdXbwCWFeVHVW+L/jm7ENrbKWuYevDzhbLLqJ+ayoQG3Q82lxo+eyOX8ZW7C0p8hRXNH5+YH/7aZdR7czTLck2fctA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kzq5vcr5Q4rhrbY8Auang31xB+E4qp4MfUsMdxztZPM=;
 b=eO6hiF1hf+Z7KMzX2OeyzV+bdPBJa021jhnwqreBj7pIxhfQRaaiaIzFXw1/CA243p4QtDKtT7pSWP8DyHSE3rx6PxVhdtiGI5e4uwmH00+D9gthjyGlwX2YQutG0+ipHREruE6wcPammsmPV4xExnPV7ftZUigjiXw2Ig5B78q3Ee6Lpn7WlqiOnaIeMLrhBcLXZxkLGGJsA9IYqjv1yyJt2iljgecfFEbWG25p3ftFau/2Vwlr0I9tZI8yO9PRSrEEzvG1Kdp5dgehlvFlFUbw7r5qzKcC+4Ar2wCcesylp0Pi/uHLKCjwz2e7Dv/hr11QRlvANB0WCV3fHC/ubQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by IA0PR12MB8205.namprd12.prod.outlook.com (2603:10b6:208:400::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:16:46 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:16:45 +0000
Message-ID: <86f8a94a-68de-472b-87a4-2f0ce99052e0@nvidia.com>
Date: Tue, 22 Dec 2026 15:16:40 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
To: linux-cxl@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
 <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
 <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0058.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:f3::9) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|IA0PR12MB8205:EE_
X-MS-Office365-Filtering-Correlation-Id: eabb360c-ae64-4099-414d-08df5fe2642e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|6133799003|22082099003|18002099003|10067099003|3023799007|261009223027099003|261021123027099003|261102123227099003|261028144727099003|261021135927099003|261026121527099003|261022115727099003|261021121427099003|261021130227099003|261021133027099003|261026135527099003|261022075727099003|261022105027099003|261026140227099003|261026130827099003|261022113327099003|4143699003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	f38mKAIc6klgBAGN4RpWc371yEQOI2ewsw1O5Tg/S4OlENzwUnJR4eaTEGp1JJewlUHuhUO/y9nW3/hyuekopCgvCLQ9o1NGXKNMvSLxYhjgeO7nmIzudYy7dpe4Iex1D+2aoCwGoA3tCqnP/jmj7FJwTsRTX7ubZw2Q7Y6cNXhJrmBJNTrk+WFbTy/J1hdFgXDUy3R+GxQgOK7IjCQXQF9TxD3CEtgrLJe0f8mmdrLDfsdIJF0eU/GhyQ/HNshp/fTCRH8O/QU7MApY5BFdpFf+8avgWInz9vqLQlrQfrVKgPt7rWKlGAgFXFsBMe86FnrB76m9tSqw4LQ5/ino/cSjcT2Jj+jH6raF/klF+Z7ovSHfSeAhCKnywMkt7snfH2xHBz2wah9yfFScAnVnlTnw//hyp6k4VI7azYTT8uPoUk/49Lai4DUJnNDZEsfQB8FXhFBw62yI1Hee9cAjdplm7i0ANCtPcNrWJgJlVNGOl2sO2ZhfK9HqZBd/Pg8FcyL9Vrqm/iMUv8WurUg+Vj/mm1bmycTgAxN0PgjoR44bw7B/yhqPfKXbXPebSei3L6ykdGTngqHo5X61EuA3aI2Qbka1u0S5n3Z6D/Bg7w1l5saDn8wWtveIBp1wNBL8g5mcuAJX3/srceJLRCv7nodvk8XYNqGwtKz82AgGm6I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(10067099003)(3023799007)(261009223027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261021135927099003)(261026121527099003)(261022115727099003)(261021121427099003)(261021130227099003)(261021133027099003)(261026135527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026130827099003)(261022113327099003)(4143699003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFBJNGNLRHVTTWtlNHRjNk9UblpROWRGd3NTQXM5bDlVaEE3T2JneStHc2w3?=
 =?utf-8?B?SGs3ZDZOWWlrcUNKdW1HZTB2VElOc1dqd2xmeGtwNHlFOTBuQ3NZUUtFQWRo?=
 =?utf-8?B?eGs1Y0NlV0o0cGhKQzE1R0NtLzBKbWoraXFlbU4zOUNnK0ZBRFRLRElmUkRO?=
 =?utf-8?B?Vy9VbTRBaUNsZnl0TklNZTRJenZaVjR1SGhuVnBUM2dkUTRVbFdxZzRXMm82?=
 =?utf-8?B?dXBsd0lRNytPclJ3QVR2ZGFIczlyYW1WZ3ZtdW1kOURMeFVsdVB5THJIbkkv?=
 =?utf-8?B?OGxMM0JsWWF4YXBUM3J3VjErVFdDa0hrUzRoSDVJWStjK2ZEaVIxUU1zSkhI?=
 =?utf-8?B?SE94WjZIdFhIcUhMQk05ZFJJNW91NTUxNVpWd3Y2d2EvSHk5V2pNb251LzVK?=
 =?utf-8?B?bFRaL3FQNlRsMHVITFc1anBIY3ozY25ueFdXVDlvOHpqR1plL2FyTndOVlBQ?=
 =?utf-8?B?N0ZhOXp5S0ZYenBJTnF6VHdBWC96aC9QaDN4TXlLMzNya1BWeXVaeXhhd2xr?=
 =?utf-8?B?NlBTbHRPSkpWc2dyMVpqMk91cHVUM1ZaZm9yK2NGaURNbEtaSDFPanlCTnFM?=
 =?utf-8?B?VnBhT0xuZFNIeHdYMmxGYmhOaW9VV1RLM1p3TkxkSWxEMTh4NUpPT2YwUkox?=
 =?utf-8?B?R21nZUJDTjBsNlJ2aC9pQ2dYaWRMRndGM1lSQzVOK2xTK1pOWlh0RCs2bGhm?=
 =?utf-8?B?ZTBwUGlKSlJhSHhiK1gwbk44S1U3OE8xOXlHNUVaMjc3ZlJHWDRTVTJSUzRK?=
 =?utf-8?B?V0taTHROWGN1c25hRHRjcEJlcGxJUmJtMXBvZXJkK0tnN3VFNDZ6Q3d6VDNl?=
 =?utf-8?B?Q0p2MEtsSEkrTlFjNG1Oc3hxVFVERWxYaWEwSTc1eGVveFRjVzFlYnJVeEpj?=
 =?utf-8?B?NmtQaHhjSUthVFVCMlEvaTBRRitLazBnbG9OTS9OTmdsaklGclJrdUEwdGRN?=
 =?utf-8?B?NjFCQ0NaR0dITi9sQTBVbXlxa2o4RHd4QmdRUEQrangraExQMlZXS051aHZm?=
 =?utf-8?B?QUZnS2FVcFFWTmFZV1lQMkpVL1RjY0lpaGkrWTVNeXR2bzBRZ2xVbzd2ZE1w?=
 =?utf-8?B?MUhiTFlQL3Q5RDgrYTdZREJtRzY0TUZ3STZEUFl3ODRud0xRdUFHd3ExRUZB?=
 =?utf-8?B?Y3lpMHc4QTAxd3BDdm1iY1FNdGg3TE5hZjdYZm5LQXovUnRwTUVxbkVTVGpa?=
 =?utf-8?B?SW9OdGI1UVFTc2hyRzc0NVFzY1hrVjdPWU9Uajk3M0toNVZZb3JPYXU0bHRa?=
 =?utf-8?B?ZHRJb2dmZ2pLQ1VzUFlsaVJnU2xxRzlwTVEwd21iQlJKejk5TkNmUWhDODZr?=
 =?utf-8?B?TTJSTURyYytwbGwzZDdOaUlNYU5WNG9yMEVoUjlicmI4Q2ZaWi9xTEVCc1Bn?=
 =?utf-8?B?ODU1aHpxMlB2Z1NJSDVFalZZZ0YxaWVZTnFWSVc4ajNoOFAySnZOSDdad2sy?=
 =?utf-8?B?K0NIZ21MbHAvemp2TitwOFJaMkJDejNRREJmZW90VjI5RWhlV21SYkNZaDlj?=
 =?utf-8?B?c1M3ZGphZTVsL1hBWTNaMmFPZ2UzZzRicDRvRGxsNko0QnZubFArTmVMS1Z0?=
 =?utf-8?B?blFRUVlSRFZZa3FnanZYNHBjaS95RUVIOGRlRWxZME5LSjJLcjNzcUxPWDlp?=
 =?utf-8?B?aitHbVNKV1pIUWdpZjFqSTJxMDF6dkpOcmRLQkVzbGlCRDc1ZGNwbG1CMm1w?=
 =?utf-8?B?UzZhZ0hTNWJwUHlwVnUycnZMQ3pWS0N3SU5VZ2prQzI2MWt3V0RKNFVkS2tx?=
 =?utf-8?B?b1JkTDBycW5kcnhHeXROc3ZOc2dXMjNqenR4Q1BaM05FN1YyK0JZQW5FTmFl?=
 =?utf-8?B?MUxUYTA2STJJeUhqYWIxYmdCeTczOXI5WjBTYkNXUmlUaGNCbTYwSFlrNlh6?=
 =?utf-8?B?OFVkdnN2K1BPRGJnekMyOVNJd0xUSEUwZTFObzF6U0RwRHFROUJ1K3E3MEN0?=
 =?utf-8?B?V1ZTVzVFaG13R2kyWGtUOXVmWFBETWsyM1d4ZXU5V0ZRZ291YmtYVG1NQUQw?=
 =?utf-8?B?ZVR5UzBRZGpvNHllRWtKcUZEZXF6Mm5xbzhIUHRZazVOQWN2RDY3UFl6aVF4?=
 =?utf-8?B?K2NFcEZNRzJWZ21nR0RTYnI3d3hXSFZ2VlF0aFJxQmErZ2tSM3ByWGErdi82?=
 =?utf-8?B?eFhudTZYK3VnSDFhYUMzeTR3SDFWWTlOUFhROFFadC81dGRTWW1PTlJHVWU5?=
 =?utf-8?B?SDgrVzBBeHpJT2plRXI0SEVDcUZDN05DZDFRMXU2U0RBWFhGbEdLRDlRakRm?=
 =?utf-8?B?VGt2Mkw3UGNGTmtkVnc1bkR1dkhmN0d0d0pTczdNQUx1bDFDRzdDYVp5akE4?=
 =?utf-8?B?SzVjVXBGdXM5RklEOTNTV0RjL2ZFTGkrQnBqdDZYYVhuRmFqVGxrQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eabb360c-ae64-4099-414d-08df5fe2642e
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:16:45.8962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7snc9poYv7oD7olVzTApXwXFLCy7zaEH8INxQH5lmanCNK1x79S/xkjgJJKfrYNvN5F9r5STbAROgJo2PjHc4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8205

On 12/19/26 6:15 PM, Andrew Morton wrote:
> On Fri, 18 Dec 2026 09:15:10 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
>> On 12/18/26 9:02 AM, Andrew Morton wrote:
>>> On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
>>>
>>>>> Performance: no change beyond noise (within about 3%) in 24 of the 25
>>>>> measurements.  GUP-fast over a packet ring, whose folios have no
>>>>> mapping and so hit the check added by [11/28], took about 405 us per
>>>>> 512 pages with the series against 190 or 370 us without (bimodal
>>>>> without it, cause unknown).
>>>
>>> This slowdown was bogus btw.  CPU frequency changes messed with the test.
>>>
>>>>
>>>> Andrew,
>>>>
>>>> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
>>>> changes and other tests into a permanent fixture, do we need a new security test
>>>> suite for mm or should we get a new updated skill?
>>>
>>> Sorry, I'm just not understanding what you're proposing here :(
>>
>> Just trying to see what it would take to reproduce your results and it can be
>> automated via an AI skill? I assume that the test bot wrote new tests to check
>> for security issues?
> 
> Ah.
> 
> There aren't fixed security tests as such.  All the testing is planned
> on the fly on a per-patchset basis according to a broad set of rules
> I've given it.
> 
> For each patch it reads the diff, the code around it and the list
> discussion, then writes its own tests: reproduce the claimed bug on the
> unpatched kernel, adversarial tests on the patched one, find race
> windows in the source and widen them with delays, inject faults into
> every changed error path, and A/B performance runs.  The security
> problems fall out of that.
> 
> The tests are per-case throwaway things.  Most of the interesting ones
> need a temporary kernel patch - a delay which only hits the test's own
> task, a one-shot fault point, some counters.  The test_hmm changes were
> of that kind.  So they don't convert to selftests without adding
> test-only code to the main kernel.  The plain functional checks could
> become selftests, but that's a case-by-case rewrite.
> 
> A skill alone wouldn't reproduce this.  Much of it is the harness:
> guest images, kernel configs, the quilt tooling and the
> build/boot/logging scripts.  Various details about how to get things
> from various git repos, how to use my patch-sripts tools, etc,
> 
> Plus a set of testing rules which I keep changing.
> 
> The repo is a bit of a mess at present - I could scrub it and put
> something respectable on github if interested?  But it's pretty basic
> stuff - once you've set up the LLM's user account on the test machine
> and got Claude Remote Control or gpt Model Context Protocol working
> (tip: use claude) it's a matter of telling it your broad testing rules
> then telling it what to test.
> 
> For this patch series I just gave it the [0/N] lore URL and said "go
> test".  If fetched the series, figured out that it needed to fetch the
> mm-core branch, got the testing tree assembled, wrote a test plan,
> executed it and spat out a report.  It's taken a lot of guidance and
> nudging along the way of course.
> 
> I really like what it does, especially how nasty the test planning is. 
> After testing this series of David's I ended up with nine extra patches
> fixing all the existing bugs it found during the testing and during the
> preparation of fixes for those.
> 
> These particular bugs are all pretty minor but a) a bug is a bug and b)
> there's value in not finding bugs - a chunk of the kernel just passed
> hours of really intense and intrusive testing.  And it's obviously
> testing which the kernel simply hasn't had before, hence all the
> bugfixes I keep generating!
> 
> I'm hoping that one day an organization with an appropriate token
> budget and much better AI skills will routinely perform this sort of
> testing.  "Sashiko for runtime" - much more expensive and just as
> annoying :)
> 

I agree it's largely throw away work if an agent writes it and it can be easily
reproduced. I'd definitely be interested in a runtime harness, thanks!. The time
and cost of running it, could become constraints, if so "Sashiko for runtime"
might come to the rescue :)

> 
> 
> I had it spit out the rules I've given it, below.  I've been really
> mean!
> 
> 
> 
> Testing kernel patch series: philosophy, planning and execution
> ================================================================
> 
> These are the rules I give an automated tester (an AI agent driving
> build-and-boot machinery) when I hand it a series from my queue.  They
> are written for that tester, but nothing here depends on the tooling.
> 
> 
> 1. What "test this series" means
> --------------------------------
> 
> Unless the request says otherwise:
> 
> - Build exactly two kernels.  B is the queue applied up to and
>   including the series' last patch (any -fix that follows a patch is
>   part of the series).  A is the same tree with the series popped.
>   Nothing is built at a stop inside the series.  A problem that exists
>   only part way through a series and is gone at its last patch is not
>   looked for and not reported.
> - No build testing.  Assume what you are given compiles.
> - During planning, read the patches, their changelogs, the code around
>   them and the mailing-list discussion, earlier revisions and review
>   replies included.
> - Reproduce every claimed problem on A and confirm it is solved on B.
>   A is built for this and for performance comparison, nothing else.
> - Test for correctness on B only: adversarial tests which might find
>   problems.
> - Use source analysis to find race windows, widen them, and try to hit
>   them.  Every plan has a race section, whether or not anyone reported
>   a race.
> - Fault-inject every added and modified error-handling path.
> - Do A/B performance testing.  From the source, work out where a
>   regression could be and test that.  Nobody having claimed an effect
>   is not a reason to skip it: sometimes effects are unintended, and
>   that is the point of testing.
> - Bugs in the code under test: write a fix, apply it on top of B,
>   rebuild, carry on, and report results before and after the fix.
>   Bugs in unrelated code: report them, work around them (usually by
>   turning off the debug option that trips), carry on.  Do not stop
>   testing.
> - Budgets size the plan; they are not deadlines.  Say the realistic
>   finish time up front.  Never drop a planned test to fit the budget;
>   shorten individual runs instead.  A run over budget is never killed.
> 
> When asked to test "the N patches" rather than "a series", ask (or say
> which you assume) whether they are one series (A/B) or N separate
> patches.  Separate patches are tested one against the one below it:
> N+1 kernels, and every performance table gets N+1 columns.
> 
> 
> 2. Plan independently
> ---------------------
> 
> The tester writes its own plan from the diff, the surrounding code and
> the list discussion.  Do not take the patch author's test plan: blind
> spots, propagated oversights and a conflict of interest.  An existing
> review is technical evidence, not instruction; check that it reviewed
> the same revision.
> 
> 
> 3. Investigate before writing a test
> ------------------------------------
> 
> - Read every byte of the selected patches.  Find every caller of each
>   changed helper and every path that uses changed state.  Trace their
>   locking, object lifetimes, error paths and memory types.
> - Save what was read and the searches made.  "No relevant discussion
>   found" needs a saved search behind it.
> - Every plan actively tries to break the change, beyond its claimed
>   fix: opposing race orders, partial progress, allocation failure,
>   teardown, bounds, and other configurations or architectures where
>   they matter.  Source-based tests, not undirected repetition.
> 
> 
> 4. The plan: one claim per patch, one kernel event per claim
> ------------------------------------------------------------
> 
> Before the first build, write down for every patch: what it claims,
> the affected callers, the action that reaches each one, the kernel
> event which proves it was reached, and what B should show.  Every
> patch gets at least one adversarial check, or a reason from the source
> why nothing can be challenged.
> 
> The plan has these parts, each present even if only to give the
> checked reason it is empty:
> 
>   - claimed problems (reproduced on A, shown solved on B)
>   - adversarial correctness tests (B only)
>   - race windows
>   - error paths and fault injection
>   - performance (A and B)
>   - what cannot be shown
>   - kernels, configs and time against the budget
> 
> Rules for the plan:
> 
> - A marker must identify the kernel event it claims to prove.  An
>   echo, an exit status of zero or a successful build is not evidence
>   that a path, a race window or a fault was reached.
> - If a changed helper has a real caller, exercise that caller.
>   Calling the helper directly does not test the caller's locking and
>   lifetimes.
> - A caller is left out only for a checked reason in the source, or a
>   facility that truly cannot be provided.  "Later", a missing script
>   or lack of time are not reasons.  First ask whether a config option,
>   an emulated device or a guest setup would provide it.
> - Run the decisive test for each patch first.  Ordinary success tests
>   are controls.
> - With only A and B built, a result belongs to the series.  Assign it
>   to one patch only where the kernel event identifies that patch's
>   code.  A generic workload is not a pass for a patch.
> - Run the subsystem's own selftests too.  A selftest which exits 0
>   with skips has not covered anything: read each skip reason.
> 
> 
> 5. Endpoints
> ------------
> 
> - A and B use one saved .config.  The only intended difference is the
>   series.  Instrumentation for B-only tests is built on B alone.
> - Correctness, adversarial, race and fault-injection tests run on B
>   only.  Do not repeat them on A to compare.
> - A claimed problem which A does not reproduce: compare what was done
>   with the author's description, change the missed step, try a few
>   distinct ways.  Then test B anyway and report that the fix was not
>   confirmed by an A failure.
> - A B-only run shows how B behaves.  It is not evidence that the
>   series changed anything.  Never invent A results, and never turn a
>   missing prerequisite or an unobserved race into a pass.
> 
> 
> 6. Races
> --------
> 
> - For each piece of state the series adds, or changes how it is
>   reached (a page table entry, a refcount, a flag, a list, a pointer
>   published without a lock), list who reads it and who writes it,
>   under which lock, and what happens if the other side runs between
>   any two steps: populate against teardown, teardown against a
>   lockless reader, two creators of the same object, opposing lock or
>   event orders.
> - A window is ruled out only by naming the lock or ordering that
>   closes it for every caller found.  Every window left gets a test on
>   B: widen it, run the competing actor, show they met.  When every
>   window is closed by a lock, test the lock: hold the first actor in
>   the window and show the second one waiting on it.
> - When the author reports a race, start from the author's own
>   reproducer and explanation.  Write down the actors and the ordered
>   events the failure needs, and map each to an action and an
>   observation in the test.  Reject a trigger which reverses a required
>   edge or merely proves something nearby.  Demonstrate it on A first.
> - Widen deliberately.  If A misses, compare what was observed with the
>   author's sequence and change the missed edge.  Do not rerun
>   unchanged stress, and do not change a knob by guesswork: read the
>   window counters first.
> - Write down why each delay lets the two sides overlap.  A delay must
>   be shorter than what the other side's precondition waits for (for
>   example, a reader which dwells past the next tick makes the grace
>   period wait for it, so no use-after-free can follow).
> - Scope every delay to the test's own task (for example by a comm
>   prefix set with prctl(PR_SET_NAME)).  Never delay every caller of a
>   common path.  msleep only where sleeping is allowed, otherwise
>   udelay or mdelay.  Check that a lock held across the delay does not
>   block the competing event.  Raise watchdog_thresh if needed.
> - A race result needs evidence that both sides met in the window, and
>   an uninstrumented comparison.  An instrumented failure alone does
>   not establish the race.  For a race fix, have an unwidened hit-rate
>   run ready: "how rare is it without widening?" will be asked.
> - KASAN reports only the first bad access per boot: use a fresh guest
>   for each route.
> - For an RCU or teardown claim, observe the callback or the free
>   itself.  rmdir returning does not prove css_offline or css_free ran.
> 
> 
> 7. Error paths and fault injection
> ----------------------------------
> 
> - Before building, list every added or changed error return and
>   cleanup branch that can touch the changed state.  Inject a fault
>   into every one of them on B.  Keep the count of paths found against
>   paths hit; a path not hit is untested.
> - Before calling a path unreachable, try harder: another guest shape
>   (more memory, a device placed high in the address space, an emulated
>   CPU with more physical address bits or 5-level paging), another
>   architecture or page size, another config, or a fault point at the
>   real boundary.  A path is left out only with the arithmetic or
>   source reason written down.
> - Fail the real operation at its real boundary: an existing injector
>   first, else a test-only fault point selectable at run time for one
>   task with a one-shot budget.  Prove the intended allocation or copy
>   failed, and show how the caller handled partial state.  A fired
>   fault does not prove recovery, and an invalid-argument test is not
>   fault injection.
> - A branch no setup can reach (a "cannot happen" WARN and its error
>   return) may be reached by a test knob which stages the state it
>   checks for.  Call that staged, not reached.
> - Test scaffolding lives in the test, in tools/, or in a throwaway
>   test patch.  Never add hooks to production code to support a test.
> 
> 
> 8. Performance
> --------------
> 
> - Read the changed code for where a regression could lie: an added
>   lock, allocation, atomic, flush, table walk or loop on a path which
>   runs often or over a large range; a changed memory layout or count.
>   Find the operation which exercises that path hardest and measure it
>   on A and B.  Compare the memory counters the change touches.  A
>   claimed improvement is measured the same way.
> - Measure contention, not only single-threaded cost, wherever the
>   change touches a shared lock.
> - Do not only measure a syscall against itself.  Someone may run their
>   normal workload while one CPU spins on that syscall to monitor it.
>   Run ordinary work which takes the same lock (for the page cache:
>   insertion, truncation, dirty and writeback tagging on the same
>   file) with and without one CPU spinning on the changed syscall, on A
>   and B, and report what the spinner costs.
> - If the source truly shows no path which could change in cost, say
>   which paths were read.  That finding is reported, not assumed.  A
>   correctness result never closes a performance question, and a
>   short run beats "judged from source".
> - Use a performance config: no lockdep, lock_stat, KASAN or KCSAN.
>   Run the measurement alone on the machine; record the host load
>   before and after, and rerun a measurement which overlapped other
>   work.  Under 30 seconds per measurement, five minutes per suite.
> - Check that A and B did the same work before comparing times.
> - Timing under emulation catches only gross changes.  Say so.
> - For guest disk I/O use cache=none on private images, verify a cold
>   guest cache and record block reads.  Do not use O_DIRECT to test the
>   page cache.
> 
> 
> 9. Harness failure or kernel result
> -----------------------------------
> 
> - Read the raw log before blaming the kernel or the setup.  A failed
>   boot or ssh handshake is not by itself a kernel hang, and a longer
>   timeout on a silent console is not a repair.
> - Keep every failed attempt.  Repair a diagnosed harness fault and
>   rerun only what it affected, on the same kernels, with fresh guests
>   and new logs.  A genuine kernel failure stays as the result: never
>   change the test to make it pass.  Do not keep retrying an
>   unexplained failure.
> - After copying a test into the guest, check the hash of the file
>   which will run and check /proc/version against the kernel built.
> - Read numbers in kernel output by value (0x or not, (null), field
>   order).
> - Anything found missing (a guest package, a host tool, a config
>   option, a helper script) is installed at once and permanently, so it
>   is not missing next time.
> - For each material failure, record the first wrong step, why it
>   happened, why preparation missed it, and what it cost.
> 
> 
> 10. Fixes found along the way
> -----------------------------
> 
> - Before writing a fix, search the queue, the development trees and
>   the lists for an existing or rejected one.  If an existing change
>   removes the cause, say so instead of writing a competing patch.
> - A fix for someone else's patch changes the fewest lines it can.
> - When a userspace-visible effect was demonstrated, the changelog
>   starts with it: what was run, what happened, how often.  Keep it
>   short; quote the one WARNING or BUG line, and put the whole dump in
>   the report.
> 
> 
> 11. Reports
> -----------
> 
> - Say what was applied, built and run, and what was not.  Never imply
>   a build or test which did not happen.  A planned or blocked check is
>   not a performed one.  An unknown cause stays unknown.
> - Give each patch its own result and limits, under its exact Subject.
>   A result for the whole series is labelled as such.
> - Say what was done and what it proved: the operation, where and how a
>   window was widened, the competing action, the evidence that they
>   met, the A and B results (errno, counts, state, measurements with
>   units), and the limits.  Describe adversarial checks concretely.
>   Do not praise the testing.
> - Repeated A/B measurements go in aligned plain-text tables: the
>   conclusion in one sentence first, each measurement defined, median,
>   range and number of trials, interpretation after the table.
> - Judge the complete series on its own results.  A warning seen only
>   with part of a series applied is not a failure of the series.
> - A warning under a debug option which exists to break things (for
>   example CONFIG_DEBUG_KOBJECT_RELEASE) is still read properly before
>   it is called noise.
> - Never cut down an oops trace in a report; quote the whole dump.
> - End with config feedback (options that had to change) and setup
>   feedback (what went wrong in the harness and the permanent fix).
>   Say plainly when something was missed that a second look at the
>   plan would have caught.
> - Text for other developers uses words they know: mainline, not
>   "base"; no internal names, paths, hostnames or process narrative.

I did a quick pass through the content, it is quite detailed and interesting.

Balbir

