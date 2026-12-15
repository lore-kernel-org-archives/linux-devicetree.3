Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374822;
	b=QaYKrbFvqCsYTppjM722m1J2gD78E5SjGzy+kWckdBeuS+SB/6GzYQx+y6Vm1TxZ/W1D
	 FrH+8F8linaLNWFyO7Jmum9L5Vplau95RR1nhK0jXw1tYioXsiGzaFH35Rre+UhA72EAQ
	 zCv9nezc+3dXBvU6+CQtXgFeYQjXxwSpN2YfNGWuo1oaiA/9zrsBzKK3cV4iiwVzHQDx1
	 a8GkYMxQsEyszmwOCyiKOwt+U1Jaty/5/BOWv3+6L+en+mpcnOV84vRQjDTZ1LfI5uRSS
	 GrH0FQ0KMQQJoTYYRYK0M55SYeHEmb5EVK3meNSSj6hVsG2qwyd+OTPWMZv14mBQvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FzonQwPCiM6k2IYq0EXI9Grvb/xZu4XMDW4COVcv2Bo=;
	b=MoJn0iq8n1rwCJop6eG0il5R0nZMzvorZG6yJGKQBSJeI35ZEX6XcN5LfmzybTB0T3tp
	 ysTcVSnKdXnh4y4cNFO0TZEHzqAM1C/JF/aFT6rfiinYaGITeQOeanZjOiDal6oXNfkRB
	 K/m/EBA0OA62Fq0Qh5u/a/GCAiSu51EqFRJbhmZs9aLieNtm17Wn+KIzsnm1+HvgAyiBi
	 YXwGVz500cgmrcJ/2rpVOA1WYzAV+3Fvc+0ZQtyTdaYvWqPaPPtKZY93oBJXCc1mw+7UW
	 AOV6DJPnd0YgnR7/JKlZgZbKrMs2/52j3aM1bJcWjULqPkuYlFcxXaukkPE4Ye0u5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp5WzisI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06A0606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp5WzisI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF061F00936;
	Tue, 15 Dec 2026 22:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374822;
	bh=FzonQwPCiM6k2IYq0EXI9Grvb/xZu4XMDW4COVcv2Bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xp5WzisI/4Rc3yqgJd29sgac/5Z9cTPIDN8bs2Y1VBqXLg642So7oSDz9gsGND65Y
	 rtLQGCxnWnRIW49BWTIUyH7pFYVKn4hU+VA2fUhkx1u7GDkas+xsRkjrMsr3r6BfZH
	 Wrw11+jqV5DbHDhuvRoTIlEpsxjx67kySqBNZs3izrd+uxYb9l8g8ehvArlvy8d/nJ
	 AcSPlmufu8FM9wdVjkY7rO5p3KKHlL2oyBNcXOid+hJFGvsdFridkIT6VObVULPme8
	 BmaWelmzUYxA22XD3Cz4mHNHbF7M2qtjCBchKnS06o66MPIYfAxxIARBrwX5JeGUdh
	 C1Dp05SxiXofw==
Message-ID: <sashiko-outbox-271534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] arm64: dts: amlogic: t7: khadas-vim4: describe the
 eMMC reset line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-2-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-2-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 22:47:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: amlogic: missing Fixes trailer for commit
  003080cf2c4a
--

commit 9d98f039658ce22eca61f1712f1b324f5d6b49ee
Author: Lucas Tanure <tanure@linux.com>

> arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
>
> The eMMC reset pin is wired to GPIOB_9 through a 0 ohm resistor, but
> the device tree does not mention it, so Linux never resets the chip. It
> takes the card in whatever state the bootloader or the previous kernel
> left it in, which is what a warm reboot or a crashed kernel hands over.
>
> Every other Amlogic board with an eMMC describes this line through
> mmc-pwrseq-emmc, which pulses it before the card is initialised. Do the
> same here.
>
> Signed-off-by: Lucas Tanure <tanure@linux.com>

[Severity: Low]
This fixes the missing eMMC reset power sequence on &sd_emmc_c, which
was enabled with always-on supply regulators without mmc-pwrseq.  Should
this include:

  Fixes: 003080cf2c4a ("arm64: dts: amlogic: t7: khadas-vim4: Add MMC nodes=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215224031.2920=
08-1-tanure@linux.com?part=3D1
