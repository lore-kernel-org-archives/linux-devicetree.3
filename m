Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245394;
	b=NgoE0RpSwvpCWlHkD3hJ2crHYK3+A04OxgqJQ/swflQuPj3rzFOd1RuPxKgSJhnxj17M
	 WJQn6qPc7A5jthcVD6d7eoifEpU2gQWvF7gXGibAxyKovrGpKpk78exLN1RjbxQkN+4nz
	 jKmfd7I3PxFfcx/YIvHbJ+e+/VRQ3lWmE0/2eWoTGuK38cwYU91iz/7zMetO60wHz9NC+
	 mJ47scd7Qg+Yrr/IHX6EdWKtVQySlVmMUZTdZ/CuTC8C92S/TBhiKkkfT+jEVqjPCOrKT
	 Rtf+Uz70uHQPyzcziEMwa5MSq/vLnld/WHSFmw7kj8nMWrOfPFlpzUxl9yqteiH3/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UmllkF5oTWgM/pujUeMRN0JG+WCzdYq406ncsBgK0/g=;
	b=r6wutJUpm+mcGYqkDd76PhruB7kOpNRcKF2GZd2Wlg/Rm1yxLaE/4D1+9ax5RsoliZAm
	 iezR0LLgAHCbKbo2VDDo202EZzVXnCL3gDxvDAy68qjJEJAwmo4KIm9qzCNrd9TgcZoGo
	 p8xGfs1H86GcE3p+t/DpJfz6dSbMxHqj/EmnxRRp97i7+O3qaBrRd84e6awFezii7Hnq0
	 2poENycdcfhf4tAS39xSc0pRYIpuabibsaJPaXq3hesJdubX1SW3VycV40FghblUiVod3
	 ilvukZxgyR01SpNpi+W9CmQ0Whvk54Dqwv9hWL31A/qW0jLh/es97CQ4uphZX6xRTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjnzmglp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7222E606A680
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjnzmglp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5341F00936;
	Mon, 14 Dec 2026 10:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245394;
	bh=UmllkF5oTWgM/pujUeMRN0JG+WCzdYq406ncsBgK0/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjnzmglpGt0DZRB4RpnFYpgV/xAB6xnrpZZdxaTcAI7Gr+Zavm2t9b1sOegXXgzJu
	 WLjuI4qusRgbTd9usfsY9KQKtMfV87ko3mFwKJENtKDEVXkM5kJElEp9itR0+ee1h0
	 7RQlwoB3hLBxR6kKR5kGFau9EW09dxLt8EopB99bEXuN6N3JQa5/7JhKYhY1Majnkc
	 q0geoz+AlXDqauesPhzbdWc4veNuKeovAuvlZjHZjwJ/ybufK6K3Nbgvsl2FBYG8mR
	 nFWYGRGD6bnrw3rlf0Kbca7SKIlRmdohtoEUUGAaX1mIuRO5I+AAotZyXJLZHLC2vD
	 Ti1K4YyAkuXog==
Message-ID: <sashiko-outbox-268332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] i2c: rtl9300: add support for RTL9330 family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonas Jelonek" <jonas@jonasjelonek.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214103439.870334-6-jonas@jonasjelonek.de>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
 <20261214103439.870334-6-jonas@jonasjelonek.de>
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
Date: Mon, 14 Dec 2026 10:49:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: rtl9300: missing MFD_SYSCON and REGMAP Kconfig
  dependency
--

commit d6ee4893a97be24ff12e544513c64dd8bc23f098
Author: Jonas Jelonek <jonas@jonasjelonek.de>

i2c: rtl9300: add support for RTL9330 family

This commit adds support for the RTL9330 I2C controller family to the
rtl9300 I2C driver, including direct-bus adapter registration and
enabling builds on ARCH_REALTEK.

> diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
> index 1bebffc7d1b8b..5cc5a42253a45 100644
> --- a/drivers/i2c/busses/Kconfig
> +++ b/drivers/i2c/busses/Kconfig
> @@ -1125,10 +1125,10 @@ config I2C_RK3X
> =20
>  config I2C_RTL9300
>  	tristate "Realtek RTL9300 I2C controller"
> -	depends on MACH_REALTEK_RTL || COMPILE_TEST
> +	depends on MACH_REALTEK_RTL || ARCH_REALTEK || COMPILE_TEST

[Severity: Medium]
Should I2C_RTL9300 select MFD_SYSCON?

ARCH_REALTEK does not select REGMAP or MFD_SYSCON.  When CONFIG_REGMAP is
disabled, i2c-rtl9300.c fails to compile because struct reg_field,
REG_FIELD(), devm_regmap_field_bulk_alloc(), and regmap_field_read() have
no !CONFIG_REGMAP stubs.

Even if another driver enables CONFIG_REGMAP, rtl9300_i2c_probe() calls
syscon_node_to_regmap(), which always returns -ENOTSUPP without
CONFIG_MFD_SYSCON.  Selecting MFD_SYSCON pulls in REGMAP_MMIO and REGMAP,
fixing both the build and probe failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103439.8703=
34-1-jonas@jonasjelonek.de?part=3D5
