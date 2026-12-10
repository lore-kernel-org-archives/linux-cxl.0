Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904597;
	b=BWbtwj7LTsZOmv3P4zmTvksdY3+5EPA2EovR9FpYOjiREwAqeS4qzNA6zng0GNbtMW68
	 Ar334zeySaWzKVERvGLMmERjhV6A9OQ/Tq4SEha4rgsFAx1yblkMAobfsQd9PwilZGRWN
	 r2NdI38tDvTbo7PM8yS7eDeUy0rdxsEWGXodf4/bbDZHFxI4Pf8HtzLGSihmLxOf02vkL
	 Ks8b3ihFobVUa4xiwzYbRh3yY7dd07C6h5KmBifDRdNEvtgZif1wHwvwcI6ulH/pkCGqL
	 q2OM8E4UK2JLo3URROYEqSe8vmjrhNxL0X6m+YWeM8J2MFpBmtCSODLaERUi8S59LOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904597;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=q4up936memYK2jzKMExTzbMhUPIeNypBBt6mbjRqEjo=;
	b=Z7ITypM4S04bPtL6lobltNnZJnE9/U4JA0oZdtkKzluIHbGbdc8jOfSEY2ZrBDijnpiw
	 HV7b6RoVBIj81Gpe2FzXb8osH1OLuA45M6ZIIby1JDlrnQlI6DMMmFiCBIfREfzAZy+yO
	 R8B8w3Jo+BlwOGaoVy9hzh43Qa64pu7SZapmq6L8AkuObTXaZJWCLMmnlykGnSnxptUMo
	 Axi0k+wSMitcZk3ONcFZzbrYlsu8K4SRylmHAfYb/8HNbHyz0vibgTIURcPwCPtav/+K6
	 p8UuhWWFB1thcgDdiYtWt2VCXMXIk9tELcLmMSOXrSZdhnZwRSyg/9N8T/976cHJX1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ovksmrrf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.29
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013029.outbound.protection.outlook.com [40.107.201.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FA5606A31A
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 12:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ovksmrrf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQjN816zi8Vgb+EE/JsUVQ80KXZxMWOymAujQcux6pfNhZ2xsgcht52vwP2Cb4M4Ap9T93nGDQ11Ml7yN5Y2iwcNZvoZQ4O7UWWfwrJK1FN/tsfh+Zz4MxerieiCECsq4jx7J8JJeauSocN4V3x8ZrHGlrX6kof3xZfs4ZvidpqOHQmd34iJKiFnHlBqc6JfqqjfpSCyMBuDpx6ZczWVkRN89QPJq0UAJwXSEKBs3CdWwnEaEPOj8RSQkyaVirlrNEBtMaDQsvdLvlGslnCVdICewfXkGRjPgZxUifIt6J1eoWrfrDJFiZ0Fy7CbmbYslBGNj1+BtShNHx0zqyvVDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4up936memYK2jzKMExTzbMhUPIeNypBBt6mbjRqEjo=;
 b=aKbD2hpQ31LdMNfGxfv0fegCQ5JjeXfMVCAAO9Al3RAa5ed1K5GexylVlrQ8q0giq28Vw4trXcrx8ugIjURguUgWVZM3JyE+ZjOFRN4AjtBLIvq9NBNi7lJutrk4kvVoPIZug8lS50WijZfpTvqYshnTV0eyzwTCshUd1+HOBd1bFsXxq0+WH0H952YakAr9zxmczCJvnV6i0f1T9EhZXilZR9eKpADFH+XbOoFQ/pdjDV2k5Gb8NfIoRS5eGf3WO81F52w6mkGzc3nqr+fEugHjapYza+MzBUz9bmxH67bwpId0pmTRkOrus1eoaSW23+zxeyCtIY46acQPcj15hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4up936memYK2jzKMExTzbMhUPIeNypBBt6mbjRqEjo=;
 b=Ovksmrrf5E36hkLiOPBvTE1x5e0lx45h9MrNXCCb2/vnSij34HjCfa0O880whCUkFiqHf57ZDdMq3jBxnJsRra8VaNRrlYP8tbuq7aKiUDZWpdWX8w7MQMfCNG8zQZ99mHw810QCjP1TNkrWY3T74x9PxTvjVOvOu9hMIGLPYRy7e1uwXIMc3TZdMCLH8/xHmNvcEoggg+DbeIsnsfwhmbHH4vxgye7JIUHVG83guxiU7YnC2dDxOwYgc1T1kIN8ZwI98ulGLBel330Z3j4nZ5O8opcKqYCF591N/XlWHAaxabN0M4NlWBPiVdyVNSENXtrPqWJSrUJCQfze4GO9yA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by IA1PR12MB8333.namprd12.prod.outlook.com (2603:10b6:208:3fe::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:09:50 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:09:50 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	farosas@suse.de,
	lvivier@redhat.com,
	pbonzini@redhat.com
Subject: [PATCH 0/2] hw/cxl: Honor DWORD mailbox Command Register writes
Date: Thu, 10 Dec 2026 20:09:38 +0800
Message-ID: <20261210120940.89231-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0014.APCP153.PROD.OUTLOOK.COM (2603:1096::24) To
 LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|IA1PR12MB8333:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e5567f6-394b-4dca-2d83-08df56b67db0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	4xHpjwDtuHOSk2XQWtkirWykC0Hpr9XctawlI04suoHDzI/+RDirpzHHxw46yeJczf+wpvjYkwI6s1Nj/TwCixTDB5hnSYqujX1RJ72+FenzpWxKC1NT9ot9hY9kJIz6/cm50K9ExKMLWMKDMNPIQVOOMBpFRZct36yvlM8OZA+kKq4a6zfehv7Od9hzOogpG+3Vw9GBwV4/5QLZ26SvdZvL9GEiZ3TOSezWIZkWIdnml594dqMgDbYSEheKareBPxZK/L5sDnIWQ0YmGo7VdhSN0PslgQSGZFM3S9CSsCjGqlxLPuvlnm+Fm2Q6ScrYAKYGXROxfrCKcIVaShWu81zA0olxWEEZqc+eTiH/koUhk4r3mC/gCdLMq2nNJo0AGiKeVjurUPesgZ5a3HHS5fhF5RvBcCFiFNCMTJPMkzQ3qMnC8hL8O/jRurqR1qFb2HgTUIVHdwg7IoLLMZTfsmPM8YfjiGJ1ky9clTCiuWPcGUgi5N7bJ3FB/qIcY8FCC4gPdy7wu6+2880oZ85fCPH5vOEtI8Lom9V6PN1UjVNk0RmwN2Zgu8fwyoTlJ41bLrBvV/G6AcZp+jkGnGz34P25uihtJSsk71TRoaHhJrT38QFLTg3HmKQEBPigfmsE2JmUb8+d+2dwogkoL6FhOTHCsFFH6lvAZRn/f7BWab0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+BaOMOeLilwVts9l2PapxTVd/ZmAteP24EteQcbRZpUV6lnxuqouEEenlDzp?=
 =?us-ascii?Q?CZEGds6v07KVMkQkm12yB9gTPD7cKt7xT4qMvvDRGhuxG5jcZv6rMXOR98E/?=
 =?us-ascii?Q?a0hkB/F2BeSA2iGDA3YK4+FxDxwN7kJCThKmgvoat6qrPJJkdczN5OQofjoK?=
 =?us-ascii?Q?5s9/3RApvsvJnqmEz88SNkozOhiIq0Ol+9I0fWCB5CYySDBElt4NxfqRI6tP?=
 =?us-ascii?Q?+9KAQEqsiT5MmZijLCKaKxtWIyXBo2rVAHXaEHRYImgTUw+ZmyHWqev2VYT8?=
 =?us-ascii?Q?f9OF+uXEyysIPsLamAnwLmN+JiIyO4hs743N3HuWLLve/Z33YPPsGGU5Qp3n?=
 =?us-ascii?Q?pqDSaqFsgdXtDJVud2dW9bmHNwq/mPm1UxI84xN+u7kuFa7zyU7gBiM484Se?=
 =?us-ascii?Q?N4I6PPKjxTNh6fo+4lLUfgQqbzQMbZm5X4Hfgh2XOMWwTI2yILC0xyCA/pjS?=
 =?us-ascii?Q?p4Q0O/Mr4PZYiC/bEKPk4plO/FB+IGYJdJvzbkVheRitsIxvaYIb9JUZ8u2H?=
 =?us-ascii?Q?DewWRjAdzL8n28lVjMDwUuAaLAjh2U6BGAPRwNLavNDq1tUFCbBbbadw2+s4?=
 =?us-ascii?Q?1+mv9nA7BVr+lm+qGIYP50n5nY53HsXK597GUmkk0bMtlSGQ+Q80Sg80G//c?=
 =?us-ascii?Q?hkVzaQW1PfyfPnSsKbIDkPKebqYl1KZ1Rn1rFCUqBNQOwq9Vd19Fu/ffudvO?=
 =?us-ascii?Q?3H2+iKJ8aq8kxBNyDlGW9pE2uryFG5jSYFgl9HyztLi5bLN89XvAAwAaI2em?=
 =?us-ascii?Q?bt7kmFILbwpBCd44tAU612FOrhNBCaDQxSy1UKRk1G/IWdiaqGZzugfnkZ63?=
 =?us-ascii?Q?tOOHEB4Ul24SDsbWVRGxgm+MnrGgzilwfQ26UDQxrX+lOfS7sXYAcicbx1tf?=
 =?us-ascii?Q?YYE861yfqbZ3glkB/IaLOJ/CEkwjfAS+dFCntVq8aihDgGkFsbxkRQhrdjv4?=
 =?us-ascii?Q?5gBv/TxmtIMiPRZTH7FpFVriZmjfQKSpKlR/lsDya/oKbJMcqHpyG4lJ1sb2?=
 =?us-ascii?Q?nTN1i/BXIWDcYQyWS7oJO/6kB9eHiaEOwa3zRgzKzvjt0JM89bDmGwGIi6LM?=
 =?us-ascii?Q?SknqL/teGdjLkrqISXzBg9/KKvyKbNPhhPxHAUEqZgB9be3p4sLMwRIZ0Osz?=
 =?us-ascii?Q?rsRDx5+VdknLNgg25uufPL5xmrHnduuXR6HAT/vJpR0j1BqpOA1UuJjzUEPJ?=
 =?us-ascii?Q?hCJUqRmNA6U10zNhFN/E3ciJb1pVBPL/YILjmBor06JEMDNLPg0KY0Sa8Dhy?=
 =?us-ascii?Q?tggBjrF/jIzcbJ5z1k9q2ovL5rzxgrFdLFrQtuQaYjNjwWHi38K3Nr/Up7Z8?=
 =?us-ascii?Q?tFiF5c2e8cfOtjmNGnsp7tG3Ay2blklSAFgSy78rR628KjuuWUtn6mLSYoP1?=
 =?us-ascii?Q?EQqRKMaPgQvYL8Z/JYOigQbPLkRKLttknHtAKapfMxOj73qYTgQekHL9gcTk?=
 =?us-ascii?Q?Yhwow7kyYhMAvii1IviqcbNHb6Gful9QBaG0kpzu81Nb8KvxIWQqow4mNony?=
 =?us-ascii?Q?BQUeTnZ3OgOB5KeoyRlJMA2jJaSFapHUylL9IeAm5hhiGaAyNDdwr3FEQu5s?=
 =?us-ascii?Q?MZNX2LouQgb3csYHhTXNvZzIhce3C69H+VssXL4YoNQ/0TNW7t5hcdCdEdjw?=
 =?us-ascii?Q?T7D6LahVjuym2gRLfqHb8YMkNDavklaZFqZXIyybx9yZAwZW/91DgUhFQYEN?=
 =?us-ascii?Q?I4Y2mWjqY2cSfmuAskYDktyeIZETU9GovQQvghJJb2dBdmjinqRIjXV+kN3d?=
 =?us-ascii?Q?W+ut3gtckw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e5567f6-394b-4dca-2d83-08df56b67db0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:09:50.4331
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YZH2lZMzTX0hLQ1jXfb6cyKDvBbafQewrwvww61BOdq70euXinIJr8z4DhwP0RnkQhvLa5UJMMzSJFKYYS+c0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8333

The emulated CXL mailbox currently ignores aligned 32-bit (DWORD)
writes to the 64-bit Command Register. When a guest tries to stage
Identify with two DWORD writes, the previous command remains staged.
Ringing the doorbell then executes that command.

Patch 1 updates mailbox_reg_write() to handle both Command Register
DWORD offsets via deposit64(), modifying the addressed half while
preserving the other. Patch 2 adds qtest coverage for split-DWORD
Identify dispatch and independent non-zero upper-DWORD staging with
the doorbell clear. The latter catches fixes that handle only the low
DWORD.

Tested with the CXL qtest suite on Linux/AArch64, macOS/arm64, and a
big-endian Linux/s390x build under user-mode emulation.

Kevin Huang (2):
  hw/cxl: Handle DWORD writes to the mailbox Command Register
  tests/qtest/cxl: Cover DWORD mailbox Command Register writes

 hw/cxl/cxl-device-utils.c |  11 +++-
 tests/qtest/cxl-test.c    | 132 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 142 insertions(+), 1 deletion(-)


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
-- 
2.50.1 (Apple Git-155)

