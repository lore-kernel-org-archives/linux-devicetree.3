Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911222;
	b=i4DTGr478uPaDBPsqto2j29txTF3vzCs8Ri65vBSSRsqhvkEcq3NhxFz63puTQbPO/Rv
	 ZB6wp4m4fZTViNWfnCtgZ8kIUa5yu5IISymx0QKiCrs8q/kROAvaIAoC4mnXU7LdRMnxC
	 y7P9wmHgczvyaSmnz60fqiS4g9KAFtWJgYUAJVQfIClE7vrv3DhurW8c5fWpd10FKJIEc
	 7sHvB8eYQ7Gyy/pueBGboYzaCNsQJuj5+VH31z3Bgr6tP/UH3LNSJeyp25GyObLQqGUD+
	 7uq8PXTOV7hgIT1uYnak9P+Uje4+qtkJEj+7qWZXBB+766oWl6rKvRL7Yv8T3S9S3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
	b=q14QiA4I0o8WXqL1t+oWor49SEJ9eDdDeTZpZgS+RBCf1cs+vZYSXI+zAyMgrE/lw5QA
	 6b5wbXV0VQ3Ndd12/SEqq/UwMprAtyZ1UuCnyDjRUAdANpBExBU8uHa2NdQF2VUUAd1l0
	 x3W98Hjtx275PC61C64aobtm/nXc++qqZNuvRyHN0e602OnevXCaluJW0UV7AgYyqtwST
	 gZ+u/vWmIMq9qHr9ZXJWEmniOtlAfdbKSx5pIkXodfz/MR59DJsKuj5H01zilX86l/DFC
	 ko4o6F23at9+CY5qy6y3bOLFEws0ERg99KCD7iNSTkAFUJuim1/2szz+YayEiJ36QTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkTefZ9t;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41997606A33D
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41997606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkTefZ9t
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso88852715e9.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 16:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911220; x=1796516020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
        b=vkTefZ9tQkiOyUDTAj034MJdYzn6y2PhlQADWrOBXcBFVY7s+1J/oBAHU4EKFR5a3C
         nB1vYIyNNO7uIcPEU0i3U33D2y2rOmIESXk5gHRik8AED9hwMKmfPxAUv1RSMA/wd99x
         DAXL3EpeXdlEAIKLmStWC/EMH1DicPQxb1cTYsjKH5BNNWKBfnR0rNuHZwwJnkezVOib
         sPUfJzeDa8EGEq6jAEuD4uFGrzmZSsllpffpx1G41WZvNMH+aJCNGZfLxZ11Ksoexw+A
         ypYwQAiA5OYI2tEDh2AZb+SWcwQw0di9McOyu6DeBo0saMJQUWCNJ5PnJYTm4tA/PkbL
         0IEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911220; x=1796516020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
        b=FKuduESOA7kcLOPoR4ThX/nn4Sz2tGawyNtyKE/VQAovg0dhbMX6LL/M8a0adv9d80
         wMaOVnKAnboh1A6FcUN+ZQZAvJM1VzIjOxpCWZkyoUjUnwbyDYv+ImmvuW8JemNnck7I
         g2v7rOQNOtECrSOIW19Tm9JXIct6OLa6Pd5srei/P1tLTupFUXrt1iAaLCk2WhqAVXfs
         9RTEebhDKaoFk43IEAw8ScDpgKuK/LajH8wSzZKUh461uEmfkW+10EMJWfb9eYe7UCaM
         ja9opcm6JYGFfyu8tAaBlsiDEr697sqYbWD6FHqQjmPypoyfBKHP0zv+mRog5GJuHOJp
         +36A==
X-Forwarded-Encrypted: i=1; AL+hErE1GDw2wYVw1+rurE6oHbGEUznBO3QfFF3PmR7p4m4RQcCk+PWOxzK6Qhuzi3/8T4MGKy3qsYTdz4B7@vger.kernel.org
X-Gm-Message-State: APuU4Z9A7dxM2Jkp4BYQDFi9geHgWMqam59vzpweqwOaMHLudVIN8nl9
	40Hm9ueJMQFcR+k0FKSqUnminGc3/cB9zpKdrr9LcpIBPb6Ld776M6sT
X-Gm-Gg: AZFdTZe8rMGx1DHdloGgQQq2N7vYByJrGpdB/5SQxSBSJ29ktAd+HaLvijF5BsynW85
	62V6ZPjmDh2zCCrDZhSqN4WhVpjveyZ0oamMxux6/tbVGTRE0/u3hpeqgSQxChksGYEiP4N98Ub
	8Ql+FcmTIdU2jONZeQECF/KBoKCZDV69NIVcDWaXBjcyrewo09cChgnqFfP9Aa342dXi2AzSXRk
	vdkKoHLhC46ogWDnJ233VUaNB0oNbjoPshuLxcmS4p2oiQLFkmEQ0WRtFbbSFE3i4AD+NgE9k+8
	oh9WGSV2y589oP1iPR6NUicoNaYJxPSdtUux58+PkHYHUCdHFidpS0uLMDSqhqcAvKm8cuqDWGu
	GJfzSJK8bjOr10aB6KzsS2GWijgpr8+AMsu2HIeY3RY52BY2fGMebshP4qPXIp7YDSWZXR7C+j8
	P06YTlB7uyQeIOjyD+mcH/9nhVeA1pf0MEou5/euQzbx0pitLTLq+1yQkqSrZijIwW7Cvj9mSoV
	AO4iSi3o/+rRVpIpIqwkldSserrHZ7HU2cPoMWlPKep0mGtmI77BYDYuQ6jtybUmmGzOmyviuZ+
	5qRjcDtHcK1h/mHvVsqeCtd/DF6Lg5i8/pWA32Bl3+4wwwAONAFfCqTqUz4PYqhkT10lCGa3WcO
	akZFukIpP40OMeJqta8Pv
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr571920585e9.10.1795911220554;
        Sat, 28 Nov 2026 16:13:40 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:39 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/3] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Sun, 29 Nov 2026 03:13:32 +0300
Message-ID: <20261129001334.988276-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
MICBIAS1 (matching the downstream vendor devicetree). Without
qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
(noise floor ~1850 vs ~55 with the property enabled, tested on
SM-A300F).

Enable qcom,micbias1-ext-cap on &pm8916_codec.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
index 906d31f1e..7c889ab7b 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
@@ -109,6 +109,10 @@
 	remote-endpoint = <&panel_in>;
 };
 
+&pm8916_codec {
+	qcom,micbias1-ext-cap;
+};
+
 &touchkey {
 	vcc-supply = <&reg_touch_key>;
 	vdd-supply = <&reg_key_led>;
-- 
2.43.0

