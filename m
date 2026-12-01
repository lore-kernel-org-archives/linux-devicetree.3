Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143509;
	b=ScjBI2CBRGHG7Ski7H3UgRAKQwWHIgOF1JkowGmn2u2zBba8Ow4UX8dERYuWI+cvZfsr
	 1h1mibypZdZs0uy2VnChmjy6RUql9c5SEqxaH/Nb6tUvsXJYp7R1bMudVK6yYqMRHbY55
	 RsigOUFbD7pw7u0LwuzO3Ysg/Pe0A3xbDlOXEYrrzvq2MTspYdP5GbEKyBcNaKGDJ+BEz
	 d47y2yx8KHi36CjLTdkA+i8VP/2E5IiySwpuVu9P3b27TT4M/KFk/0lfd7MwCYolhpM+b
	 LSkgeQSxtv4gduUtOcU9YUD1ELx0JY09PeRPgauVrJ4yGq+3/QvXJDI5EMhslhpch3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NxJiHAy2Cx1KfmdAD3XAxYZxZlxgm4m5qKcOCmWjKZc=;
	b=Wi6j7vV41jmcNComDN/HysztL4GB9McYww1c10JiwlKY8pDGWx2pD94wJ56n1pcF3BZl
	 Nxzwacpg3RLCuzFO7d6BDmI3Xkj9mXKBQPr9rFVceXmTQ1bqii9d7C2OzvxvDDtVNKSHX
	 jHrL9bpx9G29p6TguXskisYP8QYpdorgoV8zYrkn9ZYt/H0il0/E0oUKzgQoxVDfbOHVT
	 FYxgA5pZ9xvLjX5h8oq2z/9i6oaToeEMRIJJiQdYmwmQ1d5WQY3K2hmunBp92tNi0b/Il
	 c4bN/2IvRWAoDU6SPGoZsrWuqFLQbMjeVsvUr/pddditek2okpSnKx6rs8VmcUFWPCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB+i6TfR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E65E606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB+i6TfR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C88F1F000C1;
	Tue,  1 Dec 2026 16:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143508;
	bh=NxJiHAy2Cx1KfmdAD3XAxYZxZlxgm4m5qKcOCmWjKZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BB+i6TfR4+99K0tBhD/yyPo8U2BH9avTVxrogwKfM3uIU+B5d/4oNf/7rx1u8zw0B
	 NnX48ZfngaoH52VDERTahFh80ri/2mZ8/8BWU59Dna0SL0ptI127qZP4LDczn5XGk6
	 g9NomdfvXVTfHY9SV+OugKev9gDckpSRclDRbWvQf8HI8yDX6uvQniRs8VfcMw2rqc
	 A8eB57V0TLXifW3tnG+vumpKhlyRHv8CA0tAQhB+GeIHtDJZrswiA2l3d/C0oEkFhq
	 rIXgE//J6Bt086bQYf5Q7L9gwq/jeqlRQ99u/cU+lYRolecb5eS5T89H/XV9nZc1QH
	 gyEsSfsrEqJ2w==
Message-ID: <sashiko-outbox-243734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: rockchip: use i2c-gpio for hdmi ddc
 on rk3588-h96-max-v58
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joachim Eastwood" <joachim.eastwood@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-3-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-3-a00c3e230898@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:45:08 +0000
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
- [Low] arm64: dts: rockchip: non-generic i2c-ddc node name for i2c-gpio
  controller
--

commit 23cfcd903cbe85bb79703829fd7d94f24bf8eb0e
Author: Joachim Eastwood <joachim.eastwood@gmail.com>

arm64: dts: rockchip: use i2c-gpio for hdmi ddc on rk3588-h96-max-v58

This commit replaces the on-chip HDMI DDC controller on rk3588-h96-max-v58
with a GPIO-bitbanged i2c-gpio bus for the HDMI connector.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/a=
rm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> index 3811f9a73bb6c..da6282c105255 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> @@ -37,6 +37,7 @@ chosen {
> =20
>  	hdmi0-con {
>  		compatible =3D "hdmi-connector";
> +		ddc-i2c-bus =3D <&i2c_gpio_ddc>;
>  		type =3D "a";
> =20
>  		port {
> @@ -46,6 +47,16 @@ hdmi0_con_in: endpoint {
>  		};
>  	};
> =20
> +	/* on-chip DDC controller is unreliable on this board */
> +	i2c_gpio_ddc: i2c-ddc {
> +		compatible =3D "i2c-gpio";

[Severity: Low]
Should this node be named "i2c" instead of "i2c-ddc"?  Devicetree naming
conventions and the i2c-controller.yaml schema require the generic node
name (^i2c(@.*|-[0-9a-f]+)?$), so "i2c-ddc" causes a dtbs_check warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-dw-hdmi-qp=
-bridge_attach-v2-0-a00c3e230898@gmail.com?part=3D3
