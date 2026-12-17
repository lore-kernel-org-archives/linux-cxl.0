Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504990;
	b=n3oeE3G98ctLvG3JX9r/dZGGg2D4MZqwygg28oes57rgTz3s2zBfXpJpPNfQjknOmuw2
	 CK7Uz2jzFmEvEijMfLAcvOk7N0ySgOVLF+uKHvOnVxW2qDiAVBeIYmj2uFCAajlBM5cXz
	 kn94sMJbxYgKyLEFf3l/BWi7zum9pTuRU40IfVVO7zxymoaq9dx9cUL92SDP9v1yNWgKF
	 hDqmwhyE8U/0Xp3ZZOMDjtkYO3k4N+OILmcZ++15U5yRDXTCOe0EaAVLS/Fi+cOt4VNQ7
	 NCU9tun28qY3COp97aPMFlmjY+fRJ6JOsMEz8717vioN3UTj1lzE/B7lVDYi2OaPxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
	b=d9rrEJJpsJt7khD1z7wWWnXs7hBLbdcmNycOpKya+BGBWgSSg3e5V9WHb6/EpLLPN8R2
	 CVBhO0WaeptfH8H9YAvRXdGqovCZZlgbrDQp8SElhbnSRXm4snTtGWABdRCB+9yRJvKSc
	 nEv2GyMXX1m7Z661nA/pDj2ldHC+CEqvqpKuMp/5Sug85jlnqvz0NqeYfwZbL+KbViQpt
	 MxVY8gByTWrwhu09SutuFmLlHeowT6vPDftPeilNF/GvCuBDE5VKYrCNZaHCS5VIF0NWP
	 j898M1hvLExyAaWRuhth/F5JAdCnJbfvhh9whEBsh4/c4IdS6KQNm3sJEqXQ4HrFWvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQbsUe2J;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B9C606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQbsUe2J
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92134c4592dso5523556d6.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 02:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504989; x=1798109789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
        b=aQbsUe2J73Dm2RO78N5wD32jE3Zcgfo9iHhHaj3uFP5q/tg/j8h+JSyaOT/yXZU6UY
         nQ5vJOrhEwQM5gOiYVT/pMW8ITktyKKiKEW5PZdlhgiMedlBdBjFDgJP0RATOWQi1yAu
         bvMSyranwnmPAoXF1yQItQH1BIgxQyDwM5KtGYAdbOQ+nJgkYLGq7vVJdia9W5oACAAj
         WuqDIw5Fu0iq0LwwjNyskUr/Z0Tclex6s7P05C+U0aVlS2wOcv3opUzekKRkgLfHo9Dd
         Gc4vqBJGhwnH/JOj7pobicswfAXImn6r3KNVGsHL4Z4R40AGnegsJk09OYGmGdAHvPHs
         eGZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504989; x=1798109789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
        b=T/vfQV7x2CTpHM179u7Udy6OHhqqgjQ9DeWS5AF6GQ7SrAAl3IL1PKZzQZ6jBzw9dX
         AfvqoCbdjUxCFfXs98Ag0TXPJ/ivSSWeQqv8/pETg2VkdyzIU8dSf6E98msxfG3u4UVi
         Tfxqu5ZKQxIi1Fto5BSoYMAGLNgJaB7q5ctHhsND3me8X2nj8kt1DjfRVtyWOap3Do3U
         kvCoW2pH516PzJAWX5ZMD4/GYi1aYHtGObLJlJjnz+Eu1OxBeP/7Zskz6L4NowokQJZ8
         aws4XzNFv5nqt9j+Gn9ukpjW5umcECfseh72tbRNA5FOg5YHo0+zgZ24waV+nwYRjqfi
         z1iQ==
X-Forwarded-Encrypted: i=1; AL+hErHrZADoN0Oh6WC+vUaNRxfz49omv1AGNLFW91cCeq3uChrcsLnegsDLw6S2JNBCRgsIkBWU8qE9w6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE12b6X5QCXeC6JQ4TRqvEKK2Hk7eNBI/RXDCLyL/goKOHHQC0m
	I1sYkKeFedCvHh4hjkwp200u5zHvk9380/lR+xR2dPEVr+VXlKTJ3ZdV
X-Gm-Gg: AZFdTZdCdKJ8n/gMtbWnWj1I7EbO7Kss1SSd3+0bMWt0EkUpnsW3brQuVKpNiNyBza0
	q2WOXwqkoerx1m0r2SUESRM2cg7syUu2hONaVe/s04yhFKVAsn3QGJ7NYuWl18waYpdxz9mFXv/
	I8EYIKsEFsAXMcjOXJLZZ4kZjsfQTb8IHkmWTWZjVaWWOH0VwyDv3KTe+kmZh2cQAf2wjWax5h4
	qupP3cCL2oohgfvBVxSSyVFSH5uiBz5VXI4PHCNWNBw9gnSTSAWCE2m2/0PP/D0U3H2dbOjlYe6
	9ixABGCWctTX+1HrjnqNmMLbXBqLET4EU7d/nA095ARbK4Kw+5ZiQ7kxjmwAQcmP7yZcbA6WWN2
	xyjBqrj9ebJBvieQ+NkwPZg1WqTCu1Tibi4hTjR6dYiNMon6ul9Za/PeECB5K7CqxEfinPBmija
	Rwu9XKFB32O/+LdeoEXO6crWydfekwykBRbzHYMGW8y1IId/75KhG1PY5Ax/0VLtzlnj3d8qLTm
	PH7SVLeU5u2J8p9YitBAfCKkxcwWRnN0sit6J+J28UeBVOJ88ALD7K48APS4Wa/IqPVXkyhG1qm
	KTpwiYxbJ8cPZw1+PSImw7xlLuJGldZpfDxaoTHBfscLd44PQcV9iEVDEi9Rb3FixS2e+vwUZzJ
	Uv7aUUTy9kuAcxY3IYi+6ARrbhJ0=
X-Received: by 2002:a05:6214:1c45:b0:921:7897:493f with SMTP id 6a1803df08f44-92453347810mr27021186d6.20.1797504988812;
        Thu, 17 Dec 2026 02:56:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm41777566d6.15.2026.12.17.02.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:28 -0800 (PST)
Date: Thu, 17 Dec 2026 02:56:27 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
Message-ID: <20261217105606.500509-7-joshua.hahnjy@gmail.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:26PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
> for read using mmap_read_trylock(). With a writer waiting for the
> mmap_lock, mmap_read_trylock() fails.
> 
> However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
> for write using mmap_write_lock(), so killing the OOM victim does not
> stop such a wait. Consequently, if an OOM victim waits there while
> another thread holds the mmap_lock for read, the OOM reaper fails to
> grab the mmap_lock, and eventually gives up without reaping the mm.
> 
> Let's fix it by using mmap_write_lock_killable() instead, like most other
> syscalls already do.
> 
> This has low urgency, as it requires an OOM victim waiting in these
> syscalls while another thread holds the mmap_lock for read. No need to
> CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks good to me, thanks!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 8d1f9cec580bc..cce6875c06531 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1591,10 +1591,12 @@ static long do_mbind(unsigned long start, unsigned long len,
>  	{
>  		NODEMASK_SCRATCH(scratch);
>  		if (scratch) {
> -			mmap_write_lock(mm);
> -			err = mpol_set_nodemask(new, nmask, scratch);
> -			if (err)
> -				mmap_write_unlock(mm);
> +			err = mmap_write_lock_killable(mm);
> +			if (!err) {
> +				err = mpol_set_nodemask(new, nmask, scratch);
> +				if (err)
> +					mmap_write_unlock(mm);
> +			}
>  		} else
>  			err = -ENOMEM;
>  		NODEMASK_SCRATCH_FREE(scratch);
> @@ -1860,7 +1862,8 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
>  		return -EINVAL;
>  	if (end == start)
>  		return 0;
> -	mmap_write_lock(mm);
> +	if (mmap_write_lock_killable(mm))
> +		return -EINTR;
>  	vma_iter_init(&vmi, mm, start);
>  	prev = vma_prev(&vmi);
>  	for_each_vma_range(vmi, vma, end) {
> 
> -- 
> 2.56.1
> 
