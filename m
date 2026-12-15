Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346495;
	b=zAk+nmI+F8YFP/cFUHPW6sJM8zpzAnqLcUfaIlZGqUMpNDq6km0DesCVSBn4jbOenGZ7
	 2qSCC8KXKtKlMV5MEr6zf7CXkkq69Nc0s/RE6dbfs5EKLydNX5ePI5GpVLE4QvE+BFtod
	 TKjdLPHoUPgLbKeRdDIYvfJwpNqSxdLTS8LRBjE/yxdKKCfeznKgDSGV8RzYKQL0sz1GV
	 Wb9l/aCMu9SLR6Q1pP1LmrOd128frYXjC2Ww5o7+2GxUGE+H0xtCqJo/kjs17ioenKfem
	 w7z2C5uRtzQ9VEtY9dRDl+mHAY+ANCGIi9VzESHD9hgLq42u0IZgv4l7vqL2x3BH2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TkW6C6m8jpEmiQ/K1r9LbNFx5kFQavWcSIxsKXE/spk=;
	b=MiJQHK5Mzt5e0n0Hw3Ldz8er+9ezT3RRkOy8d2iysCdBEWhybMf0CLwDIHnbg9qVxo1c
	 EIEbPqAF6R7DIJqJMg6SP5OAUaChU4X0XbUI7TBYA+p53pteP0bwXBg93pnWGdlrAaSV8
	 z2qQjQpoBzwYqu0z/qNujWUXOZYBiJAd1AU6yyyRhV1Omhnq1ld7aNjcnpezXpwS9kaHq
	 e/9qoAPV3SnlsQE1Gs6vwdqGbDFmb/io63vPM8abzURjCZxuYZW+HAoQos4kAx4LzJVxl
	 x57JV/CeaPuFN9aziHAWHy5nCwHy7VMCyWTIlWnlCf/aOc6Bl6GUm53gAG7eHtUe0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYqqOxk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0115606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYqqOxk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530E11F00936;
	Tue, 15 Dec 2026 14:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346495;
	bh=TkW6C6m8jpEmiQ/K1r9LbNFx5kFQavWcSIxsKXE/spk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dYqqOxk+KAVIoTeinBrA3tWnfN3aVM4pNuDE/Tdop0QTWUf4HKEDsWAnS0JIJyt5I
	 vOL2Q/qMcckRV04vHiMvZDCHYcLOtrDFq013xfLCU0ZQfvqkHSmau9aa5yaSOtGnVK
	 lh4i+4k+1Bgos76ImNaubht8WWYXn6R/goN1Jtk7HYzCkMkYZ1KhCkKVxoIvF3QY6c
	 3+zPy8naFOT/M+HXWxK+/wWHd4htdcRmmm4oiEuPVHg/t2lQ2KQ5ni1IToal9ygoqu
	 lJeRPMdOmcAbIFCJQ6Mk1rbuyG4TOJFAHcBbH2TzlPjzsPAO8X1PgOY1p/1IGoQPto
	 IDt/XB3UylszQ==
Message-ID: <sashiko-outbox-270894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 14:54:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: qcom-ethqos: qcs615_data omits rgmii_por for
  non-rgmii-id
--

commit f3a1a7eaf82187df50c43aa29d8bf019ca7e537a
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add QCS615 EMAC support

This commit adds a dedicated qcom,qcs615-ethqos match entry and
qcs615_data descriptor with phy_managed_delays enabled so QCS615 uses
the DLL-bypass path for rgmii-id.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 0201ba2e3158e..d6dd0d510f09c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -251,6 +251,13 @@ static const struct ethqos_emac_driver_data emac_v2_=
3_0_data =3D {
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> +static const struct ethqos_emac_driver_data qcs615_data =3D {
> +	.rgmii_config_loopback_en =3D true,
> +	.phy_managed_delays =3D true,
> +	.has_emac_ge_3 =3D false,
> +	.setup =3D ethqos_hlos_setup,
> +};

[Severity: Medium]
Does omitting rgmii_por from qcs615_data break non-rgmii-id RGMII modes
on QCS615?

QCS615 previously matched the qcom,qcs404-ethqos fallback
(emac_v2_3_0_data), which supplied emac_v2_3_0_por.  With this match
entry, qcom_ethqos_probe() only logs a warning for non-rgmii-id modes
and still binds the device.

On link up, ethqos_fix_mac_speed_rgmii() skips
ethqos_configure_rgmii_id() and falls through into the legacy DLL and
RGMII macro path, running zero iterations of the POR reset loop because
num_rgmii_por is 0.

ethqos_rgmii_macro_init() assumes POR cleared SDCC_HC_REG_DDR_CONFIG to
0, so switching between 1000M and 100M/10M leaves both
SDCC_DDR_CONFIG_PRG_DLY_EN and SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN set
simultaneously, along with stale DLL and divider bits.

Populating rgmii_por with emac_v2_3_0_por would leave rgmii-id
unaffected since it returns early before the POR loop, while keeping
other RGMII modes working as they did via the qcom,qcs404-ethqos
fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-shikra_eth=
ernet-v5-0-ea0221089a80@oss.qualcomm.com?part=3D10
