Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265968;
	b=bypeWyRHkWTR2dRYQrD3M0iduCBCaeYSWB9x5N+jPlVclJ38k8JNLw8dDUS6lObGkl5k
	 Cv+8eSNup0Lvkxa4uAzwmzUGrYEVHJ4p59ImUfJoYipe9X2rZRXMvDkbpfVWHQC7fEqmf
	 64s/tpp6VkorvxZb2Ggj/qm675+NtwuRdWctskCYoYbdJzdCXXKuRAPC0GEiT1y7tGKBP
	 QtdF3i0IpJU4IW2HU7zRBgHabbuQa0ul9+0LoL4g5XpFVP16paGUx32eOH97W84bESF9B
	 8hCAFHlNkGbUeMHlXlb7HPwMBHi6akIGx2on+qVFkIYp9ED3JelL1Q6Il9UWyY/+usA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
	b=3fAdFA2X4foNp0vSx7qQF8mVSkTCb1JAWvOsof3OPgdeTnBnAg3tifhH4nZw3eCvIwZ5
	 sg9eD4ZfO52TNdIb6ehu2q4BsEQ/bJHRmjOVlzFw2SlQMP4g9FQ8LE/kV3ri9z6phaktO
	 pP0iD9CyVYgKUmEC/1WtFGsDoGTcMgyku93xtl84oHfJ3xBK5aVt47G88n1AMfdxz/qQs
	 cGXgNStON8MTBLZl1otMpaheXIVG9JaKYj8OtY1jtDs4gSWDb/Bd85oX3MPzasEkpYoBJ
	 jPNdbKcWPlxIhqizSYf/fCL+tpjSsR/20M86NwYH/90IlZ0UqFHqPXlfAf9wDwwWmYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXyFCEQ3;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEB9606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 02:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEB9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXyFCEQ3
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so1821172eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265967; x=1796870767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=vXyFCEQ3994FAH5hPcToCs0sf7/TRste5vMqnbFMy3MaAkKGE6nnhOeOz5sFxG8dKn
         4WcsagPbKZZwKNBUuVxeL5vW9ogHyXcpRI56/lpKFDvYHMv5UEjbnDe8r82xSAAaYBRo
         CBUoygoPZ3i98OGX1r+ljj2No4jfP8YCXj6TVgHC5IKFMQ8g8KcYyf/S/UQkjvPRku7K
         8/aWIar/RP5wy9PpNt/C/f6LShPeBnc/F5eRScKVtQH/tUUffO3ibwiuG0wbr1uwf7SA
         3wAinh65B6jyXNxATY5Bd66Y7wqnutpGgYTpNF4kwkGW8p+aTXdLYnb9tE+s0VKtCyow
         k39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265967; x=1796870767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=nk02ONy2DrnAGO8/7DgpdaMrZWOcWfQmTJDLH/sl0Bdq9AuX5hFdUh3oVSBPOmEVQC
         7LLgPkzj0ZcRv1xN2zRFYfiZ/4ZO2lCccoQcn8xzOcN0s2yx9KEGWeBOh0UPluvpDiYy
         SpBpd9zV0ZPcszV+011JGkTFKq+wKRz0GztQ0Lp9LOXMS/I4PGn7P9DCArBPrznolgns
         WnyHTnTM2GE54mEDJR/Tr28AMQcMeZEMQp5q/ck0i/VyA28H4CfE8NQyLd02TA9wTjWZ
         +LN96i8cME3S5gUlx0Xkv+ucT7fZBt881jJQR5v0TMeGT/pvVsjmZlkFaIpwusJN1rDp
         Ghkw==
X-Forwarded-Encrypted: i=1; AL+hErHCmHoPuD8HI4mLrRYUUbvcCUFyy1tY8o6yd6LV5iGB6plMd6IjiMafEXgRDQoKLUTBgN85OC6eOTJ2@vger.kernel.org
X-Gm-Message-State: APuU4Z/7c2T5FnrJ/xMjInuHcyloFvnQpJYbpdk/yP2NcEH8rDAPLril
	YbxMkac/WRtjojR/rb2ONZYRcKs+LIvZX+1fCXQ/O/xrQh9XPFDHQfjM
X-Gm-Gg: AZFdTZeTea43xG5M4fX9y5JgOw8FqXuVz4guZlKiwNJBxL3pE1swr8loOslWHMb8AFR
	AXeg02rZ3e0HjrRqg7xDBf/4/lXpGFvWdUjqQG/FIOhcopQokIgK94OZ1to3rNYN7BlYpDRwj33
	lXpgGSlz8aArEoNhZeTDmGuT11dWodfqOIB0/4QDYfmymKMv3AvIlkwWwdMAjXVb54jUuXYgSFp
	jGV31xOrfgwe5dGJIEGGN3JCV9R2yZwvZ7hMln1J1I5TmTqTKccRYogXMaf0OJoVPLaPQfXdTPW
	U97IkPLJvkPqGbiPbIqLkSOaAuPSta7L7qaQ4use3EDdY+xDOBvanlLKrKqNlKA3qU2EoR/X6hC
	9/P/gVGdFgoyhkenyI4u01ESEzwFPSh8r8TcUqm/wq0czkEFYaECuc32cTz5UpcynFL2NLEkrOB
	h9qRM832l9sSEmLcN/LKeWQaTaTv3EyvmWezuo46WFGJY6rEwnB2aFK+7zaJcfCmNmUjEVAFL/N
	yZYmWLHjFR+e01qUSltEzrCjQTuu3cxIxXKaFotK9vnXi3LX+wa1jMX4dEAzkeleoBv7zpLuiFU
	W/I5QCmtJrropye0mpxQ47nIWPK9CEx1SQQzWZ6rPWIruS3ZgZf08zI=
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr44986170eec.39.1796265966831;
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu,  3 Dec 2026 02:43:37 +0000
Message-ID: <20261203024338.13729-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.52.1

