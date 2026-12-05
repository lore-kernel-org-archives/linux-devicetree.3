Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439556;
	b=pJAH2eWZHg8iywg/ICD3Cpm6HsSfnpGhAQjD02rYAttjvRnSP1XPg2bAnJFMfs3o1ARB
	 gumu5VBVHxeZsScIMLe628F6Djcj7u4UuUC66Rfe+C/VOlvic6uQ1Qtdn0QNnVWYespyt
	 B/Nqxnd5UUTWHrXBNEetUcQ3G4/13673/zVKEBs8tMUdw3GoaS42L16IvTv1vW6TUKIKR
	 EG0JLUZjt42V3TdVOVpKLSLDp0DlCNzHKK9FlxM6aEunF1Fa/pZqkMgkcOGvFhUNErT4Y
	 yNXmhkwlOgtTGADChrxuOxgwbkUOKgf9KUC8uuNhn11MSm3HGPBJYsTHylKYKvuf6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cdJPNpVIKKLeXR8xZ5sIqLWt7ncmIqPpimYnPremveY=;
	b=QXTtiU3NXQpVomfYva6+CCB+e7VENRfQjwNacpWOVus/Rhxsc34nhYsnsNjfYGT8SEc/
	 QjAXyTfmlp2SVYeCE76xlhHJMkoM61E6vrGFuoL4m+2LHXKwGmE659qIeJH379yFcdujd
	 +GwoamSbPWx+ZsMKz39nN1aKyDhEw+zFqE9M97GCxzl06tyvJe/oc5/AhUDDbzbKLZAfV
	 vOvXgv9uVHdIkm+DsIbgnpEpyUNrShy0f4YjVqbZ7oT7ssfuopHXfCHGS5naswatqxkjg
	 xCXmRIMAr+Od2JuyWxEinBMgRxvA1kTjcwAXaWIasVzM+DmD87U4IDBlXBE0jVLB4jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhRYPgSU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6ED606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 02:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhRYPgSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C311F0092B;
	Sat,  5 Dec 2026 02:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439555;
	bh=cdJPNpVIKKLeXR8xZ5sIqLWt7ncmIqPpimYnPremveY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BhRYPgSU4zCK4vXFH+ko3W1ub6WdNNvAc1wAw08LsRSp0wfY+GL0JVyIusH3T+NdV
	 gKqqNc1wDDySy35cdSOszODg6eQDwce7qNEnFlNC6zvLDqdA23ez6sapYZKw4WuW9D
	 fpfOP4ABzs0rUgbPiCsP5IPMIIaMbwi/wS2bUY7IKTtCtpTZ43DiB0gOKO7WjNMEXx
	 +zAUyN9AY+U77U3FZrAWlv4FqcmAZWfiLKgSos2/DvU/JxYZOX9vDqo6hFt7OOfsy1
	 m323dez0JXgypoInWNZUyFc+toP0Bt3OEvUcR3Av2Zsp4vgcpNgwCyYVDbH7BQP/uz
	 dM912a5opNpwA==
Message-ID: <sashiko-outbox-250959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mmc: sdhci-msm: Add support for firmware-managed
 resource platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anjana Hari" <anjana.hari@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205023648.2984145-3-anjana.hari@oss.qualcomm.com>
References: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
 <20261205023648.2984145-3-anjana.hari@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 02:59:15 +0000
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
- [Medium] mmc: sdhci-msm: sdhci_msm_execute_tuning() leaks
  SDHCI_HS400_TUNING on error
--

commit ddd289740c8f9ecd498891abbc15a5d7a0b900b0
Author: Anjana Hari <anjana.hari@oss.qualcomm.com>

mmc: sdhci-msm: Add support for firmware-managed resource platforms

This commit adds support for firmware-managed Qualcomm platforms such as
Nord, where power and clock resources are controlled via SCMI power and
perf domains instead of direct GCC clock and regulator programming.

> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index aecd425bf0951..121f7e2fa0ee6 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c

[ ... ]

> @@ -1253,7 +1302,13 @@ static int sdhci_msm_execute_tuning(struct mmc_hos=
t *mmc, u32 opcode)
>  	 */
>  	if (host->flags & SDHCI_HS400_TUNING) {
>  		sdhci_msm_hc_select_mode(host);
> -		msm_set_clock_rate_for_bus_mode(host, ios.clock, ios.timing);
> +		if (msm_host->fw_managed) {
> +			rc =3D msm_fw_set_clock_rate_for_bus_mode(host, ios.clock);
> +			if (rc)
> +				return rc;
> +		} else {
> +			msm_set_clock_rate_for_bus_mode(host, ios.clock, ios.timing);
> +		}
>  		host->flags &=3D ~SDHCI_HS400_TUNING;
>  	}

[Severity: Medium]
Does returning rc here leak SDHCI_HS400_TUNING in host->flags and leave
CORE_VENDOR_SPEC configured for HS400 MCLK/2 mode?

Because sdhci_msm_execute_tuning() is the only place that clears
SDHCI_HS400_TUNING, an error from msm_fw_set_clock_rate_for_bus_mode() leav=
es
it latched.  Later clock updates then keep forcing msm_hc_select_hs400() and
a 2x multiplier in msm_get_clock_mult_for_bus_mode() for non-HS400 timings.

Clearing SDHCI_HS400_TUNING before returning (and deferring or reverting
sdhci_msm_hc_select_mode() on error) would avoid the leaked state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205023648.2984=
145-1-anjana.hari@oss.qualcomm.com?part=3D2
