Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414651;
	b=sRijVYBlSSt6wfg5XsJMUfb2c28YpHGwDUCwJq0fpLKpl0mLGNDeMygiIMAVYPpNlLyS
	 qsC5DGzjvCn+vm025Smq4Uo0rQnCJNWumpieUSdwNWQ7UN/VPvBGlrgu17NtrrE36ibKQ
	 ycTz+EWmwQOTzU7VgWG4AFnQcHzSg0fDxnLHHUMV2ie2OpgvgITcdjXWMPOQq/gYcQnjF
	 aa2GxMM6p07sR2c35jcvRIeh84CWYbTSo3rR7gpNx/VX2fGjXpe0VFpssfeaO008FW0yL
	 hBFD9PlD1ZhzFJKyx5G+XVu8vSbbrm4NJxxAm6QrzjV7qHmvnThvWX5N4DlC5unxPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q1Yc6hLMqi+d0ut1lB7lA0ejDFej+siGa8uWChV6wR4=;
	b=nDLR10Tp746paq6NcBshV83/odPUnJ0hSCyZU3rxMEzXJXXeVCYyZAkD61ZBhfgH+Fyu
	 CvNesWW9MaJCeMx4TyWxW1jjSuOy0j/WgitcHUlLAzO8EcXzS8juV7rtr/0LT9SVcrU3j
	 9Cr/3tWkXCsPtqyLOtEfPrbBHP38cbiAEWQ3uLSIo07MrH9niS68vJOn3K4/265G4T6ui
	 nKecIfYzXbYVHS5Ddcx/X4QGAS0sm5Po50jUrGQXsDZPc3RAhCILgzqB8GrlaTNG0F1lH
	 HxsReYpeYIks22eGdyuvH34sVZTL5uPMt+D+pfL9Rpo0IkvS+A9D0qKeEc5JaHDsfuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqPObT1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A036606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqPObT1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BB41F00936;
	Wed, 16 Dec 2026 09:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414651;
	bh=Q1Yc6hLMqi+d0ut1lB7lA0ejDFej+siGa8uWChV6wR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SqPObT1mkgB388B6tBcJ9FnKjz35U1XLZcS/P82JJmpqayc/CdXyrqYnXOUJ/3su+
	 WJ6GYUzxBeEfAEcBiavieVHNP4V5jXVSYk1Nv+k+EZiiGQ6LFQyNx+BzYq0Bh2Zh7X
	 vkb1l6CYr3BAyFXXPLB61tMCmYDYrGDuarqD7UMMu2zaSoCSrm6LcOEUPCGZM5ttv6
	 nunpahZV+c5Nm2YUn1cIWCmyeRykm6izpMUrrHUXX2l9WbovCtiLEmOjajQ7fqo5iJ
	 T/uM74SVvgG0V+6WUP1uGvbNzKfmpaBlA/2WlkrNv0pCgkZViXrIk9TzFa0SRnCHO0
	 3o2v7u/7JSRsw==
Message-ID: <sashiko-outbox-272670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S29yeSBNYWluY2VudCAoQWRkU2VjdXJlKQ==?= <kory.maincent@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
 <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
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
Date: Wed, 16 Dec 2026 09:50:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: pse-pd: unratelimited dev_err() in
  pse_pi_get_current_limit()
- [Low] net: pse-pd: commit message misnames functions with uA overflow
--

commit 171021a666b07987422f502f46b2f710dd060677
Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

net: pse-pd: Add a voltage check to avoid integer overflow

This patch defines MIN_PI_UV (44 V) and checks that the measured voltage
is at least MIN_PI_UV in pse_pi_get_current_limit(),
pse_pi_set_current_limit(), and pse_ethtool_set_pw_limit().

Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@ker=
nel.org/

> The calculation of uA in pse_pi_get/set_current_limit() can overflow an
> int if the power is at its maximum of 99900 mW and the voltage is below
> 46.5 mV.

[Severity: Low]
Should this refer to pse_pi_get_current_limit() and
pse_ethtool_set_pw_limit() instead?

pse_pi_set_current_limit() computes mW from max_uA and uV, so a low
voltage reduces mW rather than overflowing an int.
pse_ethtool_set_pw_limit() computes uA from pw_limit and uV and is also
updated by this patch.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..515a0e0026cb9 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator=
_dev *rdev)
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret =3D -ERANGE;
> +		goto out;
> +	}
>  	uV =3D ret;
> =20
>  	tmp_64 =3D mW;

[Severity: Medium]
Can this unratelimited dev_err() let an unprivileged user flood the
kernel log?

Because pse_pi_ops sets .get_current_limit, the regulator core exposes
the world-readable /sys/class/regulator/regulator.N/microamps attribute
(microamps_show() -> _regulator_get_current_limit() ->
pse_pi_get_current_limit()).

Reading it in a loop while the measured voltage is below MIN_PI_UV (for
example with an unpowered PoE rail) continuously logs errors.  Using
dev_err_ratelimited() or dev_dbg() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat_tps23=
861-v3-0-a6c9edeaf9e8@bootlin.com?part=3D2
