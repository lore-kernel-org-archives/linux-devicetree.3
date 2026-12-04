Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392226;
	b=pGFnZ9pijC+hQYSRYouVbKv/ZvZhePnqBiqvzhrhqN33KJbPvC4axbGecgtKNHSvCgIh
	 bDNHPglMEWfCzfbXYs4PgjmnaCy93xpbaLm79NjrJ0cHyuV7iSpwMn042PRZ6JP46K0pF
	 2zR/sYMeD/e9PCmOR8tgk2+Mf54kp+w0C0sP2lH8aCbTnMIkgxRJtDWYZ2h/lriFC8wpn
	 vjh92jOZIeuhRFHF01JhbQl8zT0I9Nrik+WrqpOWK9gL7x8vDgE5hNHTayIy/jMtCrQDw
	 inr8iEbRYCHgUYL93rKcgFn0NniUfWwA3mbPU2n3NLIaoqmgKKe1sm3uSNxVw/KsDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
	b=jwHarYm/Pipc9UWZAHzNDZ67pwgYH+4WkiUjsqrrG4sR0otpJ4apXsSlA9baMNlqr/PP
	 iray2hBH51E9WMZ1PYRfjXZI7Gm4Zu5fQ8dxk2mgBYHefgKrDXAtjBUkRLRk//EZ7focv
	 HfZJrsqBIeR+8XZ6X54LJ1MJDje3t7Pco4aU3Q7HMCkFohQUT9NMvIYjnGHlKA6utEQCG
	 uss7VvKsabspc5B/Lm9Bt3ZBCC8e+DhTI3TefiDmxscov4K4gWzJrbAm7/dG7KHey+2+V
	 rRdyNAZJWDc36Ai4thIrHBe7H40xHCOnRt0Xx/L29B3b6RVpAsB9Gk6VWmXSMJwLJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D01606A68A
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D01606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so608391a91.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392224; x=1796997024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=GGLBy0K+sLUDRo9mRHXffL7WupoSqL74XBDYUi/SGiW2iHzDGzYAMZpP9IsMw3ECA0
         1e2nz30oA0P6pJohMDK9s9fVHLApMLAN1ZSi69bJfC6wYqa4lHB168p5LObtnhi4v+Un
         e/nAMbmaVvCpKM3kGdTQhmIYcEcg8xUP7Yx7ExRHGOv6FaGZ0iZvN9Coi5gKD0M/DoTM
         K+UnEobvy3O4pe60nsJG8FKSztSqelGxx7RQaayRrcJVtkQec+MZq26ZfiVi6wby10kg
         7zAY1SXZovQF8ZJnFqxfMoA8MOHqlzFbR/cPaiyVRRvbNXCgKvZ+Siu6ftcYxgLp7OTZ
         k0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392224; x=1796997024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=Nwzk0T5N1hEQ2ax0VLXpSt+1boENrMtu4nkTMfRzbcJlsKo2Fa8nfxkieQ1nobZZ4W
         f6CcanACLJnqoFZfhINnQZqnlRzxBSIzANEKpM6aN8ZKTPb2Xpn1tdj3d0FNt38iDLlO
         HXyOWNT1hBXALEYuy7E21F8jf/uqknsTYKlTenMA9+U359Ifa3AtZYtX434Ra2ChM4Aa
         whXEUIAcgXUkLdGdkvxoHwIOvRw68/clwLLVpCAw4SyvM9/6p6MjbutvKPn5BMKT18ox
         IcGyTeMl7bVS5GCbMlWwKxxXZQ04+4Ck25KapdUUK4yp8tqYif88qNTpS8ALqm1PoRWP
         iPwQ==
X-Forwarded-Encrypted: i=1; AL+hErGaOmAO8dh6yZB7VrM9oAw/A/QrSdxW7hSUB+OzaWQB5XMk/+/Vj+sP7/swCMGKZ7r+Sa0/5YVr5I7q@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Hd8GPrOIbJ3bafwAoJnakh02YDMdPt9V0BPx/pncSumLU3+F
	v77pEL0frbLoiGUCq8u1a5O1HevYupN2JFMJn+PbmGvCPCWWn4QSqki/
X-Gm-Gg: AZFdTZfEUYpqU56/49qcsexUqKZuvRiWFAz814VobVbzcPbXlWOFoTVs+5WJ8txqulb
	HiDwMvGSgoYxPgsgbD66l76rVBmekicQS02Q0w5t0avQbkEpKG5BFcmJwcu20H6k1mAwOmWFbTZ
	KEfVEQR1bkQGXHzikLhAJiFIIM78WRY5/BkzCokFBcbBgz+MtSrxlc/RZCTW9sjV8kc8gAHdwN0
	C4aY4Kfjxu1ek1eQSIy3aju1N7zGScZiXquUPxVljuzevctihdO6sWr6E8oAVNxRnBjD/lYE1Fd
	j1ajRGmKF3InpZeJW88Xb/n1Gri/tLOXI4dTglL8OPjJrsR7GlgizhpE99X1a7dpKinZ6pA3tv5
	0LVryrMApQX3V/vDl7HjfmW7C7pO4C1ujkns7uzW/Dd5ZvDf+cmdWOe0a8l5M8i2kQR6ZISNSuu
	eNh5Yr7x6quHTe/Il+wsh/E6de0a7NneEe7Bj4Mx3blQKwW/UuNmGKKO347cIkLckXPQ17/foKV
	IJYKaaPieiiif39BufROJANzogKC7qhbYBFGzRgr7R0Clt/vMoBVaLIClrKkcWW6odBWkCuZ9RJ
	uh+OPpqnI3i4ej7ifcoD8MxA1JGEwzRsnTMevEbi/a6eRsoZcbw8oIc=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1783297a91.63.1796392223731;
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:53 +0700
Subject: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
MSM8953 platforms.

Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
100 MHz), matching the downstream MSM8953 GCC clock table and verified
on MSM8953 hardware with CAMSS CSIPHY enabled.

Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 drivers/clk/qcom/gcc-msm8953.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
--- a/drivers/clk/qcom/gcc-msm8953.c
+++ b/drivers/clk/qcom/gcc-msm8953.c
@@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
 };
 
 static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
-	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
+	F(100000000, P_GPLL0, 8, 0, 0),
 	F(200000000, P_GPLL0, 4, 0, 0),
 	F(266670000, P_GPLL0, 3, 0, 0),
 	{ }

-- 
2.47.3

