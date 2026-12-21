Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849309;
	b=aGV2qS4HaLx8fwKLrFzsEXHZ8ZPAATQIn0wIJWRVGgxZQgsLqDuyKibn9J2pTbJONcqY
	 XCz7i2B+jmkTPkDDEo9FEI3rmykUMUBYvUpsLAlAyscsvaS4A7Do8ytiLIgHbZTlQpHgQ
	 hui29tqwG8CfNHP7wbtW52VpnPLzjhnt1EOjCBrytTBM+hPtK+CIVILz7Snh9H2Cfz/dC
	 9P1GHyMjjlyd5U7j4lDus+OjQcvcYgYCwTNdEefyrA7LTs72vA7EaFOkZvmw+AX9z6ltK
	 qCtOWQk+XuyFK+YTLGMPOrltxhhOHHSjqm/egCU4F+75dzt0QUaAxue6sBQHTOYJnCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+3IqCT1J/TdPohyOdhriFbvJ3nzDJKA13wjFz02NMQ=;
	b=Hfe9DFSutvTuRZ2lOqtJm07WCGLBi+da/NzH14maEbxSnlzgVBywTiu6XdVXPZNjur01
	 lY45cnNZv33d/1+0J2jyqZJYT2/uMNlzrRDXCqgcvein+3yOD2nXhCtQnUNA+mFHPMQ9o
	 wL87EMLcjffX4U++3Wn5iy6qvJKQaANdEalZyDPA4e/IaVs0SL0SVZiojTs6IunpiQzsH
	 DOVZT0dwocdytDYFgUhlHrp5dh6rIGpmItetJwMv0khLM3EdmRjdfLC2pvyCT5R9gGXpS
	 Iwk3tSncaynsgILRhg1qFE1S4Yo+F4fS/ayl56sU2Wxe3IfCfdNEeC8SNMzsI8wVpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNy7VUBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66767606A31A
	for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 10:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNy7VUBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F581F000D9;
	Mon, 21 Dec 2026 10:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849309;
	bh=B+3IqCT1J/TdPohyOdhriFbvJ3nzDJKA13wjFz02NMQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KNy7VUBHLc83bnohFlZc/R13FgsMj69HTrSc3YVMsVZqW1On5dFLgPLGsfyp6sKoD
	 Z5/AjoKV6X9Db4f9k2TYYhDODz1ZHHVrN2a/199dxBJmnIrv1h2hjgcsOopL5fxD2s
	 0P+3ZiPu0PMUScTZO2aT531LQrzEabeEMtBdFqxzbylCbwNdCgB5E4GPy4O88zCyJ4
	 qWl8fRpFk7GbXoEXJFc8YWG6V8sMLes9nZGhYyIjbbV9K5Z82as1qykGHPRsRhbyoh
	 22woQICBTnXdVXMJ0fgBKubiFJjmjcxFCkHCP3ijufZuuuwDvIh8RiP9CNRdmkcP5E
	 oRN42QmBqiYrg==
Message-ID: <sashiko-outbox-281490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cxl/pci: Prevent re-arming sanitize poll_dwork during
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, linux-cxl@vger.kernel.org
In-Reply-To: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
References: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:35:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/pci: commit message cites removed devm_cxl_add_memdev() in
  cxl_test
--

commit 8ccaed8e1c532bdfc66fa3a3cd5564a1191533c7
Author: Gaobin Huang <huanggaobin23@semi.ac.cn>

cxl/pci: Prevent re-arming sanitize poll_dwork during teardown

This commit prevents sanitize poll_dwork from being re-armed during teardown
by rejecting CXL_MBOX_OP_SANITIZE and skipping poll_dwork re-arming when
sanitize_node is NULL, and by publishing sanitize_node under mbox_mutex.

> devm_cxl_sanitize_setup_notifier() after devm_cxl_add_classdev() in
> cxl_pci_probe() (and after devm_cxl_add_memdev() in cxl_test).

[Severity: Low]
Should this reference devm_cxl_add_classdev() for cxl_test as well?
cxl_mock_mem_probe() in tools/testing/cxl/test/mem.c calls
devm_cxl_add_classdev(), and devm_cxl_add_memdev() no longer exists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221102405.8986=
7-1-huanggaobin23@semi.ac.cn?part=3D1
