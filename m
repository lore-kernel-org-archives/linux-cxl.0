Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490072;
	b=HUT1PIc9n5PaQsra5nIOlTever1oh62eNvuyxpz5eDur9nU5d8plgJUUcWj3LC3X0q3J
	 uM9TZ8yVQv9cwzwnJDUZOIZsMcLNdxsi/CCJmubZ8lltdPAmuDyjwo2dMnn9J2AIelOFj
	 EIgP24VCqpHkO+DhX5/e4scANcYMYqsb4wifkI1Cj9u3B44enQUuRs487jsC7wR7V5lGo
	 E3yZXIg1qduBhkaJxjt+b3tAoAiEcREV8UVd7BUj7m/UFihQNFc8vVAO8eIo4QYHTtBGB
	 cDP09ciE2Rep/Hp96ncg8g8B/wLZOTAmX0CGrUVhlT+6wxleb/yFWHSIzesqzBLBZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490072;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xHY0y9t9Xl4G3lo2HRdNY9Xfs22WaVamJO7kwu6uwFY=;
	b=C4x0Phdl3HNsegqe1m3F27GvaQcrQaKfBvaiVIGghE3mJ/iQks0W/W1MowzdwGN4+i/M
	 7OkZ2P1AWO9/IhjQqmg/aeUvqSCUwOs9we858kS2Tz4GqXFeuwH1b5NDVixyiWrBiQpSF
	 dx6Ft+WL19c8HOggFKsp0MpAkMEaQJG59faQf1Ro7RULFxx1/eKq3lVk+l53z95hE/Qto
	 g01gimdTOzzLGFo2OdBqbElhg7NRd3VoPcPBiU5x+GVBmJ4BGRwN7WLJ3cS4TvsdptQ3l
	 oZUadX5v+eJaT/+KH1HmbFWj06mOR6geRGTrE5kAr15mBm5WHnZu/jRnMNUifvS+dJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="j7/+Bf5b";
	arc=none smtp.remote-ip=95.215.58.13
Received: from mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEC7606A321
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEC7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j7/+Bf5b
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dZAPdSkYzE5Q2r86+jCkoOmGk8QkUHz9u+7UpaFNsP0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797490068; v=1; x=1798094868;
 b=j7/+Bf5b3y5VeNcxC0EVLfGiLlVN6w/okMFVE/zCvOzem8dPZZ+zQky6HhZYhf5f8TyqdsDL
 IpCWWtMRb+DtQ8mmvHH59sYytsIaco+rywenbIBScgojFY/twW3QIDkBIZVGKyy4MUNlJOXuOyb
 Hjl+QRbp8ivn3J4olWXCIplI=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0847f31dc5d44c19;
	Thu, 17 Dec 2026 06:47:48 +0000
X-Mizu-Trace-ID: 0847f31dc5d44c19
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
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when splitting
Date: Thu, 17 Dec 2026 14:47:39 +0800
Message-ID: <20261217064739.65363-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:01PM +0100, David Hildenbrand (Arm) wrote:
>In migrate_vma_collect_pmd(), the fault handler still has the fault folio
>locked, while the function collects and locks more folios.
>
>To avoid deadlocks, it only trylocks folios it collects, similar to
>other migration code that works in batches.
>
>However, migrate_vma_split_folio() uses folio_lock() on any large
>folio other than the fault folio. Therefore, a device-private page-fault
>can deadlock with a migration that already collected a THP as a whole and
>now wants to split the fault folio:
>
>  CPU0                              CPU1
>  do_swap_page()
>    folio_trylock(folio_B)
>                                    migrate_vma_collect_huge_pmd()
>                                      folio_trylock(folio_A)
>                                    migrate_vma_split_folio()
>                                      folio_lock(folio_B)
>    migrate_vma_split_folio()
>      folio_lock(folio_A)
>
>No in-tree driver can trigger this as is. But two page faults can deadlock
>the same way if a third thread zaps folio_A using MADV_DONTNEED at the
>right time.
>
>Consequently, both tasks hang while holding the mmap lock in read mode.
>
>Reproduced with a modified test_hmm that migrates larger ranges at once
>and sleeps in the fault handler: after fork(), the child faults on a THP
>while the parent migrates that THP and the one before it back to system
>memory.
>
>Let's fix it by only trylocking the folio, and failing the split if
>trylocking fails. The callers then skip the remaining range, which is
>fine as migration is only best effort.
>
>This has low-medium urgency as we can trigger a deadlock, but the race is
>hard to trigger.
>
>Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Cc: stable@vger.kernel.org
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>
