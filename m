Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929906;
	b=JQj8buyGw8zvunoHjflMrU9XCXTs0WuiQY1EC4YahYP2g6VgfWWz3JNQ/14S/7IYDyXe
	 Ca4bhSTPZD3US2WOHmfuMh2PFEixLlpwhNOB06yWs6ky5m14d8Gg282VAR8A9ced4BKzS
	 VGl2mxfvjotyY5dqdFTxzaZbUvjcEZqwu2jm5zNCwJOZtkMvel4vL6P6OD71if2lq2hQa
	 2c/XqiOt42JdoYdV4bfh+GUifb5jFYJgOdCfVoTd/hOHe/CeabA1S19SAW8CF/Rw8K4+3
	 DU7h+RYKNOr99dmdRq3FAhW4rRsa0w/KB6DhC56gugaLy+AghCa1PYIjKbzkwvPFvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jsrc2REeM4nnGiZ9qClIBcYOZ4vuvrnfHuEpXzR9SYQ=;
	b=Vp2WVEY/7dknpz6u2eH6l/RVkjT6C/uCBtWxAmkd/01LlACXAEriIfvlILMjCQZpR7wG
	 CZeW/emoxejHh2LR6PZah1YZsZqzzx4bsargaiBMPN5Z5gBhiD4QeowfSUuglfOgrSRNV
	 MdsPGWeKYWbHsujBl7s4iL3hSqdQW/dh8yoGM2Bdm7sEgKANcBqs/xKtJWe4P+S3dRQiN
	 S1zFcU1tO/lh2cqli6R4eWgPVDOZkvN4+Pp9RpXaZXCZzqCUA4jHhxu+Wl7gJFk8pKsBb
	 xRDDLfwY6oNfc4I6XtTQ+h8K/LBLpCSax504Py2x0ijcC5nn+9Hxeg+jJ36rlut7yFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn0djFdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C6E606A31A;
	Tue, 22 Dec 2026 08:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn0djFdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2EE1F000D9;
	Tue, 22 Dec 2026 08:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929905;
	bh=Jsrc2REeM4nnGiZ9qClIBcYOZ4vuvrnfHuEpXzR9SYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nn0djFdDh7LJGCwy8fC5OV6fgaKsEAGyWzK29zkpzoWj+kFDaGHP5Vc9oG/PpFeDu
	 aG9lyLMVlrCypEDGx2xStEuX6wTmczN5Iz1urYS91hOHf/l43avFJikMRGJLcd1bMU
	 t90HRETyueeodH8w/cqGJmhO6eaZDuEPyPzDj2lWxhM1gfbWeRONKdmvhr4dlZAOWh
	 Z1BetfTe4x/PGm/kTvnuuzTbSGFgCwtwm6ZqrwGQpli9dqAZ4F97jKPR0Z/s/od8Fc
	 k90Lt/nJOCSqftsZUatvO7OB5Dv5Ymk7YpSmVIwOMwuOcVRrG+sD3P/AL0+GxDYJT8
	 LowprJhivv3nA==
Message-ID: <sashiko-outbox-284033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: nord: Add vdda-qref supply to
 PCIe PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hariharan Sreedhar" <hariharan.sreedhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 08:58:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: nord: commit message misstates vdda-qref
  shared supplies
- [Low] arm64: dts: qcom: nord: missing Fixes trailers for pcie_phy
  supply fix
--

commit f8a0416feaee84153a167ba491ad7d0ccf6a33f9
Author: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

> arm64: dts: qcom: nord: Add vdda-qref supply to PCIe PHY
>
> The PCIe PHY on the Nord RRD and Ride embedded boards does not describe
> the supply of the QREF block that generates the PCIe reference clock, so
> the driver cannot vote for it.
>
> Add the vdda-qref supply to the PHY node, fed from vreg_l2e_0p9 like the
> PHY and PLL supplies.

[Severity: Low]
Is this description accurate?  In both nord-ride-embedded.dts and
nord-rrd.dts, the vdda-phy-* supplies use 1.2 V rails (vreg_l6a_1p2 and
vreg_l4a_1p2) and vdda-pll-a-supply uses vreg_l1e_0p9.

Only vdda-pll-b/c/d-supply share vreg_l2e_0p9, which is also why port A
alone does not keep the QREF rail powered.

> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

[Severity: Low]
This fixes a missing power supply that can leave the QREF block unpowered
when only PCIe0 is active.  Should this include Fixes tags for the commits
that enabled pcie_phy on these boards?

  Fixes: 5088c1c7dbfa ("arm64: dts: qcom: nord-rrd: Enable PCIe controllers=
 and PHY")
  Fixes: 752b8c57d938 ("arm64: dts: qcom: nord-ride-embedded: Enable PCIe c=
ontrollers and PHY")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-nord-pcie-=
vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com?part=3D3
