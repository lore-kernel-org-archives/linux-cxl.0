Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247968;
	b=dx8YOtc1EAqEwDZweNRpAH97/nBOIU1QkqMX32QPF8HmTY2H8aHkURmz1ZWtWm1dwXEt
	 ZQn3JruKhygoQ8ImSBJYzgUVjm8rkRPPD/o6xqnjiMHrJi+SrHeJ7S7+M6DAw+vkfKFI+
	 C1uN/cYfG5HXn5hbwU1GZ7gkHXaXxn2xHjM00TiX5mpVDUQBpmNjUujiax72ja6AbTGLL
	 54blGyxH1LPTvFGgYzsCtWMjpvE9ttEJJPoohyiky0AASYDFq0+t2X579kQ+DWQN906wY
	 +hgM6Gq+VcHeb+lBrj5lGwMSwlqPUF9smYCAHbIiEIgf8+Q79PazUsfAYUB9uWFWYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
	b=dVVtW24q6+evzMRgc6cM8LHXI2afplirn4YXycEfsr5bjMTzRo9PimpFkaqcuyt7ak+s
	 yeFFuP32isf84d74aFZYdonB1bmV0YUN3lPkR7bgCrzjVAQ5zT7bIdytufP3ZP8XFXc6c
	 yYyZNGp8tqJwehoWJCMJjMt75zm3YQqMJg1w+i8zskx4ZnpCr09EzFtSKUMVPZgTZ0Epr
	 NawwCuQZfzp/Ea5rt3vmS9H2r0edkkDVoncDbH9AsTpanrqXogI9aWFmoB1YGxSrmaYPI
	 y16rJqzC10tB/O2nhVGr4vBOh3Pf2LTkQuZQp1+jJhNp0gz1GRvOmpkZFxC2YKPXsfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GaZvl8PP;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3EC606A32D
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 21:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GaZvl8PP
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365d725440so117147541cf.0
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 13:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247966; x=1796852766; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
        b=GaZvl8PPxF7G2f1WSONKQKv6YmJjq6rBvvGtE583XSxVyO6NeU3uWXXNbhFIZVOBGl
         u+EnlIzJVYQ/Tm4mZ0ogbbWx4MppBIou+yGUp+Q6sbttJKyum+kU39FzukLcv44OPoOu
         LSIhZzJIJLr0RqciXHBTmVOP1DFLXouVUntgwDt1PVOos1wFsMQl0+t5gk0zcPXgCAWm
         CPmR9jZ2Mo7Aql4uPrzjxgv6arKvsTdmA1FxVOwmF5iM/XC5rdRN18CDqzwcddGHnq6F
         sZiPz+rgBzVPmzm9UBfDxHFQNUwrrUVH2bilpvsyCKYsMk5Q9QuJesRiGJSvXd5FHrqO
         pQbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247966; x=1796852766;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
        b=YRutMtE8iAYotZPcG5lp1W1SbJC4mwkHKSzhlqeAWfuGebcbCA5RxgunPk7TgdlZhg
         vlbh5Vqs16XZq+OX8EZFr3p7QElZBXipWQVEgn2D3J0cG5pT+eSqAPbt4l7oNBOy0ik3
         kiXmmzPAf5OOmLrEajGzM8w9El61cL9EGmFcyKu/X1Wxpp08YPhVBmZpEtk3Y7EPc73n
         8iF4pLIHd/Wly4xtoj1osRoI/baBOHJGzZLfVai5Z8iY5KB82YqyLiFhaxSPgfYaHeni
         eA5l3AaWtheSZFnB6CR3yAPp2ZCxzdEzswFn1nOCqTY8d8sbufVAJnOTtZ6wJnLdiarQ
         j06g==
X-Forwarded-Encrypted: i=1; AL+hErHOR+62dspP3/50Uapz7JSxjE55fQddNepH3TXwe/J7yKgMJBZrSf4BKJMGCEE/iSqG6sImh2jfoPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QHQcBr2Cl2B7FJa52e62Ks/OYtkI85YVwJIzH5souThgno+0y
	W3ABqTdcegLVbbnw53HmKTeYuVXRA+V6H7dhgo5NFwim1+R9NeYoOjxBHseQSPc2UxE=
X-Gm-Gg: AZFdTZdLjD+qhDqZW/s3fbLc8uJg5S7pKvfVHIotjIdK05R6yl0GEKbv30kEN4WQYJa
	qhsFHCBRYb006/bH/Z70qe6k3Le+bjIo8q/BIRVAIuFApYRlsVK7jB0gJYbBzjZ102v83hZdlTl
	ELeO9wolcSQZ4OKQghWnkeAYPpZFV5HD0kMhMgr9JSOuULX7bBOaVsJeAaBzgrPqCD0/vRGiMU2
	zyagdTbeqA3XpUM+nO/PlGC5V9JUAAX96lb4Ys9rT41Gs3flnk8ZDFgomwd5W8FSB73JXJhQ2C0
	a/bNVQGMu0kI8COpAlSXEYm/kjUNmsazRubwJM92yeT+Kj8zmpZ6X5HF2MVOnEbsTa+AObfJ4g+
	n0eS3TsqUN2T1A2lXeepH0Db0bvu6ebuxXfvq2kjWJqEd3nQqPO9GTxUsCSjewwbRAkcbeKtXWm
	oY7UAU4K8d03ybQNrkGg7tXV4E7oF9O+ClTTP+3VsIxUVu0whP3xE9obxkE/BMeGTo5VR9pZxYB
	mH1qQeYMsAH50+pzNUqvS7MrYaBf6y1OLeIsKao3g1mHhZjFOMo2vL6nLV1OztIH98OF0xQVbZZ
	hLX7VX6SyB9DNzyhHHrxCB5FPk90JtsQn4na6NK9kTuZ5c6h0F+m8EcytHnHem01eOhBJrs4OaA
	1DurEof8scXi6UQKu9m9pVygXLWH7
X-Received: by 2002:a05:622a:413:b0:55d:3721:873c with SMTP id d75a77b69052e-55d76a65140mr770899481cf.34.1796247966133;
        Wed, 02 Dec 2026 13:46:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbcddc13csm203336191cf.19.2026.12.02.13.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:46:05 -0800 (PST)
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
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when
 populating in CoW mappings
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
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:46:03 -0500
Message-Id: <179624796382.2841792.15919708104381848890.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

used uffd + a child locked in inode-lock wait and reproduced
this pretty trivially.

the new hooks everywhere seem regretable, but I don't see an obvious
choice that deals with it - and we're effectively spewing random data
with this bug so bleh...

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

