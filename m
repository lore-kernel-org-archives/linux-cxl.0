Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271935;
	b=Hbxh840C1SC9P8JHbZwenCYQVb8K8PsChED/xbo6BXy2qrJGeBUupkXVSBNPRkv6iEYV
	 sh7qz6E4sPqxKhWzmcW/EuOYXBe+gAT+CrXn7h1BtfBskI3//Z/sOvZs4NAhBv5bWUY3K
	 Mjeuc91EU3E7wTi6ypBVzfMBChQ4aQ2p+sd09ZEkygoMXh91ZtRwjsFNVQIBK+9erR0nN
	 sBa92DomXnAxQ0qCfpy1d3QAkYzX6eMpwlNFEuS0OghCoRCDr9I0c4ZCZnBr37RxAwRRi
	 gSvxLSiur2OVSRZc65Vk9cn5bnRfsZPVP+QUN18msDzP2z1xYyax22FCk2JOv5u5LWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
	b=HksNHgpddLaaTKo6AkjwOMMgjVLWtW3mCswjRxhr1wP/+5XFLg5f4w3Zv8u0CgsgUWYo
	 Bio8gBn2LOIj5IcTJvdZhXBOy7zHck0M/MhrgCK/cCuXBXfg3DCfAzzEEo/VjxbpT7t/G
	 JWhM6NaVdxqO8kALiMAINvScb5qUQr6KQ963SRJt5O02ceRhnhqgQ/CeZ4YmYYyBEyzs/
	 fJxFLzLVFzyUNSRvmip48W18Xn9knxyDWOVNHV2MJze+mQsVhxwJXLCt3EicAQBQsiQuK
	 5wXqP6Hm3VL1STyUOX8X8Zkr1jbhooyqJL7ZdomGBXPcWXoo28GFrglzI7ZzZU8Ggsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVBvMsGr;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7213D606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 04:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7213D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVBvMsGr
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so6213747b3a.3
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 20:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271935; x=1796876735; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
        b=XVBvMsGr5CE+Cq9f1HeJ7APfqOOSgLQ2652AxZmCzjXkuQZNFVwGMVCvD7H08Iq+OM
         ly3rakDe6wYx6HGbBjVIER0TTbKBdmA3RYtLePNeNEPn+Sqat0chjWwx0bn7NhIL5gvY
         SbiLijQ0ZIPtHHMA1laJx0liu+jro9WoeUzU168edTI2zgmwHDmi2AhbI9G5E+PEcy58
         Mnbevx0g91PU/g2tgh+GvYoywuKh6DS+Z2V7WHoomIQfHzV2baY3Z12rtDe0gdpvbDIK
         r8ZzRzQUkmjp9E8xM/Y4iooYvZZnFZcylXOjflLHs+C2XGw5JX8dkGuQa7a7mp/OPUvw
         JJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271935; x=1796876735;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
        b=o2gzzkr90w4ea3RbsZYzA3CsHBpMBPT7NMoT6olVTInahesJlznIF7TcYn2f64hR5A
         nya5STqFGGRvuXyNyUAHRLm0GlKqeQ70gvFb5rilWqeddUGkifXlmG7KHzTXUWrwO9XQ
         Cadj+vU7YdXexhYhStK6CyN8y7LrifHQns6Pu53z9ssnzp8CbH7+hqf/znRdumEjNJqD
         yMuur4y/uJPUV7cQW3H1btQc054lsF/dyfEjPWU+5Z7YDyHn6dl2WetkPB0gueepqZLs
         YyxeGFKeDUlna6mr6BybKLjC48X7lcrOsPrGGMeT2KWcpOARfYGL6iBVMs4AHEnSIf8H
         lIsg==
X-Forwarded-Encrypted: i=1; AL+hErHSHrUf4dTcbBUNmL6foeArKM5yxOmgFa+1jLNGzLiv61bAZe/VNy2URT4qxJxjsmEjtfZaCcFxSzc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IuFEZs2mO3im96oSn2x7bXNu+2KBsB+xpmVlh4oBMKV3p0pPO
	M5WyMJLiZk77fHAAR2d/fjY9e8yQAv3fwwsbIHWwasVt+ybysdzxryvk
X-Gm-Gg: AZFdTZecmS8THqGOQDMoifeW3B6dmHBAjYuQK8JaWNjw1DYqwIQgYiBOuXmFNNCOSBe
	43tlXUBMStaqLkiXIwZ0hcf3sKj+a3Hi32VKmOoc6TyfEXrdDWAUKNPNBM3QZf0IwAFYWRsriaN
	ZE2ueP1hcdE91bquC6QiieAB1Z6WeQyR+H6NL6aIHCV8OIPeVplKoj5OcB4scAyD3BEc/PKBoyj
	4iBTeVLu/hgcR9wuru2tRedDPqVCgL5Ezhf4hoKwcCzpbhE25LiJcJUelK4lXkB610OH4FwuBm+
	d+7KjOERko4ViF0/eh67TQxyGI8LtNkeZhcRHkGihpvGJwozPgLV2HKQ6pbm7GPlZgH8JCi15ib
	s4TWBSg/B930ehA4ncFhBIAbTa7hHM0DktByiDiD+MFscXu4nCczsvwsq4n/mJTrYwwytfMOqVO
	0qSJ+b/N4KoinEsHP7F3DVoJgWQFhh9zhXqhjeI7adwe4h0nRNZW293/Ltob7XtK/xL7Tt70/rA
	7kUch3sZf57YqWLxzihTKZa8EFHOLWQW5NQDjxo8g+6rvhdO6HjISN7JDMuXCnrF4S45xqBS0Mq
	FF8Z2mEaol3VJFJ9tBQlPqxHN/j1ku3G5fj/0/olOL5nadjyOpm7m7frGFiyHn3YllGp5L+z/uH
	7bTjXld4k3NpGIfGN7cZLEcYqEECLK9F7jg==
X-Received: by 2002:a05:6300:8811:b0:3f9:b4c0:d3bc with SMTP id adf61e73a8af0-4014c94a9dbmr43314658637.24.1796271934572;
        Wed, 02 Dec 2026 20:25:34 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm23052944b3a.18.2026.12.02.20.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:25:34 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:25:33 +0000
Message-Id: <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
In-Reply-To: <20261202182648.2239421-4-arighi@nvidia.com>

On Wed Dec 2, 2026 at 6:23 PM UTC, Andrea Righi wrote:
> A paravirt transport, such as pvsched, can share guest memory with the
> host without a file: the guest registers ordinary pages with a device,
> and the host driver pins them. Such a driver needs to map the pages into
> an arena, and to revoke them synchronously when the guest detaches or
> the VM goes away, without waiting for BPF programs to free them.
>
> Add a kernel API around the imports of the arena:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr,
>                                 void *priv);
>
> The pages are mapped like the ones of a memfd and stay the caller's:
> the arena calls release once it no longer maps them, whether
> bpf_arena_unmap_ext_pages() revoked them, a BPF program freed them or
> the arena was destroyed. bpf_arena_unmap_ext_pages() returns after the
> release, so the caller can free the pages then. BPF accesses to revoked
> pages fault like the ones to free arena pages.
>
> Suggested-by: Vineeth Pillai <vineethrp@google.com>
> Signed-off-by: Andrea Righi <arighi@nvidia.com>

Only half of the patches reached bpf list.
In this shape is unreviewable.

pw-bot: cr

