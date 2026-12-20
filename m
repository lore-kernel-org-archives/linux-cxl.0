Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774676;
	b=OWmmI9U8rAsmfNlIbNe/Wxzg3HbifDXpk87EiyQcbHWdRvKXM6z3vbl4PAF8JVtRguwm
	 c2VYsmOCjD31kcNZFlfV1gtWwnNh6TKQqZRQeL0taNiUYeEtcalvcqNDYbIAUN7AiB/ER
	 jxwUXvRGoGIHfqH11p9i3SHlfs5VrzA1v+5+BFW7DyJMKc7HDTzB8NQsStf8NPs4r+Kbh
	 ytNO1k2jbeEoHcES6LH1OLthdXGYwFJco92ycb3XnnNHtHMchMJWBn5xTS45a+pgWeHFU
	 GbmG/9WnjJmzS97kBHk5JxBtSaCtU9o/1NI5hW6U5eBmLRjJ9pk/gfShtRmq5yhOyhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BydAvSDLs8KNDiNhLvAxmPKF8YKop/4sVe42m6S2qxQ=;
	b=5P2cY7xVLit2/uHjOGNlrFrW12lEUWGcKVBuwQeDUWWHxEg0HSvyIXAlI4KApcEPapgH
	 KX9YkeqN6W7xAvfOOPRHHlVU2/XDeG4POH5BHz3csJ+LDZwkEGbEFKV9WsU1kec3lhutO
	 NeYaUTD9ef/NUDQCxz2Sc9augkkeK0mHLXUsc99vxcc8A9yVAE0x1pFkBBaGuSd+9vq2Q
	 CX6ej5WR0+Jg/kFdPic8Q20ybCop1QVpAzpm+sS99IYXGIaus9CX2HZd8BbScvLsNa7d3
	 KS9D1sN5qYW4lqljcxO4P8zzHZZlk95JLjqZF3kweBDUC7dV0U4LoJfr2Iv/l5mC2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8V4cf2u;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45870606A31A
	for <linux-cxl@vger.kernel.org>; Sun, 20 Dec 2026 13:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45870606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8V4cf2u
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2089291a91.3
        for <linux-cxl@vger.kernel.org>; Sun, 20 Dec 2026 05:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774675; x=1798379475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BydAvSDLs8KNDiNhLvAxmPKF8YKop/4sVe42m6S2qxQ=;
        b=f8V4cf2ua8Gvy+SYyp4k+70O7talz3Nt/haSluUTsLtqq7Q6MOXcfwRMw04TJYMH5l
         KGJdhHSLr0JfPI6p9MFTOIF9AWFd4Pf05OscRxE4GrX6XQY6aqdqKn2xz38ov2pd0YdD
         SKdLSqnKiLJSqnfponZemAB69AX22QB0Ke2oMr7QYmMtUSy3XvaC8fCeu3dZyioYh0Va
         /nKJPslazOsOR5FOA3Y9SNZcq5LnE0osdtWN807uApppws4N7piUIoN+kuN+pH1z+v7p
         c9Qnk0vLCrzUrESdk6rGUwd6qS+YelQeux/03WR9WLmh2/v4FBSV7z5THYcAbyhUpKxr
         aZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774675; x=1798379475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BydAvSDLs8KNDiNhLvAxmPKF8YKop/4sVe42m6S2qxQ=;
        b=EXyXjZaPA3reEgO7YF5Wvz9lVzdUpFrnP8XtBsNsVmiIJqEziZapg0QJJjgOB1vSSN
         B4gx0g5v/udqYprA9UXO/Cm9vJ2XRFBv1Yk87XzWaz7INz3v+Y0xaqKk7QLAmyRgslML
         fhTF47/Jm/wrb8MZnbHJhNtUCTtlEYMtILDLhGsD0Ygr+AA01TDSerCp9EfcXUrrqAQe
         R2sn0W+kdFopA6Ley4fVM407ANDb9LS4IREfDk1H1v8Y2n0c4Y9CXkPj2HYYBsFsobOY
         0Zga514nCiFwG3WROVAyW9OcBsgCsE6rWufKQUYPRi1PsP2nV1xnRZMlXl4IW/Kn4poP
         bo6Q==
X-Forwarded-Encrypted: i=1; AL+hErGXRPEyfhRIg/zKC4rwKnWRTVcQSLs6TN6hT92clPXUhdRllIarsWHmmhx49pbX3rHMzKatxFgDmRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCfdhhZ74fcPBQm3Rt3pMHndsWxavNzkA80UJE0HMmXjcjeUWP
	cL8kDKNzmfbItB6slBHSsNlfijxjEzaLAAacWshqx0TIH3cFp9LXjGV1
X-Gm-Gg: AZFdTZdptcNIlb8CsNdsjCgBAlF1Rw16P80tpXyJ3/AEfVeyhOiGq6FHQeannMofWs7
	nufN5wsJXU2FQ38ERYBoeIMIrAoB81uOib7UBzKI/FTofFeilKwjSDZC7HLlsajVW1h47G75k1s
	nQ/FvMAVNDzxHsUCLjub8iir52FmI6Xp3qsdtSR88zi1Zn8/1bVzdyr0oX5mWo7PaGU5XFPj2QK
	L2c90EAaX5NXMxkYG4DGEdL66R4eO2qWUTwh7+Cbz7GUPfDB0xHXYIWiZamilC5HcZDJYrOLFwa
	Xug8W2X1XMESOqyK10x+fkpwllZt+FW4BAImCcMw3PUfqUm/U0FT7V2CxeQtGiKSf4RgFFqZRRN
	SinfO8IaSZpgg+GFmhRJqjbL7qtWIncvgGIrRvrK0Vi4X9HTRmHABH0Dvurvq/HWOudvuCM2OGg
	3lduAnB8hzAPpaoYrQ3r358OLvetxRWiBGMigU5zyAnGN+bM91E8ysPXFNiPk1VHPFE8uVobZZc
	66smaPTlH2d2Zzh1R+AT2I3mx+CD28cEMPRENepZI5HH8crgFzmJq1zdQjwpWgoUvVwjesv1xHb
	oNYfrWOYxAzh2manwCxSy9R9lAc7oufpmyXIQdNrUUPsxsgAQA==
X-Received: by 2002:a17:90a:e184:b0:3b9:b75d:c4b3 with SMTP id 98e67ed59e1d1-3b9b75dc4e2mr2735499a91.15.1797774675519;
        Sun, 20 Dec 2026 05:51:15 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm5516857a91.12.2026.12.20.05.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:51:15 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	gourry@gourry.net,
	anisa.su887@gmail.com,
	linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] Documentation/cxl: Fix root decoder sysfs read examples
Date: Sun, 20 Dec 2026 13:51:01 +0000
Message-ID: <20261220135101.462328-1-gustjr7297@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The root decoder examples pass an absolute path for target_list,
but use relative paths for start and size. As a result, cat reads
start and size from the current working directory rather than
from the decoder directory.

This can either result in missing file errors or silently display
unrelated values if files with the same names exist in the current
working directory.

Fix the examples by changing to the decoder directory in a subshell
before reading the three attributes. Use && to avoid executing cat
if changing directories fails.

Fixes: 2e2865a1d0c5 ("cxl: docs/linux - add cxl-driver theory of operation")

Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
---
Note: Used an LLM assistant to help review the documentation and draft
the commit message.

---
 Documentation/driver-api/cxl/linux/cxl-driver.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Documentation/driver-api/cxl/linux/cxl-driver.rst
index fd17ea5c444f..05837661829b 100644
--- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
+++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
@@ -603,17 +603,17 @@ would result in 3 root decoders presenting in the root. ::
   # ls /sys/bus/cxl/devices/root0/decoder*
     decoder0.0  decoder0.1  decoder0.2
 
-  # cat /sys/bus/cxl/devices/decoder0.0/target_list start size
+  # (cd /sys/bus/cxl/devices/decoder0.0 && cat target_list start size)
     7
     0x100000000
     0x100000000
 
-  # cat /sys/bus/cxl/devices/decoder0.1/target_list start size
+  # (cd /sys/bus/cxl/devices/decoder0.1 && cat target_list start size)
     6
     0x200000000
     0x100000000
 
-  # cat /sys/bus/cxl/devices/decoder0.2/target_list start size
+  # (cd /sys/bus/cxl/devices/decoder0.2 && cat target_list start size)
     7,6
     0x300000000
     0x200000000

base-commit: 6b178a07f250df126d1d2f156e6918d6bf166321
-- 
2.53.0

