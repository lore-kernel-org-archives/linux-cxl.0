Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688282;
	b=qiwOmxnfuv2at9GY6lYBALXFcj78VqtLj9PplDWgvePhJhbBjwDk10dOmcugey5Is7Jl
	 Xfw48N4jpB/akiHvMfUgllf8I0psVVqErIxHQpZ3wW8vj11gX14B59hkco3tiokK+ZKw7
	 RHRqVmCmTRFuOb76Y9JGZZRYQE0mkqnKmZT4Z043lFombl1PsykTVm3q2A7hWwSY2bC5W
	 3OKMl6SGHi6mnlaOAIQCl9zl5fUaBy4xFdyrPtz0wRA0tXmWD9qSti+2uSpzD8/cGq3eA
	 XxJmhIsZhYZv9lcPtPcGZbX2XlHK7PDiAdQN/jfJWVmYgvRB46p1hDtIMaCpzP1032w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Iop2Vzp1s4YWDXxF7+kzSwNxpBnItjS+MvQ59tGMm5I=;
	b=Hyx+/sY3rAPoVA0FB5Ig+zr3JNydN4e+7r1Z+ZZhXrVc7OswM5oDu3Fr3Z3CASRFkq+6
	 MqYRyh6bCm08LT9RkRXHAW2youYFodCXMgVzIrpaptAXHJv/D7QAHOLKoT+fZhtnLbm3T
	 ygRW/k4fyBBmB4+kZlYa+T/5iF6y5hu58v+CLQdoozwBjfagolmgYbeigQmnbzW7LcNmF
	 dDwx+4WbYWzR0GNH80P5gDKLoiIGtTdrlKLCKbkkhTcq0GjGIGrIFPMxbgSUA/dCh8mMF
	 hmzxyBBSFnrMIc2eUHlQU1sHX5YDL035dwx4DIM+xiX/wjed5Ukvlwn2HYTMU5uJ4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D8MavqD8;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC80F606A332
	for <linux-cxl@vger.kernel.org>; Sat, 19 Dec 2026 13:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC80F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D8MavqD8
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=W56Csj8xLG5X32CCpba5O/5cDk4uDOm93dC6CtBVqmo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797688280; v=1; x=1798293080;
 b=D8MavqD89bUioVGGgZwz/SdGhnttyI7z4MHMAq7f1z/qWIX7QDpGmbIocXCMK3OATlkNPZPf
 Afn7bVrdXVtdRwtalGnqhpXia2CpZbr/5kk411Ky9bq59A7+xjc2SHts/tV7P6eQ22crJhOVzba
 YE804trxkqLMY1n2RkiEF3jA=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 358cd04b818577d7;
	Sat, 19 Dec 2026 13:51:18 +0000
X-Mizu-Trace-ID: 358cd04b818577d7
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
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in migrate_vma_setup()
Date: Sat, 19 Dec 2026 21:51:07 +0800
Message-ID: <20261219135107.41868-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:04PM +0100, David Hildenbrand (Arm) wrote:
>migrate_vma_setup() computes nr_pages from the unaligned start and end,
>but then rounds both down to page boundaries.
>
>If "start" is not page aligned, the rounded range can cover one page more
>than "nr_pages", and things will start to go south when filling in the
>array, as we would write past the end of the caller's src and dst arrays.
>
>All in-tree callers pass page-aligned ranges. Let's make sure nobody in
>the future stumbles into that by just rejecting unaligned ranges.
>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---
> mm/migrate_device.c | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>index 4f2f9f5576005..07bf84f6a8f38 100644
>--- a/mm/migrate_device.c
>+++ b/mm/migrate_device.c
>@@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
>  * Returns: negative errno on failures, 0 when 0 or more pages were migrated
>  * without an error.
>  *
>+ * The start and end of the range in @args must be page aligned.
>+ *
>  * Prepare to migrate a range of memory virtual address range by collecting all
>  * the pages backing each virtual address in the range, saving them inside the
>  * src array.  Then lock those pages and unmap them. Once the pages are locked
>@@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
> 	const struct vm_area_struct *vma = args->vma;
> 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
> 
>-	args->start &= PAGE_MASK;
>-	args->end &= PAGE_MASK;
>+	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
>+			 !PAGE_ALIGNED(args->end)))
>+		return -EINVAL;

Makes sense to enforce page alignment :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>
