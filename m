Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249148;
	b=5KHz/3916jmxBM2kg16U4RkSaScR5utZwEXzZw+z98fI2qbmYL9dWwVuUdt9N37c0eRl
	 W4fSgzpLCkeZ6YBBX6AwpRrqcCBc3kNqjWKxa6U4F+b7DQXEt5Dwvp+81TLtlmTJ3EmwM
	 1qRCBM5aPP2PQE8EKbZpaVQltaGo0JSCXDdM8kqWQkgMgohVD2ciVFXUyD/DEdlOrk59/
	 E1TqQtbfIvmNmXNcKFIIhhWFHXbzrexYF87+rtqsW+FLRNJ8U633q6qDph0Azh8g8ywlo
	 jFPn1dUjw6mIcFXld2G15GC3WDliZpPAql9gQ0JnqR8Sv3P2j3EQjNXmRCL02Cb6EXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
	b=oWymc1JMrG6Qbo939tGsKcaoU1rRLvNmMAn1otJHweuXb+VzfJrO1ubAWmPH0GsIJg2D
	 Hvw8FUzukmZ0Tm9A9ghJoANvyHQXHPB+0raFxgsziltN22c5cMpPG70V2lf+ieTyL0sRO
	 w5oezbVkGO31Xn+/WYNGXOKqez/sCevPNK7eMvqI0P5BYBFbns/RmeJeoqbaIPIoeak8n
	 oZ4ZeXB1OtZAVYqDBlqsyYhIh9tCaHUPtJk536O8vR61pp+/kF42+B+ASCPFEtnYwC/z1
	 pM7PbOU2srM3M+7WVrKCxlV3HVPh6wsUhMkKyHbaXLYlv8InXqFstok+Pz2ShEkLVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TiMrGq8C;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06482606A32D
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06482606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TiMrGq8C
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so117088056d6.0
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 14:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796249146; x=1796853946; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=TiMrGq8CFk/y8VVQfnQAaTgdJXF56BJfYI/GdHZ+MMUvvJX/hBJVHHKSPTupspOJeu
         wjEu2lc+cJPocxE3LwjDBAot732hA1m0dfVHi898m/zqbdxXdQtR6SewPbIGQY3X9IRA
         Y1d1nc0w09E9smZyM49dhnWqVgvtaPFV2Q8Ky1o6IqCLI6+WF+6aCfbKCcVEE6etqHoc
         27q1wbU1WviFI7yEK9nDXeA6+5cifuMKnqMUFQqxJnJsM23pFo3GZ9EI6L8N2ucUxNPL
         ugPSMUpaFbD+9FAyr+2qi6PYZqjDmyHf35MHgdCtOTpoWO/7qV0ZX40AWxtj+VJ/JoPP
         2plw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249146; x=1796853946;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=Np67aPp1WsG86qzDbH+u/FxUWVDJ1di4AHbZYQwGritR8YYpFQIZ4MfmtoRgRMHvAL
         /Ien6c5QJznd4BEx3pphPoAVHJkrju23KxlktjeqP8+CsJ0EExX5qBTfyxrxM6rXuDMr
         cs1N4Xu9T2wMFo13UXlvFqojlSKxy+DGFxvDdLLH/+m4Jk1V0uSl2XTF7vyuoV/1nDQt
         AK2nwQnk3QTdxWIqm2aVvvhJImAsfDVO0uIX+wucm/rvlg38Qw8p5aDjqVPjTl2WPaXR
         hJ1GAWwUYgnoT/uM9i26oxHn74Pga/nVlF0zxaBDvBSg5MPH24+V0Qf6DUXNMGaTaoAk
         LM9Q==
X-Forwarded-Encrypted: i=1; AL+hErH9vXQr+9cgnlbEAAnYexV9TZvR0QCyH/kVBagcqXyjNBkOk0HucJpeQCacDDjioZLPO9BEj+ZzywI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bgj4lrkhSIPlBIAQGbQKQ2YBHk4Ta+EEfC+NeTpZ1y/e8bPBN
	/vtlIGyTbUmKF9ITZXtuMz7w7I0V0QCEFA3wPNE3bQEZpAy8xKLYABoEe9Swsp3imkY=
X-Gm-Gg: AZFdTZdR15Oe4t+NeckvX7NL3vcMK8y7HvQQ4ywTFtO0ypxbdgPE3v6EbqEgGIcGLMx
	gB277Xz/cSAj9No6/Cgla2/QuqJTz2i2sjeVFm+pt+OphsRt3WKIeJjZaVMGdp4RCMxdT2eP5sy
	L2pTMUKVca8Z05U1SckgjluEX3LhJWcrjHcGWHqWzphQpEotesLJwEdasdNDtQzZQZRr7UVGhtk
	LKX+6jkBCmhqeBtg6BWDBnerNVoLcrsii+q93yOmaoH5J/MZ99ShEScAlAO2hzzhACsxIAprzZg
	13ul4zLCRyqP8k26CRJAZl9Dy4YE58FOH9Zjj2/seXp3cZYlfG21U9QI1w4EhUKiyoG44m9jxyi
	VANT6PM1Aeq8t+9IY+MIrtTf7qNn87aPFtWvij0qHTWtGS5YdTTUH34zRtgpKoBKyviggZLxrRC
	My+oavglB2Ovl0x4MENptEC0p9uSX0BVi2UrQ0o56yJ4CR+IuVcLkc2USPlVANdKSGXthsfLz1t
	zgUgnd7j8XNnLeFE0ZF78mInMJYi4nvvg1hRph5UCF8dsbdzUPC4qH4xNbNvgtXhbZzrX8tEdbs
	mWcSlrnVCiHcqyWgjCvk5Vme1LJflCXwM/11SgVp/Z8fkL9e/TSYX/lGKkbzebQezKKsPl22gLk
	uP3shcHE=
X-Received: by 2002:a05:6214:40c:b0:91c:81c4:e662 with SMTP id 6a1803df08f44-921349d1bacmr779593116d6.8.1796249145707;
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217c38f19csm214766566d6.26.2026.12.02.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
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
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it
 to LRU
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 17:05:43 -0500
Message-Id: <179624914335.2841792.4127747354008823986.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

