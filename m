Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356649;
	b=icJuvBV7t8GayhJAUGC52kBOkvTjuZvoyLubd1URdgTHsx/9y4LqQL5+tcw+ZlhBf7JA
	 nOHz0PebrAC0bFcS91Bke+vz172Pl6p6XMd9vlKZglWPQI4VTujyKl6tULx4rBWUVSiYw
	 f7L1foKq01ykluF2+otQ44/KhK0S9QLktgEQRCm53YsiMsxYtUvt/TGHsGBIHe2wR8FLK
	 c+tRHU81LThcCjLUcwolmXf/Gv3/XZzxZig/7ryvQT3hM7MPgbXalipJY/C48aSb+qTI6
	 +R7Q7cJub54sebik0/SfdFaksp5NoyjhsV5YGmpsZDWuwf9BdjJj55jYPZUafuJgbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=X5b3dGLvSd/6uzx0KhfXS6QTIRDveqMEuKEzfJfn9W0=;
	b=Q70tgO3uD9ZIO4FqYyj41Z6eHFKOZb3LialwhrPxkzmbfJ3tB5uqiJQnUgwW1j4hq32q
	 aIg12n5xP3QxJ9nVHOcA/S1g8ZTUc58v2Dgadah2vxs2dzIKh5v98QErljMAaHIut0hul
	 B2QKRlz5aH7tfVGFVFuNKMxr1u/qsL0uAkYTtBCG1Y9/YTxuzYFv6ujemm9pAZa1npGw9
	 47SC/QSP96duH6eyAwrKuVJf5qREoBTYAyJHRRjp8RUozTKjHN1Hut5iHkf9SiMPJgnLJ
	 U35kGRDnaZFUG/03W/qvXN4ba3j+YgkNwYTLteGgGxBoXKe9hzms/Md1Ys+xx9wuvLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=A1SnxuWS;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A77D606A682
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A77D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=A1SnxuWS
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e31e33b00so9773751cf.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 09:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356648; x=1797961448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5b3dGLvSd/6uzx0KhfXS6QTIRDveqMEuKEzfJfn9W0=;
        b=A1SnxuWSu+RyBGfD9P54YOhfval+LbflTKC67qnDJl2LsXxezH2epYH1ZHn6ah42yw
         rKIlBXuiTieEJDvf3kvE8sonsX/P89OjNN7XMS24bAfqgKYrqF0P6QXNZrhc7BjCEdDE
         NXEGmpUpG+koG4nw+U1aMzEU3T7lR3XwVrGZBKnAUUJC9c1eBL0SyDeYsv3oZOdOK5kT
         pPi4Iki6TNxpHKXX2XE5EhW0sCkcee3XjO1qEJMtyXqxIQwgnxPq2GZxZa8nYeTjbm3c
         ibPnCdMOibmA6nOyLAFRtLecYM2J0+fr03GvZzuh3JO+5XK+tvC8bRvfxH0JEpfiygTJ
         b8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356648; x=1797961448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5b3dGLvSd/6uzx0KhfXS6QTIRDveqMEuKEzfJfn9W0=;
        b=RrrwGwWEjx+jkOhliZ+4eFRIOMyFhL3rN0XpzFxi5xFEAPqZTujYXOEsYuyB3b1FXS
         UgVHLh68+XPHAKh8ca8bmCH54CkGP4IZszhcqxVwa8TrahdZNBWQnxNpDFt35MKqrJ5s
         M6YoEbae9t0+3acyNBVunavzibwAIcQlg4RukTt9Is2UxDlPb7/aetDjo6n0N3Tj3Uus
         Y0zkTWvAal9rUVc4jZzk3ICmgLbFs7/vd2Tr0ZScTQmXLXRnNfr+o1kJ/MJu3j4OCe6l
         ifkv8122qbNBPP6KNnEUMxRLxsxDEB2a9RlhjC9zUAfcQSan2tTjQLJ/VTTnEDdB8O1p
         q2Qw==
X-Forwarded-Encrypted: i=1; AL+hErH3PXKCQlWyf/oiLvGF7mM1gj2qloYWca7d0HDpr0RYXwMXSqdYnKlXACunx4rdbbC1zoxHb2xi+mE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9rp0fzWuzTwM8ZjgcpNkBm8bK94QU1kogN28al7sKwixed7Jf
	HdaYMjCTrQeUPgqa/feybi0v1PZh69SvdUSbCAsDMxaV12cDRTzaHZTPy9Ra3hR/uB4=
X-Gm-Gg: AZFdTZcEkny3j918OsT4yzu4uEoCpvYt5tma20agMhqlydsKOlIzEmIOpIF9MtYLF7S
	c2e0IJRKifED4RRN65W1FCv6/xQHOamAAbk2yXp/8wGVEHpKzjtuqxC2JtpFqOZOjSte4/BBIrr
	S26NuoFVBF0qxaCtWnGl7D0LbU9c3G0cDi3XNMnhMsrLhNqGP/XvVShxy0/VIgs2R1b1U9vmUqn
	4nQtaTzzP8vnSIbX421Mt8SS4Hsttq9tzdbY/SSol9y04qa4qdblklwM+8pWoxem7RRdK8x9rGb
	3sy8B0gggliWsR4euSZsAWjgrQSZIsY87X+ATXAU/oj2JJ0wQsI4+ZsMjHEO77kngrqXPaFtbKF
	bJAMxf9h/BoZjo7Hcwh9X+ACxL9QRQR2mtUFepeReioLUclXh2NNCQiw6txkHXhkvD3s8jlNoF9
	xrYZYedXUvc/iJ7eBytidtETecCIt92Gj3/wsvspJyqNnlheUijdx1u69ZuKbT+kVFJo+RvQ4FC
	ambrSo+txFGxTZK3iy7RS0hUeF7HjM3bAMMmXGkq1WDVFwobd/Au/IBW0JWRlvbdFXFE7i7Py0h
	VAbtd9Tpx6mxpolZwBz43xU7mHStHGvx/GaLZE2OJQSLj1QHXYZjIqOLjMuhmIstxVaJR+e6b5S
	n7zBAKAf7YwUS8NvfRW+xqI3l/B9q
X-Received: by 2002:a05:622a:250d:b0:535:a5fb:6446 with SMTP id d75a77b69052e-5603dd5af75mr1283311cf.64.1797356648203;
        Tue, 15 Dec 2026 09:44:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Tue, 15 Dec 2026 12:43:56 -0500
Subject: [ndctl PATCH v2 2/3] libdaxctl: online with "online_kernel" for
 --no-movable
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
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-2-c7d888523365@gourry.net>
References: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
In-Reply-To: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Writing "online" lets the kernel pick the zone, which can be
ZONE_MOVABLE, e.g. with memory_hotplug.online_policy=auto-movable.
Write "online_kernel" so --no-movable always gets a kernel zone.

Fixes: f3f0d1f7ed0f ("libdaxctl: add an API to online memory in a non-movable state")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/lib/libdaxctl-private.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/daxctl/lib/libdaxctl-private.h b/daxctl/lib/libdaxctl-private.h
index b902e3d..5827476 100644
--- a/daxctl/lib/libdaxctl-private.h
+++ b/daxctl/lib/libdaxctl-private.h
@@ -54,7 +54,7 @@ static const char *zone_strings[] = {
 };
 
 static const char *state_strings[] = {
-	[MEM_ZONE_NORMAL] = "online",
+	[MEM_ZONE_NORMAL] = "online_kernel",
 	[MEM_ZONE_MOVABLE] = "online_movable",
 };
 

-- 
2.56.1

