Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078519;
	b=LAUQ3l4O4a6kQ4sMZXoWZJF/lTSWdOwmiSnpHpUA00gXOjrSu9WU47bIvKpesU7BHEkD
	 Neanu/Y9UzfSnv6DaoPA23X9fGix35UVg9RgxI6esPAg6PEVkjI8SJsTDqth7rT4BoI3f
	 n6os6Ssv1kUOyHL/kTepa20yc7ImqrmfNIJyBsFzoTzglcmK981V5LmbCyMtAtLo9crdo
	 iBTDM2bwrH4ForMTBK0uUCzWSbteNtcI/eZVwIcgTeeBWVczM87X0cDSyzZVR192V1Bzw
	 Xrg0YLKS7DAjEzgmexEyyBMoN/u1hEJb2s3R5j/du4+rtt/RMCkmm4auzuEmbp4smMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
	b=y4luRri0dtQXf9kpFRoN7vtfCK9fHWAl6fl64kuIRnkwBf2fxQeRYlXfK4mz3n98H5TB
	 J5MVrKWZ6KtwgIJWZM5gKnB5KgwUrjfhc8oOS7JNsWazRzTX8RXtvNuuMA1Idm/3Pfq+I
	 sGzvGekoa0rnjpUPy6ED8AeE6s4O/YMqZjyo7zYUKpEkPnCeajkVgXFlFoeVgQxu/1YhB
	 aalf+FztXCVPd9L7MRlw3apnKxYBuMSLyh+Hl+8nyflIXOgzOlRxZ5pdx+DLln6V+DdBk
	 8LZZBMPHq8CHqngsbr65AoWweBNaQ8LQ7wDJpgxn0yFmHjCaK8ZhEGZJEhxw/GuYPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=W84Yp4vy;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D1D606A329
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 22:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D1D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=W84Yp4vy
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949657a20d7so989587585a.1
        for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078518; x=1796683318; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=W84Yp4vye86SFhU6H/Vf4is25k9K+x5C1srqJFn4NnfJtVtLC3PP5qL8ibM9H2x5hp
         uCzJBgYQe70GN+dDVBOSoBNyFLDQ3hNX653Tszy2WwZG8erP+E0INMQBM1tGqY/+Fjnl
         IYzI9xl+vk/zZD2uKNLn4CYgbVBXYrm2PltieXevE29lPS74MlmZ9HacYdC7m1Y0ba5C
         6Fg2S3iU2k0YqhvE4/5CC3J96i9nJAy/za378EVIckAN0XLRLq7LT8sCUMaGnDH+UUII
         wD4/mxsZyvTHgH7NV4AVzSi8zqpbM/9rtWPy5A/i//T3QsoDSHLhY2yAA+j/Njs/jyiO
         HgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078518; x=1796683318;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=MxZXckev3NcEl6kRNKioS22XkK1uVqn4yyBc8WoDt31Z8BC0C3FgYxYQFqem4yrMhQ
         nz7BUcrxpU/LKSI7g3APyFAn7uPotq15JStqe9REg0nbNgrtd/LCibHEcmccWi2D+fIG
         BQzq5E9qagN5ZXrOzH6rYPAAQWWLg0W5Vo4CtYA3FpYL1kvFoxULxQn59yyvKiFFYgqz
         5Xr46qmY/0zzERky2hecBUOMzRfzDEgASCMQQwjlFXavYlMz+jmmHiGRpUFJif1OLjaU
         etLdGv9b5Z9gfE/zDAtPLmK27ZTIU+a9qXIt8r43WC10BN25OaRGlZ000c98GFWUv8M/
         w/8A==
X-Forwarded-Encrypted: i=1; AL+hErE1PTRwbRGQaCl+f4BC5ZxxG/E1F2uhRSdKpeIKo+io9TutYEjpwaGIVIhrsSS117u4WNwzA29rGqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oo/rFGT/eyahr5U9r2J6IjNGpRpPzFl3eBY7tFga7XbfYFiqS
	RkQuYEjbNqPdhrlaVdlWWKoDLAdoZH+lAreVo/JoJzzNpn3kAneQiXtYmf19/jtoXDc=
X-Gm-Gg: AZFdTZdwwgjVX0SlbHn5W+cRS1ttZkVhe605CvhgajPU6/QUZWLoOirxRGLWB/Zo2VS
	4Gk9iYYh5vWCritLIbmcD6edrrj5k4aVMDk2q6f1mMti/QeXmTHtP/nE05M8vxy5yLMrIVGr3P7
	ok5E70OZKhq+jlEgGqryWh9GxwI9oqytceiYGdB9IUfvPulTKZnl0M1FFoR7GCOiHTmvW6lKj4S
	uH/KruhvLliOWITP66w3CP8WmFALsdj4D+j2aFNBHhPp9SqjPcZACTPewQIXFvTkbJ2yJEFdLNJ
	2qViL6Yk4jNCeT1uvP+/sCbS17IjQhtjC2+U06vsdmjmOrrbAHBvkhe9AEuFXUK6YradsgnCl2a
	WYELSyVwH9Vefmi/Zp8VoACMSPZctou/0Dh1aI5MNBOMblOjXJPQ17+3KqEehPXkA2dGTQbVSJ0
	O9PXfOrGE7WQud7ATdRGfB/FBUtWWersM14Mm3p69IEEbbhQ7bYlbk38EfFG2jfWM/f1y7RSbNa
	WCZwvZO7FqT3GQ3bshNT+kPAAkQVyjTPKu+eKdkYo0n12wSZHmQyv+ZFR20sYk2wuZBXLfXPR5Q
	gdl6dOCKN4iYlJs8JMW37Va7X7ZiCg6y+2a+yBvdSMe9GGD8n08G8OaXM3NXqEj5uJC4hw1xLFE
	YXXpMZMgDOaXJsfyPWCqu+nMImKMN
X-Received: by 2002:a05:620a:27ce:b0:949:9388:41db with SMTP id af79cd13be357-949ba9f1bcbmr6728232885a.58.1796078517821;
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2422051385a.20.2026.11.30.14.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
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
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:41:55 -0500
Message-Id: <179607851565.412063.2683253406086915180.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the wrong seal reporting and that previously successful
operations now fail with EPERM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

