Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847625;
	b=2wavh/SsaHNgAi5Yh52rY3VRncdoJ872aVpvnOIcDZ0T10EqNwrqUk/9EU2HpcUWzpPy
	 uNt4nQ+Tbb8l/P+k1fMRTI9IgjuAA9tIU4XI5kuwToTbM57gM9n5ynLMW4EaYPPjyXyci
	 CjOnZVxkjwS8Vnr/hg4c3jGS8VbrUokrQT86nWWc3sbfdpxqSZsm6+mxZh/E/Lw0vRJTF
	 NDtMp3hbAibqyfeIo3H3GbL7vzVYseq/G3L2xco/NLiAk3qmVdKzuBa/zVFDb70Wk3j/L
	 AeeCGCnn32TE68nKCPlMWlfBJrzwAtj5tI82KsYouTKMxJqFjA5JEIr5Gu64XYO42gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847625;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i8JqIA6xJ0aGn5I2uOk/Llt1RTwtrSrJotT+mIbM7qs=;
	b=zmF8Bzv6GNeby0ciFCgsmhjAdzSGBiV54Zngvx3pnsR26YC2CRqIq7WJ+cCo8Hr4PhKy
	 w8uglvqdREUrMLyQaNDUxlwnm3eB7VeftI/VF13HV6WOS8mX47nkpI2asol4/LrYMFDJe
	 ofn24YTweCkkmdotQx2ip+Ak2Eon0QiyzCHYmiPAZKUvs2eeByelMXbtAhPusFhXj68uI
	 jd5r3iIB2aQ8cHkIK/OQGgo2fu1jzMP4KY3FUu91SLbmIcBC3dS9USH77K4XR2vDIQjER
	 Pyeq8HiYVZZE1CV+PyEI2RS5BadqdSMZ4r26/Pcj137xm44loslq9W/9XWCq3B7/KUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KLjvB/tL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A645E606A331;
	Wed,  9 Dec 2026 20:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLjvB/tL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EC61F0092B;
	Wed,  9 Dec 2026 20:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847625;
	bh=i8JqIA6xJ0aGn5I2uOk/Llt1RTwtrSrJotT+mIbM7qs=;
	h=From:Subject:Date:To:Cc;
	b=KLjvB/tLmsMFF7rETKoA39ARyJ1ruyxCLTYH7xOcoYbAz4wwlGCiBNBs1FilKHAe2
	 U1XeFvSYrDJnatrleBzZb369e8QbGUGygw9iQSFRyD/pQi+BfKyhx37ioJIG/src7a
	 Wluk90Rq9rbDnLVhhg2lFDhjTB8tH27WKzlRIGsxh1sL2XyPZ4e7WIfCB0OPtJRJjK
	 DsIKfD+iiJOOWFMypyHn6X916+m2wVzj8Jt2B04gRi1T6Z+9O9dUbBRM/3ZrkOpS7K
	 Fv+ipKiwqd1cPyZmyVFgz6RFDFPotxICJ4y4Dqv0zSt3dPYv3GcXxARATsjR8W+LKN
	 4VVsA9trR2jfg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 0/4] mm: only set the refcount after fully preparing pages
Date: Wed, 09 Dec 2026 21:20:07 +0100
Message-Id: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf91AJqKVXEWktMmkxkVaMqkIp
 XcXdfk2b4dKzaLwtKPKK2teCjxxRwiPscxicoQnOOsu7OzVqLRhHWcZqqSwbKVJNBxPfeodn9l
 O6AhrlZTfv/V2/1u36SmhfSscxwcHHPjSdwAAAA==
X-Change-ID: 20261208-set_page_refcounted-1d37f721510b
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1362; i=david@kernel.org;
 h=from:subject:message-id; bh=00C2ay6g3wcfGZE6Fdb2AYHhzPQpAfKo1Ew0A0ruRqY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlt//pt4xxtCufrppSvboybh5f5N7UZV02op7Tv5fIM
 NVfdPHvKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCJrbjMy7I3/feQv3/sDM5Zb
 6y1amN39go3Ru+uA0+GUe28Sz546eonhD0cKY/skHrOaS83iUyccMWmOtGefevwo55awn/Wn7xZ
 sYgIA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Hi,

the issue in #2 was reported by AI, but I concluded that we should do
this properly and always initialize the (compound) page / folio before
setting the refcount to 1 and allowing for speculative references.

Patches #3 and #4 are consistency cleanups, not fixes.

This should likely go through page_alloc.git.

I am not touching kho_init_folio(), which also sets the refcount before
prep_compound_page() (but the refcount is likely already 1 from
memblock), and callers that call page_rmappable_folio() after
set_page_refcounted() (nothing relevant should care about that flag for
now).

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (1):
      mm/compaction: call set_page_refcounted() after preparing the new page

David Hildenbrand (Arm) (3):
      mm: use release semantics in set_page_refcounted()
      mm/page_alloc: call set_page_refcounted() after preparing the split pages
      mm/memremap: call set_page_refcounted() after preparing the new page

 mm/compaction.c | 2 +-
 mm/internal.h   | 9 ++++++---
 mm/memremap.c   | 4 ++--
 mm/page_alloc.c | 3 +--
 4 files changed, 10 insertions(+), 8 deletions(-)
---
base-commit: 19eb226df2a55785b9234d086fc69673fe31e671
change-id: 20261208-set_page_refcounted-1d37f721510b

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>

