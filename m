Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987665;
	b=r4dB5UHdQcEj+s54xm41SXPAI0I//OZroUWbSIIeiyJziFsuTAzoNauoNUBwFWb/J4OX
	 XuAC6DaDFUTifUWFAhN52mUQcbXKY/mA9Ta+8Hu1b6DhdCT4k8g58IvtdZHyW0OZKBCbw
	 3/NxMYThtaHmVdsWUfdNO7aeY/IJRCe7OwsKOlDXlnQjY8qes+wh5RyT+OCni6hecuItM
	 cBzskuN+1rUgieTPTYTHgaKO7Z52KDNXp2ZU9vn17NjB8bPxpiIdinJn14R62J+KqwdB8
	 Kd1LWTHnN6UPofs7Hh0N0QHa99jT5tq9CB0dlzs/dbr4xbjYerosUMpx7j53QzoLofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
	b=HnpTOtdC9k7ZqTl2kDSKamfOnbfjHvIM9aixLr25udgynaGA+SajtZjrfdzroK8m/mu0
	 XU1tHRr+epbc7yWOnwJtNDlQ+M6dlvG6N78Uptyi879StJfL0W/qaEhKWGAvCBC+zfOnT
	 kLxHHR5yl7U5KaGn7PZPNi8c7XjPfNe4FaraU7R+U+/IUpGu2XnCO0Xa8BtV7f1BPRW8u
	 8MDP89jsQQmaf7dCfBrSiIXekVmWLCOuqC1XKXJIUy7RaaC9imQarX2IWR9fvjj4p8Up1
	 7khVXKkUIubvAV48wwqINTR3IyeidwLA1E7c21vVjsRO1cB665H4LkijYuH6g6QSbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKzzUt37;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419A0606A330
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKzzUt37
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5612736f8f.1
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 13:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987664; x=1796592464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=WKzzUt37EEDW4ntqs3/qGjJ6+56wNMbvS5jVnM2/4bSWnMSZn04CfZIbhZOdUT+fLh
         X1lGMv4vaSUVLAsRnhR+4fPcA9qtjmqMrO54H9SMwgKMga6zxJLznt0uWvVJ4RRGUg5s
         9sFBEvD8Sk1LSe+aSB3TeoFnVgxMbMaMFoiRUhadVTn0deChBXSPDN7lz1go6ngIAM2L
         NTXKVCSFu2arTw+MFQHElgRfNcaJpOyd7AHlCzs0qQ7fr6KG78VldtmDzPYc85ofHqyV
         J/MsKnTlgTkpGDidEQLHenui70+1vqD8y9PveEVokGhq+hUVc5zcounGGmwoOvYe5snu
         mkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987664; x=1796592464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=yC5J6Mydf6q7m/UaTq+GsW4aE2cLvlPRhGCodRwGQc7pv98iteNWOAYeE4hUVYVm4E
         ZXv4MDW3CD1mMWogSzbe8MEevSozjWHKlvSNKftpFSZCGWQiAl2ncSZ5HdvpPiAIVt9D
         ROn3QEMkPbFfQF3Wo5iFvtt5ZTKxsfFiHPFIPA+mnP0wGVEod95d9me1k3fEN4U7VMeM
         RFE+Y762fLcOSKvQpH7jKghkiIsKmrfMo/IrdDGPLJ3odFJLVrPDGuCQqnozEAoQ+tz/
         eLpSrcTxo6kpHcFSbD/x6QCNbLGQOfcOYBFUv1Yd3Sv4lyrRbEmUcD3/VkHAFMytoKp8
         dYWQ==
X-Forwarded-Encrypted: i=1; AL+hErHwMZqtTzoFlZe0q6An2XJ5lJMai09IzgWj6LHQ4aXZYb6JWLFM7/MY8fy/oZTFGUc7mchqXLnq9jw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BqB9jNkbuzuz7K5vppawMV6FRZouZuyanU6KuhHaTFPH4YaEK
	9Se2LPc/KOmuexQLEkx8JfFlTw0ylN1dHejvOH8XRE/4BohlVgYXER39
X-Gm-Gg: AZFdTZf4u1OCbgRoiUq9/1WdjmSVVR7F81HfVLNWOp/hNJrI87bjOrpvcPgS8lsHmNR
	6rMT0kKCE56nIwKjtpN4GB9YK95JvFUxCykrVxCxyGNEFvrUOIVsttS6SAH0fRKaEMSnH5ERdbe
	Rt3kePqvq7RmTP5fmn8+ozoQwzj9MlNeaI6ZszJuQ2wtS2Znu3Z1Sc6RDnv+56YvYmMoBmsbsEm
	Tt5PgciWZ+JUBnqMfW0XMb2ryjmAChX5yQXQmG+lAv7v0l2Gb6jsEdkcevRb0VjhWGADXrozZCA
	kTc/XYpyVLwiGnSi70ZayGvlGKUpnM9O/KClx7KFHcOjxA9MWa+Qxun7TalHOaI39hnHbSiC+U4
	Htug1djzPAttoIZe8X81HFkVemUd0yvbv+JDWojzWzKT7i+07N+kxprbViikENlau8rbvvrdjsE
	P7TEuWaxSz+75xMwu98j1kmxiHlDQgWnBf0acXXLi2GkhQHxG+gBZC4ITnmIw019JB2MI4TeYL4
	mc0nstodq+8c5Aaj4F2hBnqqXsdl/sGSY9anmZQqkg5Gx954bDZ3Q/nlFzgCV9uoyE+iISAn/WV
	glyyAdU/y4uiwr45U016TsfS
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr64381801f8f.19.1795987663566;
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69370543f8f.24.2026.11.29.13.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Message-ID: <2057c2e3-a564-4703-ab24-f3b90c5ce3a6@gmail.com>
Date: Sun, 29 Nov 2026 22:27:39 +0100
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
> 
> This has low urgency, as it requires a BPF program to allocate with
> kmalloc_nolock() while the task's mems_allowed are being updated.
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
