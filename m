Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698695;
	b=GCLdQByFqsea9sSHZiKfLW6mQ6bNLGLscDc6LFay8VQLbN7rKllkMTUQlliaHQ3bugGP
	 uR+80zxzQ5qg3NQtsOlj7jThqxjN1B9jUd61X21og3myIClkHyaTLQrJ2y86dPhOOOGjp
	 STtjWBTKfZrSGCpE5z0La9lOn1UKTHEVbThEF+g99VFOQ5riAau0juoDB4RGhC9x4mIax
	 E6VH/NVx5uYnjEqWeeDXE3ZGyQ/D9ugA5dZxZL9ZjgHhxsvR3HZBsb0TQP7ddoSpbuHLu
	 8x2zGScFVp89krmU5YDygzb8aU48ja+07jKmtvxreL/Ef/yLWw3Y9FTo02co210RXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4gfKta+j6IAqJHqkY3oIkR2YvV9WUuUGbvU8CPrCMlU=;
	b=5JW+hzp09PpBnwR0WgBG6ke4petBDoJomhhnJj5BGuh3f/Jsl7+es8JWuI4OY9Mdf8pn
	 yVxlED45WTsKvyK9dFp+VejFZ5zVAj54lv4M8nY0gmeG1dym+crhYP446Os1J1xdPgOXP
	 xX5vVyiBjdtyWRRWpz9f8XAYg+qaXl0HNCcKtQoZgbP4Iv8AFQz/SL6Wgz57uZe3a47MF
	 FlPUEqymUeUqmC+MMwyOT2eOVgosUUaNbplgRm0IHBEZUS/56EcTgGQbN8BczQzuDh7Fs
	 QOn6H3dT5qlOqSTYSS4C+E84qsfofyRsJQ/r63XuxZmc2SbinnQXVRtObCFGlWgrsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de3T2RkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403C0606A333;
	Sat, 19 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de3T2RkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3204C1F000DB;
	Sat, 19 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698695;
	bh=4gfKta+j6IAqJHqkY3oIkR2YvV9WUuUGbvU8CPrCMlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=de3T2RkRe5Bjf6hASjsEoUPYARVf7btjBa0f8fmwwQw6RA1LADR4zU47RyCCDGuQw
	 plKjjyjA8TmjRvNEs+nCgrjMcSF6jveSiTKlkRtsTRWYHmaMZIHd6NSVdEuZyaKfpv
	 dfamcVRclKckHzm7ACONqRLZ0W2uiPPZMlyRiJvetlYG6jhiSNvCiJbaPEngLriJ5c
	 U1CLzT+q0xiBQ7xBw+J3NrYdrJbSyvT2dUcDtBOvAkhrerCMcKB+IaGNs7YoLPQk5U
	 ueLxretDjfL5e5+o/92H8eDY/1Lse6oj+2ugV1JFlnKG91BQvkkPJ7HwyhBC9w40x3
	 mcGZvk9aZtH3A==
Date: Sat, 19 Dec 2026 17:44:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Christian Marangi <ansuelsmth@gmail.com>, 
	linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH v4 01/17] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
Message-ID: <20261219-fast-ginger-mongrel-8f49d5@quoll>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-1-c57330e55b5e@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-msm8974-usb3-v4-1-c57330e55b5e@oss.qualcomm.com>


On Fri, 18 Dec 2026 08:09:22 +0200, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
> HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
> binding only covers IPQ806x, leaving the MSM8974 controller to run on
> bootloader-configured PHY state.
> 
> Add the qcom,msm8974-usb-phy-hs compatible. On MSM8974 the PHY is
> powered from the 1.8 V and 3.3 V analog rails supplied by the PMIC and
> from VDD_CX, which has to stay at the nominal corner while the PHY is
> in use, so require the supplies, the power domain and its performance
> state there. The IPQ806x PHY rails are not software-controlled, so do
> not allow them for that SoC. The MSM8974 PHY takes the USB30 master
> clock, which clocks its QSCRATCH registers, and its reference, the CXO.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      | 54 ++++++++++++++++++++--
>  1 file changed, 49 insertions(+), 5 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




