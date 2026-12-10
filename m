Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905494;
	b=CoQY5s2EtizDw81/wnizvOaaZ4s/7xxCR5kuicHr5jMhoEiKFqrc2Se1ZUz1fBUwA2e1
	 Nj/eA1wE9i0oprOCXyP+vl5b2A7SZ6pTAmImpRlNhqR0q6k3MxoAKtWKHmWuzJT9fARLn
	 Yl2Msfy+sXTPpiP0y+pj3ueL2ScMxwP+qaDaBDcc+auWVeSSVchOLEKVIbYvd7/mWkCOd
	 7frWzSvzbXTo1ELseuwHg5IiO3aXzhE6q6WAupAsKB9x/rqExVhTLhZUcMfM72l1f4WH9
	 9epXS6BgVvpmpSrACfW+rgOWmTAghEl/Fqrs8jzeO2BnoXS4dBRwNnz6YUtAJdAkopA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
	b=w3hnh/Sp+MQ2cFkYHGs7Y32FaRhlH78Y9hcRpW/4erv1us7AKsxyiMmETaU/zPPDuy6I
	 L0qio567Kudr5DM9Kx2VfTo1bzoK3Kq/kirZssQOWpb2BhZwV7DXwlye7KV1MGbmQcLxx
	 65agEny32GFrADIoELgIvTApeGq5DgO3nrSz2I0edvGPDnZjK9yEXQicUJ5vqWAmGEYjK
	 oTQgxZW795ItQCLb30fmxzhaiur7L3q0zNRsBLMtYabtxWHDnks47gxrT6EYExLwnahLW
	 lE9wvHWLD7heWK6kJ3HtUH1/4SsrIlBebF4ST2wRBcGeZXxEbqb5EQfvO3IK1eS38Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=ThsEJd4a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740D1606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=ThsEJd4a
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2dbe5c4b0so555782137.0
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905493; cv=none;
        d=google.com; s=arc-20260327;
        b=MuKrDLjfZThg7vv+Wdq9T6OCv+pgWHqtKpcF520Hkt8SLgFDFRDuqvmRjGh4l0/lj/
         3c+Gi1YwWwSey1PuR5txP1mgLNo0lebIZ/RDYApj4QTRLtxWxskV8s0t0buDaZgpo/aP
         MMU3djdw2wOi9hyBszVnOievA2X947x/Q76NcZXm6y8N5JV8rInSX0ka+Svxfc1VCp1j
         W2QWcSuYh07LrioeBgQNWG1HCmedSaSJDHfyZ101xkrzJQM8dUlpeg35xczxSQNc/hEO
         VsOY8Qa1H9EnQr1kxb9kHNMN4CvzvBQjB8dBtBHR0pm5qPYFzJiyKAA6UXcF8dyoPWZy
         nNkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        fh=am/ycsBGwzkOlFgTkDD72vTc+JikBYrpGrhFdWDoALY=;
        b=UHCwxFnGRWRi3iEQfTPVbF4IA9nk3AuAAP6icn6qpOX4VzU8rFBIrgBE0km+79tCaV
         FZ69lTY6vpO9SQY99JgIcofDkVS2cFv/y+8/+0AnJ/EuZVVCZQpklr2GPPcxb5MtvYZa
         rohT41bgtDH+0/xrz5qkrutX+KtphCWcDoIA1/HTL9kYxeFzO6GrCZCCh5U4mFcFwVBL
         6yXQJhEeilby9iN3P9UYwbPQt0SFlLTqVdtmdUA3ne6yXwTdcll3yxH27rynVBgdt/b3
         fI8ijynSGsClIZAqKMTeouAt0fQB/w3NmHOQM85IDH0oumiqCAxf3xZbMT8VUj++jObk
         chZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796905493; x=1797510293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=ThsEJd4a+RX80slL6n7HCD0B0EfIRdxN11ZO2UsIE7dDSF3TUKdkM2Utw4mQOGEFlL
         Yh9eVJ+ezUIaLzKWhHElAj8aCHyohM37NdSI8o+XrSd/NZZs8TJhshuWJ4kcT7FGLlcR
         CKiuKOg1nTmSItFoTrwRAjZ5gG1DcU8dIHNPkvZCnKsDXb0rhP+dvAhwS/tPlUi9LNu0
         zwoSetQvphPtmJMdtbIdsPHPDXZzFBlXEdIcDn27ahIKg0wgT8+F3s2dk1EaSS4B5/jo
         JZAQbTUC0lX9KBhDbZrqB7CX2etK7+9+gC3VQjqsUNsgLUaADqEe8fzfPXMhp+bOFwxH
         jyVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905493; x=1797510293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=SYNzkh8lzbojaxnKDZaCLi+AHpGN2KS88tuKezYCSVJJC3+IBtvE31o9P/1dqTB/s1
         ifCcdK5n2sXuj6zlDM4sqJYAvbwx9FEdG7fS/ZY7eQS0sQhgzPw2CFi4C7tU3AlzU8JG
         vtF8nc5yZTTXHG8LKDJXP+JgfaWOXujGlfX7vJUdLkXcU7TE6sprjfcsxXvDQFMjRGds
         cqaUXGwxDf/hKxpBGhKlp3fEvzCLYRnIlx/Z24oFsrmZxQHkj9m+Sq/6M82EOh8Vd6RV
         lCqyNtwqFJNPpY9PiY8h9AWeDyWD1oNEV3zDLknOnfe9+burMDxYvE8Bof19W1bp0xQ+
         lLhg==
X-Forwarded-Encrypted: i=1; AL+hErGeV60PDgut9UiskRzcze5vKcG9RkHq2EHkLkYiGEQNQ+mjO2aIizVcPCnYYazpxQJVL7+nmLyNvPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6RGVgHu78EMzsgNheMfSozHN25SoSbETMDQ3bbElIlqQjhqJB
	N7vKCYPEd6ueup1Kg1xpetuUhVaOGd23Ga899eqeR5cIYdu3UDcyPPX93BP+pR7C2TX1YFPbcyD
	kVRKARggtxb+J32gV14QV4ULtgsWj2ONzodt1JpkE0g==
X-Gm-Gg: AZFdTZcg4GcnQ6nEbHF7DNPviJeNvjqdIpAI/8oLWlRg5ANn46MvRcYjfyd7yAnViki
	Au7pIxBrT9Etel+IjYliiPFQrJZYIU8sjwl3VmfJoBuvLcVi9Fyh6xj1IzLE1Womo33wpaEI0Jk
	OQryUZeCsQWPdXLub31TcSzKKvVw8RxtfaqW40iW6PWN4GPOPhtVqt+l4x4g6EWVLAYyd8slEij
	l3cIJYptC+zxv0mFTEdpC1/iWRWeTUcOV4QuhuY6wJdI3v9+2/5VU08YENeTeWdH0muGtgLcbvZ
	dFmeYGuQGaKHqjX8jvJe9PVmdS5/L/tHmjCOBMTN8qoYfivhK6N/pCUJjBSjDNEAfc6Zhb65/LY
	QU9UPb72Jud0xEpnMd38BKJJyHGIBi0lZBHW2bdpbBpFkR1Oz1NCS55mxijfLGID5l8kJaYuhiP
	CceydREMRO3A==
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id
 ada2fe7eead31-7db49030c30mr2996317137.26.1796905493225; Thu, 10 Dec 2026
 04:24:53 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:24:40 +0200
X-Gm-Features: Aa3M54pJQl-9fNjTgp8KlDxxOXE_9f-cSYrkg2CTPyp15JQEIrRSMFxNFQsgUWo
Message-ID: <CAF950WJO-8gKZk7cA8MFsnj0oBVRgq3E641GSOKeVg9fnc_3mA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.
>
> We won't hack around kho problems in core-mm.

I posted a v4 that makes the release an undo of the initialization. I
think it's cleaner. It does however add more code.

>
> --
> Cheers,
>
> David
