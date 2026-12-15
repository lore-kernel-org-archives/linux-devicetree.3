Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360866;
	b=t1JrtN4pju9o4MKVnEsknCuyIrVCt6rgTi+m9T/HPWBnuo96GnXP3hLH8bsdYUMcWFoY
	 uezDqBQ+axtkVOSqZUh6sp7UUx99KO5W98qQaY5S+/XWEEMHOEmNO5kldLZe0hdXR9rIV
	 BhB1L6VLnBgDjEoFOhT07bSFyYj2F/4wPadHc2caXGxxxsWjn0VzXDg2P4OECm6o/HlHy
	 z+HiMih+gM3NgwQJPhxY4e2K9H3EwCgEP+nu32wWh3IO5lhnYRZJfQ9ZQH643o/F59LzX
	 AuFCahPaIMf1ClxsT+uGIqDMKeX0Er5GJJYKXGdSEi+Oe/LUIiZu9/MPdodgPyKisTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=175jL6JAID8TKBMDtfEi38gFDFit7+7If0q2R358iD8=;
	b=MYM94GJsMJLZ1l011QkcXtc6mqrtrBeZIxS2Vd2onsqgbjy78J1txw6/oncIausmPKm7
	 KLNsV0X+p2bWu0WTPU3SxBS4x9IIvuIpzXjgWtc8MOyip4q9Sb/yLlW469o+JBKByuxz6
	 0Erl1n8dvqzlywULRSket1kKZM4jcoPyqfRE1m0VLeORt4H1ddYBFNeIcr30LeEFsxknP
	 cFY2fhCo9LJn4wBPL9rO9jc/XJPd4bskf8xmWswQuwmHq0o/++vuLudRyvsUG5yJeidmm
	 DAe4DmEod1Y8ZvGpdkRKN0T/c8SLUm7e/2cMXLUYzlnYi2m40RHtSxJGvOoFMikBlQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgd8CMvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C350606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgd8CMvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F911F01564;
	Tue, 15 Dec 2026 18:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360866;
	bh=175jL6JAID8TKBMDtfEi38gFDFit7+7If0q2R358iD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xgd8CMvm7sSkzfS6JpO0aAugzzw4rTk4NOblLEH4ysMMfc4+/L3QXJL7gqKsD5Mix
	 btuWYDm9vgJz+XyaU97JpzS5QtTmqrB38aycva1cGd1xxf0oogXCjz/eicO6MRgqtZ
	 zX36B3HtTW1JfiFCWJjUK2V5qzzb2MlaJf2aSc1rr+LwEVcj7b4TDiCqJMxssVM+dR
	 9+5ATaF3305w8r3NzJR6AM85yujsDn/e7yc8N53A0LDnwtINED5PcTil/3DripzOWq
	 kLAyDXFpHLyLzVX/X06BXXZ1nb0Z5Iknfx+wfsvJFgjT5QoNgBjY/ND7PlBJcQGUn3
	 gfBBFMgUcWVXg==
Message-ID: <sashiko-outbox-271285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261215184723.332083-4-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-4-marek.vasut+renesas@mailbox.org>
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
Date: Tue, 15 Dec 2026 18:54:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: renesas: rcar-gen5-mpphy doc keeps 0x prefix before xxd -r
  -p
--

commit 1ff74d973fc9d0d10ef8355505c55a5600f31f68
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware

This commit adds documentation explaining how to extract and convert the
Renesas R-Car X5H Multi-Protocol PHY firmware from the datasheet
spreadsheet into a binary file.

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
Should the sed replacement strip the 0x prefix instead of keeping it
before piping to xxd -r -p?

Plain reverse mode expects raw hex digits without 0x prefixes.  Keeping
0x only works on Vim's xxd because it drops a single hex digit followed
by a non-hex character.  On other implementations such as Toybox xxd,
the leading 0 is consumed as a nibble, corrupting the binary output.

Changing the command to sed 's@0x\(..\)\(..\)@\2\1@' produces the same
binary on Vim xxd and works across other xxd implementations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184723.3320=
83-1-marek.vasut+renesas@mailbox.org?part=3D3
