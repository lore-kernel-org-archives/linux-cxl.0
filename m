Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869301;
	b=cC2ypE5MYIt2o/4G66gzDlD9fm/zK9A5XvPlwqtTjgnt8GtcC/PCrGIuluhHS07ihGOd
	 FwD6Pw3AV5nTJGRhm/hIbZ1sEHqk/+fjGP+0IFmT6801VXkrKJ/9s4xJLS5dIncvJQzIy
	 f4DB16uu3eTAuBpvGVgIkKUcPPGzxV0XpYpCALF27X8wUG6ci6mKa5y/pLKj2pv9ysHeS
	 1a6wyh10vgqpaJ5aPAMU4gY5Y3b4e1Ly1SExPaWcYPQIDgvKnHby0k8pG/5UGuLaNYXip
	 DIbxgt3jBZ/fkVwDItTKL7HrkloHQ4oSaC8w19+Vwa+f6niI8MWDFfyv29a37iKQ/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869301;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kJONEELbspXwGOpMd/mq3GHh7cH2DfboX3YwLRGA8RQ=;
	b=dHLTbdpKP1V4vCkiiLPOAHAw1tOQDUi6OKCrgDfAOFODZQjk9oXKwTuK5VAITgjwZSxE
	 xKRiK0TcU1cDmFJRk1QcIY97gOlay/QT71SReTZwTNwjOqE3fI5O29Wb3EGJ8ZUf17D6g
	 6Jdtl43R6vUl6h0sFY30BV6Q7vWily8G3Rut7TldXGMUrAuNpTZsJQg9s3kgfRJiYfv14
	 WvPQFbwj/EWpyVrEv9LEVJ1FIqbM7THyOQCnAjHyC3ypCfkyX/ZlBMIu0tqTY2PnCh6dH
	 cn3alcwdXUiRCkjbFT9p2PfYRJwp4/Ws5wI0qsjzvGfjpXsXOfLKtI0QaDseHlWaOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJ7lAu2T;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59C2606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 02:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJ7lAu2T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796869301; x=1828405301;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=kJONEELbspXwGOpMd/mq3GHh7cH2DfboX3YwLRGA8RQ=;
  b=OJ7lAu2Tm2tzHf+TZ5HPoBHia1kV7DmQj8pPtn50co4WFz+8X603wFOw
   bsLZkPGZ4QagtKK369zAAoQrF+49zXsb8Eu+HcB0EBdB3Wjtg6i8FvCm7
   yFWm+YbKMN1rcY7CFO2axu1cyuMz0pyddUK+DDRHbkoDM1A0H6v1v86Tx
   8IGaKEszAX3BOo7ZtCq37GB75JMCTuL1esuCe3TeHBqtjEwjj90P7BtXO
   R+pBKHMQRAXarvJB7SeBgO7Zi/rBfjnm5zhtqbmv8s95WsA+li5AaDPJX
   vVItGN96heb8Gm1cLh/e2YoB9jd6vYg2eDizDxZkoiEcRl2U/MvOEuWsu
   Q==;
X-CSE-ConnectionGUID: nPvBDQ1mQmyPbglaQXQVKQ==
X-CSE-MsgGUID: 3Utym9MGStCHg3p6WnVrcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5762655"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5762655"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:21:40 -0800
X-CSE-ConnectionGUID: SnC+cxIORz2nh6pWK/KfaA==
X-CSE-MsgGUID: OAPXSUsUQKe8Cnj0dAfiXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17204203"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.109.12])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:21:39 -0800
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
Cc: linux-cxl@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] cxl/memdev: Reject firmware slot counts below the spec minimum
Date: Wed,  9 Dec 2026 18:21:33 -0800
Message-ID: <20261210022135.742357-1-alison.schofield@intel.com>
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

The CXL 4.0 specification (section 8.2.10.3) requires at least two firmware
slots. A slot count of zero causes a divide-by-zero in cxl_fw_write(). A
slot count of one causes the driver to send the entire image before the
device rejects the transfer because the target slot is active.

Reject slot counts below two so that the upload fails during preparation,
before sending any firmware data.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---

Previous related patch:
https://lore.kernel.org/linux-cxl/20261208232600.710265-1-alison.schofield@intel.com/

Based on cxl/next as this is aiming for 7.6 merge.


 drivers/cxl/core/memdev.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..2b4cb53dcd05 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -901,7 +901,8 @@ static int cxl_memdev_release_file(struct inode *inode, struct file *file)
  *
  * Retrieve firmware info for the device specified.
  *
- * Return: 0 if no error: or the result of the mailbox command.
+ * Return: 0 on success, -ENXIO if the device reports fewer than two FW slots,
+ * or a negative error code from the mailbox command.
  *
  * See CXL-3.0 8.2.9.3.1 Get FW Info
  */
@@ -922,6 +923,14 @@ static int cxl_mem_get_fw_info(struct cxl_memdev_state *mds)
 	if (rc < 0)
 		return rc;
 
+	/* The spec requires an active slot plus one to stage an update */
+	if (info.num_slots < 2) {
+		dev_err(&mds->cxlds.cxlmd->dev,
+			"device reports %u FW slots, minimum is 2\n",
+			info.num_slots);
+		return -ENXIO;
+	}
+
 	mds->fw.num_slots = info.num_slots;
 	mds->fw.cur_slot = FIELD_GET(CXL_FW_INFO_SLOT_INFO_CUR_MASK,
 				       info.slot_info);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.37.3

