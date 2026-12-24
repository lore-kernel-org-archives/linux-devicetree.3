Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130775;
	b=w5Iyn1S2W6P4XjLa6HBbLHA/dVbvrexbY8QFVxdS7cMoWi0e4aTvLu0HfE1gjS0fYwrk
	 PMG9o0YyUf/Mdeps5p74kqNHenFAlJ1uTDG/hcq4/bzslgJToVqXGTVcapFjwAjet90A/
	 7WC/DCtCiDRtAb2oeaupFl35S5wecBarIPjRktko6Eh5fkm4j0L0fqOxZFVRyVR1uidnC
	 rDOTagkkaDZV1tDTraJtB7mzezZq8BMN1heGIL3v6ncn8qveARgXapZs1bSjxIfsrA9Y8
	 VFzUKN3b+q1Dr4l6uCcwPQHdJjBEOeMn/VD+u6RT/JUsy1hTSEmRN5gQOiPcI4bpkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
	b=DSoEOsVuGkCgbc0ZHQgg8UaN2d6dJLPHBTqp2gPZfrgBQT5gqOILeyAutBV8o+rkSUs3
	 4KFZhJTUl+HdbLOvv7OxmO+jS5cbNWutsgi3A5bhukNeLLUfcIerJVVGTwXS3VhZ2BxcR
	 BFH7QgfrF7bJKpo9kveF/rhNz7Fz2dlpqBhQ5IQ1Yj7kuFJS3lGKThYO70/56GWyNrQM1
	 WBBgILLYrY8/5aasDna4vggaAGVpIthg72m+4SityqCRJ8WAj4zw5HH/jzctN79CTbxJW
	 w8RnuXXCp4k8O1loc2qvZfBQiEg4RiNLLxtoM6k0Tj69cyw40viN/nacG6qnwWBNwIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B72160A2604
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B72160A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so23662815e9.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130773; x=1798735573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=oYrxjLNlSoWIE7TEp6NnjnDfiy3WSZt4fcQQsWZW4BPiO7x3YOrMctGYqaHG3QV8VY
         1M5UWMX0EARK8TvJ6A5xPDnVHLYr3sxIsgrE68GlJZ1+Ezeo3WPfyKSc7Vz1OKwQYK+f
         6SiDaLsvEZIabGN9swIosv2f+wwX49HukA8yozDth9/3VNpsV35RsCrQNy1qITl4nyhI
         BD9AeZVMbA3amR6inISM/B+NkG7u1cfncyB8ZvCNPYDYWHN/pqK8YiutL0G/xUGRAa6l
         H+2OyRAABStLMVrw1AZVngo6sYht5Q4TLwstsKbNgL0hblGPs6IwQ8xpuv7Hpc8k2tbO
         GUWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130773; x=1798735573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=BVxw/IUnDMZI72qprwRA3hM1xXxdXtN1MtG9TAYcwM1WySZ8PC8RJXTBDngUcgpKnd
         X0pRtUxfNceI+jzGFdci+97AtrmkhB5/in1CebUqkxuSn/oGLLzoHWUcOr9ihF6Tnsty
         JNei/kKZa2bUQNasFs9S93cR+UUOeYo4unv6eK/9Ge6pv0GUBuckZx4jrRn4WZIjtIKQ
         97Y6VeQViXY11P4Qe3bRmUXB+qdAU96YKcWAzfzx+tU6CLfhNoLceDvYFKviLpHdITjY
         KXx0mhP5YB/RX5j+OLiUiWYwvQwD1mHcZuxBfU9fXovd5WQ4WGhImZZIjMW9/cN+Rx2f
         eJGQ==
X-Forwarded-Encrypted: i=1; AL+hErGZr4mYQNEEXEXQqVCj6XJD+lk7FxpVEuPQ8lCxyXzo04GwxLFOSNLJBq7e0GPItruV/pCMOIV6+zSR@vger.kernel.org
X-Gm-Message-State: AB4q+uE9m70e4b5RZSaZITWvKN0Ama7Waz7js87LhdALy8ahXwMEfKfp
	YXoZUyZLJzBDhjTmJ7dLpnXdktptPPPQ0IJ+shgotBoiWw58JxuTiGPQ
X-Gm-Gg: AZFdTZfxkg7KRKjtjJ5xDLRSPvVOrqm8pp8hqJnAxsqj5Ripbx01eON2WFuCHPB6euf
	hHSaDagvAu2TXnwsz5FNyYQkZ1RrsCjyGvaaDpM8sBcAEno3s11NHoKmePEYF3qPsdGn5+L+ABA
	rxvzuRl86iX3DbC8nac9p5Gsdq8eURCbRIprbos+75wVwtwWqHZLCTbW+S7Zq2yKTTebWqauCW7
	xaJDNYWdpM9XL703E28X4T2RoKyThVseUlBiO2Ci4PX/0EU8rdqylCdctQ3hCdDFa2CbqgR2bB3
	jcgcQrQnnDPRPTStjxDu0NK3J9X1ru3kRIFADU6zdYho0RLALFsG/bbHyCPhgSYnly7tK8rGTlo
	R5XT1VHkBJ7rRNnLLzrWgCFpflMXbhA/U2uFGn3HVC8Bc0lvp09pverW8CGYYNYgbo8gz3hzVTU
	57SW+h5SpeIdHxdonKGu3n5L6NZG5HgZyvH5jIl0KF9RBP9wqxL7yJjgmkh/2bh5RscS8mfLBXj
	6fH6YZVV7tndpI9EGV6c5tr4DDVeF8fZw3E8BIQZ3yWY2EKuDd0CUZL5SvHm/HCjg1PXm011fT/
	kBvIstSs9sp961ySZ0isn9v8+hVTVRXzt6+ssT5aPMACmWzjTVt8BJexkTme/4MwBQWa6U/DTRy
	2G/63ZSI2W1N2BeOfq/TaT25tLPifZdTR2FlWiAAyCTPu0ImnO3H1tsIISa2d4tc3v0Ze0OV85R
	lcTd0GwCBpTQWWSptxpYA+yoyHHKXIul63ymPiHRfq3kM8GqTgD5mefpA=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr166439355e9.24.1798130772833;
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Thu, 24 Dec 2026 17:44:37 +0100
Message-ID: <20261224164554.970498-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

