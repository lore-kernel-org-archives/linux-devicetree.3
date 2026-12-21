Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850998;
	b=a3bLByEjXcE0mJo5mX+3nb/BNW4F6AbWmVSMZ4Jr126ewOL3bmfEDVDBD1jfss0FQV89
	 IYxN+Szk/15uoAe1SUJNuQ+fUtAq9zMiRNPG/6nUuH5Y4oOhON0LIhJhpZIU3ordE9F4U
	 s9NoL0Euj1nJu9WUZ1PqxLlm2/S+ZDgPGb0raUu6tAxTKQF/uaHXvuYBNOjBturPawvLd
	 MrdcJQQ/yOXa+EeTBMgbiAi5jKuspfjExuj9WYWVrfJ4FW+Wvo3CQ4Yg2mkXFWT50xN/A
	 kOotY5dD0HANODzNyBGBslrxrMZ6gkeRcr+2Sg4p7usWYMK9NEscza7McNnTVirJi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850998;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NIxh+WHN6wx7BCk7MQZk4y84Z4ged3I9ztoH4kDXRy0=;
	b=ntwPBfAlRDSdGhtWQ2gkwRDwMFfB4pUHEIhV/KRUuxWv2z+hNrEckbQNn2NGA3NDWKAN
	 5P9A6jMqVJQCxuPOk/tl7OiYwG+ZthpJjKncQUFfSc7SQFf8YjcII0d7e7CIbihWOMrPs
	 9QsCemKJjPR6vpb+LjLwbpQgWRRn25owm+Fbwe0wx4wSdI3gIpIr0/NA8uI6NKg43Ad4H
	 mMAZxeeMGfLzS0D2e+eDtClyDWbVNsZo6h6tlN1Xd8PE1117gJjt+Ht21/eWqi8Q5/laE
	 Q/3DVTPcPfyR87Z56rFxN0bTsmBmSoowewTr0CtlXzYk1HW7td2Rh1PJQsb0PvjcjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8zIq6vp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5063606A337;
	Mon, 21 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8zIq6vp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7501F000DB;
	Mon, 21 Dec 2026 11:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850998;
	bh=NIxh+WHN6wx7BCk7MQZk4y84Z4ged3I9ztoH4kDXRy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X8zIq6vp0CPcEseIzkaKC3YKPNLBN75IVBFf+nUjQQ9i4xcyejF7Z5JEFTJNsz6SA
	 /MGr3JOJcV3RoIwUvBFZWEGlWPNYaoy/2Dw2lSJZMteRk7ISMyb1Vddk1CNZ0cdvQy
	 TBrITs/ogo5cIx7TKPgey5y1qr5A0m0Em1ouqncEfUFhy9eh2yR8X8CRcI5E6Z4uG+
	 /y/tXllZhlxih+hvurM4MRPnAlEi8800P5D3/0srra2db4deUI0QbAkgTOpgdtutgn
	 yOsNWjhjs/1pvoyZqSn9VOp/SomgaMQFX7smaFJgcNrVHessdtJuEk51V+sIAdHDGV
	 wIRNwuKwuPQmQ==
Date: Mon, 21 Dec 2026 12:03:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: soc: qcom,aoss-qmp: document the AOSS QMP
 on Seca
Message-ID: <20261221-dexterous-parakeet-of-intensity-b3a735@quoll>
References: <20261211-seca-aoss-v1-1-6c9c0bd3c7a2@oss.qualcomm.com>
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
In-Reply-To: <20261211-seca-aoss-v1-1-6c9c0bd3c7a2@oss.qualcomm.com>


On Fri, 11 Dec 2026 15:27:34 +0100, Bartosz Golaszewski wrote:
> Document the Always-on Subsystem side channel on Qualcomm Seca SoC.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




