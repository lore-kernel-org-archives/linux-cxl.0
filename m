Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921976;
	b=J7/wCq5BQ6+JmH6L1DocY9QVxCyeHOZfkpTSYEZxNst4QJETWlYTdaj/keqeKbYrswtT
	 Yr0PFfw9EkSkf0Qd0BsHKnoTblmUCxGWpeDnmJjWzrj7cy21wCvffS+4oIHsmpF5LUqRL
	 yPgQfHq7UH78soBW+mZc+UMLKOnoP2Z89a9k8nKxsvf9o9Tvy3FDiMwqeLkcyjywBdVeB
	 o/34w5q50xFQkQYwXpXXQW3OwK+TfXL33xtREDn++qPEffj89hRCJGy3Prnw5RiiB5/AQ
	 3L+3kVpO6VjFYI/9yUAj0/M+5zPRJPj86KHpoIaFuARwkQrLVzNt/erUgiL4p3OzQaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921976;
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
	bh=g5Y3NB8fK9P7V+Jv4LSR7n7UVgz+MiqEcovaruAPHo0=;
	b=GXVtXm2d6a10ZEbzpbEo7/h5TO24XRO4nWamL7lhbS6rtsufbRtxhLwF2O7fzMeCG75/
	 qU2V7k400ctaSsb0moAwnOikLYBapB5A/CI9Tp1kjU6PxhNAas0ABKMsyyFRLSirdEtaA
	 QQ8Z8/37BVkiA6sqwicHaeX1Zcp3G5hroR9LR/A6h1pPTCv+zWoFfMJox2R4ezTjELSIe
	 JBCBCompnEj5p0r2X7jgguoRsv1xtqDlnxxdgLfC2AtLsUoqYoBiOO9E1j/kZdyrdIC7a
	 KQOJPy0wxd6kmXhmEgPENs88VyZTVkWImu276RTtT4erbTChxC5SOZNTJwwMcI47Tag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LCiPbes5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012027.outbound.protection.outlook.com [52.101.43.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36B2606A31A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 06:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LCiPbes5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GrB0iaHg3T5q0pNKctohJ5yO8dKAAM25Dbi6OybU5TWfZOr6k1KiapbfRQ9S/jW1kxN47157elAfKvP8017FSdqTKIKpLIsPiL81L6t2NALhP6L+9vgQEugbOUDp/cmUpPfU8wEfKdmPAnh6BovRagPW7mICE3Axf8Op+ks9HQ04j3R7egSm6m7zFEeYIkpwBKpLZc70pPUR+njlYkUCAiKGT7R7nye+n6QCFVxnK8j89hwtRQT3L0m+tpVOIROockEIw9Qq9nnCxla3Pgh3Cs2xYuo6G0M6mO2vIeZkXhocdgd7qvUr3maOTPrupVVkk31XFEM4TX+1IlgiYp1uNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g5Y3NB8fK9P7V+Jv4LSR7n7UVgz+MiqEcovaruAPHo0=;
 b=ggUPVB3548y1mMBHmrblGITud+Ts7SJ1wXIkrZgP3XMpR4UoCM2yqCcE2apKB1qhuUwmb2kSEpmVOv0oqjXnb3vUrgnOVinc+128RzJ+04RN0r79/IwWqbWyoN5pqy0J2dkcAdHlqp/G+mYnqHOXZJopjqj+gxr28RRzoQ9tD4WzTpq0x6lU8BrvwUQ+DeU6ql+0hhwMmByJUJUcA2UXhUQm1QHSQaEaKN1GwQ5mYq9QT/JKXF3T8QTEJNXrlqpvGadvezLKMilxwyJFevlM0FsPIgXsJN0RcYa8pjLn6JHH6ww1yy5TKaMOxBna/n9zGT48TtQPai+MVIo2ayevVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g5Y3NB8fK9P7V+Jv4LSR7n7UVgz+MiqEcovaruAPHo0=;
 b=LCiPbes5hdUxk+Y7iFZIm1q4+0btec/ljG+deDMKE1dvAt0vSTniAgXuLxL/L66IrIH3sV0XcFlkfc+sxdtbGoRGCvbf1GS7kXfiTMWWVrw7UjWcnXNrv6aRWJEFOpid1p1QGCMK0fmdbG7u+A1NYxjeMjkPpW1vHickGOhMY2uZkPi9ARiVdFQG9Z+d5eOt8CBhWm3ow1QqkcxoV9EWg/EIO2OLec9dLoecKhtnwmxBJH5ORUdbeCNQUwOY3Tg/FPtTe3ZNSh+SmkwNuUjIOwv3NJeXr3X8kCa8lCU+qr+KIzWxSKpM0YaNlQPcaJVrHcxsX2TlYdj/ZvZLeYwPTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by IA4PR12MB243497.namprd12.prod.outlook.com (2603:10b6:207:12b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 06:46:13 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:46:13 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: jonathan.cameron@oss.qualcomm.com
Cc: qemu-devel@nongnu.org,
	jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	farosas@suse.de,
	lvivier@redhat.com,
	pbonzini@redhat.com
Subject: Re: [PATCH 1/2] hw/cxl: Handle DWORD writes to the mailbox Command Register
Date: Tue, 22 Dec 2026 14:45:57 +0800
Message-ID: <20261222064557.71974-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221093949.00004247@oss.qualcomm.com>
References: <20261221093949.00004247@oss.qualcomm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0025.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::12) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|IA4PR12MB243497:EE_
X-MS-Office365-Filtering-Correlation-Id: 927f6ddb-b304-4e18-f51e-08df5ff744ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TWAyLVk4EClGr5FsS1pmwSBMI7xnC11aSg3IiOzSqq5S91JkmnrCw+AvlnLuS7MVmtqEdQULggM45J+OWZwP96scUIl+cBDUTGhSKIPG6PygtHb6mOvLBJHfllany8dEl2VTMQjr8FxJfrSIRt/TkoVV8KfbG67ExOVzW+EACwO/Jwb07mrI/ThSsgjEaxPJfIzZj0GK2eFiMtvihbygFqXxqohJ1DtRX8GWEYKybMHyGkedDTokbpmitmfO9DhYmsZl8hov+bI57aybat2R3UiKSQPzpXYjXVZpnASkM+jArgN0hcDw7iNBJ6+7/NYb2PoN+LBuT16g9XXGgTXFf3zdraEleUX/rcMUzxWuBRQZk9F7TRrwTTME5WNcFZRiNPrrxOzNSh8cU068KJF+LUlimEA2FuWUg20HkAKKwjf3rYCabPkx1WAupBQv95sbrwVBXygWFNe5DOs0/pTNkJyHUXbp4rtAZE92E23LCl4lMys7qLLe44wgRGY28q2tpLFeNyRR/8PHB20P91zqRsoqK+Bu39aG2h/rzCW7uirfWbALXIVY5oWKnV9UEnVY6krUJh4kdnr4Z7OnKJU3rjE1SrD2UHaGOZSlT4rUHEnDdJR2YkUZS51XRPe+SBxKJRaQhS9XAISqCk/7MDAfjxbxDK0xhy4HTSwaiQCIW/Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PI+luXBh00S3vTlLcjw8VzTWO847MmVWGMPE13Uw3ChcWiKBDh6ZrBngsDeD?=
 =?us-ascii?Q?e3OrIno7gzzFng8arlZQRP80pPks/jq+wEMuDFAwfXBOBgXNKZKqZ4Iufqdf?=
 =?us-ascii?Q?Udds3ueiqjJU0L4hgD/zmBA37InkBPZbUanYkEykS/ouX7tHFlA6GN9EtlDP?=
 =?us-ascii?Q?9ZZDc3AQGtlPAAlPY9qlxiC+e650lO6KwcXUyKYts124Mv3OctcUIqrFL33G?=
 =?us-ascii?Q?7EE/bEQn80jKF60s3VfQT+NKWS9vSA3+X3LZ35JzDUUAWH+Bj1nlCA2g1S0g?=
 =?us-ascii?Q?UfuMHbEHA1y7d3qC6RYezjlbXLuyt6fpiS2WyqruRY3KhzqRCUyMTrnUmFC1?=
 =?us-ascii?Q?BgolsFHUNGB6C2X3pZjY8slVdXNDxp1B8VbixqzC1/b1Yi5/G3MDfhFw2vR7?=
 =?us-ascii?Q?EChBFxbcTy6U5t/cmPNUTMjbKAMoVrQieM8iB61uUM+6iPqM1fM2ARtNHMhD?=
 =?us-ascii?Q?L/HQWP+YauwCIcUabt4YVoDo1bZnhupT9sjxknBkvmowOfc0A1jZVtQe0+8e?=
 =?us-ascii?Q?TrmUk0vuhIShrn/dx77fFptw9ORZWB0hrmAMDnfnaxCqMZ7ZlP1znrZm4wt4?=
 =?us-ascii?Q?7vtZr2FoZLXoAqIObV4+yw8drKGArl4Ol38cpODZR/PnMH9NL6lZ+Op0TMFV?=
 =?us-ascii?Q?nDMrghGsIGDvYGY0yOLEEXevAqGnVdhCW8pvH+H3Hl/RWf1Bw2GQZEsO/LKw?=
 =?us-ascii?Q?7X6B4RSlHwju6awoZnC30LHCoDEvht4JW/PtOLZBuFR1ApN53DB6xO3aYFom?=
 =?us-ascii?Q?dJVO018vsfNYJhhEhbEKuRLCTlBj1ljuP6t/4NNcAcbDD+gPSAWwlDn+0xm9?=
 =?us-ascii?Q?c572ycHfREMTzQGZFesFSweQ5le/xsu1TWCYR+r9WuOhS1zsaw9dytDnMG1s?=
 =?us-ascii?Q?gdvsPNr/iDkaSCk5RlToVxfg41my2ZG5iYaImyE7jIwIxpC4UCZKtdX1IVf4?=
 =?us-ascii?Q?3Ptsza3kCyKsMmqn7FTH6N5BMntFoLPec5Kxz8MvkIPfT4/4cV97OD9oihmc?=
 =?us-ascii?Q?O2iNQ3g+KmmhFvTiMgeEUrdHv3JOyRiikGdKZnMyFeT2Gc5FhdEoe5DjUP7G?=
 =?us-ascii?Q?3UFwN+puILRPpBfQGx9XC1vxQdAoXhY/C1TjJzCDmU2ZYO8nNHKWjcWZFJPJ?=
 =?us-ascii?Q?RHoWRhJ91vmV0lj+VRbkzGXyji91GKH8kXml9nQsRaVIOFUWqTzTme1uYm0E?=
 =?us-ascii?Q?06k3WfZrY1fZDqlWzufn7UQlqG2R7unAJ079dSOY4L4u5vhHRhH7W1q5A+g/?=
 =?us-ascii?Q?K0LxNWjTQkcLGAoAAE4lkvSKTTSOvoIlQ5a7I1qOdrAx9XPNs4hmHUZiDssZ?=
 =?us-ascii?Q?4QJz5HJzzu0mkrLerX9cNGEecXWhglIK9EsnODG5Bsha3hMaIx8XL9CSCxwS?=
 =?us-ascii?Q?axVfYldTmpvayc1sYvm6WGZbSA+s7NRjWAh9HV00S52bGmwSO4of4hCksu9j?=
 =?us-ascii?Q?s9Wi6Ma9nFLtQztOwA9HFFHXGfZODki0D3UV5khI5l0vxSp8+HXuTPvBX7qg?=
 =?us-ascii?Q?6Q6jlYN94JgpFjUncPTrv7k7eD7ssdgU886c01G2K92dt98+EC0ZKcaNd/uy?=
 =?us-ascii?Q?EhonoGvIlUjabhs8mDHbix0EANsTGaFrp7kUIBbyul89A4AM1P+JVN/oBDtG?=
 =?us-ascii?Q?X4kXrq1fuievLK77Aty2t6syU9L1ZI05LygkEqkNsnKvBC7j6EPqWjftsstN?=
 =?us-ascii?Q?b7bHwRJA3935iebSEpe53yLSpFIw90g26eXE3jX9mUerGqCxDJyPEppzxEMy?=
 =?us-ascii?Q?uH2C79H+IQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 927f6ddb-b304-4e18-f51e-08df5ff744ea
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:46:12.8890
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QCD/e1filKKGGcysbwPjbC2KoBcsaLNa3CdwYGbfpg9pEbx5ah54ejZ0+di9XoH6GIkva7VqnT1iFWdXkZ7LaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB243497

> Why not fix it in maibox_mem_writel()?

Good point. In v2 I'll keep the size dispatch in mailbox_reg_write()
and handle the two Command Register offsets in mailbox_mem_writel().

> The reg_state32 and reg_state64 arrays are in a union.

I'll keep the deposit64() update there. On a big-endian host, a plain
reg_state32[] store at the low DWORD offset would update the upper
half of the uint64_t used for command dispatch.
