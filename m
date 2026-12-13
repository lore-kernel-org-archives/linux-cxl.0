Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174462;
	b=T/J4RcDuSba6tEnnCcARrdifjRAc2WHolC56mfW3WxEf/JU0ILzmhqDde4nxhF0E9DiF
	 tkAClMYRlJl4VxISfpAyV5NjLj6/CGxoS8anBrXFUWMFmZPUTNOKtdQA7PxMci6QTA9vh
	 q0aCtIqYHUQ8E15eVtL0cnIy7QgjwkwXXuh41U1StBVfeEjv9EkeKoJ3d5zvxecD9VbYm
	 y1MhovZcEJrLq22fdr1ZJ4Zq4UErLzTldi34shOXAPH8YwkYMhSb2EXxftSyCc24ZqRXO
	 dJ13fZobR4rgQPcOUlYzD6xATV9MG+dvBtmGHaAe1MKF8KIwH3dY6omn6Wc333//3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
	b=1OPZFaTmJaI8sw5i3KAFpsGbtTIwk6A2iOAeop1+DtfvZc3uOaKjPDKZo1b0v7WueeA4
	 d7qzdqfVQJQy58eRBBUMw9zW5TfIZp2K/2hi8xBtRhZDDWlnVyPvQUzvYPXrkGv8fBdrX
	 d+EG1OtnuaqadB4uWAj0NX8zxoreJMLnJZcMnjaYDEGfSebcPZfX+3sCzF1www7tH3wFl
	 bCPzRgRGkl4DMidtMDoIM/tzFV/ZLIebM6nVe0GKUzOGPmIq3cU+r0C+LHkhaDyOLzBC4
	 8qzTKHOGIQtCoz5uttTQnivbS+1kfMMuNNEf/4WgDkCDwkDVHmgwmOVPj0XHvNE3lUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMnIKKRL;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F0F606A331
	for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 15:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F0F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMnIKKRL
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso40325eec.1
        for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 07:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174461; x=1797779261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=hMnIKKRLPUJdc+S09CSxmFPfuHnBzdFeCvKks/o6qxs6LoBsyX/BbKAyCp3PK84alC
         y3vANUoA8VFOpPvmdzMjl1nGMg6vOpReWYH84/mtHgGG9Ec9Cc14/63WSdrsOE0eaDTe
         UbiRS7LsDN+10CUDdjy9M4/SYd7RNnAtQDQHi1kkSVdMiFCGjZdlMXzH3sdB9nktOq/S
         LKFiwodX2aJSQdWNTVajkM5TLD8XhtMeZ9RwMwiqUBRI3w/hRajQ4x//IivQZyg/b8nH
         Bp24h5ehes2150xA4Y5LvrBRFofjJFmoLYbFYVTNssyg0kEYTZbk494jEdry/ylu+FGV
         6nIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174461; x=1797779261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=UGcXKX/DTYlRMj3veJ9JBJ8O7vOUFXl78rhBZ1R2qaZh3v25/OvjmsINq4x/mDBcbL
         MA7K+z1hSCa2RjuidRls/EE0HR+lhvZiKgtVZq3cs+fnvByHc9hWVE/IA/Eg7lC5ADi/
         ryvlmgLytm+qqHWZ7IN7E/up3jGVGnhY7LWVa4SP/EEXHb9jW5o0ziGIPDDJmLTt98UY
         T2YvyT/BHbs69DiglfOFs/hfGheWJQh8/ZTusgOQu0OtlmljzlX9SgT2MVi2vLww/rwF
         jvrSTd0zCB+Q2INnNGn34wnmRsIkyjuUs6t5L6pDHGCy38lQDDsZsIbluAvmYwZQLRh1
         Dsew==
X-Gm-Message-State: AB4q+uFnbxmnhZIxiw0eTx0zRAHVZLhp3n2zhHN38dvVzHMrKS4BSVIq
	RaMJ20kr4WH7MUncFp8GxvECJlrXIFeBL5TDkdbXnoFSFdvngVTaZOqC
X-Gm-Gg: AZFdTZfySn5p2Pj1DYGUz2VLF77dw3GcO618kXH7W1Gv5kjGQkToJmo4byEkcsZbPPS
	qT0zQAz5/TNNHU9vohFqE3y+CT3U6WmcJ/MqEFVYC5ziRW9QJ8QGT4wg6ymzUKMg7n+DhTLxw4L
	WqB7vHZXgckSXrewxqta+V7q3rtljsghAERn2L/1OuBdb/XQBTgjqThyKgSQMIwPd3iC8AOldp+
	niqf8Ig9nMbYTCqLEUMEmpujKSX3rpDaeUgSD9tyMIctu/8c40+Zq3P9ei+ctUn3j+CxIh8Ev4a
	K3JhYSG6XlE3yTChKSlqZMesjGl6/OrNB9vJ6Wo2XMUzHWtHssAyy6RJ1KEDPyBRiDZ3PFUiR6v
	A+0E1TM7kNje7D6J3XvINJYaGICg81ospoIPxefo/ggvwhdoFyE1XX54QalR6b8clLHrNCTVUn4
	IJ+ar3FYuJUXcUYBeyKuYmseMPBS0OGxz+U9ucchRsN2RML4y076wzB2v95x1f4Mo4M+O0YY4im
	yookLabzUcqllJj5HrFm3kpJJGQb49ULCH9Lhzd6qVj4VLIOgEbkulI0753/TgjexEk+1Gfw05m
	vq4GlsF7TW1OQs92durxTLXQvdKEPF6BLNE=
X-Received: by 2002:a05:7300:2145:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389fc98da4dmr4930799eec.35.1797174460789;
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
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
Subject: [PATCH 3/3] dax/bus: fix self-deadlock when devm_add_action_or_reset() fails
Date: Sun, 13 Dec 2026 20:37:17 +0530
Message-Id: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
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

__devm_create_dev_dax() runs with dax_region_rwsem held for write and
registers unregister_dev_dax() with devm_add_action_or_reset(). When the
devres allocation fails, devm_add_action_or_reset() calls the action
right away and since commit 6f6544f27e41 ("dax/bus.c: fix locking for
unregister_dax_dev / unregister_dax_mapping paths") unregister_dev_dax()
takes dax_region_rwsem for write unconditionally. The task then waits
for a lock it owns and the bind never returns.

Use devm_add_action() and undo the registration by hand with the lock
held. Basically the same steps as unregister_dev_dax() and the rest like
the ranges and the last reference released by the common error exit.

Fixes: 6f6544f27e41 ("dax/bus.c: fix locking for unregister_dax_dev / unregister_dax_mapping paths")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 7c750665ae74..be0f2bf23302 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1539,9 +1539,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 		goto err_put;
 	}

-	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
-	if (rc)
-		return ERR_PTR(rc);
+	rc = devm_add_action(dax_region->dev, unregister_dev_dax, dev);
+	if (rc) {
+		kill_dev_dax(dev_dax);
+		device_del(dev);
+		goto err_put;
+	}

 	/* register mapping device for the initial allocation range */
 	if (dev_dax->nr_range && range_len(&dev_dax->ranges[0].range)) {
--
2.39.5

