Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624067;
	b=nkTHr17IssvrOUq4kJpS/QliNwdOHQjbhphxrmuhBlE5dkKR2VB1vRL5kSlWi8cu41dy
	 4z9QWnWfTg9BFHHIeAkmJHXDQJe5C3G7UySwtixfLPz07s3aGvIOBpgJP9hUUra3PAeci
	 vVetvySpTOZGi3wAstStBo1pVg1zNwYb4FBDQjsuBQUXpzG+aZFrdDDZXTXbrvXDUxk9v
	 meIvznYOHw7EGrpVf4QztvS48lYkFVAaToO4FU/lpwR+QskeyFmCUOolW32WR1s8/c+nT
	 hpA49RgmksP574oUICK/mM//sm0d21l+uwdpr6KYBYH2pSVEjKFmCFobLP4K3iVNTvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1g/NR0MBjXGtAUOlg/PJSunTv5A0ORhY3cCqCVt+Xeg=;
	b=X2VZzCyvmd+EwQpekIIx4ElPX85MSOgavfO5HGCAPAYA4IOvRzynhluy5qjNH4AjGZu5
	 7HRHnd83WxTf6fGgPSf9NdqaOjLVnRbx91vt7GEZdSbgtJDkz+uX4T6mfmB3MWK5dYBMY
	 664vd/YgchqRceg3eApqWXVWuGIEomxq1WP2X2f3AOSUA2gtU5iIZBDUd+5kA3uKcWBtQ
	 75mP1c9UpV6Qk0rJp3U8MxneGsCApK0/RnxgjcAKhNf4j4Xh1Z/gJtCR3xRLANwKW02nN
	 D/9SYQS99U5x/K3LIcm02XxPmp1u9pYM9nwo9J+itxP9plmpumvs4hA0KtradYEYWcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSi16wjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9844606A69A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSi16wjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183E11F000D9;
	Wed, 30 Dec 2026 09:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624067;
	bh=1g/NR0MBjXGtAUOlg/PJSunTv5A0ORhY3cCqCVt+Xeg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DSi16wjRkqX2lYMuPM9y/TykmGj/7uoc7NB3YZnEXhP9bd4PmQ3ElIPzSOzcqoKxP
	 3tYlPB0lYIAB33gcvK2W3QVR7v+4afykbN16XjbQGj+8SG3qkBncKZau6egjwqQsNs
	 6YK1sQW1mVSVApd8LJrUlkxuSJ8x0EFr7HrGZNSABeL45HfHrWqk9nXDLICfDNbLIV
	 8tJaJnekgMeI1Odj7nkmRrEWNF9dGKWZ2ntEPqAiVT/CWVSeKps9TzbEO7H2U9z9dU
	 VwZboIoBB8+h75DqEq6/QVD68un7grzQSpkLhFMMZMq+XFtCCH44wQkFAWPHY41tE1
	 cjXGBY3ERtsgg==
Message-ID: <sashiko-outbox-292637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: net: bluetooth: Add Amlogic w165s1-bt
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye He" <ye.he@amlogic.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-4-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
 <20261230-bt-aml-w165s1-full-v1-4-1d9da20034c4@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:47:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: bluetooth: redundant word binding in patch
  subject
--

commit 3011edcab99664582b317eed13c51cc788b9e617
Author: Ye He <ye.he@amlogic.com>

dt-bindings: net: bluetooth: Add Amlogic w165s1-bt binding

This commit adds the amlogic,w165s1-bt compatible string to the Amlogic
Bluetooth device tree binding schema.

> dt-bindings: net: bluetooth: Add Amlogic w165s1-bt binding

[Severity: Low]
The dt-bindings: prefix already states that this patch updates a binding,
so the trailing word "binding" is redundant and can be dropped (e.g.
"dt-bindings: net: bluetooth: Add Amlogic w165s1-bt").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-bt-aml-w16=
5s1-full-v1-0-1d9da20034c4@amlogic.com?part=3D4
