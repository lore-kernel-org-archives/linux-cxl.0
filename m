Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451599;
	b=NTQ4pF6AeAnh8YpSSH0XXWWyJTL3giiBeWsCdR49W+BuHktyBGSGN44OQF7VNP2Rfxgh
	 zLcdUY+7h7xRCO+Yf+LZTA2sRhmI8jpoGYIqBk/S5mj6X+vsVHFW5zx1+wqb97nctJU9S
	 nFUpErGYsmyOw0JYht5AhAz3DcNcGnCie+28k7PpHf8T9oS3gKcCbCqUFx3EA3tjDvU8R
	 p48CJBy56lgurCVwNOqJdp0BoNoIVIKp2y+e6oQiga0z5yY3UUXjeC17AZfeFyVGj+JAD
	 ln9SAY9lsWFcM/aK8EGFakGtKoo277lzFTBbyQqFlCMrKvj6rqFZqxKh7NHFL6wFibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451599;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ct+Vnd27pYW0Nf9edfitfy7Fbu6MiCtLRtTdu4mJf5c=;
	b=yfiyWGbxHaDaCd+49+8sORamU13sCvCz526ivSaeTLj6vRmipEpkHc2dfuu8Od6rESWY
	 NnvXszqdx8VIKpZDCq+QGph7fq0cCnCT12ItqoRhV3Ss5+v9/APSm2sJqZMgUXi4n6j/U
	 66jQ6h9Vsk0fpSE78l7GffgkISkhiVpNrK5VuryR3x6t0oqKldf13tPVkvOBjY3T+rN7v
	 33j2HTlWMr5EhdM6uRQiBRJP2LbHOmyC7eRiyi3tT5az4KEySMwh9DlvGw+PVPwT/qnZU
	 znWv2JzKXMrNn8X1wS2+726o2ImKtr0GPAVtoHi9fWwofEFY6xGfEBpk3/Hc9/HpCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xb7/6bM+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AED1606B550;
	Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7/6bM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE0D1F0157E;
	Wed, 16 Dec 2026 20:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451599;
	bh=ct+Vnd27pYW0Nf9edfitfy7Fbu6MiCtLRtTdu4mJf5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xb7/6bM+kTtjM3IyaS3vflUk+qK/pVu//9FETn2MVxFZDsRnR+6c3RbkPqpUVvpLf
	 FYjl1hybR5fvVoeYOfGQ3KE10405+uZYsJ8R29wYHwoJAA/e9QHhguUPmJa1uYHz6t
	 daVXd3cyA/RhZW3/kQUGajrnTzUpa8BGZ6g3Et1OrkFmAD+GSNplYjzJ2bF7JojmbB
	 JrgJj+P0irzWEoEJLkbik1uszeCsf5Thk29S2MXNq5CmVJr0CNWnnop3xnN08ofAPW
	 HMFKvNTaKjF8cDIoecmSARCC9EifwTjyoooM0JpBgY+JVzcj88bO8uaxK2cUGUYuHT
	 tIKaqIDjRUxiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:13 +0100
Subject: [PATCH 13/28] mm/gup: stop populating on a fatal signal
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
Message-Id: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=964; i=david@kernel.org;
 h=from:subject:message-id; bh=JOetry98sMgA7uiVV7W0QV+N6hmPkzgpz9wzht1mo8I=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVYFytsNeHVnBt7zrbf5lli2LEV/w0LIzeYfIh3f
 H3f/U1+RykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpADf5EyPD/h8rRLS8vFLCgnu+
 1FziiO7Jfy77NPjo92kyZcnPIm9sYmR4PWV/6x7btiluU2P9hU58Xiw2n+FS0GfJlal8WYcDxZI
 5AQ==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

__mm_populate() ignores errors when populating if ignore_errors is set, and
simply continues processing the next VMA.

That includes -EINTR, which is returned on fatal signals. Consequently, a
killed task continues with all remaining VMAs, getting -EINTR for each of
them.

Let's just stop on -EINTR even when ignoring errors.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/gup.c b/mm/gup.c
index c7fa85a4e71df..39eb0eb01b67e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 */
 		ret = populate_vma_page_range(vma, nstart, nend, &locked);
 		if (ret < 0) {
-			if (ignore_errors) {
+			if (ignore_errors && ret != -EINTR) {
 				ret = 0;
 				continue;	/* continue at next VMA */
 			}

-- 
2.56.1

