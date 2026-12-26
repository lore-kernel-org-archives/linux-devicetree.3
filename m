Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314348;
	b=4uLv8XecBEigWgBLl3ReGXl0wLFWpGnwP9iSSZ9kmMxJfZVhe0YHB2QT2EWck2IMS3td
	 /oep8FVsXMlx9Qs60VyIreFWxMIzZW20fdqTIxhbEAXAP3kbjwrGwdDbMfwkZxihyhEJ6
	 1PnvQZ0YA5wOfUiUrPAodT1O3W662CQkdfenruwCFiXupZ8NzxeIGMWab6z4XCBzxpapS
	 fqIPcWoXCnHhYSywp+JU7dhonXiHlh/W6FXPa/6CRJrhzWpYQP6tk+fRdcdTy2LhSJicl
	 JXO07xe1k93dTz2s7Dp/FbSnwTLAow6d84zwpJ5jrJ0Zn7jXQRNAiJoaeNGXT3WSr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hf6kRif7MmoiePQzRG7bkrGIJRY5X3OdOKNTNEyfSBQ=;
	b=PQaEmB4tZfjw+Mr39WAwgBE3r1bm2t2MrF8ASPaRRgCcMuaXKlVeK+B06nmzLX9sfq5o
	 1WEJkynFfv0rrpreLfocxUSLunh5NLjoHwcneCffOS4GbABz7BYeiI827QRWLEAAfSKNQ
	 xwVCTDQbVwO7iHkyuzlyErX9q84tr0c1tESgT+9dGK624DJ9n6CH6oqFp3Wc6AiOUi44q
	 mgVfSzp+wNqN1sYn3aZAvqx/tH77wDEkCoUrz2HiU5NjMWLeipOgYBtqCIoJOFntroigU
	 7Gp2wswmDn/MS3BZk66TfgF678GWx8Zt2UwgFgpgygKFUfrHIOn0Ga5Lg8G4vY3w7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBYNChKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E0D606A31A;
	Sat, 26 Dec 2026 19:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBYNChKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6C11F000D9;
	Sat, 26 Dec 2026 19:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314348;
	bh=hf6kRif7MmoiePQzRG7bkrGIJRY5X3OdOKNTNEyfSBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hBYNChKXQSgNhm7YGrURAJSgXy2wb5+yrsH3SlOq/oGHi+2DIzgv7chDNsF+clp7p
	 C+j5wTesQOs3x090FavE7J9cHRnd2Kih7zyvEinmKjNygnoczzFAmgn+pKW4M5qien
	 /ggMMMs8PKrXefd8MY7F6wisQGyIFScOoVlQrZeXaE2hq6EHHUp7pNrqQNVzl1+g1l
	 0G9AK6sqGMw7vxPoQhieA5lb6csm4EZfSaUaud462Kd4Cv8SwPYvETHMRSb2tHdfWS
	 9kzh8AmMd0uf6J1ZTb2WyNu3ahS7f7kKrIFj5bjLmy8I1esgWSeU7xel6kRyRx9/AV
	 8pNM3NoPVKzrw==
Message-ID: <sashiko-outbox-289214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/5] mmc: sdhci-msm: Add Device tree parsing logic
 for DLL settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sdhci_dll_presets-v7-3-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-3-d1dce62f3ddd@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 19:45:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: sdhci-msm: subobject OOB write in
  sdhci_msm_dt_parse_dll_info()
--

commit 92524f029253e1dcdb281286a352a9f6fb474056
Author: Sachin Gupta <quic_sachgupt@quicinc.com>

mmc: sdhci-msm: Add Device tree parsing logic for DLL settings

This commit adds Device Tree parsing for the optional qcom,dll-presets
property during probe, storing ten u32 register values across
msm_host->dll[2] and marking the host as using the artanis DLL.

> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 364786d95661a..3e7bca2635169 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c

[ ... ]

> @@ -2654,6 +2665,23 @@ static int sdhci_msm_gcc_reset(struct device *dev,=
 struct sdhci_host *host)
>  	return ret;
>  }
> =20
> +#define DLL_SIZE 10
> +static int sdhci_msm_dt_parse_dll_info(struct device *dev, struct sdhci_=
msm_host *msm_host)
> +{
> +	u32 *dll_table =3D &msm_host->dll[0].dll_config;
> +	int ret;
> +
> +	msm_host->artanis_dll =3D false;
> +
> +	ret =3D of_property_read_variable_u32_array(dev->of_node,
> +						  "qcom,dll-presets",
> +						  dll_table, DLL_SIZE, DLL_SIZE);
> +	if (ret =3D=3D DLL_SIZE)
> +		msm_host->artanis_dll =3D true;
> +
> +	return ret;
> +}

[Severity: Low]
Can passing &msm_host->dll[0].dll_config as a 10-element u32 destination
array to of_property_read_variable_u32_array() cause subobject out-of-bounds
issues?

dll_table points to a single 4-byte field, so writing 10 u32 values steps
past dll_config into the rest of msm_host->dll[0] and across into
msm_host->dll[1].  That violates C subobject bounds rules, risking
-Warray-bounds warnings, UBSAN reports, or miscompilation under LTO.

It also relies on struct sdhci_msm_dll having no padding and matching
DLL_SIZE without any compile-time check, so a future field change could
silently corrupt adjacent sdhci_msm_host fields.  Reading into a local u32
array and assigning each struct member explicitly would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sdhci_dll_=
presets-v7-0-d1dce62f3ddd@oss.qualcomm.com?part=3D3
