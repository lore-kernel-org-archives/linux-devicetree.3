Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427416;
	b=NAdAFKZqX5OilAnG/qt3tpsGCnpLVvQ3KvrpA1q+45iKWu/ND6ioLMilapgYTzls5HyQ
	 zNc5KKEvXB8FUVr69fmrx+OAjOmUB79xTA9fZVDMlths9OgtqhUQeFd9Xkn7AqQvHHAxO
	 bn3PoUfjqqspg591v+unS3E8scTnQ1H0Gnwi8WkKhDyA8F+TphpkVJezcsSpUbt4DuJP4
	 2C83SB+OKte0fHsRabh3lD8NfJ5KJtHTym/Ts89gA8jnbgiE4CS2QFH5cD279JtgIfBBg
	 jQ+y1dfphZt+/b47xzUP6tYODZLZrUsifesUWcktUs8vk4yj9tkNbGD+iE0I2yyHKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9V2K5SR2DV6oexXOc/U//9h/l3+g4D3EqRIm/kSEsVo=;
	b=cDS5B4mVkYCN4NV5HMXWda0cZq1Dwbguv9pO6F9TTL17EtdxZmLnAs7xTac2UWrq2l2Z
	 thWBij3O/8eJbtTjJmsJDxRDZseGzr8CW+0HrHroMkW+NTiZmXjbRflMWuL1VtyukYQks
	 +eELAaA4dmTGq5bm4mncWxm2rJXgO9M46c+xZvzr7mba6Oyzio683kWvFeA+/kkWZ5FZ8
	 aT6fNeRFq1AglSDjzUz3XtQha3auZu0Zn5hOHRE4Z9G0QFj/zwKgtEvD2N7GBniYlXDO0
	 4mfsO6DpmYYAFQrFS7CVtcTHjjb+spa2j8LTOJTw4PAABHATg2RIBLx4dz7BJeS9UBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV+CXhxN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908E560A5BC8;
	Fri,  4 Dec 2026 23:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV+CXhxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F7F1F00A12;
	Fri,  4 Dec 2026 23:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427416;
	bh=9V2K5SR2DV6oexXOc/U//9h/l3+g4D3EqRIm/kSEsVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JV+CXhxNfWyZo5zeVPcHmCS97Dn6BlxxKR0L9ANbOQdtXznaexCmrfXAqkPJeDge3
	 PC5iqFDOZvSiWsX+rJOYdSXusVCVIlhdP+iWaPLpm5/hDGjat2kE5UfyxaJ86ZrSn4
	 W1ZPOs16Mptu8U2tRKGHYfVPsg3WPObseAx5LiiUkjmNo1iyE9KSR2z2uH70IqnD3a
	 BZZ/FUa6pj0cvd3PwCuUQERgASWYrU8U6u1hbW0S5EOiAh1cIxbsmgn/NQgLyXJu9H
	 G8MsF3/mnh6vFgWAEcQ+zUQfUKs+7ZFxE4fIrg/LEHeOs5AmgXUHUQLRoYdx2W2fuH
	 faWiQCTrb3YVA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100 MHz
Date: Fri,  4 Dec 2026 17:36:14 -0600
Message-ID: <179642739339.1649732.16170642956954947.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
References: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Thu, 03 Dec 2026 10:23:39 +0530, Kathiravan Thirumoorthy wrote:
> PCIe RCHNG clock runs at 24 MHz instead of the expected 100 MHz.
> Sometimes the PCIe link becomes unstable due to this mismatch.
> Fix it by setting the rate to 100 MHz to align with the frequency plan.

Applied, thanks!

[1/1] arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100 MHz
      commit: e593bf66473d29ebf3084041b22755aa2560b4c5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
