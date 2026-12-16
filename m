Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428829;
	b=O8A5ZTnTQCuzcH4D8MQyIhBO9fAbvBn0u/6P2bYt3BC8PieXShtPE4NLTr72K885G9YZ
	 GGt3syRaPlYtvIfxKiaePKpawDnXCdSdWjSX2OsKvIVHIRX47SbrejBqrpMnElEy3FQkt
	 df7aaJymMki7jFWmNz5BHEpDoqk4etEaptzd7+QXGWfGMi9p3L6eOYcK+viHPuZzixRcH
	 m9dASrwTRqunZC9Orpq1pQn/fhYwy0goDr7reqD8rXR+4sMarZh0heGKSr6kFWLpfEaEx
	 tzJgp/kH/lsaJYId/jl5jH0v4rW8V4tO/Wn0FpZWGVzx0Ij7EZ13pLJmu6n2azuFh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=meB2heaCwNzlMpJ2UJzP7uqLqTNzVidz5q70qhgG2Ns=;
	b=atmiBN+KcMiT8NZrzIluEDiIAlb0aijarQH/7FZVAKKVVldS5Oj/ikQd912JAeDW01CF
	 ut6d651mJYAZtoq/QNBHjyVWf0NmRdpHs/V/0HBqHjyMs9DApLzQ4l+xoPANzlE3WJ91C
	 /x8IEETY8SeldlO4Ll2N2L+WsbE/awKO1NSas3R2m7RyYnsq+4zd202ruJqUVm45dI+3s
	 8Cl4SE8NswF6+VwToDlzXrm6eC2/3WSZTJujFfk0I6yEUJLxOnRMmeQ/Ww/zBO2u/7qM4
	 uDk5WiIsfvhWNjwgsI5QOSF5i/eX8qyXXv8bjbJXRnjLnAaFUt9VYKrTn9G5feTEBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DYN6YjqA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483FA606A32D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DYN6YjqA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so20015625e9.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797428828; x=1798033628; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=meB2heaCwNzlMpJ2UJzP7uqLqTNzVidz5q70qhgG2Ns=;
        b=DYN6YjqAXzG3ZoHb8ZPRfce+S4Zp9uOrmdxjqnle1N6pQUHY6bFNQL5UMNXlMW4Jg0
         1Ui9kekUyvKag/AeFiQ1ArJ90qOQaXbGK4PWsNsq3zhyDPmecLGQ3OH3aLFxUZsFmxjs
         yoLitvImOkk0mzAGI6hyZm00RUsyPQVSSFLrpGHAlrPORgJ0z41Op1Elg0+TnH799OJ3
         JsdgPQHmwBw65UvYR30+kOpHUSc6hA5kVpBWhqu7MtUReZu/ucD2XexROp/CCmwwVhtb
         szZ1+uGGByUhB9XuSlx3gsKtWwNguC+3h0HYwRHJaPFktRYCqey+AYIZcnko/ApDg9sO
         Vnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428828; x=1798033628;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=meB2heaCwNzlMpJ2UJzP7uqLqTNzVidz5q70qhgG2Ns=;
        b=GCjJWUCSrlQiYboS1LQtPYq/7y8XQTbFs/ohLrorSW5qG3SPIttz0nO9nfOgAxpwNa
         V2xIeoGI5MYrRHW5mfex1KY7bKVC45lq/enHnGQZAXnGRr10V252w6bkmY6KB5VU1FME
         QBd5cm4UHj/TwfaQkghADBknCrcuggoBM+9QZWl1PSJ2OCh79vhXFoIAKL0/07Dj0ySu
         tqgPEHJ/aABOYx7z5iOZAw9S1/DW1QD5YE5GiCFOwKQiw8/D7Fq01nDPyILHCFjf+I43
         S19/6zugEG2latz+DxpW7sFodx0Wl+QyQC4Z+gfyJyNb3meQ/Y0eE7Hd1HFQU2oucB0R
         jkYA==
X-Forwarded-Encrypted: i=1; AL+hErG8QBRsF2q6k+OAtY103KfQB6L5mXUIq+owd/FYp6Ol19zimJUsLOZUKIJqDrpB6mnfOeY+LJh6s1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH55o/Ry1uM3yMrjTzbk3/X5AG26R9Ne5H6tg/qUwOQ/DXyJphs
	wx2xufzU4eWkhAR0ZLBm8Dpmr9NJS36yiYFP+SNU1Yx6CwRxkNHyyFIoIdsrJ7NSYpyNoVWZiaC
	qSsL3MkE=
X-Gm-Gg: AZFdTZdyst5V8pkgKcWQ8/l21vMH4TiuakMNbYXTZsJKPSQJ9a7zxhOmiJztAZIJE4H
	JFJIzDeSA8O80FRLyZ1gdDiIXIUMlgoHihHHuiGwvAJnA9eqlYHczwIQ4TltCeJiNaGbrE7oRfA
	I96xAEy4GZpgoN6pplkoPJYeZ/SnNdsBNdlmdw5h9Jx/Y9oVFno1KEsJSHvmdBdZVsGzCFt3NvX
	sFhTWwvTqszJQu6NHEgKaXmehoRWGWcWdfbPmgvCMtH8YN0siCBnhJw+cPLMTipWzWO8yXxQLaf
	4EEYXBfhKS9Rv8coyfl6S1tmuRhlbL9ntVocQHIq++V7vxF3bSo/xVuJy8lFMkKGl8BC+5jzAG7
	rXX7A2KvIks4lteBKeAAWqWy3OL7Ne+JqTCvJmsgxrsoqzHRAY7VlMm9tWmJybmseYgBevJeij5
	fVsYFIFMKQ2x8wupMVI7jbErglT3EG75kVLaVHqcE3FhUO8LN1dUVlxOKPQnMUCic6QD6g3kmQd
	9rz30eSrK47rQwwr/G2D7WA09ta/x9J8eqIvwOByn5ROoe2ZT8u/rWDTVPFYjLAONIk6VF+YWgf
	U/RxN/G+bojNNu+aQw8gLdf3O1UhoKZQsBZXgTMIp24rCfBE/7fOxw==
X-Received: by 2002:a05:600c:4e12:b0:4bc:39f8:eaec with SMTP id 5b1f17b1804b1-4bd936bc2f9mr46697415e9.15.1797428827580;
        Wed, 16 Dec 2026 05:47:07 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:47:07 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Subject: [PATCH v2 0/5] RME-DA capabilities for PCIe Root Port
Date: Wed, 16 Dec 2026 13:46:53 +0000
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAE2WImsC/3WNQQ6CMBBFr0K6dkw7AgZX3sOwgHaAIdKSFgmGc
 HcpxqXLl/z/3ioCeaYgbskqPM0c2Nkd8JQI3VW2JWCzs0CJuZKI0A+VhlEzgR8IaJnIxk8A0rX
 OpDKpuTZiv4+eGl4O9aP8cnjVPekp+uKi4zA5/z7as4q7X6b4n5kVSECFBlNZZPmF7k+2lXdn5
 1tRbtv2AYc4Dw/TAAAA
X-Change-ID: 20261022-jmac-pcie-rme-extensions-ecbc501d4d7f
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c

This adds optional capabilities, all gated by options, for the PCIe Root Port
device: 
- The TEE flag in PCI config space (x-tee-cap)
- IDE (Integrity & Data Encryption) in the PCIe config space
  (x-ide-cap)
- RMEDA DVSEC PCIe capability indicating TDISP is present (x-rme-da).

These options are given the x prefix because we do not actually
implement any functionality, just advertise the capability. These are all
capabilities which will be used by later patch series to implement RMEDA
(Device assignment) for emulated Arm systems. It's likely those future
patches will set all these flags to be on by default if the x-rme option is
given for the machine.

This is a rearrangement of original work done by Pierrick Bouvier
<pierrick.bouvier@linaro.org>.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
Changes in v2:
- pcie_add_dvsec_capability has had some useless arguments removed
  and some intermediate variables removed.
- Patch series has been reordered, to add the RMEDA DVSEC capability
  first, then TEE-IO and IDE.
- x-rme-caps is no longer a flag for the Root port; there are now
  separate flags for x-ide-cap, x-tee-cap, and x-rme-da.
- Since the patches have been heavily rewritten, I've changed the
  commit author to me on all patches; this is not to diminish Pierrick's
  contribution, but to avoid him getting the blame for any problems this
  series causes.
- Commit messages and comments have been rewritten following comments,
  particularly removing references to the 'legacy' PCI capability space.
- Link to v1: https://lore.kernel.org/qemu-devel/20261029-jmac-pcie-rme-extensions-v1-0-212d2409563e@linaro.org

---
Jim MacArthur (5):
      hw/pci-bridge: Add pcie_add_dvsec_capability helper
      hw/pci: add DVSEC RMEDA capability to PCIe Root port
      hw/cxl: Use pcie_add_dvsec_capability
      hw/pci: add IDE + TEE capability to PCIe root port
      hw/pci: Add some more comments in pcie.c

 hw/cxl/cxl-component-utils.c       |  5 +--
 hw/pci-bridge/gen_pcie_root_port.c | 66 ++++++++++++++++++++++++++++++++++++++
 hw/pci/pcie.c                      | 54 ++++++++++++++++++++++++++++++-
 include/hw/pci/pcie.h              |  6 ++++
 include/hw/pci/pcie_regs.h         |  8 +++++
 5 files changed, 134 insertions(+), 5 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261022-jmac-pcie-rme-extensions-ecbc501d4d7f

Best regards,
--  
Jim MacArthur <jim.macarthur@linaro.org>

