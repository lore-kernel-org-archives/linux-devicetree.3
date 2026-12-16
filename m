Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412817;
	b=vFpXkn6O8m/2POtqHnh/+kl2b3/0DFdRrRqG7Vm9tvFHlmVzSaZfxdTU3nN9URbWxFy4
	 zNkcekw5lIXX8+oxC4AwNRgH570YjDFR2Gmj4K4pK/Z+9jagYce1LmToLqJ6fvtntfi04
	 uTyf3EHjdqrtHyee3qHBd6nTN1A11bsemovQwLPk/qRaC6IjBRGO4/RCztMo/72Sq9s8e
	 zW3bojlB6k17QLOLqMoypOgfwzYxUUcENhBsHtaE2Qny+Qfb1M+PbaVXU7xDc2dGjLXiz
	 /y/gsxIfzxA5pLITfJeajVWGqECpVxtRrrNnHrjmwXz8KqKQzP0u0AfRkJj+YW1/j7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412817;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=evUHSWvsykEZQEAAJwvY9QJ+Y6TOy39KsEf5+OxNT6M=;
	b=xrs2GXknaUiCiJj/W65MJh4AqdlKFZQRM3W+IyCDyf0bF5FcjqzzQGd+qz7pyPB+s3on
	 5xSV1Vs6KmJQjWwpgpl/uW1Ro9uXSKqih0Ixmku0rwrg6zPX2tVtC7jzDRUKZk87zyPaL
	 Q911hfzPZSzCJMHmU3dP7ag67ujZSS0r0Rj1cPUBY5RlYV4/dqo4F8G3832TndV5fjHgg
	 q0pb67+Q+oh5aopIvh686Z6kH8wKYsGYB+rFaB4+5+du3ANNOhOJrYlyiF9r8m5GYx/Md
	 Ku8Ognt65YQed0gZ2Sb/WuKGytZ3MV91IKNcajmsNVyLgAMpMmtvIV+Ujgj9VlO3Fpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEpZOICv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19864606A31F;
	Wed, 16 Dec 2026 09:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEpZOICv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23B91F00936;
	Wed, 16 Dec 2026 09:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412816;
	bh=evUHSWvsykEZQEAAJwvY9QJ+Y6TOy39KsEf5+OxNT6M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lEpZOICvJSoRgU+H9R1L04YLTw3Yv6KSByESkEtJ7yr2ROd5JtA9rkKmHxJ1rNTTF
	 WXQRl5vSBLBnlebBiMbjac8A51u2NBjN635DQYnhp3FB6HfWfP37tW/4UipcBG4Eza
	 8r6xDJtLR7KnvmzzpJ1+6Cpbh7wtwC5+Gzc5be3P9YdvpXZq0n1d94jrucwZ0BUBJu
	 UnfT26Cvtsvemo9xbKONLNL1SDJxdgc2Zm5Q1zq2kioyZMfuwKRiH+TKyBpkL7LdAL
	 6wN1ncXThr/ZEk60Z4+CWPDs6MXogz1+nedaxaGLbQhSjKsl7lpmwzk51NTINMDqOK
	 4QW6t4l8IcWxw==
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
Subject: Re: [PATCH] dt-bindings: soc: qcom: eud: document the Seca EUD
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Souradeep Chowdhury <quic_schowdhu@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com>
References: <20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:20:13 +0100
Message-Id: <179741281345.18224.5120559531520275876.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 16:19 +0100, Bartosz Golaszewski wrote:
> Document the Embedded USB Debugger on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 1 +
>  1 file changed, 1 insertion(+)
>

Feedback from Sashiko looks reasonable.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
