Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997430;
	b=Y5TytikivhGQCxvG9SucK2wX7I40l7zsCKOT5iK7WMaU/WpSN9EtsbPMm1KdnnDHkTn+
	 lzZUisiaY0TWlktgH0VF7eaA8VbY35bo28zzm/uA8swVzov8l4D1qLbPd2oFfNqc146dZ
	 tyDuzdQprdxPpokqEeiNmg9iaSy9/TKSjgvCobhzn+ch3yuY+6qfUg0auQKahHwEEibX3
	 FECV6aFXo5obUb2RveeuIifpEKxAD6n94H4fpYt8ZFMY9UlCKh5wjaLMvODcPf4/uJsnc
	 4CMahg/ap6YK7MTKPrwXs0dxLY1M4mX6meTyWm4Eiwil612EppEkEtzj5Cc7rWMs7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
	b=yWg0PtX+wLF9wJwL4MfmqwHD/zW97FkCfUxDIke4/ONr6uqi/UgWTkCp+OM7/I4b7SRY
	 Mt86+d6WpbjDJTV1VrroVuRmXfGGHqKFHLoDfidEKg4h1Vz92pHI9SnBUlrBK0C0kMDX6
	 i7Pizx0thh/SoU9et011VcOoQ2eY2xVAoG6z6Md0E6g/bl2PUxvM6gHNHz4gX5yN77d/0
	 DhO5LDehyHtmFnN9AGWXIvIMsXPBNJYK5QcXjPUB7A5tGntprlzHQ/RibuHbGKuY40B9+
	 yvU1GQz12N1B2e9d2dqxuWf5SR6fn0lVTm9JOg0/DpDcESdYf6rgow6b3UppzEe/p6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rbogKNkc;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B747E606A688
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B747E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rbogKNkc
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so8442985e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997428; x=1797602228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=rbogKNkcdTqEnAOI+9D4S99Z8Yz9h08aU9pcwMZMTXFL1MXG2Z+eOhkDHAnvdemb97
         ZwS4e2uU/0FJE3Xj1FucOgA7uVx2C7jFqvCKMReBuIpzfx+KAkuI94AxUViWQ4gYeMd5
         7QCFFZ7jzA4/wtcvNqgPwxDha3ospIVP3ZKok=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997428; x=1797602228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=BUgRS9vBM5cqjQzpr9hcCAF8RLLQDh0YIW3PxnWqeAkNaRlkngzSFHv5Q08Q3+yGSa
         ZXeTFGb52KM2fgXcgIONzHgpIwxHTTniPW9pRA7KNdRqmYx+nMStxtIadVdfT6OxWY6p
         GmEo0j1iKf4QO2c44nvBDRzzpZM66G+qN7VA5PGLPQLADuJlOClgYDFJJXpvYjnGSl3e
         U4yp4j4KO4G+kC3jUj74+xSpIFa8pJyTSDRTAgan8ofOfrmjfp7S1TQVWZ2O2B15MlPh
         sThAUuCCaYNsHZQi+88fvWCEvxggRyukS0bkWtW3PK7fJtAv2m2wIo5l4CgzRtbZ2dcM
         Su5g==
X-Forwarded-Encrypted: i=1; AL+hErFiBiORFPl3ZoLK5iN3ZGkpJ+qI5xvV4/ECMvf2Rap0/1Evg9zvw4eA5inmDX45RRsdMXzVgIUcfYNQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/YDxDdrAAM/o1N3jfmpiWX//B/1Il1cKv4brzoXfCrd0OBCGUn
	cqqRKlRFZxQKlIuOLUGpkIF002LrGWsp4vcpzTCwwJE952oEn7S3uJ4wFhdGQFjbBMQ=
X-Gm-Gg: AZFdTZeJeqcq+PDL3g8Gv/LEutrkQtG3ryxzW49MnANIvjd9/ZFB9tF3K8KPU0NwRvb
	L3sdt8jgvmGS+cG5oX4oFWaT8dcVQ+diiLGPzGHMIHqlboT9PE+uL3U4Mkguck7ZZ6lsm2re5O3
	pGWrE2P+S4wXKE5GyHDd+cXy2r7BXrNvWqstIH6B0buFdHILQFNfJRV+sZdQnWnyhAWahlNfE1w
	1OPBDjA6dJNPd1HcYEHdj8TjaWgQ8HNY05VoH7bdzEksmHRNsu1rguADX7EhXdTXU813pd/GiT2
	J+g73h5NVeJlT8D8CGv3pbEKgiVJ7l2NlcqGOpa16YQUmWXXmmrpgO6LCI7LaedyP/cKcnXCCLu
	CnyImk/+SWuUtY2hQ//uJb4gqFzI8zU0KDAap7qy6fV/cYu9RXcnIAWC2gcGI2kbdYGX/fRVmiG
	f29WlzRfKK4gopg5qlRW6WU2sqIRs8i9BBNc6QFsqgpHdfsBPq5nu1N2uZu90/KjqyyYd7nTGyF
	AAuu4jcTMVdL3z6UupXaUVk5RYRZVWSVT8JxGbeo9wipwmRqQYH8WAIXVD3Q43tTrqY3komVLBy
	hztlDhHRMevWapKmMbPFkvVXbWORDZq09Pmt7FIcj3dIISrTK8MnpyM9Mq0dLumSKam7IjHDjjb
	Prybe0JBii2bl+C1HZqzvQ1MIKIZD2Df+6PS9h71RLz5MzmR78vM5ekXH6VA0vA/UfL2gjL9SIb
	70olL0WLPmNooGAiAq9ZpCywQHtA==
X-Received: by 2002:a05:600c:c104:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc27a3d82fmr49533315e9.23.1796997428205;
        Fri, 11 Dec 2026 05:57:08 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 14:56:54 +0100
Message-ID: <20261211135659.1610084-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Drop the Fixes tag. The patch must not be applied without the
  driver fix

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

