Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286672;
	b=2A45jZT+runMU/4je6FeDseTs7Os9Cs+EeM54q4C/2sFQ43hlzsdXmIITR7FSDVw4ERv
	 W+oA9c6iPad2Pvfi9cO5UoVca16Ci1EkhuhvpYpksO2Fi6stgzsowaVsf9QQiwHaH4+ET
	 cHpI5PEexoyaDG4GV+1Pl+glVw0vuS1SEMX+z3CnIVqO1JfIMCdYFtjDZHX/W6xQrUYsp
	 BV48sFqDks3+Y83rcX6K0HjuiLS0yupv4Q0U6e6/cK/G7ojgb0Vd9/BGP6f6dQyu6mC6S
	 j1HArELAIbft1nOFN12hIK3vs68TwM5gxcIzeE1vlIXC64sntBuDAwATcdUWNSY/Sbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p4CgIpgzPIfWkIrS9n9aU0ZVTT7YGw2BqyZmjQ1hrzQ=;
	b=LIHesjb1N1NVj+CLSAUP/i/a63kZFt4Jm0FElebIh4Q6YcVC/DyFKzjSSMh1kqL4Rr4c
	 X87CNtf4jwLOk9P5D4BrczMrBC7M09+iDM4KuupvPRf5L9/OEqQmP+AfEUqlgtY4pRwiv
	 GegXvbG5CTok90HMhVbW7ewu/xoSJeKKRig330MdOoqZ/dk5JFYaxuFMDphY3YYFi+nAO
	 6z1LXMIoiJZsu3jp0zAYURvwQtADX89L1o0sWQLGX8BzwnaDwpxgFyD1khc0Scz9Eqk2u
	 06cR/KRHwfFxMtRAjXCBNZB4x99WW6gyr+FoYEkc8aTQlevLW5fcQ0qh19j33TG4YAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbJDxO9y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12A3606A322;
	Thu,  3 Dec 2026 08:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbJDxO9y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796286672;
	b=M5THhS3JGTGmSfr4fyHoYEkcSPp1ueA+XoZXQAlaZYLiAHM+b9tTKo62DSZsgo65u9jx
	 L1CXpIfjZmFA/mhwqmLpjeu2N7nZPgLYiHmZmif5D+NuSQiEZVUScfw//14YNzAgcfmAp
	 jYjbV25nwrmojydwc4KiltyrViNGMcwbbUNo+NxeC7g8+EDk3FiWAqRXAPe/PS077uSBJ
	 ejZh5QH7pA8w5YyOOytS95nUyoOy4GafUs3Z/UkkOW2m0eMV54zm52W1k6vTLy0+KaVnI
	 ec+LiqLY44IPtA4lBN2pYqXjCf46H/rsEHoLFPdbj0ABnUJB8ZxsnGqfgZony/zf1gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796286672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p4CgIpgzPIfWkIrS9n9aU0ZVTT7YGw2BqyZmjQ1hrzQ=;
	b=UHTbnEjtzoDCZXP4GaRVUhMZ9aNLOtEZT74adaTt4XzW6wx2yvcQYBMqT26bOd75NxJw
	 +2udS+ZrrTk1eVUx10XOAxgz6pBeQowPRgw4D++p6Hqv80NgRICQo5jYcOipF1Aa8tZN6
	 DrzVFFwwzl56AkRmwzvdXxqafwyIj/ZNiri/MG0IUYLf+2oGTlcaNk70Tuf4mlg9HuBsm
	 eYgOOS08dVdoPdNF34n+N565tYc9BhxJTg6QaJtKX9urcvS1jAD136Aefy588sKGnDeZq
	 wugRKYbR7oQQjCrpli9oQ3emUOD4Bh0AdEh8DfHW18Vfeo6eKcINAX3+QkpPI340DZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DECA21F00896;
	Thu,  3 Dec 2026 08:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286672;
	bh=p4CgIpgzPIfWkIrS9n9aU0ZVTT7YGw2BqyZmjQ1hrzQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QbJDxO9ySwauPyZyT8Rd2bb3K4gkr9aITE+D+FrINfubFiH1vM1uU9TMyJdRGNqhN
	 OwFGvGX3SS8WoH3twApaSRx81Zu8jlgIK/ysp3yAE3YMIJx7fbC4w7iBBpPYeEtsF5
	 ijF0475NXLjgOmrvMJHKF3f2MeSdGNXaU32rncMJGviEH3uAlyP9/d+5NDN8p8GBHB
	 Cv6ceqoW2ffDL85ETzsUUxVrv9KP7nK7O0ON3b5C6vV2gNiSHLkkw7PH8uh/NB4pTW
	 IgMJRPZl1ndwHHRq00omcWrecsmjQOvyDQ8gGrvRLMRrVmfwtYaP2MS19X+ZF0+jjH
	 b1GaG3F3dFHVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DD034F874;
	Thu,  3 Dec 2026 08:31:11 +0000 (UTC)
From: Junho Cha via B4 Relay <devnull+junho.cha.xcena.com@kernel.org>
Date: Thu, 03 Dec 2026 17:31:09 +0900
Subject: [PATCH v2] cxl/region: Reject freeing the HPA of a region with
 attached targets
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
Message-Id: <20261203-junhomax-fix-cxl-region-free-hpa-targets-v2-1-a2d3f70ceed8@xcena.com>
X-B4-Tracking: v=1; b=H4sIAMwoEWsC/52OQRLCIAxFr9JhbbTQasWV93BcpJgWHAUHsIPT6
 d2FegOXL8l/+TML5A0Fdqpm5mkywTibQWwqpjTakcDcMjNRiwPnooX722r3xASDSaDSAzyNOQO
 DJwL9QojoR4oB6mNzxA5bks2NZd3LU46sry7XH4d3fycVi79c9BgIeo9W6TLK8p2lFMtKmxCd/
 6w1J14UfzSaOHCQQkiktu72cn9OiixulXuy67IsX0Eh8+kNAQAA
X-Change-ID: 20261124-junhomax-fix-cxl-region-free-hpa-targets-0838a7a4e93d
To: Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org
Cc: Ira Weiny <iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Jonathan Cameron <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, 
 linux-kernel@vger.kernel.org, Ben Cheatham <benjamin.cheatham@amd.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796286669; l=2357;
 i=junho.cha@xcena.com; s=20261113; h=from:subject:message-id;
 bh=HRUBGGftw62IazKssDJPleZHWprIGmgafQUjyUSc7iU=;
 b=Ej1OCYjcOzIHSj47XLU5r3kuO++XM6eS0b8JfbzaVijaCMsViT1wEkpGm7s/stj4eMdbLmP62
 hYAo4pt8T0JDrXZ9BvkhPKRxuXcWzm4bY8hTRGuccKwhUF4hhR7ka24
X-Developer-Key: i=junho.cha@xcena.com; a=ed25519;
 pk=OkFm4PnuJSze1AVqDdvnpHO7nnDQIheH2qYwg2a6Dyc=
X-Endpoint-Received: by B4 Relay for junho.cha@xcena.com/20261113 with
 auth_id=1507
X-Original-From: Junho Cha <junho.cha@xcena.com>
Reply-To: junho.cha@xcena.com
Content-Transfer-Encoding: 7bit

From: Junho Cha <junho.cha@xcena.com>

free_hpa() only refuses once the region is CXL_CONFIG_ACTIVE. With
some targets attached, root can write 0 to size, which returns the
region to CXL_CONFIG_IDLE and lets interleave_ways,
interleave_granularity and size change while the attached endpoint
decoders keep their old settings.

The region can then be committed with endpoint decoders that do not
match it. If interleave_ways shrinks so that an attached target's
position is out of range, attaching targets until nr_targets reaches
the new interleave_ways can lead to a NULL dereference in
cxl_region_setup_targets(). Deleting the region and later unbinding
that target's memdev can lead to a use-after-free in
__cxl_decoder_detach(). All three were reproduced with cxl_test.

Refuse to free the HPA while any target is attached, and drop the
CXL_CONFIG_ACTIVE check, since a region reaches that state only once
all of its targets are attached. libcxl never writes 0 to size, so
cxl-cli is not affected.

Fixes: 384e624bb211 ("cxl/region: Attach endpoint decoders")
Cc: stable@vger.kernel.org
Signed-off-by: Junho Cha <junho.cha@xcena.com>
---
Tested with cxl_test on cxl/next. Writing 0 to size after detaching all
targets still works. Before commit b3a88225519c ("cxl/region: Consolidate
cxl_decoder_kill_region() and cxl_region_detach()"), the use-after-free
case only triggers a warning.
---
Changes in v2:
- Drop the CXL_CONFIG_ACTIVE check, which the new check makes dead code
  (Alison).
- Link to v1: https://patch.msgid.link/20261124-junhomax-fix-cxl-region-free-hpa-targets-v1-1-9229ae407595@xcena.com
---
 drivers/cxl/core/region.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 237172b33f55..8b5a69490c7a 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -772,7 +772,8 @@ static int free_hpa(struct cxl_region *cxlr)
 	if (!p->res)
 		return 0;
 
-	if (p->state >= CXL_CONFIG_ACTIVE)
+	/* Attached targets hold the current geometry, detach them first */
+	if (p->nr_targets)
 		return -EBUSY;
 
 	cxlr->hpa_range = DEFINE_RANGE(0, -1);

---
base-commit: 32af7819352bae9c690ebe277a44eceb501d5c68
change-id: 20261124-junhomax-fix-cxl-region-free-hpa-targets-0838a7a4e93d

Best regards,
--  
Junho Cha <junho.cha@xcena.com>


