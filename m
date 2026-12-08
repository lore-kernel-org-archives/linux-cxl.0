Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719490;
	b=tb3e12xj59XleG7VANejVV438PYK+zM0L2uoOmCitZafcCzLBLT0Tq0SGYm4M4/4IXiG
	 ZDiiqUjnIj9eMR2t3RNCCdJrWYpIPiA5h4qh9fcAJ9ReqFsbDt9+VKecKl0OxH1hHCyup
	 S8yUX3pq0um4DIXSD0dO6omUWlmlt0uhCD/PtqJ40YsSQD7knbb2Z0xJMWVOTajLnpfu/
	 KKyk7k+soQfxyJy0rf534ZIm4yKdfikhlF1MyvghubYc1T3vBDVvla3MP7wrbhu6wZ5MK
	 huhE2cDGNXvPFlcJOAU58pyF2MNHaI1Pmv6UHRRU3VxczTevOSLLTpBOvUQxf9V0TlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dcAAR+yLv8Lj4QiSxo9knxrwINcNF5lhsyYqJPEBfIs=;
	b=qGaPHR50Hk2Q4Pm7qE0hvcGTRekA8cGkLhRmmDmL5zjKchk67Qi1LZIlQgPPfG3U6BB0
	 Cgv50SQ/j6wcx3pEQASJYnPsPnOg+0ywFl55zwlGU15kPqlg5SxINeBW/incpvLP+abXW
	 jTMTB30Oy/G3K/sLoeQ+jV+2EksLBuS8ora8+7jqYdgYE5WoZRejZPEHu8VkuItXkLaXZ
	 +9b/UZtHxHLx0pcWqbm9F2ezOIZYbnEyyA9DvlP3zWF+clCWLOxAFWbSTRGv4dqNl3WbE
	 2r+imEywHQYjwDRjiaBNDPUs0yDFto7KD9IXvzAHUswedXHjHwBS7qOA26OdP9j1Tpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdStNU25;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88749606A32F
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 08:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88749606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdStNU25
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02ee04378so37875505ad.1
        for <linux-cxl@vger.kernel.org>; Tue, 08 Dec 2026 00:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719490; x=1797324290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcAAR+yLv8Lj4QiSxo9knxrwINcNF5lhsyYqJPEBfIs=;
        b=YdStNU25jLzUXvJr+s/LJqPCbWZ7c30aundOFBkQFcEkBndzj85AlF7DHgOUrirOdv
         c5epuTgj1fXQTBMQ7UyqXe+iVbhZj5q06D14t5WMWyxBE2BMC5wmx/ElQd4HmCF1b8p2
         gbtbOgbmlDgWYLfGfmFA+d6NtEp75mO7TLR7l5w0dwvIuUJnilftthZYGiZih296YJlF
         cUOe4LDbjiXO6nEZyyPJ0TKjJxiFD5SxzIEgKneifWUn6gNoYPlUbnCAlUgENdbvgy3Q
         XMgf0Laehxi/dPP9Hnej5aJPva7NjFE+BvGOXpKP3HS/1/biADr9MnzFnSoFJhsVWlec
         /Xng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719490; x=1797324290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcAAR+yLv8Lj4QiSxo9knxrwINcNF5lhsyYqJPEBfIs=;
        b=H3Q+PNfpsStHRybKYOjh2BIkXsDvkWAaDMPbUBHY5GMlzhX6Ffm8oV8W6dtqc70Njt
         4CWt1QZ6z0CEwV0PZIMMPWsxQA9eIz6dj3sq0/yvEnD/yI+0VxDJ9XJnVKhsuWQAVDzg
         u3VRNcW7pqbDXwAwMlFcjdYoxyXDcMjezuXxS48PxPbIsnvDPrlflW9F4+qJMAl+MhJS
         +lU8TosxMsLJaTCXu3q6A/E3gFdibWIxU6axSOEh2rfkm8msa1l1e8rBH4WQdfVxXbME
         JnIeAFNHCgSZI4MPP3fEcNP4JLtmJrrN+mFVZodAsPfAQvR9xK0KhfPCYQ63PyhcuBs3
         3V0w==
X-Forwarded-Encrypted: i=1; AL+hErE/tAAvAf6POoQrI98zA7NJ/27tbn//p4ozVrCIZEVvpHTXqpybu0BREbQuwwMKQWWf3TKCxNcvHdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9DP4pgYM6P34oH2t2GgkvwUiYSqDAWDfKxzbvaVfMftkKIPoT
	cI24qreDW/Q5IWAvXePQTWHkCZO+Ng7Odf+1SIKoYuu6VEs6zfzKmehB
X-Gm-Gg: AZFdTZdGx1h3x4dwVfgJPIlyV5w/yJR3UPMMtJYQdnPwn4b07ps8U18D8NAfuPfE3yG
	S4xsP9BW990UkRgUuHLljwrMMira50fR2JHnU47MCIeGtU7ZgFxSYpwfckasw8xF+o3muqL/BU3
	E5n4V/5IosOaQaFY/7kn6bcdrXca3MQ8c+d7DtjOndrRzVFvnd4vZqRGp+JW96pg1fKPZ7qw/Yg
	nL9rl2F6rXYKyNwxIgT/DObGo4WNHRlYA+g68f+ArF/aJCEOFWXBXtbFyeiof9ggz4GmDki2TjJ
	ZAfMT3erY0XhvdyH/wUTJP8NvoXkyPqTKpf6I4FhZ79vGXPVb+QlrNDlhEkzzjoQxCe2qJm5/6k
	sOsE0hVjffBZ6vg8SsJ0GRST35INwvos/tgVRiuXm0EderVHTtPiovcZo+rrznL8wjOFT4PbQ19
	V4S+bmn3IN92IWaplW6zLnJ/Hk7RfX1RtppdPyFL+H34ctucQpGtA5EYeu2LKuSXvpdByAGOpKI
	shxoDIpNCyaXW6IZ7SBIIMs1ENqlztf9zzhpZ1x4N6Ocy9s5l3O4+FHuZSyLM6qyR7FS6Djwfha
	27sDVdkeXuqvLnmn7/OyamdeFnQdKT/zAfTD8JlhBSA=
X-Received: by 2002:a17:903:fa8:b0:2f3:fe85:1a2 with SMTP id d9443c01a7336-2f3fe85034cmr19787285ad.23.1796719489796;
        Tue, 08 Dec 2026 00:44:49 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm62917355ad.10.2026.12.08.00.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:44:49 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: sashiko-bot@kernel.org,
	linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	alison.schofield@intel.com,
	dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	vishal.l.verma@intel.com,
	djbw@kernel.org,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	unsung0317@gmail.com
Subject: Re: [PATCH v2 1/2] cxl/region: Fail region creation for a root decoder without a CXL window
Date: Tue,  8 Dec 2026 17:44:43 +0900
Message-Id: <20261208084443.17206-1-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-249945@kernel.org>
References: <sashiko-outbox-249945@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

sashiko-bot@kernel.org wrote:
> Can this read of cxlrd->res race with pair_cxl_resource() during
> cxl_acpi_probe()?

The window is real: cxl_decoder_add() in __cxl_parse_cfmws() runs
before pair_cxl_resource(). A create_*_region write that races
cxl_acpi probe gets a transient -ENXIO, and a retry succeeds. Before
this patch, the same race could reach a NULL cxlrd->res in
size_store().

Auto-assembly should not hit it, as endpoint ports attach only after
add_host_bridge_uport(), which runs after the pairing.

The store in pair_cxl_resource() takes no lock, while the readers hold
regions_lock (__create_region(), __construct_region() via
cxl_add_to_region()) or cxl_rwsem.region (alloc_hpa()). The unlocked
store predates this patch; the patch adds one more reader of it.
With this patch, a region cannot be created while cxlrd->res is NULL,
so alloc_hpa() only runs after the store. I can take regions_lock
around the store in v3 if that is preferred, which covers the creation
paths. Closing the window would need the probe reordered, which seems
beyond this fix.

Thanks,
Unsung
