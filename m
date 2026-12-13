Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162763;
	b=tdF8lRJh6dnwQT+/U9ATEJBXwwktHTDWIcdxyNOpUDFSlc2xpjGxbRFoh+c0pRoufn0V
	 WDBUeAcRhdC++s3Pj12/wBMTbrpv0SmmSKLSZ1iD1Au6NjrXn1urljo+XsVTqIRINyN8E
	 xlVAW4/BgX6FCIC7a7OycnW/r34njiA/Fq/N/0G2YtkshiGGoXDMvZP6YH7zKFWMyifP0
	 3aKM4nyKwP8Uh/7vLUrgo4diyT+tFghDYuKfuxGoNcRS7ok8KqqcLHdA0pC6mpIrq/JHC
	 AF3DXQOM9g91Cjx+vD0LsnZZhiENEBLx+REoWsz4bbcGDzow5p2795+7CuvD3jTdZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XiStxOHkYCopu0Bfli8+/Cg8TAL9WNEJDE2ws5kQeWI=;
	b=40m3fCtxc9qJ1c5RUDcpRs63fTPY0+SQDZBOK52HCda+zeoSeEmew1tiVZZLZeMAlecK
	 0z5aLVAaIg6Zq3CPWdvOqexBt8fIhpKOF1Xfq3qEORxKmVfVDY/KkO2C1KLoR3flVKjBb
	 O+EAyejdC3MHkfmo8Lhj7ZcyoiGKx7OSR8TEt/ze8ZAcYcckAsCn5n6t7XpSVUQuPHD9T
	 d9mgBoPO2R4HKkc83SZ+eHJcHECRWGZUWfd8m2T/PJfPNTGJl4Jj1wb+7gg38hdBR4oFO
	 dqHQtgYY+4oU6JhM/hBiowE/xbgnAqb5gT+cC5QgL8HBawr74hP7rEboGQKMr+a5hSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1kb2c5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68C7606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1kb2c5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 218081F01567;
	Sun, 13 Dec 2026 11:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162763;
	bh=XiStxOHkYCopu0Bfli8+/Cg8TAL9WNEJDE2ws5kQeWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1kb2c5LTJ2Fh0U2nD4BHQy2Kn7JMf112YHfK5SzkzEi0KvtS/FYLtr15redRFoR7
	 qwb+ga/v6KdAJLZp2l1dbOSMcn7lUQlaX3tn3wEicxYdUV7xOWJOlcTim+dIhbvwcM
	 6PlmxHjeN3H+oyxznUYsLcnT0+1Nd1WBl7HK7DvEp9IH593IQiQGr1nINrQbftYy4i
	 jlgzQBWQmGhqJR+jzDzUxMhH6+Ww85mqYN7j7ELdI1Qfk0l9b46wOnkazAUwceaPZ5
	 aXQcYG3KSBynNWGxnyRZ8gAj9UcncU5D29VSKQ0b7WBAhbGhoreEA/EDMYsHC+D7Ne
	 GtfOU3rkkv2kw==
Message-ID: <sashiko-outbox-266745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 18/25] wifi: brcmax: add PHY and 20704 radio init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-19-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-19-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:52:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] wifi: brcmax: brcmax_set_chanspec() desyncs state on
  mid-switch failure
- [Low] wifi: brcmax: brcmax_smc_download() truncates table offset to
  u16
- [Low] wifi: brcmax: brcmax_cs_freq() duplicates
  ieee80211_channel_to_frequency()
--

commit 0e4d4bd094d34f076d1c8cd7fc3107b3fbb9da07
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add PHY and 20704 radio init

This commit adds the PHY, table, and 20704 radio register accessors,
radio power-on and calibration sequences, and intra-band chanspec
configuration for the brcmax driver.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/phy.c
> new file mode 100644
> index 0000000000000..05ae8af6a643e
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c

[ ... ]

> +void brcmax_smc_download(struct brcmax *bx)
> +{
> +	const struct brcmax_fw_sect *s =3D &bx->fw[BRCMAX_FW_SMC];
> +	size_t i;
> +	u16 v;

[ ... ]

> +	/* 48 bit entries, three little endian 16 bit words */
> +	for (i =3D 0; i + 6 <=3D s->len; i +=3D 6)
> +		brcmax_tbl_write(bx, ACPHY_TBL_SMC, i / 6, 48,
> +				 get_unaligned_le32(s->data + i) |
> +				 (u64)get_unaligned_le16(s->data + i + 4) << 32);

[Severity: Low]
Can i / 6 silently truncate to u16 here?

brcmax_fw_parse() only checks that BRCMAX_FW_SMC has a non-zero length
divisible by 6, so an oversized firmware section with more than 65536
entries wraps the u16 offset in brcmax_tbl_write() and overwrites earlier
SMC entries from offset 0.  Bounding the SMC section length in
brcmax_fw_parse() would reject such images up front.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c b/dr=
ivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
> new file mode 100644
> index 0000000000000..bab026a4fbcbd
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c

[ ... ]

> +static u32 brcmax_cs_freq(u16 cs)
> +{
> +	return (cs & CS_BAND_5G ? 5000 : 2407) + 5 * FIELD_GET(CS_CHAN, cs);
> +}

[Severity: Low]
Could this reuse ieee80211_channel_to_frequency() instead of open-coding
the conversion?

This linear formula produces wrong frequencies for 2.4 GHz channel 14
(2477 MHz instead of 2484 MHz) and 4.9 GHz channels 182..196, even though
pll_lo_2g[] and pll_lo_5g[] in radio20704.c explicitly list 2484 and
4945 MHz.

[ ... ]

> +int brcmax_set_chanspec(struct brcmax *bx, u16 cs)
> +{
> +	const struct brcmax_fw_sect *st =3D
> +		&bx->fw[bx->bw =3D=3D BRCMAX_BW_80 ? BRCMAX_FW_SEQ_S1_80 :
> +			bx->slice ? BRCMAX_FW_SEQ_S1 : BRCMAX_FW_SEQ_S0];
> +	bool enabled =3D bx->maccontrol & MCTL_EN_MAC;
> +	u16 stall;
> +	int ret, err;
> +
> +	lockdep_assert_held(&bx->lock);
> +	if (cs =3D=3D bx->chanspec)
> +		return 0;

[ ... ]

> +	ret =3D brcmax_radio_tune(bx, FIELD_GET(CS_CHAN, cs),
> +				brcmax_cs_freq(cs));
> +	if (ret)
> +		goto out;
> +	ret =3D brcmax_radio_vcocal(bx);
> +	if (ret)
> +		goto out;
> +	brcmax_phy_chan(bx, cs);
> +
> +	brcmax_resetcca(bx);
> +	ret =3D brcmax_dccal(bx);
> +	if (ret =3D=3D -ETIMEDOUT) {
> +		dev_warn(&bx->core->dev, "DC cal incomplete, going on\n");
> +		ret =3D 0;
> +	}
> +	if (ret)
> +		goto out;
> +	brcmax_resetcca(bx);
> +	ret =3D brcmax_rfseq(bx, BRCMAX_RFSEQ_RESET2RX) ?: brcmax_c2c_sync(bx) =
?:
> +	      brcmax_txgain_fixed(bx, st, cs);
> +	if (ret)
> +		goto out;
> +	brcmax_tpc_chanspec(bx, cs, brcmax_txgain_idx(cs));
> +
> +	bx->chanspec =3D cs;
> +	brcmax_tx_chanspec(bx);
> +out:
> +	brcmax_phy_mod(bx, ACPHY_STALL_CTL, BIT(0), stall);
> +	brcmax_stay_in_cs(bx, false);
> +	if (enabled) {
> +		err =3D brcmax_mac_enable(bx);
> +		ret =3D ret ?: err;
> +	}
> +	if (!ret)
> +		brcmax_tx_rate63(bx);
> +	return ret;
> +}

[Severity: Medium]
Can a mid-switch failure here leave the radio/PHY out of sync with
bx->chanspec?

If brcmax_radio_vcocal() times out or brcmax_txgain_fixed() fails its gain
table lookup, out: still re-enables the MAC with the new channel
programmed in hardware while bx->chanspec and ucode SHM remain on the old
channel.

Because bx->chanspec is unchanged, switching back to the old channel hits
the early return and becomes a no-op, leaving TX/RX broken until another
channel switch succeeds.  Validating the TX gain lookup before mutating
hardware and rolling back or invalidating bx->chanspec on error fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D18
