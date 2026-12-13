Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162636;
	b=x08SqGBEO1QZePrZXfN6jo4KnGRN35NFBLUMuGOQKsIAEH3ZteIYaL01lnjMZYomqE/P
	 FsiG0oJEEBuL/vUs/gfU7Sa1xlPv/taGS6hZcwPXmgABRwcfQM9Sn0aOd/t+v4NS+T+/I
	 QU3g3I4ujSEUu49VezZQAwHESCYEnqnuRExfrpDRQx8QoiCERVd3IXbeKG7KgyovSslVc
	 EusRFhiZWdjtUBH4Xe562rN7/bDFMzwynJ9TrTa+hx3aSbZ/dPTfvMvijwiYoIhbohbn3
	 2m27wVpInbiDnox2ga5LPRAWAmpLL6kQVqfwyKJL6oiNQ1oJLV+CC1QoyX1tVrtthRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/waFhAxLICigVfz+I+e2dVotgh0kWaCGLAEwBcPs+Qg=;
	b=FF9dviKjbIjWJe3cb8EaEFHAJZajOAu6ylmYY0kvNE0Cgtd/lRltgmMFPkKzrH4X0m0H
	 sBa9uafyEgXEqvN/IMgHxuptqDZa75DSrvAif38JZmVXEnq2y/uyfAOtDq6nqhw3SLEgG
	 RFtvoUadWE0Sw5RGqUo+6qR/QWiCNnYD5AVa4MxHTNO5mI/kwDouU3tkQRckJQ52GxlZV
	 OWdC0/idltNPWpjqp8gL4+u7G6NMb/Y5uxfFBdOFMCFtu4D1GAU9ZYB2U8WdQutyGKBLT
	 3llLKmFTo9X0rzW7TnbcXx4erdAldiP61+GXp08XAiC+gagryqhd5iSVTshMuqAMG5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IN12Su8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EB1606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IN12Su8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C68B1F00936;
	Sun, 13 Dec 2026 11:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162636;
	bh=/waFhAxLICigVfz+I+e2dVotgh0kWaCGLAEwBcPs+Qg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IN12Su8tX2VrR35/rgOZ1VTUv2FL3alh99xR/ujHLPQrk0UqhIExe5HzlJ2qn0Y+m
	 X0hhc/Eq9rUq7fIp6fEWr/Sm+yau+zIZUnx0tKB6/i7pkXfjPq62Yi353XLHs0DNeF
	 8AyGdER2gOhggFkGadB9REZv5W3Zoj21mQWb9oCN9LLyvBz5ge+8PCGI+cCr3f78uB
	 hGERRUlD0KGXFQkCJ0MesG0Ra9eJG8Xckm/uNS78HQSCV+YLGaENje+q3ZCSU0X8bS
	 he8WYvsQl/S3QQ2ZL+XhTUeO77FJMTsyfwUpSO/0byaT086VFNi6BQKHF7ENfdyI5N
	 /TZQsmJOZ0pGA==
Message-ID: <sashiko-outbox-266743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 20/25] wifi: brcmax: add TX power control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-21-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-21-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:50:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] wifi: brcmax: brcmax_low_rate_adc() clobbers caller
  ACPHY_STALL_FORCE
- [Low] wifi: brcmax: brcmax_tbl_write_stalled() duplicates
  brcmax_tbl_write()
- [Low] wifi: brcmax: signed left shift of negative PA param in
  brcmax_estpwr()
--

commit b5bd76e83165fe30268bbfd05d1b607c138d61f6
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add TX power control

This commit adds hardware TX power control for brcmax, building the
estimated-power LUT from firmware PA parameters, measuring idle TSSI per
channel, and setting per-chain power targets from mac80211.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/tpc.c
> new file mode 100644
> index 0000000000000..2029b3900e520
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c

[ ... ]

> +/* est power in qdBm at LUT index i, vendor fit type 0 */
> +static u8 brcmax_estpwr(s32 a, s32 b, s32 c, s32 d, s32 i)
> +{
> +	s32 est =3D ((i * b) / 2 + (a << 7) + (i * i * c) / 128 +
> +		   (i * d) / (i - 128)) >> 13;
> +
> +	return clamp(est, 0, 127);
> +}

[Severity: Low]
Can (a << 7) left-shift a negative signed value here?

brcmax_pa_get() reads signed 16-bit PA coefficients from PAPARAMS and
passes them sign-extended into brcmax_estpwr().  When a is negative,
(a << 7) is undefined behavior and triggers a CONFIG_UBSAN_SHIFT warning.

Using (a * 128) computes the same value without shifting a negative
signed integer.

[ ... ]

> +static void brcmax_tbl_write_stalled(struct brcmax *bx, u16 id, u16 off,
> +				     u16 val)
> +{
> +	u16 stall =3D brcmax_phy_read(bx, ACPHY_STALL_CTL);
> +
> +	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
> +	brcmax_tbl_write(bx, id, off, 16, val);
> +	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
> +}

[Severity: Low]
Is brcmax_tbl_write_stalled() needed here?

brcmax_tbl_write() in phy.c already saves, asserts, and restores
ACPHY_STALL_DIS via brcmax_tbl_begin() and brcmax_tbl_end(), so callers
in brcmax_idle_tssi_core() can call brcmax_tbl_write() directly without
the redundant register accesses.

[ ... ]

> +/* low rate ADC mode of rev 51, vendor low_rate_adc_enable_acphy() */
> +static void brcmax_low_rate_adc(struct brcmax *bx, bool on)
> +{
> +	static const u16 regs[] =3D { 0x1632, 0x1653, 0x1832, 0x1853 };
> +	unsigned int i;
> +
> +	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_FORCE,
> +		       ACPHY_STALL_FORCE);
> +	for (i =3D 0; i < ARRAY_SIZE(regs); i++)
> +		brcmax_phy_mod(bx, regs[i], BIT(0), on ? BIT(0) : 0);
> +	brcmax_phy_mod(bx, 0x175, BIT(12), on ? BIT(12) : 0);
> +	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_FORCE, 0);
> +}

[Severity: Medium]
Does clearing ACPHY_STALL_FORCE unconditionally clobber the stall bit
held by brcmax_set_chanspec()?

brcmax_set_chanspec() asserts BIT(0) of ACPHY_STALL_CTL before calling
brcmax_tpc_chanspec() -> brcmax_idle_tssi() -> brcmax_idle_tssi_core() ->
brcmax_low_rate_adc(), and keeps it set until the end of the channel
switch.

brcmax_idle_tssi_core() only restores ACPHY_STALL_DIS (BIT(1)) from s19e,
leaving ACPHY_STALL_FORCE cleared through the rest of TPC setup and
brcmax_tx_chanspec(), which risks PHY state glitches.

Saving ACPHY_STALL_CTL in brcmax_low_rate_adc() and restoring
ACPHY_STALL_FORCE from the saved value (as brcmax_dccal() does) would
preserve the caller's stall state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D20
