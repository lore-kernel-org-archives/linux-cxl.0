Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048771;
	b=otkA29LYpqYKiunZWQA8Q9lYcR4PM3u0aPmqj+UbYwarYMGvQlBrlXT6kSt4FojwdZjJ
	 FgKxRDoOvhcAFb+Vi+wsFvh3SyCvgdIPgRZ6l1QxRYgPnIqIYMhpO05WFeVDrdKN7RPKc
	 IiJlm+k1Bhk3CrIoqAbmCRGGndm56FgHBvvD95UaVgidkeCttcQobxlxNmkmQsQ0c7IKe
	 pT4d7WT1F86ayIOH73Dpvv8i7CdugsHShUuDomyahxodoRbGjHNSPLHAxo3HzTv+1Q7tW
	 6D5jwJXMeZOShPcGwiq4MsCUvQw6cmPeRri8/6CtF2fCg1efnugVCnKZipC4O4HAdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zVpSZ+4kLTGRbtluZy/kAltGlEqbtfP8sjy0jqThhho=;
	b=xG8igbMblUlhXuThGH2dWpEzmhRTRBMYNvOTVITLa0vkFnM050Eh3FxE5xWGnIWymuQl
	 YEZfocN9ReZpT122jbYynQ0DmvDNEMReKHzxuAVduKXjA2E1ywhxCgfdQLxFP8BVmcHFF
	 QHIlukXVNlrkowtivr20oK21ORomexmNQS47PGZc3zN0G0qSxxcGpeSPTCwV7stx37Tf/
	 HEf4GlQeyZH3K7KOPREuITgDXbp5OcNLYnhaRKRomz7beumBl0+mVkwOpx2oEeKoJ06qs
	 GmtOJCKFLNGS54lvcQhBWOrfrNSU7PVReMpP0Yf7kT/gqjipIQ9GqiOQTTj+hfxdhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIgdUQC9;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDD7606A33A
	for <linux-cxl@vger.kernel.org>; Wed, 23 Dec 2026 17:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDD7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIgdUQC9
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so3373553eec.1
        for <linux-cxl@vger.kernel.org>; Wed, 23 Dec 2026 09:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048770; x=1798653570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVpSZ+4kLTGRbtluZy/kAltGlEqbtfP8sjy0jqThhho=;
        b=fIgdUQC9X0Z9FqXjuFmKqsMilu9xT4jTjJaIZIae+u7MxC07FzEyBTbqsE+PSdYYcR
         R8nWrC0akIGYLFbWo+8PaXoTKw0294i++ffk++UBLdDWONBEGGPJa9EKAH1gquH0H2ma
         YbmqoOGLVSP2Cx7FrBMJY89ocU8Bqk4Nf/KGHcd0ux7Nbyhyz/RHX1G9sSTwPtCqZmV0
         yZWeJKQ/TkWKgKMboWiLYQJyrP72AcQ0+Sm1w4araFmtJxqpWzPr7ExOT+hkSlA67BB+
         Pxkhwdaj9guuzkrng9oQ0Gvmd0QtYeUTgAym2QL7D44iEQmYbszyDvQNOs3JKUpqqOtE
         Qgjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048770; x=1798653570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVpSZ+4kLTGRbtluZy/kAltGlEqbtfP8sjy0jqThhho=;
        b=sVULGYH4YWEFAoV3TNV11xo45ABwK3NoOo6Wz1cKZv2CJKc2/zk2vrB0Xt+rC9ju7N
         zJmtKnWsaV1Dt7fRGpQI7vgA/iEcbjTxUVEzKBBBJ02CC0f8w5e0YlePUjJvBGVyzlMl
         77+yPw5oneYrUwu0cW4BSS/2f+AV8YkZorNNuIAHsQf5A235CTZfvqEnT/lj944r0HND
         SaZAjvMQr2jsHZSy7QfP64SLgAZAEiyKKLsvD9P+v63+wT0W9idn0DH6eH8mMrpSyoTB
         PMu3nqcBy187IN0Ez1vE5trDfxGj2DulkASP9/HrPWuQy1c7ldz24TbuWkzIkoR6lX7k
         S/lA==
X-Forwarded-Encrypted: i=1; AL+hErFfAk0ZsGJWocQXqNohtccuxQSRPVFOXLBpTAenrf1YhWA6xhawjJIjKriTRAXcDJeKw9l5DhKjj6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ9wHmFD4YOQXf2T6peN1KDJ6Ku3bmjzoAVWEsnqhWfaa1tuft
	eX1VQgK+SFMTFAK9K5dxc9e8mRFwSG26bpUVDQzlboEkLa8m9SCuM6Ux
X-Gm-Gg: AZFdTZf7HHeJ//liPjR50DPY8T3ZIWEf5CiGY83TR1rQdtzyE0uXV+CidXTcglt6GvL
	OkcfVEgpBYs7st+hk+mexjxJEUf9Lm8uGqCJ9ZVkHoeRRh1WfsxIudqoG5WUNuhrSGSKNzMsHif
	W05FOXhbOn18KZrgRNovwxJll30ZadUiQkjacTHLM0nnaBhng2kFe+7gYiEMcTWUL/n9kt9uaoj
	Ce7WSpSPWnnQEN+mrwj/dHnIXKynREypLDfbBPa7IidR0YQLvCKioEvycuqBzttxmcCBOxSloom
	TaJQNXavOuDze2ZH146sIn4VFqtULrNJsta6hCt2qaXq6ie6QjFs6IIGOYcwjZGX34Z+UKsgwFV
	blyxW/CB2pm5S3zEoO5iGnyrb85Hq9mctWoNbFbHHhqDtiQvTIPWkXNDNWa+zGya2jklFiJl9we
	SRNFUKYNQHaBbOrpTDr2S9vR+tERPbk3Jks/oW8HuBeD4qHANHrFzyXezEDZSZ6mj2w3olROn52
	XioAtoDoncYAE3C7fZsV+E4pF3av+pOFQ8MNBB+qxLFrjLEfIycXbSujwm8s69n/7q3mSemk/97
	j+1+JEIRzfuoG4qqARLp1gdpkRLOYQh3jdsXVBunww0o5Mpf8T2qh62syJ46vikXw20au5piTzh
	NAi9gqGobjqm4tCE=
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr8714696eec.5.1798048770265;
        Wed, 23 Dec 2026 09:59:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm18109686eec.3.2026.12.23.09.59.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:29 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 01:59:25 +0800
Message-ID: <20261223175925.94740-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

When a fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE.  fuse_dax_notify_failure() only records
dax_error, while the vmemmap pages backing the device are freed.  DAX
entries left in an extent-map inode's address_space are invalidated
later from fuse_evict_inode() via dax_break_layout_final(), which walks
them with dax_to_folio()/pfn_to_page() and faults on the released
vmemmap.

Add dax_zap_mapping_range() to drop DAX entries without dereferencing
their pages, with periodic rescheduling for large mappings.  Keep DAX
backings referenced on the inode after the last passthrough close while
the mapping still has cached entries, so eviction can check both
dax_alive() and dax_error for each extent and detach from dax_srcu only
after dax_break_layout_final().  For non-cyclic extent maps zap only the
ranges of dead devices before handling the remaining live entries.
New faults and I/O are already rejected via dax_error.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c            | 40 ++++++++++++++++++++++++++
 fs/fuse/ext_map.c   | 68 +++++++++++++++++++++++++++++++++++++++++++++
 fs/fuse/fuse_i.h    |  6 ++++
 fs/fuse/inode.c     |  9 ++++--
 fs/fuse/iomode.c    | 17 +++++++++++-
 include/linux/dax.h |  7 +++++
 6 files changed, 144 insertions(+), 3 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..085f955 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -945,6 +945,46 @@ void dax_delete_mapping_range(struct address_space *mapping,
 }
 EXPORT_SYMBOL_GPL(dax_delete_mapping_range);
 
+/*
+ * Remove DAX entries from @mapping without dereferencing the pages they
+ * point to.  This is used when the backing dax device has already been
+ * torn down and its vmemmap may no longer be valid.
+ */
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end)
+{
+	void *entry;
+	unsigned int scanned = 0;
+	pgoff_t start_idx = start >> PAGE_SHIFT;
+	pgoff_t end_idx;
+	XA_STATE(xas, &mapping->i_pages, start_idx);
+
+	if (end == LLONG_MAX)
+		end_idx = ULONG_MAX;
+	else
+		end_idx = end >> PAGE_SHIFT;
+
+	xas_lock_irq(&xas);
+	xas_for_each(&xas, entry, end_idx) {
+		if (!xa_is_value(entry))
+			continue;
+		entry = wait_entry_unlocked_exclusive(&xas, entry);
+		if (!entry)
+			continue;
+		xas_store(&xas, NULL);
+		mapping->nrpages -= 1UL << dax_entry_order(entry);
+		put_unlocked_entry(&xas, entry, WAKE_ALL);
+		if (++scanned % XA_CHECK_SCHED)
+			continue;
+		xas_pause(&xas);
+		xas_unlock_irq(&xas);
+		cond_resched();
+		xas_lock_irq(&xas);
+	}
+	xas_unlock_irq(&xas);
+}
+EXPORT_SYMBOL_GPL(dax_zap_mapping_range);
+
 static int wait_page_idle(struct page *page,
 			void (cb)(struct inode *),
 			struct inode *inode)
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..2b3f607 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -327,6 +327,74 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
 	return fb->extents[0].backing->type == FUSE_BACKING_DAXDEV;
 }
 
+#if IS_ENABLED(CONFIG_FS_DAX)
+static bool fuse_daxdev_dead(struct fuse_backing *fb)
+{
+	return fb->dax_error || !dax_alive(fb->dax_dev);
+}
+#endif
+
+void fuse_ext_map_evict_dax(struct inode *inode, struct fuse_backing *fb)
+{
+#if IS_ENABLED(CONFIG_FS_DAX)
+	unsigned int i;
+	bool dead = false;
+	int id;
+
+	if (mapping_empty(inode->i_mapping))
+		return;
+
+	if (!fb) {
+		dax_break_layout_final(inode);
+		return;
+	}
+
+	id = dax_read_lock();
+	if (fb->type == FUSE_BACKING_DAXDEV) {
+		if (fuse_daxdev_dead(fb)) {
+			dax_read_unlock(id);
+			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		} else {
+			dax_break_layout_final(inode);
+			dax_read_unlock(id);
+		}
+		return;
+	}
+
+	if (WARN_ON(fb->type != FUSE_BACKING_EXTMAP)) {
+		dax_break_layout_final(inode);
+		dax_read_unlock(id);
+		return;
+	}
+
+	for (i = 0; i < fb->nr_extents; i++) {
+		struct fuse_backing *ext_fb = fb->extents[i].backing;
+
+		if (fuse_daxdev_dead(ext_fb)) {
+			dead = true;
+			if (!fb->cycle_length)
+				dax_zap_mapping_range(inode->i_mapping,
+						(fb->extents[i].start),
+						(fb->extents[i].end - 1));
+		}
+	}
+
+	if (dead && fb->cycle_length) {
+		dax_read_unlock(id);
+		dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		return;
+	}
+
+	/*
+	 * For a non-cyclic map, dead ranges were zapped above and all
+	 * remaining entries still belong to live devices.  dax_srcu
+	 * prevents a concurrent kill_dax() from tearing them down.
+	 */
+	dax_break_layout_final(inode);
+	dax_read_unlock(id);
+#endif
+}
+
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext)
 {
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..c72aa62 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1347,11 +1347,17 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 /* backing.c */
 #ifdef CONFIG_FUSE_PASSTHROUGH
 void fuse_backing_put(struct fuse_backing *fb);
+void fuse_ext_map_evict_dax(struct inode *inode, struct fuse_backing *fb);
 #else
 
 static inline void fuse_backing_put(struct fuse_backing *fb)
 {
 }
+
+static inline void fuse_ext_map_evict_dax(struct inode *inode,
+					  struct fuse_backing *fb)
+{
+}
 #endif
 
 struct fuse_backing *fuse_backing_lookup(struct fuse_conn *fc, u64 backing_id);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 98af2bb..3f3adcd 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,13 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_is_dirty(inode, false));
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) &&
+		    FUSE_IS_EXTMAP_DAX(inode))
+			fuse_ext_map_evict_dax(inode, fuse_inode_backing(fi));
+		else
+			dax_break_layout_final(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..2ae3f15 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -11,6 +11,7 @@
 #include <linux/sched.h>
 #include <linux/file.h>
 #include <linux/fs.h>
+#include <linux/pagemap.h>
 
 /*
  * Return true if need to wait for new opens in caching mode.
@@ -134,7 +135,21 @@ void fuse_inode_uncached_io_end(struct fuse_inode *fi)
 	fi->iocachectr++;
 	if (!fi->iocachectr) {
 		wake_up(&fi->direct_io_waitq);
-		oldfb = fuse_inode_backing_set(fi, NULL);
+		oldfb = fuse_inode_backing(fi);
+		/*
+		 * Keep a DAX backing pinned after the last passthrough
+		 * open only while the inode still has cached pages/DAX
+		 * entries.  Eviction needs to check whether the backing
+		 * device was torn down before cleaning them; if the
+		 * mapping is empty there is nothing to clean and the
+		 * backing can be released now.
+		 */
+		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
+			      !fuse_backing_is_dax(oldfb) ||
+			      mapping_empty(&fi->inode.i_data)))
+			oldfb = fuse_inode_backing_set(fi, NULL);
+		else
+			oldfb = NULL;
 	}
 	spin_unlock(&fi->lock);
 	if (oldfb)
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..381e08b 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -233,6 +233,11 @@ static inline int __must_check dax_break_layout(struct inode *inode,
 static inline void dax_break_layout_final(struct inode *inode)
 {
 }
+
+static inline void dax_zap_mapping_range(struct address_space *mapping,
+					 loff_t start, loff_t end)
+{
+}
 #endif
 
 bool dax_alive(struct dax_device *dax_dev);
@@ -260,6 +265,8 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
-- 
2.50.1 (Apple Git-155)

