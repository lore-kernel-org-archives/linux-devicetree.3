Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542809;
	b=4GxBd8OB5Y5I0ykscjurMyyorE/TLnQ8nVpN7KJvlUO6xsm2j0uGKsDfKQ4S1ovxvdao
	 YWog7jZpnHZVhAAgYQwrKabULZYpHoCoqMwovoaFR7uPV3d97jL6l+qXGfUBL57C8k2U2
	 azApcE2Egltcdk/vqPxce6i7bSM5K6IUIngClRQvEfWgsHRAwRQdyO8s63o6Hwo0Reavg
	 nWYu9kRlGaknzzKLvJavBeRj43wzwzlL35PuYFFYS4WehKb/26c4Nb9QETfBl958j7//U
	 x/ABqhQtcOQ9EM1GSoxGGRNPKNqZU5715Pt7V4y08XtXg84vLvXZHFRsIICtna3Bqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ucMzZtB/pZ3h3HvWm73owhke7X50cGsmkA26CMPUSvE=;
	b=1Jc8WVsOVGEmR4hQ3gOXcB37xF5axEH99iAmdXHNu4VxMw+YHPJ1eqJvzPCabGXMWDaO
	 U535kSs7NYVUI77b/P/1dPd2fy50GdgTY3blXy1I8AgP1S3S5AnDXIqUe6Rl8bNV9Qbbk
	 oSgwiXD1YiBbfy6xzziUgthE8FU0YVs1GqXA3ppj9LdP/r29afTOV5/MWOSPm3/gfKOEo
	 gNJmzQVTIrv30uhpuSVLtyTH+luggL/3/SeX0aJmDdj2slZNBAjr9SI/coCreWygbRAe7
	 Th/Wr94Z16vK5gjGRsnxbSO3YhHnz7PzS5cxOWAIVll61UpJUA1+NcP5JZiXC8sSEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgKqo6NJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D85606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgKqo6NJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10FA71F000D9;
	Tue, 29 Dec 2026 11:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798542809;
	bh=ucMzZtB/pZ3h3HvWm73owhke7X50cGsmkA26CMPUSvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HgKqo6NJfKFRqzAfHQXiI+4I0C7dQIFFA4mGK0jPBJDlVqgFeXbff/BfoeURZtZ9B
	 dGqyZPqj3Wkly86NtD5tQWO1kyn51VImV7Ufz23D5QurWhXlg3dHNIbhRoD+zf919h
	 SPckONWf3VdzAlxnkrUHt7s0XaPSlyX11Vl0FKJLRnVnMPiaj/nQzYZVPFfLtuwkzX
	 T6q9rK2zoNIvsvJHLYX0HrILnlkpuM9LIKUrZnxnQAzpaDy4oEiUasBcB1gcat8+WU
	 lKZHQLtpMdCzfpsqZQQl/zLNgmL692ilxwDAmeBH39lZHz2bpzPnwTF1Xsx38GPK1r
	 5ya9VcxiF88Bg==
Message-ID: <sashiko-outbox-291404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] i2c: rtl9300: prepare for multiple controllers
 per device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonas Jelonek" <jonas@jonasjelonek.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229110228.3051048-8-jonas@jonasjelonek.de>
References: <20261229110228.3051048-1-jonas@jonasjelonek.de>
 <20261229110228.3051048-8-jonas@jonasjelonek.de>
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
Date: Tue, 29 Dec 2026 11:13:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i2c: rtl9300: unchecked device_get_match_data() in
  rtl9300_i2c_probe()
--

commit 2c2517da72e1335a53043c18dd07b966b4d506ba
Author: Jonas Jelonek <jonas@jonasjelonek.de>

i2c: rtl9300: prepare for multiple controllers per device

This commit refactors the RTL9300 I2C driver to allocate controller and
channel storage dynamically with counted flexible arrays and to initialize
multiple controllers per device before registering adapters.

> diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rt=
l9300.c
> index d3ce58663644e..954f95681639e 100644
> --- a/drivers/i2c/busses/i2c-rtl9300.c
> +++ b/drivers/i2c/busses/i2c-rtl9300.c

[ ... ]

> @@ -523,33 +588,21 @@ static int rtl9300_i2c_probe(struct platform_device=
 *pdev)
>  	struct rtl9300_i2c *i2c;
>  	const struct rtl9300_i2c_drv_data *drv_data;
>  	struct rtl9300_i2c_ctrl *ctrl;
> -	struct reg_field fields[F_NUM_FIELDS];
> -	u32 scl_num, sda_num;
> +	u32 scl_num, bus_num;
>  	int ret, i =3D 0;
> =20
> -	i2c =3D devm_kzalloc_obj(dev, *i2c);
> +	drv_data =3D device_get_match_data(dev);
> +	i2c =3D devm_kzalloc_flex(dev, *i2c, ctrls, drv_data->num_ctrls);

[Severity: Low]
Can drv_data be NULL here?

If a non-matching platform device is bound via driver_override,
device_get_match_data() returns NULL and drv_data->num_ctrls causes a
NULL pointer dereference.  Moving this ahead of syscon_node_to_regmap()
exposes non-syscon devices that previously failed cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229110228.3051=
048-1-jonas@jonasjelonek.de?part=3D7
