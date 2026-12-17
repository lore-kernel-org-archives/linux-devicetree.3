Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530393;
	b=Lw00aLZewgHBsBIi1CAnkqaJdPIQNpZO8lJqQ7rQF+gg4Ka0TO31PfDAorxPXKosYZlf
	 hHJY888T9m9SmpfOJoCdsMaplMz+WdpYqF7Z21QN7jpVb/MnXyLhzyUQhJBmmtb2pRRw+
	 wqSzV7Kzi4GFlFVokUisKzkmPuRWJ6iEpsjtwHfUqwq6Dg7Zec/4Pkuw1RBGbsNGYWJ4r
	 ZGrwCt1nEn5Bd8XEwIhM3OUZfaSjKwC+G9TVmIsvir30czA/x4il98gdEpecft253rp3c
	 7PW4G7IeMw27ZWN+VRQi6rHjDtg++Gv8s+F4Ze/WpvXwLoVdOQ6q7ncKfu+UUim56nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5z8ouqdURll4SdD7IQ4mXj6w1LHKSsAbYmNiMxGokAo=;
	b=STYmfbA4YG70ES8o/104Dbe1zhAbtek8+gPYJJ48ZjHAy4YqlI5q2l35fSqyO40Axf6M
	 5UkGud/GNh5l9M2HjUTryvgAJkOJXhNDQqEegxCKidc/0NDbyUb/Cw2tX2yUQCjL64Dfk
	 T063eHPsA7EIRf3D06WPNw9HIVu6Ogal1gA/ef0M60JMVZOOymIAwofTT5lra7kmsI06J
	 choKpjnoFc5CN53Xbo06r3G9eDX9DGi3mvDk/hiPTylEfEtENYMI4/84n2wBsgb0fAbHL
	 JScn+T6IzPGnkD+ClTeZTJaKMngaeuAEeRb6rn/+inulKVslsSYrcUexOXyY+WyuQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeQalt0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC050606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeQalt0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5965B1F000D9;
	Thu, 17 Dec 2026 17:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530393;
	bh=5z8ouqdURll4SdD7IQ4mXj6w1LHKSsAbYmNiMxGokAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OeQalt0kuz7975OjSWCIs1yVU5G/oUlcnxAaZ3CpemyUyJ4wWmWnIVeaDiDGtG/JX
	 DYN1wzNXvJULLgKA9G80lpLh0IKhNtHmUPg9rDyeWsaQqD7cqJA0IZFMoFKgQdRc06
	 nX4i0+HIU1mRfi4kmwiRLRpZzigibNMW+aS/6wFoXBH7NR+gc4fOsGH2XckhBSiBUd
	 2W7IS2BA0BmW0EuRYp6C+zJhbeOhzc6cbQ1xFfPsLzQiPVe3qItL8Z/OLVZXKv/zKw
	 WKvCSI4tsBCnN6gMRMi+icyVdNdxV77wafqOFt72cBOcQ7C6FKggVsARNvuGjcwv/H
	 jA+TtNTyMFemA==
Message-ID: <sashiko-outbox-275849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC ath-next v2 3/3] wifi: ath12k: do not register a
 band without a usable channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-b4-ath12k-of-freq-limit-v2-3-8aedc1cd6c90@gmail.com>
References: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
 <20261217-b4-ath12k-of-freq-limit-v2-3-8aedc1cd6c90@gmail.com>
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
Date: Thu, 17 Dec 2026 17:59:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] wifi: ath12k: dropping one band disables
  SINGLE_SCAN_ON_ALL_BANDS
- [Low] wifi: ath12k: missing wiphy->bands NULL check in
  ath12k_mgmt_rx_event()
--

commit f8e6143dda003eb57d06c33de719ae134f342f26
Author: Christopher Griffin <christophergriffin05@gmail.com>

wifi: ath12k: do not register a band without a usable channel

This commit adds ath12k_mac_drop_unusable_bands() and calls it during
ath12k_mac_hw_register() to clear wiphy->bands[] entries whose channels
are all disabled, unless every band on the wiphy is unusable.

> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless=
/ath/ath12k/mac.c
> index 0f187d586fae3..9a7d470bbf3d5 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -15183,6 +15183,40 @@ static int ath12k_mac_setup_register(struct ath1=
2k *ar,

[ ... ]

> +static void ath12k_mac_drop_unusable_bands(struct ath12k_hw *ah)
> +{

[ ... ]

> +	for (band =3D 0; band < NUM_NL80211_BANDS; band++) {
> +		if (wiphy->bands[band] &&
> +		    !ath12k_mac_band_usable(wiphy->bands[band]))
> +			wiphy->bands[band] =3D NULL;
> +	}
> +}

[Severity: Low]
Can clearing wiphy->bands[band] here trigger a WARN_ON in mac80211 if
firmware emits a management RX event for that dropped band?

Unlike ath12k_dp_rx_h_ppdu() and ath12k_dp_mon_rx_merg_msdus(), which
check wiphy->bands[band], ath12k_mgmt_rx_event() derives status->band
from firmware metadata, reads ar->mac.sbands[status->band] (which stays
populated), and passes the skb to ieee80211_rx_ni().

In ieee80211_rx_list(), a NULL wiphy->bands[status->band] hits an
unthrottled WARN_ON(!sband) before dropping the frame.  Checking
wiphy->bands[status->band] and dropping the skb in ath12k_mgmt_rx_event()
would avoid this.

[ ... ]

> @@ -15257,6 +15291,8 @@ static int ath12k_mac_hw_register(struct ath12k_h=
w *ah)
>  		mbssid_max_interfaces +=3D TARGET_NUM_VDEVS(ar->ab);
>  	}
> =20
> +	ath12k_mac_drop_unusable_bands(ah);
> +
>  	wiphy->available_antennas_rx =3D antennas_rx;
>  	wiphy->available_antennas_tx =3D antennas_tx;

[Severity: Medium]
Does dropping an unusable band here disable SINGLE_SCAN_ON_ALL_BANDS
when a single-radio tri-band device still has two usable bands?

Later in ath12k_mac_hw_register(), the flag requires all three bands:

drivers/net/wireless/ath/ath12k/mac.c:ath12k_mac_hw_register() {
    ...
	if (ah->num_radio =3D=3D 1 &&
	    wiphy->bands[NL80211_BAND_2GHZ] &&
	    wiphy->bands[NL80211_BAND_5GHZ] &&
	    wiphy->bands[NL80211_BAND_6GHZ])
		ieee80211_hw_set(hw, SINGLE_SCAN_ON_ALL_BANDS);
    ...
}

If ieee80211-freq-limit excludes one band on a single-radio tri-band
device, two usable bands remain but the check fails.  Without
SINGLE_SCAN_ON_ALL_BANDS, mac80211 splits multi-band scans into
sequential per-band hardware scans instead of one combined WMI scan.

Checking whether at least two bands are registered on a single radio
would preserve SINGLE_SCAN_ON_ALL_BANDS for two-band configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-ath12k-=
of-freq-limit-v2-0-8aedc1cd6c90@gmail.com?part=3D3
