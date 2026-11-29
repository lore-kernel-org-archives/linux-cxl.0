Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983374;
	b=a+UYjyBPrnPBE108PTMsh3P6S7584G8ZuTKUzqm3WxciSszVojA/A5ONEhL2oyGzsngu
	 m2m6jCkKdqyBAihkaDySPrwdDly57CKH3BmyXOcDRTUOLa9UaZ49p++yWXdTisp9DVOrJ
	 r1G1X5BpUfvNvwx+vJLma6mGhPEmawpOc846C4OGx7FGAWEaI7NmY3ItpeuQTbUZz7SzE
	 cs/dibAkkXysSCsh1b709gyKTcuPH6hZOpoUhomnQXIkCzwEKTELY1K9F6XluROwDtPZP
	 tkoWYoc2IQJtjW0P1ipr4d5hDoU+W/HSl0naBHbGzb+a4SVMY9zIfTXinHHZD1vsCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
	b=RJSxbM/bgIkOckEhl7Pjr8qw35+KTdwJITDfUe4kvbjBxa8AlwZje2F81J+p0j5hL2q7
	 Ja1wuJXM9Y5MelFSJxo1UjhLEoux9/2Rg5/EtwBwVwXIb1vCYGot7kaU9xfT/WdntS40u
	 LqGcbXuJfmB1ELsqbTorlbH7C/RrlBBHtAhPtonmza2WOU4RRzIAaE0KUWK8idFUThsd6
	 zoEKYFzgP/4y+VKJT5mUH5TjTg6bvp3RzLivmZZOgBiLQBq1JXa3JYTaPnjHGdoTz8Q8W
	 L53NCAPabSWRHfTm1zZ+2aAb/BUicUGOWu9DxufG3oJRCh766lgUBvAQvBvwmlFLw4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVzpd3zy;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50DF606A330
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 20:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50DF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVzpd3zy
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so83818945e9.0
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 12:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795983372; x=1796588172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=kVzpd3zy3VbFXcKMuN55lUX0AHSsRXTGQbPoapCku5am+XtDxBy8k+VAixmUu4+yvc
         U8iaMSz7p/Fmp9pX7jy3jMPjvdbM1rHr+SciiHuoXQ2PlaNPVqHwXoZOgyIkHEz91jRA
         nECBpHnwi9mVSqto52xHI3xWJ6fxDsYY08JRvdb2LKCuYFlTjrpvHIcZCTL781rTvAjw
         fUFGbm+xLbxxwQ97Ro4+2pmOGwGlKr/ABVe2PePgLIA5DGYDJOtCjeu1l8+KfXJCDNFz
         VpPSa+ed43k3Fa8B+7d5TFdGRZH/7Jkwzwbn00Bfe9qQaB5yuK3R3FuX7CuE+2P+AltD
         qE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983372; x=1796588172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=RwEKlpu9jpzj1I+X+0bfZ8vIe6AwtenJRk6xXWFXWaXPVJxqdalbdv+5DeARGKSY9V
         yLxxEbC2cdhkeYKYhDIfqK71iD3HQ0oR8hFI1qlecy2MJbefa+1Q693KCfJX0NYMk9O/
         HcgYgt7NJBm2K/gxw4cMEyJ1SHI5+M7fP/dJ0lITH08T/W+y8D1GjJx2PRF3e1+j+nO6
         sSNZNTDEWFR20t1+kA/v8AppOQ9+DD6mkRbwMoKr7n/0XqV5vIkE2ciRmghl/83DOUnv
         lxP13uC0DgsA1nmO0qBtYMaXBIzL7vn0xEmOR2I88lIGAnFqLSpzwSYDlfhVicFd+Grc
         yLUg==
X-Forwarded-Encrypted: i=1; AL+hErFXZ13gs20cUqcMbmPMRj/so9yZxD2zrvghiXN6EBV3JILJG4lBhFf10kbkoKtQJMSFtaqGb07cDFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KfhgwHHGBILPxUbepMy0eYljDVf4Y9kVks8/yT3r/c3eKu2SD
	LdpLCBhF8ewBd0/vVu74fi2dwqQrmo/Kwbx4rj8C/GBrOg6h6QdgwM72
X-Gm-Gg: AZFdTZfHNYz4gtMTnCVz0p69Qh33rcVEjI9y1QmCh45nGgAdhAF0z09vvVZAkIpGje8
	imc2lQ5WEF9voEMhllT8M47girkXr+82fDqku9Dg/UbwndXkYWvfr+i7Ngzb5syece/5fMvSln/
	chNw51oWEnqj/5hc65J+UN3SSoTtufjTggbEAbxBAH3R9xH+ef8Yy1K64d4j0/LT58C56ZtA/+H
	W78HWZO9sUue9/1eVxi80WgXIp15CfuadlQJNzRFDKbPiX8WEGO17gSorg1xOm2yR8wgDFC4em6
	Of77/EdNEt2/77tHJ+wmPSVcKyAyG0pCywh1ldyE2+hW+0rbCW7Vz10oMamm2Rnsc+bYbVkHhkj
	Gx23kPCRE7VQgmA4LlYSWqpz8Ck6LINxdOYfenA9mA7Kp6X6sXcYRKRZng11dvB0KaeqKyRtoyJ
	01gwxZBTW8jZiQq6W2nLhnZbaBNbpqzZ86ZMJVE48dDNVzUybt5KVinikBQ/M1J7nzLNvAooYfo
	yRwFLdo5znnlcJuuFKkgJ2ToEtlH7Z9PGNH2DodCuxB0aY67FKiXE76vWpYDylOu4shbymOxSx0
	5JWqQEU15b1hilJEXNAHLc35
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr673569435e9.22.1795983372220;
        Sun, 29 Nov 2026 12:16:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1369686895e9.14.2026.11.29.12.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:16:11 -0800 (PST)
Message-ID: <8b84555f-06c1-4af2-94d8-5fed898977ef@gmail.com>
Date: Sun, 29 Nov 2026 21:16:08 +0100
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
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
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 

maybe is worth mentioning that the hang also needs the range registered
with MISSING, IMHO.

other than that:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
