Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133918;
	b=3leJOWgre5GJgGlh1qWP62cvCDErA8MJo4BHTyDGjkEdnZrVmzS3VvrGJWzIwrDtgeX/
	 mQq4Q2GFz6wwCT7yA8o34jIkAmuDxBiW4p5w3S1zf4VJWVJ1Ot2hl3Mha9XKKudamFacb
	 ggM062aq0SnhdyqKBw1fR1BBWTBv75el+29fMSvVQjKVAUkdT2Q8XSTbPOcg9B22GiGry
	 OZckfjlJYcpuLaEn15tXhd7hX5tnhc/gK379mtU3SrSVcuRyclt/oduNMpkFuIEXCtCsv
	 9cmy8reF3O5iYMTJqAWs/aFXauM7qNA5i6gDMj/B57eN1EdobT+jbrXv+1Lgm+Yw9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
	b=uI+ZNJCF77C44394u3/3rVoVLke5/BbChxTzEkolQxvOUUZ5ohOyh6M782TMoh13hUlw
	 3zmMwoX9Ynb0xmzACG0EA8M+hmERIiy8VI749hJkoxpfPQe/Ue/lMDMV/p75A80hUIcW6
	 WtwMPfCb3FmRDyh2QG7uLOggqd9E8YGcqm6AjXB2uxxTSJRmMMdAicbq1IpZpnPmO6hx4
	 eXnHzCfDHykzL8tWm5iwYUpxzRZL53fZk+8l3Q/ALuxekgEV1OAYIjGn9yUCJZ0AXUVmV
	 qiQQKm1RxxbK4pQsa4HFP0g/+ADu15Cz8zkG3w/XiGMoNy17rn5e0EPstb2QSVFdlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNlzhQrt;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDF6606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNlzhQrt
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2023104c88.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133917; x=1798738717; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=qNlzhQrtrCmOW63ILf6Q32ne3TztULhRzg1OpstMdNov8ZcZdW0/RC7DCULyUSnJyF
         3o1W+OZRjMDS64m/vQiaoh3r8TEqv+u7SCrxYtesG0bGw7p0ysfNZOeT/Ij/cvcpPNNT
         yPPjWwD+g+CIjg349+fFIYrmWkBKfVBPDAKE1ouAs1LQHYX/G9vDZ39qBBaW7WPRWXmF
         59445ybigrtJyQWO2gbNHsoZ8Z09jZlVmLN+p+rcVmQHWQePmbjuymrbSQZ8f/MpmIz7
         zm3RosWKK2U+Jf/kZrFeOhVQyUh8+qh5AM3P5qaCa2dT1Hb4v1zumiJG1KAdmFxXlJqu
         Cklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133917; x=1798738717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=t65Q1eSuN+8rbwMr8u2PmI7449egFG/tuHRWRwkA7iiPEdc6JTUSbg5LO64ysHe0/0
         MoXVMYQuoGP6qXFRjbada9BoDwFiqF2N95T+Yj61QwZ959kiYdS3WAH+IYPn0zOjnTQe
         Rdi0F1ez4i9kQQNToValq6S1GKDnraTzpzx8gZFng/M+XtNj3qNzmgkDnBc3+N1U/CO4
         gmKAQMvnOEmO4pmLKYx2FQdIHlD3NP88M3w3NHm9PN99Q0pvosLzq2oQnKQscYah1ZyC
         f/tREYxB9Wo5W0gnxBvJEivb5xCREjZrbQ00W9s77u32OoqOUX+JoVroKtK38le8CG+g
         6U4w==
X-Forwarded-Encrypted: i=1; AL+hErGBiSH4uJ1xDSlQz0XVLxFq43YyhUvCyKfBYiGXdUd/a9zpMwU4q7SVVqyUp331W7TT8y6qMO3P1xx4@vger.kernel.org
X-Gm-Message-State: AB4q+uF6itNl5Z1B7Nr8HyevD1zDzI0UhYdH9k6TOLnRSt5hLJa+Hpq5
	5XcQPQkMtiMdn4EU6etF06phtVog4fnB8p7gNGQFAu7dbJVtHUbVhesL
X-Gm-Gg: AZFdTZfRgt2i5QaqCz7PJkgLWnlwm0Fkns1iKtkQt05mpGKD2pYP2+PSGHnaoFu5LC0
	USttl7Ba6yp7iK+eqLQno/trfIctOv/5F0SSfZAVNo+PbMUUyycayLxDk8OuXGH2IN/QwR5l0rH
	B6EgUWa9iKLMfOGv8EBzzd1fp6VZOJ4A9jHf91jNjomSWStTWGVDxjERHYc+XANIGw5A0Kf+Ke4
	crX9JboKx4BFGJer7quORKQxPe8N5RyfQXPsuoY1JTaMWklb+Z6+nhk1qCscyBcLRNG4twflumg
	E4g2gU5EpOw0c/fEttxc10hjbWjmnFbDDpaoyNWzo7VOr+cDk9QMF35TN6WHZm9biaiDu5onv1P
	XdLyQzmtowuXRNIvyNPKTd/ssUMCabdb7wETYO09Epqav8XwyxL/m3ZSOLIgH1gcuphnqN8xjJL
	klw2kgMgiiBhEBArgFxEODzyocLeHilHkSjg6QO7CYuRwDvIaM4mlLSzu9OXQMMg/G6I5taav4V
	W2xyfpnpGKxYSGTj/sQ0SPp9b68+r0TpC+nQEoaECfqf7WYvWj6dlDzjJTRxloyzEzocsI0tEU3
	VM4qg1sAqasTygJnVEvsTcHAdn8zudvbcv38/XBsXM7xXg0mAZqiyoR+JEuE
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr8578052c88.19.1798133917366;
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:59 -0300
Subject: [PATCH 4/4] arm64: dts: qcom: sdm630: Add the MMSS SMMU's
 interconnect path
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=978;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=PZ9oOWrMfpUH3pd2tHmqB081QmNluUJy4DU5MLio1eU=;
 b=QVnypLfxzMokcWuFU1AP2cO0GtEuXb430aNp8RJJ91DUPePfG9VaBRDWj6OvNg47xvGQoXdc4
 jGK+YoqvqqRCNBM/tgwonuS5IZvTvQauRtUNIh33r76XMAFWQlkK8gz
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU sits behind the multimedia NoC and needs its bus clock:
the vendor kernel lists MMSSNOC_AXI_CLK among that SMMU's clocks. With
no vote on that NoC a Motorola Moto X4 hangs in system resume when the
SMMU's clocks are enabled again.

Add the path from the CPU to the SMMU's registers.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..1f628bf5151b 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2289,6 +2289,10 @@ mmss_smmu: iommu@cd00000 {
 				 <&mmcc BIMC_SMMU_AXI_CLK>;
 			clock-names = "iface-mm", "iface-smmu",
 				      "bus-smmu";
+
+			interconnects = <&gnoc MASTER_APSS_PROC
+					 &mnoc SLAVE_SMMU_CFG>;
+
 			#global-interrupts = <2>;
 			#iommu-cells = <1>;
 

-- 
2.56.1

