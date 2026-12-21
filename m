Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862895;
	b=xvljbT583d/ILWqoneXpCQ+zf5oSaWCI1gtxCUNYohokqydvBg8Iepnc33BHvxAdDtU6
	 PnzFP+c5m4gw6kJXdm4DY1QZW7cBc2q95B+d4X9dZ80IB/iRm3GxXzp+ia0iZg5CEHplF
	 cRleOjMOzVQSxKn/9gaEF8duqC9LzRe9VFAOFZaRPNQWglCw160zoUJ0K6b1jwEjDuck0
	 3VemwYuB8/K1V/EtLwcIgaZPv8atBJmum9khvJyymwKgDUsYli/UFUPd3NS95twVQ/DWN
	 kA7Cq81YohV+h4mUw79t/XGMchCI9++4grXI80G5zENPZpwH4tJ87OVgakUB7I725mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C8Y/S4gNJFxQdYy6VNLq4ASnU0uhRymI6jc75z1yv6k=;
	b=Xx296WHb5Fa2xkh6y0R7ssCWopd9HV0lFcpMcewmzyW5i17IrFOzIidbj6cg2e49ewHr
	 mxsn1oZak0O/ys5BBmNzPIF8AICkQ7T3J6+tTlsrlG82FnyoJRMI/oNLB4LWcMOY9BeP5
	 2lY4LtxFWc2m9iSlbKrkbHLPKWy6/pwVM0ai1EHmXB9IjPBzvkGnXnYw6H2vMw52YxtYk
	 8Rlbst3bh0sbeoMeTJu4NK+fT5Qw7hFBlmhUQc3bJbYyP/gDMkHCN+SqcNrNtxWu1i2oX
	 B5BhgFsTU/0kLs/ujL6snq5YlaUdyr6vI5mN+z7eOuBcAPm37Yzj9+SCjcDchVZOi4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCSKHpyL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD04606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCSKHpyL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378081F000D9;
	Mon, 21 Dec 2026 14:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862894;
	bh=C8Y/S4gNJFxQdYy6VNLq4ASnU0uhRymI6jc75z1yv6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JCSKHpyLIKvkFSAr8uBItRaYrbeLF4mjr7zNA3/rKUdMP3jvtpnNf6R2RzKU23N0M
	 FZJHmJg5JjCe5m7mmZInrABdFdI6n/S6rDLDhnTYmFeuFhYBGKtFykCWVX6OS6z20/
	 qsM61Mum6TmbASGqwqfOCQxCwKtnVl+hlwq1CIi5jxfu8znf/3a322nwFZvk5m+mCw
	 OvqBE89DhvKjB3KjsK+xXbXTrhv4rptLqCNNSwxr03/KpaFHSHjjma83vj7FxdtIu6
	 +3szKXCjcRAWlBNcZ6O19+0W2kRx/wHnWr2hnNWDa5V6x8l57kXevD/SXMRmjGTosH
	 Dc8ur3g+O4B6A==
Message-ID: <sashiko-outbox-281793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] drm/msm/hdmi: Add HDMI for Eliza SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-6-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-6-cc003c7f5175@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 14:21:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/msm/hdmi: early duplicate platform_set_drvdata() risks
  phy UAF
- [Medium] drm/msm/hdmi: admits >340 MHz HDMI 2.0 modes without
  scrambling/SCDC
- [Medium] drm/msm/hdmi: clk_round_rate() skipped when hdmi->power_on is
  false
- [Medium] drm/msm/hdmi: msm_hdmi_clk_reparent() ignores
  clk_set_parent() error
- [Low] drm/msm/hdmi: OPP ceiling checked before +1 Hz rounding and
  wrong clock field
--

commit db330dabee8c06232b35c31788bdb743015c5e27
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

drm/msm/hdmi: Add HDMI for Eliza SoC

This commit adds HDMI support for the Qualcomm Eliza SoC by adding INTF_11
to the DPU v12.4 catalog, wiring up the Eliza HDMI clocks and compatible
string, and adding an OPP-based TMDS clock rate validation path.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm=
/hdmi/hdmi_bridge.c
> index ac60afdad2e26..ee944b0b2ed81 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> @@ -14,6 +14,18 @@
>  #include "msm_kms.h"
>  #include "hdmi.h"
> =20
> +static void msm_hdmi_clk_reparent(struct hdmi *hdmi)
> +{
> +	int ret;
> +
> +	if (hdmi->pixel_src_clk && hdmi->pll_clk) {
> +		ret =3D clk_set_parent(hdmi->pixel_src_clk, hdmi->pll_clk);
> +		if (ret)
> +			DRM_DEV_ERROR(hdmi->dev->dev, "failed to set reparent pixel src clock=
 rate: %d\n",
> +				      ret);
> +	}
> +}
> +
>  static int msm_hdmi_power_on(struct drm_bridge *bridge)
>  {
>  	struct hdmi_bridge *hdmi_bridge =3D to_hdmi_bridge(bridge);
> @@ -29,7 +41,13 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bri=
dge)
>  	struct hdmi *hdmi =3D hdmi_bridge->hdmi;
>  	int ret;
> =20
> +	msm_hdmi_clk_reparent(hdmi);
>  	if (hdmi->extp_clk) {

[Severity: Medium]
Should msm_hdmi_clk_reparent() return the error from clk_set_parent() so
msm_hdmi_clk_prepare() can abort?

When clk_set_parent() fails, msm_hdmi_clk_prepare() still votes an OPP and
enables clocks while disp_cc_mdss_hdmi_pclk_clk_src stays on its default
P_BI_TCXO (19.2 MHz) parent, instead of letting
msm_hdmi_bridge_atomic_pre_enable() unwind cleanly.  Also, the error
message says "failed to set reparent pixel src clock rate" even though it
is reparenting rather than setting a rate.

[ ... ]

> @@ -467,21 +500,62 @@ static enum drm_mode_status msm_hdmi_bridge_tmds_ch=
ar_rate_valid(const struct dr

[ ... ]

> +	} else if (dev_pm_opp_get_opp_count(&hdmi->pdev->dev) <=3D 0) {
> +		if (hdmi->extp_clk)
> +			actual =3D clk_round_rate(hdmi->extp_clk, tmds_rate);
> +		else
> +			actual =3D tmds_rate;
> +
> +		if (actual !=3D tmds_rate)
> +			return MODE_CLOCK_RANGE;
> +		return MODE_OK;
> +	} else {
> +		struct dev_pm_opp *opp;
> +		unsigned long pclk_rate =3D tmds_rate;
> =20
> -	DBG("requested=3D%lld, actual=3D%ld", tmds_rate, actual);
> +		if (mode->clock > 600000)
> +			return MODE_CLOCK_HIGH;

[Severity: Medium]
Can this admit HDMI 2.0 modes above 340 MHz even though the driver has no
TMDS scrambling or SCDC support?

msm_hdmi_bridge_init() leaves bridge->supported_hdmi_ver and
bridge->max_tmds_char_rate at 0, which bypasses the scrambler callback
check in drmm_connector_hdmi_init().  With the 600 MHz cap here, a 4K@60Hz
sink will be driven with an unscrambled signal above 340 MHz and fail to
sync.  Setting bridge->supported_hdmi_ver to HDMI_VERSION_1_4 and
bridge->max_tmds_char_rate until scrambling and SCDC are implemented would
enforce the limit in the DRM core instead.

> +
> +		opp =3D dev_pm_opp_find_freq_ceil(&hdmi->pdev->dev, &pclk_rate);
> +		if (!IS_ERR(opp)) {
> +			dev_pm_opp_put(opp);
> +		} else if (PTR_ERR(opp) =3D=3D -ERANGE) {
> +			/*
> +			 * An empty table is created by devm_pm_opp_set_clkname() even
> +			 * if there is none. Thus find_freq_ceil will still return
> +			 * -ERANGE in such case.
> +			 */
> +			return MODE_CLOCK_RANGE;
> +		} else {
> +			return MODE_ERROR;
> +		}
> =20
> -	if (actual !=3D tmds_rate)
> -		return MODE_CLOCK_RANGE;
> +		/*
> +		 * Don't round rate when pixclock is not properly parented or
> +		 * PHY block is off, because it would return useless rate.
> +		 */
> +		scoped_guard(mutex, &hdmi->state_mutex) {
> +			if (hdmi->power_on && hdmi->extp_clk)
> +				actual =3D clk_round_rate(hdmi->extp_clk, tmds_rate);
> +			else
> +				actual =3D tmds_rate;
> +		}

[Severity: Medium]
Does skipping clk_round_rate() when hdmi->power_on is false make mode
validation depend on whether HDMI is already powered on?

During initial connector probing and the first atomic_check(),
hdmi->power_on is false, so this returns MODE_OK for any rate up to the
top OPP.  On Eliza, disp_cc_mdss_hdmi_pclk_clk_src uses
clk_pixel_determine_rate(), which rejects rates below ~5.53 MHz with
-EINVAL and rounds some intermediate rates by more than 1 Hz; those modes
then fail inside void-returning msm_hdmi_bridge_atomic_pre_enable() or
disappear once HDMI is enabled.

Also, the comment above about an empty OPP table returning -ERANGE
contradicts the dev_pm_opp_get_opp_count() <=3D 0 branch right before it.

> =20
> -	return 0;
> +		/* 174499999 Hz for 174500000 Hz is fine */
> +		if ((actual >=3D tmds_rate - 1) && (actual <=3D tmds_rate + 1))
> +			return MODE_OK;
> +
> +		return MODE_CLOCK_RANGE;
> +	}

[Severity: Low]
Can accepting actual up to tmds_rate + 1 here let a mode at the highest
OPP pass validation and then fail in msm_hdmi_clk_prepare()?

dev_pm_opp_find_freq_ceil() above checks the unrounded tmds_rate, whereas
dev_pm_opp_set_rate() calls clk_round_rate() first and looks up the OPP
for the rounded frequency, returning -ERANGE if it exceeds the top OPP by
1 Hz.

Separately, checking mode->clock > 600000 above tests the pixel clock in
kHz instead of tmds_rate in Hz, which diverges for DRM_MODE_FLAG_DBLCLK,
>8 bpc, or YCbCr 4:2:0 modes, and hardcodes an Eliza-specific ceiling in
the generic OPP path.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hd=
mi/hdmi_phy.c
> index 9a91151d7e4e6..416df0c11f0b4 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
> @@ -191,6 +191,7 @@ static int msm_hdmi_phy_probe(struct platform_device =
*pdev)
>  		return ret;
> =20
>  	pm_runtime_enable(&pdev->dev);
> +	platform_set_drvdata(pdev, phy);
> =20
>  	ret =3D msm_hdmi_phy_resource_enable(phy);
>  	if (ret)

[Severity: Medium]
Can publishing drvdata before msm_hdmi_phy_resource_enable() and
msm_hdmi_phy_pll_init() cause a use-after-free in msm_hdmi_get_phy()?

msm_hdmi_get_phy() reads platform_get_drvdata(phy_pdev) without taking
device_lock and treats any non-NULL pointer as proof that PHY probe
succeeded.  If probe fails after this line, drvdata is not cleared until
after devres_release_all() frees the devm-allocated struct hdmi_phy:

CPU0                                CPU1
msm_hdmi_phy_probe()
  platform_set_drvdata(pdev, phy)
  msm_hdmi_phy_pll_init() -> err
  return err
device_unbind_cleanup()
  devres_release_all()
    /* frees struct hdmi_phy */
                                    msm_hdmi_dev_probe()
                                      msm_hdmi_get_phy()
                                        platform_get_drvdata(phy_pdev)
  dev_set_drvdata(dev, NULL)
                                    ...
                                      phy->...  <-- use-after-free

Even when probe succeeds, a concurrent msm_hdmi_dev_probe() can race with
incomplete PLL init and probe-time msm_hdmi_phy_resource_disable().  The
original platform_set_drvdata(pdev, phy) at the end of
msm_hdmi_phy_probe() is also left as a duplicate, and this hdmi_phy.c
change is not mentioned in the commit message.

Follow-up commit "drm/msm/hdmi_phy_eliza: Add support for Synopsys-based
HDMI phy on Eliza" still leaves the early duplicate
platform_set_drvdata() in place.  If msm_hdmi_phy_pll_init() needs phy,
passing phy directly avoids publishing drvdata early.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-drm-msm-hd=
mi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com?part=3D6
