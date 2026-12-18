Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631799;
	b=wudBkxq54OfaO0IFx6ZEo6Ig9HTose16VQZ4Rv1rrlXRZ8pe2RokYfI0XNgCJcnEnhsX
	 ki8YMaSiJWDJlB2syHI0NVF+wUHdyt4PGTmofjE6okw6mJtHPO7PPLRhj6bdmAMnuvgZX
	 Y9QWllksuC7N0H3TCzHm03aMBU9+RVRj2y30lpVZWZI6NaOy5+uZEd8xvhr9dicwKtzjx
	 7HrkbI5Vu5FYFpvrVqKMMhrxkmzckucBRZxkNYw1i7xpjEdLE0Q0MJtfaYz4CWLAf8tCE
	 pW4FPw81sfWsw0QjjRd4Tecm+xdbZdMv0giK2hRe0RhB5/OaWY1lpVddfSV0A/1ZAHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DeCJTOcUs3Gq5XVaV6xLL0jHlJkH1csPvgLVkNms/ek=;
	b=OHwnSRYwhZN6noFhqCjd3uqANJxmbfEdbIgHRc92vfkkgHEiE0a5dIqCK48A+Y8zup92
	 aVXCps+grVryy2Q367epgDAfdClZAvYkCEKdYKakRK4eF4PTu/9jO/mQnyX+k/ytlgtYK
	 /EBWuUGFmu8V4dpcMXxMr6wY2k9LXy0vep7YgZ6TUAeuPixWRhSBJdJIM77jeVXhdv212
	 FNIoCgPQGTFJcbcqLUi0IyZ637daEgqSfSvt3oA5SjEuhdn8Alg4kNC+HUkqSeYy+A2ic
	 E0uxZALAWPL0jMf6DNTUWZwmzI1JgxrSEg/Dt5rLaKaOmBGBoZr3wwxJK5dPoDs/drA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtZZzXSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E963606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtZZzXSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0CFC1F000D9;
	Fri, 18 Dec 2026 22:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631799;
	bh=DeCJTOcUs3Gq5XVaV6xLL0jHlJkH1csPvgLVkNms/ek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BtZZzXShEv1iE39EgPXKrr53UlJZdxqnsxDQkVnNT4sstv3aoYeDt2pxiKqMRjzfr
	 +LAnaMlRRycAL48bh7lJ9PxRXLceh8Dugp7fKhN12L7XJe1NlRS6chJgW4KwKXLVBG
	 HYMEQyYOxMPlU7m0096URONIjrF0XjePABoHbu9MGK00g6ldI6raNgmehl/At/HUl1
	 nl3CelgLRmwyOCFAkJE5MbkWR3BOz8uIRwEKr3U32y6ZTFSXk79GR0kEmYSNWUFpYU
	 To0lCNz5AjmPpwjIN3XJ0LKu/Mtrzb2p1uNHzNxH5rdtFXEuvbFNkQmzPzAVxUyBM2
	 sxec9EnFGnRPA==
Message-ID: <sashiko-outbox-278722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218220333.547237-4-marek.vasut+renesas@mailbox.org>
References: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
 <20261218220333.547237-4-marek.vasut+renesas@mailbox.org>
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
Date: Fri, 18 Dec 2026 22:09:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: renesas: rcar-gen5-mpphy doc keeps 0x prefix before xxd -r
  -p
--

commit 816f086651bfcf4a9917aa600b30fd91717f5067
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware

This commit adds documentation explaining how to extract and convert the
Renesas R-Car X5H Multi-Protocol PHY firmware from the datasheet
spreadsheet into the binary file expected by the driver.

> diff --git a/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmwar=
e.rst b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
> new file mode 100644
> index 0000000000000..ce2fba03de0da
> --- /dev/null
> +++ b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
> @@ -0,0 +1,33 @@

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
@0x\2\1@) before piping to xxd -r -p?

xxd -r -p expects plain hexadecimal digits without 0x prefixes.  Vim's
xxd happens to produce the expected bytes only because encountering x
resets the pending nibble and drops the preceding 0.

Other implementations such as Toybox xxd parse the leading 0 of each 0x
as a hex nibble and skip x, shifting alternating words by 4 bits and
corrupting rcar_gen5_mp_phy.bin.  Dropping the 0x prefix keeps the same
output and checksum on Vim's xxd while working across implementations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218220333.5472=
37-1-marek.vasut+renesas@mailbox.org?part=3D3
