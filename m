Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655480;
	b=LPImUGfT+sIM9WSEhOUVY7RgK8+mtnksnygUKty/lBvhiQjBd9H+dVYUkHEaydFXjifA
	 HnycxDm2rxijCq15iK70/l4XpGuqFKP/M8RHRDuXgT0sH9hBoLI12TEvjyJw8J77txsQG
	 EflC1yBO6FcObxA0qWX01xolszOD/P2bJVBZt13ui2x/eQ7f/ng9yK2QupDcUBhDhX4a4
	 A09Zi6bMKP+QnIeKLVN8ZssQO3cwdzNNHveJJpkl+fNsB02YQLgeAti+GU1DwXu3umIlR
	 cPGP2TsuBHHrHpB+ZpCmHCWZrMpe9O/GMeGPJWEjckQmGI1PXH8OeOipcLgWCfJ9i0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7A+m9iDPhmCpMhjNLMSwBtzx1QhC3kGNFs0IprhfYMs=;
	b=eISlYaf+5OkxT/O/AO3sTGJLLjPHjrVmUO36B3GgHCUPhhPKo/Yc4DMxOWVaR+7au317
	 LIHZTX3gTv4DyyXTHu+ZoW4DnhyK7schJuDri4TejbgEL4gjGMyFFcO/wXQGngM77T9Z5
	 t3EsoKsqOWdEC/9/6q87URGRG+uFq7XMpVqvNkNt4JQfxwnpHsetMF7RgG0otII+u9CTN
	 nL2pikF51nrAY/+ivuUqVRpXO9PaK3UIcg9mz62rUZgWmO23puqC8I3FH/0wi6qZvMpGV
	 YUDFX89D0Ox1QSE4MJJ7AT5wSpZpcg6RhFZOv53n7qf31wDYNhCqIQ/XN9zrRPYVmgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf78Yyqi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2485606A69A;
	Mon,  7 Dec 2026 14:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf78Yyqi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745F11F00A13;
	Mon,  7 Dec 2026 14:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655479;
	bh=7A+m9iDPhmCpMhjNLMSwBtzx1QhC3kGNFs0IprhfYMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lf78YyqiN6NIMqwi1wha+zJ7SuqqE0Ono1nGLT7TUkDhZfjB0KvrkjRngSu+qQYFf
	 bvmuHZs064G/xHQKnT1W7vyILbwSlUp7CVNz8iFkYH7oFbS+Xk5OeVKJutp+hizVfm
	 nBIAZKPfzSZzWz4g/ls+EO+YeICHh2ELLnBmVQUK9Ua2RYkxh/rTPyFhgoL49sB/kd
	 lyE7YBuVAQhfN8tIXcecYt8VPvfpDsEJL9TQHEpXFBQC/rfbL1ulQ8iEbPIZFm/ccj
	 ZC4AXB3KLXJk0QTiGb2Odb6ufQ2epwC2xEHNiiYhpDfuEm3SF/IONvfeA2bkj2IysI
	 soBQ0zAnlTRfA==
Date: Mon, 7 Dec 2026 08:57:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org, James Clark <james.clark@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
	Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>, Leo Yan <leo.yan@arm.com>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	Mike Leach <mike.leach@arm.com>,
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
Message-ID: <179665547741.4059952.5364922289985044393.robh@kernel.org>
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-1-48926f5a97ed@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-add-coresight-nodes-for-eliza-v2-1-48926f5a97ed@oss.qualcomm.com>


On Tue, 24 Nov 2026 18:35:31 +0800, Jie Gan wrote:
> The CTCU device for eliza shares the same configurations as SA8775p.
> Add a fallback to enable the CTCU for eliza to utilize the compatible
> of the SA8775p.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

