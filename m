Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618184;
	b=aRDjRBr+Mstvj/IWtnVJDsJX6ml8uE32d939wrg6QELI7EtQlqEU0iFAot6UIFm+MzeE
	 yf6uMGPVdXWvz+l8sBdTMsdjiVPjEzy8pUcIP9GBGc/nBSQalilYJ7R812Yh73qkNS+r3
	 6Z2N2g9XXVKdbJOiEZa4QrGMQhCRLuV2/aO7aG30erboFfBi5PkMBXI0D5A+TXyPglM9s
	 Z6um6L7vpxYkRHSHNTVP90C0qzI4SNE+EzgrjkcjSBO+xAHLc+tanhK0xJon69WwSIQFS
	 trvgP7JPVcxfld7yi9EL6SxCsXceL8Iu1eM10LNj6jSORRZ2FMaJVjYjbm9hybhnv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S33lPRVe3qTTmE1Vj4OjG5NhKu5APCVDAUb3EoCohZs=;
	b=UlvQxRK+3vaYSO/YQEOmb2ZElDq/SgPDbzLw2vPli9J3FuW0JMNqZ0YMhRxJFi3oNyUX
	 BA/i6sW2/k8bRmsUrxVodIs683dWo47Gr7WEazP7vapdFN7SEAjRjrlZoobtGq8vZOf49
	 Kg+8uqsf7CTzUC/iRCmPuMxEu0w7sishsDCMjHi9ePeMpQ63c3WxOWje59vCHnJoZ0KbY
	 SuNXHPUCkI+UCZE9TZmH0B9GPTCPZgd5GAqNBniXiMkzH/b+u8f4Tsdfb3Al36F5mWIDQ
	 Ke+e65dLfiCwwrhzSHFa/rFz/S/tErELC41Jtw5Ffe/rFHg/Y9eG876O3pa2sPqlk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDmdG7Sx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A18B606A682;
	Wed, 30 Dec 2026 08:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDmdG7Sx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC9E1F000E4;
	Wed, 30 Dec 2026 08:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618183;
	bh=S33lPRVe3qTTmE1Vj4OjG5NhKu5APCVDAUb3EoCohZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDmdG7SxKpEmktGixmUvuge1YeP8ZstTHwwcacncmxLPDBrKjO0pK34rP5Ynqwgbm
	 9eNbTx4X+Iwo3ERpAYYA4GzZO7cTWgpJHwDL/qrlI6POuLVKRJ80ZBntZedSaPW4qK
	 B7aDzl+HncW2uZ8yVt9hnnotEy+5dg2vkFZEsam8X3l+ilpQpvgetMBn4UEAWBX4pt
	 3G4zWnAG+XTa41mRa3WtdZMyHHDXCiGPTMIqzExocGpj1Im0IPSCHzxO6NHHAH7Hr3
	 P5xS9IiDp9UwpQYAzOHq0WFQ8kGCi0nftu1APDrYa6ZgaI8658RD07rYIM8R/N0+KR
	 AI8MOYlqxQ1gw==
Message-ID: <sashiko-outbox-292459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] phy: qcom: qmp-pcie: Add QREF supply for SC8280XP
 PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-1-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
 <20261230-sc8280xp-pcie-qref-v1-1-82fab6b9f286@radxa.com>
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
Date: Wed, 30 Dec 2026 08:09:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom: qmp-pcie: missing Fixes trailers for SC8280XP QREF
  bug fix
--

commit cddc2a15a65161ee18079293f810e10521b32209
Author: Xilin Wu <sophon@radxa.com>

> phy: qcom: qmp-pcie: Add QREF supply for SC8280XP PHYs
>
> On SC8280XP the reference clock of the PCIe PHYs is distributed through
> the QREF/refgen blocks, which are powered by a 0.9V supply that is
> separate from the vdda-phy and vdda-pll supplies. The Windows firmware
> votes for this supply (VREG_L9D on the reference designs) for every
> PCIe instance, but Linux currently only describes vdda-phy and
> vdda-pll.
>
> On the reference designs the same supply also powers the USB0 PHYs, so
> it typically happens to be enabled as long as USB0 is active. When the
> USB0 controller is torn down, e.g. by the dwc3-qcom shutdown handler
> on reboot or by unbinding the driver, the supply is switched off while
> a PCIe link may still be idle in ASPM L1.2. The next attempt to exit
> L1.2 then fails, the pending request ends in a completion timeout and
> the CPU takes a fatal asynchronous SError:
>
>   SError Interrupt on CPU1, code 0x00000000be000011 -- SError
>   ...
>   Kernel panic - not syncing: Asynchronous SError Interrupt
>
> It also prevents the link from entering L2 in the shutdown path:
>
>   qcom-pcie 1c00000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14
>
> Use the regulator list with the vdda-qref supply, which is already
> allowed by the binding, for the SC8280XP PHYs, so that the supply can
> be described in DT and is kept enabled while a PHY is in use.
>
> Signed-off-by: Xilin Wu <sophon@radxa.com>

[Severity: Low]
This fixes fatal SError panics and L2 entry timeouts on SC8280XP when
the shared QREF supply is turned off.  Should this include Fixes tags
for the commits that added the SC8280XP PCIe PHY configurations?

  Fixes: d0a846ba28dd ("phy: qcom-qmp-pcie: add support for sc8280xp")
  Fixes: 6c37a02b2518 ("phy: qcom-qmp-pcie: add support for sc8280xp 4-lane=
 PHYs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-sc8280xp-p=
cie-qref-v1-0-82fab6b9f286@radxa.com?part=3D1
