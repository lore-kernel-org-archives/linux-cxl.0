Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248541;
	b=lAAq0E/CMTvc5v2tMWZxZ/jjQneSDDCOLrEHNyN4uOs1ZGNqQg0fR2pS9vLStMS8D9P7
	 6DLNZDavgggZ+PKfadA3XHVi8d6cTezLgD6mc8h8nquv4hukHqL/nWHC0NJxwW6+0O0Dd
	 QEmyBZoaHbgd8c2JY3e1bMq7UP2nGG1xvBbf8cB/Ryv9c993iiqXiUpKZK8WCUWTfTKv7
	 uIbRZ95yJ5VgQETbuXxfH4O0Hk1s5K0hmLkrRHbepPR/Wb/FJY7OMEgi8jjU2HdRX0KZE
	 yqgyoRyYnxPCWa7jf8ojA859JDbLFi9RyyTGtO4wibosRcqi09119NjNiYNLX/Wgrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
	b=TOzwz3iDoe1U5+SgoOFLiPXtZY2q1Pe9EZCx1TL2nIQMf7o4ArHkSLrKctcaOoX+PCaK
	 WUB/qlVZBh6GN1q2GnZak+8DRNUDEziB3MrOXNle6O2lizMa8y/0cAOk3tt/VhqcNIpJU
	 w1XyJ7ZUwovfelXYUUDDI5VYXkmL3FpSYXXeDz4twGMrJ3oaDDG5rQp09UwP0oH2i8GXJ
	 KugaV7Alyz1BrVWbdQU9J9RENq6mtO1UAWLF2hrEVX2HEGwDYAbwPXfzcqrBWWpNxXg9Z
	 jFzKanNFIVwVsDsrlCoHZfaYZ5RM3eINsDTpHH1qbXJblEQDuNp4fUZRGrkA+RuWc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PHJBKYlO;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933BF606A32C
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 21:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PHJBKYlO
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949657a20d7so1208874485a.1
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 13:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248539; x=1796853339; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=PHJBKYlOIoS4beNktheXZF5U6BHZciicLAhIquS4zVio2XQ6b6ZTCU1l38tzgsTahW
         QTEujorsVlLB/TkH5KybOknw2CEYyihIKf5SbiE2k2WiD5L2FJ8INaq2z2vgDaN2E80Q
         AzKWvOZbm3d8OYIs+baD5BAUAK5nGynXYYQ8+/sWZruxlZrn8FBtdEABiZKtelBhz0ut
         3kOoKBu/AU63EpevtAqSCmxhfeY2KENTl5zbseri1qBVDNBdCLSr1EHqwnFknfDJ4QZ6
         RdpP1E+cJs36yTCTbnytGZhfo8y6JSTddO2zxgOaHjQttZ4LdwmWwtFQ6/NJOb+LA/7z
         /lag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248539; x=1796853339;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=vmTjsV8MDTHeXhzmck4/sE0vcg9z1YdZm/uRGExEAzIaNwI1MPrR7dKq+NCBHdKfVj
         IUz0SuSipoJuSFUsa2i4doheCLyhxkmBdLNQJk/3vyD732Ok53PSgZokx4M2BH6EJxQf
         RlVaAh0nXGA56upm6yzWiDRDRy2mWgN9TQWQN+fzZFWeJLG3urlhBUHwhbEjqVhq+8Cj
         J5VpIErUEFCq81qjQLd85KF5qXpV6FOFBOLbkXSWpZMJq8CuGD7wxwjlO8+HHTLXv1j9
         XK9ercsP5TqBZXLqbKuHf7YqZEkM4pxYH+vAzTEl8MmIXBre6wGMZgRfsTsin/WCmoCt
         K29A==
X-Forwarded-Encrypted: i=1; AL+hErFsy0xwxsvMfBATQ+HclclZmzH3ckNXQwnosSWcpQftWUM69ATJpGBPOu2qBwWSAx46Nrp2S/75N6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TIT5NKbbURuQY7BVYeyqC9avJjNlSwUuW02QDeCibOyvKW0Dd
	cvaNlR5GiX2m3iYMT4L1CKpMD08gx/4kGjChJgeiUHU0OuPfIFnoXEul6eslmJBv9EY=
X-Gm-Gg: AZFdTZdDBglMUTUGQGw6ENAlhZ5Nf4QNWGePpH/VKkDR2CkXsSnznGaJ8fQtvGgh0tM
	lRBVucEQ2MHdcm14QdLvBVAMJgAzJZFDKrO71xeaUnHjanwvhGulUddwrwV+hFSEeavOdcYRqkL
	+U3E9q8pcRoZA4A+8ZWaKYLBWjwSjut31ueO7+WwMvLhX7m6JYsFXsFXVpCPH+fyOLbTgSs7YOb
	pTZ8lHMSuQqKuwxRpKxN0xOwEUQf9+Xp2BLKie0lT9VueXRhGxcWrO49YYWWCHEEomp/xdkQiNi
	iqBWR1ikJfJOCmxobMS0c7aL7F4EhphzKnEtcwjl8YGZnyNIYWH5xqwm2qyO0iArNvgB1udqBY+
	B3RjwjYNva5DSr/lmvLKqTNFfkhxYvFUW9zzbdmbZcwZrubgfwKVoavasVdb+tBVqEHQZZHqL1v
	Zl8QSR09hN9wmYAlALCDMn3lLY8RAW4EYhgo/jUwD0WDh1aVEgrjeg7qQSZLnZuGdAcPiQTP2oZ
	gYj1BkGDeH1ZHwxvTHUUYHds1PI7/xFblIDQ/SAP3qRFBvGy6RKYvIbz5Q1Cpn5I3TnDhhiu+iz
	hJr5RvXy2s3xJdQ2bMGusbt3DeKiZb4Wwp2AEC8/zoft7FWj935IkFjFBG+p8s7Ym6d9R4XLhzr
	egHdvzJk=
X-Received: by 2002:a05:620a:199b:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-949ba9a9672mr7660985485a.45.1796248539406;
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ae74sm3175677985a.8.2026.12.02.13.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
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
Subject: Re: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:55:37 -0500
Message-Id: <179624853710.2841792.14507225594659927444.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> KSM can add page table mappings to a KSM folio without holding the folio
> lock, and only makes them visible to rmap walks afterwards, when adding
> the rmap_item to the stable node in stable_tree_append().
> 
> migrate_vma_collect_pmd() finds such a fresh mapping through its page
> table walk, locks the folio and replaces the PTE by a migration entry.
> 
> But when restoring the migration entries, remove_migration_ptes() relies
> on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:
> 
>     ksmd                            migrate_vma_setup()
>     ====                            ===================
>     try_to_merge_with_ksm_page()
>       replace_page()
>         PTE maps kfolio
>                                     migrate_vma_collect_pmd()
>                                       folio_trylock(kfolio)
>                                       PTE = migration entry
>                                     migrate_device_unmap()
>                                       remove_migration_ptes()
>                                         rmap_walk_ksm() misses it
>                                       folio_unlock(kfolio)
>     folio_lock(kfolio)
>     stable_tree_append()
> 
> Consequently, we can leave a stale migration entry behind. If migration
> succeeded, the migration entry will refer to the freed source folio, and
> waiting on that migration entry will trigger a use-after-free.
> 
> Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().
> 
> This has medium urgency, as it can result in a use-after-free, but might
> be hard to trigger in practice.
> 
> Fixes: 8c3328f1f36a ("mm/migrate: migrate_vma() unmap page from vma while collecting pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: clarify comment; simplify and clarify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could not reproduce a UAF, but i could trigger the stale migration
entry and this just seems reasonably correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

