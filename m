Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061961;
	b=GzqfhBd+TDiT+GxdwdQjtejc8Cy7aeeRoY/ZUPKs0Wvc5yhCRlXUsGuVcg8xxZny5Vnt
	 3teNyurUFm0WQqyhOoXaC9WnkAzM7Z0gXTpWh1tplYl+lVdCIUU2e7ry+TI66FRwY0eJP
	 ETCvMQ3gyIGC69pEXaxV3E8VRQZ18lvY1cL2WD1Q8cWsvqwrCA8Y4dMoX3SyenJismRe1
	 PSa1+d1TfKPZGB+WI7oMcwTI7Fqv5MrSHn8ZpR7OAc7nYvDppD84+GD7nz8WAgyU0bDsE
	 D1kX7FMMJ3C5owK6Zg7JPzji07S3EqmwEwu56GRt3mTAiayAbpanF10UKsKce+qBujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
	b=HBUnF0JkAoa82207rS1TgtaWBhc4dVrm79zJzof9kL16F8yTXuU7Vn+uLSmC7pptiweY
	 6iNWGShxbzeB7ek3JRkq2p81hseLJGndUxulHfz32IauL8IrRLsRyTxM3A8ySwcPmqQez
	 j4MC7NuU7rcWZR+KRi6jBN55D4otR1+NaEx7KE9Emy68W6IwIZlsIynb+b4cWG6yZK7l7
	 CBlK5etuhAbIZDX3adujIRBhnnqoueDq4AGdgWypxaelz6Yio2a+kIbHzXQlumozHttH3
	 AxlAaJH5LH2NAVegit5FHPC9x3TfrpGhTPKc2cvrq2ME6zSV8hR7R+KrVzUp2I1v7qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AA7S9uJ0;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40093606A32F
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40093606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AA7S9uJ0
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5365d725440so95402021cf.0
        for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796061960; x=1796666760; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=AA7S9uJ0QXkv2+Pq2FYNTrMX5gZNTms4mZ7e+eR6drZgV85XCQ14UEg2a3l5//ZfN7
         FfFjKYbiqGwE7TFxH05N7eX7hH7JTzh8b2GwIXz9tTTHpmoEAhM2X0esdDoK8pI7p0qv
         aZewK/NNuKyiaSRxfCf3yYXyjWdrBGhHjcusazT7m535Mhc8jYmHbhDLFnPo/BO5aAjt
         F0dvHcprkIGUwk9SyjjRB/9ifb4SW1C5broCawd6lLhBfCf8XXee895UULhquEFc1veI
         yC9AA1JlnF4OsUJVHzioNV0PGiZasrXWKcwyH8B0MdHjK6DEclUUU63MCOJLSHVLt+34
         6lHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061960; x=1796666760;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=YoND8dWJEYain+A30c5X1krs9jGf+i65v+fsS5eNqKcgnqTQ+T80fRZNACve8Ghi5R
         wRloZUjspmz1rL41GjviptdOSaEEim9LV58vrprnHDa92SkFIcIF4YX6CAFVZvybImU7
         sxvPRynm6XGTMwrIKq9lmWFi2PofbgiPz0/AkiUloUaS9wrv7l0n5XHKjTUELIDCFEHO
         38uMj97qx/0szNsnN0wsQXt5R/LeRsPE1UUgl74NSf3IYJCIYwjrPl02P9kYiqu89nNK
         At7SyF1xN553FnpZCGd8BBEc2O91GWA5rMFhznbbn2k6qDgzVefdaxRU0x8PocX3e7VE
         9L4g==
X-Forwarded-Encrypted: i=1; AL+hErFr7/OT9r0tJbzGGzP9HEAFMrNogIWDsK71qoc++SUcM/3qzMLCIu/077VsGTSVvzAZF3rBbybiVrs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1EYVzpMuEpV70JioR0aKRU04fNlcy5uE1dRtscfqXl7s886C8
	Erl5fUj9nlSpAYJJVHdc+Fw8NFf5RrVdX3l0NWex27dOJjLknMzLdbNAB6zKdyDVajw=
X-Gm-Gg: AZFdTZegmvu09mPON9Vwgm+2XpkWl+TmRhEow1x7VIDWJKhEMIHw36YYvFqLa/0WNpo
	QuzGG5lmqp8gsUJ/yYhnuiWWt2CVgeE826NBFTPDWJ7HwE/+mSnznGbJ/gynRD6BjtgY+KnssAD
	ndh9NLZnEJXG1+9LGenGRJhnpNXYz/tTid08Ofl5bhw/ewy6BufIA9tsYVu5bkif289raG8tZWd
	8p/BycNC6eZNdh7OTpfib+xdJxIVEwP4LkKUhcwwo42X5cVmRrGYqvz9qDqMowLCjW19nJwuWjO
	vyguY5UIcxlqw53/7Xi5C0Eta6kf1n7iJSrfYxaim1U+i2Gf/jaVDOkFuewOl+Kq1yft1SJf95E
	ts5RiaFo+y/htP13zAXcz6ZvrXe86BK79M1VEP0Au86RrPk+9B3pf2VQryDieNcc95yJdnIk8nZ
	+cblows4LfMR0kTXCw3zS8Frl7yXKSRPLrA3VRUIwo0IlFanwngpnZtX4eb5MtIvx5gOlUq76C/
	xDZGQh64yrWSmpOofAGD4KRtOWc3aQ/7AKEI5FqqVHnqyMlgzLbbVcDiYGulrRh11lKZCPaxMY1
	KhgbHka/WEqa4qUMZli260om0MP5fNs7OLNcRSEt7zVWPnNACsYRM2B/GxdQx0Hd5tErB/+NsVG
	R0BtlTBI=
X-Received: by 2002:ac8:5f90:0:b0:536:65b5:744b with SMTP id d75a77b69052e-55d76ad1899mr701612961cf.63.1796061959965;
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbeae112bsm135845151cf.8.2026.11.30.10.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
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
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:05:56 -0500
Message-Id: <179606195672.412063.17561164874502119.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

