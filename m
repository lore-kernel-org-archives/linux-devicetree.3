Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510424;
	b=E/KDlmjB25Xa+oxbxvSEA6H89TjcE/4/OyNqlDcgFCmLG5daaKzsy5wn1iw1co7N90gj
	 qDGXlo6z3atHeBg3UHgjG225glpMarJrnQgRUT0R6L2xIpJX/V+nx2kE9YctuSl2lsWwi
	 yeefr024iC0yG9dNGP3+pZz1DxpQIFPpGnIhpEi+Hk6hmUx5HnEopK7MHVFRwJ3CJBoEp
	 indRdRYeeEOx6Pc2OezeKac/w1hZJw/kkw0uIGToDM4NDadKbSUWnvqjjIzy3LbngQOCY
	 lHf8olk86XS8mFzdo6IiI36L5Mz+1qpxH6vcOPeKxI4uotp2wToal/nAUWTrw5mwgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S0+r088Hf+f4Blsk31+bHPgBwBMRFkEwMlqsQAy6zaI=;
	b=nTrBcDbyvUrAbho1+w5kwmNl2LbKtwqDU3UcVQXUD1LKJkHE8QDW+qV5YrkTk+uEi4gq
	 zKMdNCRhtK+N1bcd8s4TLkkUimx/aZEc02oFtOP7Rumct2Q7sREi3Z4K2zZnK3y+r1Svo
	 z3A30H9hjcFIDRvAuMp+q36T2VFZw60GRxZRYzcWAEPY/NE+J0i+KX18NidKnnAZCFhq/
	 iDGOn9h1bHd4g4PABK1+KOHY6pnlDU2M3yhrj7whSjTpzO9UtbXrH9n9uDc6uZmupri1U
	 0PMmH0R8s1vlSNT25emRGhhBAv4OP33V4W+om20KXJ95k/q0S9+wOVs308L1qITdZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUxei1o0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C30606A336
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUxei1o0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4591F01565;
	Thu, 17 Dec 2026 12:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510424;
	bh=S0+r088Hf+f4Blsk31+bHPgBwBMRFkEwMlqsQAy6zaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bUxei1o0zEs3NuSHpZFLaI6dS9OWbWy0zAKZmScM5jTVSywk9T2TLRl5SmLToQf5E
	 euGFxHIO6kLeTJ8eggSf46qY4AXnQyKZRwyWVqfAjOd1yHSiqr+gr+OvN2Fk518xIg
	 M+nPINLPU4SqygQJNLqOXviCn6ZbTwbHLSv+cCOWNGCIrCbUOWKNLNyUPlXlrfXgcB
	 BP3YRdu4/6BrbJJbSyihtgzm0gpLOD/zZtjlsd7cGc4Bb0cZezMBx8XhPk4UqT89ib
	 ef+fzDHFLW5Hvt73l3500USZzSpuXbiy/NoK6wje+0Bg+xisnbDSOMpPlAAq7JmETG
	 SbSropT+c/8JQ==
Message-ID: <sashiko-outbox-275211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] arm64: defconfig: Enable Qualcomm TSC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-5-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-5-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ptp: qcom: missing ahb_clk unwind on error in
  qcom_tsc_enable_clocks()
--

commit 8bbb24123f5b09e14423d68ffd9a19fdb59d7f31
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

arm64: defconfig: Enable Qualcomm TSC driver

This commit enables CONFIG_PTP_QCOM_TSC as a module in the arm64 defconfig.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index b1d57aa26cff1..28a9dfde1a685 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -691,6 +691,7 @@ CONFIG_SPI_SPIDEV=3Dm
>  CONFIG_SPMI=3Dy
>  CONFIG_SPMI_APPLE=3Dm
>  CONFIG_SPMI_MTK_PMIF=3Dm
> +CONFIG_PTP_QCOM_TSC=3Dm
>  CONFIG_PINCTRL_APPLE_GPIO=3Dm
>  CONFIG_PINCTRL_DA9062=3Dm
>  CONFIG_PINCTRL_MAX77620=3Dy

[Severity: Medium]
In commit "ptp: qcom: Add PTP driver for the Qualcomm TSC hardware", does
qcom_tsc_enable_clocks() leak tsc->ahb_clk and its devres action when
enabling tsc->cntr_clk fails?

drivers/ptp/ptp_qcom_tsc.c:qcom_tsc_enable_clocks() {
    ...
	ret =3D clk_prepare_enable(tsc->ahb_clk);
	if (ret)
		return ret;

	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->ahb_=
clk);
	if (ret)
		return ret;

	ret =3D clk_prepare_enable(tsc->cntr_clk);
	if (ret)
		return ret;

	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->cntr=
_clk);
	if (ret)
		return ret;

	tsc->clocks_enabled =3D true;
    ...
}

Because qcom_tsc_enable_clocks() runs from the runtime PTP callback
qcom_tsc_settime() rather than probe(), devres does not unwind on error.
Returning early leaves tsc->ahb_clk enabled while tsc->clocks_enabled stays
false.

Each later qcom_tsc_settime() retry then re-enables tsc->ahb_clk and adds
another devres action to tsc->dev until unbind.  Calling
devm_release_action(tsc->dev, qcom_tsc_clk_disable, tsc->ahb_clk) on the
error path would unwind it cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D5
