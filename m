Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106541;
	b=2IpWss7ML7LP/y7++To1aP+4HmB5mqgfdDZM+qeGpde+Tmvb9wSyGTb10F64EWr0fEiK
	 Tq5fJEXFYUEVURG0krPg/nz7XWumL0YfHN6A5VcYimOI1h8s+IBOXelZYWT3YUcB+LsIM
	 hqs1b0yQPbU7vovw8jkD1BtoCs/5TmWN3d24AkvDmILi1HQVGSEBKyw/a394CAfVZvtRF
	 ow1VWEUEvGaWqGPefRJWet1CHJNy2ZMWLvNgJ8cs9o+8TUurN9kwuD1YsvJpXbe4KLcAQ
	 grUcgWhRjuH2d3RbZ3yGuEL9Hz0AzPdB4ZlEvMrdx/odgsHW4MIQSI01ecfdRgCzIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
	b=mFoCaIoC52b4FmqO5MDJCjjZ7bA6cwu1xP7QH0T/i/485d9QgGY/NcNeKhGVNr5HTs+g
	 rFWpZBSgssQFnWTV/8Tps83Cig+YSEuLZiz639gVqhxhjEuvruke13J8T3DDDRQkCknGB
	 AV9TbXiNze0qgJsdlpVKIvQQm5W5EwXr+Yx8QssJ2VEDJMRtFrtkO5UbmZ1yxHBSapyYl
	 ggpvb6wdOpWQRTvbM+TNWo5pDEPHh+5l+S5fC13zOkoJBaoRzCtEZPuzH2HrEDxXrWer8
	 IsF7MmQKbiQmjBKf4RlvCBD9QJlqmRaMUVZJMWg/TVB8ofeJeG7z5G6VJqiFRJ/LO6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACvP7hBX;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77697606A31D
	for <linux-cxl@vger.kernel.org>; Sat, 12 Dec 2026 20:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77697606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACvP7hBX
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-536c8f958d7so14063951cf.1
        for <linux-cxl@vger.kernel.org>; Sat, 12 Dec 2026 12:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797106540; x=1797711340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
        b=ACvP7hBXsaXlUFBJtXRQP2dJJ5LFTQmEmyOiZ4yLDezBaXNzcxAWqUIMK45Q+RQ/Mj
         pnZzqFM7LyVwxa/b+Hu5J0WxaHuXxph8n52QFiu9/CXNP7Y8STdfPnU8cTDFotegj3VS
         wZQZZLR4/xqw1+1R5CU+eUKHKA0+wkef94cHgOBGayN48F4IAToY93NMgKahWzSysJE2
         fby1/Pht6kgxENEJeUa9G87myxAX91uVM25YCa9kEnylEJc6ncKZyMpb9fMKEEzZjXOO
         J9ks6VF8PDP+BL5fWdfsrliaxyGjX2CNn5XvbfsT17wdTfbL92vPwm5KQidWiYpiYsef
         oHfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106540; x=1797711340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
        b=2lmGk88I/V5B3GjMXaYDywxuiL/gxiuSWLZa9XvdLymEU4IVWLLVlJsGN50wDQNN45
         4YvExwUdxv0u1PyZVhTrqe5IzfvQkJR0dm/jlqnSHbk6DYDNdN0BN8lK8BGhxGhM/2Lr
         Qud8tlooQPEHDTf/fcjM606QwNUW5SyeBcAqIs0/AwyiagvjpD37XpAAuACk9My5LX79
         4JHfmxtKmpTDf0yGxQnDUN8/v6EKHV2kDZtQAyM+JxF2aTAgGFOafQnUXEIl8iuTLlJj
         omUJs2zMaec69jnROp+a9qBL+bYe3zXs4QIEnKJKAVkiY/aDtHwyGk6GSWUzo0HDoVbT
         HgXg==
X-Forwarded-Encrypted: i=1; AL+hErENVT9K29etZxJTK9y82S3MIkbmIQBWaX6vpqTVz+HJrxxJSDe+79OXu+VCOC+VUXefBxc1Qq9QqTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iSgCHFCGYwhp5aAZak2Ut1XF1MFj00XXUBsYv2EWj8pLwUFve
	OQJ+SnPp70omvqdWPlLVUMDhKPkEJFbPoxbFqFtyMqnAl1yIyV71BYaH
X-Gm-Gg: AZFdTZd97ZuJHGLj8MnMNuX+h5MtePLkT5q3S5/oCfzs+HFh86nptPRtRwl9KdA3m3n
	QYO2WZhwTPiLZmiS+MPRAUwosU4zyPaGQMLHawrsiS+EigKrCYA+F+gnBFZgQFGCWDeFxy7JtBY
	bzjaBrBLhLcH9aiecSqeaxHRsELeKvY3qO9+ZINoYb/qCCHNM0l3Ehg+8DcTIReJ4pNXK7Rlxm4
	74wfUG2RYpX8M+necES2JV8DmhROvNKNn7xq8YMOf+IDjoFaOOBh24H8iVdF0wY/uG/6I4BoJ5x
	65wbmXBh1T8po2wmu7+6TVXy070R7AkOTX97d0M2u/uMKDqys7sTeHb7r3ghWJn/ghQdyhuSFio
	P6V1rPEgMYKWmAj9/VAOmYUvi8m3djwbqFFzVHh2k56KmkE/xoaR36Kry6sUyTBkE1MBPqHdOqc
	sgQmHMkYxVFAGvSVC+mRABG1AArGmdCpmd9z/SWfQcYc3K/CRyEzk89xLYjbgyHWC7/3311mgP5
	mfWlQ79AY5hpV9nl8JAW+JlfdLZQAH/HWFEyHt6GbufJIj5e1wipOEVWgXCmkcvAF+3fe+ZQbyb
	THmtktuDw6xmD/XbnuO7jo+THw+xL4pnVGdOv9D2EayxghVjNihJ2WzupvzsL6+bMYr+gpAe+yZ
	RVyx+
X-Received: by 2002:ac8:5d88:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55eab5806ecmr32367531cf.15.1797106540329;
        Sat, 12 Dec 2026 12:15:40 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405713685sm811256d6.4.2026.12.12.12.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:15:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/memory_hotplug: add kernel-doc summary for try_offline_node()
Date: Sat, 12 Dec 2026 23:15:36 +0300
Message-ID: <20261212201536.20-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

kernel-doc -Wall reports a missing initial short description for
try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 mm/memory_hotplug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..37ea6f8dbb33 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
 }
 
 /**
- * try_offline_node
+ * try_offline_node - offline a memoryless node with no present CPUs
  * @nid: the node ID
  *
  * Offline a node if all memory sections and cpus of the node are removed.
-- 
2.43.0

