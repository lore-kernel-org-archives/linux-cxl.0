Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454365;
	b=kSn0StUr7hMRV9lmZbrLkDMgFIcwYJWdyPd/EsL695AtRESdgGiLgPj9vucdaDHCAeMx
	 3fJxLAopvXgDjHx+w0P9eUOI/cIw7uojpBYKwGDmTGQqnydskd1zcrGOL27H3VQ0cp28K
	 7f4zo3UjkBo5hHOXZVcjZvbEbQpEZVxT6gKuIt+4ATpwTKJ+FrA0dz32XBcWe8U/qMsdW
	 3kW5dmFVmaHjrvPEVbzHyu+LfUZxGOX/sEIzZRyLbmeZIRoo2XfBrg3+3EgxweOlOcK7k
	 dCWLPx1LD5uNS5ERLyeL3DX2uih9NMJwbiWMnhDz/lFt0WYMXwSjmBYaJ81nLKfMWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1zH3tSP6iXDpZT4YELw4K5DvbK5aoqEMYntaQqAsEds=;
	b=gVY1soqilovoJMitutnSGUqb7Sluoy9bNqCi+rR9+3UVnLxNe94sCoYc2gTTleMmWIYJ
	 eFFr/GHMM21A2+PRPr4hmpXMFzvlcaZhsbo63Qwonpvuqc3NCVRTU2NP2a875PphKuHOh
	 kUSLZJfh9+B941Iha+SgJi5Vi3QXuCjEv8XJcYjRVivLiWO8DEwVMzOzVMsokmMTzfjfz
	 JYGM3SbS5gO/b2c0/q7Nq/Lf0QFICA8C7DnnciY+8Y+mAgU8Skx10WL3xLtvkpaUbXVue
	 2eYTg959YadEI+rxj+eUB7TgEc3F5lgVcBckF1ZAhLIrAXBulm7+qN2bDY64VjrdYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9STHqe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEF6606A33A;
	Wed, 16 Dec 2026 20:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9STHqe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFC11F0156D;
	Wed, 16 Dec 2026 20:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454365;
	bh=1zH3tSP6iXDpZT4YELw4K5DvbK5aoqEMYntaQqAsEds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D9STHqe3+axOOrGx+zuIeVOZoZywOlf4OhDWyVBH4qk4N4inulDi7m9qkDLSZYmTn
	 +/DBX4SnvDjueHVf8dBlFyDcXJghNI1hbVGUXHhnMjDs7bPMSYfL3BfdpKdZBBmpDK
	 IbWC2qOlpEz/+aCDAxjrVDL+npATYjY4Jwl2cZjipTvRd/Y3/vHmrqC/yZOr8vjtyx
	 b3BLK6ZUmPRcKs+KbdFRQr+SZOfhmRxq/U8yClAB7ElVgJLhJZrfO9gH+Vwg0wl+ws
	 wIElthPfAP/H6UgHJ4a685OrtA6ogUzTmjZb4Y0Di9Uw22kFys8nldcW1jXcPHgFvb
	 w7g0Zp590qsQg==
From: PJ Waskiewicz <ppwaskie@kernel.org>
To: linux-cxl@vger.kernel.org,
	dave.jiang@intel.com,
	jic23@kernel.org
Cc: dave@stgolabs.net,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	benjamin.cheatham@amd.com,
	icheng@nvidia.com,
	alejandro.lucero-palau@amd.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/6] cxl/test: Mark mock topology setup as init-only
Date: Wed, 16 Dec 2026 12:52:33 -0800
Message-ID: <20261216205237.499403-6-ppwaskie@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216205237.499403-1-ppwaskie@kernel.org>
References: <20261216205237.499403-1-ppwaskie@kernel.org>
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

The topology setup dispatchers are called only during test module init.
Mark them accordingly so modpost does not report a call from ordinary
text to an init-only topology helper.

Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 tools/testing/cxl/test/cxl.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index 69ff0d3edb80..e1f7252c745a 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -3042,7 +3042,7 @@ static void cxl_type2_topo_exit(void)
 	host_bridges_remove();
 }
 
-static int cxl_type2_topo_init(void)
+static int __init cxl_type2_topo_init(void)
 {
 	int rc;
 
@@ -3068,7 +3068,7 @@ static void cxl_type3_topo_exit(void)
 	host_bridges_remove();
 }
 
-static int cxl_type3_topo_init(void)
+static int __init cxl_type3_topo_init(void)
 {
 	int rc;
 
@@ -3120,7 +3120,7 @@ static void cxl_topo_exit(void)
 	cxl_type3_topo_exit();
 }
 
-static int cxl_topo_init(void)
+static int __init cxl_topo_init(void)
 {
 	if (finer_gran_regions)
 		return cxl_finer_gran_topo_init();
-- 
2.56.1

