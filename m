Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974392;
	b=Rwlxbzj00CbkoSIB/wMx38HbahnKqK1V5197rTcoFGgZ0zVmy4LtAQI/z+nrc+qhliF2
	 UAeHJyWKXOSOOdSxZuquIN7LLAuC4Rhp+fWSEPFAV+GlRRgB6VsYgPmcORYwKFKl90BHR
	 bwNEAQ/xPbzj05svCeDY3KacJwJRKfNZRHvfoZVvzKp1r27bJBoHI1bgQZQVM2Y3GP5fP
	 TzvoCDBNGJc0sfOIvVOuNVaOO/40vIUx9Q3FszE0G4u+/obwV4FvvBeQ8hMX6pNRW2tMu
	 ZI/eIxz7yT9+t9aD4rQ8sB/3Bfloc8NoAJfwshe2sRmehgjBfMdUGyVHYAIRqkZJNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kFydNt/QPROFu/Skbm1W6VK+ZgLiK1Qet3MA+qEYPOM=;
	b=5MCa3G+lYxtcxNaX7HhV8fv57HUI7IGwgXNE1rC1GgnqG6r9vAY5Xn4AlOw8KReXgyfe
	 459TEJNaRQkWTZgb4/xZo8deqAf9tz2YUToyCHkibZ3xajxO/AkpCyqjPEcZdBFtI0Wle
	 PSlNJF7akVazGnGyajmcWzxtXHtFPUMYT6WcvGIXoyy/syKvWS9HeBBWx8Y0KTc0blfTZ
	 JprD0sSbDWAeW/ctt/DQgNyZqUjmQXnxynwD1axbdPuddnWlek6yZZNB0P6meFq9ej/Lv
	 sKYXTbWtMvxWMYKWQi+yaBwpXBeVcP6k0BvE1wvO/M+EjINMaIGBDMBdQq1j19WOvbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmuRrfkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7A5606A31A;
	Tue, 22 Dec 2026 21:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmuRrfkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F0AC1F000D9;
	Tue, 22 Dec 2026 21:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974391;
	bh=kFydNt/QPROFu/Skbm1W6VK+ZgLiK1Qet3MA+qEYPOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mmuRrfkKJSkS7AlZpO8By27KgJUDhm6jhH7hItW/q3FHvh1Tn3qIakVQZf8h1lk+5
	 05mWrWXxompoWe+RzFqe3PhB5D3xjoFhMZ3XpgQpBlnC7XpTDb9UXF9noGmaF0mRJk
	 D3Cwyvv8GF+ZfHqIIO6irJVMAJ568UxZ52Mu5Thk4uz9ucI1re3KHIOxGcvp/c30e/
	 VZ4p/aBURIhNcYEbB0uNXiRmhc9q9neTsfWZhUu/LXhYxH28GnBsmd0jtSkupMxCEH
	 Yg7gdkExOdbfAjbD33yw6cbo5vqtRcuSJvy50hruF8sMcN9z5PtU30PGcaqU5Jax8h
	 4bCDWQo1aweGw==
Message-ID: <sashiko-outbox-285033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/10] media: qcom: camss: Fix data-lane check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-msm8952-camss-support-v2-5-840b98d8183a@mainlining.org>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
 <20261223-msm8952-camss-support-v2-5-840b98d8183a@mainlining.org>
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
Date: Tue, 22 Dec 2026 21:19:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: qcom: camss: camss_parse_endpoint_node() allows lane 1
  and 5 lanes
--

commit 87ed2116d71da801d649a05fd58725487bfb4304
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

media: qcom: camss: Fix data-lane check

This commit relaxes the data-lane upper-bound check in
camss_parse_endpoint_node() to accept physical lane 4 on legacy 2-phase
CSIPHY hardware.

> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada15a0..72355d94d9520 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c

[ ... ]

> @@ -5290,7 +5291,7 @@ static int camss_parse_endpoint_node(struct device =
*dev,
>  	for (i =3D 0; i < lncfg->num_data; i++) {
>  		u8 lane =3D mipi_csi2->data_lanes[i];
> =20
> -		if (lane < lane_base || lane - lane_base >=3D MSM_CSIPHY_MAX_DATA_LANE=
) {
> +		if (lane < lane_base || lane - lane_base >=3D MSM_CSIPHY_MAX_DATA_LANE=
 + is_2ph) {
>  			dev_err(dev, "invalid data-lane %u\n", lane);
>  			return -EINVAL;
>  		}

[Severity: Medium]
Can this accept physical lane 1 as a data lane and allow 5 data lanes on
legacy 2-phase CSIPHY?

On 2-phase CSIPHY, lane 1 is hardcoded as the clock lane
(CAMSS_CSI_PHY_LN_CLK), leaving only physical data lanes 0, 2, 3, and 4.
Accepting 0..4 lets a DT with data-lanes =3D <1 2 3 4> pass probe, causing
csiphy_lanes_enable() to program lane 1 twice as both clock and data.

Because lncfg->num_data is not checked against MSM_CSIPHY_MAX_DATA_LANE, a
5-lane endpoint (data-lanes =3D <0 1 2 3 4>) also passes probe.  In
csid_configure_stream(), (phy->lane_cnt - 1) then overflows the 2-bit lane
count in CAMSS_CSID_CORE_CTRL_0 and the 5th lane nibble overflows [23:20].

Validating lncfg->num_data against MSM_CSIPHY_MAX_DATA_LANE before
allocating lncfg->data and rejecting lane =3D=3D 1 when is_2ph is true would
prevent both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8952-ca=
mss-support-v2-0-840b98d8183a@mainlining.org?part=3D5
