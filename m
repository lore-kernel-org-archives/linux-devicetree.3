Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678329;
	b=FBjbomflz+Np81wv1B5qYiL43ArwDLf1bKmD1reunj+5q9Au+9kMDb3H2SPFwGhG1uQN
	 S+n0Rr7Zsaxuf/rt7wrn9Aou1059vFEpMgQnk6+rn1Gizff0BRk2GvSSuIogSIuGGH+8W
	 JTH2p58CYDeEVG4TBXUktOgicpKa7HBDQfvkgsepNjlxS8uxWMH1efBVD3QV+pQw1pJZN
	 94KulZDEg8mbtJl+61RFNLG3CNRZ+XXtuPBKAAUSR/lPisRk1fMX2WSvMHudnXrqJzpsc
	 4HADqnJ1UoifdjldKYlO9uscdJjuBpsS8akDVyaE67IG/qxtWYYwdhZqXmuPgDkc/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FChDQwr9k4Kv4/+7XsaoCk70ubY4vo2g/Fnwa+SDmdo=;
	b=Rv6QLPok6+jBGmTvT7KSvpfaHBIEg03PIy3EgB2ccH/YCXw6PkfXhXsTNMKXQbd326ZH
	 CuudlI1XKOCiCgdLwiWsx0ASdAqVlBuMisuaLOgAwH4QVuAAJyiseY+HOD5qzxrdhBA5/
	 lcypKMO/TZvmY49khkXnZVyXD6LAdyaGR1MT4Atdl2S6Ms96xuPcmuhQ+O0fpdkbteVBU
	 gPpu7sgqmsfYHhvdqBs1cMMzYomQYSWg6LJ3c/3P7gq7KOE7KQ8HDMlIXtT+U/X3PNYMS
	 AvUXA5z4w9WmtrD1Fc9LL8sVEfGDSH1kiSKrfnhlrRsKyeFPgudVPRtpU4h92xxqncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnz2sDoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E803606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnz2sDoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04CA1F000D9;
	Sat, 19 Dec 2026 11:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678329;
	bh=FChDQwr9k4Kv4/+7XsaoCk70ubY4vo2g/Fnwa+SDmdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dnz2sDoqbUaeYiRkUd6nuk+Xqbg0V3vebU+HyuXqrqVVYdzmMrxuXyQ6foZpBxDQQ
	 +WzFz6NwLH941gx1OLguRmeK3AuEbdeQD3A0ic2Rv0sWcr3v4PrYa9qNdXq7LRkVfO
	 jYUMF/NodAPW0HfE6l8uTGrtXOintrz/DoNWA17TghCrc08QxlhX3Y78bDhKGGHUHi
	 chKOVi7JY7/QYsO1JfgU5ic3HxBFcw7AAUGT2RYVKSWhX8mrOs8nO/vRNySCryXr7Z
	 n0KN8ha6d0DrOkSkFpqjnP5KVOEkNXeZKYBA5ZCL9OgDZ4k/o7ADuRUrT2hmNMn8SN
	 2UVSf3mj0CngQ==
Message-ID: <sashiko-outbox-279371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 9/9] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S29yeSBNYWluY2VudCAoQWRkU2VjdXJlKQ==?= <kory.maincent@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-feat_tps23861-v4-9-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
 <20261218-feat_tps23861-v4-9-932bd38b723d@bootlin.com>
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
Date: Sat, 19 Dec 2026 11:05:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: pse-pd: tps23881: missing 5us reset hold delay in
  tps23881_reset_assert()
- [Medium] net: pse-pd: tps23881: regulators enabled before reset GPIO
  acquisition
--

commit 3eca26c2a4fdc89b50a46e00423d1644e69441a7
Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit enables the vdd and vpwr regulators during tps23881_i2c_probe()
and moves the 50ms initialization delay outside the reset-GPIO block so it
always runs after power-up.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 1b868e9aa3be3..de78cca508772 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c

[ ... ]

> @@ -1469,6 +1471,12 @@ static int tps23881_i2c_probe(struct i2c_client *c=
lient)
>  	if (!priv)
>  		return -ENOMEM;
> =20
> +	ret =3D devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
> +					     regulators);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to enable regulators\n");
> +
>  	reset =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
>  	if (IS_ERR(reset))
>  		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get rese=
t GPIO\n");

[Severity: Medium]
Does enabling the regulators before acquiring the reset GPIO allow the
reset line to float before vdd and vpwr are powered off on unbind?

Because devres unwinds in reverse order, teardown runs
tps23881_reset_assert(), then devm_gpiod_release(), and only afterwards
devm_regulator_bulk_disable().

On GPIO controllers whose gc->free() reverts a released pin to input mode
(such as gpio_rcar_free()), an external pull-up on the active-low reset
pin can de-assert reset while power is still on, undermining commit
"net: pse-pd: tps23881: Add reset assert action on unregister".

At probe time, this also powers the chip before asserting reset and
power-cycles the supplies on -EPROBE_DEFER from devm_gpiod_get_optional().
Acquiring the reset GPIO before enabling the regulators, while keeping
reset de-assertion and devm_add_action_or_reset() after, avoids both.

[Severity: Medium]
Should tps23881_reset_assert() wait the 5us minimum reset pulse duration
before returning to devres teardown?

tps23881_i2c_probe() documents a 5us minimum reset pulse from the
TPS23880 datasheet, but tps23881_reset_assert() returns right after
gpiod_set_value_cansleep(reset, 1).

With devm_regulator_bulk_get_enable() now registered, fast MMIO GPIO and
regulator controllers can cut vdd and vpwr in under 5us before the chip
recognizes reset and disables active PIs.

Even with the probe order fixed above, waiting usleep_range(5, 10) in
tps23881_reset_assert() ensures the reset pulse completes before
devm_regulator_bulk_disable() removes power.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-feat_tps23=
861-v4-0-932bd38b723d@bootlin.com?part=3D9
