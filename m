Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064095;
	b=p7DZyrDy2rZWq3eHIay6b5Pn6hmSAxOUNuei9J2JuT/mfd/9E6f3jHodXR73pcOQkU/o
	 4QceD9xaaCvrep/jC7YtWjdsKTQwNsYhHpBnOqUotoBZdbUq7PtvYIRTGhLW6q4FZqqQt
	 8Zl67EDiEbm6KV6TbM8HaaYgwu3ru8iG+pm5/ibA/YmMi07xMFMj9YjcqQor2unTwPX5Q
	 ZWTYEqoeq0gY1BWfAJBK4lPs7h4ny0bfNT93pWFEkEw9nTKr9sKYXql66m6VoEGeaCnNq
	 xt38GRPKlvQl+4xQ7udewvjcw6/hjZsbVy1kAEKXOZFT+W0wRIVp+nAOzpZp/6IpXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
	b=y9u1r1F73JM4hzUjXUHRKIeY+0MmTUllEEac4d/b9p2oW93A93vrOzWnZm8YsOrh3mcI
	 jcXbAyvF5jVVtEZ1G0r3YrR5u7e94SfssCoig6RvBt/3Cv8YT1o+76/fNsmUFirjFZ9kO
	 tHdj1+1hpeYGtnKXuSQUWYS8T6M+gPqdgQ7eIOI7PjiC4kh7AzZke7yOj4nOm/5cNa0Sq
	 5MMHB3gVBVHmFaPfUzwJBwyapoSUa1VDQgAsNhpw/HW18JST6huyWOxvqjzRs1Yr7EMBr
	 PfAANBKzoTkUJHfX+V2XUh7hLMIWZ5DhnKpBaz4P7aofNb+5xzGLDu9PMVoKvtwYdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RlLD5X8l;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9959606A32D
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 18:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9959606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RlLD5X8l
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9906034086cso2999275241.1
        for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 10:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796064094; x=1796668894; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=RlLD5X8l3kK1wkANFKoQ6rj/cL2lxnKh6kzshDCIiVIxJhIr+aj3IJRHeYT0VgXB1t
         a8xIBjjmIesWLh8BrcpocY/hEZxgciVp/T6rfQ5ttK6tQqsijYfI7l4EAxkwaRTSQ6Zi
         mFr0mJ/4lI6EC2YDyIKN1J2subUyaYoVVKam+aWh2q/BT01M+cj3kRKiRZxGY0f1RRbj
         MdoKvX2yLOmYWvdTFKhbreXwRflB3NMa0fdx7O2UcEmk7SFmz/mEq+GcoNjODhE/N2mo
         xZshHinjoLZZw/wcojndkgzFWa2OOGohiAAOxIBtnZjQay7/lHpdGJs3T/+c69NaZ4zQ
         tNZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064094; x=1796668894;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=r9QNExEu0HPqtXnzUazeMk63HqplhmtjqhkU3EZXTAeHEPGOtzbdYHiJx3jVr2snNe
         /jxbL5BCk90Dutl/+KomF17N4oudli3CaQM31pPhQxh9zaGCiCOAyxkcp+qGw67d+J+k
         uDq8FQdvlU34xGVuUSBvyJKFL2rmZ17EW32/4Da+CUSUcCu9HouHKijR9YIX6JSAIV2V
         xcswVSmbmdzsojU1zqRLUx9Xt5NDTijisigtVsyBlI2yAoK5NDpC7hEnxcRlvpKQaAhQ
         15oOjZCAc1XFiSvkRRUFsoy4naAVlnWUNJ5Y2m0ZLJA4JH0sYqNi+ms7lzIcdkQP4hg7
         Y3kQ==
X-Forwarded-Encrypted: i=1; AL+hErFAwsed2pCZNkzieOeoCSZ9HdtXwmpcDQIiEBkEZcQxDic47ykl5/Q67SW3fdrBncZZ7+cXx344GH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QAFIhnf8nsFs2/J/DnN+Yn3n0Syku7ML3y4akPBK0dfo10N+d
	hIhi1A0CnLCeKD3aDZ2S6E4AAWri0m7tE4UAibDY8NIk1vEGoGIZApuwUGjnhSQquAk=
X-Gm-Gg: AZFdTZfz6JxQkmLTgNaDo5+Xv8psP3wxMGVCvFjU8fy+aYqheAZAb9QqqpNXnh/E4hT
	pacsRoUR8Dpb4ZMYZ6BZ7Dy+48OOYsiyYAscrxvjc0xF4DSHF5DxWY7FZ2A+pjNuDvV8WRoR5bs
	oFNmeTfwiJV50Tx/5DeK8HiqjGRO4XWcJmN6uk5T4bw4osggO/0hBidWXR7yl6K2MOn76AO2zJC
	1qqll3wE7rmKmDxZG567YpiVarz6Yfdp2/TdRF/aJ5ji7KrIG/VmO43Y6c12SUYv+kDmxLMjEPH
	NBl9ncyUh/it3HepJbwdUj0YEqZQFs3xX37fMA5EoPMBV90QUDGmYNbAvtVJl0JKi6K7HuUoBvs
	D4thNcHTG2k2q4fPvkghFmYs3pTsLtkbx48toBT5GHUILkVS62gvfwHdmJqnIU2BVPn8NCQOO8Q
	lCZxnJoyWxqsq/PW/zPJc62H5HbvW2OeS8m6/RCUh82TyzJsRGIjN90pdLR4KI+uB43Bj6i6knP
	9BGYnWlFS25mydMzBOdkZDTJoaoxSY//Sqe9d/HNUp78WIBQ7VZwLCFZlzTtFXwfxJWmQPCARMx
	Vu5MkFki/uBo+/hSGMWCCj0CrnD++hDnL1gKNyLba60u3Cn5P+AeD127zmQFfcjUYsnEuLWLonY
	uoHkJaXg=
X-Received: by 2002:a05:6102:2ad4:b0:7a7:196a:84ea with SMTP id ada2fe7eead31-7d744311a7fmr20975026137.34.1796064093365;
        Mon, 30 Nov 2026 10:41:33 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm299192426d6.7.2026.11.30.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:41:32 -0800 (PST)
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
Subject: Re: [PATCH 00/60] Private NUMA nodes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awcbCkFUNfBp3ANM@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <awMdeK8O-5mffg2m@yury>
 <179537469194.412063.13456998694958645706.b4-reply@b4>
 <awNavE8dAGr-amfQ@yury>
 <179542121527.412063.3452837736734095837.b4-reply@b4>
 <awcbCkFUNfBp3ANM@yury>
Date: Mon, 30 Nov 2026 13:41:30 -0500
Message-Id: <179606409008.412063.14078709203102662193.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-25 12:29 -0500, Yury Norov wrote:
> > 
> > Patch count is not what we want to be optimizing for here.
> > 
> > Your branch carries the same code (+3 lines net actually).
> 
> Line count is neither the metrics.
> 

Right, i'm pointing out it doesn't appreciably reduce complexity.

It's the same code just shuffled around.

> > It also broke get_mempolicy(MPOL_F_MEMS_ALLOWED) - it now returns
> > memoryless nodes even if the system doesn't have a private node.
> >
> > > The more important thing is that N_MEMORY and the proposed N_MEMORY_NOALLOC
> > > is a disjoint, contrary to N_MEMORY and N_MEMORY_COMMON.
> > 
> > The proposal here is not novel - version 5 was also disjoint:
> > https://lore.kernel.org/linux-mm/20260720193431.3841992-5-gourry@gourry.net/
> 
> Alright, this is the important piece of information, and it's not
> highlighted in the cover letter at all.
> 
> For the next iteration, please use the [PATCH v7] tag to highlight that
> there's some history and background for the current design.
>

I recently shifted my workflow to use b4 prep branches and didn't
realize it didn't pick up the versioning, this will get fixed.

> >    N_MEMORY and N_MEMORY_PRIVATE are mutually exclusive states.
> > 
> > I moved away from that because it changes the definition of N_MEMORY.
> > 
> > The subset model is easy to understand
> > 
> > N_MEMORY               - a node has memory
> >  -> N_HIGH_MEMORY      - subset of N_MEMORY
> >  -> N_NORMAL_MEMORY    - subset of N_MEMORY
> >  -> N_MEMORY_COMMON    - subset of N_MEMORY
> >  -> N_MEMORY_PRIVATE   - subset of N_MEMORY
> >                          (COMMON and PRIVATE partition N_MEMORY)
> >  -> N_MEMORY_<FEATURE> - subset of N_MEMORY
> >                          all N_MEMORY_COMMON
> > 			 some N_MEMORY_PRIVATE
> > 
> > It's additive. Users pick the set of nodes they want for their purpose
> > and don't have to cobble sets together or remember special helpers.
> > Users don't even need to know about private nodes most of the time
> > (mempolicy being the one major exception here).
> 
> Do you support private nodes for HIGH_MEMORY? 
>

no in-tree architecture supports NUMA=Y and HIGHMEM=y

> 
> Does it mean that COMMON and PRIVATE is disjoint in this model(s)?

Yes

> If so, the COMMON is excessive.

No.  COMMON is the set of nodes that don't include private.

i.e. the set of nodes services / walkers / etc should use by default
unless that service explicitely has been made to support private memory.

Without common, anywhere you touch N_MEMORY needs to explicitly exclude
N_MEMORY_PRIVATE.  Rather than make everyone know that, you have them
walk N_MEMORY_COMMON instead.

> 
> I didn't understand the N_MEMORY_<FEATURE> passage. Can you please
> elaborate on the 'all this, some that' part?
> 

consider COMPACTION

compaction.c walks N_MEMORY_COMMON by default after the first set of
conversions.  This means private memory is never touched by compaction.

Later we introduce N_MEMORY_COMPACTION and compaction.c walks
N_MEMORY_COMPACTION.

A private-memory node-owner then registers the node with compaction
support and compaction.c is allowed to walk / touch that node's memory
because the feature gets turned on.

COMMON nodes are automatically opted into every feature (because they're
common memory - the kernel manages the memory by default).


> If common and private is a disjoint, you need a single flag to cover
> both states. Or I miss something on it?
> 
> Also, it looks like the 'COMMON' memory is one that available to MM
> allocator and other API. Maybe N_MEMORY_MM then, if you still need the
> name?

N_MEMORY_(MEMORY_MANAGEMENT) lol

N_MEMORY_MANAGED but that's equally confusing. this can be adjusted
whenever in the series, since it's a big find/replace.  I'm not attached
to any specific name.

-- 
~Gregory

