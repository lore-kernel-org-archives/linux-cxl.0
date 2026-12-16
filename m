Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454363;
	b=gVvMxr6I/HejYdb9XpO1aGXSp2UfiFacgNHy8EepI7PSxLxIp842hbVlvbUtTsUSfQRQ
	 KgQMublDmF9EQJSVNNwzNNa5/9NdOEqynB7Lf29uDz4QH/+YDPxNc4Ka3+EprcB93jPY9
	 7R3bXIL7jJhXv+bFKUZpX90gI+oY53yKja53txb0whdS0xDQNY+rfJ0iJSCp5k/VYDeED
	 P8TiTbtoG6Qj9PHvhYverDyxHm8Icmwa/Ie/cuwCDQENp/W+I7eUT2ts84DYmVbY0Rxr+
	 JGzgU1l0X+kpgSO82y0VIcNp0cimA6Il1/9z0NZEdiZQ7XTKcoCPtiI1IoRezTiyybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q5YEgqkWTSrHv7VPOmIt4a6qmSD3nRKtbyvZcpANZ/I=;
	b=5K2wNa8RzsN1zCiUPQAVJANL5VDX/N7iPjsSE1GGz4GJpnOL7zI9Tvk7MNeITSKXaGtC
	 V+4OVdP5hwQLYaR6O6Z8z+j5VM9QbfGkXSd8E2xC7VUjYBv2+BlKcKq1n5ftjqkyZC3b6
	 dTawnGHNkJng7bE+4LmitRFSC8Srqb+HhmMyVS40cQqX0hKP2xZJTmo1I6RROfXFIgCsG
	 z5ib/IzTaeRMlFy5KpASbkis8xxe8cekygmmnko2wMhXz2BuATNRdmtJkg4FPAYEPpnxO
	 iKYY4MeOgpSTZS1qmu/bFRzm48iRFpD0EGt8bjeN5Ub3sEzJsBoShcovgPVSfmCItcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bbJYeJ/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CA3606A680;
	Wed, 16 Dec 2026 20:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbJYeJ/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8656B1F01565;
	Wed, 16 Dec 2026 20:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454362;
	bh=Q5YEgqkWTSrHv7VPOmIt4a6qmSD3nRKtbyvZcpANZ/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bbJYeJ/q5uRmDfc3YfE1ye80PJs+50r23VQQBHd1wYwSEHU81PeL6ZWswU/hX/h7C
	 4oba0AzGhdEjVy9kPqZWoCWM+3+lTcsxex4tRxX9aULCMvGoBj9JTWeEM3BHvdXcXM
	 30pF2s4n0ygdr3LgyWoIPg4wjULJoMR+aPl6c4DDgSs8UA1VyT/rSw+UpUNyX/IkQM
	 058kJm6aL6UiGfmNaOsvuvFF3sAKkrlxVJ6ZXtxFy8VqekJ6S92auw/KvbChsYjdKB
	 ElSchpDDW1DC2is8CloFcBawphkdzyvY1g9Fomylq+ciQdtVibY3RvVRnEXzJzL0AX
	 rV2f7X30EgkIg==
From: PJ Waskiewicz <ppwaskie@kernel.org>
To: linux-cxl@vger.kernel.org,
	dave.jiang@intel.com,
	jic23@kernel.org
Cc: dave@stgolabs.net,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	benjamin.cheatham@amd.com,
	icheng@nvidia.com,
	alejandro.lucero-palau@amd.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/6] cxl/region: Use cxl/next decoder capability names
Date: Wed, 16 Dec 2026 12:52:29 -0800
Message-ID: <20261216205237.499403-2-ppwaskie@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216205237.499403-1-ppwaskie@kernel.org>
References: <20261216205237.499403-1-ppwaskie@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Type-2 provider RFC v2 uses CXL_DECODER_F_TYPE2 and
CXL_DECODER_F_TYPE3, which cxl/next renamed to CXL_DECODER_F_DEVMEM and
CXL_DECODER_F_HOSTONLY. Use the new names without changing the selection
logic. Keep this as a temporary follow-up until the RFC is updated.

Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 drivers/cxl/core/region.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index f6f2e3fab1a3..18cb330928f5 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -4571,7 +4571,7 @@ static int create_memdev_ram_region(struct device *dev, void *data)
 	type = ctx->cxlmd->cxlds->type == CXL_DEVTYPE_CLASSMEM ?
 		CXL_DECODER_HOSTONLYMEM : CXL_DECODER_DEVMEM;
 	caps = CXL_DECODER_F_RAM | (type == CXL_DECODER_DEVMEM ?
-		CXL_DECODER_F_TYPE2 : CXL_DECODER_F_TYPE3);
+		CXL_DECODER_F_DEVMEM : CXL_DECODER_F_HOSTONLY);
 	if ((cxld->flags & caps) != caps || cxld->interleave_ways != 1 ||
 	    cxlsd->nr_targets != 1 || !cxlsd->target[0] ||
 	    cxlsd->target[0]->dport_dev != endpoint->host_bridge ||
-- 
2.56.1

