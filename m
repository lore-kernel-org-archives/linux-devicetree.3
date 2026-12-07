Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635122;
	b=dcoZsMrKvC2lW0bOPy9/cKMVGYr8LOW6Ct83Gl6MrsJvMUlsekc9VrPWPrQZMd8ZO7g2
	 g0qx1qzkUTVsUBc/sGCe5R3vL/ZJOopjNFLbZJRv4ZMQuv14f4DcN3mrk5yzs3JWqRgoD
	 5E+k45c2ImyLDOmzSrS3Q9M0yay4U2edpaaGjYjBUccWPlMqDNhRyWzPh2nBq1d2Jp6dW
	 3uvBPVfWvDVimazf8Cp+5T0R/CrTJ3DkWmoH6w9vrUM+26YD2WmwccRCaIAC4Gr6bbF0E
	 irPFquiVmX5cZQI8Wb6/wpiXSCcSAPK6kq1+T3ZYufzFUGod+4dKbiin07eifVO0KYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XEaGDs1znSC/cUHdSfdqtt/VAlWP410r38/st35hbzg=;
	b=QL/Imdfrm4XaVRy5kNyzwB3Sb97VY59yHGEpbGEEdPAqBuzpeRGVFlHLhVZUUMthLsvU
	 CnYg8gxIlVcOuey55QKFgBeerPM5/SZ/5n/c/sxs4mMboFaO6XQwpm14tLe109POeeuye
	 5c93rZYQUbdzYn8Y503wwkUwvge2WLFxGR8Lo6XofixP/WEmdf26ce9Oon0i+kC7tZAtP
	 KaVRRzi9OdKIcFjIRd3vLfX9JUkxScEouNYcbqk+Zc5D9Gpuy2G/uSgi6Euvs3MJJJ6K9
	 olT1JTSlj2bjRLUvhiHEJf2N9uwipZMi/xKK3b2lBewAC+lGHYWKZBVC4OuUyfgkrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVhBoJ8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0F8606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVhBoJ8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAD751F00A10;
	Mon,  7 Dec 2026 09:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635121;
	bh=XEaGDs1znSC/cUHdSfdqtt/VAlWP410r38/st35hbzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MVhBoJ8FJ0GM+QRQxn7BmWFLgm3Wx8Fy5rzqNcomz5TlqcOqsFjn+/aQt/LK684uK
	 8u1dRoZclCfUqiHYPWPu7SOL3nVm3GToC2/rTikQ3Oh9mB7OQf4AdLeSAclC/A7n+F
	 gWMfWkQtzQMvJyRocgGPl1+s2LYdGHJeOP4RX0bQ+N5zvCpYsn1NTAcBARSoHm8kz3
	 u7ghDSt9N/PviYdYnb2RhSzhwIT/n4xsKMFHGUAYLr5z/dHcxYvyI8XpGPtdcBlgDQ
	 PPdPhCwVu7Ro8cHe42hQT8WK0TMFIyLUGLNj3BupGsOOsqvrBoD1QNzw6nKZ5rNUwM
	 hguxI8Unx97Ow==
Message-ID: <sashiko-outbox-253680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x
 Single-CPU mode requirements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hari Nagalla" <hnagalla@ti.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207091133.2114692-1-hnagalla@ti.com>
References: <20261207091133.2114692-1-hnagalla@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:18:41 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: remoteproc: ti,k3-r5f-rproc: comment omits
  memory-region-names
--

commit 79b3a96b5b481aca2cab5e08af36758c9a11088f
Author: Hari Nagalla <hnagalla@ti.com>

dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x Single-CPU mode req=
uirements

This commit updates a comment in the TI K3 R5F remoteproc binding to docume=
nt
the mboxes and memory-region requirements for AM64x Single-CPU mode on R5F
Core0 and Core1.

> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc=
.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> index 14e6b2f817b31..49012e50ab2ca 100644
> --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> @@ -140,9 +140,10 @@ patternProperties:
>            Should contain the name of the default firmware image
>            file located on the firmware search path
> =20
> -# The following properties are mandatory for R5F Core0 in both LockStep =
and Split
> -# modes, and are mandatory for R5F Core1 _only_ in Split mode. They are =
unused for
> -# R5F Core1 in LockStep mode:
> +# The mboxes and memory-region properties are mandatory for R5F Core0 in=
 LockStep,
> +# Split, and Single-CPU modes. The mboxes and memory-region properties a=
re mandatory
> +# for R5F Core1 _only_ in Split mode. They are unused for R5F Core1 in L=
ockStep and
> +# single-CPU mode.

[Severity: Low]
Should this comment also cover memory-region-names?

memory-region-names is defined in the same section before the optional
properties, and the schema requires it whenever memory-region is present.
Keeping "The following properties" or listing memory-region-names would keep
the comment consistent with the schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091133.2114=
692-1-hnagalla@ti.com?part=3D1
