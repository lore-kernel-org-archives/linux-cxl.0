Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388939;
	b=F/PdRwVP3DOfTldaVoSGFQeIvJMs1y/aI5DxKB8Mi5//huZPJ1HUQ1jSd49Dz+aJTA5+
	 WrtT1qjrXnMO9xwNILQ0HRY7n6HXSDhhHTlbRaecWMv3HiPmLN+CAwUJHxtZNpreOe7Ss
	 V2xaXGRW+nsPj9E6wVxP5yZ+NQQLj4LVQRyLqYH6w5o6GcxmKTTzPKe9ds7gWjZ5k8Rn1
	 t9j6Ur/+2lK1ajHThVKmxLppdMklgu5Re9U3Rw2CG1wuMjzgh2+S56zpW+S/G4FDloJMM
	 x6pZww0gunVepMH1VMSvg6aJwxJFFaY8IsgdB53ZNJhby6pZgviMHtEE+lr8DlkAeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388939;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P+bAbYEeT+n/hvACqUiD5YtA/+mwLlYezPkND4Gor/E=;
	b=AwUf+P3w+f/hzJRw6r8bNf51zmP7GD8ghihE/zrIbP9PcVuth6QjDg6WCYRHg5UqMfqi
	 u3bAIuj8r3F8tPchewU+Q8AoHHGNdBbu+HgZsd24u40FG/5GI9I1a8FAu/zY5EOSrRBAY
	 6gZ/OOSqn/m2rSe7xZJuNk/4rdpBXl8mEO3bQ0YchbCzMzsqyNtFiTXaoHjE++L7AdE4T
	 unN5/oq8eaZKedYq2ZIbEoWKs6l75sMTXwQ1fuYTeW20javHPVmvszvbIn00lyVM5kIFp
	 wkBv92ipW1m8Fd9ARrya96PKmPxoiko/s7ZMtuTES9J9McHHV7QynCG4gqwGFDhdn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7LQihxQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CFC606A32C;
	Fri,  4 Dec 2026 12:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7LQihxQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076C41F0093B;
	Fri,  4 Dec 2026 12:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388939;
	bh=P+bAbYEeT+n/hvACqUiD5YtA/+mwLlYezPkND4Gor/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T7LQihxQLb1EgRHHWtdH7VvpNAv98PkJtAigw3CiCxNIDsLBY1luUDZ4lq8qUH76v
	 AMNaBwP+lLAp/dPudImapj4lQpBGwhtZrMIwnLy52LpV7NufPyNopuLipeTtYRkpIn
	 4mRvMYPWnJGbCb/ViAfh0IVskB5cwUHYgFtZLcHiGyuLqxCpgPryjagNhEWvsHAK1r
	 endBTD6YYaYO0cP7Vx5ohorUEv04JzxUPu0Dz8RjU1Lo1vo2LSUoTVD6+JjCu1kCVu
	 1X+cs27HW6LF+K0e2E1yq1kMeDsT1Fen8DTiX+leYQh7dJ4vcty9vv4mU6LtBlr91o
	 IfURPyG5OXkcA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:08 +0100
Subject: [PATCH v2 17/31] mm/memory: drop the swap device ref before
 do_wp_page()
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
Message-Id: <20261204-fixes_core_3-v2-17-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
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
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2226; i=david@kernel.org;
 h=from:subject:message-id; bh=GdBaHNg1LTPxG/SU5Q5YGEOqQQEfUM7fc6IWXcQvnf8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1vCp2yhi0iYgtHjNqWiidRp7Y5ubOuMuvaL7F6c
 eKET+w5HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzk8jOG//GLysNcRe/fehg1
 1YWB6390p7b2X+XWGfMcF3OemPv22hdGhqWrU05dyOvk/hcz8/a3MFc+vsgn9kvKf9kviLYyudE
 UxQoA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

swapoff kills si->users and waits for the last put_swap_device() with
wait_for_completion(). do_swap_page() currently holds its reference to the
swap device until it returns to the caller. If it ends up calling into
do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
until the user space handler has processed the event and woken up the
thread:

    do_swap_page()                 swapoff
    ==============                 =======
    get_swap_device()
    set_ptes()
    folio_unlock()
    do_wp_page()
      handle_userfault()
        schedule()
                                   try_to_unuse() returns 0
                                   percpu_ref_kill(&p->users)
                                   wait_for_completion(&p->comp)
    put_swap_device()

Consequently, swapoff hangs until the user space handler resolves the
fault.

Let's fix it by dropping the swap device reference before calling
do_wp_page().

This has medium urgency, as an unprivileged process can make swapoff hang
for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.

Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: minor code cleanups, adjust comment and description ]
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 60e07ab3306bc..ec98704eb2202 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5396,10 +5396,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 	 * drop the marker for a non-exclusive page.
 	 */
 	if ((vmf->flags & FAULT_FLAG_WRITE) && !pte_write(pte) && !rwp_restore) {
+		/* do_wp_page() may wait for uffd, clean up first. */
+		put_swap_device(si);
 		ret |= do_wp_page(vmf);
 		if (ret & VM_FAULT_ERROR)
 			ret &= VM_FAULT_ERROR;
-		goto out;
+		return ret;
 	}
 
 	/* No need to invalidate - it was non-present before */

-- 
2.56.1

