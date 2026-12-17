Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493148;
	b=ULnBwUj3y+M2frHhoEDfK4Dvk4BVi0vzw6DrVPh6HzWecdYelYYHZDOEoSZJSCQh0Puy
	 fP2poQmQK9aTqIie4BHlb5u6NnkKhnAPlz9v0X+/WHNyUh9Hizi3ULKbHYUPRuAMTXui8
	 qijvmofAVMj67pxgUy5nko1jdVihjl6MCNyGIrcrEBf8HtgBI1yM7WevJGG+xQmYjCZuy
	 PltEsq6dFfAFWQa6dTuWiFvYI+xOtPob9r9XpEJFsnZNlriKm0M9AjehrLX5T7yW9H/Um
	 0tvFmebK0mqyyeHCQV3kYe6dzhAkZvoXDAMoDaS9dD0fGDGfdBdUEynwBlROh0XeLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sEqXuAnhdRyYeI+DxXRXP9De1mLJgufXXGNcJsI0UDc=;
	b=vdsFeCtRo2ONLNepsrkFeg7dLQDI5nkFySSfeC1GYSIG2101jVfPGFHpCQBTzY20OgAV
	 FnzNXz3eVAcz1rUCRdAELYrJftRO0hqsXZpveIHTQCYhD/IbjELk2vSIm18oES2Tbnl1E
	 WeraXLRZ9Ga2/8A5bwSH7hZtw5rRT8Pe6S/iDw9MUDZHYuFPrdKx8Dmvk+syi2EG2iXw9
	 FSmL12Bj2wNsDGTRU4S+teD0LIq2DL5lg2If+ti4nFvTgL4JAqbmFAm5Na9Jas5WHcVp+
	 YNR5rDDySlYza7c35ahkDRkXhhfRhVziPThDf4/7pwUvfg2Lq++L8KK3cNJGo/NZTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVFCl0gy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EE3606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVFCl0gy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E001F0156E;
	Thu, 17 Dec 2026 07:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493147;
	bh=sEqXuAnhdRyYeI+DxXRXP9De1mLJgufXXGNcJsI0UDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cVFCl0gywk9SOuvgCD5g9JPWg+60lwHaYLXjG3O7uUH7T/Bz3uPwAKzJFhf9R5cNd
	 ScSqyCgmmEG0YpQwu6dYQpngiCcP/MkTLdGx0KDSu6rf///H1mOL3IeuTkD9nTriOM
	 BRgx/8NywQUUc5t4u+1zdnj+Z0hiKnef+yuhXaZPF7ZW1AmZqenQH5zSYZNMpjoL7a
	 4Lozg1Zt5eUqUdNzMJM5LpzxsHnXJkHBTJtGOCdjdbtJBqPc5GKDVjm8mb63meruwC
	 8TCQ7I3IyrY6iaqDqEojX3vEzk7mTWFvLFtcFk3QyfUBnc90MgdoTwDgrbjKGMxpbM
	 AVJsJo1HKrc+g==
Message-ID: <sashiko-outbox-274708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: __folio_freeze_split_file() freezes folio before
  acquiring xa_lock
--

commit 87742be97cdec0982a7a293620d842cb7d93906f
Author: Chris Mason <mason@kernel.org>

mm/huge_memory: read i_size after unmap in file splits

This commit moves i_size_read() after unmap_folio() and folio_ref_freeze()
in __folio_freeze_split_file() so that EOF trimming cannot drop pages
written after an ftruncate() growth.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 49660d86b7df2..cd79003e8e7b8 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio=
 *folio,
>  	/* Currently device private folios can only back anonymous memory. */
>  	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
> =20
> +	ret =3D unmap_folio(folio);
> +	if (ret)
> +		goto fail_mmap_unlock;
> +
> +	/*
> +	 * Page cache lookups spin on a frozen folio, so we must not get
> +	 * preempted while the folio is frozen. Disable IRQs, which the
> +	 * i_pages lock below keeps disabled until we unfreeze the folio.
> +	 */
> +	local_irq_disable();
> +
> +	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
> +		local_irq_enable();
> +		ret =3D -EAGAIN;
> +		goto fail_mmap_unlock;
> +	}
> +
>  	/*
> -	 * The loop below may need to trim off pages beyond
> -	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
> -	 * seqlock, which cannot be nested inside the page tree lock.
> -	 * So note end now: i_size itself may be changed at any moment,
> -	 * but folio lock is good enough to serialize the trimming.
> +	 * Read i_size only once nobody can write to the folio anymore, as
> +	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
> +	 * i_size_read() cannot nest inside the i_pages lock, so read it
> +	 * before taking the i_pages lock.
>  	 */
>  	end =3D DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
>  	if (shmem_mapping(mapping))
>  		end =3D shmem_fallocend(mapping->host, end);
> =20
> -	ret =3D unmap_folio(folio);
> -	if (ret)
> -		goto fail_mmap_unlock;
> -
> -	xas_lock_irq(&xas);
> +	xas_lock(&xas);

[Severity: Medium]
Can freezing the folio before taking xas_lock(&xas) cause lockless
page-cache lookups to spin while splitters queue on
mapping->i_pages.xa_lock?

While a folio is frozen in mapping->i_pages, lockless RCU readers such as
filemap_get_entry() busy-spin on folio_try_get() inside rcu_read_lock().
When multiple CPUs concurrently split large folios in the same file or
shmem inode, each freezes its folio before queueing on xa_lock.

Because the lock holder takes folio_lruvec_lock() and loops over up to 511
split sub-folios in __folio_freeze_split_file(), the frozen window for
queued splitters scales linearly with contention instead of staying bounded
to a single split.

On 32-bit SMP, i_size_read() also spins on i_size_seqcount with IRQs
disabled and the folio frozen while a concurrent i_size_write() can be
interrupted.  On 64-bit, i_size_read() is a lockless smp_load_acquire()
that could run inside xas_lock_irq(&xas) after folio_ref_freeze().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D16
