Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926900;
	b=LXDbNTGE/ex7Y48NOM3XhwXjPXAchXAMJ/nE9VDWVQ2c0yaM+Ve6IrWniq/sYZjmbSiO
	 79Ksj3ykXBwvHuJRg0jQmX3aABxhWFd5aZ8he0mINKr8W2bY7irkqHRZV3QZfVnJrXk1i
	 HP6N1rgomd4PiAamn8Prhqvg7KUnIa3u0gq9A+pKskTGrdBunGBi5W1bwAZ2xbDOk0sbM
	 4lgPdKgvDZCccxVrulHeuUpnvqbDSQUCQnekPoxKnKhu9+Ir9GrL22+K1MPOxyr6aqRGi
	 o+cuHTHQ5+dvfyKDF4rzv+q6S5nDskfstANh1zaNd22u8m5mpNqU9svG8tmuqTWr+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QJdq2jZfKvZKx/JRkALFqTkM6xm8YoZevJilXsyvUL8=;
	b=LV/Lo/MMfq43II5XAFHtWmjCbltbjLR2irFc6z7v5XHtDaY2JGcm4rH1ONi0dgivs+oJ
	 BgEoyF/KZ39y+IJQ8+fjIfQJxCVzsvn4VbG+SSawzhjenxx4X+PZpeXifIXGuLkVZSv+y
	 PhB7QnyiMpjAzdqdHTWaPkZzJdReESTlixwuaVcRtuYXM9IExFul8hmipb0ude2f5MxuM
	 9E7VVy0nQJQAUg0+7MCTMWPLMBoRYqiqZ1hlIqCE+Zkr1kzI1xoGimhSeWxNsjGxb0oeo
	 NxGBDfAw/CmFPtqbhJarXoyy7ziIhuE4+pc0DQSt5+8RvdF0d4GzqNRw2ZrTdoW9NrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUr5I1mb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F443606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUr5I1mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033DF1F0092B;
	Thu, 10 Dec 2026 18:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926900;
	bh=QJdq2jZfKvZKx/JRkALFqTkM6xm8YoZevJilXsyvUL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUr5I1mb4cDwWaRPcLubuZFwZ9kLjPUvw2Ji7VmiEixoTQWdV1f0oxEMnqpDJojOC
	 9Ms78v+S4K201mFZHha1MkOjLyhJ2K+/ZkFkT9rofIkmuUQCH3w5RorOpwUujJyIN8
	 2uxZmo4IxoVL8pfVT3xR+1bHqrVmiRTWnCFw8h6MPT9JBZAOOhzynh9aObR8oZo/Vu
	 1iJpcDR1x28xfD+QQ0jWIL0lDAuRN+uZpUBrm5mMSHTEuGClC1BzDpSHWxvyBOwFH9
	 BT37ZeTeGnTxM3CbGe64LTXnTrjOnu4IboLL4WgGkGj/cGAJZjeUWoJ0q5hWX3uz/K
	 4lbQrfvHMxZ8g==
Message-ID: <sashiko-outbox-261833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC ath-next 3/3] wifi: ath12k: do not register a band
 without a usable channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-ath12k-of-freq-limit-v1-3-c20839fbc8f5@gmail.com>
References: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
 <20261210-b4-ath12k-of-freq-limit-v1-3-c20839fbc8f5@gmail.com>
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
Date: Thu, 10 Dec 2026 18:21:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] wifi: ath12k: dropping all bands triggers wiphy_register()
  WARN_ON()
--

commit 7c64d6ddeef94a0cd7e7cafd755cefc49adf31c7
Author: Christopher Griffin <christophergriffin05@gmail.com>

wifi: ath12k: do not register a band without a usable channel

This commit adds ath12k_mac_drop_unusable_bands() to clear wiphy->bands[]
entries whose channels are all marked IEEE80211_CHAN_DISABLED before
registering the wiphy.

> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless=
/ath/ath12k/mac.c
> index 80f60ff94dc9d..c54d8ec2ed507 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -15148,6 +15148,32 @@ static int ath12k_mac_setup_register(struct ath1=
2k *ar,
>  	return 0;
>  }
> =20
> +/* A band can be left without a usable channel, as when the device's
> + * ieee80211-freq-limit excludes it. Channels that are disabled at
> + * registration stay disabled, so do not register such a band.
> + */
> +static void ath12k_mac_drop_unusable_bands(struct wiphy *wiphy)
> +{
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
> +			if (!(sband->channels[i].flags &
> +			      IEEE80211_CHAN_DISABLED))
> +				break;
> +		}
> +
> +		if (i =3D=3D sband->n_channels)
> +			wiphy->bands[band] =3D NULL;
> +	}
> +}
> +
>  static int ath12k_mac_hw_register(struct ath12k_hw *ah)
>  {
>  	struct ieee80211_hw *hw =3D ah->hw;
> @@ -15222,6 +15248,8 @@ static int ath12k_mac_hw_register(struct ath12k_h=
w *ah)
>  		mbssid_max_interfaces +=3D TARGET_NUM_VDEVS(ar->ab);
>  	}
> =20
> +	ath12k_mac_drop_unusable_bands(wiphy);

[Severity: High]
What happens if ath12k_mac_drop_unusable_bands() clears every entry in
wiphy->bands[]?

On a non-MLO multi-radio device (!ag->mlo_capable), ath12k_mac_allocate()
gives each pdev its own wiphy while sharing ab->of_freq_limits.  When
ieee80211-freq-limit restricts the card to one radio's band, all channels on
the other pdev's wiphy are disabled and every band is dropped.

ath12k_mac_hw_register() then still calls ieee80211_register_hw() on that
bandless wiphy.  wiphy_register() hits WARN_ON(1) and returns -EINVAL, which
makes ath12k_mac_register() unregister the working sibling wiphys and
ath12k_core_hw_group_start() hit a second WARN_ON(ret) and abort group init.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-ath12k-=
of-freq-limit-v1-0-c20839fbc8f5@gmail.com?part=3D3
