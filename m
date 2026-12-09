Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795687;
	b=X9PYaLKP+If4pjrmsug7UdiKK3UudORWMtfIeC0bExv96+LOpnC1HGjEiaGnqfsIaau9
	 Cr6BDI6LN2y0zqZS4uiWEFF8YflSH9fjcv87iQ7WEaigK1c8MaSo/9Pe0CKHWi4Jgvuxq
	 rlCBQI62qTujePlbdQXBW3ZoSkBCreh7xcrettNnanRcbRDFFaQPOb56OLX2BVHbeZV0I
	 uwiU5xhVGRb/CU/7Yk6RK104YugPgVM16eBH9Pp7Unj4+NA//kMkgKF5B13Y+AwJHZhNC
	 weJxMVpT85Fps6aex6zB8oWcggZYbt+O3zXmstf2Ot1UpQZ29pT8SJjala7HsZyF2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795687;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=4G8EpCYkWl1KoYDejZWMIAicmXqLHts8lZ7GaXfRa64=;
	b=a7sO3VILoOPmMk3n7XH+Br9XRAW0vbZffyGMDJTa2gtk9LK5acESKDc7Roz4hjGNoMBD
	 VAmUDcWRymWuGtt2ppEWT2jAf1JTiGU2ABuMQQGTLAjg2naVvKijolauXk9OobruonV3H
	 /uMkQsYGUkiDl5o3UXm120LUPBMrNgzDLN2GfXlVVt4DKvz4oi1QOyv7n8QDTa/Exo7I3
	 ofdVVS/wzU1DMb4ElfW5/1g621MIpgt7xGtxG9tL6INbyC0+X1pwFVIFVPXKeOu6GgcPM
	 Go3e+WcQ6uN8BovJr9vMitY2TsEcGEagVFq4G47lgOhUczJD7WKK5eWExUQzHH7HyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=YDXU6i7B;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B99606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 05:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=YDXU6i7B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796795626;
	bh=4G8EpCYkWl1KoYDejZWMIAicmXqLHts8lZ7GaXfRa64=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=YDXU6i7BcN6AgnLGJ+1bPTCuktLRR8DahJ6DUL3FhgdlOJq5m42HX0d8/hoE5g1kd
	 tDZ63W+D3pTIgeLAglvgbx1EVaYlCWYEaECIcq3aJBBP9dbgzXtxir24QbDGdg7Xib
	 LQjWRICB1tFyA8AE7jrIGVYFJtg40gUT+WI2clkI=
X-QQ-mid: zesmtpgz4t1796795599tb3d0b674
X-QQ-Originating-IP: zwWvYawRuaiqLVKi0kQS9BT97QvkfSJuJ1kBvXNEF4s=
Received: from localhost.localdomain ( [123.114.60.34])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 13:53:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 2925100483666231409
EX-QQ-RecipientCnt: 6
From: xuehaolin <xuehaolin@uniontech.com>
To: qemu-devel@nongnu.org
Cc: linux-cxl@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	Junjie Cao <junjie.cao@linux.dev>,
	Anisa Su <anisa.su@samsung.com>,
	xuehaolin <xuehaolin@uniontech.com>
Subject: [PATCH] hw/cxl: Check size of input data to FMAPI DCD mailbox commands
Date: Wed,  9 Dec 2026 13:53:14 +0800
Message-ID: <55B22E618D41172E+20261209055314.3573170-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.43.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NUTz4BkILuKLFT0T2dP6sxw1kDnueWvHYR2PdbE7GwgSHo2SYh2eb6+X
	fFYkANF9C4CpYZAQ1SCg7v2KxBROFp6Yq45uq6Edk5WJoUJSZ36VoVw+HxyFdr0RVLXTiYX
	nGOg8ByGySAcBHUeskKGF15U3Klzw0GmhXTdDSmKCzIJdsWECoe6fmqlYKGllAW6wuoeJl4
	9o+OWMIj4178UtxW2Vr5L3aDlL0hwXvQU9nY6hNLKWqI3uAWF+gQ/jQG3KpwS34ea7OFjba
	lx1IsrtA4tIYbbVAVkc+F7MAsdmKL5u/82YS//6kYlCb5hTR7bKwW75H4Kf1x7scrPYUt4n
	7ErMucPNnDkaVpZPQSZ3OwS6tkwZ65hDeuML1BgBwKQ0EpKVA7Dfm929BrUKWQZzknUPIqe
	JDWiE8wP21pZI/GWwKaJdBd+KOyK+XjmgHI2VfrpM5NdjhgNQPLSNDCsehb/EF/BVgdQ807
	qzkP+AiiXuvh/r6EUZgA0VsUXKGYVhNtw574scBPVA1gcki6fr45FY+lEVmKvXPT6M4FdIN
	DaiEYJiKqp02mWCGGKaU2KN8FtKhANdd9VqEWLWXe+IldnDu24GKrJSdFwBgxlgzURfBXTt
	U2+JMVe91p4bH6BIeC6XqsyE52ihLIneHNPnRZ0gRP3d4X7xp/Q41fk0JlCiiLzH3ztAtog
	5f1Ur6gXvDA7/bz/w+6LRKrJUs+tNgj0xAj1UEZSREEabHxAgdnf0BQsKnWERCnSecx72KS
	fvRZ43ctEuOGIHZ9dkBSOSLVWfYpHt+vreBq0r/0UUvwufOIJ+xPiAUMZXMCtWyakKStW8W
	VlFsmKcg38KRLPycsh97Jjc6k50pjfBpDzlyKCKa2zfUTUE8Tv0xGTZLY3HhwpPqgk4dfHu
	HZcQusYWzHIWwCbQU2ohmWlkwWZZvv0d61PfzLpT5TXd1rCizMFdAqq+/TVue8/nXM+1Jf/
	61048LqrlN68KEHPi5NAq1EGImsT+LSGuqewA6ULW/6mOdcwRoSY8VtwgE/if5rIezaw5Ry
	mNRPIfwDOB+f0sx0gueD60MZFXpesI5EcE9YbBcw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

cmd_fm_initiate_dc_add() (0x5604) and cmd_fm_initiate_dc_release()
(0x5605) are missing input message size checks.  These must be done in
the individual commands when the command has a variable length input
payload.

A buggy or malicious guest might send undersized messages via the
mailbox.  As that size is used to take a copy of the mailbox content,
each command must check there is sufficient data.  In this case the
first check is that there is enough data to read the fixed header
including the extent count, and the second that there is enough for
those extents to be accessed.

This mirrors the earlier fix in commit 7edbbff5ee85 which added the
same checks to the older DCD commands cmd_dcd_add_dyn_cap_rsp() and
cmd_dcd_release_dyn_cap().

Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/3603
Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
---
 hw/cxl/cxl-mailbox-utils.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fe..3dc32a1193 100444
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -4300,6 +4300,15 @@ static CXLRetCode cmd_fm_initiate_dc_add(const struct cxl_cmd *cmd,
     CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
     int i, rc;
 
+    if (len_in < sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
+    if ((uint64_t)in->ext_count * sizeof(*in->extents) >
+        len_in - sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
     switch (in->selection_policy) {
         case CXL_EXTENT_SELECTION_POLICY_PRESCRIPTIVE: {
             /* Adding extents exceeds device's extent tracking ability. */
@@ -4387,6 +4396,15 @@ static CXLRetCode cmd_fm_initiate_dc_release(const struct cxl_cmd *cmd,
     CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
     int i, rc;
 
+    if (len_in < sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
+    if ((uint64_t)in->ext_count * sizeof(*in->extents) >
+        len_in - sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
     switch (in->flags & CXL_EXTENT_REMOVAL_POLICY_MASK) {
         case CXL_EXTENT_REMOVAL_POLICY_PRESCRIPTIVE: {
             CXLDCExtentList updated_list;
-- 
2.43.0
