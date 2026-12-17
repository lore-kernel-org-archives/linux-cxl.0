Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=bhPHnZ7oKYhdmq4JPsN0bMC2ffvZu+xPeDbaWrZprNMhRQ0lDDH/uWd0ONxDkpO0QgiO
	 sgAVtdbf0l9CoOda4kUJg+PYweIv6Up+K8mXw7Sz2zvgQrg4vebP17qMIkiNBRTfl1liL
	 i3micprV51vgTBkcXlQclxZYYYxdLt/4BlqMbe22LpSx2xhflnUcxqxhImd/+hc5lMrKF
	 n/PAdYkAUEtP/43uZ3ZLh9zmtV4QKZOD53wXkwZASKXwKcMviJjL0dlpcmegrUcMuNeMb
	 qDSs4gmeEyR05u6VPT+WwpGdTV1cGQXhfqcld00kr17keLNnrSCvruDDv1mMeSWe3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=CKQ/Z+MEkkVq40qJnqKBEIvLmFl+gTwSKnEmBza4Z4uC4WoRUo7bkyKCw3T90I1+Vx4B
	 doM0SWCCpkJDqwwJytpPjYS5EWXKoY0QsCgsVaS773/jqCD2+NGk2JEDDceEDLs0+16YO
	 eRDY7h4v1etzPEK316fwWLPq/GRIbAHtZERI8Hj1+RYllgdmBtqyFa8cB8gWuIsOQUOuw
	 jddIjZfdQnMO5GJ7qeDb4oShUVNaFxi5dzJW63s5/tujhnn55jPkGkLwSP5dRMIZdLLzs
	 7Duiog5z+qGhbxCQYB9QsTgsNJQ2rmbY0rUfQUvgunCjqvt6LPSyiWQONGvWpzgIQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BB3606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so275066f8f.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=HToBWVYNAyvj63XKmsoSOhOky9z1Lwx88jjDwxtHRu8cL/MUy4mLhPHFGo76GRzhfS
         /nsvb6wSHPIVxpkl7f22OLx8WwXQYWeMqtm6TN4isMP9SWs5jgCPTf/CVpVB9VVdM3cr
         0qC6LyLSpIxLGJjaHdEszJ0GFVb+oBsrZgVpga7tuU00hY21QHvUnZ8P0rAahKerpwNO
         gh9fE96d5+VCaq/dF+5+dwwgVCSQaEW5Vm+DpaRnb6wlKBsWnTzC5GzBnoyQdk/CvDx7
         ah5xpRVblmaMfrJiOA9n50HBnYXyIAJWaqUc2G+jN+Qi4d0rIvPxpdjn8iKnZTgLNNdM
         cQbg==
X-Forwarded-Encrypted: i=1; AL+hErHuc+PPKC/Z2pGV0FpBB9mfNA4U4dhPjxySwkLDVjGDWa7oTkrpQZUHRZMkVinm7r+7Gn6UFKB03Q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaosIAvVdYPIYjD/lycTD1GOzqiJvoc8h1aRNrG4sJKVtYR+0M
	zib7VwkwjLKNTHaSYUtZ2w7NucA8iiZXWBtWWz/NiErs4WwMNJpWSP3g
X-Gm-Gg: AZFdTZfk26SF5lWnjfr38O7eZVkolYovxilJHCjCfr2Iz6Ro4i1fCDHvLD1MpL4Qn6V
	dqYiP1AwlujBM0GSJFt6GctlqUaWiAqagVyRgLoqMwD+0VnFvkDM68lUCJQOHRubjX/XYpvpFRk
	N1/k/Ij2HvKZDEiHS0vzDZUUQfYwuiXcaKH/z3PJKNiTQXLMXqRKXHovNci2ce7/3dl7MZlc0o5
	xSQdpJaOJAVgbXnWPZVyZWqL+3utKeGKm3TESYMpyeWGcjRqZcTnZKelWy/y/YltiGcm+ln0QPw
	MijXfWl8+jA6sfvUIhPzjtbLBJIwvNdN76+Epvt6K5NLZLhr1mGhO6l4uvOcy9C4iyJjoeH05C6
	zxc8URwDjyZ0exANKqFFOnxBrwbA+P5r70FAp2zQv4kOE9uNlLFqZEF9NcqAOEZdkjuSfn4Dfz/
	/tW5bqDmXhEIX2qLT3Z30Equ+nh1Epvc4pSL+zwp4bnkSUxTcjA97MTWnAU7gJYA3nMTxiXfWQ3
	yxRrr5fm5hpkfo3e6A8RrUYmy/Div1FPuBagA3Wkj9tvSUBYQQQE+iRaelSksBGCBHmj8USq0Fb
	BcHpbBai6/pe+kyO2NWaeF6gJM1eXL/H419m/psvKK1sDskbq1afqysTaN2LKRYaEbRPW0lhqJF
	cA16nbSryGm3xNucPNXOmJxRL4G7sAafgfzKcBeAc3slKK73OotVpG3Do82uHNxGps0LYBQDfNI
	El5RtA6IW/Clc36Q==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

