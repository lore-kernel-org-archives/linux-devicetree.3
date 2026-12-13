Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162247;
	b=qtl8cVeB1mfrI1aQUwVaxiWgOcJ0IWV2HTb2ZxnPzal+36wxe7rc3zK5dJzmIK5dPz0Q
	 ZGndZBxRT3q17efyGhaf8cBp2M39DRKc3grj/VFeasn5ID+NpALwde5PtofSXPkXPq7Rd
	 tXmUuQzaHZQ8q5UdlI0UaqBAKPQMb6wK1znS5RsWiCABRtsbuC4aFONYKTDjr66fSWl0H
	 N71aH3wVk0QzAT5utnDkBG4pxr1hVpOgdyPtlxfmDdrOwOia19FOA25UtZ1l1U5CfFDfl
	 /KrQr2GConPYoFNhtjVjcKouHh7wmjrhWYv8blRsepe2m/IQLTPXGlWsynQmpKH0jJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F9YyHMzF2Musc1AgSH87rE5AAIzESsrBTetX5PnOeY4=;
	b=EKchstD3iPY34cO6F038YNBAU1lM9q2penNkJ1DhlUTMJf8tSBJA2z+z07vHl5IWKrC0
	 QUswAjJrkyAAw0UcOA9wipNF/YRcHHxIE0dtSmNmDgFNURZWDYCyPPEumFxYBnbsEQdB/
	 noG5FuT1mzh1WrpBq+5FDQarERYH1Lsg8oKh+HFQqDGZ414VGtmWIwZ8QW6nV9U3Bf2GH
	 AjXmR3lGpguKzoDeBPKjU4XF/CvlIaRpwqil80REA9pHFM1y3vvV3ouQ8uuavyiUzSM52
	 lnkXH0CQI+AALdL468daF4f9yATVlbIOW7L9jUcRziDeu6zK+nEhEe2i36aC9hUicTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrrPmsGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE2F606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrrPmsGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8AE1F01562;
	Sun, 13 Dec 2026 11:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162247;
	bh=F9YyHMzF2Musc1AgSH87rE5AAIzESsrBTetX5PnOeY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PrrPmsGZw2S0J0VjB5OBVP2Ciay7HyN6jTG21eOn5n4zhf+BDlJNsZPISNmf3ITW5
	 7XemkpEe372SdLRkHf+Y5V7Dytb6eG/N5aHmYInnGUgLxgn2NQN3u48vZNHwjKDfyZ
	 mImYyw8WIYxkJWpZC7FyhuleRUG47/rbiyj+dU/ImhghBR3ICFGxmmnxVG4K8sPem3
	 bre63QclJh9nAHdELZVqKJt1pz+vT4hxWo3j52Wwf8aXh//ZtOjZEEZGoBWM3BRldC
	 pbLnsYjv1cgCDkBJWx/jyi0/st8FvkAco5M9VUf9IRnpCUYflPOShUFTAPzKwqWMnS
	 WxqYFLlHDpdKw==
Message-ID: <sashiko-outbox-266739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and
 above
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-9-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-9-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:44:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bcma: scan: missing Fixes trailer for bug-fix commit in
  bcma_get_next_core()
--

commit 3293b04ce3094d9e4fc075880dd300214b0ff0ba
Author: Wadim Mueller <wafgo01@gmail.com>

> bcma: scan: Fix core revisions of 128 and above
>
> The EROM parser used the signed return value of bcma_erom_get_ci()
> to detect errors. A CIB with a core revision of 0x80 or more has bit 31
> set and looks like an error. The BCM47622 WLAN cores have revision 0x80
> or higher, so the scan failed with -EILSEQ on the first core. Compare
> with -ENOENT instead, which is the only error value.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

[Severity: Low]
This looks like a bug fix for EROM scanning on cores with revision 0x80
or higher.  Should this include:

  Fixes: 8369ae33b705 ("bcma: add Broadcom specific AMBA bus driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D8
