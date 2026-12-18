Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616678;
	b=a3J6dqHdRNwDwmz1Mo4KTpmeS4I1HvqCCUd4mmSA35nA3F2ZWJqc1yGV+hL4wvCgWywZ
	 n96azmmCmMdsAT+VoEWHQ2NKlC2Z0yLNUWt5HNKq+kt5pqmkNGzjEyC5l9A9Ifr1kyKs+
	 77CFOHJD/mxFd0jCO4vUBoVBE21W71i1WLpRzgBco1ey4cxKGNLenSNms3hJ/mU5sTcEz
	 3XymZFI0t4AvrlnxGQ3IdpQ/Y8V6WFQxLbR7m2fTU2ximwQEAAUIX2EsxaMXcvAomqYRh
	 0MgXj/gI84TWu/oqbQ1LgJsZ5MLwzrST0zOp1ximUL3y0hDKR9XcakgOpMsxU0cbqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=5BDmktjZ5hcxjNv4eXkSGq/7DMi+2GhHc8gPr174jaU=;
	b=0v3cuYlAp83P5+50ND8NWSq98zh8Elx4L3Q1CjMzWU88HYnAjDMYZXsxUePG4NCkHxMr
	 ny8DlEaUdlhhnHewppmPKSDX3l7wU/ZE+He6iQ/cwiPOQ6G1p1UF6ndRWaXPlLchn0Q+9
	 tC+SHs/E1fSNmYWrvIDqxqEN+b0O6Q5ZqwZqxcYOL2+uLEFokngDbOnXIsbaslikSJH28
	 kDP/AX7PgqhPMvcevhg050bDJ1GMd1LTBnDw0eROz7MM1CkBEezDtob5kPP6/GPfDbOXz
	 PGDzNJvTu2EfXziYc2X4KcEUuRl/nhWVykizDP84iAq5KSIAtqZAOeWluYjiGHqWz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="KP9/fBAp";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7645A606A334
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 17:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7645A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KP9/fBAp
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f22a8515eso178397885a.2
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 09:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797616677; x=1798221477; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5BDmktjZ5hcxjNv4eXkSGq/7DMi+2GhHc8gPr174jaU=;
        b=KP9/fBApC/u5nL35ntWOkTntrIjwlU88Tsf918UJaSYP0SssRaj1Dq+YyeN+aXwggD
         +64HhrozkYsg/xiD1zc9lDqpAxS6E8NW8v8dkfNPFBGXWUa9vHOw6JUST/SVel45wTLm
         7O6nS/jxV7OnJXi2yXblfWfrFWCHcGSp5y8UWVC26Td0WbVnu+dWscv0g8Uf06OykCa6
         yxQsmFi9ihHs9WRyBw4WqD5OQiuf5Z+vRc5OVRskO/3L1KpcdA7zOKCFSybIEBZipcAs
         w/h3OY3P8l0OAJKAbaADbT1Tvz9j/uU0G23iWr80+fIuxB9RJiaWIPsQBCyj6kULXvSp
         utSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616677; x=1798221477;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BDmktjZ5hcxjNv4eXkSGq/7DMi+2GhHc8gPr174jaU=;
        b=LZl+41MkEP+npndhVjMuSoXnEMe1JgxxXPPcROBiUnDwoNVJMVwUB6rEZ5LXD4RCjv
         gJE09RVNg+pQA9eC8eSwbbLyhu/52883ayJvUCrq+ncao1OcOHRdVQKzcUx7DKE3i8qM
         Qr1KQcMRFlVpAXHXUysdMoAQO/1rphGZGWiNJsIs7lFQZZSzZ7E6AeQ8QmLCck+Waao+
         6ZfBW/ARLfiN1Sbo+Q8z4KDXxgwl6YxCuvCwP73Kc+XeQSMI6jJ2aLD0NZx9H7og+PHI
         pgBBT1jKN7ZTtbu3oCB5ZCY+gZXUENbN4gC+Re5ShpthotnI6E+yPWJG8u4ral6ORMbi
         AH9g==
X-Forwarded-Encrypted: i=1; AL+hErE/8bIf+AzT4hEj7H936WQeBf5k15JTFLF+fMVyOamD6IGgDlsPhF2AF82gdHXs/7JiAE7zRwzHS58=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJP+Z0cp8EiU8Ysr1EsSMBQjrpUU5J/7lGa6POcs+XGaoZD+zx
	Drp6fzo5CkKj55s71ctIYRZ1GFvA+liEelhpn8t5gSwXxj3dJ815qw4fgoiv4zrVM0E=
X-Gm-Gg: AZFdTZdxLhI8rHvPH4rC+wMk0A3e4ZJwwj/GbtCQcgWZpIJcGfmC8msayFsGdmNBsbT
	U10AmjeFK+j5IFytxWlYIG59MYf7Epo4YGlRbZpMhWBSTnDFyMwcG4JZMiDZ3/eUnRzFkMTDxwf
	nFyOyW2n3V+r6nIimmgDjVY4j+Svcai9HoO6wluGuc7fBtVreffwuS88/ZGE9eqXys7/mDth4bJ
	hduTE7nhX9IO9nrpePS7ULfdrl3kYxHG8BNBIpiZI8scl8skTHxKiVX4QclBZPDpsvMfMTrpxo0
	mXdDyrHBkoIjnbd/9g7SKcw9z6icfYZmIcaFnYDuKbMBPugYK4S6eu1B5jGO0IqY28I3dRa17lk
	Y15tFlPgqcw4hTs6L7S2pMbvPVBb/uBNhJc5Itnq54F9O2vAN2neSMfCoMREM3YOtmd1i2xTIi9
	Pa2na2qkdYFzgs4/qACatPo71bhdKjZ8M+5SLEBzMVB6bA5XRqRd3IdLtNEbrujUdYO+25sLsEp
	cZy8Mk5BLvfZMN28gWTjMeIG9+xQgco7f7CPCqgvagq66GPNgqnf+D+/3pIOSwytwTUoSp+egHu
	PLPFcezNpKjNLIjtWUMQ7YThXzfEQX5I/4g4/sLGl4rcwWBiD5oTjdCX1xSj/0wbRa5/cnWhKtv
	Fn4Bg/smN4yh4KLkJbvTmljDuk00=
X-Received: by 2002:a05:620a:2995:b0:94a:96e:82b with SMTP id af79cd13be357-9504e682f7emr594782585a.51.1797616677223;
        Fri, 18 Dec 2026 09:57:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm710060285a.8.2026.12.18.09.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:57:56 -0800 (PST)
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
Subject: Re: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM
 (a poison-proof thin-provisioned CXL compressed memory)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George/Arun George <arun.george@samsung.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, linux-cxl@vger.kernel.org, 
 linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net, 
 ljs@kernel.org, arungeorge05@gmail.com, vickey.nitt@gmail.com, 
 gost.dev@samsung.com, Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <53a4eea2-4260-4c6b-b43f-a966f531438b@samsung.com>
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com>
 <c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
 <53a4eea2-4260-4c6b-b43f-a966f531438b@samsung.com>
Date: Fri, 18 Dec 2026 12:57:56 -0500
Message-Id: <179761667625.3888756.18088937623948694625.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 15:02 +0530, Arun George/Arun George wrote:
> On 17-12-2026 06:40 pm, David Hildenbrand (Arm) wrote:
> > On 12/17/26 18:53, Arun George wrote:
> > Hi,
> > 
> >> This RFC series adds a credit-controlled infrastructure in driver layer
> >> for thin-provisioned CXL compressed memory (CRAM) devices. This approach
> >> introduces a device credit based write control for thin-provisioned
> >> memories. This work complements the 'private node' series [1] by Gregory
> >> Price and together they make it possible to access thin-provisioned CXL
> >> compressed memory safely.
> > 
> > Didn't one of Gregory's earlier series include some CXL compressed memory prototype?
> > 
> > Anyhow, it's not a good use of our time to look at this driver here until the
> > private node work is in safe waters.
> > 
> 
> Okay. I acknowledge that private node work (prerequisite for this) is 
> not merged yet.
> 
> The intention of this submission is to:
>   - argue that there is a safe way to access thin provisioned memories 
> without having the race b/w control and data planes (it is the 
> difference of this work with the earlier ones).
> 
> - argue for certain interfaces (demotion/allocation control etc. as 
> shown in the work) from MM to support these kinds of memories as private 
> node work gets merged.
> 
> Hope it makes sense.
> 

We are starting a bi-weekly working group in the new year to try
to discuss the path forward for CRAM, I will make sure to include
you in the invite.

There is a larger desire to make the writeability more dynamic, and it
makes sense.

Right now the priority, as David said, is reviewing private nodes to
make sure the base series can get upstream.  Otherwise the follow-on
work is dead in the water.

I will take some time to give this all a read over the next month.

~Gregory

-- 
Gregory Price (Meta) <gourry@gourry.net>
