Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790135;
	b=HLVO8wJQEs+pPFKthyPM3g5/ECjivRz6bUZQuj8QCb9lhp15iXZkM0bKKYI+oKepWXGQ
	 4TvoJWpeNFPidc8uRzY9Ve3jtglWHYhaokuvgHaeuksu1p1y9E1rMQa5dxQQxvIrQlaEy
	 rRQJ+1WslyoAA5JbN2IJzuouFofUYRWrxF8/begyoTP+rqItHRAYLFm515wPEFxRWGI3p
	 bhtUixOTVVunKFc3Dh1ci7FjKusiY2W1aS3TKJ37glK8A6hujy6VLnu0Dd2l40X9aFyhk
	 t/XRoKP7N8gV3h5NY4hxqNURRhebbS7UgFY6hDsP+sxVwbJ/6PDuWWJdXQxdF4bzVyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
	b=PMlyZ077qshiMRGfw1LEwEb8vBlufZvpYfUcC6yhMqZqyOVrHnwUszg5IdRpg55juc3t
	 37JNTdCujH4+y/byHhTVndn/BEVbiDUccIGUE9/HoAiaZvik9xlGZex/q+/N0TUtxF05i
	 vJyhERF/+MmZTQcGDLlSpLIL5PnGyKHwKA7yvIqscX3QLAUbipDAldo7hWSuws8Hbhufo
	 96VgYWtd8CXmMx+EgX5qqgKYrCWIgrb8X2zPIPkGEhV+Il4oLlwWBDZbd0mdTa2n2tCfb
	 ZJ6AvNDldA8nx3EA3VFMpa0CsuMxw4aD08s72gclV4g62Y+69UWqIvl5rPv5Swq3KsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkrdwMZ5;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01065606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01065606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkrdwMZ5
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1636752eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790134; x=1798394934; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
        b=DkrdwMZ5secl3FcgyH+sMGA3jeP1yuEhkPBlW2EFV2FQ5eNVypRjetJoz7SYMVjwc4
         kxTLSTs//058Mmhb8jRzJUEKzwYYyhtCpfljIg/Uj/5tMXS6yX3R4zryGEhO6ftbQU+z
         yP9ijnueVIK6YsUKfln1trnkRmW6MFgmPPLyzsuyHbWuFDOCY64KAOsZ0lSnpd9Bn+KP
         rHOI8uDTPs62PiZYjd4h0EMr2u5kB0ChT6UzQme/sYbY7qpw7WXraaZgGZIDNDxXuokW
         Hnd4svEB8fKkceNca5gnflotg9u4a/WplAWYBTL/3fckKBthl7/iMohpdYiPW1BytA+5
         b8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790134; x=1798394934;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
        b=NChM6jJmXZ5nFTp1HdcViT61vKg7ljYUyk1Jd8s4LElh9QvOdxsWa5sng//a70feH7
         hYOrCfbaxZx2Gg5VNfJRHtXKU1+J0ySy3qnkeZsLuKgFNNyURmf7hrlmSFtchvBvwncu
         41kq1Snsg74ZwTw6vjigKtMwhY96EPYCRjUFYPQvLPUqKOsTVWMXM/czviiAYk86YgCd
         zX/syc7Twi2xlxD1R2biKBNIQ5yUdeNSPz4jMJ97DIqGuOYxzM2/RayMg0dgPhpJTQsq
         hlNsDVH0goX9H04YYFeDwUtgT44EOhY76W9p9K/uWTAzLf15C6OCH/9B8OxmnxZgiJTB
         uZNA==
X-Forwarded-Encrypted: i=1; AL+hErGPn7W65WdJMwW8NCQ44+IzDmI3BF5Ctnk21SlZyr4YM4vDdAR3jtHKiFteSZus5P0pFW/7x7rrDYM0@vger.kernel.org
X-Gm-Message-State: AB4q+uHv0lXSlZJCKyUxJOnt86y/QDQbDPvTiru5I6C5zfpHiLGz4LPm
	kSxofPf6MtXRnpr0V7GmDdr6AMI7aESfS3W+cLgs+oDXxSb0Ay6PjDSz
X-Gm-Gg: AZFdTZfZI8cIFuZAWRzPbAO9m9g2trJciQct1nhewqZZW/fpt2gNRg3D+forJ0byayV
	sHT1mxvWOr1IB5mo5jjjha0McqDPCOXAb1/xF3BZUPhsn8XdVX4UZYi8gIibo57fhkz7NxGrXsL
	OUT+4s7DfNma7iIPxQ3tJPuWECzwyuunFd5B80kpqubi1ws1NOPsR81o2R1EngrIEOMmIN98jI+
	HhjRnJpauCyYW3JmKl9s2AC8HWuv/hd4zrhNawamUImw7XuJbvnDdUOAUAAdnj3eFFtLqwz7WbC
	JjntzkqBlvLOGZNqBwWoZWPk2wr5gK352k0A4Z9n1dIgWiMrKRkRyoQNsZ8rwcJf51nCUFeUneT
	LBA1XCDENlJUD9q7t7j5pS1oycRoBajHh2/I9QITihTem7GbDhBIVmsIoPvD0eb7LS6W+Rln4L8
	LDj9Kr7m4Q2HKt1uzp2Y7PgNFRKefaugxypAGVNQZKF04A8SghNZPwNXRH7eKYm5lYWNa2M50Ct
	oKH781XgG+8I3oSDNCd84VXrZHxDCMewl6udQ+EIp2eAuzaXGLqKXaIUt8JgOlv4auFwE5lqhNi
	73+QfP/GknRuxJreP2lyDvIEHe+SBLyOlHIk3cQMR7uB5mddRHL94L8ZrQ/h
X-Received: by 2002:a05:7300:30d2:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38a9a362fb1mr6327663eec.29.1797790134057;
        Sun, 20 Dec 2026 10:08:54 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:53 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 20 Dec 2026 15:08:40 -0300
Subject: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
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
Message-Id: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=1389;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=MsaG58wV1f9cQZS/2AMq2Lt+NKPwdVh6zY/fnSevbKw=;
 b=9zCwFc8wXtN+RZ4GoNdcn2IoOh3r19IlPzgUa2SLo6JPNBcrIDZWO9dowVzUAd8tG+atqvqBH
 1FyWlrJhUbwC/vrnCCZTvY0fWwZzSbD/q5K7QpfKM6caKosoPuvIAX3
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

Describe the SLIMbus controller of the audio subsystem, managed by the
ADSP, and the BAM that carries its messages, both disabled.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..f2ea66f0c214 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2397,6 +2397,32 @@ dmic2-data-pins {
 			};
 		};
 
+		slimbam: dma-controller@15184000 {
+			compatible = "qcom,bam-v1.7.0";
+			reg = <0x15184000 0x2a000>;
+			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
+			#dma-cells = <1>;
+			num-channels = <23>;
+			qcom,controlled-remotely;
+			qcom,ee = <1>;
+			qcom,num-ees = <4>;
+
+			status = "disabled";
+		};
+
+		slim_ngd: slim-ngd@151c0000 {
+			compatible = "qcom,sdm630-slim-ngd",
+				     "qcom,slim-ngd-v1.5.0";
+			reg = <0x151c0000 0x2c000>;
+			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
+			dmas = <&slimbam 3>, <&slimbam 4>;
+			dma-names = "rx", "tx";
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		adsp_pil: remoteproc@15700000 {
 			compatible = "qcom,sdm660-adsp-pas";
 			reg = <0x15700000 0x4040>;

-- 
2.56.1

