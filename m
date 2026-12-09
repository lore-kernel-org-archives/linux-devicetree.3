Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854066;
	b=iPqlWPou62xKUd+SGU9fccNxbqBe9MvNmxHoJ69Jxn6o66YcpSdLVVz2nOozOyaMER8q
	 cEPcFNDd5oZlfFqszpGVGin0BmO7cPN5fjQEjmKJlx2OuNnL65GIk1ZjN8y8JfhUXH8iT
	 28+owFUYnDJrVQmEj6XG5wktVVSQKRUFd7Z9Kuy/LS5hm17ixdKdrAqiocIoC8in8ZPR6
	 6NdUcvLUqlJlUgS2o+i7fshHzY/TISYuXVvllfIXuf7YHAkNQV5iBbgjnjjDDsT9AiowM
	 LPdUuvkyEcW1xyRCWlEHRib6EOf2tOmrdDCE4rr0D4SfUh5Bb/hLxcbHx5PK1JXeWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
	b=k64lSUM+G+I9FeaX4TbBRNId+Y/Be6oe+o7++MAiXcmiwUiBK38DSvOwYiT1u20IABa1
	 MjKebdkhFuqwOKi0NZ5UP56gF8j6E1EDsDujtg2UIg4twfFLE54jUf0WA4ndtyfDKKqUQ
	 oFtdjD/a9ALbjpEogLACHshAyFBhXFxUfpInf12ULgb+mkTJjFSsBUReBhdNsDzX3wq72
	 m93KxGWJwfRsVlBWbZ2TzGVyrepdlbeKyVYp1jUf4euG767d5d075rBqrA+xPiwUqbBJi
	 vTZ2V3SziW6TJv7t/g/seVoZyDEUPke6Iql9JpuLRP9I4htMAE1ud3TPdGrgqgmYbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778E9606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778E9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so222935566b.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854065; x=1797458865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=LD7YM+XhMASA3HiTp64rLtsqbeGBmMczYieXzJkbyxao1q6jqagrypqitjgkQHm5p0
         NpQ8K7qeC4Uoneg48TBc4kpp4z2FvhovoYn4omg0nVSJ9XKDQwqLqeMnAFcCxB0TtvKx
         c2LO/saGGrVX+6dV6wHnDS75jfQJ6fqtjg0C+oUrhhfO10fMvvXD/jrO8BTWYArl+BYc
         foXL8zrWdB+myjcDxxDABRoSEqQ2ErmHqi3lDXgPmZJS5eFDB1jSQfLLg/gq2HX+X16c
         LVjTq3StobzxiXMbmMa4SM4q7zL9u58WcUEQY5TWxyRJtkO4cM9cn57w9cAPaI3rM93e
         IULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854065; x=1797458865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=XrY+IoKrejdOC90/GMDQCSb7zOLXKCIqLuxrt+Yoec/zGJ9emKGEfsyz9IqH9TsmY5
         U6P0Z7+lNGtB4lb69FX/jGLpwyCVl01Lvf4j05kXAyBVToCCZSCiHBw2wlwnp8zCua/4
         rwz5UjDi40kFT8sph0pEgMTvnjbUua9CRtqDqIDhxrT2Btzu7wkxvmjWabTls1Cbbz39
         aCBCIdxAbw30HSa6PwP6bLFCAtziY902JfW5lroDmmaTfQVDmpsn49fkwS6pnqckT1Ks
         raRdAZ7QE0OUid/sgqPnTKGiYF4aefKDeN+2pn1hiarVmX4ib0U2M0r6Ozt0LzN2Xuyd
         mIUg==
X-Forwarded-Encrypted: i=1; AL+hErEdKXhbBFZP5TWU6ieTne4suYi1a8j0v034d6T/tOLL7ne2wxTlWtu53bP1NQBpHQqHg9ttNtfiGx04@vger.kernel.org
X-Gm-Message-State: AB4q+uF4AufAqZif2oG8vGmGTfBAQ24K+r9xL/wAwDD4d9YaruruVXRe
	PLVN0lEnAuUZpHlsOytxbNJQw5sSwemZLFCPQlmrHOcTsz6Zbjhj4T0+
X-Gm-Gg: AZFdTZcbBJQsk8HqKBV42szOPcE73FmJXQRUNWnOh79CAnAKLHpnXXHIzWIcByftjSF
	q+GeDJrm6tqxnk1V+p2wJNoF3Ehj5UCjsYRBfZz5ocFREVDFAVsZkqfAlHutNtwlcpE3aGmRzDy
	r8/UWs2jgZ9G53/7yy2uPvugFOALryphH4u/01Si2RTTivckdCvJIH6CiTHu5DJ65wWE0hMcZdO
	VxWoKdUgnaFLbRM+xCpiMLeJj3u69HrEYwSB0m+xaCeOmn69CtoqhcF8gKPLlKPWnKaJYwGDU5n
	3A8/a2Tn4tTREwbxTgc6eNqn6ovNV/PRv+oylCKC0uSy+E+xhPANj7YhbBeSQRkKAwV53dNXlnJ
	lW9RVNXp/1fMotsTjU4m9UdFuHp1HzPH9oEKcdWSJ5shM3YSiMoeQyhLlCgmHbpIVnnZVN3m1+r
	PfAeYHK027MTmQCBES80K2Bnr4H6D+ES007umKubVmCFPDL7sWC76PfO4qRdzygt6BJdp7AY4Tm
	i48VUhWwiymhDWddhFOZl4N9SwJ78/VO9OGpcMAPQDatpzdBADBCLYWLXXQ/H1X/VvUbzj/qH++
	M/cUPrv1umwVkz57UODD6WYeLWcdvTIBMCpGWvwvA2Li
X-Received: by 2002:a17:907:6091:b0:c55:8a36:5c38 with SMTP id a640c23a62f3a-c559644b54bmr373966266b.11.1796854064734;
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:36 +0200
Subject: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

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

