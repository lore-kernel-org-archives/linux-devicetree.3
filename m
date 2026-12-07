Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620731;
	b=NAaXIqwi4ltiWlsOoolYgpxKAdQr69TwZKfxnB+qQlJVK9zxznWf0uFIjwj/4OFuuY1X
	 3j+LnU5BwZ8k1/14pX6S6bpzFvtjl3YvdxBnVwVPFfc21H09go3GE35T3uU/dYBknuqzM
	 M1aNBFf8C/cSxWYlYv/dAbAM9NBJQ3WWxxEX5KjlLkSlGNfb/ySRqCrj5y6VkzzMNaDg0
	 bhE6cotz+3OXbBQpVA3bhy9bEfT8HPfSojF4KrM736kN3L1mP8GGEV17dBRjc5a81JVhV
	 h3doGff9vGlb/aAdrfiFQE7pa0giTeceWx0hkrlZuFParLZWreXBIm4prgeHO+QJ7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZnmJy9KAd23rqoidl83XabMQkev7s+Y18qhERCb2LGo=;
	b=pmde9znDmxzJA6Zi0ttcn1uLVnh8njIPPHAufrSleSIq/yenLv/O+dyKE6rd1eNG0lKp
	 Mci2Tgzu+AiI0s0U09sgQYsQnGqdiKcWDHeSQjnYySji+V+mQ0CgGs02bLzgSbbSlXD6m
	 8Uz3qDouZ+zZuLh7X6K+wL78ZBBmNmMJTu9SiAPK4Dnc0TDzmUV5Z5QnweXKSocEwMymL
	 WtpR4v3bJFk3z/DfyOnrGNYeOrbovikzo402gdyJPu+x5zHjXAqayjRABkw+efM12r4bY
	 vBNj7zC7CboCtjTNnSJZsK0gINU51Y3XYQQL2yjNgoypkF1iH4Msyc/9REKnIGQs6kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWaNuAx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1063D606A685
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWaNuAx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C50F1F00A10;
	Mon,  7 Dec 2026 05:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620730;
	bh=ZnmJy9KAd23rqoidl83XabMQkev7s+Y18qhERCb2LGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWaNuAx1UaQk0Wmnuks3oyKOWLMMmYoBhk3X53Q+Ws+Yy7c6YlSNPhSUZabgByf97
	 yZ+ItmbVyJXLJUXTXmqlHxRPiTbb+DdBNB6ksqgF6iwWGdxlIoQfqaXZDU9iZy8hbn
	 fr912sPxnwr4Et2hO0Wl6wSgnMrbE14xwRu1aC2OruDQu5vjq9cMW/+rt0jDcTTVYV
	 sYjCSbj2jtqq4bK7jldCWVU4z9heOgwDJ3L3SUZdUuV/DApZPefJNiOQeFVXQf5EkR
	 1FFFilMXOjDJSJEDzrtq7HToXmBRGkxgP3GnOFTaFAMZPxEFFiqOXQTETHRJeia2in
	 kLmD3SuQpCDfg==
Message-ID: <sashiko-outbox-253340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:18:49 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/hdmi: leak OPP vote on error in
  msm_hdmi_clk_prepare()
- [Medium] drm/msm/hdmi: ignored dev_pm_opp_set_rate() error in
  msm_hdmi_clk_prepare()
- [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
  atomic_post_disable()
--

commit 9449dbb5b148ba1908675275afe1569fadbaf3aa
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

drm/msm/hdmi: Add support for PM OPP table

This commit wires up PM OPP table support for the MSM HDMI driver using
the "extp" clock, replacing clk_set_rate() with dev_pm_opp_set_rate() in
msm_hdmi_clk_prepare() and dropping the OPP vote in
msm_hdmi_clk_unprepare().

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm=
/hdmi/hdmi_bridge.c
> index 760d4721b2015..655ca0598eea9 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c

[ ... ]

> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bri=
dge)
> =20
>  	if (hdmi->extp_clk) {
>  		DBG("pixclock: %lu", hdmi->pixclock);
> -		ret =3D clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
> +
> +		ret =3D dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);

[Severity: Medium]
Should msm_hdmi_clk_prepare() return ret here instead of falling through
when dev_pm_opp_set_rate() fails?

If OPP lookup or required-opps scaling fails, ret is overwritten by
clk_prepare_enable() and msm_hdmi_bridge_atomic_pre_enable() proceeds to
power up the HDMI PHY and enable HDMI TX without the required domain
voltage corner or pixel clock rate.

> =20
>  		ret =3D clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {

[Severity: Medium]
Does the error path for clk_prepare_enable() leak the OPP vote set by
dev_pm_opp_set_rate()?

When clk_prepare_enable() fails, msm_hdmi_clk_prepare() returns without
calling dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL), and the
err_clk_prepare path in msm_hdmi_bridge_atomic_pre_enable() does not call
msm_hdmi_clk_unprepare().

Because HPD holds a runtime PM reference (and genpd restores cached
performance states on runtime resume anyway), the shared domain rail stays
pinned at an elevated voltage corner while HDMI is off.

> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *=
bridge)
>  	struct hdmi_bridge *hdmi_bridge =3D to_hdmi_bridge(bridge);
>  	struct hdmi *hdmi =3D hdmi_bridge->hdmi;
> =20
> -	if (hdmi->extp_clk)
> +	if (hdmi->extp_clk) {
>  		clk_disable_unprepare(hdmi->extp_clk);
> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
> +	}
>  }

[Severity: Medium]
Can this trigger an unbalanced clk_disable_unprepare() on hdmi->extp_clk?

msm_hdmi_bridge_atomic_post_disable() calls msm_hdmi_clk_unprepare()
outside its if (hdmi->power_on) check:

drivers/gpu/drm/msm/hdmi/hdmi_bridge.c:msm_hdmi_bridge_atomic_post_disable(=
) {
    ...
	msm_hdmi_phy_powerdown(phy);
	msm_hdmi_clk_unprepare(bridge);
	msm_hdmi_phy_deinit(phy);

	if (hdmi->power_on) {
    ...
}

If msm_hdmi_bridge_atomic_pre_enable() fails before enabling extp_clk
(for instance in msm_hdmi_power_on() or msm_hdmi_clk_prepare()), DRM still
treats the bridge as enabled and later runs atomic_post_disable(), causing
a clock enable/prepare count underflow warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D4
