Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903784;
	b=bkOtoS+EPU0nAfy55ToKL5P2Dv0xJ0trKTxaE64ewEdzUTcvhsy9ekPn5vrVB2RZvEu7
	 7vAM5syrFS5PSJP9fsDTBi1R2srDVfawXhC4xT6iQ0RvDzhHCz/daDJOxAm00EPiiwbDR
	 NGmBPcQMkBtnS0nd4PLQbLXcyZqVlX37ei7mOJEYuASP1Vdu2CRnOGEvXRb/1xMj1sJqg
	 LEU5d0q+RJi1DFNdOH9LtrmKoftFb06sFpVdW0hTPFNGe/yV+inY9N+x+LfK+xWR8hzQ0
	 n98pEzPgbSHPGbnzzNWgtKC1xFCgHxw6x3+ood1P7XppCHH2PjW+0Y2SuK529oGds+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
	b=oUtaG9nybs1xFWAM5CvGUkwiZTV2dpit/4w19EJN/jBvvyOIOjl5DGFJBALJte0wik+o
	 edGn1ASF0lylch+bp/v8aRrjGCkGY9/w+Q0T6Xlwiq8Dj694waZPelDqWlevSu7nVG6Ku
	 oQ6N/k8SOR9Y/xU80cTT4ikXO1f6B0SeAweZntQ7s1HYSTwlPA/qeZ8s+33VsFjYZWdJB
	 WbhpGI9kxc5f5ZUOw8SueEBE9Ohamy4TkK7eCipDcMu56JsK9FWMTsrpmPddEwL5Z3Jcr
	 U2Pl5XYKVHNhsrGNZOQmsVqoWxkxdAU6kvOFfpqQms/afI/XBtjrnk3aiWFNsmKFtNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=nJ6y4fn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84175606A325
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 11:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84175606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=nJ6y4fn1
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e740a7131so212172241.2
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 03:56:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903783; cv=none;
        d=google.com; s=arc-20260327;
        b=sy6lgTPLnDOMvyHo135nhM1pd1ljNdJSmyTybQfinOn6m3clE/IlVXxdeqYVfg+JUH
         MtGdf6HLSukNTBVuQIesgr+0vauJkLDB88uyveztRj+xuXktRh2KOOiNJpmq4fL50HB5
         CRzPZAroL/CWx3kXKkvIWjorQgVZWc0O6rVcKGph5K97vyjDePatgU4E245e7TUQFcmW
         g6e9pnHpxkO7A8qoWAeNftJBT6AUPOaej3ClirAx6UBDMzfHg/fVmt+ikTuC1L0TGbLD
         MKeCsHMwrLKJKEOJXazDS04ySPTM1dwmprAjomd3R6Dw/89uWhHYp64NZx50opxl7LVb
         UPVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        fh=FvMa1FmFvUjlFh7lYOg9UXAoz4VuIz6YCbkq9XfWWgE=;
        b=qznM5KaJGLoC9cV1VxrEQTPGbSCpsYuFVViRKgam7MfIBq/cKoJwiEQ94moh5bZSpo
         5yXopSByxq7AEDTZ3/gP417jA2p0ZFXUHfQeu8xNnhB6zGn/b8UHzcKKEXr2vdCXI8oS
         98/qFn/fjIYhLrF+bfm3IfqK/VzYYT32eOBI7ZkEbBiZJ9U1KuWYAl5ofNcTj+HzjxiT
         nX3vme3SaXl6uC4FFK+GDbWda/rJhV9qTNwY1l49i9K6nG2BUVBaGiMTr7/HYScvQ4oF
         hAKMJgZbASBeES9+zhYIGdCkU5NYtqP+tBaYs+WhjvgjOmninN6FzWYzThVzf3x5VG31
         tTXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903783; x=1797508583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=nJ6y4fn1T/jWmMzuT95j4JKOaecze1VFAqxCt8P1uvtuDATVU2atpG7E/RWkll33wF
         CD1U2n9/nCNW0tKv4vWeGgd5pzYpU0SESW3f7ml0M24g6mABk2Sr8IR7brRfoofy9eoO
         rNWxJDjTaSP2I4lTheO/ENId1osZvnIfI+bnwkS0gZX4oR041oDZzatVugJu48i1wqhn
         p8edbCmJ+75I/EBYBWXJZDqFMaki7G+5jZulvQeN7fdUxa7GKV3Ksvxs6rWmaVRsFuw7
         Bw+GkrucVgz4q+wAYFtYPEK52jAp+s3WjLRjxl5tge9DiulA0qyAsRL014NdC7ShHcEn
         mmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903783; x=1797508583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=w/YuEyYn0SarfpM76DuFhJenz+26Cb2VWjAmwR10XcmcXqs1qQtlDSs6kq7/0zpkv+
         mudHacfA9lpV8rnB4lY5xTwdnpzN/aGZRyBvpoglkFv5r/aKuogJEQMZLK8UBThygDvI
         Til2Uf1R8EoLx32710WfSzCu4iBqsD79gOvk3QIk4ZOC0Iksv0lcj/64QiC+gvDqMROK
         oKk09GAZl1kCrevbgQzg3Zgs7G/KyhF4aaqMD5NsG8qqgoB25OLntS+gedPDWH1YLCJh
         5bNst5yGwUDfGo1lxTzAPWbngEsXphjfeEVleQAqE7E9/l8zx38eJCLyVIJYXOPhG63i
         0kWA==
X-Forwarded-Encrypted: i=1; AL+hErFI6m+64CYx+mTTNhfO2KONVR06+TCPpUkRmT6FAyoyS3Bx4rf37nkEd1h2N65BO+XvHtn3qLES0C4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/OPirw8XejC2JDbbEzaLZSjeMVX8ksYA0vhsKiolnq/ML8JZC
	wmvr94jPpEDLidDibVYezhanGDpvMmjpZhnpfoyQoJOBfTZd82AMVzmsbMv3qMGaFnXVSOsI3ga
	Elg9uIOZjcP4V3QEf5Lfp/+tsXE5XuK5aZALYoLUhLw==
X-Gm-Gg: AZFdTZfs29z7dg6ioeHbHdhEXHqhvJUc+Bs6aGTpZ3q7HBVDTyCzVYwP5cvVn6WsZGD
	RPAf+RigYoHSS3lhCT10UaB7dURfQ5EZQI06rfwXyoYxQcRogtcH7nTKeRBsVry/mgZ2TFHnis/
	NDYNpJp5jm1svSSL22r2PcFDpw6dTU8ZeuSG+8cBz+wcH/RtZt2ePxPeuZWphCw4f7BG21Ts0G2
	O53bFjA92zvK/1Stny6tOrfigM5aiZABNKcZYuLM9l9AwslGb2hxaLPZ1z4v54S1u1tFxtMrs1i
	NrFS61MWyG7/85iZC5rBhaYhoTotHiFIOD7W8jUOqNEUaJR1lmJFpiPUrfqUrt55KUVJQ48P8bM
	hwodibSs8FVNbKUedCC6/9fozbEbPkiQXeTdrsUzk8db4eXeSx2wKOyzfSAJwhvLjFYndaz5T7N
	EP4I2wbNcDnQ==
X-Received: by 2002:a05:6102:a51:b0:7db:1584:498d with SMTP id
 ada2fe7eead31-7db48fc48f9mr3557176137.30.1796903783379; Thu, 10 Dec 2026
 03:56:23 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
In-Reply-To: <axqS0Bl-G4h1fyn9@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:56:11 +0200
X-Gm-Features: Aa3M54r3XCjDNGaDbg4lc1NNrn8x_OlMvjPzR5DFdqS8a3PWYCgBpC2iKvQNBz8
Message-ID: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org>=
 wrote:
> > >
> > > Hi Avi,
> > >
> > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > KHO requires a bunch of memory to be migrateable. This conflicts wi=
th
> > > > applications that preallocate and mlock the majority of system memo=
ry;
> > > > they may start, but any reserve they leave for the kernel will be
> > > > shared with this reserved movable memory, and OOM will not be far a=
way.
> > > >
> > > > Since distributions are moving to default KHO to enabled, add a way
> > > > to back off without resorting to a lengthy system restart.
> > >
> > > They really shouldn't.
> > > Which distros do that?
> >
> > Ubuntu 26.04.
>
> It feels more like a launchpad bug to file.
>

Here I can get my patches rejected as too ugly. That's a much better
experience than launchpad where I just get ignored.
