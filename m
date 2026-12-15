Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331398;
	b=gxIwrVbykxv/kT/RSbVu4+URTQuGwJOnJZ7ssVNMH5j5dpUo2kmUnxqX2Xk8blKCcLxv
	 2GViZf4Uf2QRyNCGt6Ptt64BGJ/RrXp4RzUuYWXAEZjNlOXz/YvPhKAx9I4n2G0ZUhNkA
	 vGD4PboTATskqgv5MaL4aNUaXo+69fYeglZV2aau1ZALExcqQTRVZQEZxSURMu7bSnmOZ
	 XPZBaAQffIHkqx80gV5Bm7Ihdjy+QEEN4DnNSatQJsXIPcCd7Nr8gZLQrXe74kMM0EbN5
	 M8J7+JxpShZYFcLuBLOxZyiCgcVqg0h5t5h5spTOBi2OVvaHdFGVrVv484VqO1n2hsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MpjuOjaRkctKNdJ4b6/gIzFqkhPzq1XSZVPh9HxZAmU=;
	b=Wcbv5XY28OJxkMgz1I6xqnw0rSX8+hQgN63oFmqmYQ2hTcDbiCNj0c+HiQTai6C7uEek
	 BrG6ns4G8NDX4BM9NZQcS4pW5h5NJlTzK6Ewp1TSBIzg5ZP6Ck3pCgIjr6zesq9ZdZeKV
	 WQRdYNl8H0b8/8qVyaoUrkvWOlAk5v0NKqNby77FUXmiV0AqHOjdVG1n7yUHvqyuCObpM
	 cZ/kLBVB4OrOov2IpdAi3QIxRPyTavZQ0h6zJLGQQDhilguY3xQAx9c+U2WSbEeRVFKFK
	 FBbTmQdsED3Kap3JLGmsznGD4uluH5rpCbOfV3RfkLpgrQ5icRkf5zUv8bbCI65340Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZGQc3BC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF884606A33C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZGQc3BC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856721F01565;
	Tue, 15 Dec 2026 10:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331398;
	bh=MpjuOjaRkctKNdJ4b6/gIzFqkhPzq1XSZVPh9HxZAmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZGQc3BCu9AqPWzylc4uegZNk4HeuWzNltQxXogcrAgsVq5f7h1qPPYVEMXiJjVQh
	 2Z0Yf0e4pFMz0d+lMpSGf4eHNdpp0SMZq+yJkF7RYiNxiVecHFsxNNNtQsfgzmSZFZ
	 Os54IkN9m/7JTiNCoum0myteYiWnGoChqFVXs2hoRVB6vC4JqpDQPbmmfkj4TUCovP
	 vi9IzTU+/MQwtVEIUUKbWltimNxpbZ+qZYMkQ9v/UXhFoEa6n1MqW9IGXQPiKuc4gw
	 LwLN4ZtXVX8/v0iBQMvpvBonX6h+ZyLEAT1neOOsC2pW04h+eCkYA5o/mBkZTc6pMo
	 qIQxM5Ls9NBnA==
Message-ID: <sashiko-outbox-270405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v30 2/3] net: phy: add
 genphy_c45_pma_test_mode() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214104254.2019202-3-kyle.switch@motor-comm.com>
References: <20261214104254.2019202-1-kyle.switch@motor-comm.com>
 <20261214104254.2019202-3-kyle.switch@motor-comm.com>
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
Date: Tue, 15 Dec 2026 10:43:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: phy: genphy_c45_pma_test_mode() allows freq bits outside
  Test Mode 4
- [Low] net: phy: expose unused MDIO_PMA_10GBT_TESTFREQ_RESERVED macros
  in uAPI
--

commit 5bd39fb87305c4c4c3ed2b5bd56f0a833f2c9523
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: phy: add genphy_c45_pma_test_mode() helper

This commit adds the exported genphy_c45_pma_test_mode() helper to
program the 10GBASE-T PMA test mode control register (1.132), along with
the corresponding MDIO_PMA_10GBT_TESTMODE_* and
MDIO_PMA_10GBT_TESTFREQ_* uAPI definitions.

> diff --git a/drivers/net/phy/phy-c45.c b/drivers/net/phy/phy-c45.c
> index 828af4c4e9d4c..e88b57979ab36 100644
> --- a/drivers/net/phy/phy-c45.c
> +++ b/drivers/net/phy/phy-c45.c

[ ... ]

> + * @test_mode must be one of the MDIO_PMA_10GBT_TESTMODE_* values. For
> + * modes other than Test Mode 4, bits 12:10 are left unchanged. Test
> + * Mode 4 requires a valid frequency selector to be OR'ed in, using one
> + * of MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1..5; the reserved encodings
> + * 000, 011 and 111 are rejected.
> + *
> + * Return: 0 on success, -EINVAL for an invalid mode or frequency
> + * selector, or a negative error code on register access failure.
> + */
> +int genphy_c45_pma_test_mode(struct phy_device *phydev, u16 test_mode)
> +{
> +	u16 mode =3D test_mode & MDIO_PMA_10GBT_TESTMODE_MASK;
> +	u16 freq =3D test_mode & MDIO_PMA_10GBT_TESTFREQ_MASK;
> +	u16 mask =3D MDIO_PMA_10GBT_TESTMODE_MASK;
> +	u16 val;
> +
> +	/* Reject bits outside the two supported fields. */
> +	if (test_mode & ~(MDIO_PMA_10GBT_TESTMODE_MASK |
> +			  MDIO_PMA_10GBT_TESTFREQ_MASK))
> +		return -EINVAL;
> +
> +	if (freq) {
> +		switch (freq) {
> +		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1:
> +		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_2:
> +		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_3:
> +		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_4:
> +		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_5:
> +			break;
> +		default:
> +			return -EINVAL;	/* 011 or 111 */
> +		}
> +		mask |=3D MDIO_PMA_10GBT_TESTFREQ_MASK;
> +	} else if (mode =3D=3D MDIO_PMA_10GBT_TESTMODE_4) {
> +		return -EINVAL;		/* Test Mode 4 needs a frequency */
> +	}
> +
> +	val =3D mode | freq;
> +
> +	return phy_modify_mmd(phydev, MDIO_MMD_PMAPMD, MDIO_PMA_10GBT_TESTMODE,
> +			      mask, val);
> +}

[Severity: Low]
Should genphy_c45_pma_test_mode() reject a non-zero freq when mode is not
MDIO_PMA_10GBT_TESTMODE_4?

Both the commit message and kernel-doc state that modes other than Test
Mode 4 leave bits 12:10 unchanged, but the if (freq) branch does not check
mode.  Passing a bare MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_* constant
without OR'ing MDIO_PMA_10GBT_TESTMODE_4 decodes as
MDIO_PMA_10GBT_TESTMODE_NORMAL (0x0000), overwrites bits 12:10, and
returns 0 instead of -EINVAL.

Checking mode =3D=3D MDIO_PMA_10GBT_TESTMODE_4 first and returning -EINVAL =
in
an else if (freq) branch would enforce the documented behavior.

> diff --git a/include/uapi/linux/mdio.h b/include/uapi/linux/mdio.h
> index 2806f60ed1054..9b6f3e7b1dab0 100644
> --- a/include/uapi/linux/mdio.h
> +++ b/include/uapi/linux/mdio.h

[ ... ]

> +/* PMA 10GBASE-T Transmitter test frequencies (valid in Test Mode 4) */
> +#define MDIO_PMA_10GBT_TESTFREQ_MASK		0x1C00
> +#define MDIO_PMA_10GBT_TESTFREQ_RESERVED_0	0x0000	/* 000 =3D Reserved */
> +#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1	0x0400	/* 001: 47 / 53   */
> +#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_2	0x0800	/* 010: 101 / 103 */
> +#define MDIO_PMA_10GBT_TESTFREQ_RESERVED_3	0x0C00	/* 011 =3D Reserved */
> +#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_3	0x1000	/* 100: 179 / 181 */
> +#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_4	0x1400	/* 101: 277 / 281 */
> +#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_5	0x1800	/* 110: 397 / 401 */
> +#define MDIO_PMA_10GBT_TESTFREQ_RESERVED_7	0x1C00	/* 111 =3D Reserved */

[Severity: Low]
Is it necessary to expose the unused MDIO_PMA_10GBT_TESTFREQ_RESERVED_0,
_3, and _7 macros in the uAPI header?

Because include/uapi/linux/mdio.h is permanent userspace ABI, these names
cannot be removed later if a future IEEE 802.3 amendment assigns meanings
to those encodings.

Defining MDIO_PMA_10GBT_TESTFREQ_RESERVED_0 as 0x0000 also aliases
omitting the frequency selector in the single-u16 test_mode bitmask, so
OR'ing it with a non-Mode-4 mode succeeds while _RESERVED_3 and
_RESERVED_7 return -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104254.2019=
202-1-kyle.switch@motor-comm.com?part=3D2
