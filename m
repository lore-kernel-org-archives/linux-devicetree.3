Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151584;
	b=139hwpQ3mxuTD1aq1GM+895LGOmpRphOPNyWaryGfCJROvjHzNZYoiVTTUORfPotxWdx
	 FTJuRK4hUSKZllQ8YzEDkc654J33+d2gMo6Mi/Y2tQEBn2xMbiqjtUJBew/6SAEpZevD6
	 6BObzzVcs3SZXXkPmovWR4tAka0lU5TV0GEVh+nojD0cr6zMq7uddq+befdL9BqiK5yZa
	 aCWonoi1DCm1DlbZYCwKJmNMxoObQIBowX7KYKFulSuko7C9SIgLtbbBPm58zW4EJ7qBl
	 H6yRQcQKTTP6ICVZbjbnnPWQSp6J1jo3eTxNiSIS5hndjh6HYjbsoGq6KjByk1ABSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xwWAQ9QiUKqJ4eXSthlQuBf2cKsRtGXwyOvhE/5jJGc=;
	b=osvxcJVYvCUuVBk83kR/hdjB+ehKX972s92IRjkGm+aH5sO6a/vvZ7DCVnXRqnv8Tq4B
	 M8t2HQR70zpaeBn2UCLQP/7YfAbOCSxXAeAhxnMaaeztoWmC9gdQF1Q6qB1htVzphMuaz
	 nlQ5nA8cdoOIbt5Qsc2rZ9+tTJWgo1MvehszwYCKWiN0zdf4rHXuC8se4xkIoGz1wjH9j
	 eAonZOVt/R9cEX6BgV7rXjBel1GbMafWoMedW19dg23ZwoZRi4dSdRmteHdnlXKCme7JA
	 6j4paTT8sLcC6hMw4FD7d0WRXQZWESRQinOfIZS8MHBe5pD3pELtM20swqVh8qBxZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw1mNtcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFD9606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw1mNtcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4811F00936;
	Sun, 13 Dec 2026 08:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151584;
	bh=xwWAQ9QiUKqJ4eXSthlQuBf2cKsRtGXwyOvhE/5jJGc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iw1mNtcWUd+Sdeh2qegmIdOVUN9TP1JnofSXW15VzItrQBWvAGWYlbeMGVPF1HzMx
	 2WiVNAK6ykUM8Ev0N+GQfCLb7vsVf/L0JHUBOzLVhtW8dAEaOMX7LaugmFuEICFwhk
	 +fjBkV+epW0Y9Pbjc15da+7HwR4+Mni//eD7c0nSdV8Hp08BsKDRxuNkPCgXhhJNnc
	 Qe9yfeEHmCxSeySqJEfV0+OBMdTOfWCLuAeOjZ5Loy7rY2wjEdTKlw8Mq3/3zgqiNk
	 7pn1oEts/h+dHqXAMsxXqCBsAPIe4sy6IU6yLfxxDIf4El5CVo0OmmKQwL0UqKZWgJ
	 bd1U1YOQlkG/g==
Message-ID: <sashiko-outbox-266469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: thermal: generic-adc-thermal: Allow
 #io-channel-cells
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-thermal-v1-2-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
 <20261213-aries-thermal-v1-2-0629a8ab2e4b@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:46:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: thermal: #io-channel-cells const 0 conflicts with
  tegra30-lg-x3
--

commit 15d52ae1b1353fa68af584d2093a3bea2d662371
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: thermal: generic-adc-thermal: Allow #io-channel-cells

This commit adds the #io-channel-cells property with a constant value of 0
to the generic-adc-thermal DT binding schema.

> diff --git a/Documentation/devicetree/bindings/thermal/generic-adc-therma=
l.yaml b/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
> index 12e6418dc24d0..f93efb773f59a 100644
> --- a/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
> @@ -24,6 +24,9 @@ properties:
>    '#thermal-sensor-cells':
>      const: 0
> =20
> +  '#io-channel-cells':
> +    const: 0

[Severity: Low]
Does constraining #io-channel-cells to 0 break dtbs_check for the existing
in-tree generic-adc-thermal user?

In arch/arm/boot/dts/nvidia/tegra30-lg-x3.dtsi, the tbattery node declares
#io-channel-cells =3D <1> and fuel-gauge@36 references it as
io-channels =3D <&tbattery 0>.  With const: 0, dtbs_check will fail on the
Tegra30 LG X3 DTBs.

Since __fwnode_iio_simple_xlate() accepts both 0-cell and 1-cell specifiers
at runtime, either tegra30-lg-x3.dtsi should be updated to 0 cells or the
schema should allow enum [0, 1].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-ther=
mal-v1-0-0629a8ab2e4b@yahoo.com?part=3D2
