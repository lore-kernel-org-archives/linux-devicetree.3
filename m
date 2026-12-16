Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415119;
	b=Pc2F8gaLDPUfE5FbwiiqXTlWvS+WbsuozBGxrk+doIf4eoU9sl83fUuVccnxMdk2/Rq/
	 XMUb1eX9uHuHBfnqd5eKo49lgjSjj6WLnNOzka4Cm7FyDJ0p1Bylr8ewJ13hmUgQ4KBLE
	 /KR2U/bSbViNPBLGllMHYPNmnl2C4NcgAiva1Y8Ukn8Km5og91l2gT4rqh2F+LNe2BCgs
	 iVW+ymGlZdGde8ScKfdhC3MHWgsWGN7DZUZ3DIDh2epQRRP3Q6kBMkoqvZnVkEu5bsirl
	 qmPQhol0EeETqkKuaZFc0O7lqYBZ8YnqqhwReIUMOQyg2zWtzF/Rr5OS1GsyI0eSuLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415119;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ptbYAsgSc9RnO2l4CVBYbz74r+Qzs+LGKgpu7v12sW4=;
	b=rISbrxVlx84mmpCMvDxkPs5bT0CsctTpWJmRM1s+P1OX5CevCeaYSldIp0sdYCQKVUPa
	 V6LJvT4IXJMBFMm6w+/LQe+kbeiRinXkNYocUGWwtf+CLUBAO8ZP28F3vYkzVFxhtjbg2
	 EfNokzSuPftw0pSoryVdTLzaSyrZOOz4oaYgqpc3RxlSAFg0QDYpzOlMbnpWYvJNnrKoO
	 /Xm1PFC1+GY08rwDWwbVsa1Obd+zkt537XDElE+2WReUb6D6ZsqUucP+GYvJzbDB0aGhP
	 bGvyh9vBumyju2Z4QlhVlnsVHynLj92IyfVZROqniXsYLmNhRxeXA8hKoVDlSAJmYCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POCOjotN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F32606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POCOjotN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10671F00936;
	Wed, 16 Dec 2026 09:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415118;
	bh=ptbYAsgSc9RnO2l4CVBYbz74r+Qzs+LGKgpu7v12sW4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=POCOjotNRHiV60UMUGkzjjUh5wwK/S6eFInvAhJhV+GfsTWmvj7vZlsD8Fd1GFAac
	 FQKUrAiO4ghGmu2Lnfw/VkpEkZXUviU9CRqJUF6WdcfAjsjq9I/A3y9txdv3DdeMaU
	 pinMsFm0hcFTgoZT+xBxycyB5wT7kEMEQF1ZRNsP2Zmabu1w16puNwSaTL3Agt6iYs
	 +SQYX4ZB5aW5SQhOoEL92j8Zg/qE2BEb3WyWih6rerMcnMI/4hdtkNvJPr5DPxlHD5
	 d5NvEA1TXTnW/7Sq9ndW+HVJrpo6YWL06YwNPM3yh5xRP7tzHCyhqaqahlEFYPq+az
	 Cp6jwwx5AVT5A==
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
Subject: Re: [PATCH] dt-bindings: reset: remove unused Baikal T1 CCU
 binding header
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: devicetree@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261209041659.31110-1-enelsonmoore@gmail.com>
References: <20261209041659.31110-1-enelsonmoore@gmail.com>
Date: Wed, 16 Dec 2026 10:58:34 +0100
Message-Id: <179741511483.27955.616252727544096322.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-08 20:16 -0800, Ethan Nelson-Moore wrote:
> The Baikal-T1 CCU driver was removed in commit 5d6c477687ae ("clk:
> baikal-t1: Remove not-going-to-be-supported code for Baikal SoC"), but
> its binding header, include/dt-bindings/reset/bt1-ccu.h, remained.
> Remove it.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  include/dt-bindings/reset/bt1-ccu.h | 34 -----------------------------

You work on some old tree...

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
