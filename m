Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=w5iXDazXUOolXJA04RnCG8eOLaFU9J4N8M1Tl46qQFnnMbxq7lhhE9Cq2UtB9Lg8bUzH
	 hKUl29phZIB682/OMdZOlUU3eWWMPJ1TdalwlX+y3fDEypvKVEE1mgKa+ugHdPU6lop4G
	 Br1jKUvOj/IBJMkcZ2sjl/XTV706usqk4dibskTx6l9mh1hA1iFItCFglKTHe0lBqsXRF
	 eyt5Hh0nda6WY/dmCSZpUiXZ7Be8tm6HQuMKqUy06jgmSfi/w9gYvXdN2jJcp3ZIrY8Qn
	 5ACno3gPJeDNfw2BRg+i2hTZnU0nqKBtkYs81SMtD7uq0izhBTx2GomhF/BgLZ21vCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=njOulcZU0rxj4d9kWsXyFO8BpRBZfgOZXKCNx7LYhGWogkNOYsuIrB3tqcb0gdKwZgSB
	 z13TwxKkFITqm67tNRfzFJoPMy2EJWQjauIrhUdk/SqsmnaYpC2vnyRTezV0Lkw0s/n73
	 cPVPtsCn+acdQn69HjUMMlL76RJ3gyW3OPGgEF034C30ReIBEVkNWfsSrtwbxoAedEn9Z
	 UcqCo48GNVwKPYqBRknvxYOTZsmTl7jZAZhD874f/3wsXF02uQJkAa5ZyU5e2NfDeX/+j
	 XP+Wj9igvoR0cdhcJZm08Q1fBc66rvrweMJAi5kP58fJgEj0aHTdP59EdC2wEsasy0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF22606A337
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF22606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so301834f8f.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=Bs0Dq3Msa367pFBBMXME7m1yiR1oAvOZbaIPy0qVcoou5EssbjAxmlxsBQTEVsDmo3
         8Npw0ZvouGKubJFq3pKjAcIW2MTs/6eQnvRGiwkTFh5ADutD2iutfoC9f075uQ4ZJCwf
         ZoDdq2YvaKdEvu2zfu2Gfkyqo+/NT20lUsdj0K1Zf12Qy9x+mESrHjVzXqFIj+9Os0pg
         h6vOloBwDz0upatv+HX3YzE48jsMz3JXp4n9RPb+IUJZhnMJ18pM5hopwYb5cj6lNtQP
         Ib6MhrmFQF0yGVlMKant0GOdXrDXHN2fSKsYUteY+A5k0p8Nl9IDSYWD8LT5049vNLVT
         4amw==
X-Forwarded-Encrypted: i=1; AL+hErEO3YPP+gd1rx0f9ofreVKSvWGNf3V6AQD7Au+qvAY0u0ApIW8vXNO+RkC0wZXi2+Q+Q+GzQfXABVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Qt5WyjNvKuWwV/GinzOWGxk+Vn+BcCOS4dDVz7HFCAVYlIwD
	5JOPWEmZlMyW87oOZAp4bPoOLR5i334shPF1mNbDwXGUfqoPhiTF8lBE
X-Gm-Gg: AZFdTZcrVqQgfJwDM8H8G++gsMYMrcSQWSxyauamncFkZYC4ENzCLdEnU4teyy7yP+s
	7F2NS3HzGr6eqFAGs4np8AdTKtVgr6eF0AF6AW0R3i77ImEo7/5F+rkZ3U+CY0ZJRpFym6o7hdX
	aOXxxTXJTPiMDYrPCy4cF+8tx2BvSR9BTUWS4WXgRxYzcfiUF3juxMgA+8s/WM8jhaFm79FcPg7
	h5b3xSE37Cunn9T5NblwVbMV4GUbA3VPQed/MhiQoxk38a488LPHKV+WWPrtgrXqOZSPeYTZFeN
	MpcJQ/kALDHoCLk6eDtokyv8PiQWw8bxRMlR3gy16fJ0n5kxGR5qFdnm6/SxU001UTsApa6xkC+
	OKDEzphD57Z0geqOD13etNUMWhgNlcHoPqsdVushXxK9kNIcG6odHOqjetABoXisyq0fDs8kijD
	FyXCu5Hghc18Kc/u70YorJIUQDes/PLx7qw6z4peVUom5fEjKHyDCTzzMiD5U7R8Eb9REr/MpHU
	ebBYBnWuArOxb7SgD+X15YhQbNqTLmMAjIbZ10W1+DMkykPLEsgX+wROqDkhhq327LrdoaKTy12
	p642cInpulAkh97VgLyAiusGG3ZdpvyzNCMzZkumh9Hgccauvm3ZxwwlEI41/BTJcr2ZUYhkDPW
	ZquWRBo/rHqvxaXdQ2uoYEw3W0BF7br++P3QpFxu7AGYLuioORj5q64HoOoZN6PNdc9AlIM/MaL
	IMdXtpT382sQbjIw==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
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
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

