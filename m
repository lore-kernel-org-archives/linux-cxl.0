Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248259;
	b=fYFKgQ7Ab0AMqBXfrg3vcQhLesIrtfe1oaYgD1Mpxq/lIJX7XfoctfF5VXC3Ee8nCmJT
	 gE2CqHsYUhcXJSutapzpFDf4oTwT5paf0Kc7kKDKfYJuyJ13kab3pVN32dN2ZXzDTdhJ9
	 zlMqEO7sMFieDQ/Km6pw3KdvcURHmpeFcN0jb79r9vaAUrGxiEuIdr/64ojZ/b6jk/W6s
	 a0Bu8uoUbhN2/3VaQUm3FtR0cI88Wn4M+Vum9pm6qf0Px+qzC/4Opu0eiFgC/oJkOt+b/
	 E5C6BQlfK0c1nlWN8lAYrGYcxnaebFd9VxofgCDHabY9ufoo1LO2d7o6cOnWAx26/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
	b=Ev/NQtJnexJnkVBmO8yo6SSY7IhI026x1CTwxltarMZ2JkG7Jg9s4rNioSJwyzyKJ0Vg
	 mPcjrbqQbRhRNV9ym8M4ldE1N5R5OMIOGd8GiMKQ2WtMj8S9lvpUEAgSu2bndVBsN5jJG
	 3c1Hbt/pT/2nz9aq5OC2a13DFh1tE6ECj6juTpPQ2Ec8qDsQwPVyDpunahPprOtHCV8xd
	 LVeaIyjaVyCSU9yJRxBYGT5ut1WTE2X92/32Bz/C7VpGiyROLIbKGgnC7bq67ksD8kUnf
	 AAUQoF5Om0zDaJ9I4cfwrsQL4g3VFa7cnsec2NdppDQOcpKWbQoZcYRFNdWLtIebgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tA20zSAm;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673D1606A322
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 21:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tA20zSAm
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92125687442so131187166d6.2
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 13:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248258; x=1796853058; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=tA20zSAmOSPyk23DjE+5pwGgheeMTvIPIB83k+S75BLA/VlRS/HqXUrxbjZyeILcoc
         thHnR4S2uFe1E2K65EWDReIL1Ns7+5vZXCvLr5UYa5kdhxi5pV5EY5Dt5hQcTz4P6btx
         CCvkMutofJhVTIRsVS+ML8XEFG6Gl4rrOwzhFOMGhG/iM6S4Mnn2Fz1L+HedhExhTCmI
         jgYBjZAj4O3tYvRWFoyPNTskzizyPkLYygjEFaeL4VULyuM7nZT4UtTHPNDoGxkV4IAc
         JHZfgdM40YfMMxb+8T+tBlOsJVkdcZthoTC+9zjOi9r0ok0rHbHfCQWHORGtcVVXk1fc
         jr/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248258; x=1796853058;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=h7+bOgof0Z8ph4tzdLIeKZkeoDV3ysgcEhHeE1J98IijNk64mfaFAs5kQ3MnokVHP9
         DPTXvAIMDkEdx11+ryAWne2GmCTEPa4Xf2AVSlv1FL7e85UqO+PDbXMGBOlS12sATzXv
         UjjcquKJQE9H3HOUNKYi5iVTjLnjbOdJ1c4ksU43NFdbCbc7rPFbCPlT+8EJ8+n35jDN
         BIFfgHRhfHWJKMTbREy2GvikcEv6YrCb/8Aak3iPeC2J+H80cQpY8wK87/4KEuhfQBhq
         pY/PeLvHE/aQp/Ejw6ba/uHsUTJckDJm/gOP4wQAVS29mMSmojs6Q9oFvVZRBKD0oOL2
         GGEA==
X-Forwarded-Encrypted: i=1; AL+hErH2DpvFoTtFYmoe44loqJyu2fCXF1O/sZVkjN9iHq9FTK20C7Z2uri5fCmCqvYEWB/xQkcWbdXB8zA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nC1s+QkdeLb6Tqf6t6YePeDkqEQjUxYimRgY+dhcjbEul7JRk
	QFjMQ9Qov9GUc/9ssp/E2OMaPIkn409r3fQ5XaN4WC7LTCsfJ+h/v2Txa6KldrjWeXQ=
X-Gm-Gg: AZFdTZfui+imsWNgmFGhIAEuMP72gXkP0BY3eoruLs59NjVDIFxGnK1hYTRavP2dEJr
	rNihxIMO3h1iXznMUfdqTMvEKp8EdtfhLo+b6g9omJc+vVcPq3vnocPJpMP7KF05hTdBKFg5UoV
	30UozTdTUFtaVFe1AUKXya4BCsS1AFl6y1UgxfDGJ04Y+K8DRD5rj5CDRMXw1Akras+6XgIAkge
	f/bjQiHXd+WKn8l59bCkHuT9tPwMwwf2XF+5IQ8LKJ29bbm1U/kwPWvHyDeMX2qxA7tYGsN0xa1
	f2hq2xUVRO68rE4P1hnQ74aMQn691w7gCwyTxMK80FQ7eRaaLQe+BAUtMVJMtUQj2YyLNmDoN+y
	r6O7YaibscSWFK5DrTEJm6ALYhxENWsco8mIt7a+EstG3wgIaDHxk3Alb1kYAIzo/9mjWrSlPpz
	iIbsbAxrbIk8JRtTt3bjJjCJsS85Dqa+aiYLQWGOPNp/CkpnpYaas8rXZAWuMId3I/US80mdQdq
	mI2gHE/RBki/0gQHiR4jt/aVlamYG4OkFTvFJkSJHnd4QHcYpiXca+BDOpDIbuxQ3IW2AGg245R
	TJ2wX3x6kMSfVyVmvIkXVtszG1JAVXfkHZ4zQ3OimdNGvI/0Ei5ApK/Tnle24AG1ACEtsldgLe4
	ENKFKVbw=
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr468044586d6.55.1796248258347;
        Wed, 02 Dec 2026 13:50:58 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm364754306d6.10.2026.12.02.13.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:50:57 -0800 (PST)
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
Subject: Re: [PATCH 26/32] mm/ksm: look up the folio again in
 cmp_and_merge_page()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:50:56 -0500
Message-Id: <179624825614.2841792.5165852931013364924.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
> 
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
> 
> Consequently, we can end up locking a folio we hold no reference on and
> never unlocking it, but unlocking another folio that someone else might
> have locked instead.
> 
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
> 
> This has medium urgency, as ksmd can leave a folio locked.
> 
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was able to prove and observe the folio changing with a race
and showed this fixed it.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

