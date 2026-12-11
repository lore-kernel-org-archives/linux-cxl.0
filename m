Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010939;
	b=LdVeVqa0KUwDRFAtdFDfEAs2VLVII365apt9tJLf82C+0VLnxhk80Do9Pq6CGihj/uwk
	 F3nV+upb1K7UL7hbx7JNrBH+cqXc38D9EC+trj4wJCptTlgrcxM61BuZ0UsE5854Pzbwt
	 rsgO2IrEBrhi9jV4B4dpq+Hnf/7wJfxeCyggElu+54PI2u5Rt2VHyowZVZ42vJVx5X8gO
	 nJehRYFbDdxVYI4Y9Z+n4I38rgv17t28nwM8HVsTsT1MPdGnVmywnlte6UnTJcxMxOmDu
	 ioaaSxpJFTwtLHUoShv+i++8RuJT1oTwaI32jcOK1+UVk/hLpfulGHJ33q4YxzYJTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010939;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=LTih1C6Wv7YxoYQa2LvhC4pI2nGZLREK9fXoxpWTcSQ=;
	b=YhtI1si8buxEjkZkixAFQ05qApN1kQCVeEUjfSWMK/sS8NtC8GzEZBu76oRA6UwpTEHb
	 X9lB5RqmjvzYqFAe7wkuMBXq3hIHsfDO74Qi3m8d+mMOLa+Z0nTJhZsitOZNgjquWw2BH
	 hMKq6wdQ5Oiu384r/nVSBMLFs8kwMtsT+DQBeWdPKqAQ1622hcnkbyRp47sdY+arX54HC
	 WTBz9DvHlIEWFfVspRWNWznl+uOqTFUSFRMvB97hB1cewyaLjjXIGGlaQl4OqycryXl+H
	 NTOIzAFghX7nWJyUhpeZNwSmppo5/fauki9U2BY365BA3JAJPLsM+ozCA2kDXOs9J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh93cUa4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A60606A31A;
	Fri, 11 Dec 2026 17:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh93cUa4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11791F01565;
	Fri, 11 Dec 2026 17:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010938;
	bh=LTih1C6Wv7YxoYQa2LvhC4pI2nGZLREK9fXoxpWTcSQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Nh93cUa4rSklqGAsLi3cAjhQ8yvoDfSPJooWG7Eg4P2wSyp9+NOkxw7XnM0yqGhkc
	 xisI64w4pkJL+2tXNyre/oMeRqZEUyI6igUIgypI35gAiNPx2IFMqvXXoOi9HivYWn
	 cYAhDYAuj5+f4CBKADkUW+DHVpMFcsj2FWfOUIB28TQd6kv47704352cRO/Z/4IwJ/
	 wUXru8VVcdDshg3kTuzYrMKThkXZ9koaZkyM8knpWMbpHYoRNNiG9cFqUSrR+i4KGa
	 D8x6VmIW6X96LWtLTB6mCnIpSp2gafjg8qROmSrnM6T+trcpxFXli06bxIyhhzYN3a
	 wQL/wb1Fg8zSQ==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Fri, 11 Dec 2026 18:42:03 +0100
Subject: [PATCH 2/2] mm/page_alloc: handle zone pageset allocation failure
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
Message-Id: <20261211-pgalloc-ai-hotfixes-pt2-v1-2-37c5a6be380c@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, Harry Yoo <harry@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Wu Fengguang <fengguang.wu@intel.com>, 
 Haicheng Li <haicheng.li@linux.intel.com>, 
 Andi Kleen <andi.kleen@intel.com>, 
 Christoph Lameter <cl@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Chris Mason <mason@kernel.org>

Onlining the first memory of a zone can dereference a NULL percpu
pointer if the onlining task gets a fatal signal.

setup_zone_pageset() stores the results of its two alloc_percpu() calls
in the zone and initializes both for each possible CPU without checking
either. They can be NULL: pcpu_alloc_noprof() gives up when a fatal
signal interrupts its wait for pcpu_alloc_mutex. And
setup_zone_pageset() returns void, so online_pages() has no way to fail
the online.

The fix used here is to fail the online if either allocation fails. The
zone stays on the boot pagesets, so a later online tries again. At boot
the failure is a panic.

Auto-onlining ignores the error, so the block stays offline.

Fixes: 1f522509c77a ("mem-hotplug: avoid multiple zones sharing same boot strapping boot_pageset")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/internal.h       |  2 +-
 mm/memory_hotplug.c | 20 +++++++++++---------
 mm/page_alloc.c     | 32 +++++++++++++++++++++++++-------
 3 files changed, 37 insertions(+), 17 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 85cf7becf858..a99a26cf0f69 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1262,7 +1262,7 @@ extern const struct trace_print_flags pageflag_names[];
 extern const struct trace_print_flags vmaflag_names[];
 extern const struct trace_print_flags gfpflag_names[];
 
-void setup_zone_pageset(struct zone *zone);
+int setup_zone_pageset(struct zone *zone);
 
 struct migration_target_control {
 	int nid;		/* preferred node id */
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..53cc88ee9159 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1176,14 +1176,6 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	if (ret)
 		goto failed_addition;
 
-	/*
-	 * Fixup the number of isolated pageblocks before marking the sections
-	 * onlining, such that undo_isolate_page_range() works correctly.
-	 */
-	spin_lock_irqsave(&zone->lock, flags);
-	zone->nr_isolate_pageblock += nr_pages / pageblock_nr_pages;
-	spin_unlock_irqrestore(&zone->lock, flags);
-
 	/*
 	 * If this zone is not populated, then it is not in zonelist.
 	 * This means the page allocator ignores this zone.
@@ -1191,9 +1183,19 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	 */
 	if (!populated_zone(zone)) {
 		need_zonelists_rebuild = 1;
-		setup_zone_pageset(zone);
+		ret = setup_zone_pageset(zone);
+		if (ret)
+			goto failed_addition;
 	}
 
+	/*
+	 * Fixup the number of isolated pageblocks before marking the sections
+	 * onlining, such that undo_isolate_page_range() works correctly.
+	 */
+	spin_lock_irqsave(&zone->lock, flags);
+	zone->nr_isolate_pageblock += nr_pages / pageblock_nr_pages;
+	spin_unlock_irqrestore(&zone->lock, flags);
+
 	online_pages_range(pfn, nr_pages);
 	adjust_present_page_count(pfn_to_page(pfn), group, nr_pages);
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 01d3b0eb76b9..942362930f11 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6373,19 +6373,33 @@ static void zone_set_pageset_high_and_batch(struct zone *zone, int cpu_online)
 					  new_batch);
 }
 
-void __meminit setup_zone_pageset(struct zone *zone)
+int __meminit setup_zone_pageset(struct zone *zone)
 {
+	struct per_cpu_zonestat __percpu *zonestats = NULL;
+	struct per_cpu_pages __percpu *pageset;
 	int cpu;
 
 	/* The zone has been populated before, see zone_pcp_reset(). */
 	if (zone->per_cpu_pageset != &boot_pageset)
-		return;
+		return 0;
 
 	/* Size may be 0 on !SMP && !NUMA */
-	if (sizeof(struct per_cpu_zonestat) > 0)
-		zone->per_cpu_zonestats = alloc_percpu(struct per_cpu_zonestat);
+	if (sizeof(struct per_cpu_zonestat) > 0) {
+		zonestats = alloc_percpu(struct per_cpu_zonestat);
+		if (!zonestats)
+			return -ENOMEM;
+	}
+
+	pageset = alloc_percpu(struct per_cpu_pages);
+	if (!pageset) {
+		free_percpu(zonestats);
+		return -ENOMEM;
+	}
+
+	if (zonestats)
+		zone->per_cpu_zonestats = zonestats;
+	zone->per_cpu_pageset = pageset;
 
-	zone->per_cpu_pageset = alloc_percpu(struct per_cpu_pages);
 	for_each_possible_cpu(cpu) {
 		struct per_cpu_pages *pcp;
 		struct per_cpu_zonestat *pzstats;
@@ -6396,6 +6410,7 @@ void __meminit setup_zone_pageset(struct zone *zone)
 	}
 
 	zone_set_pageset_high_and_batch(zone, 0);
+	return 0;
 }
 
 /*
@@ -6449,8 +6464,11 @@ void __init setup_per_cpu_pageset(void)
 	struct zone *zone;
 	int __maybe_unused cpu;
 
-	for_each_populated_zone(zone)
-		setup_zone_pageset(zone);
+	for_each_populated_zone(zone) {
+		if (setup_zone_pageset(zone))
+			panic("Failed to allocate pagesets for zone %s on node %d\n",
+			      zone->name, zone_to_nid(zone));
+	}
 
 #ifdef CONFIG_NUMA
 	/*

-- 
2.56.1

