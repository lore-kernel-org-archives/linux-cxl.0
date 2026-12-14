Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251549;
	b=aCa0SfPY914XfdMC/Bim5cU964WdIwH4tZM5qx+dBQPTdhWQA5aLTDjEcbNlJGjydL2g
	 T3LZhwXMrYVdomiUWZLUBKas639j5hsoLCY5Z8YOD/xuUQl2sHR9lbZbj1buvHKClGeVe
	 EQtkPSwfr3G8kzAxluOPCIyYcYq02fdOY2AesledwnE6COZ3txxCGCLhUzZU8XT7mL429
	 RxB/8qUcwZrmPS5h70RWcIwFxkVl+FzimUoNze09A0EzdeapjMXqjxvyp9hmn5K78Ac0u
	 dki2A/5qJp36EPobHzyx2z9ROzH5UWyDS10e88jrjzAw3p2E5cooLxZEdffQuv22FsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251549;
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
	bh=rZvnrtiBnE8OwxCWVseknpfvGDktrQ61Xetjsck3p/E=;
	b=Bwl3LwTpSzJsEu6BA/UI3cPx77PHH/VXiOD1GFBVIbSRrZ6vNJgGclx6V/Ow9jL39P8l
	 2cMOxmqKNt0QYnR7fjwLb0SqAyTZihMs8Z5FYBkBi73h8E5bbx6l6ZSqiC7gFN5mAabYU
	 6/QaWhsBwOUjmqjXzjT7wtleUw817bTGEHPKuo6ldWJTGw54cyRvPpvJ2KR7lNs7YqNOZ
	 SuNS0zcRXhDa2etblg1DR7hxyAqKfQe+bAj5+wnAjn9mFW0R2w+8Oj/5BkigNTrC7BJXA
	 s9pnnsuDUg8JkyCLEkLJ7H4WyWXPFCS/RQCOHN/0X0xfb43vm/00vDFuohYdIbVuTbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=auT6IIUh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012069.outbound.protection.outlook.com [52.101.43.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA7A606A31D;
	Mon, 14 Dec 2026 12:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=auT6IIUh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sd7akp4p/arb4CEdI7Z9wjpY3PMWR16cYSV7B/+JPKGC690JJMsglohA8OUUHL+PoTkFy3o5czW0vCTUanf1DF7NZ3+8A0T716tcUNAqzGqCbDRk8lJ4AtNkdIOySswz6qh2JeJf08+PZI9rzX5LPzCyKw84QdENoojtQJ1/5/7k1D7YQ39Zsya5e8Hwq3MZ2GRSx/MYEcCsMJYmpfeWb9MJ5xxYJKy0iz3/bxNR185hzPGkgPYsUmtTfcF8I047Y8QuQjAf16P50krQX84KjIVsJ0kM8NG5I5R1X9dhfYpuTph4RIArZIdTb+X4MMZwRQMXn42PDlXaTDYXS+lfiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rZvnrtiBnE8OwxCWVseknpfvGDktrQ61Xetjsck3p/E=;
 b=kKa+DUpJHtVPw6jyPHYr5gmfPtUp39sXl6StWSwxUS7aDB86jBmmdtXhY8PiYKo/LFejz8rtWIsCwfExlRcE/LEPR+oIBPv8qLMP0JmDDkfQsFj3CgaBHUiaqlxHWqUD7szDlFlrNixOkwnUXxkeYjb92JhosVLHLKivZXX07C/z4u6QnQ47M6zUWlAoftD0GPFp+VnrQg5pQiHXsWx/c6NH70Tq/TLR1Gl/qXEPoyVoZ8IAEqOyurmt3S/0DrVhP/SVouhJUJTN9XB8UGuEoB9XiFB1MQlBhxF3h4tq1ZuR6ci1wbaYZUo41U/5S3nVix1z/FZw25EQIcFLved+QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rZvnrtiBnE8OwxCWVseknpfvGDktrQ61Xetjsck3p/E=;
 b=auT6IIUhE016YdMwjVDVrj8j3LG9zDuSohfiRkzKvQbpHTMg1gFx1aTY2h+BoL8uNoOMH49PKV6Kle0/qtdYtxDL1PHiv19GM0gFjj+BSNS6OQsOCwLd80SK2ql9h7yVir0QQCB/lrEd1FfB2Qkaa8fyU7V9PDduVjBWUbKrhBzpqGuMrqi1gsqv60vK1rkc8+efuqZyWVLrWuZZFl8MpJCC6fnNtTdxFkrzku/fhNniHFQKuqpY7eSZC9yL0aHasHiFLm+bsGTDjvU8nlnwJsQX/wNpepIGx6rf1+KNFsqcVuNnw09seNJlOlFhDe4BEGiWcfzcb2AUUXK2PWxDuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by MW6PR12MB8997.namprd12.prod.outlook.com
 (2603:10b6:303:23e::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 12:32:24 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:32:24 +0000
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
Subject: [RFC PATCH] tools/testing/cxl: Let the mock return the poison list in chunks
Date: Mon, 14 Dec 2026 20:32:17 +0800
Message-ID: <20261214123217.74875-1-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0016.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::17) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|MW6PR12MB8997:EE_
X-MS-Office365-Filtering-Correlation-Id: b409c5d5-7b15-4b25-9ab5-08df59de4e48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|6133799003|261022105027099003|261022113327099003|261022075727099003|261009223027099003|261022115727099003|261021135927099003|261021121427099003|261021133027099003|261021130227099003|261021123027099003|18002099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261026135527099003|261026130827099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	W2dgzsqs1KH194Wz2QMKAGTKKHPS0YcQxcPNi3uPykcU9DG4K8cdKH0aHAHnnI5PETwFTiPkX10yJxeG+Q9yM9/Gae2yFpYJ213steXJ3T3ZEM2jYN8DqniUiZiO/foY143t0x/cFWZZPs1D7VFtM4rr3fCDXAkNFLessx89B+P9tO3bWzXvn4KHMPkBcKs4Lj5TAvzCcRpTHPYNpUWPFyoYzdc4eEWP72Hb0SdC01G/MBR2R2t6vd65TKnut/MgenCMffMY5Dcw8nWeRndVPFs6VInCLizLnCX4YCsDe/fFmlJjsJyJck/ChWYIRcuVqL3WdsCizQv7PZwUIydvvcX7ld2biTmjFIzLJS71COV0Wnl5EoqJcT2KwGTVICjPzq0oodBctzz0tyhPHzifKGV/VuI6BVzpvSBc14GNPsgM2HlGT8LojS5S6l5etXXr1ZV8e8IvyEwBG/9c6o4uYjFRMpYst6mWkZJ0XOFMPVdasgZevrhoIPnaWpaOFI3qOMfF5unapJWLTpcFOYSbftMurjLQ+uab+nl26kxBmp73dqScW4Ako10flSs7KAvyVvHv3lMep52JDZgtX9lgYnEg9TSB7sc0nc0O4EJjIIDNdmYXY29ZkXVutj4/R2gDvsynWgIUBnoc9hnZSIK4v3VvTy5ZfUZZtWE42hstSl4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(6133799003)(261022105027099003)(261022113327099003)(261022075727099003)(261009223027099003)(261022115727099003)(261021135927099003)(261021121427099003)(261021133027099003)(261021130227099003)(261021123027099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261026135527099003)(261026130827099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?s3kLFoYRI6yyxU2IG5wjEm31Mz74ioCzIrtm2pI0VSQc2m9um+XFobVBED6K?=
 =?us-ascii?Q?eVSnz6oHv9/rA9hWRJzdcgLperQh7ixexfLEGS/xV91aDBNPMbf3iUpk/EWM?=
 =?us-ascii?Q?XERKkFxvA85OkIKG/69h2wfNwcq5OjiEYrDIFQMtjnxqfc7H7Pv5TY0Z5Cpz?=
 =?us-ascii?Q?b30e5EtW5d047UrnhH9ILoPGn/T82nga8Sgp7BIh1gwC4ZNFHq88IKReA/Bi?=
 =?us-ascii?Q?nOgxuEs5yA8qywV56N7SVx1FS8SQuEl/LK0chrizoWSh6FvEZjH8wbBrKRfg?=
 =?us-ascii?Q?BE8aI83WbvjZlNbbU9l3xURvIjTBMT2NX5F2EWRar8ZskcUqsLYG/t52zd2n?=
 =?us-ascii?Q?prlPM8GFaVDGOUwGpA2bCpSVDVSm450yMOeYfxvMzXt28GMcHaIlLWzNcPl7?=
 =?us-ascii?Q?gAKlyVmEVsvLEVP5vik5N4sqgOQNvwiFFlbkqOQN0A1w4+J43CpS6HgS0TVp?=
 =?us-ascii?Q?8a2V69KuWbcJHaKjZfY7FRraiNb76V4xFJfXwbzEQUzcwmKiUhpqxxJU0JIP?=
 =?us-ascii?Q?7KBKOj5DcPgROc9VPn4E9K77Egh9/8I9eCik6qYl+QLxqvOTz16ljQSVhBVO?=
 =?us-ascii?Q?pzDyY+LbvdFeqIVvfqemqBbU95ZLItMCxFXzQ8opr6MjRwjVuEjsDMBQ2fbm?=
 =?us-ascii?Q?RY9GuHA4ne7KymBFHa8nRnXpZe7P+gtGUze+c+WLK+Z68iq2Tbyl8NtzD9C2?=
 =?us-ascii?Q?XvLyK9yU48AjaWBHeBkvmKuoRQCPcL8s9k+IOAengGAMCQhUF/uJTtKc8Uv8?=
 =?us-ascii?Q?W6nwQ4+gcOQ9y3Kr/pH1SjJHnIe1fcN239OBwvCJQqXtlh78FfTQrHBAIoqh?=
 =?us-ascii?Q?iO+AulfHtn9piKNOcaM/BeNydVCdLMmTWQH0xXPQBf6FEGWdxG2npaOKLs9S?=
 =?us-ascii?Q?fCyPNFbCovGl8VP2weY6MhT7CzjGhiJz45nTnrx1e7GgSdd+ALpoY+iQoMb6?=
 =?us-ascii?Q?KRYRp6DwRRj+eoA29EHYyK020KfmVCrVLqmk8bQ46QICCPGOgo16JOZKQiYc?=
 =?us-ascii?Q?QPe+9uzexby5GR26qMaLnq1bU7Han+fjqBj00gzZZg41LthBJMRK0vKUQNT9?=
 =?us-ascii?Q?/VXSn9CabXa7O7zolPJPEUe9L4qdNtzfcjCVlteqQmkK1ZBSKJJ+k4bD4oDX?=
 =?us-ascii?Q?gfUhkGomIHWzUGDyM7ZTNP/KcpbiZPgz3NyVMxrpdWJbrLs4jaoJA1NR2f5c?=
 =?us-ascii?Q?U4BOGmgRp5xPU4T+Xt2whJwlCoJhHtJokTJqXaDU/sQC7E3TA2XJb/MBdMlO?=
 =?us-ascii?Q?/nr9KSq/s7WSQGkNOZtBFkcD7gG7m9SD97JiH2Xskhf8eU8sf7/0lgk0abMt?=
 =?us-ascii?Q?GxTlAjfYSjZATANGXxbGwvzu33vSsug48+UUyXYrsX6pQOmV5rxDO1MSJ50K?=
 =?us-ascii?Q?f5UfcERkLc7RcDU08g97fkzAbOKwrF6cG7Vfn+RW053DhHHlpQ042M+eXacj?=
 =?us-ascii?Q?4RgfWM1spJYWxjIiad+7HWSKckAqqbe7s3FsoYSbPEc4nG+eLDKWo0QEsiZ7?=
 =?us-ascii?Q?W5plXb1G/3yO+IjYKb1ykRfjRhbPspY4vKJnHvOPvdZnzyf9wqrYYbcUhVRb?=
 =?us-ascii?Q?2RnjXlPovyrIzW9lI+M5S0h6x3z+ahBdG93qO8fAxG8Rd36rmho6/IwOrgnv?=
 =?us-ascii?Q?6Z0nRJea/+8s1asl42tiKt2avGuwtR2pQAEt+7UGEVd3viTl9BhlDI1ZelJA?=
 =?us-ascii?Q?3i0Ab+qlnMAwoAnu4mKD6W1Elbi5V6U1dZEHnEgoIMii4wXenYwbXNYMZSb9?=
 =?us-ascii?Q?MsL3Zcnrtg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b409c5d5-7b15-4b25-9ab5-08df59de4e48
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:32:24.3728
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p/Iv8ltfvmBLhvPvgpHugjSmTqp+4hHVdKjAu3XYAf/5T2uFx0sf+fJhfZXr9HoUB44EzteXTM+dAZ09TE9lfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8997

The cxl_test Get Poison List handler returns all records in one reply,
so it never sets the More Media Error Records flag like a real device
would.

CXL 4.0 Section 8.2.10.9.4.1 Get Poison List states that a device with
more records than fit in one reply sets the flag, and the host reissues
the command until the flag is cleared. Implement that in cxl_test.

- Add a poison_list_chunk driver attr that limits the number of records
  in 1 reply. The default of 0 keeps the current behavior
- Keep a per-device read position. When a match doesn't fit in the
  reply, set the More flag and continue from that record on the next
  request.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 tools/testing/cxl/test/mem.c | 127 ++++++++++++++++++++++++-----------
 1 file changed, 89 insertions(+), 38 deletions(-)

diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
index c740372bdaaa..d9646f5a01fe 100644
--- a/tools/testing/cxl/test/mem.c
+++ b/tools/testing/cxl/test/mem.c
@@ -24,6 +24,7 @@
 #define MOCK_INJECT_TEST_MAX 128
 
 static unsigned int poison_inject_dev_max = MOCK_INJECT_DEV_MAX;
+static unsigned int poison_list_chunk;
 
 enum cxl_command_effects {
 	CONF_CHANGE_COLD_RESET = 0,
@@ -182,6 +183,11 @@ struct cxl_mockmem_data {
 	unsigned long sanitize_timeout;
 	struct vendor_test_feat test_feat;
 	u8 shutdown_state;
+	struct {
+		u64 offset;
+		u64 length;
+		int next;
+	} poison_read;
 };
 
 static struct mock_event_log *event_find_log(struct device *dev, int log_type)
@@ -1138,54 +1144,78 @@ static struct mock_poison {
 	u64 dpa;
 } mock_poison_list[MOCK_INJECT_TEST_MAX];
 
-static struct cxl_mbox_poison_out *
-cxl_get_injected_po(struct cxl_dev_state *cxlds, u64 offset, u64 length)
+static bool mock_poison_in_range(const struct mock_poison *mp,
+				 struct cxl_dev_state *cxlds, u64 offset,
+				 u64 length)
 {
-	struct cxl_mbox_poison_out *po;
-	int nr_records = 0;
-	u64 dpa;
+	return mp->cxlds == cxlds && mp->dpa >= offset &&
+	       mp->dpa <= offset + length - 1;
+}
 
-	po = kzalloc(struct_size(po, record, poison_inject_dev_max), GFP_KERNEL);
-	if (!po)
-		return NULL;
+/*
+ * CXL 4.0 Section 8.2.10.9.4.1 Get Poison List (Opcode 4300h), More
+ * Media Error Records flag: a device with more records than fit in one
+ * reply sets the flag, and the host reissues the command with the same
+ * Physical Address and Length until the flag is clear. A request with
+ * a different Physical Address or Length returns the entries within
+ * the new range.
+ *
+ * Model that here: a reply holds at most poison_list_chunk records (0:
+ * as many as the payload holds), and the read position is kept per
+ * device and starts over when the requested range changes.
+ */
+static int mock_get_poison(struct cxl_mockmem_data *mdata,
+			   struct cxl_dev_state *cxlds,
+			   struct cxl_mbox_cmd *cmd)
+{
+	struct cxl_mbox_poison_in *pi = cmd->payload_in;
+	struct cxl_mbox_poison_out *po = cmd->payload_out;
+	u64 offset = le64_to_cpu(pi->offset);
+	u64 length = le64_to_cpu(pi->length);
+	struct mock_poison *mp;
+	int nr_records = 0, nr_max, i;
 
-	for (int i = 0; i < MOCK_INJECT_TEST_MAX; i++) {
-		if (mock_poison_list[i].cxlds != cxlds)
-			continue;
-		if (mock_poison_list[i].dpa < offset ||
-		    mock_poison_list[i].dpa > offset + length - 1)
+	if (cmd->size_out < sizeof(*po))
+		return -EINVAL;
+
+	nr_max = (cmd->size_out - sizeof(*po)) / sizeof(po->record[0]);
+	if (poison_list_chunk)
+		nr_max = min_t(unsigned int, nr_max, poison_list_chunk);
+
+	/* A new range starts from the first record */
+	if (mdata->poison_read.offset != offset ||
+	    mdata->poison_read.length != length) {
+		mdata->poison_read.offset = offset;
+		mdata->poison_read.length = length;
+		mdata->poison_read.next = 0;
+	}
+
+	memset(po, 0, sizeof(*po));
+	for (i = mdata->poison_read.next; i < MOCK_INJECT_TEST_MAX; i++) {
+		mp = &mock_poison_list[i];
+		if (!mock_poison_in_range(mp, cxlds, offset, length))
 			continue;
 
-		dpa = mock_poison_list[i].dpa + CXL_POISON_SOURCE_INJECTED;
-		po->record[nr_records].address = cpu_to_le64(dpa);
-		po->record[nr_records].length = cpu_to_le32(1);
-		nr_records++;
-		if (nr_records == poison_inject_dev_max)
+		/* A match that does not fit goes in the next reply */
+		if (nr_records == nr_max) {
+			po->flags = CXL_POISON_FLAG_MORE;
 			break;
+		}
+
+		po->record[nr_records] = (struct cxl_poison_record) {
+			.address = cpu_to_le64(mp->dpa +
+					       CXL_POISON_SOURCE_INJECTED),
+			.length = cpu_to_le32(1),
+		};
+		nr_records++;
 	}
 
+	/* Continue from the record that did not fit, or start over */
+	mdata->poison_read.next = (po->flags & CXL_POISON_FLAG_MORE) ? i : 0;
+
 	/* Always return count, even when zero */
 	po->count = cpu_to_le16(nr_records);
-
-	return po;
-}
-
-static int mock_get_poison(struct cxl_dev_state *cxlds,
-			   struct cxl_mbox_cmd *cmd)
-{
-	struct cxl_mbox_poison_in *pi = cmd->payload_in;
-	struct cxl_mbox_poison_out *po;
-	u64 offset = le64_to_cpu(pi->offset);
-	u64 length = le64_to_cpu(pi->length);
-	int nr_records;
-
-	po = cxl_get_injected_po(cxlds, offset, length);
-	if (!po)
-		return -ENOMEM;
-	nr_records = le16_to_cpu(po->count);
-	memcpy(cmd->payload_out, po, struct_size(po, record, nr_records));
 	cmd->size_out = struct_size(po, record, nr_records);
-	kfree(po);
 
 	return 0;
 }
@@ -1314,8 +1344,29 @@ static ssize_t poison_inject_max_store(struct device_driver *drv,
 
 static DRIVER_ATTR_RW(poison_inject_max);
 
+static ssize_t poison_list_chunk_show(struct device_driver *drv, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", poison_list_chunk);
+}
+
+static ssize_t poison_list_chunk_store(struct device_driver *drv,
+				       const char *buf, size_t len)
+{
+	unsigned int val;
+
+	if (kstrtouint(buf, 0, &val) < 0)
+		return -EINVAL;
+
+	poison_list_chunk = val;
+
+	return len;
+}
+
+static DRIVER_ATTR_RW(poison_list_chunk);
+
 static struct attribute *cxl_mock_mem_core_attrs[] = {
 	&driver_attr_poison_inject_max.attr,
+	&driver_attr_poison_list_chunk.attr,
 	NULL
 };
 ATTRIBUTE_GROUPS(cxl_mock_mem_core);
@@ -1626,7 +1677,7 @@ static int cxl_mock_mbox_send(struct cxl_mailbox *cxl_mbox,
 		rc = mock_set_shutdown_state(mdata, cmd);
 		break;
 	case CXL_MBOX_OP_GET_POISON:
-		rc = mock_get_poison(cxlds, cmd);
+		rc = mock_get_poison(mdata, cxlds, cmd);
 		break;
 	case CXL_MBOX_OP_INJECT_POISON:
 		rc = mock_inject_poison(cxlds, cmd);

base-commit: 6b178a07f250df126d1d2f156e6918d6bf166321
-- 
2.43.0

