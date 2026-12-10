Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914588;
	b=etq+dBnQvErHnedJsHj/YaTD89l67uQLI7ALNOWHODuWZ6oOkJDPzJDK3200L7MJZRnt
	 MQ/gzlvUR0IiQcMJY4hMi6dZOwo4trswydfuMBv1SZ9LL50KjxTgGvQsUDVmhJ4PXvwDM
	 Y8+i6WRnnemq9cvVd+slGKXYzvfSPPPQRaxH3m1EqYZCdbKv7KkeilylmbOY03CXciu+Q
	 us82EPJBfsGnRuib/Wn8DO91NuvjgSmR/Gr+G0wBvwGm512QBeP0Ch0dOYe25BiEWcl3n
	 CXPKNM2aUcCV2ijAgd5I+FYKxleUyoE/HqG2JUhaS5tocI4FmAswroT+gYHfuHlOB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
	b=erRKbUsjL2Ox1CHAp7UDQ5IIuikhEqUxomcfO+JZghHg4i+Vnjja62/qI1vUFoCwSZDG
	 4KIH15H+TiBgmoBWp41cd1kjVv1ZQ4PGdaJFUPyzEdFFDLSrF22gSiYPSii0nmle2FcDI
	 rOSY3aROG722OuQZ8b9qZy2cG9JBQVzjERXPV+kT7LCsmT6XY+pWpdeEhR0O+0dTRtPeU
	 KBuTl8CegmAxxFY4ikubaMM9Pa9XuTdH4DzKax0GpNS1uwzaay1DH5z1UTuR9odL9Lz+v
	 7FHB/uBXSFzwgqYYsdDsn9M92v5PNXPXapNbZg5DId9mEGZQ6t5K9HSapCoJ2eL2ppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ARSfWveS;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9830606A698
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9830606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ARSfWveS
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15463135e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914586; x=1797519386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
        b=ARSfWveSHjNr5De4kKYSTb0ZM1vQKHliGMtR4RRXmGWniUXzH7PDxFEShF043zHY5n
         /HA6ozs2QsgEoMabrJfDzJPU8zE1e5O6bMcwgSc3gS6Ven+chUU9gHCqnUKVX2NqviPC
         f73C/VSeUXS23I/FT/RfRkif2/IY2HdOCHLaMcXPCt7b3i2ehXEvGY6X/mqhG78tSupK
         Q9BFTtyYE/dgL7ZgUN53Es9dxVPr5a0CofKhldMbwpFVNMKaOGgvbTy+LjAxAEE4QPYl
         w7GYbhMIfZpOgjVg/SiUPilPfSc0pJcPu+nTsL9S6bHk8tEAK0oIDJ1jSxHQIqCfIADn
         jcaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914586; x=1797519386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
        b=Cmlgrf6a+przrxoQbDvoblocz3pq/ml4a22gPaLa5FphIBX40JEhtNj6Pwfbv0NFWA
         RGeHrx53cyhJ2CrfQM36Ysl/egHvsOufkCO4pKBngCO/8btz5UX0PiyM0bhzGIDHvVBy
         vYHNlotEIOfeSbxG0vmKj+yuM73U9b1EN8qU6KyjhbVwvfnyDfKd2HVwLagA+C+YyqN/
         JPVuCFUCc1P5M7MdvOalQDjtJNMAYup8D+Dgx5FXD5wbmQH6LeZvu0ByL5L4fHkMsK6j
         /hDUpE6ZY4Q0Hzn5zehttrn5205ZZc8Ay07BOwI53vC1lYjg9Z+9+K1y57dxd/OLEtAw
         Is9g==
X-Forwarded-Encrypted: i=1; AL+hErHnChfNTccPvps3pPGb978EGDwDPDSwyozjz2FOuLYc/4jbvYaqbXDXHHR4P1xXXhLYcqaX6JwooT9a@vger.kernel.org
X-Gm-Message-State: APuU4Z9sZv/Iuwi1eSfibO8EFOBooXJv7yYYuQuX9iJKGIYyUpJjMfji
	aLIRWOrstAOpLtHgCp876o4MBuC4kD+ydR11zyaSkoFq3z2Yma9pwlFvpblVqheiO6g=
X-Gm-Gg: AZFdTZcu1Y6kJEt0uUEKC7rVxSYtOKLm3+7sXn6+9+7i3RvlmLDF6mfp3YycCKjGl/d
	jVjEE71ktCEqSUcbLppYXSlI7ipSCxQp0OBkQbUTvVHT1FuGrJhjxOOsiK3MHsW8SsdTLGMFyP0
	DWvhlisXEBOeetqMLxlFCLHBAHQ7M6n9R+nBPRja4SnHQFcpJO6g6QGWLqJJPi+QBtum3fdoYp2
	cZ1d0guLY2m9/hGR2x3oBdZfAEJzD5ubg5WAXDAy5ZAdWE0wgdupnfxKs6VIkfd4cYOP7W9ceqX
	qMMPWmLdQzAaifx0gvcaXm/rGMggkktybnei6NR/p3YQRcaE0D4Z0cEDLQX76D776cYi6CrsQZl
	3xL9hGT7K+SadWhMNqO1jV6M1kEQymGQ3RSE2o9MjNCoY9I+1Lfar5F+KRYkKa5aYu8p9uSM0Y8
	8WF2VkCpxHBeu01qV+oN1FBEDbQlsatVbSUK94NFu2xaaC2VBObc40sbE8pp8AP8VRTivFrLpkJ
	ORDjPJE6fEyY+E1wIIWWN2T4f8DOnTZALjFxEnr6Zga0LvYf8Ulnm7aUgzlEzwyk2fJb02GWj6o
	XxJNJdHuuQDQNdPAvgEtW87ekghcKNBya803Q4/pdPvYXSHMzk0=
X-Received: by 2002:a05:600c:8b01:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc0ec703c4mr120230725e9.0.1796914585835;
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm72306135e9.8.2026.12.10.06.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:56:19 +0100
Subject: [PATCH 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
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
Message-Id: <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=674;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UmvqhXKtlAEgE4Mmzgx+igq/glb91XJLa10S/bkgLyU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGr2XBuk4hY0z/X6f/RSS1J7KKsBotsmwI4E7TvGV
 bP+/kXuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq9lwAKCRB33NvayMhJ0S7pEA
 CSlkzFiXSCTqd8o6Hl7FJar3LyI9j7J8EJGR2+jd/YIHGpVDu2zqb3UKNjcLrBdH9hMxTP691vJDhj
 gYF+X7bqHJNrcxEb3L/Luy9+ftjdhyFfg3/d9t4qyr7nYrOahsWsn3Li0+kkkNPLIHoSj98nG+3pZB
 egJzQOBZ/zEwL5JkeOicS1WjwZPfhPs52UQH23vpwMCRYLdt1Q2KNFzq9Fo4ryQ8uvRP9DkHisuZli
 xGgrIhIgqOWJoXFI8PNsMj7DSopx4p1gxWRZ42HWmN0/Dbt4LadgWqxJTXOMoqBM553sRndvsE0Iq/
 qaF/+sOlrAJx/n44r6UO0vJq/MDPXzNs2ROqCFh4JB6kd2tcN+qoYGNIv0pmoC1WVQU7TJNRHR2hLs
 /KrqtH0oKWZ80PTbJ0pSQ8dzSU4KydfUDqnmDhPsIBIYdYPg67PnhxyePjjgvdq4Q4FVU/HmLFSsw1
 zJUu5SHpewBvnN9RL27sMK37LvZiM9GktkFxPnalxtyiLOypFOoI7dNAzTrfvp5sUsu6c7N9gPFXwt
 b2ozB0XLN0212u97UNNE37yu0jTXnB+K0mhBEFFDCYYbY4TESp+m96d9RQV/iXTmYhJqlB1rlprSsC
 B1ReSs3j1KCH32X5K4CzsUe4BLoOkEFK7pacKc7SzUFJsBK4sJdy9v+cKrmw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable the MAX34417 Power Accumulator as module being used on
the Valve Deckard headset to monitor the system power rails.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..71324302e44f 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1588,6 +1588,7 @@ CONFIG_IIO=y
 CONFIG_EXYNOS_ADC=y
 CONFIG_IMX8QXP_ADC=m
 CONFIG_IMX93_ADC=m
+CONFIG_MAX34417=m
 CONFIG_MAX9611=m
 CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m

-- 
2.34.1

