Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493151;
	b=1zOKjFtzAhaVNs3IeC7iB3D5jB6HzvGT3aNfbXBuinaKHxmIbx+2vC8spdPdhqicd1Qm
	 ZJyexbVUzJ89NOvuzg+ENm628g6KfZfK7iGRO+QpZXXj/Y5vA0TBz+DYTd65YDKH6i9Bd
	 6dGfgwHw107v884M1OyqPVJIBmS6dyvSQTNb+GCa/nNPA/ZNf080NJO2HuK6lcSlCOwvT
	 Dp6VGiXN1yjYcRrhxRLHL8N3d2cYman/ouE0fR9HpnFHR2cQibzZoaITJcOgxq5UE8mFK
	 UcUzcfWL5qcGG1dhtc8Ja0PtcgH7PMRE/zKtvQm3GTRLJViLrrnc01GLuMCdYSEY5DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qv37EgpV8S15kJrx+I2zstVsXno9hbiQwtaxWC9WdqU=;
	b=iuoRFzx4hKP5sO9KRpA1Nyzz4GB/5EsqDvplGP7hj3uhpHDMIzk7RL+87UeMJf6yKbUe
	 3HE7ooOfMyPdX2Q/aQcyLeS/Ow4JCVjtYv+0Hw405ueA57yzqiQ2TqZWguEPjFdsvO9t0
	 LhlJmCOpffv5Zdf8nCY1PjyKtWOWrCU4h62mpPI0EYNTWVvUhrJAqUO0XRWuSgJlppEgP
	 CKdvbOnglXG1dZoUXVhFTnwdlhzZVmsWeXNEgbczeGgPGc77o7sQY8clCLT8QYgFCLOOF
	 KoFtMMwXcgF3hqkhi8VgGsQYGLlHD4QRhc1wiXjm+2OBc0zCXYFlCY+IDuahcAjtOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcyTIwCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2382606A32C
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcyTIwCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC501F01564;
	Thu, 17 Dec 2026 07:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493150;
	bh=qv37EgpV8S15kJrx+I2zstVsXno9hbiQwtaxWC9WdqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZcyTIwCyr/F1j8ETJQvMvns5esoJtigRTjvyAUoGyWW9+ry25wXEfiRiiQDuV23+K
	 bqmmrTrNnq4FiCW2wqMLCNybhtt5jVzIsdAnY8cfH7hPLiG7hA58rxZzGLY6HfzS3m
	 elvZ7hbHy38a5UZQ419ZyR7cMI5/E5WJU3odPlZweeFv3eA0XI2B1V7khRp6xYfPIA
	 gtIKt4OvCF4sdXegiOCZ2EU8249Y7H5fqnPvrdxbi+TtEy+EdS0/vXiF0hpkZZ924G
	 62iWUe4/87xu8ro+lJO72gKtAvXXLG7SdnIC7whRIKc76Jx+wJ7jLFhIQB0cchJxt6
	 rOBQjM/uijJJQ==
Message-ID: <sashiko-outbox-274709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/28] mm/util: don't copy a third page of an unaligned
 folio in snapshot_page()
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
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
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
Date: Thu, 17 Dec 2026 07:39:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: snapshot_page() skips retry when unaligned folio fails
  nr_pages > 2 check
--

commit c542510f3862cb6a0f67100e7b8656c83b667398
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/util: don't copy a third page of an unaligned folio in snapshot_page()

This commit avoids copying the third struct page in snapshot_page() when the
folio's head PFN is not aligned to four pages, preventing an out-of-bounds
read during a concurrent split of an order-1 folio.

> diff --git a/mm/util.c b/mm/util.c
> index 8073af6708fbc..ef572bdff4a1c 100644
> --- a/mm/util.c
> +++ b/mm/util.c
> @@ -1438,7 +1438,7 @@ void snapshot_page(struct page_snapshot *ps, const =
struct page *page)
>  		memcpy(&ps->folio_snapshot, foliop, 2 * sizeof(struct page));
>  		/* On races, or when freeing pages, we can read 0. */
>  		nr_pages =3D folio_nr_pages(&ps->folio_snapshot) ?: 1;
> -		if (nr_pages > 2)
> +		if (nr_pages > 2 && IS_ALIGNED(ps->pfn - ps->idx, 4))
>  			memcpy(&ps->folio_snapshot.__page_2, &foliop->__page_2,
>  			       sizeof(struct page));
>  		set_ps_flags(ps, foliop, page);

[Severity: Low]
Should snapshot_page() also retry when nr_pages > 2 fails the 4-page
alignment check?

When nr_pages > 2 and !IS_ALIGNED(ps->pfn - ps->idx, 4), the second page
was already overwritten by a concurrent split, so leaving nr_pages > 2
skips the ps->idx >=3D nr_pages retry check (for an order-1 folio, ps->idx
is 0 or 1).

snapshot_page() then returns the torn snapshot with PAGE_SNAPSHOT_FAITHFUL
set and __page_2 still zeroed.  On 32-bit kernels, folio_entire_mapcount()
reads atomic_read(&folio->_entire_mapcount) + 1 from that zeroed __page_2
and reports 1 instead of 0 for /proc/kpagecount and dump_page().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D17
