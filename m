Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375647;
	b=wrpYUUNrDEDFUTIqrz69/7tpj4gsGLMm6s8FPasS8Ok2TU6Zp3ZO8OGEgOCoplwmbQlU
	 8qKBa16+M+9LlEtYF4Wuh//cjHcRHh2KJfEvmOf4WzitccCkQDurIjRJv9OEVjp3ZSPcc
	 3cz4iQXoJ+6Rq3OWwo8jFRk4oKYAa1iBIc9Jeo1ZivkV9p6O3gT//IOFBcRAUBWXMSlAS
	 hHUd2ntBpkRgGIjYKoPaT/c5IxYZbMbh63k30dQ+u0vaof2fuVebpeWmI8KSCiffKzK/N
	 EA+9kY2Zn48QNnTG8CnilGOMwtqMRzBhTOH9GX5Lq+3NmZzH8tX6o1kFOZBCAUDvlZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375647;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
	b=hYzM4F1zdpFRjceaRNkCe3Tmwu7WhN0yFk0s/IC0eGFYaO2ABiLiS+2kA8n+j4HsmTVO
	 VyfthQXlAFUZocDUYoIZNh4UyD7OBRzLGusl/+5b08R7PzB7kPuxYb3a6LYuiL/5uLuLG
	 b3t48SDwggYoiWJelqPzG654c0ooZpFqrj24q2yKWq94BbDhMlyfUUHnmODBJ1fsZPaZQ
	 /1T1F7E+cxgeXnHe6Vz+d73ZRx3isFogv25oe1U820ZpthvSsvDUQFA/4qZFMzLNfRky0
	 yOa/jpZuPpPsxB0+Wz022XMgizdau3RL4v2+RqO3dJQIc3GPmJ9dFl9Xp0+R+sf8N/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40E4606A338
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40E4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso10674565e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375645; x=1797980445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
        b=SaHQAEuK0I+EvwUWxmnFGNkaj2gwV93dYW/uR4DuNgC6qvJ4iXgLPGc6LvG+WLxONs
         9JCLt041BR/ysSKKkDAgcR19E2WREAvfE0d74yMeOiK+IeeeHMwfNaYKXO7NvvgbSj4v
         aR4mr7C9Sgo41NnNOxzB/5cVFnGPqR8/ijo9u/roM2oa56cWrz+LhN6aEdybXzGQj2La
         taBERYfJxeRR22IZ4GEsudI6ccrREBV9L+1iO/dnXIuOMXBJWzV071XMTnFhWuog19O5
         c7tPPMXInK8DqzxaV4lgetS+6enC/1zyK3dzo6dKbRnVCBhU61w9snCdJq+cAIl21s8e
         WGEA==
X-Forwarded-Encrypted: i=1; AL+hErHtuB5YuuNF8O4NvTWCAZ4Xt6rqBFTugorcp8p7u7eTzG6vvmN51LGDy4NeCy/xWeJi7foN7Cci3H71@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Pggg7bwV7jDPf/yp5BitsRCfjqqPThCQxBRq/OPd1C2alagJ
	51yPPX2OdVW3jbSG+27aDxsg/gax6p+5wmYPqDJMHADetuDp1F1WhLkz
X-Gm-Gg: AZFdTZcbpQQa87LARX9hPKiJJTfjZeYS1OZeArnSYC0MwZjFHYcJh9YJLznnUsDWzaK
	bgq5GZNjqSDn0VJznmo5giwjxrdLCWtV76h1UNWtyUVjrCsM6LcClKbe2SWgAvMwsQA/0hMPZpw
	wjoSxLTi3fsbvNJslurh9dOivkCMjceCS1CuPggD2HC8Yw1HInhhvX6Jh0GhHIek4I0IKra/zBR
	miDqbSlwiU2Up7yGvvKFfuUsqVtTl0NYsN3h909s1SVc4RA3W8xCXrFBXyQSW3F231FX7iCw46c
	gDuYOcWJWE7PDpRMbsQf4tOTPSKPBrabghZ0CSR1TfYEDlLpS/Un8fiTup1S4sSFisRLqy73DgR
	eI2N0tccllCtFIAjcotwKmagStdlblDyxfJ/VRouTdihqU/6bTWzB6fy4uM7hhMFqSJx4esFIQJ
	jU8KHRVWosspBO2JtQEoZP7Fnn/OOLCGA0D7hc3ufAXDJArg90UmQX4grI+U8+qSMB5/FxcQhlM
	r24oQiYuNk8dv+s4wleqCLoZEbF5IJmcbvLLABYQvgf6uCEMFsZ19Q+JpQ1sjXauqu+E6N8hyYH
	h9flL4pPNDlPftLiK7/3aVOH6UcHWdw+vrGAhLtXSzHoRidNywfoswU6ZWjw6sl564Mno6JoRdx
	9/p38eekIqZ1TCkuxqCtpQFCK
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd92d06f8fmr11036925e9.6.1797375645361;
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/7] phy: amlogic: phy-meson-axg-pcie: add T7 support
Date: Tue, 15 Dec 2026 23:00:33 +0000
Message-ID: <20261215230037.460215-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

The driver always asks for an analog PHY, which T7 does not have, so it
cannot probe on T7. Treat the analog PHY as optional and match the T7
compatible.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-axg-pcie.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/amlogic/phy-meson-axg-pcie.c b/drivers/phy/amlogic/phy-meson-axg-pcie.c
index 63d2ffe2fee7..f880d7bd796f 100644
--- a/drivers/phy/amlogic/phy-meson-axg-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-axg-pcie.c
@@ -148,7 +148,7 @@ static int phy_axg_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reset))
 		return PTR_ERR(priv->reset);
 
-	priv->analog = devm_phy_get(dev, "analog");
+	priv->analog = devm_phy_optional_get(dev, "analog");
 	if (IS_ERR(priv->analog))
 		return PTR_ERR(priv->analog);
 
@@ -168,6 +168,9 @@ static const struct of_device_id phy_axg_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie-phy",
 	},
+	{
+		.compatible = "amlogic,t7-pcie-phy",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_axg_pcie_of_match);
-- 
2.56.1

