Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555343;
	b=VydMB1JBX64zgU40oqOghwdK8/bg6gjI5gUFaRm1MDA0j3w9I+y0TJDRpNynxZIQNGpn
	 KSz+DNU+1IGZhMzP24dj7lnJUlDwK6KVNVmUusiSV+e4KR0pecy0LqwltbjxM7F5gY7QF
	 IoHkHzFkioSo+LDJjaxB0MO+GzK+/gGxqsIeXSYwVKU3mwz72S14Rhc44FOWfnGbUNz/c
	 Mm04I1/ayn8cWBV/RRDZ7t8+Etri6nx/b3Yi94Ob4rLdYb2nrCGSEcTA/oDWaYp+0eOHV
	 AfH3OmOOWZript9WG7bM7XNRjZx9toYlqZYScqquSsfNt9ZqI/04yTr5hiLfwaaW8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rQA2Gw4X415BGN+fMJzoh+ik/R4rBXb3XQvj2uDsCUk=;
	b=teRjfM605uKOWJaeUUUXoQY0iAzQTB95T/Z2wTvjLYHLir6Vi0rLmb8CwiMGGzKAUS+t
	 IJBYmuE1gesCXfhaNPb2UkFGXIKhrbA0A5nRvSjVF4FIBfXqSgA5lM/Ig2nrKcmDFv1WV
	 eWYg889QLWr7lSL+O9T4PlrZ4Wsn+UNORCcbY+wi6bHevnzYiSVmNAM2aS9PxAyQxtCr6
	 5y/MoYoddxpfWUJFJJH6+R46Tgcrtqg9ZsjXVuu3Y/TJgYpskE+g+hj5VV+ABrf29l3pS
	 Xaluk1HFcPYgjv24ARiyymdEWxAc287io9mHpg+N5mEGA2vnwCegQKThZuHw0c2j6Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0TO1QXs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82786606A31D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0TO1QXs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so3839624eec.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 16:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555342; x=1798160142; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rQA2Gw4X415BGN+fMJzoh+ik/R4rBXb3XQvj2uDsCUk=;
        b=t0TO1QXsrVlYxlS/94rgr70KeDjORHhwDTtM6ND88EQ3rV7Y1ER1fo0a0MRQ3GyBgV
         T+WDH0uyFlKamd3LuGu7GAIOS9jIzjE3RPOHkLlKNvMZNkay0BpBMgRkNP0SoLf8EL6v
         3bfPwzFSa2VHIX8JKXHgvLExH52s8yp50rS6C+dkUSi9Dybi3tQkDdg0uevxsImGTl93
         WBAXkL5xq4jlT4bb0JTMiXBTkot8cXpCx38gMA/MZGzVfiYrUEwfGigNTJ+DJkoMLRJ4
         7qOqbBVgmg7baik9cpaikoUXPQ4luxp6zljByWa5oePppFRREic+HLqbkviQ020d/zJC
         /47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555342; x=1798160142;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQA2Gw4X415BGN+fMJzoh+ik/R4rBXb3XQvj2uDsCUk=;
        b=ghJ+I8SOWAqn/GFfUDdasdp4/BNs8b7xf1wWApLGsp1Pa7X8WsRUJ+rHSRPj76q0B+
         nIbb4XalgXytZ1mtUeTfFqTSny0vqaNg67gzlxVUzp9elZ74oRi3bIv+CLUi+5+50cvl
         4inf1gmus0dY58fuplh4IPr2tDVAbCUVLbFdSnSyoNhTDQmB+W0DnUSu0BGwemLShVAh
         Q3e630hY6B4oqHSPRDNFG4qBIPBd1U99XNJdVX4T9MvBULBueptPwVfCe4cvS2Sikxyr
         JAiKt8A7lkY+7rxDz9f9k7GNBNIQxNMBAz1QEwypH5+HtH6aFEQXDrxgleajG3gBHjGK
         PhDQ==
X-Forwarded-Encrypted: i=1; AL+hErEviYAwc2QKqOyfRuk9KVp1sipa0QnfC6IvcoM1DsXkBcnPfEpeb1F4W43/YcpNUdjRIkRU3i/8Xjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBe3b+EuCuOz4UqQ7OCJ2crLqt5MXGnG1hCv47wDcH7ipPQ1Bu
	9yTB8sr4IvTifqtlDJzz4rSfFPgdHarvlk5UO15pnk8tRMrYWeTwfK/V
X-Gm-Gg: AZFdTZfGT0u3o4pMTImgkWsmLAlINyzNgX9Bx4cBXh7ZCzcji1a0VE2dGoMglCTf8TS
	Ch6lOzj7XjLmK6EMi/2hvaon1LaGNM/ZC823IlZMGJcFbUBhV+Yzk2fxk5K+d4oC7UXP7lQAurI
	YKrUc43HB/ligPm4jtRsou2Rwa0jJzXu0UlcQFWtVegCvZ3m54YJqAls2ihXFSG9qgLrv7iAMhc
	KXyWdTZusOjhdqmuLTwvtYleE4ZwvdxHNGCaxck8oP0FoAZngDSEGP0zWUoOLPwN34DpXiPiHVa
	Reh6JdXfAetIU0d5W5Af06cItpv6ATrVrrg+rL/h2KJsOaIviRMteuKwasvAaDOFRsoz26refWH
	uusyBzt0uzc8fRx6ZYY5euToLoAE/cl5rLcdoF7RKFjBDaQpvAxxpCrTsE/CxOzjnoh4rHIcR9B
	ZfV836nph0T2H853m21F90NPcFE9M9KTY1NL1QqF7OTvWZaOnP8XtC9NluJz1keh+frZJGV0gwK
	RDxcbQy/na0kiPBQo9nR1CEdb0Zhsmsl9gkV4YmmjAicGYSPSRpr2gzKC5TqqiLMlFQ3f6UUE2G
	d94C2umKh2+OG3PqKfGdMm1+W+/6L+cHU/DXInCJmi4O46EUaCLNFvYQPDhYdQxf+Iiw0D3lc7X
	s7aY5
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr5173141eec.10.1797555342420;
        Thu, 17 Dec 2026 16:55:42 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm17919317eec.2.2026.12.17.16.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:55:42 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 09:58:46 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 07/13] hw/cxl: Avoid wrap around detection firing on
 size 0 LSA access
Message-ID: <aySFRq1Yy2Qoffs3@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-8-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-8-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:17PM -0800, Jonathan Cameron wrote:
> Oddly the specification doesn't rule out doing get or set of the Label
> Storage Area (LSA) with size 0 and nothing prevented that reaching the
> defensive assert that was there to ensure that insane LSA sizes didn't
> result in wrap around. Add a specific check for size 0 and let
> that through as valid.
> 
> Doesn't do anything useful, so OS not expected to issue such a command,
> but we still don't want to assert on it should the OS do so.
> 
> Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

lgtm
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/mem/cxl_type3.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> index 1ff01121f8..58c8bde13b 100644
> --- a/hw/mem/cxl_type3.c
> +++ b/hw/mem/cxl_type3.c
> @@ -1435,7 +1435,7 @@ static void validate_lsa_access(MemoryRegion *mr, uint64_t size,
>                                  uint64_t offset)
>  {
>      assert(offset + size <= memory_region_size(mr));
> -    assert(offset + size > offset);
> +    assert(size == 0 || offset + size > offset);
>  }
>  
>  static uint64_t get_lsa(CXLType3Dev *ct3d, void *buf, uint64_t size,
> -- 
> 2.43.0
> 
