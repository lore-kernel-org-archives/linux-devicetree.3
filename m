Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967123;
	b=tze5Te2Ga6pspENQ6n1Sk6ia6RAgAjuUM58SdrJTIGCS1hML1famY52hxCN4IPAV7SLm
	 1olKrzIFV0MjJ2D39kf81LbwBZhlo2Hw30X24367US2WxEtTRryx9da5vuVEL77CUJHeK
	 gXlxnAk0fjt5ASoC4j++83ZpFPkFAXj5IndzNbFCnVqB0DDJ38Ny9O35qELcibcjelT+v
	 yGd9WF144GiY7vE8pDLXrHhtgLommzyvmPKpuUfngvOc/1/A2s8l7SGxBoY63mgkLs9dh
	 hW4pOiFFJkn5UO/Meaq1itBbbePtqPeQdVh2dMF/NiT+3fPoVIWvWTL0WQbaVh4D+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=VfXGh2GxnVcz2LDfKrZFfEuriv4G1lb0desM0hwzwmlH9GxjQ272I5Adh3JewcR3vI1T
	 cjcctVAGeYtjYDOt0wWKsiIJfiaokOCaqgFGVcCrnqXOWdLLJT55GiXJ7r2MeyUI0aAih
	 Qp/meWIe8lKtq7To0W1FVzWJPwda70/g2peFynYoHBgGduEVKAyg8BJSwvCbBZNvsJ7xZ
	 9pyZ963D8oAsADQPJ+WKLv4zilFLd9GD6nnEy+yJlyoZgbCLrXUpQpj8ldJyW0YX/Jf+O
	 vKZj8dKQzLFz0xpzpdAyPmjSKpwCRG8AGKdwgxKXi5xbIx22w+XEYvQkff60lEsneyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C0960A2606
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C0960A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so723083f8f.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967121; x=1798571921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=pydKeXYynRvqURXt/U8GQUfKHwby984B/jUX1iMGAnYUC5h7QFRSJ2oyUuA0xxmx0t
         jBAGPMe7O4bDWEldYTM/WQyvFDgIaYBC5ebWzUu1mgCPKXZg9R3V9rUMDINv1vTWtGQl
         CicD5GdhBbTK1ug4BMzRPv4tECdSu2Vak158aRtIDFSLo2rlCplm46b41vsFyfiBDN3E
         9aSEtvUg1+++EXNjKZLmI6ZaUByeR1tCl/1QxuNldz6jWcGmtVbPkg0Jg6FXoTBj/EFi
         Wulm5l4KB9UC8I/mw4Mwwe5mKUnsXF46HOuY3diJb5wN6GcaB8ajvWTWs8fOKHPfJeVP
         h7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967121; x=1798571921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=2DKtcnfgba/dTIuZkGI52YzMsFGZP5RXQ1daXPefvZDGyJiCDYi/dkVAyF17mHs1hJ
         GitTAUxCCmW31cqRjJKS4tKIKsQcyFsdKrWfKjSgsFtLFV/Xs0ngK6AKYc8iaz1oH+7z
         rbAUN9iDws08djZKW4qsCK9/PJ6JMdgQ46KZRYd/9u26Zo2izYARsH6zgdFw/uLetciB
         KF74hzCxHibVrU8B64Tn5EoqZX4xhcHSTZKHjJ2M1TWdFF7AN09/rpxObOldDOs/Niu3
         IKnskUcH2UZh+bWHs+5zfi87JjEkwD4Elfly9QPXjndKyFkRnCug/Y0EKBFrPjaeM9EU
         BOwQ==
X-Forwarded-Encrypted: i=1; AL+hErH+hXSA+kuDtn/QBEuLmevgQYnvWsTe2ee14iTNwVNqY8ZoPPyOSKeiPfNAWoMiNK7U6b4O3fqIAOSL@vger.kernel.org
X-Gm-Message-State: AB4q+uF/QTmEGHz5bZ7Zwbpo7/NeWJ96wfog468I6MjpL8dd2cY02S3k
	NzwhzwFizRzUbam9Fp57otaV7nP4dcpMuVa01v0Jme9XUn5VO9S7WSir
X-Gm-Gg: AZFdTZfXuSZJGktJDpe4DblYK9QRM9qO7RqwmJhbbEjKpXcr7RZXwpUWgJBXGbHdX+4
	7nC9rF0JDe6jI+DlWvBhGpXU7rD+ZcUYuFMvJai3zDMRf6PThZYqhxC04nVh0JAYBLT5e9ufv9k
	2vCwuOuxnny13GgbQYI/qifmCd6lYlygvpe+o6CZ1fI7DIVqJYkUd6c6wZZ3HuookQCse0moJhS
	2mg7lEtnxOaqCRXjZu6D+47f+sACHIXE8BhVj4USoRy31vxE9ABTSUPJd9olmN7QCI3OTrUR2xp
	RIKHflM4WaH8Js0H7g7RjE0sI/priSqAHX+K3jWxdbLP0vyg83DgiJX5Y+uTBdfw/zGCIQJVVga
	HpPUU8yYzximaJEtdLJxP0AhwJ8twq6oEYFA8K6RyyXp7/SYM1hm+fT/q1cTiWRvxdGFy3QhIrS
	sc8m5aFREHn5qgFFwXhGzJCzgLQocE+xwvCAtHQF9Vnk2UpIT52w7AqBi5bPn21uz/8LLvwicN4
	0Sn/M127Mf6UlCGORWlSlHLzVC3QCD1qTwwzzyOuHfqsG/yj+jwQL/hAeXCQunzWGJupiCTlcV6
	u4HwxdL+LUub/oAdRR7Q0uHF+uGW7bp9YDJuuJhpyvPM7klTjWtyh0GB0Kp6XNKyDKqwXCMQDAB
	xlusUfka6YgHpVQkms9UmJgfHDdA8BCOEXsYJDcLVY+nc7EaTHYKR5+sngZ5Jnf8NKDRTrPO9DC
	ofKoNg5cm70bjzCFufzS0EvcgepRynMVCylsGWqVNraVV+6xqhfsguS0UggZIkhjKls7tm1EuQG
	w==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr5416122f8f.3.1797967121392;
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 5/6] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue, 22 Dec 2026 20:17:08 +0100
Message-ID: <20261222191825.1086039-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

