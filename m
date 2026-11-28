Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908172;
	b=tXyhiVHFdT9UzW98Mwn2Hdcc6lTgJGeGcLgjwBqNuXZhQWOsuULKtGIAFsKNjHZyhhxq
	 lBKvKekYjJyyFYIjT5F2LA2iT6EQWQXmy8a7QOMO6yNcyXhWL+CGDFUFIvZoSIRozwT45
	 01wdpJj46nSfxNEEXgaa4+2A/Qa8ycApSPZY51Ds+1vs/giCMLWPPGLMZhcjtdyIwOWsn
	 1iDDkCx0MN7EIAQbqDaKYM+E3dni3+usLnxIhYJRjCRoTVliYRnWYinpR3eiJTZmrp1eO
	 lz/2iqvbl9k+kCOBIgMdXP98QfGBBLYFse3+eTdXbg2fUPHX6wFJq87Q9in5m/4nZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Z8s6FAMjf+3MDPH4sjOUP4euRbNjehkQhdLuErWU8Ic=;
	b=pCyAvUaxpAfjruMrej37cuThY4vYXeNBb5aHJOlNTF0tYevN6aJIbvJgB3asw6H9ymeh
	 qb1kYVyYLGHsFoK0YxuJPI4VH353sn3mLUMRnof0TCUDAEljg9hjLb1yalG+fNS+daRhf
	 k97FAZwGbtmLJQhw/TdFiup+1cj8UsJzyxYpEsGuPwHvjLuVvaPcM0fzKHIUhXvFeEmLs
	 2rgoB0Qmi9sn1o5x9pX3CEjvDzlSno4tVWEf7ssoZLf6cdw2LUff2XZY4gXJ0/MQUa/vy
	 5WsVkXj6iYs4EEGXtgWLmwfX1PV37KavDLlabMpyfMGv3lLLGDtcurEl1yTkLLQTt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHABv2Me;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154C2606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 23:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHABv2Me
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9061F000C1;
	Sat, 28 Nov 2026 23:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908171;
	bh=Z8s6FAMjf+3MDPH4sjOUP4euRbNjehkQhdLuErWU8Ic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EHABv2MeR9dZ4H0XVHdJTWBB4KqRxG7O39tX7F4xQPgfpYu/bWz6whdiXU5xri51p
	 ZDaIDm2i2ETdY4J24K2vZ0HXWrZW5CK6ibJPLBftM6k8kLqfccoP4om5uIsiDQIVnx
	 ZAbtBFG1fBE79niQdr05MF/H7G0O9pf0iu+0iaN5hLXjWzfuj/t5D5qXGtZ+18eV+1
	 r6m552G+CXQ/QQ+Qkqo8diqGnr9NI7vQVhnGp4PPF+XUcp6PlZ2x1/yGwcWQil/AAl
	 NTYLkGPHTuf7MLPZy/tHXqhQ1tYUjwCFP/Kx8Iw98ZyypLKJHh5i/NSaMQnQMwh48h
	 T/uKAOC8pq7RA==
Message-ID: <sashiko-outbox-239141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261128231552.2067233-1-andreas@kemnade.info>
References: <20261128231552.2067233-1-andreas@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 23:22:51 +0000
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
- [Low] ARM: dts: omap4-epson-embt2ws: non-standard node name and
  property order
--

commit c96c04e3b7e272bcddbd33bdb194e678124b0be6
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor

This commit adds a TI TMP102 temperature sensor node on the i2c4 bus for
the Jorjin SOM on the EpsonMoverio BT-200 board.

> diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm=
/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> index d51913620f06b..ee385423c7b76 100644
> --- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> +++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> @@ -413,6 +413,12 @@ tlv320aic3x: codec@18 {
>  		reset-gpios =3D <&gpio2 23 GPIO_ACTIVE_LOW>;
>  	};
> =20
> +	sensor@48 {
> +		compatible =3D "ti,tmp102";
> +		label =3D "som";
> +		reg =3D <0x48>;
> +	};
> +
>  	mpu9150: imu@68 {
>  		compatible =3D "invensense,mpu9150";
>  		reg =3D <0x68>;

[Severity: Low]
This isn't a bug, but per the Devicetree generic node naming guidelines
and Documentation/devicetree/bindings/dts-coding-style.rst, should this
node be named temperature-sensor@48 with reg placed immediately after
compatible (before label)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128231552.2067=
233-1-andreas@kemnade.info?part=3D1
