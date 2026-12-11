Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007704;
	b=oevm6IDT1udxSGfBUf8cVD5A1LpqC4Q315YXknaMDWEt60SKennB4JlXVCarRdfrOk3a
	 5N787gFzuo8BhhZ5x8cUcPMsMWMvJ2t/GXt2n3Jbb3UxZPyyb62dgWQBdCQ2R+pLn9Okv
	 9fvCdIges63LZVX8mOJJPR4Y4w2SKxOMm1hNsLa+inirLYW728Pkk74SiMB45KUk9pSLF
	 WK+r41P65sC4b+w99iU8mhIwmNXKRQwTNqDRXF8NEwYSxouSE3JDQwDk0/h2XqUeV64Hs
	 5lQ7ss5wskb4cKo5SocLCJ0a2Ry+X0sS9nJiBRL9VXh9iMmASY/rGgFWmnXwT2kS1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
	b=DrYwlFJ7Zc4id7kEW+cp/L8c6hr3/cqSDN5ehzGveeUXy1AlEfuegEOrfMONruTThgPV
	 aI8PtfRGDCQHBb40tSdjkmjMZ6vQBX1XBsjtpvmqZ/eWsDszSUg4BUyZAmMeBDF6DLp1t
	 AI5dDXQYnm6tYMC/YeWV84SEufHwVZYtPZsAmiJeFYdMWizlUxXDUuLE3L/j0HawyZ/Up
	 M3aJ1TohhkiYWh/p7G09BkmwwxKJ0sdQRQht6ODbm+ijwzB+s1TxY+KvFvvLOMDmLXlny
	 mRzpjDen++W+EpX16RHnBar760uet7C3q7Zqljr2ICLtOgha6yR2UB4kkx23LHt9JKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FDB606A33A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FDB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1231877a12.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007702; x=1797612502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=BrMooqCbR7hB1k6fH/m0vX2vxG1Pkt30NUzxUNgpmZJHoz5zISoSfkRFI5xW2J7Sre
         9phBEEsQ6eYGUoUrZ90OFVl9DUDzMpsN33p7109Ak0Usmjr5YbsEL386HT2SKOnFILrf
         XjT+VCxEXK1QMLIW+87zxfP8+T+OXa14tOtV1vTG3kvTIVSxeSX8gH0RwWzeYAZk8CO3
         nSnvuqIq5E2EnrkJt/Spe5AmIkJlgNa9UxRn3scJTRJk0A8Twsm4L08596ilOcJz+PWj
         ZWQj+UcPla5kL3oiHH9DznhuUc1r0Py0KcDpaWpaAf6awu9AEchKU5Hptk4/kvcTcwkT
         CAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007702; x=1797612502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=0KDP+JPxIk2P9jfLqqnPskWbhMASovn14L2xCpi6Ktk9WBbSV4OZEj3Dfk8olsNNO+
         kP0np8zpGrkfRsAZ54nO9r42YEDTYy3iMgWFUi5GMlC34vaS2Tq7Q6zYYnYmTxBIl57h
         uq0eiag4rpqSy6wJ4fSJ18nUkZLKQL9qW6G1MDwAMaNfxwcfA6BhPI4ZPZYPOK0BQEDe
         iVx/jPV9TUj6XdXI9kGRmBGUreeSM+LaE6SG/O8miqlRVoHKMYj2EzzZ/378eUV9D4eo
         DH27GXRnP7eIDgnc3f/yIof0yOLl+lr/SV2/t8vNQCGLH+u2pKk1i5jefg/zZ0jzCDL0
         1xQA==
X-Forwarded-Encrypted: i=1; AL+hErEbGHv5nyUlRW+tv7Ug5ehom5uRiZcduupoeOrssTPcQ7AtP0XiZmZDfwrlgjNSYnfl7MBF8gfNM8wx@vger.kernel.org
X-Gm-Message-State: AB4q+uEOOW76l06f30yXwyVjFCYs6pnhJQeQS2JhqWT1JocYbNaIHxLq
	IXcSEdatpj/Au/uDHuyCUndOfhh4rc7QcEXd0BLR9GLTCGiAI8xa4w1M
X-Gm-Gg: AZFdTZd32ruzuCUQdAY0u3tVlNCyEuKQroaZEJPNP0eURxrVVIK/TIM5hcGfmOyVIS2
	DO1giIJOWpxCSWpndeBcFKWCxak/9+PicYXWv3BbUi7ll2BlWcoj1tOAGK827uXkhgB2uvpz3Es
	4Un1mtC9E4oVznlmlU6kFm0VTvEteWn2eMYuG/KQ8KXWVRWcBTasTmZCEdzpOxEX4h3rY50hvcU
	dTj08hFF7c+p7fVFYhGHYPFfMni/KPH+OTYavBiMFt4JietJ2NyAls8dUU0c/KvFe86KO+2cjYH
	vdzVMmgRN8uJXBs8k+tCY0wBGkOpjEsvIeDqY7PccTrtZ/O3JAOWjn5WB9zaKHD7bkZMY0jm66V
	x+1FWl51A7DDuVys1JjxaYmb016EfTL8CuG9IZfyKN+zs+TVOw7l90Ix4TT0fuEF+V78s/6K6kp
	j6phd5O/pw7TJdsfp0Q6mZfImhlo/wCe5qjdICxF56o/1mZZ3aPz6ybJaXF5oWT/aL41MPZ7Sln
	ziL16gv89WMKT7AX7OkTONEtGYXgmJ1cUz4gd+dKrmuoCu3Fmqjng43Kd1I3nWzc4jh9wnFotQH
	vDE4vu2e4nkgnGwFj6dA+y+smvjvVRPlhKeKfMzvBTHs
X-Received: by 2002:a05:6402:c511:10b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6c16b071b80mr1601615a12.11.1797007702141;
        Fri, 11 Dec 2026 08:48:22 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:21 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:04 +0200
Subject: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 +++++++
 3 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947f59..0ac9e2b33c80 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -585,6 +585,14 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
+&remoteproc_cdsp {
+	memory-region = <&cdsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

-- 
2.56.1

