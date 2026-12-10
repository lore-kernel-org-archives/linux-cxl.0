Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898853;
	b=Re9Xg9mkXXuLfij1MILSE9Jcr8lphguJK6kJJgu65SEVUvRe+2afKQ5f/ZyAKfeg0QKC
	 65HZ4z4VAUjrUyuc9aDtAwrz6uixcEHXNRI1aGtXwO3dJRj1XCeDXcXpga6+rArs6d91b
	 Vs2IDBfKBUV4C52ez6mxf/a2K+imrtA+EBDWZhsV/YpNhhJIvvm/AdoknBa3UhHq6YVUd
	 pUvOExU/knkhUA44wCkvhY8GqupTrYjPycZ6ViOCwcuINkS7J0CR27yennnfpDmYZ31at
	 wUfjMeuGGG4Nxs7QqUyIBJzFB4cKr0zXEi+ra8VrqTKtFoadPqv0lFYdNWmUDiBKc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=E/YifLyUam82MbLLXbuHkDPFeSKLCfQxR+gE07lJqkk=;
	b=V0VMDpan0BLok7dTudKV3eicr9BKJ2HmFjJ+TZbpzVsWgG7jpurDqUK8vCKgDCpttwnt
	 YMiS+JEcFO+VdLwLuz6uKEtnM7J8dFNNS3SlTjJcCdkSo+YLGa72joEdV5IL+jFwwdKQC
	 OQZqo4JiRtI9t5R8+u4Zx1BEUtvfZGVAvRezoK9xwZiirsCOUIHG1IbJfIYV3Xfz38x34
	 mmtmiO58nZ1KV/5ckkVVbF/KJGdxNF3DaPTk2Wtv585ZUyMqqXOAz9YNFAOaEHDVzBJw0
	 oWQ8Ni7VnH9M0/j0HDXnRO6z2sLos20eWudGDzZuFQsWMUaGDN5UYcCHyz0/Ws6nyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=RqpqklUc;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7EE606A32D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 10:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=RqpqklUc
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1101449f8f.2
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 02:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898851; x=1797503651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/YifLyUam82MbLLXbuHkDPFeSKLCfQxR+gE07lJqkk=;
        b=RqpqklUckWGEtV3uSuna8U8UFdqf6DgpHirquAoEQ18GIzmTpGIfO8Ga3nyUq5nXLf
         hIk5m00BjrGwpuAa6sCsfg49A7v0dUDo/AFRUDHrAhkuGnTA7SMe/LlmkP514ElI95NY
         EVC/yRjSgFgYoXpvkNHFECLuDk3zooT1feAPy1IaV53hiwwQQdDSoQrWspZx3fC2nPnm
         4bFwmjhHszcylFwV0oOpB0gXHy6k+EaorJOtvy7kk/oXtM/5S/r789m4PWQvC3rmluou
         Nedb/mHvTZcKSCDqQoUoZvYrHhdMN0HnR18qqfeU407sZZji53+xO7v2CNz7WNyubuke
         mrKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898851; x=1797503651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/YifLyUam82MbLLXbuHkDPFeSKLCfQxR+gE07lJqkk=;
        b=hp9ImQNlWKGu0zGCfUaahenYlHDQxOW/m6r5xLncVzcMNSC6tXFAmjwghnjxCp1bth
         HiWiKjd9AyJ/e6mbjtW42SvTWmscA3VW/AKFf5Io0Yz+kpJIXquk7h1MuWVOym3WNFvk
         ifvNJpWlu+JjX9nx2EsMWEQusrDe3TBdJFSZ8Uf9FEDkqo3b8rXkHA4xVqbRDpM+DwMA
         FXhP+6L1NlVdnaeNhe78bJyju1aIU0bXnrFU4FOLU47uV7rxLYP4Lt5WfofgOgMNidZS
         3v6DJcw2kI8XqZNvnOIXrV7tm/CT61SWxEI20EIos3SSnsk2TbKT5EvuhJKV9Ug2m2TX
         zGRQ==
X-Forwarded-Encrypted: i=1; AL+hErH1tYTpVHD3bOlk2yFtIu7/tvlAdmy0rAPW/fDe3+yB4KeHiQkLenYfmGU3/C41R4X9vyQuj8jAwCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xtM8Km7Ytd+MZFCGhtwlMjkEyyCY/UGj2bbIVUQNjHKmQHqlf
	vgTPs762s3FfgMgGeN9hxsz0mQrJwyDIvQY22WBNqR+/jy5nlgbvFV0uzTpOq3t7dAg=
X-Gm-Gg: AZFdTZfV29kVQuKMTI7cLufM+/GsdYjtA4flFxe//1NKZeR/weQTxgAONu/UmkiEm0H
	Ya9Xvwei/XSGrPN5au+Mf8FBG9oznZGMrpgeDgvgZjA1LT4NrkxibDKXChWhdjSArVZmx0q2TCP
	uny1CFaunw1SkQC2WUVzG9lt3bDYpYLLM4gyi28PKLtKngeMgKAQZLeSPfFqFagTISZx/KWF7bC
	vPgHrUuzzqs2hc80dH584VZctdVt8LZIUINWKlntxUmJSwvBr0WZTBOYsXYB8rAo+goD575NWJt
	vk/x+AFna3CI9mHxAXe+5QKcon3HtqSTTsqcTehrSIL7+Ti2i921lFA/NqCuCMvyxZp8eZtINBv
	oyyIdh9F5gPzDvLsAnRqz3BKCPDIdtrRHP5GjqAk0+xK63OFIYE5SNuYIguwjEKp9IEtR8jxJzV
	NRFob0Yxhx4idF2h+sikxbnMeLlB1x3cWK/88ga8mZxVyUivtJoLjVZj1Gs9hI4ievpxWAUTxlE
	Jgl4rfaFyqZZSs4iYR4ezQ+yrQdkRTskB+maoX9kIUUmk5lCRc8rU4N38B8IvkhSqsy2ajcRuMJ
	KCZKTFRIYjFgQIFbXrkjCXNdwTKdV2+wG0Z1U+qFEXbphPKt9Gr5NX+7exwxMhI=
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr104647805e9.34.1796898850615;
        Thu, 10 Dec 2026 02:34:10 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:10 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 12:33:58 +0200
Subject: [PATCH v3 2/2] kho: allow disabling KHO at runtime
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v3-2-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=13286;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=SjNlvV28nksHasIiT/bi9gb/X4WDBPU6+pfwRA9zuCw=;
 b=GiIOjER1MRVguK3oryJvxqATd7GVtd+XkemiNwwdw9c9hSh94uuYBJDaeWeiAB+lVgHuaJ0k+
 bf3c4fKnsjiBdMj5qS5yRn84Xs3rwFdox886xSlD0U/P/Lc2yrZl+XJ
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while switching KHO off to serialize against
kexec_file_load(), which consults kho_is_enabled() when placing segments
and deciding whether to verify checksums. It is dropped before releasing
the bootmem areas, so crash kexec and crash hotplug updates are not
blocked by the scan.

The released pages are subtracted from totalcma_pages. After a KHO boot,
CMA areas managed by mm/cma.c may have been placed inside bootmem; the
MAX_PAGE_ORDER chunks intersecting them are skipped, since free buddies
may span both.

Disabling is serialized with a mutex that is held until the bootmem areas
are released, and reading the attribute takes it as well, so that neither
a concurrent write of 0 nor a read reports KHO disabled before the release
has finished.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. Readers of kho_bootmem_cnt snapshot it with
READ_ONCE(). kho_enable is no longer __ro_after_init and is accessed with
READ_ONCE()/WRITE_ONCE().

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 187 ++++++++++++++++++++++--
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 5 files changed, 198 insertions(+), 12 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..3342b6e2ee126
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,12 @@
+What:		/sys/kernel/kho/enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	linux-mm@kvack.org
+Description:
+		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
+
+		Writing 0 disables KHO and returns its bootmem areas, which
+		are otherwise restricted to movable allocations, to general
+		use. This fails with -EBUSY while a kexec image is loaded or
+		live update is enabled. Once disabled, KHO cannot be enabled
+		again until the next boot; writing 1 then fails with -EINVAL.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a2098fdc83bed..37d7ad3aea773 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3018,10 +3018,12 @@ Kernel parameters
 	kho=		[KEXEC,EARLY]
 			Format: { "0" | "1" | "off" | "on" | "y" | "n" }
 			Enables or disables Kexec HandOver.
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
+			KHO can later be disabled at runtime, releasing its
+			bootmem reservation, via /sys/kernel/kho/enabled.
 
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
 			Defines the size of the KHO boot memory region. The
diff --git a/MAINTAINERS b/MAINTAINERS
index 34e5276802c75..3f82b0fa15734 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14794,10 +14794,11 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
 F:	include/asm-generic/kexec_handover.h
 F:	include/linux/kexec_handover.h
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412d..6845db223391f 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -17,16 +17,20 @@
 #include <linux/count_zeros.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho/radix_tree.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
 #include <linux/utsname.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/kho/abi/kexec_metadata.h>
 #include <linux/libfdt.h>
 #include <linux/list.h>
 #include <linux/memblock.h>
+#include <linux/mutex.h>
 #include <linux/page-isolation.h>
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 
@@ -66,15 +70,15 @@ union kho_page_info {
 	};
 };
 
 static_assert(sizeof(union kho_page_info) == sizeof(((struct page *)0)->private));
 
-static bool kho_enable __ro_after_init = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
+static bool kho_enable __read_mostly = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
 
 bool kho_is_enabled(void)
 {
-	return kho_enable;
+	return READ_ONCE(kho_enable);
 }
 EXPORT_SYMBOL_GPL(kho_is_enabled);
 
 static int __init kho_parse_enable(char *p)
 {
@@ -831,14 +835,14 @@ static void __init bootmem_size_update(void)
 	}
 }
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
+	unsigned int i, cnt = READ_ONCE(kho_bootmem_cnt);
 	phys_addr_t bootmem_start, bootmem_end;
-	unsigned int i;
 
-	for (i = 0; i < kho_bootmem_cnt; i++) {
+	for (i = 0; i < cnt; i++) {
 		bootmem_start = kho_bootmem[i].addr;
 		bootmem_end = kho_bootmem[i].addr + kho_bootmem[i].size;
 
 		if (phys < bootmem_end && (phys + size) > bootmem_start)
 			return true;
@@ -1858,16 +1862,28 @@ static int __init kho_kexec_metadata_init(const void *fdt)
 			err);
 
 	return err;
 }
 
-static int __init kho_cma_area_intersects(struct cma *cma, void *data)
+struct kho_phys_range {
+	phys_addr_t start;
+	phys_addr_t size;
+};
+
+static int kho_cma_area_intersects(struct cma *cma, void *data)
+{
+	struct kho_phys_range *range = data;
+
+	return cma_intersects(cma, range->start,
+			      range->start + range->size - 1);
+}
+
+static bool kho_intersects_cma_area(phys_addr_t start, phys_addr_t size)
 {
-	phys_addr_t start = *(phys_addr_t *)data;
+	struct kho_phys_range range = { .start = start, .size = size };
 
-	return cma_intersects(cma, start,
-			      start + pageblock_nr_pages * PAGE_SIZE - 1);
+	return cma_for_each_area(kho_cma_area_intersects, &range);
 }
 
 static void __init kho_account_incoming_bootmem(void)
 {
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
@@ -1876,19 +1892,19 @@ static void __init kho_account_incoming_bootmem(void)
 		unsigned long pfn;
 
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages) {
 			struct page *page = pfn_to_page(pfn);
-			phys_addr_t start = PFN_PHYS(pfn);
 
 			if (!is_migrate_cma_page(page))
 				continue;
 			/*
 			 * A KHO boot can reserve CMA areas inside bootmem, and
 			 * those are already counted as part of their CMA area.
 			 */
-			if (cma_for_each_area(kho_cma_area_intersects, &start))
+			if (kho_intersects_cma_area(PFN_PHYS(pfn),
+						    pageblock_nr_pages << PAGE_SHIFT))
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
 			totalcma_pages += pageblock_nr_pages;
 		}
@@ -2203,5 +2219,156 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 	else
 		ret = kho_bootmem_walk_bottom_up(kbuf, func);
 
 	return ret == 1 ? 0 : -EADDRNOTAVAIL;
 }
+
+static DEFINE_MUTEX(kho_disable_lock);
+
+/**
+ * kho_disable - Disable KHO at runtime and release the bootmem areas
+ *
+ * The bootmem areas are kept as MIGRATE_CMA so that they can only hold
+ * movable allocations, which leaves less memory for unmovable kernel
+ * allocations. This hurts workloads that mlock() most of memory. Users that
+ * do not need kexec handover can give that memory back to general use here.
+ *
+ * KHO cannot be re-enabled afterwards, since unmovable allocations may land
+ * in the former bootmem areas.
+ *
+ * Return: 0 on success, -EBUSY if a kexec image is loaded or live update is
+ * enabled.
+ */
+static int kho_disable(void)
+{
+	unsigned long released = 0;
+	unsigned int i, cnt;
+	int err = 0;
+
+	/*
+	 * Held across the release of the bootmem areas, so that a concurrent
+	 * disable or a read of the enabled attribute only completes once the
+	 * bootmem areas are fully released.
+	 */
+	guard(mutex)(&kho_disable_lock);
+
+	if (!kho_enable)
+		return 0;
+
+	/*
+	 * Holding the kexec lock serializes against kexec_file_load(), which
+	 * places segments into bootmem and skips checksum verification based
+	 * on kho_is_enabled().
+	 */
+	if (!kexec_trylock())
+		return -EBUSY;
+
+	/*
+	 * A loaded image may have segments in bootmem and no checksums, and
+	 * live update relies on KHO to carry its state over.
+	 */
+	if (kexec_image || liveupdate_enabled()) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(kho_enable, false);
+
+	/*
+	 * Stop treating the former bootmem areas specially: preservations
+	 * there are now allowed and hotplugged memory is not made CMA.
+	 */
+	cnt = kho_bootmem_cnt;
+	WRITE_ONCE(kho_bootmem_cnt, 0);
+
+	/*
+	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
+	 * rather than hold it across memory hotplug locking and the long
+	 * bootmem scan below, where it would make crash kexec and crash
+	 * hotplug updates fail their trylock.
+	 */
+	kexec_unlock();
+
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+		unsigned long pfn, run = start;
+
+		/*
+		 * After a KHO boot, CMA areas managed by mm/cma.c may have
+		 * been placed inside bootmem. Leave alone the MAX_PAGE_ORDER
+		 * chunks they intersect, as free buddies may span both.
+		 */
+		for (pfn = start; pfn < end; pfn += MAX_ORDER_NR_PAGES) {
+			if (!kho_intersects_cma_area(PFN_PHYS(pfn),
+						     PFN_PHYS(MAX_ORDER_NR_PAGES)))
+				continue;
+			released += release_cma_pageblocks(run, pfn);
+			run = pfn + MAX_ORDER_NR_PAGES;
+		}
+		released += release_cma_pageblocks(run, end);
+	}
+	WRITE_ONCE(totalcma_pages, totalcma_pages - released);
+
+	pr_info("disabled, released %lu pages from %u bootmem areas\n",
+		released, cnt);
+	return 0;
+
+out_unlock:
+	kexec_unlock();
+	return err;
+}
+
+static ssize_t enabled_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	/* Do not report KHO as disabled while bootmem is being released. */
+	guard(mutex)(&kho_disable_lock);
+
+	return sysfs_emit(buf, "%d\n", kho_is_enabled());
+}
+
+static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
+			     const char *buf, size_t count)
+{
+	bool enable;
+	int err;
+
+	err = kstrtobool(buf, &enable);
+	if (err)
+		return err;
+
+	if (enable)
+		return kho_is_enabled() ? count : -EINVAL;
+
+	err = kho_disable();
+
+	return err ? err : count;
+}
+
+static struct kobj_attribute kho_enabled_attr = __ATTR_RW_MODE(enabled, 0600);
+
+static struct attribute *kho_attrs[] = {
+	&kho_enabled_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group kho_attr_group = {
+	.attrs = kho_attrs,
+};
+
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kobj;
+	int err;
+
+	kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kobj, &kho_attr_group);
+	if (err)
+		kobject_put(kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
diff --git a/kernel/liveupdate/kho_debugfs.c b/kernel/liveupdate/kho_debugfs.c
index 7bc5ccf325da8..08234ca0042ed 100644
--- a/kernel/liveupdate/kho_debugfs.c
+++ b/kernel/liveupdate/kho_debugfs.c
@@ -81,20 +81,24 @@ void kho_debugfs_blob_remove(struct kho_debugfs *dbg, void *blob)
 	}
 }
 
 static int bootmem_phys_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].addr);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_phys);
 
 static int bootmem_len_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].size);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_len);

-- 
2.56.1

