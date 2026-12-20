Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742249;
	b=DsKrmrZYKLDbkRF5lkTZpyoek+tX2jhfsxWe42k5Y4r+UrICFELIupi/vtFIBrIt+T8t
	 c1IElj58S9usXHv8dlun6Fe3w2Ex0kvk8jIKGySiGmfXm1QCsx/Qmb3tdjH4TeVrG6WQt
	 2Rv1q+EAi+jvk4fo6D0O8G1+74UuUz5JYup6AO2HK/iVe9gq5RBYXerLxSZFpJOR+tDad
	 lVdwnKfsTVO+wSny9hOlsX2fpO+7efrCH+JFwyuoEkIumokxAKFVnoTJsR8y830v33vMZ
	 epcIHhwUICwnAxMCJ/RXE61AZZnkNSndXnza8YuA1T5nIExbuKIIUbpPIO88/ClBO0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MARcKmVElWSAwODsWe7hIgku3iKNkKN3LJorCsNNIC0=;
	b=HyVrxNDekwTCfXhYevgZpNziCzokLGGFENbiladwtObYuAuYWupSZu/wXke6huh+ulk9
	 LqnZ8QPKA592YFJP3bX53OF5k55L2cB1RFRVg7p14F9tczI12TM0T+2AsPw2mR5rSOxoo
	 omxtkZwJNmxi2D36xLd48dvz2fhR1lxBauHpj2wxSJLYYJh9lLKhnl+9vh3xdzfTlKnuO
	 M1ad2ypLtwsFfvSRpxG9etFQkGB1XYSsZuaU8cAgwOUM6vcxxAUImN/qT4qpOamjl9HmR
	 5rInFVILbCJjJUCx8y0sLabOUrw0yDe0t1iWLrrxfViMckTNY8wZnaN4KXve4la1Q1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FaT/KyWs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAB7606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaT/KyWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9E991F000DA;
	Sun, 20 Dec 2026 04:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742249;
	bh=MARcKmVElWSAwODsWe7hIgku3iKNkKN3LJorCsNNIC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FaT/KyWsuw01X8YYJ79ynCDrQ1aF+1jMJR055sitJQ63R/+Qp4rSf9DQOJ+xjK542
	 MxGTEUOe+coWFsEZClxlEbOpKFw1F/cxkSJ/DKyqb8EiAG658GbtzYUXYgR1h6/C5J
	 4RoppjAPkBsdyYidpcP/5PASdntHmbnpuvglo7PyTSe+iSPP7Q8B/+Mma+jHR48pUn
	 MkscegoGweqT8hTpaFXLUS2XG2bYPUdGLAjF+Zhe1Iy8zgiDzqtWDQ29nSr4TC/569
	 Rj+tOPM93SmKX0JaAjGnInHAp+mXgvTcO4jL/2eNrVfcjF3uzAmeciAwRaEPtF+CQn
	 b3q/mEUejshrQ==
Message-ID: <sashiko-outbox-280107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH wireless-next 3/3] wifi: rtw89: Honor device tree
 frequency limits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengji Li" <wjjsn@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_51E435270D03B040557D16FCA224356A5A05@qq.com>
References: <20261220043304.208383-1-wjjsn@qq.com>
 <tencent_51E435270D03B040557D16FCA224356A5A05@qq.com>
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
Date: Sun, 20 Dec 2026 04:50:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] wifi: rtw89: remote WARN_ON(!sband) via
  rtw89_core_update_rx_freq_from_ie()
- [High] wifi: rtw89: rtw89_core_apply_freq_limits() leaves
  supported_bands stale
- [Medium] wifi: rtw89: freq limits applied before UNII-4 channel
  truncation
- [Medium] wifi: rtw89: WARN_ON in wiphy_register() if all bands are
  disabled
- [Medium] wifi: rtw89: rtw89_core_get_default_channel() ignores
  disabled channels
- [Medium] wifi: rtw89: rtw89_regd_init_hint() clears partial-band DT
  frequency limits
--

commit 432bcd13165e410326e88ff527e48c69e653b35f
Author: Pengji Li <wjjsn@qq.com>

wifi: rtw89: Honor device tree frequency limits

This commit applies the device tree ieee80211-freq-limit property to the
wiphy channel tables before regulatory setup and drops any band whose
channels are all disabled.

> diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wire=
less/realtek/rtw89/core.c
> index a2e67167d2338..0c144f79fa972 100644
> --- a/drivers/net/wireless/realtek/rtw89/core.c
> +++ b/drivers/net/wireless/realtek/rtw89/core.c

[ ... ]

> @@ -6559,6 +6560,30 @@ static int rtw89_core_set_supported_band(struct rt=
w89_dev *rtwdev)
>  	return 0;
>  }
> =20
> +static void rtw89_core_apply_freq_limits(struct rtw89_dev *rtwdev)
> +{
> +	struct wiphy *wiphy =3D rtwdev->hw->wiphy;
> +	struct ieee80211_supported_band *sband;
> +	int band, chan;
> +
> +	if (!of_property_present(rtwdev->dev->of_node, "ieee80211-freq-limit"))
> +		return;
> +
> +	wiphy_read_of_freq_limits(wiphy);

[Severity: Medium]
Can rtw89_core_get_default_channel() still pick a channel disabled by
wiphy_read_of_freq_limits()?

When ieee80211-freq-limit restricts a kept band to a sub-range excluding
channel index 0 (such as 5500-5825 MHz), rtw89_core_get_default_channel()
still returns &rtw89_channels_5ghz[0] during rtw89_entity_init() in
rtw89_core_init() and SER recovery in ser_l2_reset_st_pre_hdl().

Bring-up and IPS exit (rtw89_leave_ips() -> rtw89_set_channel()) then
program BB/RF registers to a frequency disabled by the device tree.

> +	for (band =3D 0; band < NUM_NL80211_BANDS; band++) {
> +		sband =3D wiphy->bands[band];
> +		if (!sband)
> +			continue;
> +
> +		for (chan =3D 0; chan < sband->n_channels; chan++) {
> +			if (!(sband->channels[chan].flags & IEEE80211_CHAN_DISABLED))
> +				break;
> +		}
> +		if (chan =3D=3D sband->n_channels)
> +			wiphy->bands[band] =3D NULL;

[Severity: High]
Does clearing wiphy->bands[band] without updating rtwdev->supported_bands
leave RTW89_CHANCTX_0 pointing to a NULL band?

rtw89_core_init() initializes RTW89_CHANCTX_0 via rtw89_entity_init() ->
rtw89_core_get_default_channel() before rtw89_core_register_hw() runs.
When 2.4 GHz is omitted here, NL80211_BAND_2GHZ remains set in
rtwdev->supported_bands, so RTW89_CHANCTX_0 stays on 2.4 GHz.

Setting TX bitrates via NL80211_CMD_SET_TX_BITRATE_MASK on an idle
interface then reaches __rtw89_phy_rate_pattern_vif(), where
rtwdev->hw->wiphy->bands[nl_band] is NULL and dereferencing
sband->n_bitrates causes a NULL pointer dereference.

Non-scan RX frames tagged with RTW89_CHANCTX_0 in
rtw89_core_update_rx_status() also hit WARN_ON(!sband) in
ieee80211_rx_list(), and rtw8852a_rfk_init() and rtw89_leave_ips()
calibrate and tune BB/RF on the disabled band.

Updating rtwdev->supported_bands from the device tree limits before
rtw89_entity_init() would keep the band state consistent.

[Severity: High]
Can a remote peer trigger WARN_ON(!sband) during a scan once one of the
bands is cleared to NULL?

On chips with rx_freq_from_ie enabled (such as RTL8852A),
rtw89_core_update_rx_freq_from_ie() derives rx_status->band from the
channel number in received Beacon or Probe Response IEs without checking
that wiphy->bands[rx_status->band] is non-NULL.

A peer on 5 GHz sending a DS Params IE with channel <=3D 14 (or vice versa)
then hits WARN_ON(!sband) in ieee80211_rx_list() on every matching frame,
causing a remote log flood or a panic with panic_on_warn=3D1.

Checking that wiphy->bands[band] is non-NULL before updating
rx_status->band in rtw89_core_update_rx_freq_from_ie() would avoid this.

> +	}
> +}

[Severity: Medium]
What happens if ieee80211-freq-limit disables every channel across all
supported bands?

All wiphy->bands[] entries are cleared to NULL, and
ieee80211_register_hw() -> wiphy_register() then triggers WARN_ON(1)
before returning -EINVAL.  Returning an error from
rtw89_core_apply_freq_limits() when no band remains would avoid the
warning splat.

[ ... ]

> @@ -7690,6 +7715,8 @@ static int rtw89_core_register_hw(struct rtw89_dev =
*rtwdev)
>  		return ret;
>  	}
> =20
> +	rtw89_core_apply_freq_limits(rtwdev);
> +
>  	ret =3D rtw89_regd_setup(rtwdev);

[Severity: Medium]
Should rtw89_core_apply_freq_limits() run after rtw89_regd_setup() so it
does not count unsupported UNII-4 channels?

On chips with chip->support_unii4 =3D=3D false (such as RTL8852A),
rtw89_core_set_supported_band() still includes the 3 trailing UNII-4
channels.  If ieee80211-freq-limit excludes 5180-5825 MHz while
overlapping a UNII-4 channel, the 5 GHz band is kept here.

rtw89_regd_setup_unii4() then strips those trailing UNII-4 channels,
leaving a registered 5 GHz band with every remaining channel disabled.

[Severity: Medium]
Will rtw89_regd_init_hint() clear partial-band ieee80211-freq-limit
restrictions on chips with a programmed non-WW eFuse country code?

rtw89_regd_init_hint() sets REGULATORY_STRICT_REG and calls
regulatory_hint().  In handle_channel_single_rule() and
handle_channel_adjacent_rules(), cfg80211 then overwrites both chan->flags
and chan->orig_flags, dropping IEEE80211_CHAN_DISABLED set earlier.

Because rtw89_regd_notifier() does not re-apply
wiphy_read_of_freq_limits(), out-of-limit channels in any kept band are
permanently re-enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_C2FDB5264D0=
8F0539574D6EC8221F56C1A05@qq.com?part=3D3
