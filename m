Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654971;
	b=XZ/2wqbuFzNNgt/kkeGvcr19ZtSe+4isnE5VjKRkxGWalvaBeYJJa74Dl69ZAjmzYoMO
	 b3FX9L2sLxAUr4ZkjrAOd1tlLSi9ZYFn78UCMU2qak+iB63CVzJbN1//a7VIeIKWjqGKd
	 L3JRdTEP2rRTT12beEtlPSZ8qN+VcmK8/L2ursHq306Hl5kovFmycbDEGUT5uGNixKxWP
	 u+V3RUo45TNpgBlWOUYTw+GIXuGd3Y/vgrCqDn5wtUX58DB5seEKElHfB7H5I0BouDfrH
	 ydZRX6NJuVbpSQ42sNGpZgUD3Fq9VjdE/Du+5S81ItyGNkD+P8h4oBqVQLTlYT1MhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654971;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YauMlUTfbQIJJEP5ADCjpYMuf70AAogtatsa+VBo56g=;
	b=gzd/asYjBluVfyV32DLQglGzJql2ssueVMvNga09yYezOa0oAFyQvFpLmPp9/UscJNAv
	 iTfaQ/K4i+yrOwriNS8GAxWpZTJV68RD64uVCFoGsv76FFNsn49eoM9P0gKzZV5lQJCUz
	 QNZyLn+L4PoYA4iwpYbw64Mo80MxiVf0O/fz9zMn8kOVOnGf0y2tQ+RIjwP+B/pRB9z0f
	 rEPc93mUv51yHPusjY2Wa5GJRqI/dBjEUz0/wj+VVLayR9uInucqs/CfHzcE92jwc1Nej
	 k5Ll4GKo8MhqO7gNP6DrXKtun5S4cE9hXJLBaGrivmsjwkCOecFPo6wOLcd1BVdD5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rEf3RSlA;
	arc=none smtp.remote-ip=95.215.58.70
Received: from mta1.migadu.com (out-70.mta1.migadu.com [95.215.58.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B245606A32D
	for <linux-cxl@vger.kernel.org>; Sat, 19 Dec 2026 04:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B245606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rEf3RSlA
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8hWznOgI86bun+2l8heSiplnhw2/5eZmgm5p8IJttME=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797654965; v=1; x=1798259765;
 b=rEf3RSlAQXg1C+E0XUjKXqYiGpwS61ntNvfrhS1/x3jOp1yfx79qA6+L3f7h+ucN0A2LCh0p
 bKIyOX+2ADvZ85g9No88ULLHU8bxg3o8esVvFR7sHXOahvP3LpHTxdZxsrdyBAWPnP+Bb/9u3hn
 H1yWn3o/GCEJ5NnOn4Dun3DI=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1de1ef9ee30833b;
	Sat, 19 Dec 2026 04:36:04 +0000
X-Mizu-Trace-ID: e1de1ef9ee30833b
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries of all processes
Date: Sat, 19 Dec 2026 12:35:58 +0800
Message-ID: <20261219043558.18010-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, Dec 16, 2026 at 09:03:02PM +0100, David Hildenbrand (Arm) wrote:
[...]
>+static bool migrate_vma_split_pmd_one(struct folio *folio,
>+		struct vm_area_struct *vma, unsigned long addr, void *arg)
>+{
>+	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
>+			      PVMW_SYNC | PVMW_MIGRATION);
>+
>+	if (page_vma_mapped_walk(&pvmw)) {
>+		if (!pvmw.pte)
>+			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);

Hmm ... I was wondering whether we'd need freeze=true :)

But no, we're already dealing with a PMD migration entry, so we'll get PTE
migration entries regardless (and we'd end up with an extra put_page()
otherwise).

Also, aren't we missing MMU notifier invalidations now that we bypass
__split_huge_pmd()? But I guess we already took care of that when unmapping
the folio.

Same for TLB flushes. For present PMDs we already flush via
pmdp_invalidate().

>+		page_vma_mapped_walk_done(&pvmw);
>+	}
>+	return true;
>+}
>+
> static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>-					    unsigned long idx, unsigned long addr,
>-					    struct folio *folio)
>+		unsigned long idx, struct folio *folio)
> {
>+	struct rmap_walk_control rwc = {
>+		.rmap_one = migrate_vma_split_pmd_one,
>+	};
> 	unsigned long i;
> 	unsigned long pfn;
> 	unsigned long flags;
> 	int ret = 0;
> 
>-	split_huge_pmd_address(migrate->vma, addr, false);
>+	/* Process all PMD migration entries installed by try_to_migrate(). */
>+	rmap_walk(folio, &rwc);

For a moment I thought we'd have to undo the PMD splits on failure. But
then, remove_migration_ptes() will simply remap the THP using PTEs (which
is perfectly fine).

Nothing else jumped out at me,

Reviewed-by: Lance Yang <lance.yang@linux.dev>

Cheers, Lance
