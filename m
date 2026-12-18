Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=KwwNtGZTUwoKTJSD6VnTct21rM8DH4KdIQsg9AF98T9F61D949eYr/2ggxJ7WHpn78ks
	 aW25bkcwyOyqkphCvqb5y6AfKHt9xTo60usmCCXy4OP/xiVPLuI6aakmi37P9qROBmbW6
	 u1erDVS+oaUzUl+zAoFZlxOyHkNWkKvQwhBKFlmho2yKob4c6lx6ynJYyWz6i8Lz7WpuQ
	 ULFPtyn1aSEXBZO9DDsULBi+BdaOBhJbpCD+S0ueUgkw0Er1YIbUyknE1zAUI48ZhAS5R
	 KNmokmtnjDTPDW8lxFce3KVBB+OpDTzpfPck4RiPBNHO2FXJroIQjlhBH1hGpQItpLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
	b=HCGFi+U5IA1u3HWPNrFP854V71OUmLk8cEBMbQWzFOUJz5M1gnCJd/QTQWFzIXM0x5zF
	 63HFIjtheVUlSAd7t/nJ+cMuxKPpcJ/n1qc1EMQ2LPDeZa8SRvldhAlq10YbmEQfDWTyB
	 AXTPlUwC9LvdFs7HjLl3oOFy8J7MARxU83OQWPT8VT9Cq/j39hl7WVXl48TsyKIKogssj
	 WSMrZtUu7YyQQhyTZPQnAqFbq7DrT+9NOYNe4KEbTc9b/RT0OWa3WDZsfQnRpcvQNgIF/
	 ULqSH6lLpLATZHawdqOB2K+pC/Fgt5fL+vzHnQQshqua3n14KaPMll+Fsw0zPDgYcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9728A606A33F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9728A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so332414166b.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611992; x=1798216792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=TUnw81Ib1h+qXzxWe1jSxTwxUOSlCbGx/OhrN+pVjqNl2XiWJ5bYbaLa9q/j+2fI0n
         WLxXC6uRP0uOpEpqTzLOcQ5X+zhqAtESGArZZxjVQpdH8JgP4j5gn82RRpQSVCV5y6A8
         F1up9Db7/1kaOBuT/1vObbgujt+iUlVo8PiWTnDs2y1YkVvBuX+GezKlcSDVwW0H0AC+
         yjIrKDoh+sebEtKbHLVWJX4pVG1KqF9EtiIErXh/j+ISSLSYR3eUbN3OErtiY9Y5TFxD
         beBfM9VchetXkhFYmHXt4l/TPuffqAXEFBIS3befcYNvsV5oJJv4RNbDyXA/RJmascrT
         doYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611992; x=1798216792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=Bx+bR5ZOtNtRNhtvM/scZ+nQpFqh/UBfC9yPlTPO8LRGtoeLicahdrZGGVvMje8i86
         6cV1zzLWMQaNnCbsntqAyIqnFULCMadK11Ux7Zzdh2YwNt1xFro1HwgpPwg8iM0qq+jV
         jGQJ8iq1JJxqcJxud09Ya8IlkQHI3nrdTu1x6PBi5Jx5jY+z/yvEdVOPDsThKnAMudtS
         TTF5p7MiHXDi6VSBKI1M4RXyQPrEXbYgZutSrI3+qpONEhmgdR1rXZsGeE9ayEtcbHmg
         FjsUijCJ9KUjQmyvdRwJxw+JxmQoTvim08FPap+frbvSFHOC3TY6O5mBHle7c/ys11yq
         0MLw==
X-Forwarded-Encrypted: i=1; AL+hErGHXA7m2nsxMdwTMzGlpDMZop8j3s/BVQMaS1zstL1ugEV+YB5yaIXeuTZx5VGtC38Jd8duWj8+DHSt@vger.kernel.org
X-Gm-Message-State: AB4q+uFU4HIVpaKaaQ++BVxCral2+SWSj+cf+f27aYTvRtsKvg7BTel4
	FJJrgMGOo+VTVB/Ir5Y+G4+82IJIuy6LbQgLFmVmCf9m1CJCdWcguRI9HHWP9zQTAGA=
X-Gm-Gg: AZFdTZdhyYV7jHp9DM0m40LnFq4Vq+WMTEhE3nIBBhdizottm4zO7QjUyfLY6nA3HKL
	T2EQCgG/rNR27Y9b6yUmR2pn/BKGt8wa4vD3fTOVDSW9vo4idysRRhfjMuL5SWk3lpeskkNvoXr
	ESGKbdj0VMlMTpXk1fSQDZXUc3q5OXcjTNUiJjO+4F6tyqrZabq64c1dyb4MMGf4dn1f/laFgaa
	bkVeqJyhj8iIHomCkeF9N9NjY8h/1m7K6aJBJY//sPQH5QokB7AqXX4tfCakuYC0G8pHKpOuFtV
	4Jc+ZFOzWkmyQCSVu3DaFXwZLohtwd97Q6ZsSq3h1tqB5dYhoHdLaNFqMOkyC9a5ifc8O+4sUbf
	SzwHftYUbeWdzo57yicnLr7GBAPqOCIL2N8uBkCgizOJ74M/LIRDv5OZT3siTOw+Wg3rj4rB44E
	Ams0HSyPXKfIOJqYC40rBErbElA/HUpAMmFKDXdsb9LBldkw5vMvN/LC9SvT4XNN5+wYFhvHPyo
	Pyk7FnUQN6uq2MqhfFh3Wlc95JgERxqh2cTdBQAF32NvtmxhsYT85qjILtboV0yHWqqKvT87AbO
	GAlzqyBJAh/ibNKTRYwrwasPcg/aagd7JmQsVSObruZ6s9RrJ0SaQrTZ66z8S11DOOGGP6fSmXw
	1r3rg2Auj/Q4+eDBVdWliVDToRn8b
X-Received: by 2002:a17:907:2d26:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56a35bfe27mr433025966b.28.1797611991996;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:40 +0100
Subject: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=1021;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=OHIEN6dGdrq60E+yQElIjU75pcOY3kq1OLACBGPV4ok=;
 b=zrcxvVU2LPo6ajnM2ir67LfveYIEN6hjfVIXsjILgJN6W2RxBHz7TkM/EffDDScCqM4DFLoDI
 K1T7OjZw1KIAg7TdxDgACi74bQRv1+VSWK8Y1QTDJAQvMdhDXqKu9w/
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..b846af3f5ec3 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
+			clock-names = "xo";
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

