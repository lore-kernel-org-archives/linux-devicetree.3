Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267058;
	b=dIPJcvT7ko5DGmSL6HvFNeanqwUyzj8t9MkY/F2dNK5blTj+CVI2W8RqeQgEQ5VlO/wi
	 FT5Y/DglmY/HEakEv0tpGrvDwkQY1HmLYws6qXeUzUD7nC7Jde28TziAXFkT5Pn6ZJVIk
	 E6qIGFFY7jSsmUN+UL7sMpUKoWpMtBpnq7rGiX7L/R5kLAA5QEj6OuYcZ6aD83Ci451cf
	 CAUgcon3+P7UUeMqti42NsXIAriQ+x2OTMdt/ffVbbzMOYo0QTwF6L8oWaKc+Yl/ztgRs
	 Yt1AM0pU6E6nDZtfJGEs6sCQvWoy17DgRIKuJ3+dmtl5yfLMNyREqMqcW0n70ln8s9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PLuTh4O8NYV4FI4fXNz95jzkQIVLyyCym/QrDTd9S5c=;
	b=GWEk5q+PD7woF5er4bpayQMhjOWvDywLaxbvVMU1BnNiBJ6EVAlYX8LJ1mWzI2qW2hlx
	 VEcPyWjYzlNhNLVLG991ho/HWqQlYN0Yb+9/s12EghP9z7UKy0ZDAmffsoItIyzLbd8F0
	 r0UX6d2EuspHhNmIlEPNK4vVr0LNfsTn4d6JKt2s21+igwYuJDnz9TyIkX9QvjPpJE1ae
	 XQSn7uGcautZdnzL50MTCd1qhTXX+LQjGUTCfK+yAdiKJFIRIG+GuOW0e+VMJiC6SsE6q
	 H7BbD2NgUNN3JDwzMkYSEUUy7mTA63dM/jE36TdFPAUGV8AOygxLi6gqGzg8vCS4pQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz1+jqGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5EB606A69D;
	Thu,  3 Dec 2026 03:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz1+jqGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6220F1F00931;
	Thu,  3 Dec 2026 03:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267058;
	bh=PLuTh4O8NYV4FI4fXNz95jzkQIVLyyCym/QrDTd9S5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cz1+jqGsmHMqRtW4618JOox95Z0osRyvTLEx0szKRPPmuiq9Tt8TpMYHbKm730xLq
	 qx/5qj/S3JYT2r3T0CtEaa1XVgoYStdPCEihXtxY0RvEoEzMyYGOZay5q2la55H91q
	 85pMbpg7oFtDZVSFud4HfTRwiCWL0TelPhZYGQERORvoKjAWnEQKLkRSVv2m/rlaXK
	 v/nmFwt1EkSnObwujzDI58LS8tELoYSR1OwN4eIm1Q21LV1LWnipE01eiX0X5oB1i6
	 tRcFWMGF/T46rsQN7cBO4Ds4P9tpdlcUoC/L5P4XHKcYvZNrg0gxGzMfdT4r9kSApc
	 4sou/vKHonSPQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/2] Use QCOM_ID_* defines for qcom,msm-id for SM6350/SM7225 devices
Date: Wed,  2 Dec 2026 21:03:45 -0600
Message-ID: <179626703012.392760.4805510952452854271.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-sm6350-msm-id-v1-0-99482c9ecc48@fairphone.com>
References: <20261123-sm6350-msm-id-v1-0-99482c9ecc48@fairphone.com>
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


On Mon, 23 Nov 2026 15:46:32 +0100, Luca Weiss wrote:
> As noted by Shawn Guo in [0], both the pdx213 and fp4 dts files don't
> use the QCOM_ID_* defines for their qcom,msm-id properties.
> 
> [0] https://lore.kernel.org/linux-arm-msm/awQ_90R8_uGWm2Sz@QCOM-aGQu4IUr3Y/
> 
> Use the defines to make the meaning of the qcom,msm-id properties
> clearer.
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: sm6350-lena: Use QCOM_ID_SM6350 from qcom,ids,h
      commit: 95f54a92cccaff2470daba6fa40b238c71405995
[2/2] arm64: dts: qcom: sm7225-fairphone-fp4: Use QCOM_ID_SM7225 from qcom,ids,h
      commit: feaf0776de265723e07723a89b47cea1c67da005

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
