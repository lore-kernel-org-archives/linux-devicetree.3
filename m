Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716337;
	b=RlGnRXZFz15QDrfWHXLiaZo8sG/Xo2c/JSQunRCi8sD7kyh4vKrKsD5Qp86mak7qhiQA
	 B7zYGkVXPgN/hua+ovct8vlV2t6KMt2oSnJy3/e2yqrnQEk3PSmUg5g9OvASoexw1O1+h
	 5RE2f9IksxGtFFY+7kbGrcAd6gW4Ng5Q/MpRX5AVFWz3KOvr+wvaSSSdEPQXQXsS8Xrvv
	 QF/eYafrOU7wL9PLSEDEiSZmjkfedspQtz/X3DR1pe64bNbvTpX0dOkY5ZR5QELqe/rfz
	 8zl6BS1Y+OabpfVM/kZ26xQEnd1q8fvNOn0MT/SlmjhPT0oVfw0HlHHE2MvZM7+yUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716337;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j6uv3HJPMGx0vse0QfSM78nJKYoZVl2Z+MmQHaIQTXc=;
	b=g8cucb4ZUmshiC2M9XrbSySlw/ubVBj3t2BVj053zQTZqHM8r85gvzDDgqe8Igct6G33
	 cPLT3u7/vSdfNdtw6B4JgHqmJNNmL2tjRgtWwAzGKyJXzEwPAP/cXHLwTv2HJ5KRBbT6A
	 ijNHNhedoyJZ4E75s4AiSExUbh5std4RTodGbylyNtwHt3myJEIHr17CG+kdMnmVPBxU4
	 tiTAmGNq/5ceunC9bfVpiU66f4RPC28BuZV2ExBLCR8bfy/6YYwPty5LEvv2IG9YUFi1S
	 KZ2/ZG7pGNLqG4Xt4s+wJ03hxBajLiMtcBTMLPIIS4p9FqJCLY0WTNjjNkZOybfQNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap5svJ1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCD4606A699;
	Thu, 31 Dec 2026 11:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap5svJ1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96AD81F00AC4;
	Thu, 31 Dec 2026 11:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798716336;
	bh=j6uv3HJPMGx0vse0QfSM78nJKYoZVl2Z+MmQHaIQTXc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ap5svJ1rUTLjOngPTc1lStdGCbpoX9XvFaK5qz9tJI9efjWVkHRXI4lbu7u8z4hPP
	 1aPlc0jK9FGoTyX4pv32egB19CrgiiysdMpE/7xonbNMny0uXXSL3WOEtSnwI+1z4E
	 wGfNKp/10spUvHhUkiPSUHWzkH2B7XHZr0lqv4yMW0ZLs62HjBH92y/gl8uq8wAxJM
	 b3zmY298p1++dB7UieFVtPolHJzpHep8HBL32+cp4Z1Yi/NIZb0liXlXdDNDCOxweA
	 0ltPBzeUhmZn+4ysSJZ0p8qhrsEadiLg8VcBlUvAdz9eseIMvIzuAkUqkSovsVeKMg
	 nJF7+rgSt31jQ==
Date: Thu, 31 Dec 2026 12:25:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org, 
	Dmitry Baryshkov <lumag@kernel.org>, Rob Herring <robh@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, devicetree@vger.kernel.org, David Airlie <airlied@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Simona Vetter <simona@ffwll.ch>, Konrad Dybcio <konradybcio@kernel.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Shivam Rawat <shivrawa@qti.qualcomm.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, Bjorn Andersson <andersson@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, dri-devel@lists.freedesktop.org, 
	Thomas Zimmermann <tzimmermann@suse.de>, Abel Vesa <abelvesa@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 06/10] dt-bindings: display/msm: Document Adreno a735 GPU
 and GMU
Message-ID: <20261231-purring-lionfish-of-vigor-d07e0a@quoll>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-6-e21650131973@oss.qualcomm.com>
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
In-Reply-To: <20261231-nord-gpu-2-v1-6-e21650131973@oss.qualcomm.com>


On Thu, 31 Dec 2026 10:26:28 +0530, Akhil P Oommen wrote:
> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
> 
> Adreno 735 is the second GPU in the Qualcomm Nord SoC and belongs to the
> A7xx Gen2 family. Its GMU has the same registers and clocks as the
> Adreno 753 one.
> 
> Document the qcom,adreno-43030e01 GPU compatible and extend the
> qcom,adreno-gmu-753.1 constraint block to also cover
> qcom,adreno-gmu-735.1.
> 
> Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/display/msm/gmu.yaml | 5 ++++-
>  Documentation/devicetree/bindings/display/msm/gpu.yaml | 1 +
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




