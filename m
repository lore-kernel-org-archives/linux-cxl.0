Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495945;
	b=lWbewrYAAPILz5+q9oJ1BZUbNqfJm8R0vuFbjClHDe9vo2WDSemraUlo9LjsmIEfkDsV
	 ckp4FdwGVfSWsIM48kvr9FxHF3UZ/wSyZTeWovEQKPelL3UDB9I9CtiD5QXKyPUCHNrHx
	 QtOougfVktZJBWzrWv+PN5mjS1uxBfNXVIdXQaLQ1cOmqfxwIFstyBd2WCmcfssoDHWgY
	 cfg4PUn2CIXoTGnNkYRZc3ZviB6OHtzyVmRZxrx47NIb84yGbclSQDd/dgK5Plhe2YO6V
	 hycK6YjRfzGF1FXmggCVJ71MnZIjDuAH4k6ujd1G/0q2E5iQLS/f6kyZOnrEWOBIKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
	b=z1Cf9g04x1GLG1CdYtoStTkMzBaFs3IXTUQwyO0SQziFmFqnS5bRkzDrV4AQalxaOqEp
	 Chzz26s8gczUw2oKFpFO3HkAJZMdZvCxGadsAdAOSPc0dO9nqLt7T3oP+b+MSdczpFMEu
	 TZ4rc/IQW5fueLAVeCqS5/YUvKv3Aa18cf5fpDMj/w0Uwe5EknysbltxsBsnCjCFCbWiu
	 w9vzyr1K1k63v2JpGEHa40OQnq6cqNrzK3Rso2f1MQPLdPexR4aMHbz2MvfGSp3kKwuFp
	 DFSfOyK9tqTxSJjEYkEJZf8JqXqpqZW23OkfEkltvmgCZjEZB9IyFBOigS+cMXddmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Jr4Pta7k;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56DA606A32E
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56DA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Jr4Pta7k
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-945e6d9ceeaso53601885a.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495944; x=1798100744; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=Jr4Pta7kOq3q+Qi6OMDbux9+5qUCOwXRfjC1OojNu5eF2iQyuAGDNbAzsgAJsNKrh7
         qbYqyU2K5VcBtGNinyAyLD2xA/Cu++DAQ9KUrj0ElNXfJx93+xtdv3EIMELokciz7T9N
         H9igV+Z972Z2px/C/UvYAlYKCHuHQLHstErgVy67KuofETpAv8s+vxewMvNk2Fi/cZeh
         1m+K38WQAC9bfPxcj2fXOasJtozzTQk0G81Kjw6zZaSX9jA76BppoPcJVsXoWu6Qt4Dy
         8Eyr4C5MYeqWH2yjYxNbltRXdORCWamubYMmYmDCZZYh9dbhBSymeivJdo5m/ucD59MM
         Sozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495944; x=1798100744;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=xRBMeh4tIqizgamR1tWQHSh3A4Qn58V2Vim80mgYxyWp1kflGwuCL+lahhfph70KkA
         WsAw5mSbrarCjUNVooxdqqI1LYy+4ER2m42XNmBC5+havRsLmlXEdVVJLtIRq0ZfoqKK
         6bIcUYGre19axYEqy02HiuktqdjcLYOC9n3Jc4h/vyl4b5hUXrXeGSHIHcATs1V8QsZH
         R8S87IK0jvDWFqlPI8Tj9ySceEV+3GJfoMvpTikMQ7V0FWArzw2i2hpGnl4OF7i2QekY
         uar0dRvzHzlLR54LbFhTwmU29fELc1VdAJrzuR84CXlnv9Tvj19KP5m4MAz/RmuHkBjC
         Kv4g==
X-Forwarded-Encrypted: i=1; AL+hErEcSuaPjCrJTDuR4WSq+uyzQEjJiUV+TI+t4uHL9g8lae1opWu8qpXY7Fn03dMTGIuVc7FPdp60oRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZvnGHTPh064Ak73gj4irCSuy6Sw7Geesf19XgmiEcrdkI/u5J
	GMDLOU9hBzR8U3/PDGxo/S1YnihwYC3ojotYZ+XrO32fOm/i9XRBDn+4meeoO9I5CwM=
X-Gm-Gg: AZFdTZcmRumguDzm3Csx9mfD5+boqGRMMHfFKgazk6RBnh0v34udTLfvsJ4KlN5LZ29
	a/dcc0CkCM0UKPHgZyX/EqMGWA08TXbatiU+xG06Kft7nW0Q0Tm3OiKedNc1O4MJpNe0epfrcu2
	Jp0ruo3ThzHTRhJFnGDhKOaOG7GvYPki7DZKSXEJhscj/Hnu8J3fvrUcgZOmIqST7x07iIJBIt/
	LNdpymiLveeaYkUdqtC0b8qupRbTIjcqCYhRHoG5rHrbEwQjAP0RWhobjVIYdWHN2WXwzy4Zs82
	F019HRvfbtWdF28RL4oWLrUbDYhTtDOFeHmCxnT4nu+xAiKgoQAlN7RISa3gKTacvpEsBQ9T6jq
	VbhYKw5S7EUnjK1YnGYtCWsll/yZE7HzGf/Nv66QJeRopjtm04+8Poq6xTbuNSCFyaODYM3WRD1
	SEw+AL6AqZEZEvQxtuJj95C0ArNbloBDuDTbi4+6FBEIxMekg4D24cCS9MbpizJRGGXYI4pW7Oh
	uWNSNdi84BKZA5OT/iUIdcC1X70gm47M0fXTYRJCvRX4NX/acfl+Y2g69GhArPxRd5Tsn1b9z/c
	snST7LV2F+6fz+XgvbNbXz43xeyAWNQvugv5ML8Bfa8FrvCQbdAda9C1KEu+988KhEri+IcQxQx
	rP4OvopQfFfCalCbwbrfDVNSkCuI=
X-Received: by 2002:a05:620a:2a10:b0:949:bbc8:4965 with SMTP id af79cd13be357-94f12b9f026mr167972185a.60.1797495943765;
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e04070bb8sm250936185a.19.2026.12.17.00.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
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
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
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
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:25:42 -0500
Message-Id: <179749594212.2329398.15834224923485483660.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated, otherwise seems reasonable even if it's
kind of a wart.  Makes me wonder if there are similar issues with
secretmem elsewhere making this assumption.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
