Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929374;
	b=h1mhc7336WHlWNxzEQMk9YGFly/nLz/pX5vDwbwQ2aKwnetVW+s5CMKT67fVgDGhUoeL
	 ChY5Au+e1vDxzK0JuetmK++uTuym84ovx+y7llVjdae2HpJdob/HvG3w7+GXG4HuaWAbQ
	 hKjWTAu93dGmxQCFe24hF88TGWq0HRLWfSBwijWDbC9sMrgS7YRKMn/+TXDYP5hWMvjZ/
	 5PGU52ri4owpXf0gNK9fFA7JNpqfQioCgFFgjwTc42sBcx3L1Ilz7I04RT7lbxIhr+C//
	 527RrDIo7ei5BY+W8FFrWB6/8fBatC4JJBgDc/t/b/GvJR2dkrX6YPXteasjafBNZRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929374;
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
	bh=5oVEdHRc5V7vQu5LSgwOfZ7w3wC7ngio+FsUcemFIp0=;
	b=kDa/3CiDXNv1xPe+7+St3uhcd8pZ6ssTuQaftyxEe2euT/B71KMZqYP4Hmge9eRoq3Xi
	 9OJn9tQLr1tCbSJOTUunkanJKXtsMh5BEWiVedloGGbexyvdcj3fWU/sYusAdCBX9cKEp
	 dP/e9OC5IpzJq8Mvt9AVV4PP+LOUzVL886h7jQ/giq47nYyRXo1oLq/TfXUDDZgOsyqR6
	 TSUV+ke9WaK0C1VVeFndKxDyJaZgbL68PFLKFLpMNsUkdc6tcIT8ThWQaHNojNyaqEDmT
	 p68mwouelp3mbTpyEhqE0zaCObnCBVOiCsUdkU1VfPsoHcHiA185q6Uuzf62+rHkNXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cCaCqX1A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.5
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013005.outbound.protection.outlook.com [40.93.201.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62F0606A31A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 08:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cCaCqX1A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hx1up9J99ifotJWAsH/nYhMpMShB70PXE4v+4MOs495enRwqV08HcXXSvJMTPMTW3bJeNsEaCcuZpbKv6ZUod+TywNd6hbxBkwgLA55GMavUH2EFvScZs6ICRNcYVB4hurInfNuOpkGUjRy+UX62s8d11gmUK7wtPw3snt3FqygkjstM8xq6IEWIhvp2P550X0gtPV2EMGR/G0AsZNqnEMRIHzstcRAlieHTK+GNap7gKDK6j+0Q6Py1eZhLdF4CRgLRmq3lvhGxRWvPzdf1b0H+6LT3qbbxJE3L4I+JybIwS2d5+YBYh5CNmus3ik97bD8X0dt9KQYzMPok3wAWKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5oVEdHRc5V7vQu5LSgwOfZ7w3wC7ngio+FsUcemFIp0=;
 b=VYEfCAjUpwxClxV04QctUrNSsbQhumJon/xg0W2NulQJ33AohjJudrtkEEckdR9fSA3oBgz+nEKheRHz4XG6TqjG1egcbaOSFxOzmcm1ecAjQqAdUjMc2cpVV2GM5gr2GMI6A+sKlYeW9dlqP1RuYK5OZMnzZbqP82lwPM6+BUvFGZ2J1n+9MxSWz8EGboZWajLuIgRtcJUW06QSKEeFoM8MjVxCq2kH0bc1UKHPnjoXw76WmbkbSIdoFPLPeEDs7nxLVzArO8dvWCu+4GuNlFDh6T2uOniYzxC+PYm0Vsh2Yof8QFksAIG/LmYrbXOPbUKht4Yi1W20lkzcYdtMFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5oVEdHRc5V7vQu5LSgwOfZ7w3wC7ngio+FsUcemFIp0=;
 b=cCaCqX1AjaZubCAFmLeGgyp/39efIHkC6LFbv0t0DM5N/wBrNvdd3cTVgiEkokcuczA/9c/aLVjTcVMO9eSP8sK60Dv2n8COC+mm5RAxTPz/re6BEwYrY6eEnHtIjJicttiAf2SWUO2lVC+0KkVTpjdLdmL+5RNjLy40kPDBCsX2om625rNrSwZlcInI1/nC10uOn8fMr8T4iD41HTMSPD3raIE+gpmaZWKrjhCSNetAbQboYPFcs9gAAz8G91/WVC/ACmxSpohzUbXuGgCAnF765CikU7kUPnKJ6LM76zlepZUO0MEXznR+QCapRZQ0jLUDdKjDliWaH0ExscdYag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SJ0PR12MB6990.namprd12.prod.outlook.com (2603:10b6:a03:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:49:30 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:49:30 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	farosas@suse.de,
	lvivier@redhat.com,
	pbonzini@redhat.com
Subject: [PATCH 1/4] hw/cxl: Ignore DWORD writes to Mailbox Capabilities
Date: Tue, 22 Dec 2026 16:48:50 +0800
Message-ID: <20261222084853.99230-2-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222084853.99230-1-kevinhuan@nvidia.com>
References: <20261222084853.99230-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0057.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::10) To LV8PR12MB9358.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|SJ0PR12MB6990:EE_
X-MS-Office365-Filtering-Correlation-Id: f1bb7ffd-eb24-4ea3-bdeb-08df60087e24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ibFa9y4TiqvekbVYeqgLZAPkojk5eMUxwdSpmF5PGF1IuDbAwX7CA74rIkMdAe6vHsDwiqRACLoy3ZnayX0rPEWbW2gvGvsAM1niCx7Z+LLTRHdl74zQ0lGA4ttCykt2tIBkKa8w2movCOFdlQmahpFtFvsFVqPJ8/A7h3SauqVEHsDsrFbND2q3M60+O7d/s7PMJYqHONxJsSyReYRt4svVQtD25Q9+V/iJLJpKUfDH0JckHuxHaoAkWb1Z+h2Koa8W0kO8alYRaihfOaLx8iNwYV5nSgyg1AemPrTzB2TpiBvYgUKdppeRoWzlwUxEoSA9P9zAzFAnfIRxE0PMF6HMltcETIzay2kIDZdSBcWoPxk47az/XaTdqKhXkAFw0mKmFRqGMCohUHFQTNmKJ62U6KL559m1xMXVqVTjqI1NaBTMMPaIpRA09ObqbVtm9RqzqAoADyJq0xraw/R53TbBiQDPHPaqqa/BbfE+T/dIBRjUjq1wG62mGGj/3yI0b5wKhhDBa9dALqUNDlWB1KVxpckSJTpyfjJD3vzw3G+CACEoZLN09AACAX3jvROonXVA/XMlY3x19CaTRjAQcBLnnFIgguVVtCnVGtlvKcz/Pq67gGKZrYyLBZ9gSoNl3hUZEkZoNNRv/lrjKRF68wG6ScLWRMaJMM7FD+5FFgU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?usp5WhlEayss83v5F8ui6LSwwd2GsLQ77fyi2ae91bUTwOBYfr7H/pOcVYlZ?=
 =?us-ascii?Q?8gylvRwLx2EyOnOHvR2LuHa0fk8JAbOQoviQUtcUFCMYEpwyVFeMTQkhHXLJ?=
 =?us-ascii?Q?jufSnhrkSHPHDKiYGih3ZkBYM61s4FLLxwJ6hjcjbnkin8B+zdD6NW8k128Y?=
 =?us-ascii?Q?u6Yg77BA5GRNBXCAjlE1bCBpw0pxCQRpSaz41wtPv+EBUECwoQow+h0FsKIc?=
 =?us-ascii?Q?nVT2N+MHljYjhnHFnMmK36SGLZF7UeNg7Ltxzgl8u/G9kVSnV5C9z21yne8n?=
 =?us-ascii?Q?Ck+TQjPaYuZOTGHJtS8EuWuuHFjviXQI3BulkDPkTzBJEX9fERZc38ywxf70?=
 =?us-ascii?Q?mvWh/y3Ty6Tr1JLC17GJc0+5u7HOZtAXKHTM9kFp5q3bgRqXtgkACqi0ug8T?=
 =?us-ascii?Q?En8kudKK5mo3JLZdFDJbWAPpCN9b1p+EKTSeoGDUQDNY+qzcZ/BjUCVB/P1N?=
 =?us-ascii?Q?q1qQVKnLCCdoeBiPnDmk4t8yvZra3r2V7NRx+DcVN3GsAUQrwtRwo1pi3qsz?=
 =?us-ascii?Q?HTa+IUxZUWfS0XCJZQEwrXq/aAtu9MWt5vs9hRqnYkYGnokwnM33Kw9RzGpJ?=
 =?us-ascii?Q?ky4tuHb8mODyy10imOWEu7SCt/SRqz05uD1PHcUQH8Z6KPIMIkYIW6dUBYe1?=
 =?us-ascii?Q?wBzQWFxqD8zOFe5mcUANzMfqzM6CMLmUo1udpKLr8EtRj2lshVznpPjMdUga?=
 =?us-ascii?Q?ASFmwFzWFgULK2MnX3YbGuM9mVOSgtoC5Dk7632zCtOxkv0jBj3SeAPaeBYx?=
 =?us-ascii?Q?nJoyGsOYDlZXI4gFjb2Wod0DTimU1eH9Jh87TYV3NeKddVKERHkTfSFyJ+uV?=
 =?us-ascii?Q?+lg3LJ6WvomxKrHXKyyqx4fwhXVjMCDWtQQKkWljAs4/fvDUxP+VgDK3yytK?=
 =?us-ascii?Q?A0RrmhPGlo8oIwcrU53r3quVZo7MnNWN0Oq7uUjcMU8tERnLu6R76oqf0lxP?=
 =?us-ascii?Q?VFi0uuewW+mjzf2JaU0ZtRi9bfU8fl9NY+hN75fyV5qAxbj5jS/+7LZ1NMSr?=
 =?us-ascii?Q?MSG21URB4uVDA+Q86vm13d9BT5kIWn1Y49hO9iDqv+KVBetktYVz7KNw4CkU?=
 =?us-ascii?Q?sb4iw3y9tiglvle8qHEcqJ/xJ+ikvy/3FBzB7U8Dgjl6r8woUgp6cRXpnaBq?=
 =?us-ascii?Q?slLLV5XevS6bM+FLOeXCCxEgbUtzooi0TOPV9yFtLYD8q2hLKTpYL6oS0SB6?=
 =?us-ascii?Q?KzsYivaLd2ecyZujLAvzbS1H3M3U0PAST33Ob0UN7AS4naY80DbQ9bZUPiue?=
 =?us-ascii?Q?qLb7YaFzs0BAdEjhy4PCvIvDILyDsaMeK3TKBWLecR1SMBTMynX413vgqkVQ?=
 =?us-ascii?Q?fi4xFgtnrIl47xa/yzbZo7uQC2QWj99DKCQ2p8g53Q7W5u/HljTs9kCaZ0i/?=
 =?us-ascii?Q?VBttGDIrKRxrjdzkf2PRBRe7MhKWQgzWn9LiX1N4/nOsdfvYji6t2bHSnbWF?=
 =?us-ascii?Q?0ZICZKHQW099ZaaqjjqAGM2QD03LJ+5gJF1qPkoTCN1/FE+3HxrRU0MvzB0r?=
 =?us-ascii?Q?tvq9jqacZHzwsdStK5WjsIP6rutfBNW3WvS3+Kxlnr6n8pr8Zz6TKT4cHl0+?=
 =?us-ascii?Q?L0EAmV8X1w+57hW4OPYGTUjbUmsUxgy5b0xqdvNOhsX0PM6tSRk27qs0y/nG?=
 =?us-ascii?Q?8k06+cxmEjPWoT+nW2ylDSVDngP+my3f4hzNDo6K7bWe839tllGj0F/We3f+?=
 =?us-ascii?Q?5wMTpxEwUbJZIoL3Fkqbeo41XLOgPgcbgMG/8+/gr4xw4Bdw8DAnU9xy/cfG?=
 =?us-ascii?Q?miY0F3OzbA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1bb7ffd-eb24-4ea3-bdeb-08df60087e24
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:49:30.3241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OzmXkiMWDWLz25LuwIRWbvMrDwjErsPGmIRMRa95sqd5PWPQEHiaCyxUl6H7lMJUXREoaRBml7dhSZVJbV4u7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6990

CXL 3.1 section 8.2.8.4.3 defines the Mailbox Capabilities fields as
read-only. The Capabilities case in mailbox_mem_writel() reaches the
common register store, so a guest can change the doorbell interrupt
capability bit and read back the new value.

Return from the Capabilities case before the store. Give Control its
own break so its writes still reach the common store.

Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-device-utils.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index e150d74..9665144 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -116,10 +116,10 @@ static void mailbox_mem_writel(uint32_t *reg_state, hwaddr offset,
 {
     switch (offset) {
     case A_CXL_DEV_MAILBOX_CTRL:
-        /* fallthrough */
+        break;
     case A_CXL_DEV_MAILBOX_CAP:
         /* RO register */
-        break;
+        return;
     default:
         qemu_log_mask(LOG_UNIMP,
                       "%s Unexpected 32-bit access to 0x%" PRIx64 " (WI)\n",
