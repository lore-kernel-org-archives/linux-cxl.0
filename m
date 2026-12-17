Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532680;
	b=iAUrlFczefBeCF1w/tMaUe3j+e82w4cDUfBwxg+vCYoaNoA+q2ys0zVL0JbgooVnv21l
	 WWQUh3pGq2ifzfdoizTwg/bhQKWrPsZM26ZxFToQIlo4m0hMutJM2oTbYV2w6JP1rMpOZ
	 eVW2UWet87kxPft/rd2ELXHe6EoIcIP9EWkLYnb2+w6VAVRVnQ1HUkQ/7QL8kwInVTHaR
	 VBmGffp4N7JLs5+dvdH+d2/tismKJ7WjkxBG/tfyZn64w95dnIQLXY1/Tc5zDykIaNuZt
	 eL0YiU4WLMiR9taAj3sbcbtcgUQ86mIjEFH+ccTiVn4Kzh1K9m9NQJVFMvuE2axfxHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
	b=lTAVohraDlPtPjhZzzOquvVffXgC5mmLicCnYs7a002rt7U9YJo9qclQtyDbGametPo5
	 zLHayIXG1zm3xXfXp3BrC0VcXxyu+APY7M3whzSwV/zziK9sepbmkzceRZ65fEi+RHSVR
	 hgUFWjZdkkGtglmei01a3ysauwQ6yqyPZlTm0R6dL+pEbV6f3FIb/Akc9K5aDcdXSkTK8
	 hXQJeBAId/ickccLggFFWrfwRRTvWaHozbePLRxJKiZ928rFECxqSORzVuhkuGSoqjd0p
	 2eYns2eWFw7MtcODQnGjduXBdKx2PLyXANrvEF8v4cFPjyTp9Yv3VqrqDsljFoftnjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9DXVn50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881D8606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 18:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9DXVn50
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1003202d50.3
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:38:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797532679; cv=none;
        d=google.com; s=arc-20260327;
        b=H7joGcpc4HJnHVctku7ocHYA3DEgl75hqKL8hWZUtldsBJBBR7kFP89TEAcGKLJ7rK
         Sd9Q7+Q8pPa/WuuOt1ThrxP9RSy9nMjhTrwCj7geRPEwCUVjenBYnK8sR0kZ9akDFdAZ
         H/6yQ7AIJ3HnXnoUMYGpdBfk1nJ6u9l6TTzJtSpts1+U0AY5uLlQAXTn+hQ4qUa46iAe
         WDhFPl9Ito5biJUIXnAAWdyFkDWIDu0+IbZlpG6srErrcug5fcAajOzlAJxeD4yVt5CA
         QyN5Pe/DIgB49Ol0Evg5G3wsalJfpblVzzYIrrhOjlsHUIBxxOfrMM32lGtno9OMhBwW
         MHGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
        fh=A46aszFzcZ8QxkC5mmDT66jBNjHUzrF5of1zPceVrqw=;
        b=LtkXrG9NiNuCJCl7Mj2ZdI1ETzaKgAkVhzTSvQSolww8uJz73ooHs9EfwtmzCbjxmG
         dHrGQIp3QQjIfOMqvR03aTsjEUyFSdFkV6jA55vPiN4MyKH7oktDtOoLU/rorJNuIdCd
         n85qG5kGMOLCGVa9mJ2pJuqmXTqdSXUuz7mKrFl2/I67nm8b/9A3E6nXhh1KvCm3lyXw
         FBb4qm8N2u1Sq4+e0/yZmJollQr5KBtmUgv5XIIbRVmn3y7iR3WIPO4VcwzkLC/DUTTg
         62ZM5QU2+RdRTe4I6XDFRbfS0VAvMefkCL5UWXrkIj2/CrlcctI2WUkhGvLOLqBdxQbu
         8rWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532679; x=1798137479; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
        b=N9DXVn502wSKsKNogvUAyIMUolFLZKbZ+r9EvbII9Em9OzJZ3hvZ8vFJD8DB7fabPj
         5MMCpaTwbbY5r9Sp3dBMcHuGlnYWyt3EqdiHZrDwNbUjKjjWBvxeNiRmp1wAcuU/Fnkv
         Asik7d6huTvHeVsbRgs4/RVJlmrAM37amIhAuDSQbk5w2hfSNUjJJW7aqqDxiP4F7ZXo
         dZEkYVZfSeCZwrHNhXUyVBOrNfwCn5FT5qPHUaWrQ15VswlMicA+rA839rEyQ31tOXA1
         P0uCHWkZETOkvDHZJG1E4hzcbbrmKWsJQTD36Yy+F3JB54jBLLaqtiXle7dXgOcfhlHa
         J52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532679; x=1798137479;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
        b=AvIgYTRuADwWXS3QthvdhFYO/6HGeyE0ux/0UQ3HFPfIJuokj3ZVW1piMfogUM7fHV
         FCbuDs3/rwLPvWtYMl2uRvIkAEwnKvgkL4ACJ0jR3buAlDWaKhHewT+A+/L8kRDvdDXi
         LsXXCSWb82BdY54LE6BAEjjNSNt9ekYQeWwFRpGZKPUmA2uxpsZgd2T4nt7fX1qUFUst
         kt1GP+EzahkG7JvCi1RwD2+KNAgToresnKjs+aelryp1vwC58Y6GNoTqZF16JD2ShajW
         teKRrxDyocx4mncrWHJqKL9obXbJCB0/9Xtqy85sAXfgnyyuXTkgMMzUpI5AuTjoec3L
         e1+Q==
X-Gm-Message-State: AB4q+uGdNsltYA4R0co9ypNXQmc0gmew3ESFGtOFAFDxzDBIT7F5CZc/
	hDnlxoaLy1Cu5sBlUz7huIbNxZedTUzaz13uOaWGfzA3AOACo/fo2U4w9F8G4B6qjozDaoPyzRe
	7sS4WiSxSsTuBbMF4RJu/l/d5UtYmy+g=
X-Gm-Gg: AZFdTZdZvZG3IagN+/kLyZcSBwDByUnvOQAtevX2zxecgJonKO3bC/EWT6TUgtDsFkL
	d/NYaqLel98olgv8T/LatN2aLjPW7jPLmXaeBpGqk0AC9ks3URnyznwbCFxEfnlk7Yn+09tLPZj
	H1EfiBybMYGVJ1a/QD68p/ugmzsVB4+Acrp+QzXG1LRgfVhhxIEWezhAoEg7w7XZrJc/uqONC7x
	3UBfpjuuY0eiCZeIiQt4C23QD+v1dURRCumsQmMXpkI9ipACyiLUSxOLbpwgxjfd+g5/CE1Kvu2
	kgaVRE/vqUG/Wa7bDuhY9N6zaipDKdhJG7sg3+NSycsfxZWJPgCxr02Ytn/fE1yLkl/OZztmRRX
	xdXTLj2miTtGDhIxH8S/+U5gS/qTV4M2iEkgadj+6f7cBR14aEQPIwkg=
X-Received: by 2002:a05:690e:488a:b0:67c:11e0:564d with SMTP id
 956f58d0204a3-680bd37b718mr599999d50.14.1797532679400; Thu, 17 Dec 2026
 10:37:59 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com> <20261217175353.3734845-11-arun.george@samsung.com>
In-Reply-To: <20261217175353.3734845-11-arun.george@samsung.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Fri, 18 Dec 2026 03:37:48 +0900
X-Gm-Features: Aa3M54oGtd_5obCcter0cQfGnaq7mHJdZt1r-3qjUL6td5Af-U0jqJ7HYQVpCIo
Message-ID: <CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 10/14] mm: write-fence anon demotion onto private nodes
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
	arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
	Vikash Kumar <vikash.k5@samsung.com>
Content-Type: text/plain; charset="UTF-8"

Hi Arun,

> +     if (!node_placement_check(folio_nid(newfolio), folio))
> +             return -EBUSY;

In __migrate_folio(), folio_mc_copy() is called before
__folio_migrate_mapping(), so we may end up copying a folio
only to reject it here.

Would it make sense to filter out folios that would be
rejected by node_placement_check() before calling
migrate_pages() in demote_folio_list_private() introduced
in patch 04/14, while retaining this check at migration
commit?

Thanks,
Jin Jo
