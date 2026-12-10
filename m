Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924052;
	b=NoKYWZ+A6JShQO7E0QuPhMUNGoE2MoKvs6TTOmwMNRnDIYoC9sgKqFmwCFlP03SH1NHg
	 jtDyDaYtb4QSgFUh4HB+LwBk3FlwnfpcTJBi0/hAOYWCc1WDNZ85wWEkfdBxXh73gE6sp
	 6IWydFHVUmphp3q/ObEPlmf3wc19DFdH2H7INz0mL7hvbfvbHFNjiwkbHapIhyEVAHtFa
	 5KMMB2Cqkjyy4sHhnepYDOj+JGRjioOvGUYUhGHjWEiP8rfJJcgMSpStdM7rUn07wHlo5
	 W8ja4/Pfu3iWO0p7omtIXnDklm2MiXAu33XZ0FEZ/NE0HvZQXngK8FDg3brpw/O6esg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5eErOgl2/5hdiJefRWAAzy3naZFNdvOioH7S1wC4/lM=;
	b=AXfURNxW64J5v/Lb1iwN/PCuduJfqHMvRDEtuiob27GeazFDcnq2RVRG00/k8UrN7og/
	 EQ6v7VDLh6QcA1vYpjQa4czjfkWrG+WeBEyX85vVih3xmiq8JrMBp/l1rQHxeG3BZ9f4Y
	 4VGG4dD7loCUy5l5b1blcW8/cr5/yvjFbCzJHAS3ORBzKK4PWjhGp+zhn9bkeoqivkeLc
	 qhtdoDyvPWHx+dtrTSk90ADU42okKBQQwd282E16GlK56EeGcV6jMkmextFmmHakhrJ6e
	 gNQBp1iwAb8htPghAPQZ6kJYgLV15i61Fqh3scI6Cx4EkjOF/Zdrfy34z4NJiO2fBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI8pxFFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D12606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI8pxFFA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C337C1F00936;
	Thu, 10 Dec 2026 17:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924052;
	bh=5eErOgl2/5hdiJefRWAAzy3naZFNdvOioH7S1wC4/lM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hI8pxFFADaBOep2DnbmKxYvNKu5vmqKqtO/6bCtdLVuwAtpPbkAr4PYGuqkG2ZhN3
	 TNcXsLrG3X1mxkQ9aajpDEFEh2LCNfoywNdIWqV00ugHDiJF/tbypI7Q0cVxxsmbHo
	 EBc6g/4SYaW61P6syBd8VfsNKmZC9m67GXMmylRqXvGNKLfoznPJouiLfNyfyeFvr0
	 4hP+hKexDyE0GMYif1P8Gjrp3z1fkdJL77EtoQoF6TY4DFYS7ra3l8xV+6XAngn7CF
	 TxqnFt6knqtQOvUjN87bi2P6J146tpV2I1qsrfEfvYUvB0VfOPRN2BFJ4Dtaw7klVV
	 hFdaF5ASBTM1g==
Message-ID: <sashiko-outbox-261756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/21] phy: cadence-torrent: rework ref clock init
 and probe cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 17:34:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cadence-torrent: tp_ref_clk_init() truncates rate and omits
  name
--

commit ac05e894e0a2cd4e0dc088a35c81ab91e2096dc2
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rework ref clock init and probe cleanup

This commit factors reference clock setup into tp_ref_clk_init() and
tp_ref_clks_init(), defers enabling the ref clocks until after PHY subnode
parsing and APB reset deassertion, and simplifies probe cleanup and remove
reset ordering.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 62fc47e15de70..92f8c7ab55f14 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -2461,87 +2466,84 @@ static int tp_of_get_clk(struct tp_data *tp_data)
>  	return 0;
>  }
> =20
> -static int cdns_torrent_clk(struct tp_data *tp_data)
> +static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *cl=
k, const char *name,
> +			   enum cdns_torrent_ref_clk *p_ref_clk_rate)
>  {
> -	unsigned long ref_clk1_rate;
> -	unsigned long ref_clk_rate;
> +	struct device *dev =3D tp_data->dev;
> +	u32 ref_clk_rate;
>  	int ret;
> =20
> -	ret =3D clk_prepare_enable(tp_data->clk);
> +	ret =3D clk_prepare_enable(clk);
>  	if (ret) {
> -		dev_err(tp_data->dev, "Failed to prepare ref clock: %d\n", ret);
> +		dev_err(dev, "Failed to prepare %s ref clock: %d\n", name, ret);
>  		return ret;
>  	}
> =20
> -	ref_clk_rate =3D clk_get_rate(tp_data->clk);
> +	ref_clk_rate =3D clk_get_rate(clk);
>  	if (!ref_clk_rate) {
> -		dev_err(tp_data->dev, "Failed to get ref clock rate\n");
> +		dev_err(dev, "Failed to get %s ref clock rate\n", name);
>  		ret =3D -EINVAL;
>  		goto disable_clk;
>  	}
> =20
>  	switch (ref_clk_rate) {
>  	case REF_CLK_19_2MHZ:
> -		tp_data->ref_clk_rate =3D CLK_19_2_MHZ;
> +		*p_ref_clk_rate =3D CLK_19_2_MHZ;
>  		break;
>  	case REF_CLK_25MHZ:
> -		tp_data->ref_clk_rate =3D CLK_25_MHZ;
> +		*p_ref_clk_rate =3D CLK_25_MHZ;
>  		break;
>  	case REF_CLK_100MHZ:
> -		tp_data->ref_clk_rate =3D CLK_100_MHZ;
> +		*p_ref_clk_rate =3D CLK_100_MHZ;
>  		break;
>  	case REF_CLK_156_25MHZ:
> -		tp_data->ref_clk_rate =3D CLK_156_25_MHZ;
> +		*p_ref_clk_rate =3D CLK_156_25_MHZ;
>  		break;
>  	default:
> -		dev_err(tp_data->dev, "Invalid ref clock rate\n");
> +		dev_err(dev, "Invalid ref clock rate: %u Hz\n", ref_clk_rate);
>  		ret =3D -EINVAL;
>  		goto disable_clk;
>  	}

[Severity: Low]
Should ref_clk_rate remain unsigned long to match clk_get_rate()?  On 64-bit
platforms, narrowing it to u32 truncates any misconfigured rate >=3D 2^32 H=
z,
which could silently match a valid REF_CLK_* case or log a wrong frequency.

Also, the default branch omits name from the error message, losing the
distinction between the main and PLL1 reference clocks.  Using unsigned long
for ref_clk_rate and printing name with %lu Hz would address both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D13
