Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623366;
	b=nqiKtEvLdNtLz/asCi2tOuFlSTNPqIW42iB+Pe0vn76qQJjZ46AvkUnQspD4VuaKGbPb
	 WyULrPEeib1QOzsfK7vQBVSXluzsT/SS9BVVJLID9Y8d8c2/fL+GsU5F4FAW6MK+U2NHz
	 NtTa/w1rs21Ss8RyoUnWKV0YU9M7K5Elv2gZcQHov92iOtdOqoBZbGsJEtApJgweImC8v
	 uRAJovy202rxt2k/msUTe5n6DwRkfpePL5Ki4NBBHNpqagNx1/jxPInfGntusfRGTZcYN
	 ck4nXC6lhYN/1BY4D7R5BwEhbEJAi9H1NgzyS8yETrbOz0JdR6ernQq4nUNZ8VHVk5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623366;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=NJ9N4RM7Iqwd6f3/ihM3Af++TPOwNHfH/WTdy0B/vQc=;
	b=3vE1eNxvFKYm8qT2L/dA3NvZlglXJEOAI03UvHHA67j4CgmXiBJ50GuIxUQhetWDW9tQ
	 nHDaGrCBFE7v+3CdRqJkN+d1X83YroLF8DKuSND1vFT6MgUuIMr22kHQAtJhXfR4hCsFm
	 /OL9ivLWGHfNm76S+4E/r4Xaq0NEqPyVLqahGZOryQ9IKO4ULB6huyhbIl218VyoteoIW
	 P19h/MuxyTI1WgLF609rYc4P1hBQ9mWXI1Es8+F8rMiVdb8ze4kt95/NIRAFqijCl2XE7
	 ls2FqaFKDR/eCKwWJJhgwLTmiOiTe44mOGDFe2p2fuOgJ0Uz5CfCPZ4aki+X4M/Ei3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2S5nxne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EB2606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 06:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2S5nxne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3971F00936;
	Mon,  7 Dec 2026 06:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623366;
	bh=NJ9N4RM7Iqwd6f3/ihM3Af++TPOwNHfH/WTdy0B/vQc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=S2S5nxnenpEwLYlyE5ZCrfOhD57XTNbVbrenlckAvGZfMHSPpDfALSbUexVqSqr+e
	 85yHx13KgFgkNasjDDf9BXkl9q8nZXHaI2sekYvV7Bj4zpCF0ikzxymp0DYV4YkX4O
	 Nw5doh8jQTaa3UFn2+rmXNUcvpxPf66m+H14s/I9eNPfuPFebcTUnHyGaStEJtV+CR
	 D4OOpy3/wN0INNdqyHIDFdusTjIMsEcUPLPnSFhaYvn+rRXIKA08huRz+usn6L6Afy
	 O+nrLBgBqKVByBOBt77+QJSxdjnutcwSpzER8Y4Q74VJ7o+CBTJR8FgPa2hjQzvqe7
	 lXAUNCjx35lrA==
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
Subject: Re: [PATCH v2 2/3] dt-bindings: display: simple: Add Techshine
 TS-P0700031A panel
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 thierry.reding@gmail.com, sam@ravnborg.org, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, Andrej Valek <andrej.v@skyrain.eu>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204151201.515408-3-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
 <20261204151201.515408-3-alessandro.zini@siemens.com>
Date: Mon, 07 Dec 2026 07:02:42 +0100
Message-Id: <179662336299.586375.15002260444733135807.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 16:12 +0100, Alessandro Zini wrote:
> Document the compatible string for the Guangxi Techshine Electronics
> Co., Ltd. TS-P0700031A 1024x600 single-channel 24-bit LVDS (SPWG) TFT
> LCD panel, which is driven by the panel-simple driver.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
