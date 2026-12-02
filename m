Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251658;
	b=Ex0v+I4pL2mvHnL1Pi6qgHFA2Bs6dIoIFaWkFaA/YeM0u8YhmEWdAegTbc8Ws5pSP71K
	 MZNQHWBh54z/5R/mt+lpj/mcanYjSHknvNcQfy3D+jPB1RbUKvfePHwjPfyw065cz3Fsq
	 882UNjHWjBJ1sLWhehNEh/kVFYfpieuEf9CdmRJcXNfYjKvC9DCHavB9MK3zgC/KJLVQF
	 WL8Ubg4AVV9l0vkFf4jrjWWwNvLBj22YvmMNkmKJArxSRtOWHseAHGrRXtx2kKsC6LQvd
	 91qnzsX4fz6LJfvxmpDn6H6RWdldh0UFzc4yMbLmY+bLQg9k4V74LekX7qA4KAJsouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f1/fcgg4clBSfBOjUUNtolkhk+7ngFF9dyGh4KebMHg=;
	b=alz4aIVZ0c/VeTBF5KrMrPVE1VIAa3n7+eQuTKJHrvG6m/IaPjJkzZB2I9tAxq9Pi0GB
	 U7tF2xGp5G334I0Axk+VKWXagyNeuJKtG2nsCNocf47UQd1u/tJQPgykKMDSQ5rXTnqcA
	 yFtlj/ZEOI9EKsoKnlHc1f+J41EW1XPG8QaOvGP2vVDVIo7eolaKp122HBnac0mHXz2VN
	 nJtEaMOlD7Qfc2QEV21aFBvttOOl4VU8RUm8UJ2aWpjINyHkHJG4tyAWoS9170iWmCpvZ
	 mcibdL5tfmRQe5pvdbrlaGpPKtEswm8Wfl4aqZtOZm/OILKS3SV9kD5fD7052OBUDmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3XMM7im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B5860A2637;
	Wed,  2 Dec 2026 22:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3XMM7im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0511F01833;
	Wed,  2 Dec 2026 22:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251658;
	bh=f1/fcgg4clBSfBOjUUNtolkhk+7ngFF9dyGh4KebMHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X3XMM7im1RxlO+t4AWl/9B8E38CRgBLQIEg7937j2vUjNVqobuu3f0RMzahFFUPBe
	 ENcRS0uIpGw4+LHG9TMfA7AhggDO8tPsgbY7iAVrqtHB/D184nwmjnr98JvPPUiSvK
	 69t288NSJ8R6ujKZAsTT1EowRjhrWNvVUxAjU7PDxSmDcAF+t1ZDlmBgsokp/FAJuu
	 MT+XLNjEl//Rn3hwKale1gSrSS4BbVbm8oZzaQStG9lvoqabPThzbZXjXtDcmgvzxK
	 myCBFyLCQ2YeydXCVXIx3NHq/urOUf6Lq0GJ/1LeiC2ZDKw4llQHAZVWELCTkjS6CT
	 MevIc1wU121Qg==
From: Bjorn Andersson <andersson@kernel.org>
To: devicetree@vger.kernel.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: Jianhua Lu <lujianhua000@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-arm-msm@vger.kernel.org
Subject: Re: (subset) [PATCH v2 0/2] arm64: dts: qcom: Distinguish Xiaomi elish display panel variants
Date: Wed,  2 Dec 2026 16:47:17 -0600
Message-ID: <179625164024.296460.14944576618373003618.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127101942.3215633-1-liujianfeng1994@gmail.com>
References: <20261127101942.3215633-1-liujianfeng1994@gmail.com>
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


On Fri, 27 Nov 2026 18:19:18 +0800, Jianfeng Liu wrote:
> The Xiaomi Mi Pad 5 Pro (elish) ships with either a BOE or a CSOT display
> panel. The two variants already have separate device trees, but their
> root compatible lists are identical. Loaders such as Stubble cannot use
> those lists to select the device tree for the detected panel.
> 
> Document a board compatible for each panel variant, then prepend it to
> the corresponding device tree's root compatible list. Keep xiaomi,elish
> and qcom,sm8250 as fallbacks. The binding now describes the panel-specific
> compatible lists in place of the generic-only entry.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: qcom: Document Xiaomi elish panel variants
      commit: 2f7fbbe5931b74ecea6fbd4a215b4ecd3b050435

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
