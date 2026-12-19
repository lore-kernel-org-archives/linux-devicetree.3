Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719585;
	b=0tjhnzjXcCnwjC+kmYlpLPQJktNxHurafmrGHXBEy30TFi2IJy3AWjEwsEfcOd+a1ujl
	 XASytoQXK3khg4EvJU/O1K1SS3CJ5wvyUcjlBBATI1vBNAuzGa5mOEyVRZBg1dUPCPXUI
	 fciM81bTMWEHKXfJTbAmk9RqWwu81cZ8d/nZl5M5FzMLzGDT2G9xx+vL7LaeSYEFjgC5e
	 eN2IRVXxaKT8kG7atk9IhUtGLiGWqYcaUymLgpSuL/AH+uZBUpH+zbRQxHV0ympVYbWcE
	 p4aa4alzItDXjE0Y+h3NI5Q/qebVxxEovCjErLU4aKbW4ypgXlW25cL7R7uzCTV6dMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
	b=gH0n3tWy0gAeVzCaSQ5D6OiYTbYAoXuZGbRQ9neEimdYWWKK4pWi0WCKkrR64lD6rBiF
	 GGcdKcsxQaobCKBbTeWm913mWxdm2bO3Uafo0QEtjHF0/0XZuTiTdMurW/C0iaOrUj2nd
	 GAEj4ICNgPjBvxjxPFE0vDouNb+oA8Dd3oEhenwLA72IJMOD/2YjKG425H1t4dpwCMXvR
	 qJ2r+FHVloXcruvKV0vBYXDgPVHOalwtj1CLbP0eIu43g1Puh7UAsjWxRV0MGtQ9+YWrc
	 Ycc/YHKLDMKx7eZ18kM1Mk2ZySDPpSIV1V82CNDn9Ar6bl2LKreVUOnxP1aSJu7UnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ct21/9+i";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D00606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D00606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct21/9+i
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so5913320eec.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719584; x=1798324384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
        b=Ct21/9+iAsdOk0h75YxCskTMNtCFbCMs4WJKOX7njGOQ9E/JDaEPXkXMdxemV0teVD
         R32aX8NMTPUbHJlkFI718ONhHQjbesD5N0G0kKpmP3YFsgJfR0JqZcyfZtVvrjWvFzRj
         EVURWoZmnLFqclIN8/m88673KdwYaCPBJj/HuMnxA8MRF7D8ewIFlY6/XBA3TbHW06XK
         Gg1GcHFC9gbMNnB++8zv4t5bR/+HKQdzDJibzVFtZ1sBtauUV6ncQ18Vw2q0Sw4aKPZ6
         LPGRUyakOjMaCJMaQJ/mTSQ992Bm7maqinigXUutMzX+s30dxTNSaqkm8y68dtmzDgmZ
         gQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719584; x=1798324384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
        b=qVfg/7d7fxV9NdWWihWkH6Y68NGtx1dGpkKU1plMKpt/jL/II1u84ApaalKFmJt6F6
         uhJzrceZNwV/p+a6QJlCHut1GzOVNb4NIRfF6qtas5SCY+0NBScADO2hH0hOGFWAXgeg
         N7wMU5fak4gIsvY8f6Ra07r0/vp3sHFRiwXebTxMH3SESAnQ5t9sn/H8C17Qoo6Mlsqx
         tOzD8dxQeqQVGGooRSx5Xa9Ro6JVV+tatOHRd+cwHcilMCjQUK+1nFIk4vagQMCLHnOe
         LHXzU+fYlZsqAlQB5oITmrMIBcsrRHNxuA8nWoIn8duAckdhd2oMNIUT9maolK+Yn/OY
         T2Sw==
X-Forwarded-Encrypted: i=1; AL+hErFC9oFg+5920Pni2McDGPkJnvDa/4XkIYtWvGl69QOavCWjhpIX/WnKzp2+Vgp1ip9wHyNS6wIW0b9e@vger.kernel.org
X-Gm-Message-State: AB4q+uHHgjT+Etv2wzijxVJzmCmzqSCvUqpY3ZOSvDT529R0dU8vdrLm
	L/Kod4lGeH1nE8Xm5KuGi/rL9RFpMSxWNF6ucagJdHfmKGbwqYQNNNWl
X-Gm-Gg: AZFdTZeiMWaNXtqK0npbQ9Usm/orVAqb2cPHffjeAwgNJJgPDg/1cWUJqmy64IwQK49
	SlaC53tfdc3MNxy4xfCA/2RWcfzqKFeT+sSMGGhLoTYmszMa3QkRb33RG3SfQrcA64A5Uf+ibaF
	JUZ7CVjHS2eZOLUbMfDVf3mCckC3yHN3D4j1DkVksjCUN1Pm1IFp8wTquSrBE/JETDFxvJmzET+
	8cHLX6gtSflSMFEjlTemC0+j2tH52VrOh+bD3bkH0lSpiwMBsNcHRMcRuKyXnsSToclWmSb1x86
	WjrRHxpDKGX+85SnUVcyzOAYQXzhrlJVBJBb6WR5Rgu4m+qvaUOuNe1/yFtxcVsyr3aFEsYm6kj
	0bDsT9VFtyso4yVMTviNepc6HIwPL6GOiNtqtoGz4TIuGpJ8S92L8ns64Q9BiiwU0RtnAvGyuNd
	DLTMoKN1DepHVYo9LiTpsmiUXDCQzHe4ZjRIpItdPfy+mI7Gs3d0Qj0P/I3e9dXp7cFGAmP6vcK
	46mCMCu+23+IuVewSleEi6/KrqmSVBN3OQwsvT7aDW+cU7OcQPJP8uFyY1fcpzXLffpbDEpkkhI
	RooymGdY/oORNeIwg6i9lNODqjCr7K2hYLcrnCMGZivl2ReUZRa5eZ7Y8Ps85tl5UQtJ9N4=
X-Received: by 2002:a05:7300:220a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38a9a33f097mr4517809eec.5.1797719583757;
        Sat, 19 Dec 2026 14:33:03 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:33:03 -0800 (PST)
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
Subject: [PATCH 2/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable the GPU
Date: Sun, 20 Dec 2026 07:32:34 +0900
Message-ID: <20261219223238.1640076-3-isenasakujp@gmail.com>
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

Enable the Adreno 740 and point its zap shader at the image shipped
with the Xperia 1 V. Use the Sony/yodo firmware directory already used
by the DSPs on this board.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 .../boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index 78e7cc390..37747a72b 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -469,6 +469,14 @@ &gpi_dma2 {
 	status = "okay";
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/sm8550/Sony/yodo/a740_zap.mbn";
+};
+
 &i2c_hub_2 {
 	clock-frequency = <400000>;
 	status = "okay";
