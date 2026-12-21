Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848667;
	b=JlYNXoIhDbPesSc5U0v0G4CFbqhgco2fBVed5b7fcqNffitGhLKu+1/6S+Nn6Z8XPSTj
	 YepTM+o/DQRwludAXbgbrL8BT0ovFuSn9OtqQNqQvW5/9oC7k2KCy8IU9TVkz3PTDJ0rY
	 7btQSU0/3whNONaTTlA8kgZsxJZgdzShE+YYGd9pw9xwjVzmj8axs6EISQTOZTC8FIgrJ
	 Kc1BYtgRitbpIdNtB2uGlDnDAq+qj7QUh3cq0vAk3ULU4K+rzXM1aZxFaC4R2ewR+472G
	 /EuXL43lTkGhyx/8XrjjLUNtbiiiqW2O5hZd3G0IG1VefQeB84EGkb0+Fo5o3L7dWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848667;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=28V57HuXJoUnzA3ftvJZBHjWHk8/F2rCGXPgT+68AjU=;
	b=g0qEaz5Hc3Dm7nBDv2DsUz1ZQfq5TljoenVEPMwRkKftfjovY7PL8OlRrR2skLNWyDtZ
	 ZGrlb9C+oeKl4QRIQj2zI/WQv0SSZFhYhveP+XU91W293X6IzU1LQuXJfPo1HCG8KIN9u
	 FnWoiwwoLIlWv16kI6m5w2zfT96B5135PkIXfki2t/josKdkRv/AHdFk1gfPvzCMxls3y
	 c5kzc9ZVoGn+WhzL3remIONEyqWdq1caHzVUmz17faTPvkBmDEyvWfY/ew8pghXIsqJrN
	 GWBjnChTI+586BOIbgHRCnqfls6f4PgXoUK70WUr/qlbQuYMiZpoxfWQzoHF7mRiGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757B2606A31A;
	Mon, 21 Dec 2026 10:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1I_ihrgZB9AA--.53770S2;
	Mon, 21 Dec 2026 18:24:14 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: linux-cxl@vger.kernel.org
Cc: djbw@kernel.org,
	dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal@kernel.org,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] cxl/pci: Prevent re-arming sanitize poll_dwork during teardown
Date: Mon, 21 Dec 2026 18:24:05 +0800
Message-Id: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:qwCowABHDe1I_ihrgZB9AA--.53770S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKFWrXryUWr4rJw45WFWxJFb_yoW7ZF1rpF
	WfuFWagr47JF9Fqr1jvFyxuF95Gas5Wayqyw1kX3W8Cw4kCr1UKry8Ga4rCFyagrWUGF1I
	y3W8Zr909r1UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4DMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5VKuUUUUUU==
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiBwoIDGso9RUbTAAAs9

Commit 5f2da1971446 ("cxl/pci: Fix sanitize notifier setup") moved
cancel_delayed_work_sync(&mds->security.poll_dwork) into
sanitize_teardown_notifier(), which is registered via
devm_cxl_sanitize_setup_notifier() after devm_cxl_add_classdev() in
cxl_pci_probe() (and after devm_cxl_add_memdev() in cxl_test).

Because devres actions run in LIFO order on driver unbind or PCI removal,
sanitize_teardown_notifier() clears mds->security.sanitize_node and
cancels poll_dwork *before* cxl_memdev_unregister() removes the
security/sanitize sysfs attribute:

  CPU0 (cxl_pci unbind)           CPU1 (security/sanitize write)
  ---------------------           ------------------------------
  sanitize_teardown_notifier()
    mutex_lock(&cxl_mbox->mbox_mutex)
    mds->security.sanitize_node = NULL
    mutex_unlock(&cxl_mbox->mbox_mutex)
    cancel_delayed_work_sync(&poll_dwork)
                                  security_sanitize_store()
                                    cxl_mem_sanitize()
                                      __cxl_pci_mbox_send_cmd()
                                        [mbox_mutex held]
                                        schedule_delayed_work(&poll_dwork)
  cxl_memdev_unregister()
  devres frees mds and unmaps MMIO
  ... 1*HZ later ...
  __run_timers() -> delayed_work_timer_fn() -> cxl_mbox_sanitize_work()
  *** KASAN slab-use-after-free + unmapped MMIO page fault Oops ***

While cxl_pci_mbox_irq() already checks mds->security.sanitize_node under
mbox_mutex before queueing poll_dwork, __cxl_pci_mbox_send_cmd() (and
mock_sanitize() in cxl_test) does not, allowing a concurrent sanitize
command to re-arm poll_dwork after teardown has already cancelled it, or
before devm_cxl_sanitize_setup_notifier() completes during probe.

Fix this by:

- Rejecting CXL_MBOX_OP_SANITIZE with -ENXIO in __cxl_pci_mbox_send_cmd()
  (under mbox_mutex, before ringing the doorbell) and in cxl_test's
  mock_sanitize() when mds->security.sanitize_node is NULL.
- Guarding poll_dwork self-rearming in cxl_mbox_sanitize_work() on
  mds->security.sanitize_node.
- Publishing mds->security.sanitize_node under mbox_mutex in
  devm_cxl_sanitize_setup_notifier(), matching
  sanitize_teardown_notifier().

Fixes: 5f2da1971446 ("cxl/pci: Fix sanitize notifier setup")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/cxl/core/memdev.c    | 11 ++++++++---
 drivers/cxl/pci.c            |  6 +++++-
 tools/testing/cxl/test/mem.c |  9 ++++++---
 3 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 2b103ef..3a0d096 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -1316,7 +1316,8 @@ int devm_cxl_sanitize_setup_notifier(struct device *host,
 {
 	struct cxl_dev_state *cxlds = cxlmd->cxlds;
 	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
-	struct kernfs_node *sec;
+	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
+	struct kernfs_node *sec, *state;
 
 	if (!test_bit(CXL_SEC_ENABLED_SANITIZE, mds->security.enabled_cmds))
 		return 0;
@@ -1328,11 +1329,15 @@ int devm_cxl_sanitize_setup_notifier(struct device *host,
 	sec = sysfs_get_dirent(cxlmd->dev.kobj.sd, "security");
 	if (!sec)
 		return -ENOENT;
-	mds->security.sanitize_node = sysfs_get_dirent(sec, "state");
+	state = sysfs_get_dirent(sec, "state");
 	sysfs_put(sec);
-	if (!mds->security.sanitize_node)
+	if (!state)
 		return -ENOENT;
 
+	mutex_lock(&cxl_mbox->mbox_mutex);
+	mds->security.sanitize_node = state;
+	mutex_unlock(&cxl_mbox->mbox_mutex);
+
 	return devm_add_action_or_reset(host, sanitize_teardown_notifier, mds);
 }
 EXPORT_SYMBOL_NS_GPL(devm_cxl_sanitize_setup_notifier, "CXL");
diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index f974bd6..a37ed34 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -165,7 +165,7 @@ static void cxl_mbox_sanitize_work(struct work_struct *work)
 		mds->security.sanitize_active = false;
 
 		dev_dbg(cxlds->dev, "Sanitization operation ended\n");
-	} else {
+	} else if (mds->security.sanitize_node) {
 		int timeout = mds->security.poll_tmo_secs + 10;
 
 		mds->security.poll_tmo_secs = min(15 * 60, timeout);
@@ -246,6 +246,10 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
 			return -EBUSY;
 	}
 
+	if (mbox_cmd->opcode == CXL_MBOX_OP_SANITIZE &&
+	    !mds->security.sanitize_node)
+		return -ENXIO;
+
 	cmd_reg = FIELD_PREP(CXLDEV_MBOX_CMD_COMMAND_OPCODE_MASK,
 			     mbox_cmd->opcode);
 	if (mbox_cmd->size_in) {
diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
index c740372..829f31d 100644
--- a/tools/testing/cxl/test/mem.c
+++ b/tools/testing/cxl/test/mem.c
@@ -700,12 +700,15 @@ static int mock_sanitize(struct cxl_mockmem_data *mdata,
 	}
 
 	mutex_lock(&cxl_mbox->mbox_mutex);
-	if (schedule_delayed_work(&mds->security.poll_dwork,
-				  msecs_to_jiffies(mdata->sanitize_timeout))) {
+	if (!mds->security.sanitize_node) {
+		rc = -ENXIO;
+	} else if (schedule_delayed_work(&mds->security.poll_dwork,
+					 msecs_to_jiffies(mdata->sanitize_timeout))) {
 		mds->security.sanitize_active = true;
 		dev_dbg(mds->cxlds.dev, "sanitize issued\n");
-	} else
+	} else {
 		rc = -EBUSY;
+	}
 	mutex_unlock(&cxl_mbox->mbox_mutex);
 
 	return rc;

