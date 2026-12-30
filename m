Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654224;
	b=E32AfRlRfgZvPuTdrM0QE3W8ID42bJXbpxNG8wUYXJ8EK1VBmu3fwMWyg0/wHu95soso
	 uHZJUrldN3Xy7/Owvp0+3THIyeigfBZZaVKkxGbWjh6nPQOOouSmXSzE7PSXKNO0Ar++5
	 wYkteP7WlBh8FPHSp1t/3GFAIsXcWhr/OoApSjRTkFkyrmWBUwDfAE84GLq00OE5oVjH5
	 z7MbCWZ1N9NSrlF2V4P9bMhQMQkMKRqE73AsYh5BvhC/6w78pvD0MnEz1J8CxbOVC+1RS
	 45fOS5GjigmE+0jNltERfcLbVdkl7GcRYz3T4u374iCU4ooerIGTGPrbQ0K1voLZQrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654224;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lE6GYkuk6IGDQMcb/zdijl0rHnxDxSsoY1q7juljav0=;
	b=1/kA1qVpZJmsS7SPKwcgVCLTTIDygFp03TfMf200Yz4J17/gk0dSBe0YJ3pURl4+rBdU
	 1M2sk65hnB5Q9Vw/8I/rZtS9PqZXluo16uSff3S89y7sALU9dzGcK961CXoj4vEvnuopE
	 ITQw8IW8iA8HRAPDZf6sBsVx3ON/Na9eKBgj28tb6hHG90GMt6cWu9o9UaThL7I7WkO/+
	 WW0dxSQJcnD9TLMDD1vwSIBUB//4gOmgqkU8Jns1qB0yxs7TQ5qRiuCDN+pjfezyRxLeG
	 dXgHgrXdX19R7G+wrb78c2XKsGYVpZXFX8B+E4ypLfJ3tY6+X2nTTO8y5jZtw2T/ZMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a+nmHxo2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.27
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011027.outbound.protection.outlook.com [40.107.208.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3724F606A31F;
	Wed, 30 Dec 2026 18:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3724F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a+nmHxo2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j00aKxuYmAu/0WFr1V7a68P98cO/sLJuzoJSQ3B8zAX08xtxiRU7hvSmLy93cV3ciTlNhzb7tf1xktpaT/RUDFypiCJtGU+1nyxwncUwB9r+JA9BAOrwSaYB/dEPGwt8BK6m+VudjcG9jycv7Ejk/Mot5//HtAEYZ0rs7SqbfesSg3NTJxAMtCY4ClYVe3Cjrzm0R95FxxaeOELvy3ka9FrB+U5NfX4Anfq86lAtaRyGE4C+ecE2d9ayCU0OVn2OjaQuoz2nQPtQooluVKmXLeQPVvYar1rotT1WDKHsuwULYR12HnzG+ea/JGm3DoSaCE+74dPXEaUWLFFFiUIWzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lE6GYkuk6IGDQMcb/zdijl0rHnxDxSsoY1q7juljav0=;
 b=uTJqiocWK1VsImBotp5iD0x1Vk3hlybev+WMG9FgX4SJB3QsMrvE2pD9tZsIpdsbDXl7eUyZCo81trR+6mXk7YvE4LPJQ//vW1agruOxAHuGEvSqAX7iYX5CKRT7n7kdeI6zTFm6vSUf8+pO/UIoB4mlSnlHS41ZTArGkZfaxXhMGHGJeCiEffu9Th01wceExUkJVVCh3zUsnbfGiHPR3K/wwNmK/+1QSQn4R5VGL1gBk4/x43L6Egk2sGWbUcuVPDKgu7uHS4oW2rroN6w9+4QZGaVO9Ro5HO7mzf4CqzQc2nREY3NBxwx6R04nQx75nPorR7L7DOsa36LcrL78Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lE6GYkuk6IGDQMcb/zdijl0rHnxDxSsoY1q7juljav0=;
 b=a+nmHxo2uPNCWHjBKiY69LbCj5WhIvYGwoCCACCm3h0FtrLt387acmt9RevWyjNhGaAhU3tmdBvGwBTBXJsRNcnJZAkVkkuP/jR561r9F0Y/9mROww2HM1+7pV2Emx3vZrgZy1sp0nOpcg2DvI8M7nrGSYh4g7I2p/f1SJCoJ60=
Received: from PH8P220CA0026.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::12)
 by CH2PR12MB4117.namprd12.prod.outlook.com (2603:10b6:610:ae::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 18:10:17 +0000
Received: from CY6PEPF00000049.namprd03.prod.outlook.com
 (2603:10b6:510:348:cafe::a1) by PH8P220CA0026.outlook.office365.com
 (2603:10b6:510:348::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 18:10:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY6PEPF00000049.mail.protection.outlook.com (10.167.247.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 18:10:17 +0000
Received: from [10.236.176.235] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 12:10:16 -0600
Message-ID: <7b55031a-36d8-4c1b-8947-f8575b9920a2@amd.com>
Date: Wed, 30 Dec 2026 12:10:03 -0600
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cxl/region: Don't read p->res after dropping the region
 lock
To: Alex Guo <alexguo1023@gmail.com>, Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma
	<vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, Li Ming
	<ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>
CC: <linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <179810228961.3858999.16809764537767677485@gmail.com>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <179810228961.3858999.16809764537767677485@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF00000049:EE_|CH2PR12MB4117:EE_
X-MS-Office365-Filtering-Correlation-Id: d1d5ac04-e55d-46c4-b23c-08df66a028d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lZInj+yivvlRYeJqb3PQrXPM3zxHv/f4JqXC52FGe7vueTuBQHHj6zz6zaJ4ZTtFmjb5pyaInoRr1ZtBeu5Aq8HxCAjrvD9QzmFG5z1OJwt3yOA5RJxazg1P14Z/XW+arzOATIEv2h5JtWmYvljQTXP9qdr8ms/tOtokV1ZHUlKxzhhJvXOJonq++M6iO8VHanhgscVrMWz2Gk2cX9/v3uK6ei20XiEKYNuJjsVZj64kgX/fF3fVn7Ge8rWjoJdKNZo0j3vEGLM5ep6T7GCGmB4ybJTG2XuZ/u9xJ+Uyl7W8kE/idiW5o55tMJkR8Iwb6UuRBZCq/N5ibXarHa2E+o37GP+5ueH8l0nWtRhI+GYXPoMkT5XZGMlFEyDQHklKNqdbd6Vg+kmEPJDuqHnt1YsF/YF+d7kAUI2jhy7WTpSOTSDfJ4aGTbdgDO0kNF3KgdD2wh81WcDXMhinUprawdSxhwH1WHR8ayGPlGKEr0digCJkTWSUvMfQptICVWV6qXCtLNhs61c1kgBMJ9HN26s7no+Yg0XiYFCzGLjE4g1RKHx+lnbFcUx5o1Lm/STKvNFEaKR22ZD8ZTNnF7dcGyUH6xdTzJ9rN5joI9wzX9R/8viA8FDN484xanpXzdkOTsF9hgC6yQoV+7g0+dLMreYxYAPgluPj4b8e8oBnITu8EgnvezMJwPMIN/JSOTp/oqN1XsmyM4nfHCVLGx2eIg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	f8WgAWYuvt7X4K4H5sRHyJhRUXu4vs7Hmu/DraOtroDuS3g7NXpwo62rZHEmX76ephGbCAKB6qSMds7BiX3UuOZTggrFRz01tUJDqaqYSFbwrPrzotY5upG+oiyzuPVOnKf8ndlRHGI/1aPaYPVXfuIlIPbnQedGVzXZJ+33ibNWPRpQtXhyR9GSH2S6KCqWmijasT2m0H9KCLOxqU98Aqq3IMXDQNgfODT+U7kVUAgU2h5IikN/L3gPDqIVToXjg4dYOAGbxe/nBajfex5+RkrcKBPvqO+l8iu9X2+pzTQZJ1kPB2K97L5m2iEqbX6/Nx7FcKMc+P6aMhBafqtl71oQKK+kcsMwcrflvS3EQlvTIMKk6Rz0zRK1OL5naiOP7BkHgd2A130RnU0+EuPdd1NbdqY23z0UbDIWmzeqUUdyvHbPt9C6EXIH8zHoevxV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 18:10:17.5097
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1d5ac04-e55d-46c4-b23c-08df66a028d4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF00000049.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4117

On 12/24/2026 2:51 AM, Alex Guo wrote:
> cxl_add_to_region() samples the region state under cxl_rwsem.region
> and then, after the lock is released, passes p->res to dev_err() when
> device_attach() fails. p->res is protected by cxl_rwsem.region: it is
> freed by free_hpa()/size_store() under the region write lock.
> If the region is decommitted and its size reset while device_attach()
> is failing, dev_err() reads the freed resource. 
> 
> Copy the resource while the lock is held and print the copy. The lock
> cannot simply be held across device_attach() because the region driver
> probe takes it itself.
> 
> Fixes: a32320b71f08 ("cxl/region: Add region autodiscovery")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---

I wish the range weren't useful information, then we could just delete the print
instead of having to jump through hoops here :/. I can't think of a better way
to get the info though, so:

Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>
> 
>     Evidence that the bug can trigger:
>      cxl_add_to_region() region.c:3875-3889: p->res read after the 
> 	 scoped_guard on cxl_rwsem.region ended (3878); only cxlrd->regions_lock 
> 	 is held. p->res is freed in free_hpa()/size_store() (region.c:722, 748) 
> 	 under the region write lock. Trigger: device_attach() fails while 
> 	 userspace decommits the region and writes size=0; free_hpa refuses 
> 	 while the region is active, so this needs root and a tight race. 
>       
>     Build: Compile-tested with x86_64 allmodconfig: drivers/cxl/core/region.c.
>     
>     How it was found: by an LLM-based static analysis tool that starts from
>     existing bug fixes and looks for other code with a similar bug pattern,
>     then confirmed by reading the code. It has not been reproduced at
>     runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
>     hardware.
> 
>  drivers/cxl/core/region.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index a048bd5c06cb..9deb414e1a5b 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -3839,6 +3839,7 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
>  {
>  	struct cxl_region_context ctx;
>  	struct cxl_region_params *p;
> +	struct resource res = {};
>  	bool attach = false;
>  	int rc;
>  
> @@ -3875,6 +3876,8 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
>  	scoped_guard(rwsem_read, &cxl_rwsem.region) {
>  		p = &cxlr->params;
>  		attach = p->state == CXL_CONFIG_COMMIT;
> +		if (attach)
> +			res = *p->res;

Tiny nit: I'd just copy this unconditionally. The extra if statement looks ugly to me, but
it's not worth another revision IMO :)

Thanks,
Ben
