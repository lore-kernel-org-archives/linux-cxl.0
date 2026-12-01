Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133193;
	b=F09UT9yBcj3a+kaOyS5dM2EgHjxcTtNzvytOQDuUDqdsCQkXEeVDuOvcsoNyX4z8xM2K
	 SCAd9LAz+drTG7/7NmFGH9KEOmjLRr+PKO59htaweGqsO/B8cB3SYIJ1bOw+LKjZwDumL
	 XwupZUdPCryNpKdkwCgd0bK0T1nfJ3OvfKdgp0S3/JzjCdpU3kDl1CwVd4x4qlagUkR53
	 sm5CaZ/n7MLyrJCly+FPFRLDWnnCnYetDXYTs66TuPS5eJ5o/mCL4bNvZ+6cu8JxZu2YL
	 MZJO4pBPgDIGnvP19HyJWxT2prt6OLNJaJHXZrSYqlpihh3yy4dmy1xBAB6f2w8PUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
	b=hh/p45raBHtxVYEHJ7WXgwe0aghGTa/AA5DhUbXkVKiKWE58TcxYMHNjaZCET2ZRYRor
	 CtP2t2VFPAVsPdjT3jaJpAUId9tX827d8CFTmkve/A3zo9SbJtkAdmRIa0mvb1KEZeqsw
	 7drzCLpCpclMCMeNwYdmEcBg13Vc+GohaskxDS8vQpvBB8Oxguhwc7ilBKVsxKt5FAzkP
	 HJqigcB6NIQcHrO4hARnubY1S8WlqD+ekC+Z9r16zzyRxQXy744d9XjCoSZoz+9DwOAmW
	 Bs55jHVxJEK1s1I8m6sI6nCFs+qU/q7ZI299s2FWSQKsragaRHSDILnFmPrr0avMd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=E5A5ex1U;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7476606A330
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 13:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7476606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=E5A5ex1U
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2d380f6aso125927771cf.2
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 05:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133192; x=1796737992; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=E5A5ex1UxWddHkhJSn/Ww7xLQ9ETDi+s4OGnpK9qx5dEQp439iKUJCJBvCiZKMaN6s
         w4cF9SBGbx2lzdLNOzt75D2t/4DLKeQPqRsgd9Yt8qzuLRh9ipsg0z3hPHMe9C13mL67
         DPzLMCZCyniqBAKnrbjl3IQhlcvfDD3w0/yx2AatAvbBcJquzKTL1k1JfOtNeqPfLwgl
         ftLyl1Lp7JjA0T2QbXcoEDEWNyRJ793Powd8mbmF85UQOkr/yaZlsxw5lTtkX1cdNyIl
         zFN+j9ysO/Zr7AVX1buFFX6xOpSilTVxB0Iw14En+H0Q6k6zoMu+VfEgt44itIul+ALW
         fk+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133192; x=1796737992;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=HeHFfCnJNTShWzLpITG4ulSru03iYFHsqLrGUaZCX6WqWjEsrpvjSduAPRRnhkCSr5
         hY+sNUnmErZ/CUnGwPxleixg7Z3H4IA/7UJfriAl95MqxSott5lCdqAKhEKhXG6BXYGm
         8lVEiGWj2atKlneob+y8djAj2bK1AENDWoIDejOmn7MyTTe2xk+adl3YfQkc1rtuGuKp
         SqPOkTOCmzdVaTq7DncaCqNmD4hP9ZWteNL5T+cPA0vT4NyppbnIJX37FbzSyaorkFd5
         DW7fleCySYvJG6eijTiELVp/SNAhCzeHVOtrchtZhLvTWO0PyfMpuf5t/02Dhp8r32dC
         fSmw==
X-Forwarded-Encrypted: i=1; AL+hErEQzOmQ6Wz+Bu7NbTyWRJOUS4O3AfPGfBBQWp/4njEAbIf21XKVmb0skt0aq1zHqhafIlNqeuq/bZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JrMZwwS9ZvhSVQGYIJSKtKwWYr4wbhia1+GhwqsF9YMDrwvJS
	sOyjljAl+9Ptsp/9c7oj7BjgvMW/wcH+51UHutzKcNkJilsjJlkMhpAEMT9uRZNXmWY=
X-Gm-Gg: AZFdTZf5bneUpBeVCIn8C/bPkeNuep4PxagwxUwvZK6SJ/tFJRDfECFko7g3tQ62ULV
	QxGqbuktoummenRZb4UNtbvJbmoNuWQXGo0VU9LUP4vLONXjHq/ipVlnNP2Hi9Os+gPuCv+Ap/Z
	eCpQmx765sM9ulOvbfy/N1TgWcqNF7N7PbyGbSAb4/xKourXyj1pUZPt0GwN7ksPCKSuSJyWZi/
	u7VPqQu9KNJGjivkYO1gJdLodAn0cBZ8JksDd1p/ctffWpjLzYQm5XB4DwBROY3u6y4U1tw6vTy
	Eus7HcRiP/bOvh6hg/Q1hgefQoQhqVBbdqr0AQO6Hl+tv/YXpUuFwxDSadsB4r0FeSBKtV3AadJ
	CBb08WL2Zygv7ibk1SoNlP/mrz5ugETXuzMn88uOJ69svQaeZKTv7KWJ7QrP4lb2kRpsTgd7R7m
	hG/KTDOEL/5q0fOSWLNI3D3temJdd2/p4WqrpehZdB0E2aVjUQEZ8fHtHd/6pc3K91q/49zopor
	owdhBUKMj8julD213hRKIHihr/pcJAyGTIGhMBlhNNYTCQnsCDy/ScUdnko8j0yLXQXDCIWhCeF
	EbJbroXogEDBg82XWBy+vbE6pkxx7uLCzmmPE7j9HsZDds2Tl99y1Z436er+ZecRuVSD40ob75P
	jhJJcYlpasrHFgzb1wfZ6EPkP7uOT
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr269923321cf.77.1796133171485;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm304792731cf.27.2026.12.01.05.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:52:48 -0500
Message-Id: <179613316879.412063.5173966058931866821.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

