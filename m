Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511683;
	b=un7QzZ0dDQvwJpH1Ef/oWJGaDfsY4uv/4Q0wo8wtzqZtMXDO6ag2zn1ABOTOYrFPN5pE
	 zS7FHvBuW1N6D4VZ4Uo/uIvkZ9zV92xX9q0LbBZalcQhqLZkodBsDPgQYcIwbO1J/Ngdu
	 6pqcY+0xfYkgTg21dKcWbWMQtIkPPxqUW9aemB8KWgU+nBNlg5SZkCDneOyj7hl0+96zb
	 sL7ESrxjhemVSPK+eVK76VxnCTsaZEORR1G7PibX9pM5ExiIuec23M97OK07QDde9zWEB
	 8U3sAynN5h/w0tnZYufN3fb8FAgV9VveXUTHkHu/pqF66VNGYVHJAp8fTbrVAoxNytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IJrtWIaZuxjrN9RnCfVgkkG0gIioYqvDVFtFYdYmjg=;
	b=tzex+XGSpPYa/ZrsrWzye/Dx8Vf9kOvmGqe2sTwhC5s4XswGbrZaQEh1DK3HWsSDS7CE
	 qIdWYlgre44JjZUCVcfmIpsD+4oP0G91Y+zA5boHaqRbZQB/E/gxrQKjLItBgNV+2pNFN
	 T330zw0abxieW7qBUtjfpUD0/Uw6j6kO8nz9gCUECpJlaBWW93OZoKQRavUCPTOZagdyM
	 sXr/KIcfvNh+CE+M1x1O0ihzjQyKm850hAbh6goV0apjSIsl/AaCWiX0eeUySma4Qu1zi
	 kn0mIPg1YUVnB9FmuGpNMi+3oLucO6lpFvA4faT0uCzG77xKtRfMisNbvqREDOrx7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBou4nob;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA720606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 12:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA720606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBou4nob
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so1835083eec.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 04:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511682; x=1798116482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IJrtWIaZuxjrN9RnCfVgkkG0gIioYqvDVFtFYdYmjg=;
        b=uBou4nob5fu2An3bfIWMZfRpihdrbZbEVdjlZ4uS3IodSPFHv76XxaVGzt7q0/W3md
         gcO1dLDpze6fpNfV5ebZPc5zoJKuPUU6x9TOvLhG3JczNOXKkbK8pvGu0h3/Fv322uZI
         2fy1UHZ872jqoH5ch/TkyCLjDC/hX5CVXEi1C+eUcAE8acV46mpNQsUhEPhmaFWDcyDK
         gqk4+FPi6ZMAXWx61TfPm4cCiyKoeZr7OD0xOP9pc5a0rthnIxQ+FWPvE3QNl1jnkK4e
         rXCLdK4v99scGC5WgxoVzmmJeK3dm92FWgQ9K7F2RECGzkjFfvof/2Fcx+NCjL5RHZRu
         qw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511682; x=1798116482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IJrtWIaZuxjrN9RnCfVgkkG0gIioYqvDVFtFYdYmjg=;
        b=kCo7UL5lG15+2qXvzVXMj9+hGT04tGi7zVuzdzPvJOyHxEzDBmY+qxmVZJx7fuiNHq
         RS9zg/8Wu6UnrYP64R0056blRs0koDFytEvbwbjK8f9rOlgcvVLe00jIQ37NsFC+rF/N
         TaYXWIL9iJNKb3A6suh/i7Ws+z5aUCZlWnQL6LeuJ/m8kVby2084p/tYLJVwxKJRL+tI
         WCKDwm49wuZ0cC0wWf4yYKUSi6PcRfYT4ibJBP/1anD49Nm+emJv6D/xZEX2/B5oYvKi
         5agwUzmpmNxgVkX7USlGlZZuCS81U/RALyO9I4GNf9usuZqV3MUm55ooDwW1tgbSGZ/6
         06KA==
X-Forwarded-Encrypted: i=1; AL+hErHkTNNj7JXkvnL6yTMKc0+sF0FOtRqit35azold6+gXRoCBgcdAtvzcVuz1sobvDkfR75oy/UiWAyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUZ/0OiXpndXW/11bNj5L7904l9f6h0BvuwU6M0CuEybMxg5/U
	RTEMjl2HF0WK0jJQLRVhhGQKGvhiEXXQdgCnxB8NcuJGWamENvzhNlbop0RhVeQg
X-Gm-Gg: AZFdTZd27g2XJXTxGxjFK4uxDSYxJlo4HaKyjgrUdW/S7+RLXRWLnD5rlxCZqWJcYl9
	XtWqC8yTj9g34XN645REBFWHidk2UPWtv8kAGjJebhOYwbx2tTCDOktzJOwFXKPUEQAiw1rD8Eg
	1DeWd7kSIIozdZbb2ZdeMCfFDv1qTS7xTFrN/XDNX11xuMLvDMOzNej2ePGuIFCyVbLrPyhsjVF
	X1DzU8+1MKK5qxlfma2rEPgWExgVJKxMSDRtPMICO0yBSdOTg1yIcWVl31Evpdk99HHmeI2i6ew
	gmJHP7ulSHcJN9QllA8iCiVgUWlxUwMcqgvNN0dC88cT0ZKhKIdvPTZETZtX9tzoQVzBgP9jw0s
	3YqoGKiAckYILPVfaefBdZMjvWHP0gLqLCDAoFL5leA+6AqHJxXjDM3zoUOxkbXaZdyoOXqk5i6
	ajQeIa5NugzdIedgV46norLIQ0HEcHD5UR+MLQAxIBz3LQZb65mQwYSyE4ZilooEP3jjnyY2bq5
	rb1MziZVz/fZVuD1IOSVuy8KO4lKSGKw2bb3Z/nUJAJIMZV4yhWJSNXtxtmorJ/GRh7Qfg0hhzy
	AaX1KGIBmvnNXabln57fIC/3p+/+Rqw+A08QNnCwIcC2416hhzBuqq3HpzF5+CUvVLS4MEjldAv
	Cr4q+TA==
X-Received: by 2002:a05:7300:f690:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38a721e81afmr2002819eec.2.1797511681639;
        Thu, 17 Dec 2026 04:48:01 -0800 (PST)
Received: from mrlim.localdomain ([220.118.50.121])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm19506583eec.11.2026.12.17.04.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:48:00 -0800 (PST)
From: Mirae Lim <lovemirae94@gmail.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	linux-cxl@vger.kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com
Subject: 
Date: Thu, 17 Dec 2026 21:47:57 +0900
Message-Id: <20261217124757.3023-1-lovemirae94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201115128.597068-1-lovemirae94@gmail.com>
References: <20261201115128.597068-1-lovemirae94@gmail.com>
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

Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset

Ping. This still applies cleanly to current master.

https://lore.kernel.org/qemu-devel/20261201115128.597068-1-lovemirae94@gmail.com/

