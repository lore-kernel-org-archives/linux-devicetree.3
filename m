Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530836;
	b=lhbuQFotc8+dWGq//3IyFVdo+drAftt1r8mRPILuzrWWCQ+0wMROiuMiZkACimGgPQ4e
	 472uF4cUOu5bWD9BcWbOp3YjPdVUiKSbhS0kaD7d4Vpbr/dvq9vs2UZbmdXN8IKzK1YBJ
	 RF0JfZ2QdxAF/6pfjcrks1Ci1OWhT0JiO9+PkHhSP9lDK53kErmgFspdSvlHkeukCGx5N
	 3CnGZT6E9OrX/KcMdrWHxxqRteastHqTb1UTYBENWNmRLYfB6HQvrPIMgIkG9OLeJirHu
	 vNrzZNoeIvKw8M31aNx8U/dv0Qqh8/OMj4+psv++wdkAA9UTEIeoANanLZ0/FmhtOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tc/F51cUQAP/+CdmkWex3MxiuDmtTMIP0la8wrBGP2Q=;
	b=xOEYm3obRfj3uYGyGRiKElXkk5YArGOjPD8XTPIXn2JRlU2W2/IJaHBj/FGsADL5S4vq
	 Dur2O+h7+DkeYNqAh0+80XqRMq6bQHRhROzgptVJJDeqSMnFeLtwj00lcrQQM/2nSuBt5
	 /GmASQ1Dq7b+86vbANUbuIx35+8cmLwE1qf64lBDV0a8IwjbG85MCfpi32KtZVOy5ASeq
	 vvT1KSgJceLe22hFNULzAPfxTfOBdfig63reH2G1OdzJ/ebxakAzcgfH2ec9P/sORs2tt
	 ioT0PzhzWdMHnXZJ+KIh6VChIBmxTNu6nbO3KyQzIG/t0rP/dYq8DRr0ZRP+pVEyS6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFGVz2bi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA7F606A33D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFGVz2bi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48FB41F000D9;
	Thu, 17 Dec 2026 18:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530836;
	bh=tc/F51cUQAP/+CdmkWex3MxiuDmtTMIP0la8wrBGP2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oFGVz2biJ2xHYX/Qm8vK1epXO49FNGsiYlfvUuCCRNYyMhjh3eTXX7QU3YDZr8TGH
	 2BaLeH6R92zaafLVv9YKdjI9aC5ROa6NOYKgiicODMuwatStfMorc+AjFdoMng6BXs
	 R+KyXHrU4fFyUIHMOoOR8QWPnRmnd7YQdvVlwSQC/ad/oxOK5cGNmYdGtQZStRHTHb
	 vfXbf/arIgZKyt1udN6eE+GK8Z6KMzC0XYLKE2YlzgDQ7/ynAQk8DP7rqlUyxYrJlF
	 TdC9tsZ8LBzLA6YETdSL9CAYuC10X/80xJWHJiVC7/o7WsUAEUjf7riaGmjuAnlPhk
	 sYjypnhb8V/jw==
Message-ID: <sashiko-outbox-275871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC ath-next v2 2/3] wifi: ath12k: support the DT
 ieee80211-freq-limit property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-b4-ath12k-of-freq-limit-v2-2-8aedc1cd6c90@gmail.com>
References: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
 <20261217-b4-ath12k-of-freq-limit-v2-2-8aedc1cd6c90@gmail.com>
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
Date: Thu, 17 Dec 2026 18:07:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] wifi: ath12k: ath12k_mac_of_freq_limit_range() widens range
  past band edges
- [Medium] wifi: ath12k: disjoint DT freq limits misroute gap channels
  across radios
- [Medium] wifi: ath12k: stale supports_6ghz drops 5 GHz range when 6
  GHz is DT-limited
--

commit 19e6320992a6e903e36358fa02f7b435351126a6
Author: Christopher Griffin <christophergriffin05@gmail.com>

wifi: ath12k: support the DT ieee80211-freq-limit property

This commit reads the DT ieee80211-freq-limit property per ath12k device in
ath12k_core_init() and applies it when setting up radio channel lists,
radio frequency ranges, and shared wiphy bands.

> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless=
/ath/ath12k/mac.c
> index 429925b6270d8..0f187d586fae3 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -14357,12 +14357,86 @@ void ath12k_mac_op_set_rekey_data(struct ieee80=
211_hw *hw,

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(tables); i++) {
> +		for (j =3D 0; j < tables[i].n_chans; j++) {
> +			freq =3D tables[i].chans[j].center_freq;
> +			if (freq < *freq_low || freq > *freq_high ||
> +			    !ath12k_mac_of_freq_limit_chan(ab, freq))
> +				continue;
> +
> +			low =3D min(low, freq - ATH12K_HALF_20MHZ_BW);
> +			high =3D max(high, freq + ATH12K_HALF_20MHZ_BW);
> +		}
> +	}

[Severity: Medium]
Can ath12k_mac_of_freq_limit_range() widen ar->freq_range past the
regulatory and hardware bounds passed in by the caller?

Callers in ath12k_mac_setup_channels_rates() and ath12k_regd_update() pass
20 MHz band-edge frequencies from ab->reg_freq_* and reg_cap.  Because this
loop filters only by center_freq and then expands low and high by
ATH12K_HALF_20MHZ_BW, a disallowed channel whose center falls within 10 MHz
of *freq_low or *freq_high extends the range outward.

For example, under US 2.4 GHz (2402..2472 MHz) with ieee80211-freq-limit
set to <2400000 2500000>, channel 13 (center 2472 MHz) passes the check and
widens *freq_high to 2482 MHz.  That advertises an inaccurate radio range
via NL80211_WIPHY_RADIO_ATTR_FREQ_RANGE and can overlap an adjacent
split-band radio.

Checking that [freq - ATH12K_HALF_20MHZ_BW, freq + ATH12K_HALF_20MHZ_BW]
fits within [*freq_low, *freq_high], matching
ath12k_mac_of_freq_limit_chan(), would keep ar->freq_range within the
caller's bounds.

>  void ath12k_mac_update_freq_range(struct ath12k *ar,
>  				  u32 freq_low, u32 freq_high)
>  {
>  	if (!(freq_low && freq_high))
>  		return;
> =20
> +	if (!ath12k_mac_of_freq_limit_range(ar->ab, &freq_low, &freq_high))
> +		return;
> +
>  	if (ar->freq_range.start_freq || ar->freq_range.end_freq) {
>  		ar->freq_range.start_freq =3D min(ar->freq_range.start_freq,
>  						MHZ_TO_KHZ(freq_low));
>  		ar->freq_range.end_freq =3D max(ar->freq_range.end_freq,
>  					      MHZ_TO_KHZ(freq_high));

[Severity: Medium]
What happens in a multi-radio wiphy when one radio has disjoint
ieee80211-freq-limit ranges and another radio serves channels in the gap?

Both ath12k_mac_of_freq_limit_range() and ath12k_mac_update_freq_range()
collapse multiple allowed ranges (for example 2.4 GHz and 6 GHz, or two
non-contiguous 5 GHz subbands) into a single contiguous ar->freq_range
spanning the excluded gap.  At the same time, radio 0 keeps
ar->mac.sbands[band].channels non-NULL even when every channel in that band
is disabled by DT, and radio 1 enables the gap channels in the shared
wiphy->bands[].

Because ath12k_mac_get_ar_by_chan(), ath12k_mac_select_scan_device(), and
ath12k_reg_update_chan_list() filter only against ar->freq_range without
checking ar->ab->of_freq_limits or the per-radio channel flags, scans and
channel contexts for radio 1's gap frequencies get routed to radio 0, and
WMI_SCAN_CHAN_LIST_CMDID sends those DT-excluded frequencies to radio 0's
firmware.

[ ... ]

> @@ -14558,7 +14662,7 @@ static int ath12k_mac_setup_channels_rates(struct=
 ath12k *ar,
>  			} else {
>  				/* Split mac in same band under same wiphy */
>  				ret =3D ath12k_mac_update_band(ar,
> -							     bands[NL80211_BAND_6GHZ],
> +							     &bands[NL80211_BAND_6GHZ],
>  							     band);

[Severity: Medium]
When ieee80211-freq-limit excludes 6 GHz on a tri-band (2.4+5+6 GHz) pdev
while keeping 5 GHz, does leaving ar->supports_6ghz set drop 5 GHz from
ar->freq_range on regulatory updates?

In ath12k_regd_update(), ar->freq_range is reset and 5 GHz is updated only
when !ar->supports_6ghz:

drivers/net/wireless/ath/ath12k/reg.c:ath12k_regd_update() {
	...
	if (supported_bands & WMI_HOST_WLAN_5GHZ_CAP && !ar->supports_6ghz) {
		...
		ath12k_mac_update_freq_range(ar, freq_low, freq_high);
	}

	if (supported_bands & WMI_HOST_WLAN_5GHZ_CAP && ar->supports_6ghz) {
		freq_low =3D max(reg_cap->low_5ghz_chan, ab->reg_freq_6ghz.start_freq);
		freq_high =3D min(reg_cap->high_5ghz_chan, ab->reg_freq_6ghz.end_freq);

		ath12k_mac_update_freq_range(ar, freq_low, freq_high);
	}
}

Without ieee80211-freq-limit, 2.4 GHz and 6 GHz merged into one
2402..7125 MHz span that still covered 5 GHz.  With 6 GHz excluded by DT,
ath12k_mac_of_freq_limit_range() rejects the 6 GHz update, so all 5 GHz
channels disappear from ar->freq_range and WMI_SCAN_CHAN_LIST_CMDID (and
for a 5 GHz-only limit, ath12k_reg_update_chan_list() returns -EINVAL and
aborts ath12k_mac_start()).

Checking reg_cap->low_5ghz_chan < ATH12K_MIN_6GHZ_FREQ in
ath12k_regd_update(), matching ath12k_mac_setup_channels_rates(), would
preserve 5 GHz in ar->freq_range while keeping ar->supports_6ghz for
firmware regulatory handling.

Separately, ath12k_mac_hw_register() derives is_6ghz from ar->supports_6ghz,
so wiphys with all 6 GHz channels disabled by DT still advertise
NL80211_EXT_FEATURE_FILS_DISCOVERY,
NL80211_EXT_FEATURE_UNSOL_BCAST_PROBE_RESP, and 6 GHz dynamic SMPS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-ath12k-=
of-freq-limit-v2-0-8aedc1cd6c90@gmail.com?part=3D2
