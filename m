Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133614;
	b=h6qV3KUgfj/QqCW8Dq98oF+5j2mvZxmRlAuYQ5j/VXVNIC6cyjUsNHx4KmPwUFGl9W8U
	 21BRGH1WFsHEb3QjGrvDrP/MtUnm/ImhdZTiNKQ0mfJf26o8A6xZef0QQ/jlQ39xxdYZG
	 yf8P5i8gFt6BFnFW0gRRUpue3WXdrmpEirzY+in25DNO82MvYpf+7u9MECbvZx+J/5H+V
	 gBThURwbi49vS74vV+7lrquDCRWRCjC1RPEX4k9Sm4TgdIHoVUZZZVWRIqdjdf+dMdyW3
	 ScSdUyEktdE/ysihTPNStG5HAjo0PTf/uxSOQ6Cc//4VY40eThmPE+uworsgg/orIMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
	b=hO43wJMV2cuzWj1i66qhWrFATx5gzqQOX7Erv7lMhunNebsjA0ojsAJHlGX1OpEFfknG
	 FtdpoA9kZOsi6NbGM3/qBIdq4ZPdqJg5p1F0QxRgrE1zOoZhPuBEPIy7UmclAUYJLjlqC
	 G7gEZKC4J8k92WyhEGPROeulgMb/L3Smyr3yWqYQas2LFS7QtyGTYZm+s7+71tK0oINha
	 f/bu2zz+XEto02nUWLcqx1kXBJ97JYsOMEqH5/nfhgEnNvYfp83F0guIokJVP7GnKtr9y
	 LTqfjHETEePGWMwld1jeu/+1x4LfF9chC/ZYV6DZqD1ca6eUtTVOY51u4b9DXYg9Afw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SjCUDvkT;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7980D606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 14:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7980D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SjCUDvkT
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94959217274so1193367685a.0
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 06:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133613; x=1796738413; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=SjCUDvkTj4PxlXLf35l44UNLZp5PTC5TUNKrvT+cfIjlgczRNuuMGrmbvJPu9fd1dt
         Aqg5ScQomyAJsozJg2yQr6gGojKxQiwv0FMor0yD5TSVUautqEYvaFCEHQsQfslUo7Bz
         4DCTzA7mOZh7lXKOgxannVjTaqnPvwXLHj48hXWY8rFUo6t6+kXLZImkC2HX7pWYeKLq
         hufP4q1p+N1t2AydautH6Y01Iu/z1C6EQH4wu6MVC9DrL3WYjQuTc9x+wmGp8C4l/ekd
         dmU3iPsv/wnfYABujAeLmif7KrNpO0oEWV/+cRctYgXxUmcvLpoLsq18TPRxPro6knVl
         iIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133613; x=1796738413;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=N/JMzVEa3Qzhqgy18izJ99GCbxQQ+D5EOuy8VrCEV30aVbNiMWYdbnjYfWBLrq57TP
         gOPV4zelYXbF0BcSoczFnCojDQkTYkvPVPv0DOr2NpYLt8E5F5PpN6+IGM7+SZpIKjb/
         qlGt1hJTgDtLn4yaDBS6OFK8DcfDrRe4wN0FORu5kSpLgvJZvAzIe5jzCTWEagbTLUuc
         XEFZBnFy3KXFpI39A5gyWj+5KCBiGwBZK8bfXfjIjtsM0Imm9YDHW1uDIY9fye2ykNNS
         OwLPYpBwo3n2zrlegbJL2e6ZF0xNFU4noz0rRnfT1/BdlVE5SnadEQetHmPaP0NdY5CO
         o/WQ==
X-Forwarded-Encrypted: i=1; AL+hErHKbrLCMA0DPohQJ0lh/cHqD9GN5w9YlDjFo3ZuHi2GaXEEiQ6faAMC5J0sNOud8x7PHS84qkskodY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tTiOhUOi0UNBlVXyevL+e3o3WfJgc8AG2UXdDP5GE3+ST5dZ5
	CP0xctyyxsw5oNFUh/VWqst6fKdtbAwtYQHJDSk4VW+uK7dBvnYkM4nO/Uu52npVVh0=
X-Gm-Gg: AZFdTZeuF03Bvv6/zZ+zlky1HZtLodvuV7WwXZN51DbXWzuY1HAYls3oVwifvzQ7xTj
	bst0fw+3kq35vTBJcivJ4GmZEnoODI4m3UCEG3xmdHNByLGNBj9dV+Nh4CsYO8/wzQ8bUPe2Tz5
	Yz62FJQZ9sLAVEtzNtvzsdJST3c7qIPFcrwtRnFufDxtd+n56cNHORddm5Fx+fNY+iAyPObU7VO
	zVBdtLX3HIBULBHEK0zFjnXdMXrsWKpSnNAvbhupi3ZvcSd4zVrbgCR3/O8OdgEjFW6GkLg657A
	rCrCAOhSjYpO0ntpX/AhDEZwwKEDjBsc8lLhOgy60Kd6CN0k9nHDwHZ0nhQ2RmSpoyTIH4QmeiA
	Q5M8hHStRKgryaZX79PpodrQ2qsarJ88w3GPLJ4SSKFm+o+jz8z/hhuT/HrvCV5ijTbWOkxc8b7
	4yoy9hOIDRNh60vM/SXpZYTnGcV5uaTFQEYGiKL5xBYh8V220S6JcRatTWW7c8Jxbd8WWpydQxa
	Y3N5RcDMeE9/qQz6+oSInnDlD/qwymgktX/aCrs09E0xY3AmtovY34s3r8N47WzyGL2zmiuWXlL
	s1fAFB3aL9P7C6OVr1QiNQHoVkMA2jT81lB0OkFq3ATR3F+unkpVvweaINmSzEvhAvc4bTnErJv
	tYkqAbpY=
X-Received: by 2002:a05:620a:4492:b0:944:14f9:8ef5 with SMTP id af79cd13be357-949bab1290fmr6686616985a.59.1796133611048;
        Tue, 01 Dec 2026 06:00:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a536b891asm231625485a.9.2026.12.01.06.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:00:10 -0800 (PST)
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, 
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>, 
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
Date: Tue, 01 Dec 2026 09:00:08 -0500
Message-Id: <179613360848.412063.4518613320510841501.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> >>>
> >>> Should we just blanket ignore mempolicy when spinning is not allowed?
> >>> If another mempolicy gets added later we have moles to whack.
> >>
> >> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> >>>
> >>> I think then this just becomes a slub.c-only change where we ignore
> >>> mempolicy is spinning isn't allowed and always prefer local.
> >>>
> >>> That also makes the behavior consistent - no-spin = no policy.
> >>
> >> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> >> this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies. Preferring local makes more sense for them anyway? And
> > if they get remote allocations, the bpf programs will just be a bit slower?
> 
> Cool, could one of you take care of handling this in slab code then? Would be
> appreciated :)
> 

still recombobulating from the holiday, but yeah I can.  Vlastimil let
me know if you've already poked at it.

-- 
~Gregory

