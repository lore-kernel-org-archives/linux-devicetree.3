Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762781;
	b=UFrLghJMVBpboNxUsr8BaVoM0AApYdOZpL2t4cbDJBrkQFxQqUY6PsxNAxwNfcq7NipC
	 NEZPPgW4m4RklwjEXkq6z1Qc7As+oD4T5IZVvFgwxIxVB+0LsJBvvgYvHfIXFSmm3IPvz
	 CAv5w9CgLjZRRz5isRtgQ9+w7A2xDcmyRX9+5enBBLCh3NVed1qBqMGMtsWwqbWy2hlkT
	 2sNMxljIV60eWN9KBJEyn98l1Cxi3ZpW0FQmrZKh6pEQe3VXddqd822N5R7Rv74NDrX9s
	 AJ9H6X7KHcP90Mrz1O7eofQWy8oPjt66nLX/ZIi8EE+MEAothTRzF3gE1tC1pBUQh2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3IGZ7m8x3UCizlAfIzUWZjb16S+3gVIqt1c/Pz29hAE=;
	b=3gQgaEqgQNXjVnjLyRGcrlTRdfsqzIH6NnVjBpbZrX4DWHqWvKVRex1jKBYg9HXKJEqa
	 2Nla+UxziMFBgaDA8wx9NF6a6dlpj6MmPpsERJNWbvo8Nu5PNkPGh38abzOWJWEUl4Bjh
	 7fJAskCTejI59JTI/JTMrD4Xe9E2dPT8aZDSR/UPemw1oCoaKromYQkKC8xi+kBphjUwd
	 ITzMtA/cJQO4VBGVSZvyRIyxEdXlmQEQ4oUiGz37y0AtH3jSVfRoykA0euDtV6MP1HKpP
	 EcXm31w71ND8HqBZUHSDk88Cji8WzOpcVleIkGtg4m2uUgw+l+fE4P7sAHbvYSe/imA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOUXAlkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23A5606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOUXAlkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E80F1F000D9;
	Sun, 20 Dec 2026 10:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762780;
	bh=3IGZ7m8x3UCizlAfIzUWZjb16S+3gVIqt1c/Pz29hAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VOUXAlkSOua1DvLTekqkYkwIedn7CHRrh5ZzIkTokMdz2r7xKSj6MsrwgLyJH8wWb
	 Ze7SA+ieAuDB9ZFwa/0PZZxH3RdSdVwhFRbNTELghV8rPVW7xZ9pgXRo2wf2J4eGEy
	 hRjO7SEkEm9v7wUqtGmA+T07gOnBj0w3Cjlu9FpVGdBYSQdPQlQA8j3BSaBPZ/cJ7U
	 aJz+4trvvzt2GS9pPzY8hRgjACB7ghGNbIKMWmqmfoPqr+v8aPtqn1cZaGfs1yzoxA
	 RJclQ9XhQPNwbdxv1rROFtCnzazY/viwtKG9hFNZ0X/nA/2iQXCfWnq+ttHIIQDdLT
	 E0eOWOX7BjatA==
Message-ID: <sashiko-outbox-280261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH wireless-next v2 3/3] wifi: rtw89: Honor device tree
 frequency limits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengji Li" <wjjsn@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_D8EAE82CF085426AC3F4DE2B745A0320A606@qq.com>
References: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
 <tencent_D8EAE82CF085426AC3F4DE2B745A0320A606@qq.com>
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
Date: Sun, 20 Dec 2026 10:32:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] wifi: rtw89: omitted 6 GHz channels left unprohibited in scan
  offload
- [Medium] wifi: rtw89: rtw89_core_get_default_channel() fails when regd
  disables all
--

commit ba3ccde811b72411bf309e201f5940a6eec5919e
Author: Pengji Li <wjjsn@qq.com>

wifi: rtw89: Honor device tree frequency limits

This commit initializes per-device channel tables before creating the first
channel context, applies device tree frequency limits via
wiphy_read_of_freq_limits(), and compacts disabled channels out of each
band.  It also updates default channel selection, UNII-4 policy handling,
and scan RX frequency validation to work with the filtered tables.

> diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wire=
less/realtek/rtw89/core.c
> index a2e67167d2338..9a84b3549ffff 100644
> --- a/drivers/net/wireless/realtek/rtw89/core.c
> +++ b/drivers/net/wireless/realtek/rtw89/core.c

[ ... ]

> @@ -401,14 +398,26 @@ static void rtw89_traffic_stats_accu(struct rtw89_d=
ev *rtwdev,
>  	}
>  }
> =20
> -static struct ieee80211_channel *rtw89_core_get_default_channel(struct r=
tw89_dev *rtwdev)
> +static struct ieee80211_channel *
> +rtw89_core_get_default_channel(struct rtw89_dev *rtwdev)
>  {
> -	if (test_bit(NL80211_BAND_2GHZ, rtwdev->supported_bands))
> -		return &rtw89_channels_2ghz[0];
> -	if (test_bit(NL80211_BAND_5GHZ, rtwdev->supported_bands))
> -		return &rtw89_channels_5ghz[0];
> -	if (test_bit(NL80211_BAND_6GHZ, rtwdev->supported_bands))
> -		return &rtw89_channels_6ghz[0];
> +	struct wiphy *wiphy =3D rtwdev->hw->wiphy;
> +	struct ieee80211_supported_band *sband;
> +	enum nl80211_band band;
> +	int i;
> +
> +	for (band =3D 0; band < NUM_NL80211_BANDS; band++) {
> +		sband =3D wiphy->bands[band];
> +		if (!sband)
> +			continue;
> +
> +		for (i =3D 0; i < sband->n_channels; i++) {
> +			struct ieee80211_channel *chan =3D &sband->channels[i];
> +
> +			if (!(chan->flags & IEEE80211_CHAN_DISABLED))
> +				return chan;
> +		}
> +	}
> =20
>  	return NULL;
>  }

[Severity: Medium]
Can rtw89_core_get_default_channel() return NULL at runtime when regulatory
policy temporarily disables all remaining channels?

On a radio limited by device tree to 6 GHz or 5 GHz UNII-4 channels, probe
succeeds before regulatory rules run, and world regdomain 00 or
rtw89_regd_notifier() then sets IEEE80211_CHAN_DISABLED on every channel
still present.

After that, rtw89_entity_recalc() and ser_l2_reset_st_pre_hdl() ignore the
-EINVAL from rtw89_get_default_chandef(), logging "no valid default channel"
and leaving RTW89_CHANCTX_0 with a stale chandef instead of resetting it.

Since rtw89_core_init_channels() already prunes unwired channels and clears
empty bands, falling back to the first present channel in wiphy->bands[]
when none are enabled would match ieee80211_register_hw().

[ ... ]

> +	wiphy_read_of_freq_limits(wiphy);
> +
> +	/* A strict regulatory hint can overwrite even orig_flags. Keep
> +	 * only wired channels so that it cannot restore the others.
> +	 */
> +	for (band =3D 0; band < NUM_NL80211_BANDS; band++) {
> +		sband =3D wiphy->bands[band];
>  		if (!sband)
> -			return -ENOMEM;
> -		rtw89_init_ht_cap(rtwdev, &sband->ht_cap);
> -		rtw89_init_vht_cap(rtwdev, &sband->vht_cap);
> -		ret =3D rtw89_init_he_eht_cap(rtwdev, NL80211_BAND_5GHZ, sband);
> -		if (ret)
> -			return ret;
> -		hw->wiphy->bands[NL80211_BAND_5GHZ] =3D sband;
> +			continue;
> +
> +		for (i =3D 0, n =3D 0; i < sband->n_channels; i++) {
> +			struct ieee80211_channel *chan =3D &sband->channels[i];
> +
> +			if (band =3D=3D NL80211_BAND_5GHZ &&
> +			    !rtwdev->chip->support_unii4 &&
> +			    chan->hw_value >=3D RTW89_UNII4_FIRST_CHAN)
> +				continue;
> +			if (chan->flags & IEEE80211_CHAN_DISABLED)
> +				continue;
> +			if (n !=3D i)
> +				sband->channels[n] =3D *chan;
> +			n++;
> +		}
> +		sband->n_channels =3D n;
> +		if (!n) {
> +			clear_bit(band, rtwdev->supported_bands);
> +			wiphy->bands[band] =3D NULL;
> +		}
> +	}

[Severity: Medium]
Does compacting disabled 6 GHz channels out of sband->channels[] leave them
unprohibited during BE scan offload?

When wiphy->bands[NL80211_BAND_6GHZ] is still non-NULL,
rtw89_scan_get_6g_disabled_chan() starts from a zeroed option->prohib_chan
and only marks channels still present in sband->channels[]:

drivers/net/wireless/realtek/rtw89/fw.c:rtw89_scan_get_6g_disabled_chan() {
	...
	for (i =3D 0; i < sband->n_channels; i++) {
		chan =3D &sband->channels[i];
		if (chan->flags & IEEE80211_CHAN_DISABLED) {
			idx =3D (chan->hw_value - 1) / 4;
			option->prohib_chan |=3D BIT(idx);
		}
	}
}

On a BE device whose device tree permits only a subset of 6 GHz channels,
omitted channels stay 0 in option->prohib_chan, so
rtw89_fw_h2c_scan_offload_be() tells firmware those frequencies are allowed
to be scanned.

Initializing option->prohib_chan to U64_MAX and clearing BIT_ULL(idx) for
each present, enabled 6 GHz channel would keep firmware consistent with the
compacted channel table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_A65A405ED59=
C59E58BA9D4BAE98857D3B407@qq.com?part=3D3
