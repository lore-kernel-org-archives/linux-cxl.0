Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174453;
	b=No89W0VMuCSzAnjnQU60Eh2GBNPdHKZmk5IERr7k3CxJVrF2VYgIJyHMjwIam1JNKn65
	 avq/9GYF7r2CkkKI2e6VV7RlIlroiS+wG9JH1sMEvQti8CZual23b79+mehnPtJ3+9KNt
	 ts5tgtIxnx8dZdTTCCfVdkuJKo8RnIYJ29zhBWpDemxWa1bq7AGfpqpyyH1FTapGw9z8n
	 017/nlqngfJzfeKAfWZaQFBIyVs6izBmJBQH3/eU8FIfbocifa3SwV01TGHDa4WMYDU46
	 rht1IukNJBi2/DQKa15b6eYch7WYf8CoE9jZuJHfN4tf89eFx4XRiQDyrVmdfd4G7NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
	b=QhoEM8ETf6VGqbfYvHCDgKegDFfhIpfLjKgofqB6+QIa3udpvExgcpA4nJtJ+Icidw7f
	 qf4wpR3FmUJTLfgFvLq/7r8Ub5iAgCeSJXjaUyGN1PciKdKFgmeefK3yB9rn4G6dtf070
	 CvqejQVlJcZzMIM9hnUuFORpJPLuzZfpONegy3MsFlyCJqsa43+S2WZzH+xAzULqtfT49
	 XLBrKchlZ1OSrEuxbzaABTeEVaAuG95Zssg7VboP05AJSrMy9z6SxmYENIQo6RyXQ26fz
	 Ycsf/llRhuZr907u6Ga8XlhUVhhQHLVyIfjmDPLhKq3rjiCgZmKYnU1iMhOeik69fQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wp/tgdVF";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3853606A32C
	for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3853606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp/tgdVF
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so3221008c88.0
        for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174452; x=1797779252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=wp/tgdVF1Mebh1Nqh9HvPoP0TGShrvp+hDo+JqMFHuJryhTvEjfPLxha60K9Ez7j7u
         I1bGsXt3hi8/RbGQbzO+cfIq6YGWcUpQlf1ezIimQExXbYhd3CLK0TmAOg+ruhv/1nIa
         4k73X9YUMj33EWyj+1v0ehghfMdg46iVl82ZhikZQGKLOy0uZmiv0Npc+o90qzqJKNPs
         WxcHJr5uBZS5khxODu604LjhsPfA3p3WWXmti57TWnsN/eSTNAqD2ox2XtnpRQ5++R9C
         prwU9IMVKRS2gyg+o+XTM1kVpm3Fp8vL+E4Ovr2AfRBiEOQfbH5iI6nu0Ho2Kmwzfhiu
         lJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174452; x=1797779252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=TMd8hgxsUkGy5o2hYgmQx6NJydlvfW9Sn6eIncP6kgUyaYD40J2U+6YpUWhpVN+85/
         HLftZF6U53nvVp5tl6grPwFClGwcAkQng1k7qEs5SPNt+RUx+YHNXXrxM0Jlmm1QCFc2
         FoxX35175hZSjOzPFsU7G/4gpHYGqt4pTDEDY04j8lM5YX87IZlg1ugCpGga57tuNXTJ
         Y3GFpUGuDKLAlJG6Du0yRBMJibtcklODJw+MLnnTYQlX7swX5wEX6WqPkfi1STTmpcVo
         4h2ELniArnA2yUl5WJgP95Zt9pEuefQfEzT4aiKE72/nUz3aZoBgGdVFYhcvQd5fbCPa
         7GCg==
X-Gm-Message-State: AB4q+uFN7ff13rVFYbNR+8G+P4NV95yU/Mt+yylo1b2MGF3VSJ/JWATi
	BkAX73lwPvr/yYrJrLEpNkS6xONW4qNJWivdoEC4AskFaSBWoq5Ecm7L
X-Gm-Gg: AZFdTZezUaF+njytdQrjsUVcQ3zFDTrr+3UbWWMaeCpVl26aPlCSw/JFXVwCVNcgbB7
	ruo2ikYWXBeHupx7LXWdTzwgDKKD3oMm2QO8xUjAgS4wlK+AYBaVkufrHdWs9slAQ2XWwv6o8GS
	3Bx9qOt9s4u/bf2O/NQucf2ce/OOMWQcUpSam2Gfg1HRfAK8Az1XHtXOXt+2+1f0aYkoV+3X+2X
	fLLVNdMEIw6Hi1RHtFKsV7BK4vS3emdrt7g7qVMx7WrrCJQUy9jRFHh+3bSlzff8juBYSYH0a21
	anK6MpAci5/EbovOvjQbglLgg++0jADvpktufuDeV+mAmau1/+hZMJxDUY3pe9K68cl7CfE3jaI
	vqXUGehgAshUOmqbb+9e6ZXEoRloKsnL+tJm8dc3Qedzp58MpHr6Wsm/uOdo/6Bd51j3nPyCiN6
	DFSNAXx5KkUjs8ULhkhQJ6+VqcEZIIpOcbuOOSwqU8IZRU1TBmFeF4uxukimu1mpYabpHUZ+a0f
	DT89Hteqd770aHr6RFZtkLwycA+qgRN5uP9JwIhVboiRLZXkVPzkNIWcMUSk00ukdUBq0ZQc/3t
	lFsdRti43cJRDtsduUuwUf2R1U8pgp+dJQ==
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr6021028eec.33.1797174451666;
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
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
Subject: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
Date: Sun, 13 Dec 2026 20:37:15 +0530
Message-Id: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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

When device_add fails, we never release the ranges which are allocated
by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap and
dev_dax, but not the ranges.

So let's explicitly call free_dev_dax_ranges() when device_add() fails.

Fixes: 6268d7da4d19 ("device-dax: Fix range release")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index b809e1a264af..83442430dc01 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1536,6 +1536,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
+		free_dev_dax_ranges(dev_dax);
 		put_device(dev);
 		return ERR_PTR(rc);
 	}
-- 
2.39.5

