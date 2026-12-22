Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934748;
	b=zOysum3e815tCWN1L6ZrYg9QTq8kWo12/jXGL9SmJVJvZiZu3cm8RYxG3+DyKX5toF/5
	 5QNF5ltbVWE6pi8J/SrBiyW677jRNGeyzCLBPMbvjLi0hC6gbslb61rebzRAY1gDdDgcX
	 5HAvSx/oRt6LYfPI1/xWEhLn9ibmIcbi4NYDPKS4c3toHA65v4Nh4zILEowIEnI4kHbKg
	 y+f04EnrBoApk4N6zaY20OonSmREI+tTdMVRpaahD/HuCiyQBi/mL2UMSLizpq7YZs+ND
	 Xbrw0diy1/IT995DnxJUKtKRMwvqBxW8NVbKvIsPpXhooPaL8zwqRqMTrfUtrWyw4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934748;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/kyoLNyF4ZUAR/WWoEPLoVUNVIsxSW/pjDi74olrfBg=;
	b=4xNc9Ee70acrM2zom7Cow2BoDRi4aAhRQTj+CJoKm5Yq91wU/s4PUvkP8EkmqjoWOT2m
	 nAwjh71lWGhu+YDa2tpqwNFS2sP9fnwgZY3AukcsDUkmdK8Si5fNP/xAPfZeEtapkc35q
	 wvCfvESYKGzO8pwSZw0zTqBN0SUehvFORdGwvxcfOnSghlqEKXfX/LRAIZz20LGrytrd8
	 OoKabyqP8Z14wZS9CPbV6+X2g1WSzyfThxahzu6GoA23W5HcTN541Ki/uElTqtarJUwka
	 w/3ff6NdRN/CWgqLjG2fqZw4jWLmL8fQ0fejaYKK66pjSFvYQQn+HyNhHGteWila3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut8Znwdw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4FC606A333;
	Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut8Znwdw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA791F000DA;
	Tue, 22 Dec 2026 10:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934748;
	bh=/kyoLNyF4ZUAR/WWoEPLoVUNVIsxSW/pjDi74olrfBg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ut8Znwdwp257syQMOXnP4q+PP8+wv7vBBnn6C3jHaH96xE8LBVvth5Zaqt0MIiKl3
	 Apr4LozmGFqm+PUmhfgLKx1cP5iRZ8kTp6ZOaakI/NUI/Zv8sIGKb5TMCaG+LUXvdr
	 BZF1ARWHmh9ih9GsWD/+WZEcVwjWK+8bww3iGdfeRNeRrJFyfIyLT63UVfFmvnIrHF
	 89hdUfnfnFgmYkhRWaEU0fETXBLUkTrK7aQ5Ed+XgqDLvDsEKXokHAPvlD+c5N2XlV
	 WXIzud0FeDEUi78Tyoy8MzGMZzODDefdtb4hL28AUErDUal9FVTI9S6W4OZsS3mpXn
	 AJtFpNlj2J6wA==
Date: Tue, 22 Dec 2026 11:19:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Srinivas Kandagatla <srini@kernel.org>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: document the Seca
 compatible
Message-ID: <20261222-fluffy-puffin-of-enrichment-01cfcd@quoll>
References: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>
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
In-Reply-To: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>


On Mon, 14 Dec 2026 16:42:36 +0100, Bartosz Golaszewski wrote:
> The Seca compute DSPs expose a FastRPC channel compatible with the one
> on Kaanapali, same as Nord.
> 
> Add qcom,seca-fastrpc with the Kaanapali fallback.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




