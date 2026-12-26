Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308937;
	b=sZ4EH2Z/SWj27FHdCeKUo8j/od2qcgEJSKea8btOuxQGoT+5lRxsSxRkZG3afhJ0pmWp
	 ZTZc5iPl2qQCCmG2/SH+O/b0HbJVlCdukYLfbNZvhOYeW5OudO9FNNaQwPEq/GdzUhHAV
	 F+fzZUBu5r/hgb5wx9XiLTj62MdO8E2p4ziTao3a8wMdzQJjXhMHz4x5EttAx0QuaeeW2
	 Ynh7swz8+OBIJUY9ErY6XDxqiNu4Uo7atxfEMk0s5J3r3uYg7emqdxMWOwDIrgIdvtiZU
	 4TwupSTVplPeNgJFB413yYjV4qATHWZ8GgNv0PNlpl/0t6nNPkcLBc1PS4XHEOk92mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
	b=bD+9FzoNTTculBNVB7NUpnpt5/OykJOG/kDqv5Jjmzfw9/sic7C5SKujYOlsjtAT856Q
	 0eH3mOHN7Xq1qG+zSomGIH+xn8FIwjZ/J39z8M2sOU9nNxEvgmRKoA7FKfLwHjWclX83f
	 ritu4hoRZ9V/ikIpBFTgiR7utbjDaLwpFPHpAs8OKPTULgtujpKx1MjdSBkROefH3IMHS
	 yd7vEO/JN8l1qm9DG8Q7ZklMOtLzA3/21nRubYF9vnJmcfOCj5qBqqpjLKA6+ylihByit
	 ndKfZ3m4yP7CRcbsYTpfa5DD8mZ84zW2ORxgwox2jCxGCW7syFqfRXGFGa2IVJl7njw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fNdegfJt;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2947D606A326
	for <linux-cxl@vger.kernel.org>; Sat, 26 Dec 2026 18:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2947D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fNdegfJt
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9248f394562so47137856d6.1
        for <linux-cxl@vger.kernel.org>; Sat, 26 Dec 2026 10:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798308936; x=1798913736; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=fNdegfJt2Gk4cSUh5wYTRTnC1hsCj+6HgBJGuJTzl6B7KjNjrz2VTwPfPYIQj0qApV
         DbSas5ZzLyseu3v6X5ee7kTbMxoBA/yI17+xmHU+ELg/0rLde4PugjJZ1rmsI/bjDbXT
         yjZzpLv7bK1tCYZM8kQ3ZrjyTbRXjBCWE6nG/Gu9Bq+TOyIbHJzR2hP3wWcs1+SdAENT
         VoalL2Q734NkPvRR06CFw8nYaA6EBHN5vJp1u0je5RFDdt4Wo1AKBilSbefrZMRddXUC
         1/9bu+uGVxA6VgU9LvrcmB7sYBRbPhybadQI6/KEjPCw0mX7kR6YSM8sCjaIpkQ6mVMf
         mXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308936; x=1798913736;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=0oaWD1vFCuS09Lx16549Kpc+PSOB6eqrqSn6rfbRfWuCvtuovHILlk36W0u9uRjXfh
         KEAui2m9ZMKF6G/CQd5NmcvDT3cs5NGdfbXPxqiZVCMA63Kxmmm4NUXYnKSoeRBTpdKx
         Y8R8nbZpZoA2XMWVeh1GptBzc17PKeEYA1epk1/zAgy1unsgxutbTwWdKEF1ZXH6N0uQ
         D9RjHayOmai8jNvpdARQleCG6V1KHO6A/tFT4+HgDrtkFjBk6VL20pM4SUCmd+UQJlmm
         n+NyBFPMkIIStzURRmRwl33hnRv0eNJ2LykOipp6hOUyK+XKdXsw4sWlMXEwLkrq6ULA
         1ejg==
X-Forwarded-Encrypted: i=1; AL+hErE7xcQC7HjgpyqWCuoRsRbw/SzUPJWD9f/IlsSbZgNbaYsCWcSnxDu/+jc0IX7ymOywzvgK2KJBjuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2T5ou9awbj6NfPq57M0XDqyMVQj9v/+wfqwifGyj9OZ1ydcRF
	3EXF/hIlZFZbX5pejBHoRf4mU7ooL7KpZJHz8XvS3uC4EhwCpdXfkHOcg9GFmTORXt0=
X-Gm-Gg: AZFdTZeV7OleR7i1HqM5RBuW28915dDdAnhdqPVXDO00qV05jisYSG3l+o4sdTQipid
	juC3kJ5p4o5iGM9/cg0QhjLRktg7f1IdgiVRIbM6X4S1OxM0w/6b5Xsgj070o4255wg05bkiqo8
	g9o1F4sikiyc1yzqS+kFCyX6t0OGKwB9lYg9o6D0fbEdBWKwrjkfgMWwGNdMturXuIguwK9VPh7
	QUAUPqFEXcDKcAM4EaUP7uM/DsUXcl0gibbzBxT1RMXE6O8dup9F5JjkLYh7krVxTocE6nWqHqf
	kUT9JSl+eohJf5RIE9t8XxX/99SmAAZZGZhm0nGk+ctJeFAmewSsRXU8+lqON7PnTYbddH4yBWW
	f5PsI2bBibyUC4uuezx3szJqSLa8zc5YOEmPeKL3KJgw127yd4drvH2gXIZdqXViInCfv0/4IcC
	vThL2bPzUi7leMG77gFsRkWQqOA7CW70VOCE9GV/+jFKL405xQf0rOTpI0TMx6tUAsTWhe6au7r
	oGa3NYQoFVH1jWwEvUaOAzpUDh/V/s8+HXH0ZEHT63Ui39cqyOui9OgGQMNqLOO7YgA5MkV9BRa
	PF0JLpPg8UoYY2A38pRSzic54zBom0JbJ+bQdn2/1Vn3HSTQkwVKSJP5CHs7dyJxJR36lKYsuXB
	VzyYvKdsx25C6yzI8q+xCWdd8KFI=
X-Received: by 2002:a05:6214:1313:b0:924:2a70:67ee with SMTP id 6a1803df08f44-9249fba24acmr283406506d6.4.1798308935883;
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm182859896d6.9.2026.12.26.10.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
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
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Balbir Singh <balbirs@nvidia.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
 <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
 <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
Date: Sat, 26 Dec 2026 13:15:34 -0500
Message-Id: <179830893406.3888756.13679870711263894236.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 23:15 -0800, Andrew Morton wrote:
> On Fri, 18 Dec 2026 09:15:10 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
> > On 12/18/26 9:02 AM, Andrew Morton wrote:
> > > On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> > > 
> > >>> Performance: no change beyond noise (within about 3%) in 24 of the 25
> > >>> measurements.  GUP-fast over a packet ring, whose folios have no
> > >>> mapping and so hit the check added by [11/28], took about 405 us per
> > >>> 512 pages with the series against 190 or 370 us without (bimodal
> > >>> without it, cause unknown).
> > > 
> > > This slowdown was bogus btw.  CPU frequency changes messed with the test.
> > > 
> > >>
> > >> Andrew,
> > >>
> > >> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> > >> changes and other tests into a permanent fixture, do we need a new security test
> > >> suite for mm or should we get a new updated skill?
> > > 
> > > Sorry, I'm just not understanding what you're proposing here :(
> > 
> > Just trying to see what it would take to reproduce your results and it can be
> > automated via an AI skill? I assume that the test bot wrote new tests to check
> > for security issues?
> 
> Ah.
> 
> There aren't fixed security tests as such.  All the testing is planned
> on the fly on a per-patchset basis according to a broad set of rules
> I've given it.
> 
> For each patch it reads the diff, the code around it and the list
> discussion, then writes its own tests: reproduce the claimed bug on the
> unpatched kernel, adversarial tests on the patched one, find race
> windows in the source and widen them with delays, inject faults into
> every changed error path, and A/B performance runs.  The security
> problems fall out of that.
> 

fwiw re: race conditions

I would explicitly say to use kprobes where reasonable to hold windows
open until you the trigger condition is met.  This makes 99% of race
condition patches I've been testing deterministic.

It's basically as-if a VM were hit by an IPI at an inopportune time
to cause a VM-exit.

This will save you an extraordinary amount of cycles and tokens.

This kind of technique / skill is not particularly useful for
bug-hunting because it requires you to already know where to inject
the race and how to trigger it - but it's great for validations.

-- 
Gregory Price (Meta) <gourry@gourry.net>
