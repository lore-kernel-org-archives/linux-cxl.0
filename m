Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985856;
	b=0UpPrzfWaQUzmhDooqdJXvNNuUGvEGKTnYGxcudcYSVKqTUiHcjQY46qKOLWrEMMqZw5
	 a/kZ1UXp9BVcPnZQOTlhjROOciZdNPmZnWTgRW0CRfbJc5YF0lkJ4HTzyfO6ohSl8YLn4
	 T5VTVexkcBFN9z2GEqrywrD+9zI/UgkrT2HW4zq3f+xseONFPVN4IkyX6do1froWfXt2J
	 vq4ekYV6e3XWFMrIiLrakEW0CzZgmGis3oCBQ/rex496d6UEqXqRC+sOQk1UpBsU7i3Os
	 sQUN45T+wf+yPGwXn7nw6xMdPcMFiBuG4hm/1K6IotU/1jUIK43edW+3g8m7T1lL+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ffm3L+Le0XM+cKzi2coK5mv12CQq2PWgUePD9S5s3M=;
	b=UMzZZxSJWekCoTJsmJ3xWISKQwZWHhafwxDit3sQMqtIoUaq5nWO0M+lNK4QG2xAk9Fx
	 fkgY6xc2FJkphD87KZwTQepaagIkyfQzPuKNQKbc56VDDwtLmx3D+ZV7jzx3L/PrL9nTa
	 v2hzGUpkSz9ACcMhJlDg/4bMhE4i1TIrQtopiJAB5/l5FlSwcrw7k09oyYLPJyGZPUC7t
	 eKfWbkqkQDO2qXKvj/nKspp7ff8GnkCMx7L4CnhZ6fDLeaQfrVwJaG7LoSwoj82p4OWJD
	 xraxsgVvuqmIJRhRW7cFrQrTaP6yGR1LHBJb9XcJfleX0fHba8CD0asbeik/A7vMm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbzTb1t2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC086606A31D
	for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 10:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbzTb1t2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881771F0092B;
	Fri, 11 Dec 2026 10:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985856;
	bh=3ffm3L+Le0XM+cKzi2coK5mv12CQq2PWgUePD9S5s3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hbzTb1t2Jgc8YYUAmKrxK0i5sdur24njIvu8+yBe/mgFFhsQ4reh8Ey16wfcHRA/e
	 +ZGeSPFr2nY/6ezqYP/d91d9KwTGGjxzSlTi+pXNlr6bVYO/C16fG/IXExeK+y3+6l
	 yhdo8ovwlGI/rZ6iGi36KyPaZ0j8zItbNBRTI+usfd/p4CaCjBuJargR+mnnPkEC14
	 hsOFZF6COu1W3tK0m4iMWYwCJ/CCfPpCMHdweSwZWEETOwUhfsBsvy55iMYXYdvwE6
	 UWFWqhEnbY5GquuVjIo8Jzy4p8Qn0x2fQM3/82bUMNrwUqYNgvYXU0jUUkCHbHxrD5
	 AXvrc3WCQ31Rg==
Message-ID: <sashiko-outbox-263135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] kho: allow disabling KHO at runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-2-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <20261210-kho-runtime-disable-v3-2-8ea70b1b94a6@scylladb.com>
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
Date: Fri, 11 Dec 2026 10:44:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kho: kho_disable() leaves incoming KHO bootmem trapped as CMA
  when kho=3Doff
- [Low] kho: unmarked totalcma_pages and zone->cma_pages reads race with
  kho_disable()
- [Low] kho: kho_disable() mixes guard(mutex) cleanup with goto
  out_unlock unwinding
--

commit d211e64c91efec907da03a3f3ce89c9dcb122247
Author: Avi Kivity <avi@scylladb.com>

kho: allow disabling KHO at runtime

This commit adds /sys/kernel/kho/enabled so KHO can be disabled at runtime,
converting its MIGRATE_CMA bootmem areas back to MIGRATE_MOVABLE via
release_cma_pageblocks() and updating totalcma_pages and kho_bootmem_cnt.

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 15fb892a4412d..6845db223391f 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c

[ ... ]

> @@ -2205,3 +2221,154 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned long released =3D 0;
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Held across the release of the bootmem areas, so that a concurrent
> +	 * disable or a read of the enabled attribute only completes once the
> +	 * bootmem areas are fully released.
> +	 */
> +	guard(mutex)(&kho_disable_lock);
> +
> +	if (!kho_enable)
> +		return 0;

[Severity: Medium]
Can this early return leave incoming KHO bootmem trapped as MIGRATE_CMA when
booting a KHO target kernel with kho=3Doff?

On a KHO boot, kho_populate() sets kho_bootmem_cnt and free_area_init()
marks incoming bootmem pageblocks as MIGRATE_CMA regardless of kho_enable.
kho_init() then accounts them in kho_account_incoming_bootmem() before
returning early on !kho_enable (and similarly skips releasing incoming
bootmem on its error path).

Because kho_disable() returns immediately when !kho_enable, writing 0 to
/sys/kernel/kho/enabled succeeds without releasing those pageblocks or
clearing kho_bootmem_cnt, leaving incoming bootmem unusable for unmovable
allocations.

[ ... ]

> +		for (pfn =3D start; pfn < end; pfn +=3D MAX_ORDER_NR_PAGES) {
> +			if (!kho_intersects_cma_area(PFN_PHYS(pfn),
> +						     PFN_PHYS(MAX_ORDER_NR_PAGES)))
> +				continue;
> +			released +=3D release_cma_pageblocks(run, pfn);
> +			run =3D pfn + MAX_ORDER_NR_PAGES;
> +		}
> +		released +=3D release_cma_pageblocks(run, end);
> +	}
> +	WRITE_ONCE(totalcma_pages, totalcma_pages - released);

[Severity: Low]
Can these runtime updates to totalcma_pages and zone->cma_pages trigger
KCSAN data-race warnings against lockless readers?

meminfo_proc_show() in fs/proc/meminfo.c and __show_mem() in mm/show_mem.c
read totalcma_pages without READ_ONCE(), and zone_cma_pages() in
include/linux/mmzone.h reads zone->cma_pages without READ_ONCE() when called
from zoneinfo_show_print() in mm/vmstat.c.  Converting those readers to
READ_ONCE() would match the WRITE_ONCE() updates here and in
release_cma_pageblocks().

[ ... ]

> +out_unlock:
> +	kexec_unlock();
> +	return err;
> +}

[Severity: Low]
This isn't a bug, but kho_disable() mixes scope-based guard(mutex) cleanup
with goto out_unlock unwinding.  Since out_unlock is only jumped to from the
kexec_image || liveupdate_enabled() check, calling kexec_unlock() and
returning -EBUSY directly would remove both err and the out_unlock label.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v3-0-8ea70b1b94a6@scylladb.com?part=3D2
