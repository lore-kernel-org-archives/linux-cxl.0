Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834442;
	b=PUPvUOjjgWXhIPSWL4vdD+llONHyw0LakfTWkcO0/iBf8Heh6W7EMBjVIwvzF9kN2yA5
	 j3ydsFn72SwEamxwkPpZdw3px0DLFzgBvRSV2IjdJuHwO6bknXgfFJImeB0VHXnngLLrb
	 LH7g8j9vT2PmfCLMwXKqyGnW1ZSEElc3asi2qnNPl5MHZrx6Pzcq+6yFk8NjTa+bFFRd1
	 9f9gONkX7kj1tfEsiHwiNTtiJrU+DOieEbl+X0VSVSdUn4HE49dp/78jYV8bhFa/0hEnp
	 fezNoFez9d6xZGQVIHzggcxx1fWisN7FYxUtEyuNvJNbq7zvE1Z+1Tm6d6GlS7YfiQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
	b=rRHX2n/OOABsZC8nEZiE5T7opnwN2TMFS3ZzzP8ttCituQLl4o+F7kpoHIOgnEHBKuCM
	 ic2oVHR1Z9QLmcQzbsbNbcQBwGkmasot/583HAUDW3U/OLyLaiA3clGm6i66OwC8g9eQf
	 mdpTKY5D7+AUEki8MhE+CVbr8efMbd8766UXIZQFQRovA+GhxOPpLIQh4/MV68dC8c4vq
	 4Bmvo3BEPrf15apNMFlfUnapvTKvOKYyRd8cFiiFtX7iALcK2U/HPRR/hsSG9fSWej+1D
	 IgIm1Np+w6NBbaYKv1tx/FrHRWSEKqtx7/vgFxRXeGmC/0XKXumoDIBvCaMrVm7VI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZgtXbGT;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F085606A31A
	for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 06:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F085606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZgtXbGT
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f52b177bb7so57695315ad.3
        for <linux-cxl@vger.kernel.org>; Sun, 20 Dec 2026 22:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797834441; x=1798439241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
        b=LZgtXbGTTJRiNBvLqN2n1ZTIUKB2Q8Ij4wzAz6qhiMCIeAv7wdhc+QxSNUkVoe2z5f
         vFs1PX8XhgmDGiR8lR2bQfZN4U1VmNgNaS3qLZ0kmHiy+cX5i48Vg675IdzNZKHENenl
         D+DVn4gAk2xY3xtdXEel8vp39jf5q51Iqgak4yrer4q3Si/7R+wjDf5a2nDfVaLQc4Xu
         Bbm20Lm+SyoxtGF7kebB20tLJeIjP+MBWp1t1OiKBMpdBpudmxwKA9ssT2wFtWeSbT9P
         KNMPEfjHeEQSreNpW4yatDqMvdEG90Ik0VSvlGkOpcWV4K7IeplDLN/027S+GG3wgdgV
         PusA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834441; x=1798439241;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
        b=0BrjtFg2MQz/Z0uw2zLatpprvyQI0ewVEQTYMjC6lFXn4DK9iVxhqHzutYAHMsX6Zs
         Q5mTU/KCutLbBkqsezs4mYH5qp68+svm6tPrhVB/V7Nublxqk1HO1pcx09wKhouC4/+B
         lggC/cCbUesfzXN+/CKqfIEchsp0kdvdFkKopD2xCSKZPx9VDR+iHpppIWQke3FCzLfH
         J6N/heuUwxN6tqgBx/qz13e4tdqDSHeVMlKUcikDfhDi7eyq2hjR8EJCF1EoDynj6ca4
         Z4xKpRHmgPN/JY0hTGC+z5bOHZ74ZOTUP5ErO8F0wc4a4hz4kvhDB/XfkZTv3UI1JrFC
         yMjg==
X-Gm-Message-State: AB4q+uG1VE1KRYRZs4+ojEUr227p2cPCiP7kE0sUb8DGcI9+okQtasND
	UxEaO3B6ACt8Kwq5PkmrV7taST/Bxy7bExUFECSS4GMSZxEFzGq7CuEp8nHl1R9muUA5kOo5r4C
	0P8gNWqD/gnCuWktKVUE0xwyGijZnlXWfEQ==
X-Received: from plbla14.prod.google.com ([2002:a17:902:fa0e:b0:2ed:e740:3702])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46772265ad.37.1797834441284;
 Sun, 20 Dec 2026 22:27:21 -0800 (PST)
Date: Mon, 21 Dec 2026 06:27:20 +0000
In-Reply-To: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221062720.3267041-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal@kernel.org, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Gaobin,

v2 looks clean =E2=80=94 factoring cxl_register_nvdimm() removes all gotos =
from
the guarded section and ensures both device locks are dropped before
either the put_device(&cxl_nvb->dev) error path or
devm_add_action_or_reset().

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
