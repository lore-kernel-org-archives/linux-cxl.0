Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744188;
	b=UHKN1V4ExXfJcj2/PFeVrf2MzJhLJmcVpWeEasBrWgZPuZpsxmngCFB/uDEvMsMukF5G
	 ZDem4mdvVVKFQyyXVJm/hSM/7EXuX4IGGndqlIlJn4+SN7iEYHQsV7scgGZKMEroLJ3tW
	 O8LucEFXV1SnM0GCenXCz4EJMhWyVGubvrWL+rro7Dz0nWWbBq0cFzgdtbahZA9kD//WM
	 L4TX4WfjRE71inM2jgzuJJ+5LjF4aCuj80tF+lzYyNLktn/hZB3oAu8oxu52NxVqpTVZw
	 4Z8rQh6nB8sYX8JVaHtwQznnZ/D6pzPe/8COIg8t1jw1h/GqyL7pKalb29jozXGN0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D1UMHqWuzsdCM2yJ9e4H6pQnGzY6LSp6ebcrlqx5ZaM=;
	b=gBy1YvRwYyho6U1DApn9nRX09aUQeXai9tTthjDkabbgYHUT4yTOG2tXapEkdXtNU2fe
	 ++vssKh8jKN5g8+1b2rd2qHM4w5/qoY9IzpI2CXYnwbZWwYiS7SyS+P/KjYqHjbhd690Q
	 zrlqqsN8DRfROIOQtnIirGlBZHOMWRNAj2+10fo5lHXRbA4qFhc/XXnQO80vnDbaIyvYh
	 2uIJt7ItKoOhLs3ppvNbHxYML8DeFniZH83ADWO0xpVQui6LFGYHBMo9hGSWGI5vJoIuq
	 +cUimsrKlQom0e4U11SKqBCBtAzAjnw99JYQMFo+o142lenXj2DCJDnzUtlVzqDPWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff0Tnogb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D307606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 15:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff0Tnogb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2D21F00936;
	Tue,  8 Dec 2026 15:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744188;
	bh=D1UMHqWuzsdCM2yJ9e4H6pQnGzY6LSp6ebcrlqx5ZaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ff0TnogboZkT2xPDgooP6JFpGqUYY5Gy64xTawIPHzUU/vp9+fl0jpcY5A+IXDDMw
	 meeTUm5VC1lWb4q7ghe400bT5aLLl277J4vVVBihSrsJtkjjozR4NgpwTQgNItOP6b
	 sc91mY5YzgEws2rGBBnx1wVz+yfvNnZfaAwA6QJrNPOVKfm299lJ3P+90qmjQPXLuc
	 GWKoMmjh2gzY+ieMs7hxaSCYhppvKzCDfq+zC4nkXLocJnSJNn6wu2vad+To68eUcL
	 /gZ9o9SwiaOuq7y7RB3QwZigkLsV2zvLOwdITlmNexMrAWDjdooQsIwPznku/zqUW6
	 RILN6pU9zbUyg==
Message-ID: <sashiko-outbox-256918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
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
Date: Tue, 08 Dec 2026 15:36:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kho: concurrent kho_disable() can return before bootmem
  release finishes
--

commit 33b026729d2b4af249ef3bc68d8c0ccc0468cc30
Author: Avi Kivity <avi@scylladb.com>

kho: allow disabling KHO at runtime

This commit adds /sys/kernel/kho/enabled so KHO can be disabled at runtime,
converting its MIGRATE_CMA bootmem pageblocks back to general use with
release_cma_pageblocks().

> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec=
_handover.c
> index 42c6609a1766a..c972c764aa8b3 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c

[ ... ]

> @@ -2114,3 +2117,136 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Holding the kexec lock serializes against kexec_file_load(), which
> +	 * places segments into bootmem and skips checksum verification based
> +	 * on kho_is_enabled().
> +	 */
> +	if (!kexec_trylock())
> +		return -EBUSY;
> +
> +	if (!kho_enable)
> +		goto out_unlock;

[ ... ]

> +	WRITE_ONCE(kho_enable, false);
> +
> +	/*
> +	 * Stop treating the former bootmem areas specially: preservations
> +	 * there are now allowed and hotplugged memory is not made CMA.
> +	 */
> +	cnt =3D kho_bootmem_cnt;
> +	WRITE_ONCE(kho_bootmem_cnt, 0);
> +
> +	/*
> +	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
> +	 * rather than hold it across memory hotplug locking and the long
> +	 * bootmem scan below, where it would make crash kexec and crash
> +	 * hotplug updates fail their trylock.
> +	 */
> +	kexec_unlock();
> +
> +	for (i =3D 0; i < cnt; i++) {
> +		unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> +		unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].size);
> +
> +		release_cma_pageblocks(start, end);
> +	}

[Severity: Medium]
Can a concurrent write of 0 to /sys/kernel/kho/enabled return success before
release_cma_pageblocks() finishes?

kernfs_fop_write_iter() only serializes writes per open file description, so
two separate opens can enter kho_disable() concurrently:

CPU0                                 CPU1
kho_disable()
  kexec_trylock()
  WRITE_ONCE(kho_enable, false)
  kexec_unlock()
                                     kho_disable()
                                       kexec_trylock()
                                       if (!kho_enable)
                                         goto out_unlock  <-- returns 0
  release_cma_pageblocks(...)

CPU1 returns 0 while former bootmem areas are still MIGRATE_CMA, and
enabled_show() likewise reports 0 as soon as kho_enable is cleared.  A
workload waiting on the write (or polling enabled until 0) before starting
mlock() or unmovable allocations can race with the in-progress scan.

Also, because kexec_trylock() runs before the !kho_enable check, writing 0
when KHO is already disabled can spuriously fail with -EBUSY if a kexec load
or crash hotplug update holds the kexec lock.

Serializing kho_disable() with a dedicated mutex held across
release_cma_pageblocks() (while still dropping the kexec lock before the
scan) and checking kho_enable before kexec_trylock() would close both
windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kho-runtim=
e-disable-v2-0-6cd810c34767@scylladb.com?part=3D2
