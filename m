Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984881;
	b=t7FetUiLxq3++T7CRfhJCWBEEgbyy/8sr339/y64RRuRT3uhs7BQV2nfIdLD8I1mvOHK
	 6fKnT6goKHz1ZoXL9WiFpODo6pY/kwn3XahVVQtrJpwNDk+Wc9dStj1lQ3/AvNgym7GXV
	 vODb/6rwt67Y7sknxQFcske8TkY1vWTYo/WihuyEbdRqnohWw4i2eoM7f2K8LcdS50Dgk
	 1Rf77OkwINf+JhXqaOxKfpGFNCi9sPU9aZIBkXut8YA1d+48rvqBTd9PVb631XpCzfsDT
	 ry95RuIr3c9tvK3MHlBXqU4y/AoNrbvqNJsZGzygWJ7ePpaRL/8FRq1K0BHAFYRbZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=w8XdXS0ZQeqoY1FOiYsXmmoui0VIdIdhn7QsfPJFtnY=;
	b=S0/sxCNjzBOb77Q0JRHw0DFH77CIqe25thGLvtlhqPfkSgbzNjVuUxRGKDhfs0DYYvza
	 cCSimmpDXnreof1DY4si/YFOvmSQpAUjtkvHkd5cuhDGF0Qhz5B4K/CFVvE5rBrpTdgio
	 ppLFyiT8Kx3R6HzKSi+ygW7mPaQLNgBPUl95MJOBwAvGTX6qUMuBwbQoZ+LZzbwt3F+GO
	 5TP/w/Ucne4oxQNvIurBzHsljdlG0zb03fzAr/h4TgqDsQiEz4pahZBtI/bslmNiMuMdC
	 LV1dH5I54jjTIgUwuQwgI+g1WuJ4IsPGfqDNb2RXY8XTXcTuBfGcjnWZtfCcYMgROXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9Vt9Hhm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233A3606A31C
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 20:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233A3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9Vt9Hhm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso369944f8f.3
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 12:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984879; x=1796589679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8XdXS0ZQeqoY1FOiYsXmmoui0VIdIdhn7QsfPJFtnY=;
        b=f9Vt9HhmSq28pAy3OwEOryZOlyZLkfG4SyXfJiK260XAZAIzloPrl3SFd4uw7Dpfg+
         Z98YWUjDuir++x8WPN2dbmwsD0fNu9+HTCy+RHGdg6o0Qdfm941eHlGshpuskNU2O2Ow
         8oP9M/zGo0qYqQTbL8BiHxr9ztvJDrMCJeVransxGAr7m7w+Ye0kic6w+fisrONytDsh
         VpvRSpD1P/YRQpEb71znEXIHgJMZEB9wCScRrGxWP9y3gOZhF3EMh24PTl5PwJDz1Kmn
         HOcwH/VsSaw3nVg1cljJ4L/LdCO2ucGIWIRr51rgPYoPv/T11Oq+2rkYMcRiM1hTOilz
         Bp/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984879; x=1796589679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8XdXS0ZQeqoY1FOiYsXmmoui0VIdIdhn7QsfPJFtnY=;
        b=xTqRPu4fZEnQM/M97P2ohpy118ktbYFTuqEif0T0KqlaqdM+aw9REsPs/I0A5cMoxh
         z6ucUE4hU8D1K7vV/pQeFAiOvRynqOO/TaK8e1qcbTnOD8jXxhoV65MtVdCDHxogo3/A
         tw3tIr7e18yEpIDZXnckP33ffad1KDWf4zgKR48ah9S6iFt0OYPta+0un2Opt1Cp8Cmn
         D2vbR71TYkPfMHqApAk9rwodGJSaGBoUg9KMH0pi0i7sXhm8TfJ6oSE8/kUVKvgixYSk
         2YwMssv6oeWYeNxYULzPftKE8tDMfexytP8IEHbTSDEtWhYd8RQ5LsrtQqet6G3Vg4bW
         WW2Q==
X-Forwarded-Encrypted: i=1; AL+hErEmH60415rnmRnHyaUlJH0c0oj98TDqZOrxHyL4bHktnitfL8OputF0bg31B0PJxQHYtEwXlfZ0zzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z8eUrfSvkfqNJ90/g34JYjwuE84Qa88axGNGntV+8ZdSjPioU
	3tbyH4cFjYPcI/wEbogYDc6kNFJQLqntguFTKTOiGbRHHqv1rBN9cp8i
X-Gm-Gg: AZFdTZddLIMTTq7Rv2mbAZf6FAUrSBiWtMiGKpgmbRAXo8950Ek+OPTil4k7cFal9VH
	BTXv467DmVVbBkbm85diaAIm54fh3QU6EanHbgMfepLqe7xb0m5dyL7f2Dpv3ZAmVklO8VjWbHt
	CgX55xSCSBxW8FzQkGXMp1vTw1A+cLNzioxzY/MSHyHRnice9v5Li/fpF7YLBkLesqiTJXhdWme
	j1YVnhEVnecyE9Md79vAKbO9ouYikjIAhpYIMh3JOc+o7L6yt81XLEXoyLZwNiQFoFpa+CcdAL2
	gaXbK5ytoTh1+y4CiyIFT9xKrCwmULHmRSSItA3atthZ0fcqa+ZJlt3T1l+aa9Agz2NhfF2J6ql
	a0GkmnAl+QMI22q7WatBhF0/xIvJFNQrmeIOa+VlPE2rjBVAD0222lgV1DeA5hZO+d3yf7Wcf6F
	Kdeg8NnABvukbN74IaoghdZ5eaUR1gCqtBHg3P/LETMqKQlE9GNnYTAWAozXcpuTnj3v7ZBhJnN
	7KFZjaYQJZqKSHmq0W1Np07i4KhBTR6HkzR87YDbYV90IrfL7yqcSLISLPLuIgyfVuNi0pV6+5M
	ExYDeb5YapLsXOcbN4G7gLfJ
X-Received: by 2002:a5d:5888:0:b0:48c:4a62:9af7 with SMTP id ffacd0b85a97d-4abb70d6148mr54471697f8f.28.1795984879213;
        Sun, 29 Nov 2026 12:41:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm57584924f8f.47.2026.11.29.12.41.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:41:18 -0800 (PST)
Message-ID: <4db79aac-b8bd-4dcc-ab19-9008eeb8fb74@gmail.com>
Date: Sun, 29 Nov 2026 21:41:14 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/32] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> change_huge_pmd() and change_huge_pud() temporarily invalidate huge
> entries, for example during mprotect(). The invalidated entry is not
> present, but still contains the PFN.
> 
> On x86 with L1TF, we invert the PFN of a not-present entry, which for a
> PFN at or above l1tf_pfn_limit() points into the lower half of the
> physical address space, where RAM might be. That's why
> pfn_modify_allowed() forbids such entries for unprivileged users. But
> we never check it when mapping huge PFN entries.
> 
> This was not a problem as long as only DAX used huge PFN mappings,
> where all PFNs have a memory map. But vfio-pci now maps BARs, which can
> be at or above the limit, with huge entries.
> 
> Consequently, an unprivileged user with access to such a BAR can make us
> temporarily create not-present entries that point at RAM, which is what
> the L1TF mitigation is supposed to prevent.
> 
> Let's fix it by not mapping huge PFN entries at all in
> vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
> restricts PFN modifications, and fall back to PTEs instead. We clear
> PTEs instead of invalidating them when modifying them, and mprotect()
> already checks for PROT_NONE PTEs.
> 
> This only affects old CPUs that suffer from L1TF; not worth optimizing
> for.
> 
> This has low urgency, as it requires a CPU affected by L1TF and access
> to a vfio-pci device.
> 
> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/huge_memory.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 0b4834f843c73..38b16333d3987 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -1732,6 +1732,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
>  	if (unlikely(is_huge_zero_pfn(pfn)))
>  		return VM_FAULT_SIGBUS;
>  
> +	/*
> +	 * Disallow huge mappings if we cannot reliably temporarily invalidate
> +	 * them later.
> +	 */
> +	if (arch_has_pfn_modify_check())
> +		return VM_FAULT_FALLBACK;

if I'm not wrong, that only checks the CPU, not the PFN, so
drm_gem_shmem RAM pages lose the PMD mappings too. is that okay?

-- 
cheers,
jose a. p-a
