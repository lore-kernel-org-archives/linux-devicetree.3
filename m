Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850943;
	b=G5KzLsG5QOooSJbgiI2Xd+No5587JiJJCUAiWO/lQNhFDyT6vRcirqcJ7SMwsnvxeQl2
	 5BFzoEopX0TbYfzf1NTF1GVSvMlwEazQvTmVpJL0ZB2GVs4iC9cu7djUBVuGLT1IJ54vN
	 rFw4VbBF0dmO33FA9hq5Un69/Aq6XVoHoW3cBUt/zQa88GNnopH1XR6lmaHf91k+uOqjJ
	 BSa6CwzGro4/Xvi3TgxO85ez6k+j0saLQEVtbkE778rqnMttsBxLjtwkheAOmtNFtdZV+
	 vEHp/96hw8k9XohG0hbL3BliGoI/4pWYjRqLNueu4HN5PUsbs8vNauNWxWXQA8fz8pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gAD6qvHgZ/5w9KyyBhVHKFuY3ZeWq/Q/TF3eKRhVDdk=;
	b=QL4/9zi2DOqrKcnC7qrJbSN69cuj+jQ2FX7z/IDcqp+rSyXkGCaMy5QhdEl8gJHL+OeE
	 kw5tamWBUXlAAGDQD/Db0XGVGOj669kNYlBjwrtmqR9WWXzd8WWgMt15O4HpI28wlLE7v
	 r900110PCinbuiN8PNy/cEKtnL54f7XD8USY+VODUMsfgDUD4TKnlPq10L+JkXbV/7ZQN
	 uxhLwSRHgOfM97XDxCXMAz8/iA7LKcxWiH46td8/8aInI+Tw2StNW8fei121KtojhFRDd
	 hreSVm+rovMB+uXOyIWYmMP8XjxGNmeomlFbRf/LwQVaoCmRS+CctcvQbjYgsqFBelA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie4o4WcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBCE606A335;
	Mon, 21 Dec 2026 11:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie4o4WcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0A51F000D9;
	Mon, 21 Dec 2026 11:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850942;
	bh=gAD6qvHgZ/5w9KyyBhVHKFuY3ZeWq/Q/TF3eKRhVDdk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ie4o4WcS5xsZVHhe/I1MLnx7ms04Cy3tfjMipK/wElPqgLHYxphCxYscJWm5I0VhM
	 r378Z9C1tSZPKZaZFc5bGgJnTI+J6iK/33viAT6HPG51waPIzr5yS9J+7JlUkLmZGF
	 qqkikrs+upKrPBbn+NM6dqEHos1hhP+XzfxsYEXKKTvNRPCQ9unCBYTiXoPHiPJNyR
	 Ns8b+HfUIXwU2KZotNfwcRh+785acJRmjPmt/qt/CRFUe76uLWWqo+hYh8czP6gvUn
	 h1u0m4ICwoPh5e++evQlztNlWnpMp2tq8XNLlOV3I+OW8xJdow4kKREByUObQ4RFL4
	 oSrdk06d+gsPA==
Date: Mon, 21 Dec 2026 12:02:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xilin Wu <sophon@radxa.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Luca Weiss <luca.weiss@fairphone.com>, Vinod Koul <vkoul@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-phy@lists.infradead.org, dragon@radxa.com, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 3/3] arm64: dts: qcom: milos: Add the USB3/DP combo PHY
Message-ID: <20261221-vehement-termite-of-reputation-8c668c@quoll>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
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
In-Reply-To: <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>


On Fri, 11 Dec 2026 18:59:19 +0800, Xilin Wu wrote:
> Describe the QMP USB3/DP combo PHY on Milos, including its clocks, resets
> and power domain. Connect its PIPE clock output to GCC and provide graph
> endpoints for the connector, USB and DisplayPort controllers.
> 
> Add the USB3 PHY to the USB controller and connect their SuperSpeed graph
> endpoints. Leave the combo PHY disabled for boards to provide supplies and
> external port routing.
> 
> Override the PHY list on the Fairphone 6 and Nothing Phone (3a) to retain
> their USB2-only configuration without depending on the disabled combo PHY.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |  2 +
>  .../boot/dts/qcom/milos-nothing-asteroids.dts      |  2 +
>  arch/arm64/boot/dts/qcom/milos.dtsi                | 68 +++++++++++++++++++++-
>  3 files changed, 69 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




