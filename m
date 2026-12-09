Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825069;
	b=DynMfwhA1LZ0HMb5J3cTNUO3sc+yFFAWSiDU+Mtb5tUAUBiOI+KuYAH3bkoDahHEilti
	 W2G/DlvbNFM+K8/ThXPquxokfv5/5cpwDxUDRpnIjGT7wiPyjQVpUp7LJoujQVH3Ka2rR
	 i3i92siqwIRtCLTOkhcHj8lbJnQ+LcXyOH4MiOuJzPpM0gR9fO+fGS0NpYe3NjH2FjwCp
	 HciTC3zsBrVm/mCIEdnAen0vfLeTVVySi40W+1s2d7EZTfAC9HRf/ImsAPIizRymerygT
	 gusN8T9ygbLT4epZD1L3u8PcE13f3XofegIyZ9N+WSjC7R1wvtkgfoxxT9psoeGmd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tcOfqIVO1AcXpbci71qRbrcGXJlbyo176OvuGsKlg1Q=;
	b=dVGfWS8ef86fzlr+0KfG7DsN6nLdnyQOjGJeqKNQQqQNo/u9ecvWqJa7IdY4ZxodRNfF
	 SrO2bQD8QhoI+KIhNnxA/Sp3C0a8SaGVwE2SMtB+zmxX00ynON0H6AH4woLvxkHv+3iHY
	 hdGPLMbUPPaJ+mfOIHeS6qSyQ+20OasYRnzDwVH6fiyHnDL5EO7ywGrIDwddctxxHCp9N
	 Xkkr60nmQ2Y+GwkPXSR4UxOonnc8sMCQ7RSoHCz88ztHCvpVSLU5g3W5HaUrYTmODSpKF
	 toOWiaYa1NSCY27q72RaBGEBtNi+feb+Pc1qwf4UZNc7hEQSuHiM3/g6zSUSofuZpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl8mbpNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA259606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl8mbpNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4FB1F0092B;
	Wed,  9 Dec 2026 14:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825069;
	bh=tcOfqIVO1AcXpbci71qRbrcGXJlbyo176OvuGsKlg1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kl8mbpNMjG8Dtm7ybK2rBZoSv4akCc9DKwd8X9FBE0RlRap0OvsoJqvpbMclhLgmJ
	 yZIQ0ZAsN/tO2g25wPMIoFxJJ2K1SHGSpNtY4Ec2cVjSNF1TtpcCWLFenaNfIwusR7
	 pL/UdS9Ix2ox5keRiz4eBIhOt7Ivrje4OxiUKiVOU6njkzH49i7NIHR8K/SV17EcAu
	 fTzbxeecG90zcjqMr0+EM4y82MGzVho6PLkVKND49XJdlSxkqh5o7FY9VMdjLXf5Gk
	 1IRFHFl/+owe7ldVHFfi/J79atucYSvKQte7VmL+ymUqx0iSPf82UdyBgk4E+5H3D0
	 pMQ/oVbHHnOkg==
Message-ID: <sashiko-outbox-258879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-5-ea3af72cf809@bootlin.com>
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
 <20261209-perso-ma35d1-upstream-dts-v3-5-ea3af72cf809@bootlin.com>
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
Date: Wed, 09 Dec 2026 14:04:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: nuvoton: extraneous Fixes trailer citing driver
  commit 691521a367cf
--

commit cf1e47760ae7b44af7e73b223e4bf1a1634303be
Author: Miquel Raynal <miquel.raynal@bootlin.com>

> arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
>
> The clock controller takes its two crystal oscillator inputs from the
> board: HXT and LXT. The LXT crystal is not described at all: add the
> fixed clock node for it and reference both inputs from the clock
> controller node, with their respective clock-names.
>
> Fixes: 691521a367cf ("clk: nuvoton: Add clock driver for ma35d1 clock con=
troller")
> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

[Severity: Low]
Should the Fixes tag for 691521a367cf ("clk: nuvoton: Add clock driver for
ma35d1 clock controller") be dropped?

That commit only added the clock driver under drivers/clk/ and did not touch
any devicetree files or look up hxt/lxt by clock-names.  The devicetree fil=
es
updated here were all introduced by b69af0984732 ("arm64: dts: nuvoton: Add
initial ma35d1 device tree"), which is already cited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-perso-ma35=
d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com?part=3D5
