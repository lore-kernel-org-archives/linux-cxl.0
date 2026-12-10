Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905361;
	b=LQC+niTudhQ/9zFaql8RAOrWEXeSC47/tSyXXkWyrIrE9T+ist3mTqpyBxFkK3gC2ttU
	 99rimcSwUaSyXJQzV/SH+/uA/Wsa+kkrwdR2dPObRre3+PCE+i+nCiK9YHgrm3lq/m3+T
	 WWbzcnm4gqaycbBcLvOvFDghzckISJC2hErLzc4ptEd4EayhE/agkoHEzZ8Vpy+j6X3Kz
	 DGnslmOpKrFpjXBu1B1+R3kTzxXJM/Q7NgoagFkEUju7xwo0MAj5xTsGgvB1lziQw1Vnx
	 gPYKuPGYi4IvgHxWdhVzfW38k9pu46mmsZ5TLDa5y4q9YBMbcazpjiEtsO4o+rVlCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
	b=U/Z06qtnZeJUbabKcNFAALyq+DYtbAJK5vkDn1YOe0WZLw3tFz7YktSG/hKrDNenb1NV
	 d7slg0Q6iZiECSYTbYQBMV58DzH79UQqjaTkotz/Az4lLTGoCosVIuKEA5FcMkmQB20Et
	 Y88oeXUHpRZGMzW5/s9MXkqkxL3klA1gwMQmKyYELJYtrmKSaCbUfE/ZvtoJVI1YcPWpJ
	 lg6p+41U8i4I2MisXKBNCRRTZ1jwpyE5ZiB0tjS5wmhkGEmq+1Jt47X20vwuHs08cxN1h
	 zVe0zVEJQxMn8m+tgqYejN2Tuj9W53naDTfajYbDV12GokG+xyab6I7yP7Z71ihTyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=m2U7OxqT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C404606A32F
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 12:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C404606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=m2U7OxqT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso606087f8f.1
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 04:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905359; x=1797510159; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=m2U7OxqTdlWdHeBVscj8E2iqQU11mHlxKLJmsm3fc3TtqDsf4u8J1Jq+HN89NLbsDM
         6uuKBA7Gov3hJZgaIakjAYlBRIrB7P6YfuUpNmrNV1Kj0ijgi23Bp7N332DRTXaUe1s1
         fwrWJLTGKRLttO98JKA7tlOyXlu6Xkw77breJqxafeuzAT04j5MBLfViRM4MYDF/rnxd
         jG87O0PzEotpnjp3J1oR1qYEWzopDvwnZWGVkW28rsUq+El1r94MTBU/p0roco5B+FDx
         gQafpIYwFDqhWeqymmXIADV/rJuxqrDY2l1/sWbUZhcBSJpunmtExhN9zkF3wokJLAUJ
         TY3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905359; x=1797510159;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=JXHVKb3PPHnt4eDqPaiMKMMxv2MU592pcIFzlFxAMH59zvTkJudtL52tD1udS9wGPP
         KrZ6v6oClOiEB3IYMVg7rqRJRzj4Kv8kCdKy+Ut1ZfQn71ip2moai5iJj3j1FGXTzpxX
         CHuy04fcE/23JXqiwjFR78q8uiALCe/eO6nfEUUvUDfSQs84KNWVfZHTEhoVFgrfrNAH
         tVVqI1u9xS9dattaK+d2/BE6dHbeNPT/s1b8qmbMnVFYaCUx+dniMfM1ve7TfSGA/AxW
         NUpkBp8kGYctR1L6XarB2G5fmiKHgrXGZAfeuGYoULjVlZqBOUYnTGpqhxOYJj5oB0sX
         l5dw==
X-Forwarded-Encrypted: i=1; AL+hErGA4PL38EmQDHcxo+9ML3qnRdRI/jBqv5dPbjovfV2qIsyKLxXBz6spXx5O9FWfkN/men5aWhcA4mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z85omjBQSWQQui9j5y+R7Xxl+nm9sETCMtKd7gAP9wX/B7dAGpe
	q2ITItF0e1ZivWklvWeD90nOwZeeZZZDzTRS+7pqATCDMCEqhL5K4QmOVETATxkjLo0=
X-Gm-Gg: AZFdTZc9uAAt3GBlppYwCZmJ1ntqkfRx9X+/kIlEac39aCi+WvmjEwdh7hl2Z1hjqhE
	23icx+xV/kcfS6SKzv4PBKMqHcM3ylaDp6coOjpCI1qDR+/ByirBS3/TI6UKlghN7EuBl58bQWw
	gKheXRN5Nkk64ujb0NJL2rlW33JHW8JUDvHM9g/SXEBomDm9YaA6dq1sT9STj8ODS81TyHPENvv
	JQsJtHuiG3ynYqugzegYFXwdHt/W4ndZLE5q/t9peIkHDRo48XeMh87YYHxS8ixO9/6LEEIpnNX
	7fBsNdUW3lr7G8wsicrwEBBfzhaT4v7TR/sXSi/xs/bkCoji9ilcYzrPmOVh6zKKvoG/edluzxS
	inF8CtW4HhBiMgpLWD68+QCOxOlYqQ1Bq4aOhGNvWhWvjiQ53NZVCvZ2FefM7ZJOrJcfwKL6RDH
	t/le0fx88sEIpsYOshWGIUdyz4Q3dZWs4C4lbu1ewxWiPA+Ewv0p+RA2V2q9b8KaJ9C8EXP5Yz7
	EAXneBLQSDr1y88BGUaaBSmNC+f76ZAxMlt4jQakZya4WD/Tg0RBpMMc8cH1yFfR4TnZC+huvJc
	2ERTGNO2zY1t5Sjnx2gfhYw9vKwdwRH1mPYfPL+8nQSi7kq7UowcHQ/LsmSuCAY=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr49429695e9.0.1796905358881;
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v4 0/2] (no cover subject)
Date: Thu, 10 Dec 2026 14:22:26 +0200
Message-Id: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2ZMf0iLrLyHcVHaURqBmhaJh
 HB3AytjjNu3+N4CmVKgDDVbINEUcogD1KwsGLjWDjfC4KFmILnUQnKD9zZieg5j6Al9yLbpCIU
 sLSllveYGCgaPRNfw2tXzpWDQhjzGNO+TSW71vzdJ5KidrwR3qjTanLKbu8765uBiDxs5qQ9G8
 N+MQo4VWcMb0RxLq7+YdV3fKp/ekAABAAA=
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=3734;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=N7wk7QurY4zneyZT0vv6a7gvnBSBpgcOxYOwBa0c1wY=;
 b=NFUnoDqhG7x6vxt8Z1FBFe8qbHJV6TsAMhjrbCejnaySgD4dNQUqzlINO8TYEUJ8gUt1Yoj51
 Mekp46of9DeCuTKlHlQUO+20HALBgSjrImngc2zvPwbes9pJdorxnKM
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

Changes in v4:
- replace release_cma_pageblocks(), which took an arbitrary pfn range, with
  struct cma_pageblocks handles: the page allocator sets up the bootmem
  areas (cma_pageblocks_init_reserved(), or cma_pageblocks_claim() after a
  KHO boot), decides then which MAX_PAGE_ORDER chunks can be released, and
  undoes exactly that in cma_pageblocks_release() (David Hildenbrand)
- KHO no longer touches zone->cma_pages and totalcma_pages, nor looks for
  CMA areas inside bootmem
- retested in a VM with the same scenarios as v3
- Link to v3: https://lore.kernel.org/r/20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com

kho: allow disabling at runtime

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5), which drafted code and changelogs, addressed the v2
review comments, and ran the VM tests described below.

Changes in v3:
- rebase on the liveupdate tree (Chris Down)
- release_cma_pageblocks(): return the number of pages converted
- kho_disable(): subtract the released pages from totalcma_pages (Chris Down)
- kho_disable(): allow disabling after a KHO boot; skip the MAX_PAGE_ORDER
  chunks of bootmem that intersect a CMA area (Chris Down)
- kho_disable(): serialize with a mutex held until the bootmem areas are
  released, and take it when reading the enabled attribute, so neither
  reports KHO disabled early; check kho_enable before taking the kexec
  lock (Sashiko)
- retested in a VM (2 NUMA nodes, DEBUG_VM, lockdep, DEBUG_PAGEALLOC):
  disabling on a regular boot and after a KHO kexec with a cma= area
  inside bootmem, concurrent writers and readers, -EBUSY with a loaded
  kexec image and with liveupdate=on; CmaTotal, zone cma and the CMA free
  counts stay consistent
- Link to v2: https://lore.kernel.org/r/20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com

Changes in v2:
- release_cma_pageblocks(): check each pageblock with pfn_to_online_page(),
  switch zone->lock when the zone changes, skip pageblocks that straddle
  zones, read page_group_by_mobility_disabled under mem_hotplug_lock,
  cond_resched() per chunk, WRITE_ONCE()/READ_ONCE() zone->cma_pages
- kho_disable(): refuse with -EOPNOTSUPP after a KHO boot; drop the kexec
  lock before releasing the bootmem areas
- debugfs: read kho_bootmem_cnt once
- add the missing Signed-off-by
- Link to v1: https://lore.kernel.org/linux-mm/20261206140340.169986-1-avi@lists.scylladb.com/

---
Avi Kivity (2):
      mm/page_alloc: add cma_pageblocks handles
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 208 +++++++++++++++++++-----
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   7 +
 mm/page_alloc.c                                 | 195 ++++++++++++++++++++++
 8 files changed, 399 insertions(+), 43 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>

