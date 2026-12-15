Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303927;
	b=GBA8oeISckdife+mbSUvR4t7QssQBrPkwjp/Bnzaj+AKIhgxf4aQf4NslzYmnzFqNod4
	 OwwNFhxwLgdT0B2kgaiWOm6bWlhcNCcw6ZBW8yQSepe5AVvqzabUanEPo/IBCstkHzgIK
	 XAxas0B/1gGhk3gdI3hFJ5eb89xAMTK7msIyBfhnjz5pStHn95zQSUmL2UnA9pcs6B9HH
	 DyxT2XGYU9tP2uDyNGGBeoc2tQI7DiaMjfu/LdcLme/Uh7Ob6aj/73IfhSWcPH+bxoygr
	 JnEbS99daVZgawyilBq+tIiwf8kDG6yn+pOpTb+d5RYIVkQBjGj6gf1Kr8+64vUDjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
	b=UFfv+V7fuGuEvUPhchhOpCPVH8TN3NopxuobEDZID1pvP+k8vuFlC5z3tmVwWFSMkG7F
	 wOAnBTJ/ZeVNp8NxKa+SUWgQb+HhR6yE2lf4vsiIJQZEFCTiA9oSargZDFsqSxAOWqLvP
	 uBZNBAGQiYkAKsEYPvt7UZkYHrlhlBqLjZaMHx5foUZbCEVbITcTSCUZtzd8sMFStYV6k
	 8X0ObnnkCjE7X8XjAUhoLj9TKa9obKNZFW4TP8tMPcYXyMRC+TIjFJbPH4JC8kGJCdjpr
	 uPmR29gNXvUuL83k58Wl15yZGuL/DkEJpiUZzb/MqcssUAnnyNyiymBgOYkOrhk52SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF1tVnGf;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50DA606A31D
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 03:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF1tVnGf
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fc7e8596fso2481211cf.0
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 19:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303926; x=1797908726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
        b=fF1tVnGffkgc0uvAwKnh6ZsQP+3gpSXYppZ6hzVctQtHknn6Bn/RK3lDsH4ONaPgQW
         F5790dDQ9TJzsvTGeHEPhL3XazQ4OY8qlzQwDyvAjcVvX8BOEiVj5mziD4s2pBcd5IKB
         K1xYsxbbjCKJ3x1C6abUdmHTmB144YbrYUXSZ/AHkDzUIu+uRt4wMb7TKPnLcx6PyHkz
         S0O4Ih72stK800uM4iYvlPylwNH6J23g9KZMCNoeaRgKLXbN+c0xiU8MVJLbU1ZTLMgf
         8nk/fwx5QBu3bL5p4oRHNHBAJGNkxKe5fU6Ht+biz5dr60qqNgp1zW6aJhg75geCTU0i
         kavA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303926; x=1797908726;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
        b=w8+m58RDZUk78k7ds+lfzFYXrUPP8iBEjbV0xa+NeOtxPz77NruJDJqR8g+ZxUeJrw
         HUz5GO3+VO6pQNz/cT8J4aSihgjNh9cLG3jaMFgfjZv66F74kTwfFiNBrKpVpwyJHhpV
         cDfWhIDJHuN3+JDD6jW4IVBTLIsagz6NVOKTRCGbG8ungYP8k3vjAc2Bh/CjpYfJ1aSR
         uVkh+EdvpB+NCCuLyO9ngN11XVTrbu6DyAhuQX8nv3BpGmXj+camfJ2zOw1R3We+w7/v
         MI5iep05LiMJ+J5KTZyXqzXbk9WsPDOY+BOd12gPiDtqpNr6dLQqxU5/NprwDbj6o20H
         EyWw==
X-Forwarded-Encrypted: i=1; AL+hErGU3pX1IAFnVTnaMjZ8SwpPHMPxXRrnJvHoGh9cnp+OBQ0W3aPjASiUi27BG11R0r9ZjIuHs5BLSYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z83121nQohy6mEGpyTLzKEfaXHLBa6BFrVRVjna9F/PaWW731Rv
	iMK5nqxqzsWajTxbGgcJI3A54C1/UyrZz4xeV+GsiQsMCx8jWb3EQc/A
X-Gm-Gg: AZFdTZcVSqn27RFJtPQDtTXqFaOIocM2YAa6JjaDh7RN8qx9XZhnP1kKYzdaKLYFBgh
	+NNZYrErNZsYBWEmGsPbD0EucZOr2iEgg/TdDULhZT+NFASz0h2JQ4fMftl8BNlS4OzLW37aB5o
	uzt43pVX3T6vq8n92VLCbCmvSlrR6K+laWFC23ZTQd8h7vyRscPqjosXysfJtFi47VRFKZC2fln
	nPTVeuV880Qwnn8+DZpmNNs5YfPpZWBmo93Vmz4oImT3OVWuA4z5iOLBCCl1HdsNeL0PCY7V3jL
	2f2HZnbQ3anofGUlU9/bWMK0HCIzvZtyvDR2eS41ggf+FeNvOF2UFV7F8h34HcUbNfhwVeAWXxb
	7jsOvQnBQ6DqXc6U2l4TT8vpBgIWWrLQRgT7ZN3fauOyRylEjDPFi94WHB0zeXak+c0/uFbs+7W
	zUTcVd2cMHgU/5wMz8y8shFPKj96G3QZxmhY9Co0py6bJqp0luDei3ppE41reOIS/w2nG3+o8Nh
	HG1zupHL+Whz9a/Bf8OiNGKnpwk4TIa4O+XkK5Qb0/fO9xSAYlcLFcJuYijcDu5WTMN20gblQyg
	MMDGONsoXhaK0HLfD3MG65L7oBxtkllEJucGxkLNG6JzuIzidYYzxi0j610Wt75ffZInSIgvKEt
	Q3RzvMaAdiOm+lq6NaSoWr0C93g==
X-Received: by 2002:a05:622a:191e:b0:535:a5f8:a5c4 with SMTP id d75a77b69052e-55eab5e2adbmr158956861cf.68.1797303925701;
        Mon, 14 Dec 2026 19:05:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64acsm1422976d6.10.2026.12.14.19.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:05:25 -0800 (PST)
Date: Tue, 15 Dec 2026 06:05:23 +0300
Message-ID: <966c1926b1819425381fcc851459e828.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/memory_hotplug: add kernel-doc summary for
 try_offline_node()
In-Reply-To: <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
References: <20261212201536.20-1-ndokutovich@gmail.com>
 <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

kernel-doc -Wall reports a missing initial short description for
try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
v2: reword the short description as suggested by David Hildenbrand.

 mm/memory_hotplug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..b64b0f586343 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
 }
 
 /**
- * try_offline_node
+ * try_offline_node - offline a node with no present memory and CPUs
  * @nid: the node ID
  *
  * Offline a node if all memory sections and cpus of the node are removed.
-- 
2.43.0

