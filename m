Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092343;
	b=ARl6uvwi5WRLwBjyqLmD9GpXF90E6hPxaBHqf4qcp30M/92EHB6LLz8ydWic3xhGTQCw
	 91qTN4DLEj97N3HCDzFZSSsfB2tS/QYfCQ2w8eksAEYHbrugrBO63QHQcBAFq5cKgnDWl
	 Hv/kVOfiMQF0skrrh1Q9SVYGSMoolC/rsUBTEIEQ1lApiuxPinIP2o17eFGBINDP2kzT9
	 4qdX5ATGjScM5cmj2+YmdPbdDu4crQ4e+jUJprDoC78L4j+b6Ru1TC2InNvNQoMDKFKZO
	 y/Xw5j6ao59z1pYcb/5vT9dPZyfDvyZNT4Dk2Njif146uEXQ5CP5PNGIjeDRGnUm/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bj/cdRWLgcXK6QT3HtVPTQuvWqLUDguRFnml1heiXac=;
	b=1fAvAuO2Nz8kwg7pHoQlNXXej3YMXnE0JIRJTu3G1w6CAJFrabqLeVKDvdyIeWEemKZ5
	 ykweJjV31pp3K8Eb26KlDfuqCl47iVLrqJnRV17NkSA2iRlAmwmX/t+pR/mYuo11vxPPI
	 mrFmWZfsQ6ORVtZby8Xm5/sGgTx5+H74IR5cA9UJV1A1HXYlIg4h6AaI8k+Lxd8UtUSnu
	 O7PWNJLUOlDeADOugporh9NLumfrRHpJ1DP6OVjiqOrtGUmCHfV3madB38vykEa2vJqbV
	 MLeJJVnhGlHjiP2cQ+X7PM0s1cXk54vvDWkgKXR/xS/Wouu/3YkCkmaM19Rcbla5Meg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWsF5jXk;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B565606A333
	for <linux-cxl@vger.kernel.org>; Thu, 24 Dec 2026 06:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B565606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWsF5jXk
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1cd844d8719so470408c88.1
        for <linux-cxl@vger.kernel.org>; Wed, 23 Dec 2026 22:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092342; x=1798697142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bj/cdRWLgcXK6QT3HtVPTQuvWqLUDguRFnml1heiXac=;
        b=LWsF5jXkBIl4RzNxl17M7E97z7jLIFoEt0uyOU+9Kxr6tcnu5NMpTSLnr+6sPEPPaJ
         mWqAaSciEvEmj45t5mBWp6SKZSug0CQcnYzPq61wuJ3/Nc5Hx5N9ku/UqL62xEo0VSFD
         l4lLlZRvU+q9pXDclo0jL+5kaOG2yJRCyaApSD5OOzlJ4w42BTx1InaD+YGwdWVCDJNT
         lhjj9hBN2Kz2ivDcpzYwFuxvKTG5tePRdMKrKGW7VZ2h25JtAiPlrvtrWLJjCn1jADTq
         M/VXH/zXCRXGcMCe+rLc/40Dq8Im1sQKM1cYt4JdqrwQWFyPX2+dLBN1vSKJt8+xJEf/
         1Q3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092342; x=1798697142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bj/cdRWLgcXK6QT3HtVPTQuvWqLUDguRFnml1heiXac=;
        b=E553cYSPuu5mDtLZUuOeLEgjXITsPzpR+mYIe3giiXpGomX8GimjBV5xFaIgjI2LhI
         uLfAX8gxhxJ02X6hIqI20C8zAyKmxVIn0j3dnWQIzvmasBb5HJwbcsBEMt+E7SqWg6SE
         GI5hDHJlZA30gccV0ndklqjTT1LtLL6qDQo+MeuDwpSYTyKrl/jUsEVE7CG6FTMfz9GD
         wQ2AZWcNCleTOkTvWdWbP/5KZDfEPT/QmqfCrlWwdgZM78fKOJ9xyjIIJrT8l2bPE0k3
         Kac0VMXgswjzaY009KclPclJrTFDJsUyHGZ9f5e/kJvMWHRCtTdKhDD+RJM+QDjeduSh
         pUTQ==
X-Forwarded-Encrypted: i=1; AL+hErEwWZq8GTOFlDEOKkSS5yomoJd7tMXxsSKX4qHAj9s0xKeZPzSN/uV4Jq8ADcghjJjG8KXFors53x4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0OIknAeSyrGcJmzFQEBca8FoQ5R6MVTblijOEZGEWbL4mgz0Q
	Mg9/88nQ9Cs8m7pexl7F/V76c27cWA/R0osn5N4Y6+y5Z/HX5395aXcW
X-Gm-Gg: AZFdTZcabf4f7fJuxiP2cFd49eockg30dgwmaOox0giGcEGD3tUrCiMp2zk2yo/jV2B
	u2VmZXNX3S7hJl66vl9fk99sBkrIoxYtRfuc3fAfMkUuosUbc+DwEliEkFwVyz0WdQFspFSvmmy
	kBW87C+OV4o+DLKNpj48hTED/GEVSBzhrSMFg6t67nyaPhgGkCeWsbjuCqEUzTpbBrgzFMZiCug
	xDtSpJGFYzLDbPGxtTEcBA2pV8E81q8PAmHXutBTneDvcQAmsUTScVVJ8H2TwsV9z379zFrX7zs
	nh4c3Rh3336O69UzS4MP8qBeWo7fsvUNDSKLdITj+aDwqgLFuryyTbI0MBMysgfpfbTzAiVFWw+
	gvrvxKxYC6C8RADsH67TGXB3O21AoyME89+8D286I4C3vgZc8Vg3zrvVRHdnJn1ynEKc8uH7+V+
	BdghIhXKuhRcqWG1Q6pH3NwtsG+8VmoQcDDg7oXFUKX81cEVzs5trcARsJkdZbx9YSWKxLtE/Nw
	bakrlSHCOVFaGA/qLqc/hw41eVTw3V7UtLn+yQhFxujJS2DDJsko+VhlhzOTu+UfDdTatD8vHSI
	m34jFZW6trtXANzD9i8T1cIR9kiQMXaIDcO8JlI5XF8dNiFd/Flsq+9iLjVHj0zotLZ3JZ36bkE
	ExUYkIWFLLhKEDTMtmEiAnWgi6baqoCSv5URFVw==
X-Received: by 2002:a05:701b:450c:20b0:1c5:d0d1:4e27 with SMTP id a92af1059eb24-1c9b669b768mr6871087c88.12.1798092341411;
        Wed, 23 Dec 2026 22:05:41 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm45997248c88.3.2026.12.23.22.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 22:05:41 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 14:05:36 +0800
Message-ID: <20261224060536.83920-1-zhuruofan.zrf@alibaba-inc.com>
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

When an fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE, and devres then tears down the dev_pagemap and
frees the vmemmap pages backing the device.  DAX entries left in an
extent-map inode's address_space are invalidated later from
fuse_evict_inode() via dax_break_layout_final(), which walks them with
dax_to_folio()/pfn_to_page() and faults on the released vmemmap.

Add a FUSE extent-map specific dax_break_layout_final_fsdev() that takes
a live dev_pagemap reference before dereferencing each DAX entry's folio.
All acquired pagemap references are retained in a growable per-eviction
cache (inline array for common <=4-device inodes, grown with GFP_KERNEL
outside xas_lock_irq() for larger multi-device extent maps) across busy
waits until the entire inode scan completes, and every put_dev_pagemap()
is deferred outside xas_lock_irq().  Tag fsdev_dax pagemaps with
PGMAP_FSDEV_DAX published via smp_store_release() only after
devm_memremap_pages() and the probe-time folio cleanup have initialized
all ranges and struct pages, and register its cleanup before
devm_memremap_pages() so devres LIFO clears the flag only after
memunmap_pages() has drained pgmap->ref and unmapped the ranges.
dax_break_layout_final_fsdev() acquires PGMAP_FSDEV_DAX, verifies
MEMORY_DEVICE_FS_DAX and pgmap_pfn_valid(), and skips entries whose
pagemap is dead, still probing, belongs to another driver after rebind,
or whose folio belongs to another owner.

Remove the devres unbind registration of fsdev_clear_folio_state() from
drivers/dax/fsdev.c.  Because devres unwinds in LIFO order, running
dax_folio_reset_order() on unbind executed before memunmap_pages()
killed and drained pgmap->ref, racing with eviction and pinned folios
(clearing compound tail state while eviction waited on a pinned head, or
clearing folio->mapping before eviction checked ownership).  Leaving
folio teardown to memunmap_pages() preserves folio metadata until all
live pgmap references and pinned folios drain, after which
memunmap_pages() poisons and frees the vmemmap and subsequent drivers
reinitialize struct pages on probe.  Keep the probe-time sweep before
publication, skipping already-clean folios, honoring altmap offsets, and
calling cond_resched() periodically to avoid softlockups on large DAX
devices.

Serialize fsdev_dax folio state updates between dax_associate_entry(),
dax_disassociate_entry(), and dax_break_layout_final_fsdev() using
cacheline-aligned striped spinlocks hashed by pfn >> PMD_ORDER so
compound PMD heads and tails serialize on the same lock, acquiring the
lock before resolving dax_to_folio(entry) so head/tail transitions cannot
tear.  Gate locking in dax_associate_entry() and dax_disassociate_entry()
on a static_branch_unlikely() key refcounted by fsdev_dax probe/unbind
so non-fsdev FS-DAX users (XFS, ext4, EROFS, virtiofs) execute a patched
NOP with zero struct page loads or locking overhead, and use plain
spin_lock() since all callers already hold xas_lock_irq().  Annotate the
concurrent FUSE dax_error accesses with READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 drivers/dax/fsdev.c      |  64 ++++++--
 fs/dax.c                 | 331 ++++++++++++++++++++++++++++++++++++++-
 fs/fuse/backing.c        |   2 +-
 fs/fuse/ext_map.c        |   2 +-
 fs/fuse/inode.c          |   4 +-
 include/linux/dax.h      |  15 ++
 include/linux/memremap.h |   2 +
 7 files changed, 401 insertions(+), 19 deletions(-)

diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
index 910665c..fab1407 100644
--- a/drivers/dax/fsdev.c
+++ b/drivers/dax/fsdev.c
@@ -10,6 +10,7 @@
 #include <linux/uio.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -142,6 +143,14 @@ static void fsdev_clear_pgmap_ops(void *data)
 	pgmap->owner = NULL;
 }
 
+static void fsdev_release_pgmap(void *data)
+{
+	struct dev_pagemap *pgmap = data;
+
+	WRITE_ONCE(pgmap->flags, pgmap->flags & ~PGMAP_FSDEV_DAX);
+	dax_fsdev_active_put();
+}
+
 /*
  * Page map operations for FS-DAX mode
  * Similar to fsdax_pagemap_ops in drivers/nvdimm/pmem.c
@@ -191,27 +200,36 @@ static const struct dev_pagemap_ops fsdev_pagemap_ops = {
  * At probe time, no filesystem should be mounted yet, so all mappings
  * are stale and must be cleared along with compound state.
  */
-static void fsdev_clear_folio_state(struct dev_dax *dev_dax)
+static void fsdev_clear_folio_state(struct dev_dax *dev_dax,
+				    struct dev_pagemap *pgmap)
 {
+	struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+	unsigned int scanned = 0;
+
 	for (int i = 0; i < dev_dax->nr_range; i++) {
 		struct range *range = &dev_dax->ranges[i].range;
 		unsigned long pfn = PHYS_PFN(range->start);
 		unsigned long end_pfn = PHYS_PFN(range->end) + 1;
 
+		if (!i && altmap)
+			pfn = max(pfn, PHYS_PFN(pgmap->range.start) +
+				       vmem_altmap_offset(altmap));
+
 		while (pfn < end_pfn) {
 			struct folio *folio = pfn_folio(pfn);
-			int order = dax_folio_reset_order(folio);
+			int order = 0;
+
+			if (folio_order(folio) || folio->mapping ||
+			    folio->share)
+				order = dax_folio_reset_order(folio);
 
 			pfn += 1UL << order;
+			if (!(++scanned & 255))
+				cond_resched();
 		}
 	}
 }
 
-static void fsdev_clear_folio_state_action(void *data)
-{
-	fsdev_clear_folio_state(data);
-}
-
 static int fsdev_open(struct inode *inode, struct file *filp)
 {
 	struct dax_device *dax_dev = inode_dax(inode);
@@ -340,6 +358,17 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	pgmap->ops = &fsdev_pagemap_ops;
 	pgmap->owner = dev_dax;
 
+	/*
+	 * Enable fsdev folio-state locking and register cleanup before
+	 * devm_memremap_pages() so devres LIFO clears PGMAP_FSDEV_DAX and
+	 * disables the static key only after memunmap_pages() has killed
+	 * and drained pgmap->ref and unmapped the ranges.
+	 */
+	dax_fsdev_active_get();
+	rc = devm_add_action_or_reset(dev, fsdev_release_pgmap, pgmap);
+	if (rc)
+		return rc;
+
 	addr = devm_memremap_pages(dev, pgmap);
 	if (IS_ERR(addr))
 		return PTR_ERR(addr);
@@ -351,15 +380,20 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 
 	/*
 	 * Clear any stale compound folio state left over from a previous
-	 * driver (e.g., device_dax with vmemmap_shift). Also register this
-	 * as a devm action so folio state is cleared on unbind, ensuring
-	 * clean pages for subsequent drivers (e.g., kmem for system-ram).
+	 * driver (e.g., device_dax with vmemmap_shift).  This runs only at
+	 * probe before publishing PGMAP_FSDEV_DAX or exposing the device;
+	 * running it on unbind before memunmap_pages() would race with
+	 * eviction waiting on pinned folios, whereas memunmap_pages() already
+	 * poisons and unmaps the vmemmap after all pgmap refs drain.
 	 */
-	fsdev_clear_folio_state(dev_dax);
-	rc = devm_add_action_or_reset(dev, fsdev_clear_folio_state_action,
-				      dev_dax);
-	if (rc)
-		return rc;
+	fsdev_clear_folio_state(dev_dax, pgmap);
+
+	/*
+	 * Publish PGMAP_FSDEV_DAX after memremap_pages() and the probe sweep
+	 * have finished initializing all ranges and struct pages.  Pairs with
+	 * smp_load_acquire() in dax_evict_fsdev_entry().
+	 */
+	smp_store_release(&pgmap->flags, pgmap->flags | PGMAP_FSDEV_DAX);
 
 	/* Detect whether the data is at a non-zero offset into the memory */
 	if (pgmap->range.start != dev_dax->ranges[0].range.start) {
diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..eb2fde6 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -7,16 +7,23 @@
  */
 
 #include <linux/atomic.h>
+#include <linux/bits.h>
 #include <linux/blkdev.h>
 #include <linux/buffer_head.h>
+#include <linux/cache.h>
 #include <linux/dax.h>
 #include <linux/fs.h>
+#include <linux/hash.h>
 #include <linux/highmem.h>
+#include <linux/jump_label.h>
 #include <linux/memcontrol.h>
+#include <linux/memremap.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
+#include <linux/slab.h>
 #include <linux/uio.h>
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
@@ -377,6 +384,45 @@ static void dax_folio_make_shared(struct folio *folio)
 	folio->share = 1;
 }
 
+#define DAX_FOLIO_LOCK_BITS	8
+#define DAX_FOLIO_LOCKS		BIT(DAX_FOLIO_LOCK_BITS)
+
+struct dax_folio_lock {
+	spinlock_t lock;	/* serializes fsdev_dax folio state updates */
+} ____cacheline_aligned_in_smp;
+
+static struct dax_folio_lock dax_folio_state_locks[DAX_FOLIO_LOCKS];
+
+static int __init init_dax_folio_locks(void)
+{
+	int i;
+
+	for (i = 0; i < DAX_FOLIO_LOCKS; i++)
+		spin_lock_init(&dax_folio_state_locks[i].lock);
+	return 0;
+}
+fs_initcall(init_dax_folio_locks);
+
+static DEFINE_STATIC_KEY_FALSE(dax_fsdev_active);
+
+void dax_fsdev_active_get(void)
+{
+	static_branch_inc(&dax_fsdev_active);
+}
+EXPORT_SYMBOL_GPL(dax_fsdev_active_get);
+
+void dax_fsdev_active_put(void)
+{
+	static_branch_dec(&dax_fsdev_active);
+}
+EXPORT_SYMBOL_GPL(dax_fsdev_active_put);
+
+static spinlock_t *dax_folio_lock_for_pfn(unsigned long pfn)
+{
+	return &dax_folio_state_locks[hash_long(pfn >> PMD_ORDER,
+						DAX_FOLIO_LOCK_BITS)].lock;
+}
+
 /**
  * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
  * @folio: The folio to reset
@@ -414,8 +460,9 @@ int dax_folio_reset_order(struct folio *folio)
 	}
 
 	folio_reset_order(folio);
+	ClearPageHead(&folio->page);
 
-	for (int i = 0; i < (1UL << order); i++) {
+	for (int i = 1; i < (1UL << order); i++) {
 		struct page *page = folio_page(folio, i);
 		struct folio *f = (struct folio *)page;
 
@@ -478,11 +525,18 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 				unsigned long address, bool shared)
 {
 	unsigned long size = dax_entry_size(entry), index;
+	spinlock_t *lock = NULL;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (static_branch_unlikely(&dax_fsdev_active)) {
+		lockdep_assert_irqs_disabled();
+		lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+		spin_lock(lock);
+	}
+
 	folio = dax_to_folio(entry);
 	index = linear_page_index(vma, address & ~(size - 1));
 	if (shared && (folio->mapping || dax_folio_is_shared(folio))) {
@@ -499,18 +553,31 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 		folio->mapping = mapping;
 		folio->index = index;
 	}
+
+	if (lock)
+		spin_unlock(lock);
 }
 
 static void dax_disassociate_entry(void *entry, struct address_space *mapping,
 				bool trunc)
 {
+	spinlock_t *lock = NULL;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (static_branch_unlikely(&dax_fsdev_active)) {
+		lockdep_assert_irqs_disabled();
+		lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+		spin_lock(lock);
+	}
+
 	folio = dax_to_folio(entry);
 	dax_folio_put(folio);
+
+	if (lock)
+		spin_unlock(lock);
 }
 
 static struct page *dax_busy_page(void *entry)
@@ -1016,6 +1083,268 @@ void dax_break_layout_final(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(dax_break_layout_final);
 
+#define DAX_PGMAP_CACHE_INLINE	4
+
+struct dax_pgmap_cache {
+	struct dev_pagemap *inline_entries[DAX_PGMAP_CACHE_INLINE];
+	struct dev_pagemap **entries;
+	struct dev_pagemap *overflow;
+	unsigned int nr;
+	unsigned int cap;
+};
+
+static void dax_pgmap_cache_init(struct dax_pgmap_cache *cache)
+{
+	cache->entries = cache->inline_entries;
+	cache->overflow = NULL;
+	cache->nr = 0;
+	cache->cap = DAX_PGMAP_CACHE_INLINE;
+}
+
+static void dax_pgmap_cache_release(struct dax_pgmap_cache *cache)
+{
+	unsigned int i;
+
+	if (cache->overflow) {
+		put_dev_pagemap(cache->overflow);
+		cache->overflow = NULL;
+	}
+	for (i = 0; i < cache->nr; i++)
+		put_dev_pagemap(cache->entries[i]);
+	if (cache->entries != cache->inline_entries)
+		kfree(cache->entries);
+	cache->entries = cache->inline_entries;
+	cache->nr = 0;
+	cache->cap = DAX_PGMAP_CACHE_INLINE;
+}
+
+static int dax_pgmap_cache_grow(struct dax_pgmap_cache *cache)
+{
+	struct dev_pagemap **entries;
+	unsigned int new_cap;
+
+	if (cache->nr < cache->cap)
+		return 0;
+
+	if (check_mul_overflow(cache->cap, 2U, &new_cap))
+		return -ENOMEM;
+
+	if (cache->entries == cache->inline_entries) {
+		entries = kmalloc_array(new_cap, sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+		memcpy(entries, cache->inline_entries,
+		       cache->nr * sizeof(*entries));
+	} else {
+		entries = krealloc_array(cache->entries, new_cap,
+					 sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+	}
+
+	cache->entries = entries;
+	cache->cap = new_cap;
+	return 0;
+}
+
+static void dax_pgmap_cache_add(struct dax_pgmap_cache *cache,
+				struct dev_pagemap *pgmap)
+{
+	if (cache->overflow && !dax_pgmap_cache_grow(cache)) {
+		cache->entries[cache->nr++] = cache->overflow;
+		cache->overflow = NULL;
+	}
+	if (!dax_pgmap_cache_grow(cache)) {
+		cache->entries[cache->nr++] = pgmap;
+		return;
+	}
+
+	/*
+	 * Under OOM with >DAX_PGMAP_CACHE_INLINE distinct fsdev_dax devices,
+	 * keep @pgmap in the single overflow slot so the current entry (and
+	 * any busy wait on it) still retains its pagemap reference cleanly.
+	 */
+	if (cache->overflow)
+		put_dev_pagemap(cache->overflow);
+	cache->overflow = pgmap;
+}
+
+static struct dev_pagemap *
+dax_pgmap_cache_find(struct dax_pgmap_cache *cache, unsigned long pfn)
+{
+	unsigned int i;
+
+	if (cache->overflow && pgmap_pfn_valid(cache->overflow, pfn))
+		return cache->overflow;
+	for (i = 0; i < cache->nr; i++) {
+		if (pgmap_pfn_valid(cache->entries[i], pfn))
+			return cache->entries[i];
+	}
+	return NULL;
+}
+
+enum dax_fsdev_evict_status {
+	DAX_FSDEV_EVICT_DONE,
+	DAX_FSDEV_EVICT_BUSY,
+	DAX_FSDEV_EVICT_CACHE_FULL,
+};
+
+static enum dax_fsdev_evict_status
+dax_evict_fsdev_entry(struct address_space *mapping,
+		      struct dax_pgmap_cache *cache, void *entry,
+		      struct page **busy_page,
+		      struct dev_pagemap **pending_pgmap,
+		      struct dev_pagemap **put_pgmap)
+{
+	unsigned long pfn = dax_to_pfn(entry);
+	spinlock_t *lock = dax_folio_lock_for_pfn(pfn);
+	struct dev_pagemap *pgmap;
+	struct folio *folio;
+
+	pgmap = dax_pgmap_cache_find(cache, pfn);
+	if (!pgmap) {
+		pgmap = get_dev_pagemap(pfn);
+		if (!pgmap)
+			return DAX_FSDEV_EVICT_DONE;
+		/*
+		 * Acquire PGMAP_FSDEV_DAX published with smp_store_release()
+		 * in fsdev_dax_probe() after memremap_pages() and probe-time
+		 * folio reset have initialized all ranges and struct pages.
+		 * Defer put_dev_pagemap() until after xas_unlock_irq().
+		 */
+		if (!(smp_load_acquire(&pgmap->flags) & PGMAP_FSDEV_DAX) ||
+		    READ_ONCE(pgmap->type) != MEMORY_DEVICE_FS_DAX ||
+		    !pgmap_pfn_valid(pgmap, pfn)) {
+			*put_pgmap = pgmap;
+			return DAX_FSDEV_EVICT_DONE;
+		}
+		if (cache->nr == cache->cap) {
+			*pending_pgmap = pgmap;
+			return DAX_FSDEV_EVICT_CACHE_FULL;
+		}
+		cache->entries[cache->nr++] = pgmap;
+	}
+
+	/*
+	 * Serialize against concurrent fsdev_dax folio state updates on the
+	 * same PMD-aligned PFN bucket (e.g. a new owner after rebind).
+	 * Resolve folio inside the lock so head/tail transitions cannot tear.
+	 */
+	lockdep_assert_irqs_disabled();
+	spin_lock(lock);
+	folio = dax_to_folio(entry);
+	if (page_pgmap(&folio->page) == pgmap && folio->mapping == mapping) {
+		if (folio_ref_count(folio) - folio_mapcount(folio))
+			*busy_page = &folio->page;
+		else
+			dax_folio_put(folio);
+	}
+	spin_unlock(lock);
+
+	return *busy_page ? DAX_FSDEV_EVICT_BUSY : DAX_FSDEV_EVICT_DONE;
+}
+
+/*
+ * Remove all DAX entries from a FUSE extent-map inode, waiting for pinned
+ * pages to become idle.
+ *
+ * An fsdev DAX device may have been torn down before the inode is evicted,
+ * in which case its vmemmap is gone and the pages must not be dereferenced.
+ * Take a live dev_pagemap reference before looking at a folio: that keeps
+ * the vmemmap alive, and entries whose pagemap is dead, dying, still being
+ * initialized, or belongs to another owner after a rebind are removed
+ * without touching the page.
+ */
+void dax_break_layout_final_fsdev(struct inode *inode)
+{
+	struct address_space *mapping = inode->i_mapping;
+	struct dax_pgmap_cache cache;
+	pgoff_t index = 0;
+
+	if (!dax_mapping(mapping))
+		return;
+
+	dax_pgmap_cache_init(&cache);
+	unmap_mapping_pages(mapping, 0, 0, 0);
+
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct dev_pagemap *pending_pgmap = NULL;
+		struct dev_pagemap *put_pgmap = NULL;
+		struct page *busy_page = NULL;
+		pgoff_t retry_index = 0;
+		unsigned int scanned = 0;
+		void *entry;
+
+		xas_lock_irq(&xas);
+		xas_for_each(&xas, entry, ULONG_MAX) {
+			unsigned int order;
+
+			if (WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			entry = wait_entry_unlocked_exclusive(&xas, entry);
+			if (!entry || WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			order = dax_entry_order(entry);
+
+			if (!dax_is_zero_entry(entry) &&
+			    !dax_is_empty_entry(entry)) {
+				enum dax_fsdev_evict_status status;
+
+				status = dax_evict_fsdev_entry(mapping, &cache,
+							       entry,
+							       &busy_page,
+							       &pending_pgmap,
+							       &put_pgmap);
+				if (status != DAX_FSDEV_EVICT_DONE) {
+					retry_index = xas.xa_index;
+					put_unlocked_entry(&xas, entry,
+							   WAKE_NEXT);
+					break;
+				}
+			}
+
+			xas_store(&xas, NULL);
+			mapping->nrpages -= 1UL << order;
+			put_unlocked_entry(&xas, entry, WAKE_ALL);
+
+			scanned++;
+			if (put_pgmap || !(scanned % XA_CHECK_SCHED)) {
+				xas_pause(&xas);
+				xas_unlock_irq(&xas);
+				if (put_pgmap) {
+					put_dev_pagemap(put_pgmap);
+					put_pgmap = NULL;
+				}
+				if (!(scanned % XA_CHECK_SCHED))
+					cond_resched();
+				xas_lock_irq(&xas);
+			}
+		}
+		xas_unlock_irq(&xas);
+
+		if (pending_pgmap) {
+			dax_pgmap_cache_add(&cache, pending_pgmap);
+			index = retry_index;
+			continue;
+		}
+		if (!busy_page)
+			break;
+
+		/*
+		 * Keep all acquired pagemap references in @cache while
+		 * sleeping so memunmap_pages() cannot free vmemmap for any
+		 * page of this inode that is still GUP- or DMA-pinned.  Do not
+		 * hold dax_srcu, so kill_dax() is not blocked on the pin.
+		 */
+		wait_page_idle_uninterruptible(busy_page, inode);
+		index = retry_index;
+	}
+
+	dax_pgmap_cache_release(&cache);
+}
+EXPORT_SYMBOL_GPL(dax_break_layout_final_fsdev);
+
 /*
  * Invalidate DAX entry if it is clean.
  */
diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 7d01990..288234e 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -120,7 +120,7 @@ static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 le
 
 	fb = dax_holder(daxdev);
 	if (fb)
-		fb->dax_error = true;
+		WRITE_ONCE(fb->dax_error, true);
 
 	return 0;
 }
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..25749a1 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -186,7 +186,7 @@ static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t l
 	if (WARN_ON(fie->backing->type != FUSE_BACKING_DAXDEV))
 		return fuse_EIO("wrong type backing for extent");
 
-	if (fie->backing->dax_error) {
+	if (READ_ONCE(fie->backing->dax_error)) {
 		fuse_make_bad(inode);
 		return fuse_EIO("dax error");
 	}
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index b93a43a..610da5a 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,7 +146,9 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (IS_DAX(inode))
+	if (FUSE_IS_EXTMAP_DAX(inode))
+		dax_break_layout_final_fsdev(inode);
+	else if (IS_DAX(inode))
 		dax_break_layout_final(inode);
 
 	truncate_inode_pages_final(&inode->i_data);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..880087a 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -151,6 +151,9 @@ int fs_dax_get(struct dax_device *dax_dev, void *holder,
 int dax_writeback_mapping_range(struct address_space *mapping,
 		struct dax_device *dax_dev, struct writeback_control *wbc);
 int dax_folio_reset_order(struct folio *folio);
+void dax_fsdev_active_get(void);
+void dax_fsdev_active_put(void);
+void dax_break_layout_final_fsdev(struct inode *inode);
 
 dax_entry_t dax_lock_folio(struct folio *folio);
 void dax_unlock_folio(struct folio *folio, dax_entry_t cookie);
@@ -174,6 +177,18 @@ static inline int dax_writeback_mapping_range(struct address_space *mapping,
 	return -EOPNOTSUPP;
 }
 
+static inline void dax_fsdev_active_get(void)
+{
+}
+
+static inline void dax_fsdev_active_put(void)
+{
+}
+
+static inline void dax_break_layout_final_fsdev(struct inode *inode)
+{
+}
+
 static inline dax_entry_t dax_lock_folio(struct folio *folio)
 {
 	if (IS_DAX(folio->mapping->host))
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index e3c2ccf..f671ced 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -2,6 +2,7 @@
 #ifndef _LINUX_MEMREMAP_H_
 #define _LINUX_MEMREMAP_H_
 
+#include <linux/bits.h>
 #include <linux/mmzone.h>
 #include <linux/range.h>
 #include <linux/ioport.h>
@@ -109,6 +110,7 @@ struct dev_pagemap_ops {
 };
 
 #define PGMAP_ALTMAP_VALID	(1 << 0)
+#define PGMAP_FSDEV_DAX		BIT(1)
 
 /**
  * struct dev_pagemap - metadata for ZONE_DEVICE mappings
-- 
2.50.1 (Apple Git-155)

