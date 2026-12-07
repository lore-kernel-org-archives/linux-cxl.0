Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687151;
	b=CRdbr3gLK/tfPKzImPAgw0FnoOa5PxN9GIqe8CaAOo/hlf4/WNkUrs3G8rhlUXDIQAtk
	 Vnwk+OCnOB24/ZS0/SauJUlFAQFvOuHXQU0BjKp1vu6QDF/Dvc0pd/iyFpyNMmjLOKjq8
	 be1jNb6C9y3FaQuAkh7nLY6rQ88nc6C2M7D8X1koEfmI21ueDwDQ/Sb7GKoPTWkMwVbu/
	 /KRZlPOvAn9mE+BoKRAwRkiAwe9XcRV5ucU95s1r0EFoSkya/J8yH95n9npQAmRA0L7gB
	 hLi8ND9GllERWFtQpicm1EnruMlwqjhtD7Iw8QofO5UBIssYGFoiqxxcLhpMZn0C14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687151;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nqYwu/Zi9W6O2yZeZS1XvlFbynRW7KbiRDK2VnSIhm8=;
	b=HU6fapyU9zqIfF4MpgdVIDTfmaYeNnP6XaUIriCnqGsecLeFx20dn1W2DY2jbxMGipVZ
	 tUtMYzYSAS8lW7/Cp9St0aVJymSM8LnTqnXpl5S86uFQkbFp9bQP3EYKr4EsZV4FySeoP
	 EZn8m+kr5hZ6Rr8pe/+5xfg2Hhn/uoN1j7nXWlRDd/74KnxjF6+ZKgHUzSFhn+R948OvC
	 P8A/RvQGxmzZvom5uPkPhw3F6LXPq1rb1rHznsmjoyq5bnqxWPVsCaEqRmFoMgLpm3txb
	 rH+CA9juiBoWiew2Og09QIimd7FmPxF5RxnJqBkS05F6rjSUX0iyTWTDU6Q4zf0Cmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/bBXb7D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01130606A31D;
	Mon,  7 Dec 2026 23:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/bBXb7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C46F1F0093B;
	Mon,  7 Dec 2026 23:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687150;
	bh=nqYwu/Zi9W6O2yZeZS1XvlFbynRW7KbiRDK2VnSIhm8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E/bBXb7D+7lx1JnGxJDKo3fTVox38ui7HosHGAfVst67MbOULYXsuTGo5/h1ZrQ8A
	 rMbVBrYI6MLfNi70SxWS4W8MTaez7xXotFzlnAxBgYcjUOFj+6akTB08vScxVKNBrk
	 jJt5bTpdZpO65oN3dspq41ScyloT918htspXr2v/qCI7+jWNBZ6qW/ie+0iM58fjfP
	 F4PA6e2khnK2NBou41D7nceZNfA6+gZI6IRujwUbUx3scQOdGbd8X3KrFELnLoDG2+
	 0cGtTREvOHj9ZCEUswIT1GmoxAe65o56YN/CNHo6H2d3qCJKOuGrrIBXJ0gRaVQlCh
	 dIh7oM3g5knzQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 51E3E198004A;
	Mon,  7 Dec 2026 18:45:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:45:44 -0500
X-ME-Sender: <xms:G0UXa2qRhqrIcFsQC7n-V_92LLWbpkGgU6FrfGzQeuQ99lB20kSFOg>
    <xme:G0UXa1fCDmmyfTTYgh4wWN-Ws9Y41D2rm-qmlCZRCS05e3yL66iBnd-tZUDW1jMpp
    s3ms7rWn6RhxpqFvsuUSdEPAK6L594jNv5Md_4Rxfkez94EL6n2Kl02>
X-ME-Received: <xmr:G0UXa-Snw2npesQd35Hw2ZU-OjkP7mrPBywisC349qfh9B_CaWEVs1fk3EU>
X-ME-Proxy-Cause: dmFkZTGU9KSYWmPyINFg7Ti6gnhLs4soMFQu4hdrgmaMTkDPaVntmh1cKUwdUJ5nsv8U1x
    /KNBSn8kwqVtiHgxHrCnCw1qgWJo4PavaCWHchxQ/kCGxdXGcQ/gM18Jn7xRkiaLC2kYLD
    jHyromsU5qPJ6XrLD8/LSEjycVPdQgERE1d42iHGSDGpCTmmtt7iuljEUMKO5PgBicE010
    MJh8rj3eB5ujzt2A3ER8t5v2vD97jgYdHDZ5sb7dJLRhrl8O35WxzlWOee6h41L5fDkt4m
    28+H12TH4IxTO9ycVigfwCOSu8DC7EkfZRXQoyWBXKTaf54NBB8OvDO1H3nwKGRNPwpeEA
    1bD7Glz0TTd+NDnC/i15ycLJ6UEBR0Tk6dGTaTpBqQdWS5UZj4sHTHnh6YJ+uHpfIIxT0k
    WfVMEUIhAEPpb1PPFTbnEkcZ1KZg7NC0raqnMycWu6VBoQ/KgYZ+Up+9C+ICVgbdEZWpar
    stct0u09Lebbdk8EYzlWx5xuSyq1AVxfDXwsQvYp+rJ9kYPxeavZAqj5xJIdp15zATAu3c
    ZFHmL9pd3Rm/oA/iX88rc+acVJb1b3pGMypkGV1RHBgWRzE6kLXyE5OhvpmWwotjJ8p0hI
    3BUhLkA/NY+wzOqBLVzlB0Oj9PzHB8yq+5e/nvsWjotfxjlaMw15q+8Dtb5Q
X-ME-Proxy: <xmx:G0UXa_DBj_QfswhforuhjmB_7KmrYBpGMjTSU-aZlBf8VfnvCDWSbw>
    <xmx:G0UXa2jzT0yLf-x9NXH9EtOCUthuUhhmVSHcYC8A21G4ldQ8ErIomA>
    <xmx:G0UXa0Pm4hBRMlknyhSBHkqBAFYtAHMzhs6dW71trfEOgXe5RS8z-g>
    <xmx:G0UXazgdhufl95O7JkPG6ptC7NdzmjpvqZjVgCAqcMJSNB_fzonNMw>
    <xmx:G0UXa6XQuVxTIyaK656q_S0QHAIA8rpm9i1AytXWEr6AIZGv5g9L5AJc>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:45:28 -0500 (EST)
Date: Mon, 7 Dec 2026 15:45:27 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
Message-ID: <axdE-nyKDqWr2ASo@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:50:04PM +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Acked-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
