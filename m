Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306312;
	b=br0EYLPatTBB8QDlWMX7RJfEYcKfzx52dpQWU24T7rr/+XPrzgAWOw0PmvmvbQr4QeHT
	 kRQU1scxQYjgdlPdspIOWKs4NKekz3zZXz9wnAGuvd7B+FG+QCbC38DIjlztb6o5Jql/8
	 2QWvmu5hIYfHX32VodzKqQ61feQY50ZFuGYf5aif9li7uVjNC1JlhUN7Bbbt0Mb08v9cq
	 zBn4yXDpdZ6aCUG1/ldHPV/KolToLZqSrjQsC30m+8zt9umK7n+BdfLLjSD1fwLTwggoN
	 4YNSvanxT07z5z78egIyzslQZzaiMdrZbs7ox82CnHlZjh3CjiswRWrw27IHnnihKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306312;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ML4jMAvFOwjYtBifr8VoLG0AWlI26LRpDb/e/qDk1Fw=;
	b=tzBh7K13/X4QZkcCqTEBi5Ohi8BlBHLCTs6vvkZzp/QOLukBPPJpGJ96zHiFlr+fvVMQ
	 WVPhKTILmEfSVZy6P/6ODbthCzaOAoFDcyfbMenp/D6dhcDJ/pgHcmdk0TBDMCgtTnPPg
	 R37cTlUwv3p5zsi6HB+O2qBdptTsc4/102t+bD1llEZdcrEMqkOBvEsOq/FiLPnFi3A6C
	 NeonLsdGL651n6BbxZpeJu3NJ2YfBpqX4W0erjr4QCwCqO34Yvk2/+KDVrHKPLLEdDVyI
	 n5AcwlC929r4Ujx8huO/utUjXS7Au18qOwgfNael4QP28VYfNlRexPDOEdT0S77bfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvqsujUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3313606A322;
	Thu,  3 Dec 2026 13:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvqsujUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF94C1F000C1;
	Thu,  3 Dec 2026 13:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306311;
	bh=ML4jMAvFOwjYtBifr8VoLG0AWlI26LRpDb/e/qDk1Fw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QvqsujUsmcYeeArgX1YncOZdPWuF6LiW68EMevLCwjTmHWHbSBJFPnkF2UHgPkAnq
	 X6kw0AZw5K4wrMPCSBcpTzqUKza1i4r2eLcdAxYNaMPwdee12yDX4FDPjFuvwtxuOq
	 xY86x3G1i1Tx7zIrGGJQ54VX+UyQxDQWNoqQV5DvhGde/EnHtAULjU9tiep/cKh+tc
	 MUQhlo6s/kXpdjPTB+6yVc0sJkRyN2ta1ReNG5PvAdq5so0E/hn8rEVK+/swlpy1u1
	 UzfLakOW+CZlvuRBD84M6Zv9CATXw3k/h+fg8Ob8rsTNPgGEcZV7V2oTT2oBwlNmHg
	 EISdeYpa4WJag==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: cache: qcom,llcc: document the LLCC
 on Seca
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:58:27 +0100
Message-Id: <179630630797.127483.15554865989425074560.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-30 16:25 +0100, Bartosz Golaszewski wrote:
> The LLCC on Qualcomm Seca has eight banks and the broadcast OR and AND
> regions, the register layout already described for X1E80100. Add the
> compatible to that list.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Please organize your patches per patchsets targetting the same
subsystem. This is qcom-soc, so should not be sent separately from other
qcom-soc patches.


> diff --git a/Documentation/devicetree/bindings/cache/qcom,llcc.yaml b/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
> index 3efe68b08d58a112cac2a1e7a669208b2dc98a44..eca0741a02b938806580b77c9db83d1097dd0201 100644
> --- a/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
> +++ b/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
> @@ -40,6 +40,7 @@ properties:
>            - qcom,sc8280xp-llcc
>            - qcom,sdm670-llcc
>            - qcom,sdm845-llcc
> +          - qcom,seca-llcc

Same confusion about naming, though.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
