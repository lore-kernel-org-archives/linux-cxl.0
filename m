Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247720;
	b=Kxjmb+NacHZJ4OiEI7ft0hKkubbhgPaCrqUrpDh4J0tzLu804xWm/HSeBw9mirtTT58Y
	 AClXuHVo3S1rXqq/cslkShtzFe+x3hfs5ntk5y8AKxJ0KtTrkhWClC8831ZQ2tSYdEH0J
	 2ENoL6zBeob7XOpMYmv3Qtungt8zkjjGKc7YCPGPOFOfqYm1/aUZx1zNr2qB+3UwI33Pq
	 lH/nvSMdSFaaY7ysjbJ1JFg3LJsvqkadnQw8wcYyHX2oI2QCazriYk+q2eWwCmfqbJTbO
	 W+UT8djiT+sCnbNXGkcia3jKOjJFUBsZ5MRo05Y8hW4KNvD72MOChqooHZgv1d0wLYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247720;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=lQOaUinDkfB6007kz9QreerniVcZ5ARrb0acqKdXPug=;
	b=fqYQPWRE4oo6443q1NSwADUB4wLkUqny3uywkHqBrz+BXvPu4JF6e2F5Fkz62PBjk+Em
	 7Tu4RKdWOsnfiKZMyA3DHlmIlcsigfm8lh1CaUmKpoRthVDjoj2N7h4DunP4d9gTelyc8
	 9o8OICEvluGf/oCI1Lbqmm6+2rQmyXisMF7chYyIDvCRzxzh4zRKbUj2nVtDZKBdbKHBW
	 8SMNP73g/y+pfbY/ry1/uw+DM69zvBVnLoK76Qb5t0rM6JXTg2wf3HwSvMFdRoSlzTW9p
	 0EpRE1GMFG2uc3ep1OtfAZtnvTjDhIHzF4aAwsXjNOhCHt0Zv2DsAZa8dC2qe6/0b4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V343pdo5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.70
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012070.outbound.protection.outlook.com [40.93.195.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AA7606A68E;
	Mon, 14 Dec 2026 11:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AA7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V343pdo5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HhKcPcWStQX+6dsiwswKoLJwh2bQrH1iLKY8/L3plldjdlSdQsv9bBBXGR0/3LEW+nO/EpCYCoBLmkGatK+DfeLz2pLYBOtyEMaWGbb+CzwMyIzs2SUSnIIcKNisyWlF73fnQmzrbrjEPa5mCKeKMoL+h7QxsbGQ9C475gq3xfWX3NQ3TPPwWpJKQ25wE5I22mp7Ao45gn4oU4fYn2gBaiCx2+mA9UV86TFadEHaAMllZchPHSKr6PMEOe5qYV3HQafhYstJdcesI6SiaZBFfEFFI1Q1ckVAEMqNpnhZuFo0E5aK7/apA69LAbZ6et7nsX4u+tQiCziy+cVLaflw2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lQOaUinDkfB6007kz9QreerniVcZ5ARrb0acqKdXPug=;
 b=ZMsHQb5yAX9u4YaDMlIxZPy3GfLGOOB2mJqkig+BZfXfvDX4mFHD5bMLDT2geZgb40EtPW+xxb3TSGhy/M1pn/ZUQgMrFdyjV7/tk9+p8MSBV5e7TmJBtMBEnlvetSjEg6AmwKoQayzpIENGrqW1tZk8DTaE6afuLGue8YXkX8/NRbpmMlzZTfdnmX3t1vyTPkl/NrCtozmcT123dpBP8eAR1ybLwI85CBjLKj3EcbhpMM8jhc2tnOUq5AyjrO8RYka9KAKFNv+QJam8B/desFvhDSAHwglt2Scqi8qbtuS9xLaYApXgD9wilJvW7h2NAPOMfu3TFpK78WHNC8YKnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lQOaUinDkfB6007kz9QreerniVcZ5ARrb0acqKdXPug=;
 b=V343pdo5t7k3d9NbBPxtR4zMB34jjoxxNjGy3we/hNJ5g9zrHoGXnZswNjyyUSZw9GUMwMeTfnYrFH7sqwof9HyfaOYBwSy+hcX9fBfA0TPY4kCEOSB9KgAX8iUAGGBKw1ho0+lengcNKYHtiixXx04lsu8sAWNfueJRH0Z7+gJFzkjvKHEGb1a9ZoOSz88oVGJ8XWVYc9yMphgEBNjCn74oeE7BqY2f6mEnhuI65QiIJ1uNUkgoduYBBEWSx/g3L3wVIkztd3FI7tQx4YmwJJOlXePpMbrZlgkJAZpVq2Di+ufT5hL7J0g03QsyXo9V2+p/jaofVe9lYsLzVDavlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH8PR12MB6914.namprd12.prod.outlook.com
 (2603:10b6:510:1cb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:28:36 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:28:36 +0000
From: Richard Cheng <icheng@nvidia.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	alucerop@amd.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] tools/testing/cxl: Fix Get Poison List length unit conversion
Date: Mon, 14 Dec 2026 19:28:18 +0800
Message-ID: <20261214112821.69721-2-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214112821.69721-1-icheng@nvidia.com>
References: <20261214112821.69721-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:195::13) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH8PR12MB6914:EE_
X-MS-Office365-Filtering-Correlation-Id: f883eaa3-174e-45f6-6575-08df59d564a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|6133799003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fas5Cvde6PIvshlZaBrpY/K0Zc6PYWqf0IaP6o/HotBEFfLlnuZ33XdGek+0B5Kbaq+Xq2u9ch02PI83iUgZTb8zLHMW9hkAqiG3K7M/5J/tuTcqwSeROyV3goWE4NRxllNhkzENvBntE7ioi1liXdvj2Yfx9Xg0xYgzcWqLzpD5DAIX0gub8em7wYLWpPP35mGPZ5qujOMFtnukm3Zx2Hm07NW3o2WvJYXwTbJoIQiLoQfdFQEFgi/EwUkqGdo6AdZpLd2jLEdZLilCJUS2rqnst+RjzJDGy6pyBpFGGJwj/eDLwghZ8bqqxaJv8oSNsmOCRDh8OTTfUS/djqsQjIlUpN5MeCf/UxkhDh3ZBiCxBy5D4emWIN61G2KRJAwyuFZZZJF0C5dCo39sy/b3Qmy7KI2Up33fqXTx5jM9QMoZEu/qCZSSjlvdH0hoBsfUcJ9t139vjr1qNLEkIP49L4vYgpJTGWxhh5PEhjTFUFtArSGwmQ9ZdnZcgK8xW+1wU41qPZR6j0bT66/ZVI2FqeqTGOO3rhPI4Qc2iLofQiXaOLc8NB2ExxznNxOhW/Ac5PezhvUlb7YXF2NHGuUbVe87r7enZHkoolU6vY3m90J80x/hhunk9HdK+BqUE4dCZMdNoo5o+Z4mRbKC/cdGwj8aC1631drKeO12HuVFBUg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mlcrxMU0QT3k7QLuqvzX4ECkIIUp6NzPXcpJ2kqSP+ioWT392s32sGsmKh5U?=
 =?us-ascii?Q?GnBcCD5aUBdV7BG35gqXGF3G9L9jCWILR5LlduK8Ydsb2AK4phSAOG1Qx+/T?=
 =?us-ascii?Q?cnEWOQnBsvlaqWj+vv+fY06NADSjEgeNKH1qyUpMVZ1NLvBhr7mKiNnsMT0U?=
 =?us-ascii?Q?x2fXzvscn5hfrqJ6EdjOm+1oBHcTVMgwkETRqnzMAUntYc6PKcoT+M/Mm6Wv?=
 =?us-ascii?Q?EoLS/A3TLe1U05gpVpV6gZOQQCr8KP0vuwNZaufkFiBUWX899tKlPEZE/N39?=
 =?us-ascii?Q?MipF7XyRGt+iT3SBcfunHwJSbB+2tcKGzJiKXnUW7vPH0IybxbdiJ7nJMxNl?=
 =?us-ascii?Q?/rpiPOxJySCpLa9MvJjydn29PGjfDI20Syo9Sx47eXvPjGs2Nu2YEB3/BP/Q?=
 =?us-ascii?Q?BkPEhsSxwVkxu8HVKMujAYHe96hhNeXaPtpXV0rMpu9Ixef8Nj9fa3oLyARH?=
 =?us-ascii?Q?ptOSVdZbIfwcPlon5R49LboZMgzl6Fsd/WJlwJr7kI5zbEsjcYLvDabR/DKx?=
 =?us-ascii?Q?rlJS0EIKH0p6/b7QDOhGFR4PMQbu+w2VVaTwZdjMg/ncbhupg6poLDZb7XGN?=
 =?us-ascii?Q?SC0hff2K5bZkxPFhz0hdApRhKu/JZXgEA1KkKmz8s+nD9HhBuf2X/A276Ww0?=
 =?us-ascii?Q?mSqt3b2nOMAXsdYuNk5kmAmRyVAUhlMwiGdV6luu9ooY5KE9HAT+H1y4rKFM?=
 =?us-ascii?Q?/LUriQMfM2DsnAVoZOW4LXpfeLQIYqOxiBCwwGEVCj5MrvEg0uMEcCDqocSX?=
 =?us-ascii?Q?NFXO6sb5JIiwk70Eb4F85OMJvryMlz+KN7SgTmJwjKNCp3c5stmPTyg1G8v1?=
 =?us-ascii?Q?s9FjU8JivTaoUJ3NTS+aD6/LJFrjMBrymejlpqY/LNF7JY/GlzxlJjrF8FAP?=
 =?us-ascii?Q?aZ0tkukFRox6PNyOkrR/UniWNcSRZMqur6IBe1oQK40wCsue+REcZ3gNQLgt?=
 =?us-ascii?Q?Beiqj9XgsoU+KxdHgvfm2tTFiCpqFkJvimo9AuEh5VhSgnztpSWmoJ071PFZ?=
 =?us-ascii?Q?a9dTkiAMcvucPYZnWIWeLNHoiK1STX8QGYtWTobTlkVUzZFqSTStNCINBv9D?=
 =?us-ascii?Q?4WLcjZI+p7mA9X624HXPZXW5eJtRGwwYYEvBOHa8WnODnaWBbl92qq5JTYLp?=
 =?us-ascii?Q?Ao8DQ1p+UzoGhpIeiQ0yUCIzVX7t51YkCBnrmp+InQbphfdiPLZoB+8FSfEM?=
 =?us-ascii?Q?2qTyApo02CQXSH7KzsWjsAeNwS5QhW/a2T0SoRbmI/Fce06LLnjDkg3giKTk?=
 =?us-ascii?Q?stuGsq+pVMbrBD1GwjwDeLS1gPujLcBF7tAsh3N+vYmF4KLph421oOMGZgP0?=
 =?us-ascii?Q?FKV7BRdt1ewirUwjXHVbWlPw60OADJg1iFImzuvO+Z3sKI0kKS6qsVHwQqns?=
 =?us-ascii?Q?NgRawrW0Gf9pJDHe/Jk+KiIOAKrInIZulekoaO+OSkYKuuof/mrb0uq41bMm?=
 =?us-ascii?Q?QLuo0SKELYrp7NdM4jnYLgnGGzpGmU5QtNP/Jb5vcMqK9kGBD0A8JL0/jt0V?=
 =?us-ascii?Q?eIRjkJfwAlQctTpVLju8/scvwVNrPsSDbCw6f8uv5b/8awj2MgHnx2VhQU2S?=
 =?us-ascii?Q?TD94+9yVGIfTXSAkRG0d3QWMSOk0xNCls8ufWC1xuNkA2NhzG0TfxxnnheSV?=
 =?us-ascii?Q?Wwp5k2KXGx8wwPrLtKxuDzEv4YllIE2UXMLdc0gppxNk65mx67DQZfXjukln?=
 =?us-ascii?Q?JWihQeZCW+QcWjUe5FebiwdKQhl07zJX5sCx55KN5hBAVS3UCQWioBPnGEr1?=
 =?us-ascii?Q?9fCpJIo/Dg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f883eaa3-174e-45f6-6575-08df59d564a3
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:28:36.3944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SzYU8C491DabPUEWOI5h8nGhyEQlGYM2ygKjLDENgQyJ/PbJCtT4KSnHK7XjihQyQMSnikY7SPTvRwQXePSrhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6914

The Get Poison List command specifies the length in 64-byte units, but
the mock treats it as bytes when filtering injected poison records. This
causes the mock to return records only from the first 1/64 of the
requested range.

Convert the length to bytes before comparing it against DPAs.

Fixes: 8eac7ea72593 ("tools/testing/cxl: Use injected poison for get poison list")
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 tools/testing/cxl/test/mem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
index c740372bdaaa..f6cd62329af8 100644
--- a/tools/testing/cxl/test/mem.c
+++ b/tools/testing/cxl/test/mem.c
@@ -1176,7 +1176,7 @@ static int mock_get_poison(struct cxl_dev_state *cxlds,
 	struct cxl_mbox_poison_in *pi = cmd->payload_in;
 	struct cxl_mbox_poison_out *po;
 	u64 offset = le64_to_cpu(pi->offset);
-	u64 length = le64_to_cpu(pi->length);
+	u64 length = le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT;
 	int nr_records;
 
 	po = cxl_get_injected_po(cxlds, offset, length);
-- 
2.43.0

