Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248667;
	b=zFRlSTRwcKSvMP0W5xc4x/nLGMesgsnoqwiSDhVWIywPUXH+HgPhe/QqYOI5wnfzt6jR
	 6me4Kg06sR/HIvxuEa28ytEUhvNKLdAnK4Y0WePEKgRvnCQgm0BSP6cccgmnQdI4Qn5Fb
	 B6NYP4z7IuIN964gHO9Dt/vAQ6UCIk2rXzEjiw5om3Aj3uS/9eNMhHKzekLVhdblZ1qKK
	 OsXKPsgBF6/dJKL1ejir2STyEmkLUUFra0GhzU0JD+V6pzK7fAM4Swac+BTMqXLYVTW/5
	 1990fwCooCoClIWvwh2p1+PXdewmv/MuxDB9/t7cp3WN7KgH8s6DXmMp/0ItIHluccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
	b=awhfqW5dyykI88vdOZDLzHK6moX11D0eI0vUM0GMdjIq00rj0KHt7z5CP9blCJ0qnHdj
	 OmVlP4v7BXMtvTCmo9nbi0rsUlU5VhQl6wGGpgwI6huvCv/msBPuNFAjEgEGSIyqi9xo0
	 udt+QdqvTx5EzjZ7jzHAa99YwnXVEZ+6rFBKzGxDb1zc8ARuxknKHdabPrfjubbm8dA9K
	 h3bc2SPmqLMO6G/1WhbD51PVOzrIEFAtJphbcDieMkW5aQnnJHahV9A4RKGAqe89aArOK
	 ZZkrQ6U/nWpjNdQhDJDQ/9q8dMEak48QubEUTg1QhCEq3gP585kSrL5+nWdcY94czRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="IQTuT2x/";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDA2606A322
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 21:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IQTuT2x/
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55b8cd4e2abso137317991cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 13:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248666; x=1796853466; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=IQTuT2x/BXDDO5qJYgBQj9u/8CEJvkXPYzoUQx/3e56HkvDa3bbJpxrdWp+1kO8rMk
         CmJA7Ett001nzfYu+ZJSKAfEx+3ddMUwitCasIME6UEBj54a36JJiDYS8DK/NnacXOGd
         gpLawfmDU5a5vLw1bnDm4EYm92xdOrBOfUiGPZJyrOKazCz4pREKuuyXHYhnaF4TLflH
         vIGcNbaXOKLCvec7SphjiFJU4/knPYsFg/s+VZTKXQeY71hyf8nVDjQ08+6rHt5wq4s+
         reMcJ+Hu0OrfE+ZhdYvG74O27N/8h4mLVuyPZnm04NiNy2405g1Dv6JcrrcWzaEt9sA8
         ZYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248666; x=1796853466;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=MsU13v3FOF2e/3tFQxF9ndh/+PlRh5TMdRmErvvIkAPURvQjgJj05lYD7xIKHLyocq
         106m7l4HTb6wUy3nCJqgLZBQW3ZYHCWMUj8+tqF2dxuXnbXeJJcWL9Bf0vxoekpPtOk5
         VL19+DpueF9hJcoe0xLLTbf3POYf39DxnARs63FNwTXn7uQYYAMdzZ9syfAbjcAGW24T
         XSoMIYiziaYfO4HuwiGeiGA7JAvWeS1sBAdPSzP249UXCBRwUmA5DcledrMFpJD0U9MP
         NgBBt5GGmf7J0Kx8/GR/RIySrnHN1jyfkv3A09gPzio2L682yjnCCpWQVLsVUHSdm9nl
         bI0w==
X-Forwarded-Encrypted: i=1; AL+hErHuj58OpYUUs6Kyn6sxnefLZG+xx5kZ5WnRNbvFSjSU3Tn8Kve4qdlDxbgI2ZhjfuZQzoxA601LPkk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u9AGSdL2AwZXQAQmPipsUt4K5gO3REUbCz6pHR5QtIC3RIG4m
	fqirGyKDz01yi/B59c6uDNB3O1O4d5sVn4asMdcP92XdLtkoJt7jJKXQcj2GJqANVa8=
X-Gm-Gg: AZFdTZdXuxyds53rXQbuJeROJULCAjlW7CTd9iNaT/Hbf/YNHU3CviAxm5Mk5cgxgpb
	ppWXCb3tnxsaSuaZbZ6gyOyJ3TqV7MkvxeqIFOU5XITOUOcK5wzayFzz8Q1lU+ZDX83eeMM1yjx
	wv3+Dd5cCWgR76bX4c4dd9C3WBjhHkz6zvNHWD9EfRvq/JFQZpIKO1z/mHIqPZP8EFnlhZKeuV8
	x194VUabLBNNsiZctd3D3XLrkvusIShiwF2rAdOu4EFd+XqtvOJxTMb2YFI35evSTP/loMmuhJ1
	3AxOB6+Xhy62Ob0S1c6oIORaunMJct8PI+XUrqaJdXiWtlVUSYL8n8oWO+kpnT+xGdzfo9J26xG
	E0WJqlms7AltDTqiNo3qalpn7mKGu7AV2r5QBjdUOLscfsAK4q/gHsHcgr4RJlXut4otVxBJiIV
	5z92WKLh15KWYRNKDAR2+PA3f66f3qVjr9krrRTg2mJxzsGtUozepgAc8VS0AdnoKEia9ncJEMQ
	2VUO1532W3CFEZnQHPgINhcY7lMrLQs0VTkcbxzv82vCVAXe+BoMwD7+SmiwkWlwmvWftOM/6zW
	bHJ1Frz93sDxcLc+U8KHVUFyAuQOXzGxmxqujgP19MBh7F0gqhvL8BFAuPRX/ulcI1sZuyjCXS9
	OZJCuVA0=
X-Received: by 2002:a05:620a:1310:b0:949:7270:b96 with SMTP id af79cd13be357-949ba9a3d0cmr7322744785a.36.1796248666041;
        Wed, 02 Dec 2026 13:57:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2178783285a.31.2026.12.02.13.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:57:45 -0800 (PST)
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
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
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:57:43 -0500
Message-Id: <179624866372.2841792.16383095983733005960.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I couldn't reproduce the actual hang, but I did reproduce the
bad condition that can lead to it.  Seems pretty difficult to
hit unless you're really trying.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

