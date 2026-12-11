Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007701;
	b=lNIH9Lc3Qc1LXc7btyQNbGIjE/lDfyR4EawaVsW8erkseeVhkAleybU7CWWwLBh5CT/p
	 zcrW3ltMO0bCrVWIvXjz3/oze+h0JqlqeT1Hbv5pSGMgBjhc9sac2/ZOpRMPsc3iz4FQU
	 I7kgQYCw4KNeDksDAhOjxdulDBekU6U/wXbrypZ3TVANsxBR+NeMiUn3Qzf/MmPNRCCvD
	 o6Sa6QPZQzWi4UmwaBKiJ6KKv+D8mQh67mG0/KxtvuyQwQjkh5wpVhyhOkU0JO+BYmgEY
	 iCj505aJiO9K3VAFRj7B//puxR7MM8NytihLy37SMRiMA/AAxOst4DmxLQXCDZS1PMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
	b=xkkZdnyA1pT/BcjSWA+Tq7y9/bgYMgurN7QbUVf+pXtQnW80SRXbqrKowqSoO8p2ozR7
	 jd2q5a1po6jw8rNSDXS5n3l4HgeHp30LMuEJdeF2OmCcUsd4ntJywbMfdHDGjkvY7Leqo
	 srV7ylRFJl5wsaDEgAE1JICrJWrjArkr7mJ1graa2/yv5AFs3pXjDc9BDwGfF+9uFpCyY
	 H4NosgnnrSNB9BYygJbGKI/SYxva2hkdKcBxW0PTgudpKsIoCxrUT3vCEKQGu+HTdzIXn
	 D+kSgQ11aFaCsCdNbef35mfqEnZRmqvvGaGCsx83RKF8x7vgIGW+WE/mK36zNILIQCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C152D606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C152D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1827834a12.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007699; x=1797612499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=nEtMhQ8ssXfRC2LJQ3FtJfzSIejjW2CpVhZ+1gwOTLQyyfyE5JztRS6WgA50PIg4vL
         AODJ9HiyPnM4+WXB/85oC2utJ8Qt8fUWHgcoaTQJsokz0bjcxpy7Sr4FF4Wa9xm1bVGy
         kctKoq7zMQC2PhSknNKrqAf+3Z4kx4+oIJDwNTBJM9UcFQMYkxFJ0IAL2C2FVAib5mVu
         oSLWi3C624eGl2P6blVjTzZQPgTvd3ApCSza/Tq6csCO3jhubsc8lTIA5LGRBUwTfHbq
         Wzfx30TiGcRkAenRuTREkpGNiWidVKNa5BO+jw32au8o5zhTKLHlyzTQ7JjyC0r0aa1+
         kclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007699; x=1797612499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=rawZsuBNafy1RjtQTp/oB4HAgwmynfYhg/c4Zbq5tsUZPunHclkXGrCoEvzIsP2Go7
         hPozrjMeGlLPQUVUTIf5G9R9SiVEVwMmprtHNG/XMiXz4fndnguSH9/U4OzQSyfzpUSO
         DnewN72mzzbl8XJRneZ7wsbLfxzgJB36cgnswO88CTOEKnkrU25L2C5ckjM8aZtwuGxU
         EkqtRmUtELeH4izGz6xxyrrg1rbo4QeeMmZmh5AB1ENdHvXvv8wEHl5Q705b0w5wlodL
         A1FjXss4qftne4OjAl4crdTtq0g3e95LDtee1X/K4FaThKG/8qL4Ccv52eamdtINqttB
         /UNA==
X-Forwarded-Encrypted: i=1; AL+hErHM/Tu5EhQlCIK4bRYS5AXzcqATcv3OLAPuuAbp2dvtaCr8O+REs4MKT8Zew6zEk2nj9/fthOXmgEic@vger.kernel.org
X-Gm-Message-State: AB4q+uFAR4Tf8SkhoaAymaSgNfRtl/P6emuvnACVXoILyHwviaxq28XX
	kbFuHKuR6+yqAhl7FMmgKGNLLGNR7IdAZx8yDAjXxCp9pgmUH+8oib7StCxZiH6/
X-Gm-Gg: AZFdTZdwDd0pPHcNYgZ/rDBkSw2/vH2a+hRb3ikZqhSZXlSlhqKjNhxhhsfNUBtnrVj
	CHByShQ/yHBPk0qIOSff+j+z6D/z/vRQQA7vimdsBsI8yFxJ2SXBRA/sDIX7mBNe408f6X6f3Eg
	CqQW6fRoW2ljtGqINGB7pUWKd/tj17AMd+5CTrOV8nVFuVEdiDi9kXFYhtU4G8sSGSWgbJArJIT
	m2b8T47w/MA/HGlfLkKy7Z5p/DrBV6PEkvfqNslk5EDFl8F6NB5iXO2CL570XRSOZibYQzvuB04
	10M7pw5ohEWg3oRo6Pp/es56B4lxOiVJ1PRB2L7XpuSy4JJXG1/ZrHVeZ7+MFZn7gsLPYcY5/SL
	55pJRHFMfBoHT3DOuF8hyU3REDJBS+cOF8UIa97Apt4CPaQywp9hU04LkV9KV1fHgL+8XUK3+mm
	Cf0XzDTLFjkMypmTLKnHroscsL9thQL1g6Ol4gIBS45PLljWmXun+Pf7OLtP+snKKAXTtD5cYzl
	q+jafEMwagWMdhKp4p982Whx+v6cXdd4V1DnLEmvay6pXXFR6otCSfZrwkcqYBfQ5nP5Qqx9D/y
	MGf7zjJK+yUOscVht4PN6ZuD7uWt2Io/LWoVEorxyJw=
X-Received: by 2002:a05:6402:a245:20b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6c16b361229mr1761713a12.8.1797007699243;
        Fri, 11 Dec 2026 08:48:19 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:03 +0200
Subject: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 93 ++++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..59e32575708c 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -2829,6 +2829,99 @@ apss_merge_funnel_in: endpoint {
 			};
 		};
 
+		remoteproc_cdsp: remoteproc@8300000 {
+			compatible = "qcom,sc7180-cdsp-pas", "qcom,sm6350-cdsp-pas";
+			reg = <0x0 0x08300000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC7180_CX>,
+					<&rpmhpd SC7180_MX>;
+			power-domain-names = "cx", "mx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&cdsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 574 IRQ_TYPE_EDGE_RISING>;
+				label = "cdsp";
+				qcom,remote-pid = <5>;
+				mboxes = <&apss_shared 4>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "cdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x1421 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1422 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1423 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1424 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1425 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1426 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1427 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1428 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		sdhc_2: mmc@8804000 {
 			compatible = "qcom,sc7180-sdhci", "qcom,sdhci-msm-v5";
 			reg = <0 0x08804000 0 0x1000>;

-- 
2.56.1

