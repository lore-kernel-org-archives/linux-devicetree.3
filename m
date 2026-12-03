Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280146;
	b=KqPoWjSQ4ATmUIztMcMyq5W56BKwtvf2ImLMilZ1l20m5Z2We2Zb8tOZn1CBiJvB4t7O
	 rCrdMIlEUSozkH/BrrE7sYoQ/kGyjZA1haxTfEkgz7feZy3Ockt3iQNWn9e7ff1au4x++
	 ZX0p+fwuTx2a01l8J9Z0v23A8D+JZA4SMURtGVvT5DmhlZFRdFUugkhlxjjB5zncr6Di0
	 jPwxudGj97UJTFO2NKAsEbdhU5XVQQ3m9V79GTE8qxM0iSWij8uno60tSr1HDd7ky6MnO
	 G4fdhWSYzmqQ2MUEr2YbxvdTsg0wM/9pYy2EJEYXIh7PibPwWPugBkUM1F39F861rgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=24x5FSZEfgYabxy/0Vu+RyWVUZmQfLiwSZ8F57/3V0w=;
	b=rCyK66l7EXiJPA7URb+T9iCXU1Hv4ClFbfGugyVGl6fDdzkrDtKGZBi63+tCeUufYgpC
	 zF4LEGLH99FNASDiZSi84CSr0nZD0clSyDtz/+2fo2CPpmHfR7uhXEIYENZgPjmNxPafN
	 Or1AarfeEtQ7LhYkkaR5NBanztU1uKF8TQxKzO+L78FxDiyI30zf4RkLt3GjqYlNQv84F
	 ceU0nadycxKbPtlQTcwFOtxkBXjk+wrz6TTXjfHGgwLEwqYwrA6o3PCzgqki97RJpB/id
	 eqKFydLSWo0IR1059Ah0N8GIzba35jKOHuyH3MaVAiKYhqdDVbj1/i7uIAkcTDemXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=antT5tsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140CE606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=antT5tsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46831F000C1;
	Thu,  3 Dec 2026 06:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280145;
	bh=24x5FSZEfgYabxy/0Vu+RyWVUZmQfLiwSZ8F57/3V0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=antT5tsbutq6cjlJ9t6koqe6TbJ4WZqAYi8zkYW3ROWMCEhTebz/hdvUpMlbejdM5
	 2saObukweiiITGycfNw64PeqsSmrjno4BdHtPCky+I1l76eJnObcf/D4gK999V6HbZ
	 hiM0fbJKKoa/L1JJwo4JRMsg+4P2arDCYuNt+mNcnQrqyLsl2Kv2uCmA/VjBhYw3WY
	 JmVQVM3TVsJqIHeCOrun7uzd+2Pg2hjz2R7Kv+b67TuU4t40ylmySEXPDiFre2mcYc
	 2jLEy61F7OZJDs1cyCVN0DDJx1ZZ8C7SlY//hY5I2fuOBw3pHLk5Kn6z1/JjI0ivUh
	 FvpXpbFTOmQtQ==
Message-ID: <sashiko-outbox-247242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] arm64: dts: qcom: ipq5424: add reset to SDHC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kathiravan Thirumoorthy" <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-ipq_sdhc_reset-v1-2-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
 <20261203-ipq_sdhc_reset-v1-2-eaf221188ac8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:42:25 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: ipq5424: missing Fixes trailer for SDHC reset
  fix
--

commit 6a8efb83f52a4b465957eaa60f85146480925aad
Author: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

> arm64: dts: qcom: ipq5424: add reset to SDHC
>
> Add the reset to the SDHCI controller node, so the controller can be
> reset to avoid timeout issues caused by the configuration left behind
> by the bootloader.
>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualc=
omm.com>

[Severity: Low]
This looks like a bug fix for SDHCI timeout issues on IPQ5424.  Should this
include:

  Fixes: 1a91d2a6021e ("arm64: dts: qcom: add IPQ5424 SoC and rdp466 board =
support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ipq_sdhc_r=
eset-v1-0-eaf221188ac8@oss.qualcomm.com?part=3D2
