Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133100;
	b=T7yJJvLTwTKhGUmNmMspWjENVgUYAkRab9+Nmpuin1OJLZOWDWRpD3PqnE4+pn9ExYfl
	 X3P7XiYLnQT40xL5O2obgpEgDpHfj03aiR5jjAv1Wzo0E7MHxPFbmhDJVI/8u/vQqCQbt
	 veHsgkSOcKL6cjrvn+7U5JJ7BX1ZHXYnegp0Hr2N4zRrLgzrUsFZ+Hg4NaN1Hlsh2CcIN
	 Styy6+7KFMfcPUIOAxn7vgLMeWl4zbBfS4GZbcHnLv5EXZ2fiTf0X+Mss87Ovb+MnKMCM
	 u5/dGc7dXOD3UYd2fyc0JbBKKx0uL4ySMSLCgje02RmDmlaH4mX71nni4JgqDFMU6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
	b=EnZfdIf3jzMBfrt9kyNDvpe4jwYiXk2RBQmMCRqJh4vMT/7N8FycUucPG6P/2catXnQE
	 F84l4RspJEuQ+ukCaJuZoTSNr8t5w3isYIr0mzRGCCrBUz2aPmeME44B3ZI806WqpLv2f
	 2fhZjttdnxDOl7S1wYoRmDC2rvcWxR+nrChQJzNOGuvFKI+4sg6gibrtCx+rrB2fhrUuC
	 A79POMhI/Mfve78oQ6D260P93YropnErmYLcHXuwUtNHikcg5voBPFxrZX8TV9yEUsNcI
	 veFpVxbMzX2H922LbHQ3bauGODDWphYxIhaHJ8U9ciptWJHBh1qagepmlxxTpvQhjvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eMNjtpZP;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11364606A320
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 13:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11364606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eMNjtpZP
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9211bbce3abso90480016d6.3
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 05:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133098; x=1796737898; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
        b=eMNjtpZP1/Fehgb7ucHv0jHXJkqI0tx/cKzluKe0cc5pmuV8jaHeaGfAgcMx62nkkE
         bP1cP9J3KEp0Vp8NZe0yV6NamQkOyB7De4UT65LobUjmsIiAEj7SQyBtn3QlgBCLadct
         eUXy1Qlugedpc2KcSwzvlcaSgzh+cxFnZRSqibnoZ61VhZueaQfuX3X8qrGPmxlL0qDr
         WTqEHwMSbbWD2+pMVNqKrOB8vURTWORQk0OGFV4sATz9R91lRIlKZp8Eu8IxHCft9YBF
         JYsTwvze876HfLt8RqJnP9p2IzWllzHAePVt1a5eKj2ANDU3r07XtiGUQrIlXpKvDW1K
         T/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133098; x=1796737898;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
        b=sdx+20u8YaIwlNH2+I4mvoAnJwalhbxnt4BvzK0sYra66VxcqmTfw/NwE9y7exX3+c
         TRrHQbZ3K6y95W0cibi/KARU8HohLTo8qTo2h26e29Yg0doYAxWg7UDfqWqIq5V5k+2/
         Ibf/JUjdmN71IGC+2JMY99ThBtuieS26+vUUeJy+8bVztTrse0/hom8NRZx966zdTy8Y
         lpYFnBZ8KlScN2q2v9dyS3Up2ZMRyG0k0y8vpoqjHNJxhrg4oFxT9yp06JoccDFckUys
         tKJATQ+gLEJNSuYAW6/cQ7Sl9hF4+ZUprpf64/RXQel92RY8hyfmdC69RVq8NYE4D5tg
         4krw==
X-Forwarded-Encrypted: i=1; AL+hErHsKNTCQ5rUKfRWfzpkcX1u6QyBkcuDnumBr3+jcrwNuQts8jLWikav3TO+zhIgcdbzMocnblYsLfc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kz1ZJHRwxVzbvusNZ9rF32OcDZE1yAhQvnN9pdtng9Fzfca6i
	zio4scOInLmeJPnrsoxj/qWFoHitbZpqJRm/0BuaCuubNonR7gfIHKeFThryZj4ZDuk=
X-Gm-Gg: AZFdTZfSOnTvV8/jKig9Nw+RuaiPSUKtAJIa3/VGKODJKTsvGtYvcMWHUSmdIJVQt3i
	wAdfjcL//a0Z33tzXZUuZ0p4si/r+sD5DlvwCatEUFrwI+AjITCVwexlBHPDpMleqFBpVyS+qw9
	HSCFhQXz0QKt5af60oKU3oELjXyOO4buB/ydlS5meBuKylrM5OOCUkvFKcVcwV1MZbXeq6zmzPk
	Uy8uDofFsHYpykNdiASr6LErB1k/7QB92vr+jHa0+z6T8qQx7LN0JXGuiQlJZEIh6zCVnsB2jFO
	4XB8EWbyden1M7KfXMYw4MhpEyROtMZ45Kb9scE9CNKHhrxFjJaUwNhEY6NOKhjbkydYG7IT2fD
	aPMh7BEqG16db5IApkjxA9FPhiIpm8C/MxoZO4Fg6pfW7uvKPGd1fs6zx9uMhjFdEQPZczvgf4P
	cYQL9ro68SoQtjlY8TnbLNBwR+rgTUKx/fHGWiKO3PXnn+oq26RgcIwZQYBBKEb1NsVNyN3KfYS
	4zv/mJpVpFi342Ejq/lEij14N9U/f+rZUZbFnHmPfOF+/gydOShINLrhmoVflMIP6jTnUTkqkHX
	5oFJ6Os3zIOzOFDhRb6MSwNzgfwf9PT3PDTKuT1+QXkO6D8cNGF6mEyj87jWquYKK+C1xD9HdlD
	+NjpwExg=
X-Received: by 2002:a05:6214:33c5:b0:921:65e5:5da8 with SMTP id 6a1803df08f44-92165e568e4mr492490846d6.56.1796133098015;
        Tue, 01 Dec 2026 05:51:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm329255206d6.29.2026.12.01.05.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:51:37 -0800 (PST)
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
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:51:35 -0500
Message-Id: <179613309561.412063.10046964756705914254.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
> 
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
> 
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
> 
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
> 
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
> 
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I continue to think UFFD is the un-gift that keeps on un-giving :[

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

