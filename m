Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562137;
	b=Bv+mMd8zKzVrWsF7SiP+LM0S31xvyaoCLCXU9+h2xfGyK/zJNK2QB6f99Dkg0mod0VSX
	 XhOIUaLPmvAKIUdxtnf0vEFd5a8yevrSjWCvkPJdo4wkCPoQ4Dv6culg6MTcOl++3Ta+m
	 T50PQ8Vwy3/YMGFoGLBGfXJUwvm0WvTTD1NgqZ/RsiPvvVfvTEbMW0ie5odyj+RU9nmoT
	 4A7OHZ3/ZYSscdVJl79FTaGT00mOVoxqxB140INc80ITfyRNP2gHzG4EjEhrwb1maj/OP
	 +4rSU2nTygBbzdqQVqJxl0DGLWcTXIzig5dFnBOo76cLWCEyS4Xb03MFOoVhD6Vmmsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YC9PJB8hp41zergAcdhmJSEbr2YoRruopwh7q/FwO+I=;
	b=rsAij096hS4RIniG1FPD7Xy/SyRgGDoIXhizhctcaoSzjwRDHuevfH3E2+V8fWfVZPVy
	 eixEU+3g6g3PdortwiW0imsXPxklGdKQl+QS44ACnPyNuRs3wfDI7pl0bakum8svYmWcn
	 jfIDpepI8Is9F7CSUBReoMK9YyEBc7NqG/XTqQpB1MHt7jtUgr4DYs8mwYT0ZN6lPy7Jk
	 tYbCuBPA+xYjsV1p3B6PPneoeWEG7ECydzVdarb8047RMzhfhgA5T8HNpFvr5maxJ2W7U
	 hkLFkWM7yZRxebNJbTr8JNOgfcoeKwtEC4UL8pS8C7I++I+qtAXIlSQzrfUN/JZE6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nqSOe/Bv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45987606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqSOe/Bv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4D21F000DB;
	Tue, 29 Dec 2026 16:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562136;
	bh=YC9PJB8hp41zergAcdhmJSEbr2YoRruopwh7q/FwO+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nqSOe/Bvep4C2fHcQm9SL+UlUs0rYuL5GLCWFqsSPdsGj9r85wznUjmKbn3KBEh/h
	 Ggej0EwGd0g+azoFqRmsCuJotY/PSFVYqEKUgJHQ87uHA5i9bhWqb6u7nfuLxQjSyc
	 OQRUvagYCKbGPo0mfAiwuQRrJKybrKD6proYsBbCL7gDdLUD9gZ9GKT/1yAJNmPBEN
	 ZAeBtKp4etyOl/ra8sjqJAqztvj4wrYCN4q9JRGbfCcUNKJMCyXIgYk0DI/GYNylbN
	 na+WI/NjcstbQP/AMEDXxuxfLw5dXyy3CylXIst/OMRGgbgKyBT9qPNVhqbLq/igIN
	 +uNdmvNcVFhSA==
Message-ID: <sashiko-outbox-291807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add
 fallback compatible for brcm,bcm2712
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@debian.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229162441.2715594-2-ukleinek@debian.org>
References: <20261229162441.2715594-2-ukleinek@debian.org>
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
Date: Tue, 29 Dec 2026 16:35:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: missing Fixes trailer for commit 38967fcac1e3
--

commit b161363c9badab7dd14a6ed2e5057f79f99cda20
Author: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>

> arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm=
,bcm2712
>
> Without brcm,bcm2712 in the list of compatibles the bootrom loader on my
> rpi5 logs
>
>         ...
>          88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
>          88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm=
,bcm2712
>          88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
>          88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string=
 brcm,bcm2712
>          88.87
>          88.88 The installed operating system (OS) does not indicate supp=
ort for Raspberry Pi 5
>          88.95 Update the OS or set os_check=3D0 in config.txt to skip th=
is check.
>
> and then fails to boot. Setting os_check=3D0 didn't work on the bootrom
> version I initially used ("Fri 25 Sep 15:59:09 UTC 2026"), but works
> after an update (to version "Wed  2 Dec 07:14:07 UTC 2026").
>
> To fix this issue without people having to be aware of that config
> switch (and having the right bootrom version), add a fallback compatible
> for brcm,bcm2712. This makes the rpi5 boot again irrespective of bootrom
> version and the os_check switch.
>
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compat=
ible")
> Cc: stable@vger.kernel.org
> Tested-by: James Clark <jjc@jclark.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>

[Severity: Low]
This patch also updates
Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml, whose BCM2712-d0
compatible entry was added separately from ef76568f5191 ("arm64: dts:
broadcom: bcm2712-d-rpi-5-b: add compatible").  Should this also include:

  Fixes: 38967fcac1e3 ("dt-bindings: arm: bcm2835: Add 2712-d0 Stepping")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229162441.2715=
594-2-ukleinek@debian.org?part=3D1
