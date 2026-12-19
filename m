Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719578;
	b=CPivv7ZNaH7q/8RoGFVxKuu6lNkwHLMEVrB9yTRizm77lrf5UwRhHJsTlMDfm2gfnA7u
	 3thpMcwXqlIyMAW6NG65qirFnJIixYi3RE6rKtBB/Ycp3/9bHQXCLWbsjdnAkfg5Cmu1q
	 dviiBSMF0wtF2vqr++6A/XJtFBuBUYuDvKFBBHrAR1WbJTeQfesMhreJ53IjFSmp7qBR0
	 UD9Sz3JFu54hoFchRqP0MutZ/X/cVpCIeXj7h5Rrsp5SFWyE/u+Qt9jmQ7wGDPo5sAdeP
	 VnTstZcgzesJw5oNFkpvQR0RSpq0TpTpSVF6+XoLJkEZaTUDWnoiocrt3zULqY/QgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
	b=LkDKrIBk7pEDnoElqy0CuxYv2Xy53vogd8l/6HjBq5YJ5rLj5Xb/HmCTwEd8mFnyRT3O
	 sqBmO+uhZFvvElqJUOya3vguFa/v8f+IHcQR8txc5i/PxcQjtOhcCAS1yShjjgYvup6rZ
	 hNYC1tQ08a07KXmmEkI7kYKdlUx9oCgowJhwUXCqblxi/gA8aZB8lYi93L8KM836lx7qC
	 4EVeJ+zOYouada/DQyI1hJTrAB5/J7XGqu38A5dfZbAzPkbiUUCt5rBCDLvYvtpF+JPnB
	 daOceaclNFVuCQWk0qmo7huaWlpjiaXCABqM3Yb/krm04T6rLfLtHejUWc3Tau7bJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHj1NDq;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA4F606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA4F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHj1NDq
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so2688537c88.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719577; x=1798324377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
        b=ZGHj1NDqdAlcOeQIMD0o502n4noYjXIaqKkLoi3bw7roCdGe5QZV4ZbIEer01ZzExN
         ETCjFHzYYBzPi8TH4EJx9KNDNwPDNEtJLAxXXTxJQE99c58zYgukVGUCpOul6pIcO9pl
         GJyesakVozJr/T2iMnK4ReU61wBC2UVo1ULPhCQoAjb8PUkuEBlhTI8H/jLQ3h/EJKC8
         TGFCsjh7zUaGZv3srm1VBcrssvyVtiie9wG3DcmD/D5626S4qInngoswRiI77RDaGfUj
         KEfQLZBfohHAjUbwCmqHkX/PQD4/TvSXTYG9TTP7+fi4mlLO1xO/2YOLRHnjI3vnSYLg
         lxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719577; x=1798324377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
        b=IVuUs+U6NcweZOZTaFdW0twtOuIep11tKuq98xU6cll+5veoOJS6PHhhYf+jBBnpbG
         yUQ06UClMTx542U7NV5r68QXsxkgO4SF5nsJlcsO8fPzPtGBVFjyJsRgJ1mydokWHfTS
         MdfbIq4P4/y6ngnEVPFgHAnfeAddhPE3kSr3eS9ulPxqfEBeS4r6jxm0nuPVeUW4sNR1
         WMSMYDH+FncQ3F92K97MFY/fOlg2FGv9ZzwKaFR/uqsq5tt40+N9RXs2CDZ6Yf117zxU
         cH26FTAcsR9W0pHysQbgKuPdCe+Jih8eCeMywwk9xxv/LpDfe2tDeoB1xt6xLkk9Z3Y4
         0xEw==
X-Forwarded-Encrypted: i=1; AL+hErFzZy3P/H4uL9FcUSpTe453P/DqFvdHrK/4++8ZBNWeDhCo2dWCcuxWO4fabg4vjp4MZw1EJeUPU4v2@vger.kernel.org
X-Gm-Message-State: AB4q+uEMPwhp/7GVZASYFwEvIilDe/h+zEVdM3P+DoTbrVDDRBEglewH
	XCPOJyVVi95z7En1NOLaGb3hwyrNnMYOJtUhbOaGs9mTF/7J+/jJfC1+
X-Gm-Gg: AZFdTZc+1EkJ+frUpIMfiF0kFMmQbPcGV/cItWGYnxNvXZvlonJUOWbYuhr9vNf0aMA
	0yaxmhvQgR/3MYo2npLzxKTYoOtxle27Ew5GrO955Qt+ulAU/k2onKbxDMFkDfAUUEfmDLX5mve
	xnAy7H+vWfMbYtZRaC25X3tLYVkqKXWbng0SzphoQgl1V8LYrx6Ae4oZZkE/5MTWcEpEakAR0Yl
	GzHFx8KV9oCvEHBzgf2XJrqH8KgQv19IZLJoBLVv6psWxiHXhtH614izERiHCofscMoNFh8Aa9o
	6wk2h2qr7S6iDqpiAw12SsLLNB8WM+rAlOTk2qlX3vT4pJXbGtHfAl4QoFKjQilKXcHSjlLdik2
	7vVGvpZNVm5/ZcSS/OwJV+a3G43vEL775S11X4Gp4N71KVwAUQJiinxatQntk2gr5i6/qj8EXVE
	WluUEo6BEchyh2HkeWwR0iwjsqSK10u1Y2irQpqqrw0urxkDpuzBGEME9rgZhtCy/qj+m8b+DdZ
	RiSxvX2VjmQndAu6Rm2Si9EaN1vzpJB32FXo8tIr6VJE2lDRneSX3NMt+Qs3sJnaFRn+H5XAWXQ
	GkHPsH87gDR5zCZjIEvUX4ckgWxf6QFKm6U8L6zAn4ElP2cYeH0=
X-Received: by 2002:a05:7023:e4e:20b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c1c3fb7567mr2408183c88.28.1797719577458;
        Sat, 19 Dec 2026 14:32:57 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:32:57 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable UFS
Date: Sun, 20 Dec 2026 07:32:33 +0900
Message-ID: <20261219223238.1640076-2-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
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

Enable the UFS host and PHY so that Linux can access the internal
storage of the Xperia 1 V. Connect the active-low reset to GPIO 210
and describe the supplies, including L3G for the reference clock as
on the SM8550 QRD.

The Sony device tree on the XQ-DQ72 limits both RX and TX to HS-G4.
Use the common gear limit to match that configuration.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 .../qcom/sm8550-sony-xperia-yodo-pdx234.dts   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index a23ebd3cd..78e7cc390 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -751,6 +751,25 @@ &uart7 {
 	status = "okay";
 };
 
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+	limit-hs-gear = <4>;
+	vcc-supply = <&pm8550_l17>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&pm8550vs_3_l1>;
+	vccq-max-microamp = <1200000>;
+	vdd-hba-supply = <&pm8550vs_3_l3>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&pm8550vs_1_l1>;
+	vdda-pll-supply = <&pm8550vs_2_l3>;
+
+	status = "okay";
+};
+
 &usb_1 {
 	status = "okay";
 };
