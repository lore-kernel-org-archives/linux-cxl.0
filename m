Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690387;
	b=sVIMC+uB1LPCjxbKTWMrjp3TH3ArA/6Znwo1K0EaUORU6CcEMlDP9o5sDniELBkerbmE
	 zsHQJdj56J1hScr7sQ+Gu9Es7jEEPNwazVvVslUEIq98NCP7bxI8ASzegA5dv48iAsW5t
	 Lvpf/gBIOCJShoQFfB1WgIuSCieuXDkcAoi+Mr0Wn3mBdFu9phiTBn1sYmXEs9Tg83StW
	 /2AaiqjZeDZzLSZ1BIHevBtFPtWhItklm+qqrHorTjhdzFENSzKtWU5q9420sxMd6puyB
	 Fd1WXtoJ37HdKp092DBvMPcwCrahx0hpUp6XMCX8zAaFh2zhEdzNYoG1aPgYZkhdP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690387;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vb7xdp7gwY9Zx7qdBxQFOD5AyeM89d5ChHoyI3hHcug=;
	b=TB9PnymFd0DlRceQAWcbVbvowoW6RbNIMjqdxBTfSSTepjkCObBMFYxs14G7TnYFJ6Qh
	 6Z5dz2eKnNhqRvPNe/Fs8h3LnLYMecM/24CbJ758yMJbqgmHsMth88FXQRkEUz+deiEr1
	 nzIxOHT4p/daF+cqA8jdqr+LG2rII26y2H8cZCZsdP3L+YwLK9egMlyizennr1UoEPmvB
	 6GNzEc3uj0IcfFM7WcAF9zD77cLXcbIUnyyrTuckhxFx5MAQtzcRNtRi3GfROj79jx2kZ
	 s1GiYhessDlvtthGAETEUA+kyiurQalbhg6oKR3q96I4cJWjYs+WRMB2KpCCNr2guMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPmt0nE;
	arc=none smtp.remote-ip=95.215.58.177
Received: from mta1.migadu.com (out-177.mta1.migadu.com [95.215.58.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87899606A32F
	for <linux-cxl@vger.kernel.org>; Sat, 19 Dec 2026 14:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87899606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPmt0nE
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vb7xdp7gwY9Zx7qdBxQFOD5AyeM89d5ChHoyI3hHcug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797690384; v=1; x=1798295184;
 b=YGPmt0nElQexdQaw91tMRbi+QKCbumQPItPtFTceapfBBPzwrv8xqJa0bmvzrd/HutmzOlTf
 ru79MfvI0VQuvPXferJ6mNAsD48xACyqH6YvZEEM9GmCnx9JfbDEpj+tYMc6t7YEo/jydV7iQ9M
 z8aIoMbsSnhDuM5hHr7iuqO4=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f207ec7ecb364f19;
	Sat, 19 Dec 2026 14:26:24 +0000
X-Mizu-Trace-ID: f207ec7ecb364f19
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
	mason@kernel.org
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
Date: Sat, 19 Dec 2026 22:26:17 +0800
Message-ID: <20261219142618.46426-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:06PM +0100, David Hildenbrand (Arm) wrote:
>From: Chris Mason <mason@kernel.org>
>
>The page allocator clears the page flags when freeing a page.
>For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
>lowest flag bits when a driver reuses a page.
>
>Consequently, some flags can survive. Even though ZONE_DEVICE folios
>don't participate in LRU, we can still inherit some flags, for example,
>during migration.
>
>For example, migration only ever sets PG_swapbacked on the destination
>folio. So if a device folio that was previously an ordinary anonymous folio
>(PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
>swapbacked when migrating it back, and reclaim swaps it out instead
>of dropping it.
>
>While setting some of these flags on ZONE_DEVICE folios is nonsensical
>and should be cleaned up, let's fix it by just clearing the same flags as
>the page allocator when reusing a page. Note that we have to keep
>PG_reserved set.
>
>Reproduced with test_hmm by migrating an anonymous page to device
>memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
>device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
>page is swapbacked afterwards.
>
>This has low urgency, as it only affects device memory. No need to CC
>stable.
>
>Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
>Signed-off-by: Chris Mason <mason@kernel.org>
>[ david: simplify description ]
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>
