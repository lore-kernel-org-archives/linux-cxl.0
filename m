Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174449;
	b=3k63Jn8a3phiuNjQDse4tuHkvNDAWuJrK1D/dEZdeYE3rdGhAMvCWWgLPzRXZyrGbpaN
	 kFPkmiaOKJkQFnDKZUfUQ2tbUPjBb6tuGRSObo0X8rWKOBUC/FWLaSkx2htwnSlix6keX
	 asFvIJ6VF9f4Il5WuBCx7FQghYyYjCNXNmT1XSoWQ6Cz24A9wkfYU9Ag1vPejwL0/6kLS
	 cZP+puzNM4V7X5AAN9meMokIpXKL+BgJl/sCMwzAxzNH7qqKTzAtCirhELdyR08SJmaf+
	 hFlET0lMirXoQaxaIttAlXnVE7ZbD9OLUQ0yYA2M7oZw07CmPD9apELwGu11uTTLFqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
	b=qe6F8l8rnAiLgV7gPiM8jloa/7ekHGWQBhATX5eoEIGS0gtwpCPCzwvfPrEoXcuUO+sL
	 +ITJ0feL2BV3xOk0bQrequa7eRAnIlkOg++TJqnLan6ohWtUIBDP+vQ9fCK0QrbaDLNYd
	 +U/3TZ+d/QQeFVSx3WVGpvJeLiCMqAkSWhPXzO0DHJw7sZ0zNzF76s68efugibQplQ6B4
	 BqV57Vpzd97qXCkNbb7HBje3x9h/shHEtxxPl4Hh6Wtn5y9BKhGK8lP/TqxHzPLp9aIV5
	 hZFAfSKIRxCchEZbkbtOGgMkEsZHfxZq/XWcvXt+xh8lYlR8saua+4iC4avXCUavJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSUf+ztx;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD84606A32F
	for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 15:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD84606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSUf+ztx
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so2282545eec.0
        for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 07:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174447; x=1797779247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=jSUf+ztx2q9DKMQQVrAMmjV8K1Mco33mqgbrnKQDhg4i6izFxaQo+vdB9c+QD5YooT
         FZ9+dVseXpRF1+6cJNijEgC5yasD0b7OMT3wjCwtybnAD+5UPJ4udJstgwvq1Isgwonn
         g8Kasw2RaqYaw9z7n3qsMSKsp/lNLVu/VL+YldGs4gsVAP8qp4EodjzwKwlfp0hQCmQv
         RZ1I+MeK86YHlJZ7i9lnM8Bv082cj16wJfGQEpfypBLuVEoBktvMdeFLkE/kYkA0jkCR
         dM4DQIBKlh6iekyQgndpv181vDlVcgIwH8QeCEWKm13nTszg89UFZgI2HASLk/ydN0gh
         I6IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174447; x=1797779247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=Z36o2yTg7dVvJg+Yg++J0B38Co4No3SulwwejIMRnUZhxWe+OJeSQcZ2HShzq4pGiG
         4vkUde7QXf2Cvm+paPL9yLVZZ/41ihcrHunZZ8cANEo4Ym7H6yJJZjxrsIuT130+XYLY
         JclefsuUN/eAUMMtBxAkUROmx2u+fKj94GR5B6Lm2R2yuoUjLYLCblk0wWv+I+HTWup2
         Y7HeBObwRHw+fihsr9sMK1uiBKcG2c13c/ZaHgK/hFcnx41cnJ+3p/eWVWGZ4HSnAJ31
         HWW6ugd8orOj6s5JNtqm/XPdntw4UC8HdcpF5P8iN6f1E5IuH3CJVqNQqeqTgEpy+qrv
         LKfA==
X-Gm-Message-State: AB4q+uE2lUxp/Gfhx+SJgHw7YbsZ4UgkBfF5HYXgCrsfsROIE/2/9u6t
	ruiGw9oVn7TUh7s0uj6jBabhWDudI0dnhtsQoL3M5xg6G0x1uUQmj44B
X-Gm-Gg: AZFdTZeBQIMBwuw+IMi3PFfCE2viBGWAmqM4iSOJ/peftl/u3+59oRPnlyw6hfKPI3E
	9PBsCgOOTaW3M8zydccRSF6Sc1Lazj817fSRzcCPgTVmZGUhVwKV0RaG4JG48unjD+tmltHAJzT
	A06VF3BK8dAEpoeydHoDy6fCN4Tm7Cg6BB3DN0erSO6b8bE4IrhrCbZe3NptmvdFsbiROETF1Pd
	0ux5cEFryMv4gnSAsD0PlpJv7h1XkadgA2uC04RaHIvYvT0IHo7TqD/pugDaNnjDc9K/jI7O6iY
	oRTFAJrkibiRB2x5hh4zHJtufxdmcarEzQJQJMtKAn7eCIX74M07tY5H3FhzCYhuG5gBOM/Su86
	X8qIW5hMW15Dfc9rCY0uhqXKupmuMSfCVHX00mes9a6xPtjzwiMrY0jcJrnEKKQdpyFnFMinBjl
	37I5xCWeZP/JYq247QQRpn2DjfEwV2CJOCblaPGyVd5TthmmFS/5n4M1kTzBNNc6SwilCnCcDdK
	MyEqpLq2MkCfbLapGgdWtQnpzKBA9aO/lmp3qWOVfgBSdWnAt5Dz6bzHrD4CVvctfruOoHDUyrJ
	m+DBuZL2Ilb0b+2+aDYG6+mhIE/wfkWCRP73WAWQxQUpgsY+Ctk6nMA=
X-Received: by 2002:a05:7300:1486:b0:381:761b:f335 with SMTP id 5a478bee46e88-389f4c1b4bamr6581295eec.6.1797174447055;
        Sun, 13 Dec 2026 07:07:27 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:26 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 0/3] dax/bus: fix error handling in __devm_create_dev_dax()
Date: Sun, 13 Dec 2026 20:37:14 +0530
Message-Id: <cover.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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

While testing DAX paths on powerpc as part of HVO generalization series [1], we
came across these issues in the error handling path of __devm_create_dev_dax().
These fixes addresses memory leaks in it's error handling path (which are
unrelated to that other HVO series).

[1]: https://lore.kernel.org/linuxppc-dev/qzfluc4f.ritesh.list@gmail.com/

Ritesh Harjani (IBM) (3):
  dax/bus: Fix dev_dax range leak when device_add fails
  dax/bus: fix device name leak in __devm_create_dev_dax() error paths
  dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

 drivers/dax/bus.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

--
2.39.5

