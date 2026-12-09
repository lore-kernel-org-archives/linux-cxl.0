Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810068;
	b=s9m+FHhiGoSDmkoqQZn4pwFvl3kg32pIybCoBA2NAkGUhpmghkS9uiPufqGwXKbotoj5
	 /AaXR0qNBJW2Nnu+9QdNgXL7TRbkHvlD7SDjyJUSED/S5tqS+usTyLsZh1PwCIvBQyFfV
	 DxD+szZeE8W7Qs4hET1N1x3dR8Bmaga3uEw2kH9T1o8HGB+EXJMP+SheJQbUr1CaCBS+L
	 GK2x3X1XfpXPBvInp1fi8TzkrhXx2Mh8r7Bn/ShkCze1RtD4UNPxMRsVxMj+enF6Pl1a2
	 ecrC4Msl17kYbbkI+Y2r4mrVQfw7HzlhSS2oXDCRyfbGauRw6E5V+R/J6srgO2v31Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
	b=gkXBa4E3uIO8Gp6TkAGKjeg4Yn5mUnTMLXQfeXo1jIQFwHMAVr2s+4EtDE5GhGWPKl1i
	 f7SOI+KcT8/mInQ621VfOefEPBIQuF5vuIweUMqlgIZIiHvtueJhJoZVv6byksGgc59LL
	 UB/jl6SeL2HSNa92kQzkOBAq/Y9JeWMldN9yHeQOeqOh0io9l6jv5fz9bNDyb4BSTG64Y
	 W1iT7Q4zxVLanVhrIFYHeXRYwJLq3wr69KAlHVOvvf5LiQLqRJm//fBIehUfElD5NJwTH
	 l7IQq790KsrnFy7yo6I/7QIDKf/PdFf3DhChtP+1lkNjbjUsQ9FxAOzmX3vUbKAxN/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2vHTbJk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC416606A32F
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 09:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC416606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2vHTbJk
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so326630f8f.2
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 01:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796810066; cv=none;
        d=google.com; s=arc-20260327;
        b=PVNRjhyzwdGICNpMHgpy7RbvrfqmH8XjW7JjDkcvcTaatEcaLXw87JPK27+U64Rfa7
         WjBpq/DAlymaNeGW2UmuIdMqGn4TELImmNzkHelR9bYxzIAxwizAgClHI9e1JnhlnckT
         +mWmmKiLEnrz8B1W5wgcghIp3xeb26KHH9kl/8aDW8gY0Zfnmw+S9r25Up7w1XtSeG8G
         3M6214VsRBGxaY3JHsPe/EJ4InStOq+LHHfrmod0srrh2dvepCR26FwO14cYdJ6Oy/6O
         3/ERogtN/OXGr19KvhKjOX+dgCh5KIkrwgPtR01RYzgj/k7zayLM/vCOtohlKilqAHxO
         bT5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        fh=3hIz4dwlPikmTvFSpp3+6WarFNN33P7z1v4A3Z2Mnko=;
        b=fk6UMjTUr8zjs7vh91OU3sZPOg10P/m/w3kHuLpMytdq+zqdh3ilVDzDRtrDuE7luT
         ZKI6RGF0CRA3ggwselVsK4g6bxy4YyFTFi+GlA5EPw3AfDZkX9d2E1n3FYCu3V76FgEt
         wXvVRJpQWdXdZzreFwQ/btnXFat714jpDgYKA6iLe7dKYq3lNmR4cVww0KgMhe61WSK7
         soljt+mOiV5P9zjGS2g+Z78976fgwqrrTysqKOAIBmwlCVUkgzp1FV73f239jMDb54g2
         H9sKsOAZ3xbT7rzuP0MGDGb848ZIYtVyYgV7q6y/8xBSRa2q4mfub2uPedhJ0vpzeff8
         dfTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810066; x=1797414866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=V2vHTbJkSYumQFTufHRUwriadwIyx5zVkuI+TBdQV4UfZNHgsIW0udGanYP18JJGaR
         mmp1BO5YBcfGUXzIs7v/eneXCehn1phoUzlToPv2H8p8vQvmqqGVcaaj9OtAYQvCqfes
         /G71G2BC9D/FoH0RWdlpaUeAWJSfmXec+UXUjRfw4IKSWS4r/G1POygvNZkXqxR2KBSw
         16lF1HPU7k6SFEzd3DcE/Xv6BtXpz3wT4WTSdWNXMAQ/OMB0fB5jTKuoOVazseIo/ns4
         in9CSUHf7depTZ6EDrE8Yj+CuwynAp+ZqItgRK+TOClfWNUVw1bBBsQfaBfX5azmDNTs
         46kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810066; x=1797414866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=c98IBLf6sIBchRi24MkjYuW29kOZLA+bnM0/y9BtXGw9Hj3kCLBwZHym6QzxNI/ES2
         BP7i5Vn60hG7eeUZnfkQbyKkR2G0PD4M8r1SLKuGozxFzxTxaG60FmmkHMIWolRJ8r6L
         JxP4nmYomsevLcDshAUqgZdkKqi6q8KwlXdyF5kDXdS7VdanhYFzwlpYi+8NFH1mZ6Ta
         iezn57cpvD30zHpt8jHXJpCv5laC3LWr7f18vWgzPxj9qQgIjIGKLAXaNz7lyysJ9Vi7
         pEhz+jWunKcqnfWptABLAOuaYM8ABwzC2DMk2sOfvpJX2jmyjiN21wJq4GA5p4fUgYJX
         Z4hw==
X-Forwarded-Encrypted: i=1; AL+hErGHBW0zo8vpfiiV6R6CVuBe/vSPERjuImMuWx0eUrWnD5IOjcwyYfh3f9LcpFM1uyMyjwhia4RxhNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JUykbDrBTh8EKvmBCAi5nJzFEcps5B9XsbNjSBVZfy+WRG7uq
	f0jKBABwlCvqW6wjRgWbKQrSElPLGCj+zUIcpDScQv+0DAPtJEKWxQLvJGANxc39PMyIRpGK5ju
	GuCt+zDnkzDzmcdyePY42cE7quTUSatA=
X-Gm-Gg: AZFdTZeia62oYSC5sapcSdFmFzpocjpIwbjmNldvKrqIl47CT20Zupc8kaz3aZHqcvk
	B2KHLPQEbZvaVN+Pzw0I/xOFPjRwxALYw4TMmOGXICjk7nUx4ATKRdlZVgeWVK3eUm7HL4J6oin
	qgXL21WHwMmFJUHroxpZ2591nZ6rU+1W2q9QE3O1iFvMz6BskiWnrzqu86oc3BOQoSoJtaJdpy6
	eC7AKr6q4PhuRQbhBER35NUj7boHHLI7GX0C+U6oN8XV9vJTYUK5iHM8tPWbrJ+3uDAGhVblXmU
	bY8ziCUk5PIoseYGMNjPjB1HIXCUE2G5pbBhQPJYE+7OU40VKLpAfQAtBj7u6O4OGeqhG7pJF7s
	nPfi2bmfYgSndgmNcOn9ubv2Bnhd06Zs2ZXbeAboZy3k3lnh4POke0Il4mlcKnXLGeARhWMLPsc
	Q4HrmfYjeJNGLHJIc/+LEghPzrkxsnvvg0JBiw/hPNBkjoJLPRWiz0HGs5Uai2qdcFJUiJ4RNqg
	54=
X-Received: by 2002:a05:600c:4f84:b0:4bb:e287:f4ca with SMTP id
 5b1f17b1804b1-4bc0ed28f5dmr40162625e9.19.1796810064949; Wed, 09 Dec 2026
 01:54:24 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:54:13 +0800
X-Gm-Features: Aa3M54qO1tKO1WJzFHv7by6ePqUpZ5NebZ5VdDwPv2Eq-i5FXFt6OXbBAsJo6eU
Message-ID: <CAN_Opa9EU4tOSqZQU-d5RmCfgb1TgytvEXoVMNu9v2GHpW40tg@mail.gmail.com>
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>, David Rientjes <rientjes@google.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Fan Ni <nifan.cxl@gmail.com>, 
	Frank van der Linden <fvdl@google.com>, Gregory Price <gourry@gourry.net>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Raghavendra K T <rkodsara@amd.com>, 
	Bharata B Rao <bharata@amd.com>, Wei Xu <weixugc@google.com>, 
	Xuezheng Chu <xuezhengchu@huawei.com>, Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Zi Yan <ziy@nvidia.com>, 
	Lian Wang <lianux.mm@gmail.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:28=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> Hi Ravi,
>
> On Tue,  8 Dec 2026 21:49:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail=
.com> wrote:
>
> [...]
> > - SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
> >   3 [5]. The user-report series [7] has now landed in mm-unstable.
> >   Your guidance would help us plan: should the hardware sampler
> >   work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
> >   continue in parallel?
>
> Thank you for giving me a chance to clarify this, Ravi.
>
> For people who might not familiar with the ongoing roadmap, let me briefl=
y
> summarize the roadmap plan and the status first.  We plan to extend DAMON=
 for
> primitives other than page table Accessed-bits, such as AMD IBS, with thr=
ee
> milestones.
>
> The first two milestones are for developing an infrastructure that we can
> commonly use for non Accessed-bit features based extension.  In addition =
to the
> infrastructure, it will also provide an example of non-accessed bit based
> extension.  I'm working on the implementation of the first two milestones=
.  The
> community is providing feedback and reviews of the patches.
>
> We already completed the milestone 1, and I'm currently working on the
> milestone 2 implementation.  User-report series that Ravi has mentioned a=
bove
> is a part of milestone 2.  I'd call it milestone 1.5.  As also Ravi menti=
oned,
> it is already in mm.git, so I consider milestone 1.5 is nearly done.  I'm
> doing the remaining milestone 2 implementation.  Once it is done (ETA:
> LSFMMBPF'27), we can start milestone 3.
>
> Milestone 3 is for continued and parallel work for the extensions.  We pu=
t it
> after the milestone 2 because we believe the milestone 2 will deliver a c=
ommon
> infrastructure for the extensions, with an example of its usage.
>
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.  Nonethel=
ess
> I'd suggest to develope non-RFC versions after milestone 2, on top of the
> infrastructure that will be delivered by the milestone 2.
>
> Of course plans and schedules can always be adapted as needed.
>
> Please feel free to ask questions and add comments.
>

Thanks, Ravi, SJ, and everyone working on this.

Lian and I are moving the perf AUX kernel-consumer API forward.
I'm reworking the buffer ownership design based on the review
feedback and preparing the next version.
The DAMON ARM SPE backend is one consumer of that API.

Thanks,
Kunwu

> >
> > Thanks,
> > Ravi
> >
> > [1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan=
.Cameron@huawei.com/
> > [2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-=
v4-0-b03452e137f3@gmail.com/
> > [3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-k=
unwu.chan@gmail.com/
> > [4] https://github.com/ravis-opensrc/CXL-CHMU
> > [5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
> > [6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@li=
nux.dev/
> > [7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
>
>
> Thanks,
> SJ
