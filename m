Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129444;
	b=tUSnky46e/xcI7YkNSloQhEzoe1ST4ya58lkzJIPjIEEuav19dCvI1gnZcqSqGW1PEMV
	 DO6L9T8Qj9blsk2J6LwSHvR6MQ1k3hRR7+5zxKHF7ZJtpT5kNvUyNtOUMWjXGTNlQEIZ6
	 LQcHXMhrI38uPtc5vglkesEgzQmFrdGmK6hShONCmnNBkyf4d6lnBWlUFnUzldcNdADWS
	 o+wPA87HouB9CA3pvuVYG4tvwUIOsiOL/qZMGXMK1Koqte2+fetlw3Pb0RgokVdUXEObk
	 RiyqMJ92S62lUpLTky0FOQ7dH3dgVMUmDUVfP/tJP/6KSaIz0R0GeINFU6pomkw3TEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pGXH2FskpS1914MdAhoN4glgDrHKOxa9sqMU8FfSC4w=;
	b=S6eBYBS2qO6yWJwVO2Oea2pz9M07jiHvyKtiha1XVsk7OcZMgTbQcb939c19mDzaUwSV
	 fOV7buuBORvj7+OCB71SbD8Fg+Y9m5OLZlJN3gak/u5OOgTM+qAEVu1BFusemE6ZUOmgi
	 +dwd6PPcQm0U+QDwcmAaemeddJBavE5ci9rbkkh6/yb0t+Gx5Z8za7QrC5IhFR71KC7ia
	 JVg7193X6Dme6uUelRuJzgg+FoD+YjhiUIQbgYWfoCsXLGqrSh9RlKfgEUDTfs1Vx58Bw
	 mPLvXr4mv9jEzgTnxXggzwCmwVHdbN2gYAvxpkhXDPtzSZsDYl/EOSe+fqwSuLMTmmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZyf3ICS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CC7606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZyf3ICS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 632FE1F000D9;
	Thu, 24 Dec 2026 16:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129443;
	bh=pGXH2FskpS1914MdAhoN4glgDrHKOxa9sqMU8FfSC4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EZyf3ICS/doShYF7OkBHt1vg0OqlsREsYkao3fxTWA2Tr+AaeozZ8HyVwl0EYYNDH
	 FhkvgzBzBtKhJLlJejpe/gKl8q6YTlAmkJrP7kVUosAx1mPs8GkfUUqqBd3j1LjCmt
	 9ex7oOkscyWdY1Bq/hy86Rc9IZpupnLnxo+5H1vxkVH/kxBbXDKX6UGj7kZ25X+TqG
	 xc4T12eW4DSKMPslefRNN069GwyF4KXQuz55wwgzHmqZg9VYNnZ3CsUA07Lez/GkEi
	 9+NlGMTLqcmu9dGrBS9a1HYNO3r+JErbvBIpIR4YZuVmjJwbVk8FXyY9C+to/UDSKT
	 x7uyY/t6/QWTw==
Message-ID: <sashiko-outbox-287502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] arm64: dts: rockchip: Mark RK806 as
 system-power-controller on Cool Pi CM5
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruiqi Liu" <Pnut@vip.qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-1-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
 <20261225-b4-coolpi-genbook-dts-v2-1-ecb1fac4b5aa@vip.qq.com>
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
Date: Thu, 24 Dec 2026 16:24:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: missing Fixes trailer for Cool Pi CM5
  poweroff fix
--

commit 4779ede6935f6f4a97ad81efe379a312757b4510
Author: Ruiqi Liu <Pnut@vip.qq.com>

> arm64: dts: rockchip: Mark RK806 as system-power-controller on Cool Pi CM5
>
> Add the missing system-power-controller property to the RK806 PMIC
> node on the Cool Pi CM5 SoM.
>
> Without this property, drivers/mfd/rk8xx-core.c does not register the
> rk808_power_off handler (RK806_SYS_CFG3 DEV_OFF), causing software
> poweroff on Cool Pi CM5 boards to fall back to PSCI and reboot instead
> of powering off.
>
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>

[Severity: Low]
This fixes software poweroff on Cool Pi CM5 boards.  Should this include:

  Fixes: 791c154c3982 ("arm64: dts: rockchip: Add support for rk3588 based =
board Cool Pi CM5 EVB")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-b4-coolpi-=
genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com?part=3D1
