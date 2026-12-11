Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010930;
	b=ORoEmgKpNPTGP7XIQdJvwE+oUqptf1x+wK0WntPUFO5m4FYtIvbKUCQMLwpXhEmKyFK3
	 fZUoSFnaiYQYFqQGlvHts0YQPwDKB/OllupWT3eRTBo9HSy/jYkj5U7WLgUL+NYRTQ161
	 dByifMmIUTcN/CKe9yhHXeFxl1LJpdmNtAw/GWr0e5mHnlBMM2exFwpRqoA4gtN7GuSTh
	 BBKLqpFppd591Z84ZF1g/6OKqA40sPtUpMw2f2aRAk70y2N02X9KJX6QMBbuDysxlLqGC
	 WXmrgxkkXYsR2XFwGMewtHtxkc5XOzXGwRh7Bm0QX+LDpHYqhP7uPqCSAVfBDLp+cVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010930;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=rT3u1gbc5jk6sY0tCpjWPdZcHXlLbS9PSgSPc9jZ1Gs=;
	b=oHnVz8qpW2Tvnv40g2vnETLmFm3EReZclDzT6/IHdW8+aWtTO1jcfc7EO9qqb8YJUiFZ
	 VKYxurQ9T88DDhReSB4Y+ywVCzegpIcbra5gruUHIqBewghEhC1xn7sfHaNEp2B5oqztJ
	 0ApffcCqccEV7k3ExOrqO3FO3Kb0Hx9bN7zAdsBl0bZgv+ESse++OfafG8QdH+rmWYNyN
	 ILdYavhIjulKsSMEv7e14UPiFqkul3JagHiWxm/qRsMMlF5Hz+KbHJ3W/eAeMHcPLPAze
	 EzN85tlsaGWROSfgk88Q1a/2s62P/UH+gp9m1f7RlVLV9Ga7YjGWpU7u/+JLkK4RhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEBWDivM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72116606A33A;
	Fri, 11 Dec 2026 17:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEBWDivM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A251F01563;
	Fri, 11 Dec 2026 17:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010930;
	bh=rT3u1gbc5jk6sY0tCpjWPdZcHXlLbS9PSgSPc9jZ1Gs=;
	h=From:Subject:Date:To:Cc;
	b=LEBWDivMOX7yyC5dC2t/pM5U4f02JzSala8vj+oQ+6+olKyQ1PUItSVdlyNdvC9Dc
	 WJ+xMeElG2LZD4GOX39uV38ADEaE+DXxvzTgMNo/0GjDxmcb+iZlwto/Pi3iEglnW9
	 wBvreAOH4WS2QJxauDCQBNehgvJZ69sVo3gkBE31Qn9HC/+533H2IMvV6w1K+ypFut
	 2eu7RQgNxd9wn7aYji1rtEnt2bLGyCbrFv+KnY7MXH4YTRembINI0bb4IWxOU0Z/t2
	 gl7qlOekEdDcxk/0+pS3EB/1ZrzBLbjAjXL8M5Uo1+hhypdjqvlvpoL8fv/39tXiq6
	 pLpX/nXW6eBdg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH 0/2] mm, page_alloc: AI stable fixes part 2
Date: Fri, 11 Dec 2026 18:42:01 +0100
Message-Id: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAOk1HGsC/yXMQQqDMBCF4avIrDuQBBHrVaSLNE50ipiQiUWQ3
 N20Lj8e/ztBKDEJDM0Jib4sHLYK/WjALXabCXmqBqNMp43WGGe7rsGhZVxC9nyQYMwGvVJt558
 0tb2HWsdE/7HG4+u27O8Pufy7g1IurPtQ+HsAAAA=
X-Change-ID: 20261211-pgalloc-ai-hotfixes-pt2-f0046f9ed48f
To: Johannes Weiner <hannes@cmpxchg.org>, Harry Yoo <harry@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Wu Fengguang <fengguang.wu@intel.com>, 
 Haicheng Li <haicheng.li@linux.intel.com>, 
 Andi Kleen <andi.kleen@intel.com>, 
 Christoph Lameter <cl@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

There's more pending but only these seemed serious enough to process
now before the merge window, the rest can wait for the next year.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Chris Mason (2):
      mm/page_alloc: uncharge non-compound pages before put
      mm/page_alloc: handle zone pageset allocation failure

 mm/internal.h       |  2 +-
 mm/memory_hotplug.c | 20 +++++++++++---------
 mm/page_alloc.c     | 36 +++++++++++++++++++++++++++++-------
 3 files changed, 41 insertions(+), 17 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261211-pgalloc-ai-hotfixes-pt2-f0046f9ed48f

