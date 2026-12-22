Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957561;
	b=28Mlf64ViAuHnPqTzW5Pp0GEauRKv/C8gWx8RdwvKILMwwFWEMg0rAH6s2pRIhi3ZRVx
	 Tf1VCzTOa55S6x6YZiwU7avbhzl5Bfd7rZkbthyzaD0QINUcz15VZSQY57bGEWOZMB2TT
	 x+UlZNi014R0nT07L2Ku04L9dOpd9LkFU7C87pZ3CacK9y3vSs8YLj/aW19+2Yw1cKHDe
	 lIKgW3PMEBYydyGG7lSQeJ5WaxGdGXjkOrqgTeMJac7w8KXE/6TMevJl/e3uoXZqLPc/N
	 SOSwLt33DkdC49jAajulpWxV6RMkR44dbmUivLzmjq4MMzIaUitTsBK/D2vY7naj3yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
	b=zfiMhNt6PsxrZjiLhnQCO+DGRPbBj5n1d0lG/9N5CJruLkUwpt2d0WzmLoV+liAocIyr
	 6tgmi0c4KTLzR1kgHTL4pRIja2JVONUCNym1IlI2RF7/HK7VjC3nMEG1MgZFj+ScQSxwK
	 3Pnsw37T9zQ1PAXG7xh6DI8d9AhbcYF6oXXCBttA19XFlU/G/Wburve+AOF7PWH+mlFQL
	 fGMPLDLolqJ4U5G9+XCBHGhSCtqjzS19m7HkCaSiSEXiO/Mig+dc9OdpsADtBuRF8U3/+
	 o7o/82s+DnzQxgrG2iSYiymULbIYkuzeN4ZyTIxTj0zUbE1G8/RynPzVetpLPjveY4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCH2P9fC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D07A606A31A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 16:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D07A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCH2P9fC
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5607b499302so336221cf.1
        for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 08:39:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797957559; cv=none;
        d=google.com; s=arc-20260327;
        b=cw5bRHk+RZrdF+7uVyhuXpwHgPM65U4wwu5T6Ksc4ZNRg21LSzAHjeVSJvGZx7VHLP
         qtD8B7npSwSmPm4f0Y0xCJQASkLTtqa7fYN8K+EaGgn61zjjaTsn19sM3mBKJFXbFvi8
         SfEWQcQWAiYs/j28x2yOCIlA2Kpav28ayshmXnUH9cTw2qs3++ziFynSPyue6yewlIv3
         oahFKC6JnoyCwNWxNYjMgGvbtqcmhLlXArstW1EUqvaLPmTIOVl7XxxDwvtEYwVcVizf
         p8ly0nXmS2BCtd4t5DsYotPPw32Vl05LBQBbAzFGX5ztri6XN6aWFdjNKWYtS5xXBL7K
         CDNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        fh=fVDmr1cU5pBbNXZTjgp9REmjeRcxgIGqt3Vq2hNPpgY=;
        b=HhDQyZHJ2SGGs9bEDhM/BlhdqKRSecrycQVTW11YvoxdaevgbS6gvg2fhzTUO+QLlX
         LzASHnilt1W8hxzTKjaHX/iwdUybCrZfBJR03QVpyLU4gmiXZqOre7IGjOd2BuHkj6uA
         uoxhtzIdAutQydnG9CI3bLdeIimWqpo/TIQs53n3TGiZZok7xDLZFs7UfxgNhtP8wgDb
         CfBH9+f6+ZlqEUUxNkjeS4tKTKd37r4VZfIv3VSdfdAn4v96lGjwLmpLIqRLH9ZK7OcM
         tb2mWc6qnVHSx+MCdoxyR6bcgfQ779RTBveAqSgX8xG6gnFxui+sU1YsJRwrY0A24jr7
         aCOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797957559; x=1798562359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=fCH2P9fC5OL5NwQ4wcBFT518Kn5OnuneMJjZBfqjS4jvt6+pi+5I+W4+idAC8bDv2l
         lDMIBi5elswtkUdVIXkRGrSiUosLj+wbauzMksOs4BDYE1HXrOQjjOlifz+/pRNKfmQV
         o/USu7QnQoU2BfiDicCIVm7wfrvVl/pRweK8jSwCZiyZrClVlBAJV73ZUSRfyydXh6VV
         hJk79J22cLxYFZgrYIKZtWogJTAU11REQsS7TQhb5Vr9Me7zHhF3vT5e5mibnLdSsOPV
         y1WYjrQrutkHFMfihk+++O4MHTKYNCGNnh6nF42ALoQVGU6P9nxB0/H+7WQ5pAPYqGQ3
         XCVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957559; x=1798562359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=XrtrL8YwzFBGGxR1KgCKLJfFtD52qJerw/3RIVaYDa54W3Dki18L5Tq3tdA0XSsm7X
         ENRnKcn4NwpoI8HZqw0zTOIiJIoYjGVXK1eqAK3DC5z7qqyJp2kmxx2Dx9Ftdup58mLm
         /yVCLi1rqBguku3IXyffaS2IKYz2Hz+D+zX3f7E5teDNijFeoynsYvG4sAQabEb90CfE
         0yp51sk8W800DynxVhRAKUS1/iC+bVzoa2JCTdPBxybE9c8B19mPTrraMmuDWSpWEhJT
         1WQFXkMwxnObwlWosR91KqlTDT3WIEBCXVrME5dzEsScxS/qqUA9byzN8q9aKMi+wg3P
         5nCA==
X-Forwarded-Encrypted: i=1; AL+hErHmbFp4Xp4f5hN3VYjln8D3YOD65fV0XpLORdVMMNUBXS0coo46j6/cJPO474obkvfhJ7opN76/EwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvl07XaAyU/96iK+hFL2EAzW1s2vIfiJJoTFmZyZl8tUEp7Trh
	7RGQqhAfqXggmxlNlrzsC9eVESs4RoeZfMYcbyUfUwIQJLKh0KunHMt1Wm84lU36z4tBLbshAUP
	OU/qR17rrJy35hbIqHQaIJa/lfO8KUb/uNKuoccFv770uUYlnJTjHcGEs
X-Gm-Gg: AZFdTZcvG7mxyqgYI7kQTwMwK37d9BGSj8cNpd6n5n4JO6XF2nK7IStTnxu6vtzbb6w
	DP3MRytrX+t7WMguMp+D5y4xp8F0Xv0FhJE/14u1chzZo9RSiEvlBKWO9nedNYmw4CRh4DVyOzJ
	qXZfhzb/9Xn0vgYddt52jNhgRWHOsFdvHJAgohq30f/H/QDDNRcuHom6Ae4EQ6zBFyU8IvYDa1k
	VGnnpkpHVeMryHGElpRDtd0WW76eQQatzqDK9amJHosxFbKdNqn34qDcQ9uIbWKwscyV6nXQFX+
	vT4ttjmnsiHsZEXTVJGX0hUdDxz9Y4o6o1+dkh+Xou1lOinkzVJUmhPipMa4uV6kPhQvh8MzIGx
	9h7jpb9qRLeiUwVgpKavjqd5bc1xWerokL2N8ZdQPmUYSVo9ekiOO3idRxDlQ6ic5YeNQP3b6Pa
	YxRxcHJsSvlohO7A/TFfxty2by86CCALlD1HyWQDb9Vjem8R8V
X-Received: by 2002:a05:622a:4d92:b0:560:776f:d7d0 with SMTP id
 d75a77b69052e-5608e4a4b8fmr9279171cf.15.1797957558342; Tue, 22 Dec 2026
 08:39:18 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org> <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
In-Reply-To: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 08:39:07 -0800
X-Gm-Features: Aa3M54rItTDv9k3JIBCtcTnokOzOc7nEk9SQtyM3nRI-8lFTpNKwin1EeV4MaoI
Message-ID: <CAJuCfpHMPg7Uga5tmJQTfHkGVVCH7-K0GhcE3g6NFh-7WY8i6A@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:11=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > When mapping a THP through a PMD, we must deposit the page table before
> > setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> > handler relies on that, as it will use the deposited page table once it
> > walks the PMD. Note that ppc64 has proper memory barriers in place to
> > make this work correctly.
> >
> > However, move_pages_huge_pmd() sets the destination PMD before
> > depositing the page table. Consequently, a concurrent hash fault can
> > dereference a NULL page table. An unprivileged user can trigger this
> > through UFFDIO_MOVE.
>
> It would be nice to include the oops message here, if available.
> Perhaps Gregory has one? Either way, it's not essential.
>
> >
> > Let's fix it by depositing the page table before setting the destinatio=
n
> > PMD, like move_huge_pmd() does.
> >
> > This has medium urgency: it can crash the kernel, but only on ppc64 wit=
h
> > the hash MMU and 64K pages.
> >
> > Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
>
> Thanks for the fix!
>
> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for the fix, David!

Reviewed-by: Suren Baghdasaryan <surenb@google.com>
