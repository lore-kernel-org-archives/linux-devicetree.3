Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926972;
	b=V2Rr5ha8gUq3hku5LLR2TIJ/+euXB7Akygl/EghwnZl9MFzmgYEHUspfpcAX9OPIW/bF
	 rUWvRowyqROYZBucFbFmf3QM0dqeoE+nL3TA0/8ceP41PLs1ty+3g1rLf1Jf1stDm7xYM
	 8SDSlUV5mLJLLSMfhu2G5K9VmVhrTRszdw6LA3YKAo4EN6hpb907W0s/Nv8wxe+cWFTsp
	 FuTRtChR8q24DkIdK4lUdKwyMvsc05FJEiGOz/Df4qiw7ruiD7aTuYLITUdxNVWSpqKHc
	 zUdf+G+IpPH0gzbAz/jZ0SYo+tHhz13pL5CdMv4rfDX9KjRFe4ocNryv7w2lY9ZIiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5FN8zJF8sFMpizdMXUTQIlfygEGE4Yjzheo0ppRZ9kA=;
	b=mugepekjRUprkzfntPofykY0EknGah9nvCtXzYFncLzqAlbB776l4o2ZKzaFBPIf+mGW
	 7VjAabkWxdiEdhooVPSuVHi9u+c7YPOxplD3S8w0+tQmzlHr0sHTsQtqlc6AWXE4EZpdC
	 /SNdlyx1Ec9KAQWA7i9OoVsYg2uNXBHILmk2a8VK9Lj81K/dFctRkkH2Ct70/SLr48ggh
	 6BPhB1Ruk5C1cAxDfMckhY4vfLRWDSkgCFOdtOCMZk9GQTXDJ3Yi9N88xU6p32GCN5LTC
	 yaYES6xpbcCjENk/Vc9mWG3ux4Ec1nc4ys2+5udc4Om4kn2fcLASuEtSMt1S7Efj/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEEX9nh+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064DD606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEEX9nh+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04101F0092B;
	Thu, 10 Dec 2026 18:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926971;
	bh=5FN8zJF8sFMpizdMXUTQIlfygEGE4Yjzheo0ppRZ9kA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FEEX9nh+maQwGAEsRCvijISYafQHWkhTQgJD14q+DGu+j3/nxUmMD3W8mdYDqKhZK
	 cD+5mQKMrCqiNVgGmJ+ZAvI3hbD9YKSTGXKSgy+sKov5kY39KdSj+pxrbTFW64NDcW
	 SYZm9SDWcW3UrpmATIVERpB4J7d8oM+mL883X6ULJ4Kaph0thOKQAchhAxPQnExjzt
	 7keXhokIg0k712pOhvC7kMm+KS31538q98NtKrWJd/qxJ99/qYARug8bLRz6CnRlA6
	 I+yQhyxwUBMjk5a308tcv66OwuLhsZqin26Dd45S/QvZM4KfdURZ5nUfukh99Rvp1O
	 F7UuwWIb5sbsA==
Message-ID: <sashiko-outbox-261840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC ath-next 2/3] wifi: ath12k: support the DT
 ieee80211-freq-limit property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-ath12k-of-freq-limit-v1-2-c20839fbc8f5@gmail.com>
References: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
 <20261210-b4-ath12k-of-freq-limit-v1-2-c20839fbc8f5@gmail.com>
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
Date: Thu, 10 Dec 2026 18:22:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] wifi: ath12k: disabled bands hijack wiphy->bands and drop 5 GHz
  HT/VHT caps
- [High] wifi: ath12k: stale supports_6ghz drops 5 GHz range in
  ath12k_regd_update()
- [Medium] wifi: ath12k: ath12k_mac_of_freq_limit_range() collapses
  disjoint DT ranges
- [Medium] ath12k: ath12k_mac_of_freq_limit_range() includes disabled
  edge channels
--

commit e4559e89dd51168e09bee06de56c695e5df24d55
Author: Christopher Griffin <christophergriffin05@gmail.com>

wifi: ath12k: support the DT ieee80211-freq-limit property

This commit reads the Device Tree ieee80211-freq-limit property per
device in ath12k_core_init() and applies it in
ath12k_mac_update_ch_list() and ath12k_mac_update_freq_range() to
disable out-of-range channels and clip ar->freq_range.

> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless=
/ath/ath12k/mac.c
> index fc0e30c5162aa..80f60ff94dc9d 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c

[ ... ]

> +/* Clip freq_low..freq_high (MHz) to what the limit leaves of it. Returns
> + * false if that is nothing.
> + */
> +static bool ath12k_mac_of_freq_limit_range(struct ath12k_base *ab,
> +					   u32 *freq_low, u32 *freq_high)
> +{
> +	const struct ieee80211_freq_range *limit;
> +	u32 low =3D U32_MAX, high =3D 0, start, end;
> +	int i;
> +
> +	if (!ab->n_of_freq_limits)
> +		return true;
> +
> +	for (i =3D 0; i < ab->n_of_freq_limits; i++) {
> +		limit =3D &ab->of_freq_limits[i];
> +		start =3D max(*freq_low, KHZ_TO_MHZ(limit->start_freq_khz));
> +		end =3D min(*freq_high, KHZ_TO_MHZ(limit->end_freq_khz));
> +		if (start >=3D end)
> +			continue;
> +
> +		low =3D min(low, start);
> +		high =3D max(high, end);
> +	}

[Severity: Medium]
Can collapsing multiple disjoint DT ranges into a single low..high
envelope misroute channels in a multi-radio wiphy?

If a radio's ieee80211-freq-limit has disjoint sub-ranges in one band
(such as <5170000 5330000>, <5735000 5835000>) while another radio in
the same wiphy serves the excluded gap, ar->freq_range still spans that
gap and NL80211_WIPHY_RADIO_ATTR_FREQ_RANGE advertises it.

ath12k_mac_get_ar_by_chan(), ath12k_mac_select_scan_device(), and
ath12k_reg_update_chan_list() all match against ar->freq_range, so
channel operations, scans, and firmware scan channel lists for the gap
are routed to the radio that excluded those frequencies.

[Severity: Medium]
Does ath12k_mac_of_freq_limit_range() leave disabled edge channels
inside ar->freq_range?

ath12k_mac_of_freq_limit_chan() requires a full 20 MHz channel
(center_freq +/- 10 MHz) to fit in exact kHz, but this loop accepts any
start < end intersection and leaves up to 10 MHz of unusable margin at
the clipped edges.

For example, if radio 0 has <5150000 5500000> and radio 1 has
<5490000 5895000>, channel 100 (5500 MHz) is disabled on radio 0 and
enabled on radio 1, yet ar0->freq_range still reaches 5500 MHz.
ath12k_mac_get_ar_by_chan(), ath12k_mac_select_scan_device(), and
ath12k_reg_update_chan_list() compare center_freq inclusively against
ar->freq_range, so channel 100 is routed to radio 0's firmware.

The same mismatch happens with sub-20 MHz overlaps into an adjacent
band (such as <5170000 5940000> overlapping 6 GHz 5925..5940 MHz) and
with non-MHz-aligned start_freq_khz values, which KHZ_TO_MHZ() rounds
downward instead of upward.

[ ... ]

> @@ -14384,6 +14448,12 @@ static void ath12k_mac_update_ch_list(struct ath=
12k *ar,
>  {
>  	int i;
> =20
> +	for (i =3D 0; i < band->n_channels; i++) {
> +		if (!ath12k_mac_of_freq_limit_chan(ar->ab,
> +						   band->channels[i].center_freq))
> +			band->channels[i].flags |=3D IEEE80211_CHAN_DISABLED;
> +	}
> +
>  	if (!(freq_low && freq_high))
>  		return;

[Severity: High]
Can an all-disabled band from a frequency-limited radio hijack
wiphy->bands[] and drop 5 GHz HT/VHT capabilities on a multi-device
wiphy?

When a single-MAC QCN9274 whose board data announces 2.4, 5, and 6 GHz
is restricted to 2.4 GHz and enumerated before a second card serving
5 and 6 GHz, ath12k_mac_setup_channels_rates() still attaches ar0's
all-disabled 5 and 6 GHz sbands to wiphy->bands[].

Because ar0->supports_6ghz is true and single_pdev_only is false,
ath12k_mac_setup_ht_vht_cap() leaves ar0's 5 GHz ht_cap and vht_cap
zeroed.  When the real 5 and 6 GHz radios later run
ath12k_mac_update_band(), it only clears IEEE80211_CHAN_DISABLED on
ar0's channels and never transfers ht_cap, vht_cap, or iftype_data.

As a result, 5 GHz is registered without HT/VHT support and both 5 and
6 GHz expose ar0's iftype_data.  Commit "wifi: ath12k: do not register
a band without a usable channel" runs after the bands are merged, so
skipping all-disabled bands before assigning wiphy->bands[] is needed.

[Severity: High]
Does leaving ar->supports_6ghz set when ieee80211-freq-limit excludes
all 6 GHz channels wipe 5 GHz out of ar->freq_range?

ath12k_mac_setup_channels_rates() sets ar->supports_6ghz and
ah->use_6ghz_regd whenever reg_cap->high_5ghz_chan reaches 6 GHz, even
if every 6 GHz channel is disabled here.

On a radio whose board data covers 5 and 6 GHz but whose DT limit
excludes 6 GHz, ath12k_regd_update() resets ar->freq_range, skips the
5 GHz update because ar->supports_6ghz is true, and has the 6 GHz
update rejected by ath12k_mac_of_freq_limit_range().

With 5 GHz missing from ar->freq_range, ath12k_reg_update_chan_list()
drops all 5 GHz channels (returning -EINVAL and failing
ath12k_mac_start() on a 5 GHz-only limit), and channel lookups cannot
match 5 GHz to the radio.

Even on a 2.4 GHz-only limit, stale ar->supports_6ghz causes
ath12k_mac_hw_register() to skip folding ht_cap_info into ht_cap,
falsely advertise 6 GHz extended features, and bypass the 6 GHz regd
deferral check in ath12k_regd_update().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-ath12k-=
of-freq-limit-v1-0-c20839fbc8f5@gmail.com?part=3D2
