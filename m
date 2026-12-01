Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133283;
	b=ASNjTq3xVIPsRlBFsWsNFZTlsWLbOJ5B65kP/zZ4bvq+L38W0+FsqO2iy8ysoh8pESlA
	 UnLJTxnCZitgvofT67gkYZcZgpIl0vCmBmxxLY0Yx2SExr5+UcAxYIhavfYycLrjPPWik
	 95hNF917MVvmBMGSNK3LPK6BvY+8MPztOlUjQjM0ejeIHne/d62Ukhp4z9wYAiXZ+46Ay
	 zfA50q84UdI8tatU5QFG1ltMsYA7TTZE20N3exJpHmSjcBfo1VEJCNTq4vbMkM0if3PNq
	 HTttDZyYQJWzOQccTMn6w3i8J0lUiPVCRk8RuHzSfalkiHaBR9I46Y1OUpE/4yRLEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
	b=AL8OQseW9mNyR2oBHnuT6JBI4ksMKV+CJqqsHPvmPUElRaYQBwKE4/U4jky5ti8uVat4
	 YP3Lj5hUEyCJFrGtH3GavzAWxUTDOxpnIfXG9dlQYc/r0m0DizqJqi5iKHcjN6RfVoEtu
	 rYDcCfRcKZZHh/rjc4XcPlbyoqhfJKp01453B8HyBG5B+hp0UGcqYQ4+CFPUaQHRJnFAu
	 leOuMeths/xTgt5OcYCz+ur3+/cF1w3Egdv2eMzBLDHcgV4U28JVSak53uznQvpeGykgU
	 dm3e+1CkPkjQfJ11pxXUVZb+8VMG+2O4EHo/UHnGEoHwzyVHwXnz+eP0QZc/HfJtNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="TqNjC6/s";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C628B606A320
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 13:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C628B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TqNjC6/s
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f20c3aaa5so969041285a.2
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 05:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133282; x=1796738082; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=TqNjC6/sCwk/fdihcUL7tbncrX/Xn5hcCphC2g7V5yVKii6ZDxC+aXd5onwnDDLSpS
         yEwnN56n0gCw+xzzIB4RnderwY+631myHPZDFy3wh83qP1LESSXqDcvhhXQ4xnwn2T63
         upmUN7zWhZQqJhiLt/JxjHuyUbMoM/FLlWBulTC3VBduJbneh3d1qyM+w/hXAP7e23UU
         /aucHaQSwFW2r/K1zM9VF7FhfxSJH52wmB7fA8/oT5pIw1CZ7HWIKI7CF6SKScs+oUq4
         Mldxlf9iYUgmV5ri+kzeg+5xb9N86o2uHgeNArQe/zqQcOADXFznoXSelj6/6yxrl5f5
         /tUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133282; x=1796738082;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=2V8L13GISII0kGfv/hO/o1KCrJWKvMPlxPX+kXSZBjIAQp98rOHooDz2HJmM+nb3eO
         cJ8M/tnw+cfTTcmaaTzgB7Mw7D3EHAvT5mLpWFkclDICnzwO0NLUGAM+El4pD17lowDO
         Mf44E9m7rjzyQ6tDudXOOXc+71WLAIvndQXN9sPy9N5H0c0BE/wnAbjaPstoksvEKbV0
         C/m5UuP1uCNw1k9Xjzd0FZ/grRczNXm3FbUJQByZNcHg2M5s9zB94IO7c9vGGMP3yr9g
         L8R7kNDSSeai2DeeAdu7BvlVjWm5303LTRmr9kuDDv1zgEkF0KWbRU2Hc9yONfFyBtyz
         W24g==
X-Forwarded-Encrypted: i=1; AL+hErECFJNFEELUUngcxVNKQZ6h2NRKAhIwKw+XrOohxyFkM/Z2Y6H91fJzGCL7F2myhNiTht6ca7KAFMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vx3PvkwNGZDu22+s0qDilpa5oIaOcxwkMuSBaip3X+++3Sy8d
	dcFCTohG3yHaBetouDSe1YHAELBLgjmz3kTz0kWsC4AixbuqXz2H0AxEY03ExTZFtQ8=
X-Gm-Gg: AZFdTZdHZjhk8LXucVr2PIZEbdTtnQPs9RthNVmhVMlpErUN1LRcPpekQDW2e5rii81
	9/ugo8nVqhsOkSaHChAje5YWwqLgqSEFuMRdfrdmOcRD7MEN5rxfMX+IvPplsRdP6AnRCK+wY1/
	sj1hI5oZjrg3K0a50lSNRGZ28sNkMpZpgna0zRDA4DLCrdKecWTp2pZbdiTeaPMBxIfbI3ZbFCW
	DPPc5lozec2cAIDeDqDG0K4rUtXMsstKMMO9YMdLAmIPISUbz/BK3HOJFsJpAlBE1nh/guYR+tW
	ifnPflNDefUacdyl46M2faQ/tIQabiMDqyPRt6rCmfqiRzKdiA47+eVqA2IwL8rgydPo9SW5zOm
	hKJjmlPTta6tvhpSTAVB6ucZiO1N2frZTaj0EbxbfZXsccsDxQLD+Xum3JD6QvWI6SUCtVaRpPn
	h9wYncbTcXytXDTV5uwkq2yfJomGX0nGhYfQU05Ffpd/KQ74EoZsKRj+xNy/iusuWwdoCcbuL+f
	YvaBw4oYn4JO1Djqtxz7/Che7NyditIcFLKmasni+iQHSBTHtzjjzVE7yiZLsrte1MuEeyqsLQ0
	IuK0kLo+zH8nnwKMwRBe5620+B37xrRYPw1A4HToNTowhoDWTSXvGPTdEkk81VwJNUJJ6RdvPoW
	11tWwOro=
X-Received: by 2002:a05:620a:4591:b0:93e:5060:f929 with SMTP id af79cd13be357-949ba9b64d9mr6709455385a.19.1796133281824;
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm2840947585a.41.2026.12.01.05.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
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
Subject: Re: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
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
In-Reply-To: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:54:39 -0500
Message-Id: <179613327963.412063.14270849401121185844.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, test_hmm copies the folio content using copy_highpage(), and
> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
> reads the folio through the directmap.
> 
> Note that migrate_vma_pages() refuses to migrate file folios to device
> memory, but only after the driver already copied the folio content.
> 
> Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
> just like GUP refuses them.
> 
> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

tested with test_hmm.c and produced an Oops - enoent after the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

