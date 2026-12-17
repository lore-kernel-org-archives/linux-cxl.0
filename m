Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493157;
	b=XefzJVxvU5B9q6SjydXxGT3m2XmGvxGvbnJtpxHZDpeBega1CapCA5xndNjGcBx1DZQu
	 qC0BQ2IH05gdUDwEjUI4Du5Z4gUWfNP5KhjsjFSQ/T1zYcRKy/DvtCMRI9ssD4mPtTlY1
	 vDgObP7+ztz2bKM0yJhLJbhPucqmFeChqAZJqa/xaFHz75hrtV7p1b+vj1vAA94QsmJQK
	 OPFVjuo2Ra59c2j5ByvPbAzpAnagkLae4cJSPR1W9jRNmctUs0Cf1DyjdwMbwJez4N1rI
	 LTJOz8i9CEsH/m97F5fAAsL4t67khxVZPNeUu87FkhFa3/uucqqK9A5vNoHuzOmUTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E7n35/fXaAtsVlJq69L2fe/aED2OVol8yutqnMahNbA=;
	b=eW+swHbZxy+54NUnokU7xGk4AbKkFHztkxsizFboVfU/J6XRYB/nXS9n8zlPm2geFsP6
	 aFI9cyK5P8fA2o5kPTg3Wxaf9utHnxQTLRcY0a1CCIWjd/PmysQHtBO9BB2PsoQu/PnLU
	 HKo/rbh8tybzn0TaKkEmhAjx9AnyQUl1+TMvmQOluWmVSsfIxQOzclTpIIOxSCB35Zi8f
	 0qn/ey2/sAIhwy5+0POP0TNJ9ckmH6/RtiH8Kzmp3P8kdHjQeYQ9jeEtWT769w9MzKY+4
	 YjZwrfmItzfRO/MBAQa+K21Gz1Wlsr6kGxtU6vZ2Y2iIHHv+i8PF8momfnFSl5FrXow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekt2FRYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1017606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekt2FRYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A22A1F00936;
	Thu, 17 Dec 2026 07:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493156;
	bh=E7n35/fXaAtsVlJq69L2fe/aED2OVol8yutqnMahNbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ekt2FRYiO/8TJpri4JqJ1XttUXrgz+CV8BqKfqhe3vP6Xae2/+4mOsT5NQBdT01F1
	 Rx9IP1OeyBVmCXTpncr5l+DYvF8sO949W2rAooeEhCnNjmxOrubnQBAFWGQm+ikFSX
	 rEzcPno3OJxpqHLJdkAv2p1eba6Q+ysX0EXoFIOfKexc6CX9iiaw5/bcK9eGldZVZq
	 YQ8e3gG++ZvWKOcV08g9DzdWie7XyGwoqAgUpU65RHHIvtK06zGV8ELNZ0L8Yskjgk
	 y6zzSGiftEL/PJcxifbwfIQRYBYSkk8fYYuU1yGOM0KYVCnv87CIv3cAcGiTH9cKdY
	 JLHzySAj8LR1w==
Message-ID: <sashiko-outbox-274715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the
 system goes down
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
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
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
Date: Thu, 17 Dec 2026 07:39:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: late shutdown check in offline_pages() repeats per-block
  global drains
--

commit 9a91a0919512e278a0c798429b823ab906caaf66
Author: Chris Mason <mason@kernel.org>

mm/memory_hotplug: abort offlining when the system goes down

This commit adds a system_state > SYSTEM_RUNNING check inside the
migration retry loop of offline_pages() so memory offlining aborts with
-EBUSY when the system is shutting down.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index 2db2df0e70fe0..a1c4cc48e2176 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -2079,6 +2079,13 @@ int offline_pages(unsigned long start_pfn, unsigne=
d long nr_pages,
>  				goto failed_removal_isolated;
>  			}
> =20
> +			/* shutdown may be waiting for device locks. */
> +			if (system_state > SYSTEM_RUNNING) {
> +				ret =3D -EBUSY;
> +				reason =3D "system shutdown";
> +				goto failed_removal_isolated;
> +			}
> +
>  			cond_resched();
> =20
>  			ret =3D scan_movable_pages(pfn, end_pfn, &pfn);

[Severity: Medium]
Should offline_pages() also check system_state > SYSTEM_RUNNING before
zone_pcp_disable() and lru_cache_disable()?

Multi-block kernel callers like dlpar_memory_remove_by_count() ignore
-EBUSY and keep calling offline_pages() for every remaining block.
Because the check only runs inside the migration loop, each block still
performs global page and LRU drains, pageblock isolation, and notifiers.

In particular, lru_cache_disable() runs synchronize_rcu_expedited() and
drains every CPU before offline_pages() immediately aborts and unwinds
the state, slowing down shutdown on large systems.  Adding an early
system_state check before disabling per-CPU lists would avoid this work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D23
