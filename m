Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488404;
	b=m5pDaHKIEo7jE3SNjDkV39LnYLXWlW/COg7FrZs/zd5FANE344AyIJWlfWral58zS0om
	 KGK8eHpulQd9uVf2F9EtU1gTyl/sd7OGdLdSDXzN7GpMKrJIXxNVnVQESnMxwtPrbiJNE
	 /+0DkcKZsgtQtx1h/IMyueDbcUbLNBlRCWLtAw6rwsVHr/uOystRntazq3FIklFGaz9J3
	 GhOC+4jnRmMnHc3ag4RYfKkp7npXGmX8tBhl+qU18cdECOwhFHw6EukJO1U8hNIqTdOcZ
	 Ha29KvraMx2no6e9yrUk7kmOoy2IYNZfVj9TBlojbpdJNdqTu+ZpzSAuWWMpOEnfEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
	b=395QqvAato3CgNIqkPf5Pcd7fUSaIcsC9dYqaySjK5CjjluUasGBxQEDnYV2CaabAbwh
	 2khUQBLpiXj8nrhSceedafj1lqx1yMWxhJ57szO8Xnc5hiiD4IQWewW9tQlmTIMdmByyG
	 t4RsoerWrt3HhGE5KPTOj7nM2r1H1sGAxg+hD2gsF13D4NqUC2F+W1RuPEe+mju5DFwRC
	 5C92r/1HpDTPugdxHMRjzr2dKhOsyIIfmFvwqIr49qAC6+DVZWsvKd8EDz5AREWOZbASg
	 1LtS2sGZWlryvyJmABiRU7xBWvReHlx8JyQxZXI9U2nD1+cAzt/gxnV4a2mjpLDIs8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f24f0btM;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EC0606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f24f0btM
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55e6cf94434so4399181cf.3
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 22:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488403; x=1798093203; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=f24f0btMbYyEXA3x0l2s67vH9dJLPg5Gs8hlpI7JiIk3+6Z2/FGaGYKfoOv/Krra/s
         LVL8cJtzALlTLUFGId/SwpXZpQZUUopCHBOR7/kzfsFtZdobUqVTosw691RKCB6A60FM
         h1iUi2jTeZ38fTRguuFsjEDgFfFWTX9myjfRClBp2wrz+7xp2IOg2UUsagNoJM2L3yQU
         d2Sjeay/ct9uxskzozJHJ3q+ZkQyJpCCvvIF7jCP/UeoqVnGvG0ikZBGceN6+4L305+q
         ZQhX15fV49gfcqiwS11vmQI+/4V8AdYoJCMj6ZLDQxITtEiufIW5dXFLUwyOiONvK4Lo
         NFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488403; x=1798093203;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=BYRI7zeHedMM5UmcbPsBFaIkj/klJ4LDvLJH9QmT7/3T4OCwlmJvXwus/TBLOWO0Pz
         D4VPQX7fMaSgF5DbL6nuVIFb8ESn0QNmqLfGhWAurCEOBy6MWR2V6AIb011uQlMIcsVi
         A8bgJER2Q1E9XJDRPg5QhPDD/9jlnj1CKZxkvdUfKR4f5bPv3NSgtkegP3tdaISOGeL6
         Q3rpodB1pR9eSLvY1KIvEDPq72Ju9FHIr22XSmNjPVmvYAX6uSwo+FyWw0ISo+Y9Hyao
         XlhbisBgz0p802lEo8EpHC5HrKBeH+xlG71MbEp7Uyt3KDDv6WMX1PyFyDq48Z7lCboB
         XNaQ==
X-Forwarded-Encrypted: i=1; AL+hErFFZTMSXgg0ARK8uJysrVeplhx3cb6pwKFpYO+6gA5EMs68q+XyEhuQ/8DmUACTNMMQPg5SjncqklE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+yGbbMj6rtVnZ4JN/9RwPJSOqZBcblZdaRvfZcd5C/hm+V66y
	uDYOqltXWMnG8MWtuzJMcvHWb/4abYhx72E367DNycBF5/1x1o0RopVVAQ0y7T95UCw=
X-Gm-Gg: AZFdTZd+hf6Rna9uiMatN+Sx2T+h3ZCyUV4iB2M0q1cOMguN4tx7IfecRM/rovyaxS/
	Bv6YSpOxM5VBnAMZTTPGb5yL5Ict45L3AYiFkte28EC+9Ve+OkS3TX7LFjbJzXu/D7/9Lih5sm1
	e9bT5wqmDOX1Bo4I3Vm3HWln/aW9S//VaoCZIlU+WjKZllHVGjF5f+hWwRCnVURHFmkiVYOyIsV
	7pXGlUt+OLgLh7pqpyHnCxk1P/dmdEuNiAwQhBNnsoGvntd5enIHU/pnznGoFxHLFJVus8L+4wm
	fjJFAAx7tLSFHrUw3SDXKz/m9snNjhU6cFTtd7iyFW4LlwX9xcmQoQBfiYzHRcehTPNKtfG1njt
	5u1GkXz5LRnveooWEelURAgEz/M96NcPThlyCaiuLmMCRd5wj/SodFPDcV2g9C8h+iZjURewPFN
	B0OOpiiEqcmBMWV9jPfWaLoQ9IF3Xkltv14fjJbA7XelyCNtroiKMYgBGboRtMGb63PKWdc/0Yd
	bugL4zBtJMzCBkSH4dpPCm1WAPCLf7+PB9oCEAkogcd5juXptUsGEyOUNiSiP1CFsyYDzekggVg
	PVD4ll00wZgmE0SC+e0NzjGPPnNcl5QXZAphWIsPRQoKHugNZb4x8/8vxGLHAiVh3KW4zOfJgos
	ZC9Z0I64xG5uOPzVdt2j3mCm/mxc=
X-Received: by 2002:ac8:650d:0:b0:55e:e89:9ef3 with SMTP id d75a77b69052e-56050ae2883mr8413071cf.55.1797488402868;
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm36824626d6.16.2026.12.16.22.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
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
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:20:01 -0500
Message-Id: <179748840132.2329398.10969343167292660801.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When splitting a large file folio, __folio_freeze_split_file() drops the
> new folios beyond EOF from the page cache. As i_size_read() cannot nest
> inside the i_pages lock on 32-bit, it reads i_size early, before
> unmapping the folio, relying on the folio lock to serialize against
> truncation.
> 
> However, i_size can grow without the folio lock, and shmem maps large
> folios across EOF. Consequently, a task can grow a shmem file through
> ftruncate() and store beyond the old EOF through an existing mapping, or
> through a GUP pin, while we are splitting the folio. We then drop the
> written pages based on the stale i_size, losing data.
> 
> Let's fix it by reading i_size only after unmapping the folio and making
> sure that nobody else holds a reference, so nobody can write to the folio
> anymore. For that, we now freeze the folio before taking the i_pages lock,
> like we already do for anon folios.
> 
> This has low urgency, as it is hard to trigger in practice. But do CC
> stable as we can lose data.
> 
> Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

This did not seem hard to trigger, i reproduced it on the first
iteration of a (somewhat contrived) test purely in userland that
raced /sys/kernel/debug/split_huge_pages against ftruncate() on
a highly shared file.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
