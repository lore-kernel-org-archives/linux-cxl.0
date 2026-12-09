Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799410;
	b=4k61aA7Wun4FsEapEhud0MW4SSJoNcRUTK4QOZMah4fuHv1TLEPm3E8MRPUmiUD7Vwzr
	 qlndnxPUwcYfa2Se5v2nYKdQSUiOUzY92gJpUllcNSFy+qzGujKn7/gqzD38I4Jv0aiP2
	 fp3mr8GD2Cgj6gdDqDJhsW/Z4guZdUVIwru9cOo+mO/MdK2IRs1+i0lJjg5l3/LbwpvJc
	 Y9MkCg/GkQ7giXsHdyKp8sqY22/wysBNE2R6aGHiBhYQxeU94+j8SSCZerdE51pUDtqLo
	 yC8uYap5A32VIuBe30VTo7pZgzBknTMdgy5v69zICPe+m8CSzl2HZGNl0/W5vL7LGrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799410;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=JfmC6pcseXi4vCkVAVfWj9as1fiRnDDYzYRVWeHazRo=;
	b=O6jVCyrtxa+7qX7bxfmXUN10CIEbfyrWkHL94PxVod7vGqSBKcApe+XEWM+um2h5Zngs
	 hkNWC8Oj9lFW/8YLzBr8b9scAiZjCxqqXwO/Nm8PVnj/QPdnD4sPs7X8lg0JNp82giWTe
	 jLrjbv6/hGPIxJ75/vgFOyeaOFxkASuQxl0z0SNR+tyxcce/WTTh6DVSGsIHHPfXAfTf2
	 CM/pNaCcJgBzq2VTfku2sCxWZmfTvNw+HIELu6NpxEY61cah7Tt4JSqQm8e1YE9quK7Hr
	 vYRMm8h5sdPl8uBm7Ghq9Q6ASFeqR0O8HZCJjAhx3vneGv+wex5Zv1t+3Yi0aixboAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=dAFImFHy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44360606A330;
	Wed,  9 Dec 2026 06:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44360606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=dAFImFHy
ARC-Seal: i=1; a=rsa-sha256; t=1796799396; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MP/3yFbcfb/Ff3pGCD2Nco16j2/IqGHbWhrVhHiS5NEXsm+9zjNhuuUWAg5wlnR6ekgE0NPks0+Mkw4tCeRfdROIM5SiNL/ETdfptbPoHumClJ6FVRj5iTTBfcm4bh8pu7AyFPjWBCyq3qAgp0qqySzOOOrgRj0sttQ9JHWI860=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796799396; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JfmC6pcseXi4vCkVAVfWj9as1fiRnDDYzYRVWeHazRo=; 
	b=Dxgg7Zlnrc3GWMtpP3C3c4u4AdcnlkI9ZNGxkMoW7ZlkjNMoG61HYtoF66Yetd8YrRJxv7sqCMf9KNbmouQYJ88f5hcXy9tiWw0hu4EM8MkrBWb7zuCf52I/d1kF42tXwipVcVjTq21ifJ1Mgti1hsdkl3TbZCGJlmUDCZ/Ypw0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=dAFImFHyNtv8NihgE/1CCNEmUIwlrZGgAkbFjph3z6NMoq8wZlmyc9zxPaP/a+Yvm7LmZnzKJ4BUFF5NU7haxIw55Ymu/yoaPpB9RYLoDD8WnsrNlZQRw71qmjurcNM/f9dEhoH5MGfGm5yuDubooWavOJqZzKAYgmKSCdZaqZI=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=JfmC6pcseXi4vCkVAVfWj9as1fiRnDDYzYRVWeHazRo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1796799394148740.9479476520446; Tue, 8 Dec 2026 22:56:34 -0800 (PST)
Date: Wed, 09 Dec 2026 14:56:34 +0800
From: Li Chen <me@linux.beauty>
To: "linux-cxl" <linux-cxl@vger.kernel.org>
Cc: "Davidlohr Bueso" <dave@stgolabs.net>,
	"Jonathan Cameron" <jic23@kernel.org>,
	"Dave Jiang" <dave.jiang@intel.com>,
	"Alison Schofield" <alison.schofield@intel.com>,
	"Vishal Verma" <vishal.l.verma@intel.com>,
	"Dan Williams" <djbw@kernel.org>, "Ira Weiny" <iweiny@kernel.org>,
	"Li Ming" <ming.li@zohomail.com>,
	"Richard Cheng" <icheng@nvidia.com>,
	"Shiju Jose" <shiju.jose@huawei.com>,
	"stable" <stable@vger.kernel.org>
Message-ID: <1a25996f0f2.251cce27595568.2377007315698467094@linux.beauty>
In-Reply-To: 
Subject: [PATCH] cxl/edac: Reject patrol scrub cycles above the device
 maximum
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

The CXL patrol scrub feature encodes the cycle as an eight-bit number
of hours. Converting the sysfs value to u8 before validating it lets
an out-of-range write program a much shorter cycle. On a QEMU CXL
Type 3 device with a one-hour minimum, writing 925200 seconds (257
hours) succeeds and reads back as 3600 seconds. The advertised maximum
is 918000 seconds.

Keep the hour count in u32 and validate the upper bound in seconds
before encoding it. This rejects even one second above the advertised
maximum and preserves whole-hour rounding for in-range requests.

The issue was found and the fix developed with OpenAI Codex while
testing patrol scrub controls. QEMU tests covered both cycle limits
and verified the stored value after a rejected request.

Fixes: 0c6e6f1357cb ("cxl/edac: Add CXL memory device patrol scrub control feature")
Cc: stable@vger.kernel.org
Signed-off-by: Li Chen <me@linux.beauty>
---
 drivers/cxl/core/edac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/core/edac.c b/drivers/cxl/core/edac.c
index 2eceee68c..1f88a2adb 100644
--- a/drivers/cxl/core/edac.c
+++ b/drivers/cxl/core/edac.c
@@ -327,7 +327,7 @@ static int cxl_patrol_scrub_set_scrub_cycle(struct device *dev, void *drv_data,
                         u32 scrub_cycle_secs)
 {
     struct cxl_patrol_scrub_context *ctx = drv_data;
-    u8 scrub_cycle_hours = scrub_cycle_secs / 3600;
+    u32 scrub_cycle_hours = scrub_cycle_secs / 3600;
     u8 cap, wr_cycle, flags, min_cycle;
     u16 rd_cycle;
     int ret;
@@ -342,7 +342,7 @@ static int cxl_patrol_scrub_set_scrub_cycle(struct device *dev, void *drv_data,
     if (!CXL_GET_SCRUB_CYCLE_CHANGEABLE(cap))
         return -EOPNOTSUPP;
 
-    if (scrub_cycle_hours < min_cycle) {
+    if (scrub_cycle_hours < min_cycle || scrub_cycle_secs > U8_MAX * 3600) {
         dev_dbg(dev, "Invalid CXL patrol scrub cycle(%d) to set\n",
             scrub_cycle_hours);
         dev_dbg(dev,

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7


