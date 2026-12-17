Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513037;
	b=sYiCGuiXXceprkeJC+cR5Q+qeSIxJDxJfn3aB1Menhvq31lOj2hZYUzudHhtvnuyfxdE
	 uoPcmaYTkTCIEs4myDWyNH0TaqQPps+Rt3YGTxXHlDfYqE9HvmQzfJ89a/sSl+h7xvD/Q
	 qDBDhJkAy89EkTfdZgWvSeBlUCxj1ylplZqKZK2cJives178rtQtpJOd1VAnAmWL29tke
	 woiyuOGPWOdmr0LAPuVfYxiN4NrDKtIKWW6dsnxVC/Ew/yzdWf/B91pJgTJOS19Oqr7Y4
	 oBoli9xigm6DcxyeHRZUMk2Y/8Wa6HHd1ecQuV31vF0MzQB6FFuSv2kZKccD/UZI5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513037;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s/xL+HqVSjm5WGFxk4djRb2GXLDwHm/qIJbDNXb0Wuc=;
	b=bNPrOpUYKSOcAIPhXMGPQq8neDzisT2iCsyGA3NKzDDLeyWNnPS1kzHB6NrPCUT1fxfn
	 zN8V8VJ8QDfj8/5OSAyk8xn6+Mgf1Sl1x9j+imReMrsVvBH7Un19k2uxYgg7a4FEg+x97
	 uQpSHMjSYNDCRpyUBrO8akDmJSO3OjsQlwItABioPJl5Be+0CLW4Hhujn4NbXWpZg4MZm
	 FYsrACeiF+IIUFyeMzBbtZfwkUYtx2T0bZvhNiFPAOTQ2RFSYUVbDFctrEMJABMGq/h+P
	 HIXAnRwugyIneoMNfO9PeKIEmoFcT/h5yMyB/W3dG/2i8p4OjHWExBhRN25HxTXloUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIrOtvPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12795606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 13:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIrOtvPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A2D1F00936;
	Thu, 17 Dec 2026 13:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513036;
	bh=s/xL+HqVSjm5WGFxk4djRb2GXLDwHm/qIJbDNXb0Wuc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XIrOtvPTlDUSO9wAlGGaQ7ed91vaO7rN6CRQDmccgw6uOtb4v5Iiy7qvnVMBIRa+r
	 D8CkggSVibGzZw+Q/Dg88PwjmaQheUqbY6kC0NoR186eKhC2s+inqxDejkycOmvaVS
	 eRjvjCJBUMQeTargePxUEw16ocsKQPyqWQGQhEWnK8oWhv1V5tOzOxVxCGTF6f02uP
	 klHuxBWTgToxZiHScoW7pMn++Vjxvz1971mwhPVvIUbKe3cBT9KYTQ30H+JtL22qEw
	 a8Ih9Yuhn+nWOk2C9cU9haMjYHH9CEUyRMmPByMxktLu8T7CbFSQGt3dfrktXHShxP
	 s1ugZxjHWSTeA==
Message-ID: <c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
Date: Thu, 17 Dec 2026 14:10:23 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM (a
 poison-proof thin-provisioned CXL compressed memory)
To: Arun George <arun.george@samsung.com>, linux-cxl@vger.kernel.org,
 linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net,
 ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
 Vikash Kumar <vikash.k5@samsung.com>
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 18:53, Arun George wrote:
Hi,

> This RFC series adds a credit-controlled infrastructure in driver layer
> for thin-provisioned CXL compressed memory (CRAM) devices. This approach
> introduces a device credit based write control for thin-provisioned
> memories. This work complements the 'private node' series [1] by Gregory
> Price and together they make it possible to access thin-provisioned CXL
> compressed memory safely. 

Didn't one of Gregory's earlier series include some CXL compressed memory prototype?

Anyhow, it's not a good use of our time to look at this driver here until the
private node work is in safe waters.

-- 
Cheers,

David
