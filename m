Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572208;
	b=I4dBi+H3Ghmr0LcKCW+JWTk9uZDSoaRZIA0NZ6Ps54+jTMzMPYD7Zt7Wa/29XBPoB74Q
	 IS7MAwYyS/gQI46mfDu3mAs9DY0hqJB/MyR6SXhdm/OTd10eRjEhuK83u6iCn7wTu2DUz
	 BT74fIgDgvHJjSbSFbeh7gZOe4R5RFatHtB5Eyqwi2C3HqvnyHQF1HIAmtdHlPU5QtAwd
	 TZ0/YQtIRx8mSrZuGr/AxkAG5itFewJSRJAGha7EfMXRpnZXMRHRofLGetkbwoRWGp8UP
	 pyYqBTQ9S3tdIBDgpS9is1jpYTpIbHXpk6y7694RT9TTgJ4qyWqgSKNClT7NhJYPMyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
	b=mk1ShFBR56K/3zIYBG2kCFBzW7/5o7DNHEUeNHDMheRFPtUNcnqBnlwW4ZiyYnhOd4Vr
	 zuKoG+89odJYVslESO9iCe0qGgHWJ/KH6BuON6+nP6LVGuCnNx8vvenbQsc2MmJg+CknQ
	 S18IQIZ7SYLXrkioxelGr9uiK09L2tCv5uklXy47C8NKDTcq0AxgH69uGxBqGl+3O6NCs
	 LahbKkLr0LI4hl9UE/FbaVW7EB8mkByqjaJ++uvdSnMG2e/WR3UNQtHbXLnGjKAs5TXvx
	 QPkSKkv/4yTA0xpl9mcppRCGLjwGsstHt9Q/+ePp66JnbdJa7O9F9fhcWlLThClb36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68E360A2600
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68E360A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-7321702c4f9so3618459eaf.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572207; x=1799177007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=Idku0tuK21ihAaVdvI9IwtgO255b6XMYXjDQtuDpwaim6NbHameDkHhhR4L0dlab6F
         mOe4Cvcd7IyzugMOGNBQEB28l2MFa3FCt4Y6icAjF1+18lxHVway1g398tAW6C0su7a/
         wGyaN8He5luD9qWnvHB0L9uIky+Icy3n6Xz5BAF9w9ZRwrc2anGFWTDvZC4FNltNzPc3
         U/aDC3L+GSm2h23oii26drOU4xGNHv6iy/KbS+XlqAAMXe59sb6Up4zl/k8wlbDpNzXL
         oJAp2BuNPeZ6S4LcqcDcw6VSKHSV+pqrFyOdZLcnMSL0b3hp7GzL5mIds/tQRa9nOAlk
         HgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572207; x=1799177007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=N4TiZ7omf/8DGyUnWCX5yVm2TssAIJuDFrQOl+0vrAP8tlLFenNhwHiyU7jKWYHkLP
         tZpaJRjKWMkSiOwzKbnc53QDo9YKuJDRAXf6vVwr9AQzF+9Y5xVBoIphDPOgR11YMTUq
         4SB1SpR4QeqP4W5wK5qKbCVVNLSClbZqJUOlRUk4oOppo4+47vSTT2tc6AGelqCyG657
         CDLS//+sBfh3VGzPxb9zBW2+9lMhkWeJ5Ebg2LGLSzkiwRcWyZ63n8LwCkk+YgouB7YY
         34PBOcIaqVnKS0oH62RUOSfvZ3meSKnIqsMOtTmhGcTJiVKKrRJkIZsB1c7JiANEQsyO
         UmqA==
X-Forwarded-Encrypted: i=1; AL+hErGnxMO2+xPZZX5iT79zNULJYaOojuanfM9Smi9zPepS7zalK3mD4ibG9OkFGAamaf5uFJ+uOCwHnZGD@vger.kernel.org
X-Gm-Message-State: AB4q+uExLbfQbVH/TDB0ZEq+VND1S/HMPaAXc+/ON+jRE9PjW0wIFEwF
	6kQ3D218DUk7pU97kpwK4ZKNxzcVlx3qs7p34gIi2hlJikXZnEl4GRdszrQYo8WC
X-Gm-Gg: AZFdTZfQfV9Zf6hchbzJp4RUImun7ZDgn+B+rWKUIOX1g4C0zvRSL72g87VONdG4dcA
	+4BHLkfj3jwvR/aSRNpcA9isnjYFtK40205FD4WVICnEdkXC94qfSROxXSDlCS1rhyE50rHoahQ
	vyOCYdzLkJBFNTKOe2tH81KjUQ9MeBhILkuwzk5PYNoWm2T/fOqTdaAQ8k9AEmqsoNiX1MCVJT0
	pbD6icPvi4ZA8QFpChZmjWKL40LEbHqE1jNbhEpGhmMQKwOXM9BvMVUIo0RP7B1l8ZsSCf/UMzr
	GBk8EgYSUnVJNPQo9LXkLC4OY+yTyivGvoysP+qNMXTh7gb7j6Y8cmqX8jhOdz7c7ZQaHFvcFa0
	fg4dkI9UhdtTWpmLaRv8mbn6y6/5yLCOBUYOFkRAa7ysI1+PV6nLh2KydAfqIOfZFrMI9KLZElX
	1q4tVBsrnJTs9WCshds8YWdaIJYm2eLJiYriz2Adjt/fixKgNn7z13s357uU1qBQ44Vu6Oh5F+z
	lsT8S88mjVZUWlhQQCoQkfpF5tYmP18DHa9eZ7NFXKCRi5u2K6dhn2tj6wlHS4Sv7PYEBRMhkDz
	8R6IniCkj9ploUeLRftySzyNikRLLxy2jkbus+vjn5GMHBVpoBe46MGr9+sjRI+KOfY0iesBuqL
	8U1a5pCDt2wu06ubq9LUoI1QyQWLwWzP6iy1UWYsL
X-Received: by 2002:a05:6820:4df7:b0:723:9d30:4f8e with SMTP id 006d021491bc7-7396a71dc5cmr14866453eaf.13.1798572206531;
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS
Date: Tue, 29 Dec 2026 19:23:20 +0000
Message-ID: <20261229192320.30-3-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The camss node requires no performance level for its power domains, so
the camera does not raise MMCX. On a ThinkPad X13s running 7.3.11 or
next-20261229, the first capture after boot then hard resets the machine
and nothing is logged.

Require the nominal level. Capture then works. With SVS L1 instead, the
pipeline fails to power up with -5.

The problem was found, and this patch written, with an AI assistant
(OpenCode with Claude Sonnet 5.6).

Fixes: 5994dd60753e ("arm64: dts: qcom: sc8280xp: camss: Add CAMSS block definition")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..83f0cf0c9052 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -4583,6 +4583,11 @@ camss: camss@ac5a000 {
 					     "ife2",
 					     "ife3",
 					     "top";
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>;
 
 			clocks = <&camcc CAMCC_CAMNOC_AXI_CLK>,
 				 <&camcc CAMCC_CPAS_AHB_CLK>,
-- 
2.56.0

