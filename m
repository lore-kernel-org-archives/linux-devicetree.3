Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178516;
	b=lrBrABgGu0j2nXtq2FN+Q98QzqSA9riTbm6HRow9WTHfnECAwQ+EENsdzGmoiKB1Zi0s
	 tT7DWG7tIBH0rwh1g4PdCKbng4qcIR8eikBY0NjauijFSow34d6S07D2T5uXjPpctNnB6
	 oz+qLKR/rz7ZzFjsPzIB7MNaV6Xi0PmGzukIrEClneMbcPQFgx3f2kutuur6mZASDxMw2
	 LG7mxztArufD8/OmdHajYiqdJyXfID3K9UPD7tQPrBVmrvpb0UTCIpzxbQIOWpFDmy8Dr
	 8b0EQXUlwyOZp8XkeeQ5b3VxebealzvoEi6it879zsMbEzW5+/N2ac1i66IuA5DPx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AtC4U1RwCx2FA8DMPqT6DqM/Xemr2+LkVCT8f+KzEic=;
	b=Zr0Y9Yvn4J5pWbk/raroLG174Fi3T1rTDGCxhbX1Y2+dtgLb7GGOu6VhT7kVf9tfh+46
	 ej2IhDHlveXekiTQ1qd5IjmSO84X112CvzDrUP/yRuE+7uu50yTusO259ykQYaesb3hM3
	 gNaLORhdsvn8vvbpopOgj6Oxi5+R9cxijhrB0sjVf5NqFehXr8slFMak7N/Fo0sOfoTCk
	 jMJA8AJAREZpACRl2xnAviGE7j5+J/OcMGT6qv7sEtx+b72isywNWkfEyZ8169h2WmhCb
	 9OZMeJ017u+dgs4TxvLVZGN80OtH+yc76PDtgH7k3iNUyvWkNaLryEoiRNoMIOrHryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W18pgA/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A52606A68E;
	Sun, 13 Dec 2026 16:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W18pgA/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44DDD1F0156A;
	Sun, 13 Dec 2026 16:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178515;
	bh=AtC4U1RwCx2FA8DMPqT6DqM/Xemr2+LkVCT8f+KzEic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W18pgA/PlcPHpWEHn5NFNaw7Oa3W1YgbR0MMimsW2WFy8oHc7E4X+lceLk5tmSj4K
	 ixCWPvW/tjQfYrwYJwWIpW6k6UyP5qcerFCYOCLaazDQMZvjpK8CU/F7tIG1f8eMvz
	 8rGJkEPQ4lkRKp+ugQsm3JvA4WkGt+UdSa5MEi1ZnUezcIweEwgyzTTwggao/bK3X0
	 XpJKi/oEutnaFQ4xRVmPGsZQcC8FEJ/BUhEdG5nrUCGIgEhij219+ADVLgbI9h/QKD
	 buvW6ok4gpGlm7bRe+SKI6nB5PCZqy0hYpe/BRL0zIL9n1EWiMl3GbHmhcF4vdBDn8
	 kWAv6j8EvHVCg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: (subset) [PATCH 0/3] arm64: qcom: sm8650-valve-deckard: enable Type-C controller
Date: Sun, 13 Dec 2026 10:14:47 -0600
Message-ID: <179717849263.1234987.2247299785506698758.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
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


On Wed, 25 Nov 2026 12:54:05 +0100, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller,
> set a regulator as always-on and enable the Type-C controller and
> PHY on the PM8550b for the Valve Deckard headset.
> 
> Depends on:
> - https://lore.kernel.org/all/20261125-topic-sm8x50-pm8550b-tcpm-v1-1-f54040ccbbaa@linaro.org/
> - https://lore.kernel.org/all/20261120-topic-sm8x50-pm8550b-usb-vbus-v1-0-bbda7b708359@linaro.org/
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector
      commit: 19df9f9a7a7bedaf910d1dcdba5494b3eab2ef3f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
