Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007693;
	b=ihc1BlNcgBbHH+9Nu7eEQtcPBinFHEXSK87/lLKdMgD1NAAcoXwoDx3ztis4QV7PrfTM
	 CYMGBcCu7LPGsZHlWx2irhRaqxOMncUb7I7OwuUTO+Z0DoJ0hLkiE2z5HT4ggwUfD46Xv
	 x4uR1iWmyYWaqS4XKXX1hyX3c3m+kNfM9ySTxAZPZrsyGKCGsuAk9OPpZg4I/vT7VqaSP
	 4oceVECcVNnLxnWU07nlZiQ0Y+bBTaTzRVtxZKU//LALt6KaDr3PkqDqI9cWS/88a3/ZH
	 yoDlphzgKjLyWcU7t/Sr/+2JDHquRFLDnK4+a7fMvgZH8LYQFBCN1ED7q68as0MYWtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
	b=cgOSOSNHR0gpCK3e3DiyrAiHmGfCPwnVv5NSHr9nTVA3C2mO04+icWZqoDOhIL9Fs7N/
	 txrTn+93shsjodNPWLPm/wX7ZQ6zHe2XpODThaQj8F0NfzrgHLPH1okFtiMqc+t9mTqm5
	 CTwT1QLGB8rRgtrijQK8rDJlLpf7nSTPse5epMsaymZC6mIyJd9zFIZXsDEFVVfTgJP1t
	 xxmLG01l3shMCw3tvO5DIoM/lBFnnKfWaSWVVXpLgMv0nXa9Bb8+9yrc+Hpd2EX4sMqai
	 YJ0hbKHMq/+PLT6b+xDD+zXYvkTU0s1k6i5ag7NERY6eik98LVdxrx8wBeSSDH4DzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FCC606A338
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FCC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1333751a12.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007691; x=1797612491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=YNwwbe5FXknN7Bs7ycFby8DIPy4T+ioEt8l8C63Phu534CqCHllwgcEGo4XYZKAaiG
         Fm8zWu/VZepEfwIO6wEEpaRtnarcGFggPjhNY440lNXNrvfdJxNQ60PiV6menAJSoIOu
         xUqFj2OmrvlHJGqeaps1DhIaXMgC/iQ1B6JhBYBqoEmvFWU+Eu/VFs1OK/NGAUWBvMo1
         IJC5EPQpmEii2bBWiWSnp7v2EnQ68xLneoRsNncipJ+duX6NybLpF5TVPFVb+qP7onEp
         UjSpG/9k9YSTOTXrKlLyFE+CCFXm/Y83y/DGTDA1vC4qD89iB6D9SPXJGY60ntso3KCX
         ar/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007691; x=1797612491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=R+0gc7aU6BEV1twmDI7xC1ZSzJhq+dXftJpYClX0nCDiXAa2ysFPa5p6rtNsRtiQaO
         Q8ScncIEY3wuHY8Ry+HPUEoIOAgIkxWaYZA7RgsN4Mdc5O4Clm1GUujMZvTCOPa2Gpjm
         LiMkM/2ZR1rHKyjrMIRjEEuQsYFaA76/1W/caWzZcYQQL9odsnee7KoCR5ULQt9f+tRO
         qhvJ85slPGvnjOR4fSOMtTZL9ERwHQVgyjwAZgnGRdwQalA9m4QJtPsWFX83lclfo0ZL
         ymepZWnUE/uKNWIiNprc/G2dlGKKJjjE5gINwTqQU9JJaG5H5n+xgoyYMx6tJTR5W8Gl
         NgaA==
X-Forwarded-Encrypted: i=1; AL+hErEzHsrHbEjssYgkF0+Di3RfUOjfftEy/miSPMcJe7xrD0Lnhtv4TL6/kDxsN6Ye7ZWCwDSBCn2usX7L@vger.kernel.org
X-Gm-Message-State: AB4q+uEQwZPcpgeWY2bdow/0E5i1Hi/OojOA/xcHJXyRjZbtM1m7vrFi
	aHmkUjxr0kefQRsaywWxWnBXQ22BhVaYI4gEWjB5+9Xioi8SJdS2fHn6
X-Gm-Gg: AZFdTZeOgU7FuQU2OyBG7rJRos7ngVdpS+mLbhIrOVkVN0EdzeZpzeKKi0cKriTIGf/
	EL0JW6lQXtF+Rfh2mmQesaWReMLdu0u6ENCsSsOxp74jkHXuRGZnqVI2GhtGA4KclLllRZ48bhg
	3N06EQ8Weg/bPWz0Cp0eDcsxDcBbWHBgilqHWx1bZCBjUqd7xu55nOFH0CoPwTnKt+YuJ7pMDUD
	/0qEiRQUvBsrrl/PHh7yZI3JaS/eCLInItJzBGaZn3cJwVW0cpDQ4eHDakl0EMwGvjLQbH0lbe9
	lj+un4ENgiKNcF9rgkOocikgHyrh+43zQyKio8MsMX9t3crPA6SmQX3AzQn/LcnPep/8hBXbOnB
	IfhyNpp0qTMFvfak3E2rdoKMQOkdKKPFhRUMIzdkE4/ktirP37y/zPp1qMgR5xxyKCldxeALOxI
	+R/gHd9jA+JbC7+1n9udky7Orj3W8stu4+6QKN38xP8FWsXKO3gOTzfWEBSPXFpIM3YD67R9ZYd
	QqXU5aRxcPTCvBoiF/ugAM9YW7UqAy/ciorEfnEJRxSPj0E4haC89jYgXm0vbu/suqH3fC9TzOi
	7i2edDaLXjM4j34Qzpbkg1edEy+fTXEWE91+xerWcQs=
X-Received: by 2002:a05:6402:1357:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6c16c7bcc57mr1565200a12.20.1797007690702;
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:58 +0200
Subject: [PATCH v4 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-1-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 3 +++
 4 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
index fccd0931a969..304117068a55 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
@@ -431,6 +431,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/acer/aspire1/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
index 58b93c49ccf1..d58ba3f02d43 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
@@ -275,6 +275,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/ecs/liva-qc710/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
index 560a650b0966..1896b4ef1c57 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
@@ -421,6 +421,10 @@ codec {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &qfprom {
 	vcc-supply = <&pp1800_l11a>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 29e345a6a13f..edb5575976c6 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -1659,6 +1659,9 @@ ipa: ipa@1e40000 {
 			qcom,smem-state-names = "ipa-clock-enabled-valid",
 						"ipa-clock-enabled";
 
+			memory-region = <&ipa_fw_mem>;
+			qcom,gsi-loader = "self";
+
 			sram = <&ipa_modem_tables>;
 
 			status = "disabled";

-- 
2.56.1

