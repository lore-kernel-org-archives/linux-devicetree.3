Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=LxVgI2J7ZheKdFxLPUhxEUNL4rSJEPsWPsYZjS1kTvL0r6VwN3gX84pxumtp4I7CyoZR
	 H9vHePh6paAq+o9uBLO17MaHwmy+qcA018qM0nfIccm7u3cauKchQY9sC/HE7Ijmh1IRD
	 +r8CQ4wgrl9X4z01jOC6WsDtYj1acbQ9hiFtXd8J3+1bb22K9Nc36VT9N3RKoWXt6hQ1/
	 TTi4U5/yrVhxilbWRmlmvQn+77qxVc1q0j/Iy3M/Nn/IdD2sll6kCrkdya3BK750Q722V
	 ivFUQKgBRaEc2Q4M8pjemqMsmYDjALNS7SsALQ50hv5mz9mqkHSRVlbrJlP/tBIvE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
	b=Nnu/U7JZU+Nn8f+OjEpog178kKwVcUDSoJb2c71ukkyRHkzygtAYEC8zPCnZd0JqWGOW
	 b6womeBefVwWKkrdp2cBHris6KsY5BLNGt1aEEJDuSsv7Jvi4SGqBZ3l/G7OFsb85ToVK
	 xvFnEZ454PoRdqaPA6PqXY9NHsRgv5br5sTGSFev8ea7JBxvYgi2YOevkzXa8nLsNzVOq
	 GgHbzEnoLtO7cqBc9H3pryl0h/FEnwFxvjjgv5J9DKGv1GWFvTkj/GbZgUSnhMMwFkBJG
	 QBODNyY6NA0GF2wBN9HRmwCioUoh3HMNr4sKzq15oazYNYySXrky+9CZZYh7Lem4zxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CF3606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so136427466b.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949944; x=1798554744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=taa7oiwmL8SIyCyEZKQReJPnSh367pRd0BopjTy9eg+maQoNJdUV3ERHXMNP2YyAMv
         FoELBnXzSDvTbDGcTx6dojrcxX8LRQqI0+cKXye4kWiPcVvR39PCAryCBg4yJVlzRQRl
         uTRSvJVFRloaVD4LJyCtngZgR3Qj3mHvoYCXFmQXJAwvV7frlWJfFffpy0ZEuUpHPakJ
         Dnqeq7jDoW5PbKNTW0kS6jY7jBVBVSM3Q+oD+GyPxoHp2sZO1XeJU+i/vBj3F2YRGUsW
         0JJFJUj0BbDRKdOEGYtDCW0kZ9eD65Z5IUh+pCd5sYSeXb02+RZxacEjQuoihZ7eYQfh
         oYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949944; x=1798554744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=fy0LtelXXe8KgNNkiJXlhG8FSyqAru0T5r8DNxAckDABluZraqaJ0YIrvRTKuJA9Xg
         SxgCPx7dbg157FyD+0b+Vs//Z6V+0bMAQ1MVJQk7QV95chn7eUHtIsct4s8xProArkUe
         rz3Re4O6jccpD6XD+os9UlIx2VbLdb+6j4FkX/k/u1ijQr/LLDaf8DZArL4vIcPXNpsg
         onCa0d0Tyn3h0peFO/u9yGNSCgOrT7Gd9VW/iQjCUzizjGNNceva6CIT0dWp1O3dyHjf
         Jr1afmRUiJPk7naRvWqwdrUCvoGK/3FZuMoWILVnBFq70tbRErAgcj7JLpIICrZ7Lt3W
         7QAQ==
X-Forwarded-Encrypted: i=1; AL+hErGU9DW+84fSv2JSlIhvoV+jt5O6Z++p1hVgdkTCBXR0hvBnluRJ0w3xBIc3qG8AWNsoBWur4ohTURvg@vger.kernel.org
X-Gm-Message-State: AB4q+uGnenyiI8QAw2ZYXsa8JCPUR+GF3PhyC03WJyfJww07TZMMOPd2
	Eqa+zh7aznVRsYVk1NtjstoUX3emIxqmoAMF0gb/pnAV8yxNmQiVYqZ1qsUAf4TewC0=
X-Gm-Gg: AZFdTZcqvtaT11eiW+8qZKsQ43YecDMorUykVSIN2deysd+nkCHO8mj7gKEoeROdN64
	JgYIlHCPjrNci71iA+5wKzgFG7oJRVzAnSCafUPoXqKZlhwffRemkbC89jC7ESVHRmynTY4ZJVm
	nUM+0Ete75MxQcnj9KfBLtUtCnppJdY6EPtvV8qllXaKQ/bOR9/4PHypdSdY4LPpE5lzSCqNSoh
	MKl0tFNLZmkZI65nJNS7l2oU/obzz3N2yNnkNcr63iL/QHyanY5N85n1AXX8u+90YrLwWpGwd3U
	HYv0wakOWgdKy/YncN6UQNeIqzkBEVUDRWAJZNdSDKVlhjbDkcM4BCul7mzai5MgmRarBaVzi+j
	gqPYyglhLqtC6OBk1F3Kdb19GVTyJklWySCAHxFuZ9diZv4+igSE6HQ3PJyJOFJMDUWGTZHeihm
	NUeaRV2R7IahjOeoCOY1aVX/t4lLt00GuRUE+zzhtY/32YEWaOrRWl/wK9kpc+W0eIorJTVLaT8
	NCzYWhrv2mUiWngBtOMY7IHFrde7UUP6aDs/gPTBLqGl4EsQ/MtxA69qOtN9Dck2pR62LYIp6Sl
	2ltEqrNYs5nydLTPDu31xFHsKZlSmokasELEAFRWvpmsSbaRoW56ZFGzlIBYn16yw/lQ8pMkGmO
	u4yELSuBqogVqUcs14bvhhM8BkXDj
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr154022966b.37.1797949944121;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:17 +0100
Subject: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1039;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=31rIq73et/52UiPHyB9Y488Wmutm6BZXLlJTXRH2AfI=;
 b=ldN7Br/mJFiOUtH07YjjqL8sKJJUEg6Ad2iUmOgGkuW6ZhQrx74F0OROrJZbJTR+3oYbXmK5V
 es32g1pkYQfCPuw28xoEsJhNRWuVvU2PBm9vTNkbUM2yttTXoMxLGVW
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

