Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486428;
	b=FmzsACb+AONsMrgZddHmnqQTqH0HAIWxTT3jbh+w7Zj1gOqc/NFESRV3nN+K4jsjuGNS
	 jJSHHVzJ/WkRkV/mgb+/WCEEdt2k9DPZ+esca8U0O8DUIpmx6qpEQXsiGnixIuzlIRJrG
	 WAuL3OddLr2iQUG/ZJWpYVymNffjdVW+tv8vjcfMvePO2D0pRC9BOWRiAqrl5RPrSxD71
	 gZ1i/ra23tQOH5nHBxzH92L0dYjPQCQ10GP6EnDX6W5wFWFtmvk6yzTrZitSNtqIBV15W
	 ouRp9ESIoRa1Yq03jhwlneqtvUUn17uAMfCW0W8/Iig64MCzqIbrEV6deoNn8OrkVSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
	b=iXzixiy3hph3TSzN5/kjeDpkoUf0qk3+zMh+RS5MSlIee1ww6X8lsYvFNuZxHi9SA43m
	 K8u/tzhuBWWy/hBVvip2hdBrqv3/e2qOT4YVgO5tN+07/elFKRcQ/FTY2fRKGLLilsrDr
	 bNKxrWM8E4M+pklgeY5y9Sd0I2qmSH7Wnj6kobd2zfppGopuVU1vVgSd5PxkUCARo3Q/S
	 Iob8fx28WWt8dNeawlpD8z2F6qQWHUjZqSRGVrgKKmeTdIflrIwRg65p9XkjsWfXBlzSs
	 OwAoH41BQwUeqrpJGihqIaN0puHaAW/mexynonPnGXdoEFv0YESBjkwoNqlYnzHps1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="nE5/bIFP";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74628606A326
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74628606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nE5/bIFP
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949dcf80821so44529085a.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486427; x=1798091227; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=nE5/bIFPLMUFfrjhcofCwIfN0e3x+ei319Wxc1UGjSby1kNW9IUbwkYh8jt3M9R3V9
         Jr0RNqa+q/QDnD0kZxIkfwjaBrBsJ4lMdsMybmJbWuv4pAwOnAaqp4sH+DpF52jxugom
         bpVKAJlgq5fVoAf/W+JwPmo/zicrXg4jItK1r6euqoPcJorYLuGiTjMjyJCGUnQNmxDC
         y3W55ImSBE4DqJiCKGBbig2opWm65WllQpKqB+jo2NM/w1T9h6DdNWafnW9LKgO6afml
         tk5OMbtbZJRTDpNt0toEB6ZNqEh3Z5xHLRuxUGHIkR9Te9PZXoP7AZ9/dX0cniOyarJh
         j3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486427; x=1798091227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=eTqdp3Dl/fypfW9cEWi3R6rgE8dNWaJYPvb4sC0PRJK2Aabe/p0aZmzqvXQ3znys+9
         pbIKAJhKhR2DQlXQD9p3a5Sl5EeGFFVyUfH6Gdbqv6kkqeJAXwbl1e0pkSOQLYaStaP6
         rZ+R+uP2x7xko5l3BVH3bzJc5SnDA0l9SKV2hQZ7Ecg4XQWyBmFkX7S5ZPLvQLRRi+qB
         GQ5QxCBkB1Cuw11vmqcZmAJK8hdQg5IJaOmbtl1TH3zUZiV2CeqiR62GhoZt+JIIiPCK
         mMR+dqHHT3Pqf9r1f35d2MIhoTPE4DAVEamflXeKjPw7sEgkDMRDJwJAswevbzAomXKo
         QMIw==
X-Forwarded-Encrypted: i=1; AL+hErElaVukrYh4YMg/DvaypCLKNRQ1CyKAqWAGRgbkr3e+VHunr2HwPUl5wauWIG5OnZKlZCyTuIC+HHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpz/4ZULM39Lr215vZ4GnE60c+vB/sW4/9seXcIstRwNsQQ+8W
	l8KYhK4VfqMGWozU9AxIo8q2tIkQlvMMMyKPGBfRyVMiUCFLNp84WTVAAlt/9SfitFg=
X-Gm-Gg: AZFdTZfXGciwbFh7hf1FfMWYu1RRlvFm6iC8n3LjDfRWdOVQRrF54KuoV7E2XtdBUHO
	1C5HhsIeQm6CtIZ7hoBiXzxCXDLJEz/y7xV/E/43EjNdVb+cT7eT27RAY3RALGV7NYTfyeVC+5p
	JYRLb10WocB1PeVCQApz/6db7CvTAXqPpDhefy39wuFExs3nfo2S+NflzkyqRhpcd+OYY+YfFKG
	Sxb07mBOIBaoowEeSTFckdiXk4J2vGS8Hj10We8EaDFpH4dUYYFMeipRvH0NncWvVMWSwHFd9I0
	7LYlFVP6X9TzXrx4DkUezi99+k+Eg/N9roC5NtR8RdQfS0VjxV5mHbMMeiZN+ET72LqUeOSezBA
	dx8IIJ4xKogPAAzhT7VNS/v5kPMitTCUynjmFBEO0TJAT1Led4/H3EX9HPhfN5B75AnZHQEs+kK
	Q4HM1AuaSLIIQ5PAaDKU05R54zufmUi20Dj+vcg7edsU/EtSYrljqxwG80PomYaQsFPsqhwoHdZ
	1w/eO7mFkfZsysajow8hRERDR0rCVDDG0zabCV1zt/qGRevJuTYZ5HaXo7XSzCs8ELwan7tAsfB
	EuXUTEuCKalr0q1llUE/Jhv2QsY8+sz7Bt5cfYNdGGCjg9AV1PprtenS0Qb+w3wjP4zxH6hpd+9
	2ovBZwtx24hJNbq5W6Otj08faYWttcovUsM2R1em7KlAcRyjI
X-Received: by 2002:a05:620a:4544:b0:949:75de:b22b with SMTP id af79cd13be357-94f0f3280bfmr118339285a.2.1797486427284;
        Wed, 16 Dec 2026 21:47:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm343984685a.10.2026.12.16.21.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:47:06 -0800 (PST)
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
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <179748524767.2329398.3161392343075495502.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
 <179748524767.2329398.3161392343075495502.b4-reply@b4>
Date: Thu, 17 Dec 2026 00:47:05 -0500
Message-Id: <179748642568.2329398.9929616419284630670.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 00:27 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> 
> bit of cleanup below, but 
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
>

after another attempt - reproduced and validated as well

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
