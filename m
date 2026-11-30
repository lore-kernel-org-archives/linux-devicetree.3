Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=GspnWgxqokPj7wELcmMnjy/sFvxXXHIJphnHSbMlrrXKYGvWCulZ39P9A67HSPKVAkFY
	 CityvYdE+6MvORfnNU+SpYj4LVn6Xbe8RnYXHL+A+BUUdVwY9T/Q1H+1aaZHgG0WmhLev
	 WyPNaY+yf9SJGDCt3ZMoiVyBABdMZiYQe18oziI4J5V9hJRN7VoDxCOgjLVLoBsIDNLaW
	 Q+MBnDij4RRcUD7nGTLWBVGeClyeWlcf9FZsQY+itKCPMgbO+aaVGn18G7L1yDsJczUhk
	 1YIkE3CB/YkPHtQE83z9GUhoO+JtVprDnStp5JPZw9Veybcs2nPTiKDJnOa5dWw8YLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=oG6XKHxaXZoUQptXHaOTgr20Gu+zKKmdlp2w5CA3z8KLvaqec4juTYnTMTfQe74MNxXd
	 cRTnjLR998ZFqpIfQ/Qa9edKNchU1ahg6tItXEFdW1RE57te9tLcl3kKVYqltp6q3n0qz
	 15bFsSEcp8LkjR77kLL5Kvur7hRBiVv82JjRbeu9SqGolrOmFf0wohnX+4x5yfjNwWEpA
	 DAAplXw69CF3IFxK665aPqeue4CPAve8UkTtKYBHnj6O27A1ZRUElV9pALaSBNuYcmHFz
	 SP0CoziAcTEbPl15Zc9oneB0VKrXPr23JcH7phGjU3a6mVFAGyC48zRu7Ex2UNZlb3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5850606A692
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5850606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so99396795e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=B99HA7oni8QsQQCAHaRfz2k1eKq7wQ65b3m3ErEQgjSklqDRw549cAHPJKQFouJKoy
         HquU/LBUHMq0jh8mgDPsn9201UirHo6GMYOshRjJisrT+sJzNSNJ3ibG1fYwD3WiKqad
         etZQ+vUM4CsoLtJTO4+nAKsrhN80LeQTrCxgF2u6Nm7+36jxPDO2i5Q86EtwXoMrEpOo
         7T/feH8PPaqNQDkarSNgJsMGV2P5WU5ouWfg2wZ5lVADY83xzshcncp5LHvS1mTqx/q5
         zkaR6kfiLRhdvoye/oMbXYTrQlocZdgD5+cQCW31NsB2639hbwFh8C73PVIYxVzq/b87
         pXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=uO0yvWwCfPdEuXIUv38tF7mTPc4KiHN4vQO+MJXCkS4UDW8sMANoK1iECbe2VwpdRW
         K2yY43+O+BXC9tgp1ju/smvS1R2x+6jYQnNrl+uWWmiHUXJYedFRF6S5Xo3JQRvW75jJ
         8hFR1OoaBYXwSPuqShsbPxNV3bosFd/74OuL7OonsbwXaAR3mRzdT5vgpSp0xDeveJC7
         OZ+z+Vm/1Yq7/BEmUKab/beNBlSOumU0WSgFA2zro4QSjTw/wsbzRsr9D3+nEcD1pEC8
         S+z15U/w+UeJn4aZyw+A8vsESml/w2bSXvcXqhoC1LUk6aoaVs+Zzmi1ZkPMbkwbQE6Z
         nO4g==
X-Forwarded-Encrypted: i=1; AL+hErHf9ZWBWcQDrCh/IUqnUM9NaMxUWON5u+GVj36R+2C3ZP7wgHnuiFe4BtC8fxi2sjCykJub7JeFbC90@vger.kernel.org
X-Gm-Message-State: APuU4Z/nS5o6hOWgMXVR+w7k2u2z1JFd1ib3LPdQStJfR8Ip6oBefytS
	MMv1S1kwc0u9q8rc1PoLo7TjoUOg0Skmj8QiIOR85UlCfI6/691TeGft
X-Gm-Gg: AZFdTZcC5V2tEXYymwmPSkQpCbfqdRcfJNGA9rZEOuMyXh/O1fVltvdqjv23/vaGpaU
	gB06Qy9qH0KwcBfeQO12JvF0zkqIq3MNicrZek4iaXbapTzxd0bvVluhPQehdP1mCsbnSAIR6M4
	zW3gqIQrXIWatUZ3Hz/BNxGH50+A/XThw8HyFuZ7CK2jVXvAcj9fJKvfYBbnwk01ed/bSc2h8CS
	nNUTqwVfKkqSlSlQpkCaBP1QlssSSyIqV2nTFD9xws1V6fYUrNr0lDl+dHVAyFDJUlCm1w473t1
	xiOU2QE0fX32zOS8GzbsQVzZBRUDFLKSFPAxc/AFdFRtpKVDI8+A/h2FkmZ2eS5ddERoHmfMCWj
	2sBV7T+UTbFR6LtkKMclGNhdOMSfNT3b7TAGfwa4DEWs361Mx6uyhuFl/P7HG4uUfX795tdphHP
	s67EN281s289Tf+XYPIAqiVD7dHag2LIqxPJHGZh6iR8bdYZXx7hfXXn2KIQDCsanyeN03tj7Tj
	IhIVuCQHFZrW7suAZ0td/KkOpZ3F2NH/fa1fq9CMZHuMP/MJH163o5wZJPWn5B58TN2eJT+qTk6
	rYOYvZhbK5ReF0xYEYNKOCojrrP7CGWNsZNgKg==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

