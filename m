Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670117;
	b=dpb5Pfb5eOr2K3qF8IwHQN0gHtifE0Y0j0/bNxJZxCpQS4Wbgoh9fzBQqyaSUR2MwlgO
	 H/shwNdnFsakiaPvOV3DeJV00FiwZvM4aFyWqWb7hdia0poGtPV+c8AwuW8eRDwi3OGyX
	 xrg2B6NuJ4yqsH6ocLYwckxbDDSlfm98Abq9gHpAC8ac64dJiLuLgZw8++J5J3c7YaTlL
	 8yFuuFMqSkb39L1DE1qGS4M+nIMT3GD9mFUd3eufJlqXxUOPyoMNe/HO6cteoWtmgV0Di
	 H0ijcjEssKoYO13C0l/YKcHPegr2SY0W/tpXQTR8dXa5hLovhF4gMga/br62HZSLumQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670117;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kp8u2EHi7uFp4N+7Kwt528Jh8YOytfgV0Iqp6lS0e/g=;
	b=dDS0/iZ5Vnu0R8EvHbK7hMlE6cZ6VfgOl/iHXPsl4Btmd8FCRzIVXJEwKjHTSqtWY3q0
	 ev2RTLIKenioR+HPm0WTSi5sSAPg3jXY+XKe5AESirzfcKDO/lOHhlh7bNEhnWvR5nkHR
	 tm3oca+OFtXLWufuXs74xbjc3GbE/YrKpxHcXaVijPFOpgJvnnS8YxCCPX8/Q6BO9EQ4F
	 HOaGAg8VmSrs2Pqee6eO02W8eg/YPLG1Fh4uxLDmgLiIh0ctn84BQUJTKlSCdU8Cx3uTq
	 RAvrYLmwRRaz7QsUSynreiaq+T+w+P4iIs1fKtUHHNezk2PmW5YvIkWDkLeN2RBFOzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch2fvoSf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403F5606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch2fvoSf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6A81F00936;
	Mon,  7 Dec 2026 19:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670117;
	bh=Kp8u2EHi7uFp4N+7Kwt528Jh8YOytfgV0Iqp6lS0e/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ch2fvoSfeHqQ1m6nDtMVE8wmJpxqRw2xq5Hnel0uwZWTN3sczGvbKwbI5xGHBJy6G
	 /YAk9npq/yuUtCZTGjgtq5hNIpmzQt1AwZhdIR9y8sjcH+trUrxO5OIY2yboEV1q16
	 bEAVGbAIWU4skttiAAQdzH2NlxmV8xIWVBdIkKX1s19dyHB3ANGwnsezDu8byIMke2
	 EeDbszMM/RAEjFO2toOI9qkgU6PNeliKKvYOQvykdHkZTDA3OHoirCg02UYulPBAFX
	 pUZ9WBUHiT9RLBEUI43SM2T+LWCS8KFnFhRVLBoqPEZ9n5iDhhXHLtazH4S0GbpXkL
	 0jaMKdJaQD6ZA==
Date: Mon, 7 Dec 2026 13:01:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: rockchip: Add ArmSoM Forge1
Message-ID: <179667011465.2468424.11478378790216323991.robh@kernel.org>
References: <20261126192746.1595707-1-jonas@kwiboo.se>
 <20261126192746.1595707-2-jonas@kwiboo.se>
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
In-Reply-To: <20261126192746.1595707-2-jonas@kwiboo.se>


On Thu, 26 Nov 2026 19:27:44 +0000, Jonas Karlman wrote:
> ArmSoM Forge1 is an industrial-grade product powered by the RK3506J
> triple-core Cortex-A7 application processor. It is specifically designed
> for industrial gateways, HMIs, PLCs, handheld POS devices, and home
> appliance display/control applications.
> 
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> ---
> Changes in v2:
> - Remove unintended use of zero-width space in commit message
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

