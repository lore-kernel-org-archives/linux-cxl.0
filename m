Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156059;
	b=ytc9dIaB5DRCx80iueal4kP9OvZ9qoCtMBBfvvnTPJIjbenIRaORBzd4NEJmn3hQtPTx
	 Ewd4fdX4/eZ/dxc8tVMjjCiu/pyM7rot/Ji5j6QQ4CeR0e+08Vp/SEO7NzC26iU2ctLmi
	 bhibUcRluzGKK7M5q5enrKYC20J3hOkvZg70F13fwMZ06IdS+qw2Fzoi/HAHpTj1/jnY/
	 D0HXS2156cODwAC7gVPtbgGXKChIT+AN/HDulYfgzlkDMtsAh06QTusVAFuSPSB9O8kZw
	 MW00GweWloTnpImWvSBTWV9iI1nfTY6ZKUBCfAtPf4e5c2fh2ok6q2aOYLhrQv50xGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156059;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EIzETJhagEo3+GD0kRqUgE9xTnuQRqYJV6Rqqz9RKhI=;
	b=20XdDaRG5N7IV9VXaZQ9uHrD3FY8wFZZy+EjNqAkFlnr3yMaBZ6HFAq/HZXtVghv1fri
	 AFrXIqWdBUtzKEuHNvmglU4BKKpoojmLdp4WvN/TiLIJhRdYSB8VROY/Dsk1mcEdBkRQY
	 SZZDBFzwhpQOCr+poPg4Pho0e56Gs/vkH8nhu3hZJqNTt7zRZDUz6bVFD5t4kI3UESdwQ
	 /qzg8FyW3MEZ50PGJGPC42RbkJn9LnnUsfXWmkTJ4BqH43wErl1++7le8cb9YgRHPVLLh
	 UU77H4LKzJnpKuqQ+D6lFSny5pHmgT1MQOZVWoBx4NnXR9pNWBYo82cyMeVLpSUk6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UzMf1zgQ;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EA9606A320
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 20:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2EA9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UzMf1zgQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796156058; x=1827692058;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=EIzETJhagEo3+GD0kRqUgE9xTnuQRqYJV6Rqqz9RKhI=;
  b=UzMf1zgQuLIkFcUtv2IDIFGWiaYLXiAzL4do4uFCTN4KENDkF2diCW5F
   JsEZgTzpzxDAPcEH1pnhwioY5pQwUpcgUN6zKnUqP23eZp9p6DGHf2yD8
   0gOGdm8tZN1Zj/HYWTnPdZI3aIJcFh7V23iNPZKnpIiNffr4vsHaScT4V
   y2RBFjRWxeIm61psw06JX6nd8WapDRHs35z4BZwdz4/PMgZaUeEaBlGjW
   BfqFaJe6mj0fkivQhG8q8sRCsQI/fDQMZOvo+tYjb5rHAMlKk1rh9kKVQ
   kGM62OiUFJ3GHbNmfh9nFViKZ5/z4rfR1icrngn2XjtE4ZlBadgpJdpbJ
   A==;
X-CSE-ConnectionGUID: pdx5H2npSrCL6lLSg4CkPQ==
X-CSE-MsgGUID: xROEnCYqTsyaFfmW0XBMrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5021612"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5021612"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 12:14:17 -0800
X-CSE-ConnectionGUID: 8bUQpRiERUGOa3U07iXDnQ==
X-CSE-MsgGUID: /c0tj1mHQQevO3M0bmQVDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13108954"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.111.42])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 12:14:17 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org
Subject: [PATCH] cxl/region: Remove the AUTO_STAGED endpoint decoder state
Date: Tue,  1 Dec 2026 12:14:12 -0800
Message-ID: <20261201201413.505714-1-alison.schofield@intel.com>
X-Mailer: git-send-email 2.47.0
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

Dan added a new decoder state, AUTO_STAGED, to trigger cleanup when
an endpoint decoder was unregistered while waiting for its peers.
The cleanup used cxled->pos to find the target entry.

Since commit cbda6a2c2bec ("cxl/region: Fix out-of-bounds access in
cxl_cancel_auto_attach()"), the cleanup scans for the decoder pointer
and no longer depends on cxled->pos.

Dave Jiang [1] reported a use-after-free during region teardown
because AUTO_STAGED is lost when an upstream attach fails and unwinds.
That prompted another look at the state. The scan already determines
whether there is a target entry to remove, so AUTO_STAGED is redundant.

Drop the state and run the lookup when an AUTO decoder is unregistered
with no cxld->region. This covers both decoders waiting for peers
(Dan's case) and decoders left in the array after unwind (Dave's case).

[1] https://patch.msgid.link/20261120181228.1466310-1-dave.jiang@intel.com

Fixes: 87805c32e6ad ("cxl/region: Fix use-after-free from auto assembly failure")
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---
 drivers/cxl/core/region.c | 12 +-----------
 drivers/cxl/cxl.h         |  6 ++----
 2 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index f8c88113de35..b30d9705fb00 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1105,14 +1105,6 @@ static int cxl_rr_ep_add(struct cxl_region_ref *cxl_rr,
 
 	if (!cxld->region) {
 		cxld->region = cxlr;
-
-		/*
-		 * Now that cxld->region is set the intermediate staging state
-		 * can be cleared.
-		 */
-		if (cxld == &cxled->cxld &&
-		    cxled->state == CXL_DECODER_STATE_AUTO_STAGED)
-			cxled->state = CXL_DECODER_STATE_AUTO;
 		get_device(&cxlr->dev);
 	}
 
@@ -1876,7 +1868,6 @@ static int cxl_region_attach_auto(struct cxl_region *cxlr,
 
 	p->targets[pos] = cxled;
 	cxled->pos = pos;
-	cxled->state = CXL_DECODER_STATE_AUTO_STAGED;
 	p->nr_targets++;
 
 	return 0;
@@ -2247,7 +2238,6 @@ static int cxl_region_remove_target(struct device *dev, void *data)
 	for (i = 0; i < p->interleave_ways; i++) {
 		if (p->targets[i] == cxled) {
 			p->nr_targets--;
-			cxled->state = CXL_DECODER_STATE_AUTO;
 			cxled->pos = -1;
 			p->targets[i] = NULL;
 
@@ -2264,7 +2254,7 @@ static int cxl_region_remove_target(struct device *dev, void *data)
  */
 static void cxl_cancel_auto_attach(struct cxl_endpoint_decoder *cxled)
 {
-	if (cxled->state != CXL_DECODER_STATE_AUTO_STAGED)
+	if (cxled->state != CXL_DECODER_STATE_AUTO)
 		return;
 
 	bus_for_each_dev(&cxl_bus_type, NULL, cxled, cxl_region_remove_target);
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index baa6df2d362a..ceabc9dfba47 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -314,14 +314,12 @@ struct cxl_decoder {
 };
 
 /*
- * Track whether this decoder is free for userspace provisioning, reserved for
- * region autodiscovery, whether it is started connecting (awaiting other
- * peers), or has completed auto assembly.
+ * Track whether this decoder is reserved for region autodiscovery, or
+ * free for userspace provisioning.
  */
 enum cxl_decoder_state {
 	CXL_DECODER_STATE_MANUAL,
 	CXL_DECODER_STATE_AUTO,
-	CXL_DECODER_STATE_AUTO_STAGED,
 };
 
 /**

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.37.3

