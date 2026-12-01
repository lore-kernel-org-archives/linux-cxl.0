Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132839;
	b=zbyr6UflHF2mCOmjTo3F4yZ7BYL4brtU5Rho28Y8bnlrpD2en/yrJTatO9cvRhtPHtnP
	 qX2+JdWZnEIsPiwCxcz497+vxouvs79FCcym6JgKM+ns2v4x/rxKbHa3rrzXEiPvlEap5
	 QfckB0O/J/jT9GTFYYvv9oaFJkdMIElpdfqah+e94QljwWf72UnTRyfh+j/bsAgOEkbgi
	 /UGZ7uswm96/dGMoAZPvPcBZ0fDKkorXZTkBTBqVYeP7OLyvbP2X4d1Bgm4SS1vgijiRH
	 0IL3pqTWfXHmCNq+la4NTC8NgzIgUQbO1dw8kPgwW6Qc8SNiPqii1cLJQ4/gRe/7fAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
	b=cnVyPWmwf1r57J+R2XNYTD6gzfVEa8C8F7keCpxedupfgtNcjEkgzQwgSpD9r784Zp2u
	 18SAhebn7DJxFCRWCu/KNc61FxGp5lJUnbIrHdyM9rlIKTnEa/vKMxBrcAW33y7HWi7hu
	 u9pvcXQHmRrush69B8xfFgHKh9WrWgKWeuSVSCKtGuqsmKcHs61oE46qXSdbgg8ctzOaz
	 9FVWTPD2RaZuBsGnxcJDQqfvhMIB/L7o1xNtSi5wlCac2scTbH/LpPuH6K8irgRlsux4X
	 v1GI7v+0SAv6XUq5qB8mzbezXGl0jOWb55JgQuFvlXRpkIhzZZLOGCIv84FvPvDnYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=YtUw3fzD;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF540606A325
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 13:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF540606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=YtUw3fzD
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c5b6584ceso85963101cf.2
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 05:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132837; x=1796737637; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=YtUw3fzD45rbq4Jt9ROeKTJZCSpYpTaB5mNfsfW1gUCUxTPaWJf8h9EN39WdPCmxVa
         sA2a0cbN/lGIF23vTSUAv/Iv2QTtgwW+IKx0PJJGZnVNywAWOvlcyWH9FKT5pZ8Q3a9J
         BKXi5f+DEA4bc08GwYJ6t5Zss2f31HbOGpL3wOnIMppTsojgpYrn2X1lRIavPrAMZayy
         0f1OyC2ajfbKtrqUGXEZvmJXK0YHyXEMKRJNqk/Vdn6lYDEyCw7Rhc4pGvTDQWR0vKQ5
         9QnZAMYSaQG0aFEKzVk0Fh9PbMMj8z1cYBB3eu4Wl3VvVB3jIlknnBI6zeojC6vXurPS
         IhiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132837; x=1796737637;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=cxgCNsNp1kespV+5Y9Ru1+BmhAjpLOA2Fn4pgeEMsksIZk9bZP/rl4tS+JpFcBrYh1
         JQ8eDY3yH5axGyQ4hawWRG9u0DhKsk+PH6r78b9Sg5K0R3B3VXXg7gR33KIfCmuaioPT
         QotBABNgwkc7gZMFAUZnkYBHn+iuvGXL/dgqK/TXFpG4W9V5rWPcaxs538JUrRlxiC/Z
         0G/nlhZC3WsvsQ18s5YLtQYPRxi1QHw+1Gmw3ub6nb7GxrPvgoajZooSTpzOTnwUrh2z
         cduTWRDqDu4IW6XOZvN4pS8PhCgXs0kmwFkI7IfIaHOzpBE9oZGjzz0PkBhyIjoUOSbn
         o3Ig==
X-Forwarded-Encrypted: i=1; AL+hErFD5ADx0g0HPY4oExoZda3tDHFxAiowwM4/KlvLUyf4u4IfE3tYGEnoXermdF327qP3VKsHMQFQ5Go=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BlaBNOHRW3D3GqD1D0+U4l5uNlEjSehvOle/BGuWpnrC58SWu
	2yXmc5lYiio1os61979ckcSJGxcMozqGZv7Q48Wk4E5dzmeJZ3xg4PC7IdbhpiyuWcA=
X-Gm-Gg: AZFdTZcBVe1QJVtURYijZtOVKEtexKGjmO0+6Y82Fe91ZToZCPfZzrIEjrDl0necaug
	vx9Wh8p/fpq95IjGuMzSoRudxZlev6Bt0jf1JCQ0ADy4VEBILnM3Gjef0fWC7rPlvJCq7PM3PJb
	vXh5hlP65p65p6WvsvorY6LrqJF1X03lPZWsWzgt9WlPHwdG+vFTqIdeJwJYQgWgJdnALi2k3xp
	217AEG+U8VriJHRLR99PN7s0JFpdIsUacJTPRW98yR+2sj6xLasxnzc3hXJX4fJXmD7kuX5i5iQ
	cSdnWdkq4Ip5V5Az/htLBzojsCRODXfsl1JQMy8s5ObTRw7SNhtWJFsRge3EsoVmnsTSY6oL2zk
	I7GxycFlg3mSzWPhvHrqED5DsOq6uwIX+2whMPXnAog2odLLoVEAGxngEGTpZDNdaafW+hjxAhh
	jstiQ6MdxwXZ4NAxyEz7T7l/rjhql9LSw3F40of0+UwjcuGvzeo1F/aFcxbR5nyFsuAv9XfZeeQ
	MJro0fm4E41QuXcieZ8wPvL6hjA23iZ/uSz+2MaOsPrwKTqgHPTmFcGeBQNtplschNfU2nmXo3w
	/5qgDjueQ1+4GLytBtBIuaCD0uOGKb98c8pHCADMZdCnv9Qj6sp6cArUWURSW+t6KH6tOjXinn1
	AMC2aB+A=
X-Received: by 2002:a05:620a:2310:20b0:94a:ffb:6efe with SMTP id af79cd13be357-94a0ffb70bcmr2642499985a.65.1796132837357;
        Tue, 01 Dec 2026 05:47:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2842980885a.10.2026.12.01.05.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:47:16 -0800 (PST)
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
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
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
In-Reply-To: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:47:14 -0500
Message-Id: <179613283474.412063.4571680469394441258.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

