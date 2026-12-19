Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708391;
	b=0xXr+MuSNJ2qdrk8+4ly4HgoGb02IYM0MWGf2geUx7wRo6HplDycTmI4zgfDKU/yySKP
	 WwUX1uy7iEuxpmneUudR5fYxKH0sQlQ1S6/pAkRjsFQKQmGDJ//8gkREGlA8o+PU3TTvT
	 BLAJKQrtY9bpI7uEEyUmX9t1oRJos+z91VxEm7GW6X6BgfQKgxmSbRCoW7002ukjeGNZD
	 cV335KD6SIiLIxyhW0gTMvE6sZvs+yTaqUOym3fQ2hdiEjYUYuDEwE2rHjt+urCE5rK6m
	 yA1Qsv4tvstDOKIH0f0K5Dd7Dko7gMI2cYphvPs245frzMt4DoZHcwreHbbxme9ddMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yt0DY5SHc3pNGHhyA+mgCHfCRX7y7VB2q5ieLBzt9eg=;
	b=5XS6shgAXFQdmEQMA/htJGrwX+pOZli1lHNN7y8bcVQawRAwFu1YF3P3OC7Bod2B8CJ3
	 02fsgY8/bEOfuluDm0fs3BD7KoK7sJm9VScdMcKvgyCX18S167rhO+UP92bIgu4n79uTZ
	 Xa67QQfNOm6efZfeywurJUkUqLmn3ZB5NstH0rwFOB4hwDc4/jTTjhXDYLiCY0oxTXMhm
	 7TgpwLiiS24eg727XlpJBU1gwAkGKmADLpDzniozxoQl0XJz7VdY7baYzGY676eEW/ZY/
	 /KR2fsLkP/ZICCdUbqkepqB4H2NnS7rcOhjrmtnys3mCnPDjihnYTnRjJyrEVeq2G8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bG/xoeXr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E9D606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 19:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bG/xoeXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AC41F000D9;
	Sat, 19 Dec 2026 19:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708390;
	bh=Yt0DY5SHc3pNGHhyA+mgCHfCRX7y7VB2q5ieLBzt9eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bG/xoeXrZMWx3/9kQpq8vkOXlH+3nVLCa4D5cCv1AJJlG9uYBUbcmzyDK2xEBiuJ+
	 Ntzf0Bx2H9WFu4peir7G/93NIfNytaU0GEwFuvHiT0/stYEPIcB+hJxk3K911ZVD5B
	 fGNKIrYCVdt5RCzsVePe35OQOfWdy5cHEPUE1Pya2oMoOQGXlODdgvhpKVsScUNux/
	 g/rmaqKZyb90HZgT5kufqfNaPoOg/tkxLBuWSE1WdMPS7X5S2fZmfk4r6IBg83+DHm
	 QD/nxP3Ahb6V/FUQnshSglQ1XpBx9F2NwFMsu1u76JRCsl1SdhV4rJbm2NSYyVf55o
	 3Ie/kdUSJgZgw==
Message-ID: <sashiko-outbox-279783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261219192003.84129-4-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
 <20261219192003.84129-4-marek.vasut+renesas@mailbox.org>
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
Date: Sat, 19 Dec 2026 19:26:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: renesas: rcar-gen5-mpphy doc keeps 0x prefix before xxd -r
  -p
--

commit b302c36c481966c31534ca78930a25c832616545
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware

This commit adds documentation describing how to convert the Renesas R-Car
X5H Multi-Protocol PHY firmware from the datasheet spreadsheet into the
binary file expected by the driver.

> diff --git a/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmwar=
e.rst b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
> new file mode 100644
> index 0000000000000..ce2fba03de0da
> --- /dev/null
> +++ b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst

[ ... ]

> +.. code-block:: sh
> +
> +	$ libreoffice --headless --convert-to csv MPPHY_fw_offsetaddr_data_ver4=
p01a_patch0a.xlsx
> +	$ tail -n +3 MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.csv | cut -d ","=
 -f 3 | \
> +		sed 's@0x\(..\)\(..\)@0x\2\1@' | xxd -r -p > rcar_gen5_mp_phy.bin

[Severity: Low]
Should the sed replacement strip the 0x prefix (using @\2\1@ instead of
@0x\2\1@) before piping into xxd -r -p?

Plain reverse hexdump mode expects raw hex digits, and keeping 0x only works
on Vim xxd because it discards a pending nibble on the non-hex 'x'.  Other
implementations such as Toybox xxd keep the leading 0 as a nibble and skip
'x', corrupting the binary output and failing the sha256sum check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192003.8412=
9-1-marek.vasut+renesas@mailbox.org?part=3D3
