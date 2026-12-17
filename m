Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483833;
	b=xfCVkestT48rDA1Ae7iJ7kSq+HegtDirlI/Tg4EVAGRwiaHF1E7Unpd5DbTmvlQ5OBQf
	 Pg7gYXd8Uihv91GTsupk2YaTnTdBNl0cfyqqZucEvr+uY08QtjCZFwuUcilrAHJIEFd3Y
	 g7vB8LRkRMmgQrfsfD1p53ADKFiFHjDndCszi5RSzF4de8+l/1UM9LKnNQdq6/RTLYOCn
	 y9WAWd7p29TRNtOfHLM/9pn340oUtPFo+u/AcZ7wRO+IieJzA37E6DeFleHzZkN6FPL0S
	 zIfEF5tM2Ogn2mWnkgJM4FIxByV+cIFReN+QYsReMumVba9O07MPBw3NO9cCpgbTyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
	b=qn7kgVfeQZGtbS1PYnXGqrHBqHjZ772fEC9ydNwfz+KBu2QUUeCiQXhxZMm5r9KyV9Ta
	 FP1HKhQxXJQ40QS7h53WP1NmEcg89eWHf1cB2SlGdQzlfuLzBsq9Y10MVtT6rSyw7CnC+
	 T7S4KEYNG1tShvG47H1MMzL7groN11tEL0N1x052pSgpjClymMpqp2+zDbc+KcS6QJZ6H
	 mrm8M3OTgWEAX7v9+ita11YjXcbWT9Y9JYaU/8p4E3c1e86n3oDnN9lEXs7EPaScZwKDi
	 aCbt9gJEPD940i/2VU++5fqGW+0M5hQ0s0+Z7ExCQClR/7uaEWGG5JJvVaMHbeBuHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rQawqgTn;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7197606A320
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7197606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rQawqgTn
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961ed97bcso49093485a.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483832; x=1798088632; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=rQawqgTnXFpje/agv6O5yqOri2UHfDp2+RpeT5G0S8BMBdiP8rAGuSfyJXKKihVWnW
         PnHvpLmMDf2JIuNY8xJdton3HPNe6BQcg/w4hVekN1W8754FzsPVX7bwnCCPxFMavt8F
         VuQENsaZWrt+iDs7lYq2gjNGXwzjcw5Fq4vlc9d+N5YAPYqVqf/w7MW9iywOAQpQAmZj
         HINj/LMCyeXiuAi+KdijmhSxyPYRafoyS2CiODdWN+a8wTF6hDGioO1vCveeZs0Xssk6
         KBxuBC60jd7hBSRD2UXYyhFyBbkEgryf6UVqKaAhVHiMOSx7M3TLgtR53MuUaLyusx79
         rMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483832; x=1798088632;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=DtsJy8/E0EGErsTpHjFIaEfYCyJ8dgpvhtdHVdOo4iIr5JZqo6UAndrlCfPNn1Lb13
         5Rj8UCYU4oAUAsdei5AisyPVOCkEeF84FkWxUdpYSl5HR/IC5ikL1RSA16HvSMpNOiLp
         XSgalqJ+Iams0BVh3vM/mwBghRO4Mksy3kuQXWHxyIiwz8YWcKj8B4PrxVZOT3ZrqlIG
         7AXr09jKS67Bo+tDszlJ5KyyAS+xnEE++FEMldh1aAJf57M2qX7kfLd0k8wbPKJBPPPk
         0aNtoCAT8xSj3Fo2vTX42r/lENBnR4KQZOP+iyWsbhLJ0LtfnGYydZ2WXBrkr/GfSnof
         3uRA==
X-Forwarded-Encrypted: i=1; AL+hErGjQZ8T63rQOGl16TzUt5qs4YeabRGRPY7mnCE8EKjJIS3vt5WN8Ei57KdCUB6OYXZqpR42WHqI4hI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHSIo21lYYD/jjXCRKDWohDnJf4a8Zzi7lHWB65TWl3Gu7g6M4
	qyRY8ndXsgFJpjLhFiAZ652a/5qGdffGvR+yboSfDLKGvMx8i9NAba7kmNiGWdL61fQ=
X-Gm-Gg: AZFdTZd4ni2gdSEZIaoQIwDpTGM+xTt/av/oMz60XXvV3g91Uf09pk3Tx1AXquKxSKb
	tWyYCJ/N8fcoISNViEXBnS//W4MECrzm8i/fWgqjEM7ZiXkAuQzAF6EoFMydtH6672XBnJkQuUd
	Q0k45SoIg5Bp9p8X0jugN4p2+Ok7K/LF3SdpCybGJrIOcjhzFbvAnqjQgIjomshtQI9j5h57tFf
	ic0vrMOWHb/nNZMkVFnn0aFHoad3yilyx8/DbcgENH//+3yvL4BKOM+pFcdMhmjc3VkNS5iD208
	QZjDqzzXqhTBqVB8blZD6tQfgrHjwMVOGd8lbYtBG2M110EudX2SCSN5KLd1BFV1wmeGL7wneSB
	BwF6AEPm0wStTRWbeihNCt8l0TrOflZx/mLXMLBOASiOfmcHT5E+Q9jpGBgcGwhXGy3Rga0X1zn
	femiwiCj95RdJh19yz3w+pcgVdk1fHBHmJ8zZKJJpjGAn30JesTEr1b4ZeouQLy4seH7GjB5k8s
	H2oSm1mBIKnz2cp4T7BG1G+gdeUCCf0k5IIzOiH3IN81Nm21hHjo+5JLuP2+MKVI7X4nZF59un1
	3veEPZqF4P8iE9iqF2QCMLEON6FUuKBx4EkNEsrHQb0MFFnmbHm2FO0WoDEkdaEkq2P5ZmRQWQG
	RP0BkTrKsNh8LHU4oPjdqiUtBtL4=
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr111864885a.35.1797483831858;
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm35832766d6.23.2026.12.16.21.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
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
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:03:50 -0500
Message-Id: <179748383039.2329398.8246917715268221122.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
> 
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
