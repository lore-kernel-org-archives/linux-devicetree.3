Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492936;
	b=atj7jbEqJuXEfXA/1m4/vbZvqY6I7hJJY7XtjO4kv1ZssgQ3DABYY9gORri/y/KqZrRI
	 9rch9ze0xZ3oVfIv6CDrTRCPCmcvmkZgO4E7JL7BdwaHZg31xlxMKQYztTKxNlP5vCBp4
	 X2z5n0tK2fssytLbGS2/YgwHU5o+DDazw8Ch/9f9DQXPFFjQRlx3VOtP0GGciUa4bRw0+
	 IXDZFBp3rlcsi65uhGcDgU0v4sQynOTc84ZqO1D+ReJY52NNF2KAC9oen4sUxuVDOVdO/
	 YI/xhoHF0jM/FqynTYtCgYrvrvSf9FB+15SZKjYucJEAYKcaIjBzULi44v9M2bRA99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492936;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dmuxG/DU287f7V61vgAF8tGZ8sBaFK0hHdV/mL4T2ak=;
	b=wd0DTNHyTm+mhmUi9INOMLhFICea6ysXL3G2N3hSakKRay5Ngj963LmX9l/4Ro+2/0uh
	 L+mdfRA96mLUoP/1LaDo+vK3jydwsJsCYdPQ2Mqt+tG911O5xgxaeTDACHwaroMkyW8Dx
	 e7WA4UQvQkXLKf/1EiwNnZHSx9R6G3o2QkJNmleVbuJFgpm6VpdV3AM0hsvrixFpvk8TJ
	 YmNgMNlEcDJ7o7SysO4OeIXWAr2FqZYR+FhRBOfkLVIF6hxmmaKKwq7l7VYQGHIubTYaX
	 QVVzm8uexKJ3MM2jDX65ZF4rSxFEkK4PZIyt8QV8x2LbTjLMIDJhuKVPkt9syfmgYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw00NVJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A787A606A31D;
	Thu, 17 Dec 2026 07:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw00NVJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1BD91F00936;
	Thu, 17 Dec 2026 07:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492936;
	bh=dmuxG/DU287f7V61vgAF8tGZ8sBaFK0hHdV/mL4T2ak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hw00NVJUITU29AnwonI6f0qjTMIpa/vDUzB7gr/ACzvbGzPDNc1PvqngbitLbzKU3
	 Zed2/bqL3321LvV+QZ4ICcJzL/wOTQCCgguGGxyqkd8f7h/VZqwFaeXIYh0sabk9Em
	 uLjNRPgtYUpDYEeQ0Abn9xIT4My4CWRq4j2SqIx3o+VQ1N3IY8OAg8swG8PfiIN/AI
	 gCXGQvRxLXk08ihAipxOkWOotLdka8PkGhpJsBX5ApKlQVHA3wAKqvgbNizgsZMdIZ
	 B9MzQj/6USJMn7IZQuEnciWOjmyaN/y7s3uG0wPK9KTbbUparu7DfIrHn4YyD049y2
	 4l2Ikxiv/GBMA==
Date: Thu, 17 Dec 2026 08:35:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 02/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add
 the MSM8974 supplies
Message-ID: <20261217-elastic-jumping-mouse-db7bce@quoll>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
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
In-Reply-To: <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 02:26:09AM +0200, Dmitry Baryshkov wrote:
> The MSM8974 HS PHY is powered from the 1.8 V and 3.3 V analog rails
> supplied by the PMIC regulators, but the binding has no way to describe
> them, leaving the PHY to rely on other users keeping these rails on.
> 
> Add the supplies, required for MSM8974. The IPQ806x PHY rails are not
> software-controlled, so do not allow them there.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml        | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)

IIUC, you are adding supplies for the compatible added in previous
patch, so squash these patches. Adding device bindings is one commit,
not two.

Best regards,
Krzysztof

