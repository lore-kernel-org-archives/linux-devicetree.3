Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984198;
	b=IZfYPPTaiObh2Gpq+TJDmFNe9T4w/22hpp+QWoIRwIcanBEUwlgyx3oNbITgBZMajCXF
	 cjKDlGUxTq/ftRP35sYpypVJPOjxA5uU9EpUmPkFQaFxlW0iAJHsQBP+FCra6lFTYb2hm
	 cmjuBruFFSd+ovoJ0kQU5UMkPA/mMkQEwrqqxFvJCrrEZyn/3SVdSC4gu8/IM9HexA/1B
	 DMpFCwHIO6zakD20aXLmYZM/4wUHsC4PyU9Br808d9SPFS8l+nANr9rrGRREF70pWQNmj
	 yLJfhEVstPC9IouSqpyhWw77V0dkhhkLTIaaaSkEWWZiYupTOAKPe31EFosjq91VmOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
	b=o80z481wgnH66DwxkEUYqfx2y5w0c8W/xiPS7p/p+uucStr7idFJuYS/qkS3wk0BoNYb
	 2T+L8AxPnBc0JGuhLHshJP72BnZd/UY4hiP+P5eFGrlJln8Ne5G9ALnI7QCp3PCpa/t4m
	 XAIs+nnPLmyTs2pt93tMN+gJUqOFFaMb+euIunJDZxCM48fZvty7hReXR0M0YatTYCywA
	 sJtyRuaRX/9/GY5FjJ4GsBaYEUrlRVI6oHvf7/Nw46k7m0A10guplWDm6JICHt9NAWYoe
	 e8mFkJUqviiklKHSPrgq+WBsiu1lcbotk0z9OKtR7T7oCLnsyguCZmTcZPoCtdN+c2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pqMEuZ8A;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08C7606A336
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pqMEuZ8A
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3500865e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984196; x=1797588996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=pqMEuZ8AOoLWbmMZs+5tpxqQ4JFihjcXgHUQ427JplySXD3nzMoCkiaWR+1ocoTZXi
         ceOz4rzu/RvgqdIAgrVV3ul5Vz5P0A4I7p8q6y4Ve56yRxb1/igOIa/JojoI4TGsKCmR
         LPyjDjG70J4yNJQ7KMudvY7sgZnaOAvVfuLBM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984196; x=1797588996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=WTgctA2xpEngaC9ODWn7x6f3MTjoW//yE+gI1Kls6UJ/XLxPIIQAQddtDhL2rLVCCL
         XDra+AMPEuMSffII+SNyYB8h9qLZxoW3Q3zRYY9YHIR/8Qbp8JN0IaXNzr2c1lKNNC5/
         +7ZegshpZiaowCO0/VaqWs0rMRCi0PMVtqCW/AQyiyss7Yc9Fm2BeW15Dtw0Na5hi+tD
         JlL6JHlNAt30MMs/O3m2TY7N1+uwsbs4pQIqYyaVCr3YMV81axbnlX3+vU19MIqQ3M67
         O7pHNGyiZf9nCURm6MF9p9atdE+g0hRvcAqmlo6jLOpwYqcQXGxhPlyzLfWYqn3IhS7T
         DNSQ==
X-Forwarded-Encrypted: i=1; AL+hErFdv4DsX5GtRZHYWuguidYqBKiUMDYhqZnApifcp5pL6wNLqWzF8AtsRorRVQd2RbnB6EvB6wcjxhw9@vger.kernel.org
X-Gm-Message-State: APuU4Z/wWkcq63BPUKHvObAHQJIBbEpb+g8Y+03YoOLmzzRhyOT1GkK1
	uvrdEcTBHz3A/aY5hYlumz4Mpkq5mw3VLgalsmVCIhUphEXjZFH3QO8TD6yLO+13lhY=
X-Gm-Gg: AZFdTZdXJXDCpWzDzC3SQQrDgbD6iFshUmcWYOSqRNGCBqTT9g8tvcb+XhUkOmB6JtK
	HjrRiRQ8RHWWeOg8cuCc6co3IrPcHZ7XQw2AjbmEEKmq0VfYMSZ/hyT4jD8y03U+mTtq2DQDLrx
	Qk3T3V/GdhgnK/IhvbwWQiPhymP7RJF9jwR9Nml1ZkHHFY2fEA7yj/RK5hYUwXUc6v4xtvcC393
	YifCYDZM1Hr4p46yxg5nHihPElz5uhZfPr8t4BHxSl7EKGvA9kTQI24T/BooSkjF22BH67wN9ZE
	7Wt9fRXklHS7smCmTddzCwqSygPpBzK11SPjsa80dtqyc/iOo5b0yGvuTdSx06LSaDTLPtjifs8
	q+Wig1QM9LUcl1Ox+OfbmnSCicUx7DgM/4Z/Az7+wQIwWmRqbOiJRFZbqUJ9g683g1TIfrBNjJL
	zFBHYG9wUcOrW8GTSq4GhN5eCL7KEnrRO+lVekv92V2ZItcNhlML5QrUyXWD0m5DfIptElwXiIN
	cqacz+eTSY+NQGvEj6h4l4YnHFOK1R8m78NvM0gzAcI8S84tSurh3knBGaHNaLwiuoNjz5dSwua
	Q5Aq6xqUwjpKwm/oBcy6Ef7Wm9BH/EaMU/mtGJ8gv5Ex9YaRiJXtljdwWdrfF5K49wrogMaK/+B
	dYTx/CZEc9Y1Hw4QLpiMEkObWXoEEEZxQrZ2PmU5mpKSE+oUZ3OlQLueyo9I1Obvc+jcIBw51
X-Received: by 2002:a05:600c:e54d:20b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc27a253b8mr23335215e9.21.1796984196239;
        Fri, 11 Dec 2026 02:16:36 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:35 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 11:16:15 +0100
Message-ID: <20261211101618.1473593-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The reset line of the panel is active low. Fix it.

Fixes: 33f1be2df81a ("arm64: dts: imx8mn-bsh-smm-s2/pro: add display setup")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
index 98dec3c42060..5e4c3f00412f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
@@ -96,7 +96,7 @@ panel@0 {
 		backlight = <&backlight>;
 		dvdd-supply = <&reg_3v3_dvdd>;
 		avdd-supply = <&reg_v3v3_avdd>;
-		reset-gpios = <&gpio4 29 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpio4 29 GPIO_ACTIVE_LOW>;
 
 		port {
 			panel_in: endpoint {
-- 
2.43.0

