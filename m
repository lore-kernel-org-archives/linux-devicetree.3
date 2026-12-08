Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735411;
	b=CNNNbLpbBKDbPQhfW9BZdXqCgNdVuVX1mk17MBY8dWn5vYlVcbGp5qWBpGUttZgQLIsE
	 ArTM/9Lj5mvComh8RRuq23ILVtZDVlGrwj58CEc87w5HdoGxNoDu7W51xqoWQ7xGPg9EZ
	 5nSyyASdPdG5lvkO/rQjLo9IuLICvyBFlsQiGHoV+rAWM3fkx/vPdQLUfrAfKzKgcxrSg
	 Lx7HgyFYR73Tt3noimGnXq6XsKBIOTVws1Cf0IqkMiMLkvc4NxQWczAbis9ANYUkVYhOk
	 tgBPOV0QbamWtHkGHEWQthVL7ANqKih+nVIzcAjv1ChKSEARdC26PeUoinTAf62xYaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eo/LYOUlg6JjeR1B9yby/58d+W5wHFmfP0nA7X5SfxM=;
	b=ea4hnBtfJKdcaNL4Yt9qBnLpBMewGPfVdhrutVdFe6hJY/yQbjVa76X816gpFRMLWZN+
	 rmaMUa6FPG50qYx5RQEZpskpwB+Et1+m6nPgwpzmKK3CzLEgatKjHuLYsaxx4bBYTPz3U
	 LAAQh3PCRlnAZFUCi+MtfXS/4EoNC10J+hKilCgaqMP475TpvntM6NN7mqYeaYZMZPJ0b
	 eR1d3uXdlaHUy1xGC28V5f7YVQT+YB8lqQBDKvZfbGF9J8ArFx89yf+lp6nJOuscRD+84
	 0rVodBUH2XczafmqGaOwCCI142ODE3VExYO09YyLyHkbzctOsECyFNmdscyvhbj3+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5ZMV3nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9453A606A33B
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5ZMV3nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44ADB1F00A07;
	Tue,  8 Dec 2026 13:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735411;
	bh=eo/LYOUlg6JjeR1B9yby/58d+W5wHFmfP0nA7X5SfxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g5ZMV3nhpRqAZHOvxfHp/irO5DtH/r/7pmtwdjzp4tjMJorz2Rxm7aEzscgZ3VtPX
	 u5bxl87UO0JZOXuGMr3Ep7/IlGksBLtK2lUqchuhrKGnTUhImcsewD/CkPZxqHrnei
	 pbUhdNAxQGCr8H7Jol5px7qHRvGLHIOU2s2dw0/7Rqco+WX5h0vGGj7WGCD+nb9iAd
	 OLdtSJw+JFSUHmcRvNA/caS5j7dJHsE0h30DVJtuSG2+0FBP2UuKyiK54HRgijoEsw
	 Uy4tMvAyxDjwMmXAkksxgZWPPyh8jL9i+8c74az3i9NjIuHcDd4rLtBx2Vpzktu2Pr
	 kBCEC1aaCT73Q==
Message-ID: <sashiko-outbox-256589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 8/8] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S29yeSBNYWluY2VudCAoQWRkU2VjdXJlKQ==?= <kory.maincent@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-feat_tps23861-v2-8-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
 <20261207-feat_tps23861-v2-8-56cd36af4767@bootlin.com>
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
Date: Tue, 08 Dec 2026 13:10:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: pse-pd: tps23881: missing direct linux/regulator/consumer.h
  include
--

commit 241395e17ac8ce9421f00666769cad05b20f6cb7
Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit enables the vdd and vpwr regulators during probe in the
tps23881 driver and moves the 50ms post-reset sleep out of the reset
conditional block.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 8348545dc7ad0..be65bdf7b5467 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c

[ ... ]

> @@ -1462,6 +1463,12 @@ static int tps23881_i2c_probe(struct i2c_client *c=
lient)
>  	if (!priv)
>  		return -ENOMEM;
> =20
> +	ret =3D devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
> +					     regulators);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to enable regulators\n");

[Severity: Low]
Should drivers/net/pse-pd/tps23881.c include <linux/regulator/consumer.h>
directly for devm_regulator_bulk_get_enable()?  Right now it only compiles
via the transitive include chain linux/pse-pd/pse.h ->
linux/regulator/driver.h -> linux/regulator/consumer.h, so cleaning up the
regulator header include in pse.h would break the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-feat_tps23=
861-v2-0-56cd36af4767@bootlin.com?part=3D8
