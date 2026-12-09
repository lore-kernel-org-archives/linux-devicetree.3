Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854076;
	b=t0he2fS1tl65JDs/4lk45sW6EMMkpcQttws/AQPCUfXHpo/5kFUqNFX/AvdXComEx197
	 zTnRxyg3Hsh3s9+Kn6+JVNjn5SM3ERfrITJVv3nF4xuZjLWQbrc1KpbSe+SJZ2XqHjKMT
	 SVByTwZLtjS7Z6ftRfiWhoEBoUQzfrWtCyeJENoyJ2jVmeZfGZVEbAgY4SiI/n3rcYMa+
	 soWW1i61wvx4AABTmU4cIOQdD5saMg2zolWXCyc9fTwojLTYtTUCRjohnTl06wDKAoBQ1
	 4QA/PEEBITCTsOuVuRgUs2LSLVTSCH8amvkJAYgDwhBznmP6vJRvs4YxnnYHrfvX4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
	b=UdRSvIbO9VMfGeZbgSp1/gRImJS7wvBbM8v+XYAolDoD00KVYHHPi70Nduj8DA9kllvD
	 KuIREHpsS7SS5FFKx2IOpTTzKSIkJsmKQCm7l+1b9KsY7/w2+s7TQ7cYcyO1v0jVeg0Aw
	 84uYeyi9iFPXeIv8XTcODcj52EuYFSoyFFIgEiUqvHBZDvAHtN2C/mqzc7sUwFkkav6kS
	 M1dWvoIeVtrKHvJKN08LusiANkCeH/ljo20QG8gusLpA/eQWHYSLi/fQlZEZQ3zvKPN1o
	 GZvPW30tRDCnhfuz5xMyHmIasky1QlB+tOd9YwA7ea8vCx0pqeQ1dgiIH7ro1HYIuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3D0606A331
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3D0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5272b99fabso195574966b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854074; x=1797458874; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=Mez3NPkPXHx55391F+nXW5CMf5nDW0CQiSYmvKhxPQdWcgslTACbcpCOgOqiBr1R3h
         FFF4pdoST+/xD63PmjwSwYb2ZeV65SwScDGqUKmsS9oj5tAnYk9uQ487AjCjKWwQdo/D
         Ld8i3Gg7aHTcYL2Lk2vSU86u2vBQqhNFGnL16QLE+rENyS5+e+eG/xiNBd8RhegkE/S/
         0URebHNRF62wVXWaKHCxppOz2to0xteKXvkRHL0WjXUBakpDzJ9JF2GAryhTBvUc3EKr
         ldbZ4zE5rBoBki3sT6fVaNjmPaCjm1gSvUhtevFR7gUakpcHdLLuLWoGCIztIeUEecmY
         QnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854074; x=1797458874;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=nx53q8JYy/9DaYFVUGSj0YVD1+LsA2WVJzzGdTOeRY6VKICyB2I6qzMaxWUC+1Y8uI
         Z35UTPbMhbzO6jOhgXgex49zSBdPe4CDB7YHMTLoSMScmfii/4TdSdMXJn2X4oVTSjLy
         ExuFWoQQWVguwfK6Setzg71bcHygYk3Ae3UqdYMMnwQUG2mBdSp0cGUQ25UrACzl7q+r
         IRW0+u7TYHM1+HJUmbEpqJi89kkrKIgeZDHXSlTnk1KRUhAh7bYJe49CgK72LrE04lMp
         wuev06znz8qWqyDwMfg+ctiSkIuR/x++/OgIN5s09xwZgUcZoOf3EIRZxbrWM3mTExU+
         nU7w==
X-Forwarded-Encrypted: i=1; AL+hErHmBJi0BGIhV19nF86Wp+xIEf0aXuWqZjlfliSufibLDqLR1wO1T91QntHlt03WS+7lN2sNxWc5S15j@vger.kernel.org
X-Gm-Message-State: AB4q+uGZqYzCV8WiLKOCmK5Nv+/wYA1sDDg9Ybp2u2FbHrLlcryJjBYb
	DOpvubyL5+U/te7WA6+C0LbwGSt/VqU5+mVzMhLs+QAW04vPOej+0Ic9
X-Gm-Gg: AZFdTZcbjIHfjqEVCthfPBTDPuC9m7/ZqcJv1DiBAe0gANKPhGsXJPRCR8g5plz57QL
	Xp1+vvbWsdfeqpBiTX5/QNoK8vaOOL8Au0/4tNU2d2sPeo6LnjJjpCiRoIdR23CR3rxiiNJICIN
	oMes/HkyrXuHF0UoNx7MWQoGcwclE9kML4jAvJlBVL5YlBQFFN1N5BLBN5/SMIfJ0wVc6UMXc56
	oinyyhRQ4KKvsJvpcg3DeLaxVfsdMjGmfVHyG+kKgcAH6MBg9O74KdQ1xwMW1Wahcu8Zeoi+wJw
	ajsc+PItrxnFCIjI6VCotQZwJ4LQJxezBRxWm4G1x0W5TNMKxIeGqvP1IiRLXzl8wJ/yB700hWK
	61Q3SbjMhpBcdDnN6G9Z8ojTKmT5ypYp1Zp2tNxb8nxA2+qdc2FNtMRL08s0Tt58I1hanM0OhJv
	WVnmO/pgjcWI94zXMa33S8/GKjwbYTO7Tm1pEZd4FGa7E/l4G9tMonU0Ukj36qxE2nlgc7QtEri
	iK0u56odxsi/045h3TNZ07Y85kVrPB1adv0BNekRGMzjBiW1ZrHVJjIldDUD0sU2PkGzR0AR5n/
	RSkKxxUEdybsN9gZKUkUdgWE5IDQrb0rPWjHM2g0jIjOUt1t/qreKV5tY2KeGj9Z
X-Received: by 2002:a17:906:ae03:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55961dfeaamr235395166b.39.1796854074129;
        Wed, 09 Dec 2026 14:07:54 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:53 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:42 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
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

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  5 ++++
 arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi |  1 +
 4 files changed, 62 insertions(+)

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
index 8ad5d3947f59..4b7c31db0c4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &rmtfs_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &tz_mem;
@@ -585,6 +586,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;
diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
index b9cff60efe6f..8703dcd0021a 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &rmtfs_mem;
 

-- 
2.56.1

