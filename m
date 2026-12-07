Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679759;
	b=VunqMKNv8tQrJdNS6M6o5h7+GMFm0WxeYjN77eXWJbTh0v0kCZgSOVeI4e11LhuQ8EIV
	 GZFZKMOdOmfkp0YOLjjR9mEUhn+Y9rhq0MGlGrN7/BAa7hBcHNmelyTjyCegOJ4Bs9U1N
	 hYxvFJtzh8WBFShbQnsoCgMuAYjXFZaJsEP3t0CCYIMjVpvmbyaP/jKevqKdpACw1Zrg5
	 0N/ZvGt5aHFqgSzRV96QtDDFxFAtENFjDt1+qkqSFk5T+n45dOPWF7eKuZ4Bey2jvC8+v
	 yLeWNfAqemw5f36LHFtvI+q9Q/6aoWBj1s2+9sjJTz4BCblaqH/Xgi8crOFTgkvGKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679759;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VjuNHtiSIb6Zl6vU212kF9UZCHpKj0NY7D55A5jUpCk=;
	b=LXg/0fLKADhYEJ5qcMFoptOQU1nWJv7cwiTfCZ5IxofkiTNR7nUyi19EfQCzZJ4E0nxt
	 RSeLu6TXqSFGfo50SyWAQtGJcguz+/7vrJKOeKS5bbFxQjR32ff3tEDW0iuYS2gv/AhvO
	 vXmD67mV/yrlqcyHcWuXMSPHjsTMRJeg4HdujZsX7PAKhnvfBjbwDoEEUxH/Rfei2mjMc
	 9sziRdTqDOjxGRhWSYT/IpcqdgrF/VNRWFBI0rZBQxbo+Rauwl/PxvdHaBU+3EzdA0JQy
	 6qRERfkGmPGrfIXSYOnqq95xCI7qCiOB873qiB/GBXH5rj3Q+fi1aHCJ2X6j+oZc5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5vyPOF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731D7606A680;
	Mon,  7 Dec 2026 21:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5vyPOF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9281F0093B;
	Mon,  7 Dec 2026 21:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679759;
	bh=VjuNHtiSIb6Zl6vU212kF9UZCHpKj0NY7D55A5jUpCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W5vyPOF3cYnpJKQoXz8J0wC+RmBd26NfFOgv8ulOWO4+69ESUS232cTI+ZDWAKMPo
	 OZn5bovNxA/OIdo6lxJsjndqOQPojCWQI4jSlFeK+9R89YQLRJZEjrgsE6VMrm4c19
	 FG7TJCVVDFJrkI9JFKosjdj0eg2ZcdvXRDvBpJ44uJ85CASX6lw1MnHo6GC+vmeRNM
	 d03MHQB8qML8JM1ErlIzoU2DDK5lF1kYtXL+lAW62HG5NFVZ16osf1J51TkYvnc/xW
	 oiHap37rTnKI/nuXRjdGJ1r2zZPZvXp31yH9hrd5UxoXRD9vq7UBZ3RJyTWAdRQ6M0
	 hAXfpst/92rpg==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 5E5BD198003A;
	Mon,  7 Dec 2026 16:42:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 16:42:33 -0500
X-ME-Sender: <xms:OygXax78f8-_3L02xXOIoP4VbSo1II3vqmOlou8eY2imz6bNZVEFOw>
    <xme:OygXa8UZVnnsLP6JvED8nhlLTUesJkR1D_Z6063R68kerLE78iRiI49ZPqFtxWvVK
    xPakq0AJyxmFRCXy_hEyt3BGBBu4WXTwD3kekVn76Ei04h6Q-4Kp6h1kg>
X-ME-Received: <xmr:OygXa3L_LQ3XECJCg2_hsSFMadBD98tulH4sENvHSmKiD99WovDncRIpAQw>
X-ME-Proxy-Cause: dmFkZTFFJuJ/xzq8ckK14PQCwlh+tEQ5LEJnc7M5xQyoxjZfsy0lQ3RYhCWLoaXSZup3Al
    +K54130tfAWkkRK9Hw9YCdanRW4k3D7ut6B+ap1glT0yrdvZNyeNrSRiBPqcOu1AHTX2xx
    8iNTXVPTRfBj3N8+QMj6u3ThjmhXdnt/g5vyXBgInHSxVi2H1eDLfvkBq1dDTaI2zeaQwE
    IO3DmQUXxMINd9E/x1pfg0j8tpBLS0MNxS7pYFRC2vp8iTIM8A9RZvHOIZHp8ybJNWHsWo
    KXt8HGRrKsvuFkgtfnJZRi1Rd2waBtMDl+wgc7QS4c7A91kNV9DlNUueGo5FZMIaeONuKx
    hI5gm/6iTemskVQElWQZoQcKXDuLmD+qVscJz+VlaziXEQ5Lnz0kvHJRzNuU2XB8++B3mj
    pQNjiAkykaOXWEHh/B9n9rMI6zFsWwhP+5YtMbqku8TMPiEyvPpQTvxlZB1Q372ty56SDM
    fvbJmPMFnmaasYRB1M2G8KjlDcySuF14HipfvY47oq/kG64Ve/BVB4Z7RyNS+bL0gkqN3G
    7LgNs4Zw4XGEfrU3oSjO4KVGDjQoYLeNwjrprGNde+4E5I/L7Qqtxgo7A7yKDyS39Lwh2W
    GOtQRPQ44VGhyrYXXd/skOlNi0orwnFYOz3OvW0VcMtH5N6q1phg/www5fmA
X-ME-Proxy: <xmx:OygXa1RY59uGvW2yaEpWqGjAAfcSVxVZosZGVlNjw3NjYMYO3RRhHQ>
    <xmx:OygXaxoeTq0TYRP70vdeAyZg3TLMXoDuUJ43izmIDUnu32D0v-_b9w>
    <xmx:OygXa5cPtVlRwA2Mo1Oxr6K6Z8XOTGGK8IaWMncClTnYXsaCkHBLrA>
    <xmx:OygXaxy7C_-ecqsctZMwxH-DF8p0ztrF7peRT9qDtzgMXj-_htDKeg>
    <xmx:OygXayp5jbDjTpCVx24hkPPQO1i7XLu01BfRV7gYkiH2XI8pTNuOEO_n>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:42:14 -0500 (EST)
Date: Mon, 7 Dec 2026 13:42:14 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Christian Brauner <brauner@kernel.org>
Subject: Re: [PATCH v2 06/31] mm/shmem: seal the size of SysV and shared anon
 files
Message-ID: <axcoJb8YlQQ6ysYQ@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-6-9aad65727632@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-6-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:57PM +0100, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Acked-by: Christian Brauner <brauner@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
