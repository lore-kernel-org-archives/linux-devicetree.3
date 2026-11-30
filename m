Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062776;
	b=iUKQ8X6wB34Ox1MBfnF+abeoSj9WUXmrvT07czC0LPKzohgU5J7oy5DRAlt5IQDAaY4m
	 YZNhBU+sN+ku+9tO53wVqSPAVmlxu1ZGNvfDkmlEEH2M/0+COYTWGMTzKS8Zt9ljc9nG+
	 HQubLz1B+j+0otu1kwkM5wa8FtRoNshk+xJGyFzjrg38MPsgFH31HFfueaA4Q5ft63mpq
	 bT9+laqxT0kxBGb0YBpXnpWalnfuMtHu+apLNKhyxQcIQC2Qir1gy7Mjb1LRc8bNQgEI6
	 lJgpZusWMSzngFqKEcJJhPh7y7OAlU9NzuC3DVpj9p4Q7e/Mkmls0KaBP7CmwgInmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GcudMCGpNAdCcZx+6sAoTet5ZinDgtJI33R6ZgIQi48=;
	b=pTJwZDmiMIUzhyUFBYMN17NJcDXc9RlZMgJP590arySz3Cx85Fzfb2+h1j1aaSERhgtz
	 zxoME6wVfW3dAND+UwyAQCuRzNytl1K10cs77E4XKVax35GgwsmQbWQ1Cat5R0tii9oNQ
	 c+APU21JAs1a6VKFVyzm2yCE+QPiuiDVBuvbkb1PdMePRValz9n9CRneKjgdK0AnT0muO
	 CCzBliogwPS7yVl2qsVT4A2CU4JylTfiE/1rZWWk+dHkywvugfOArqovoh+f3jwar5Owk
	 BwJgr65k+ObEJraNKkw1LnTGOXkmK8mtMCb8BE69xnd0LzqUp4fR1xgXO0yRo2kj8KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=VKYY46Z5;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F84606A696
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F84606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=VKYY46Z5
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 33EFB3F9D5
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062769;
	bh=GcudMCGpNAdCcZx+6sAoTet5ZinDgtJI33R6ZgIQi48=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=VKYY46Z5mugFU3MqHdT6+DOTWRgf/DQi94d7RjlZ2C3G0VFqSwJLQUXCJKHKMbaQt
	 I81pMAWQ2Km/BaY8qJU1N5BfGRtBLsdK30X2dPo0iGGdq4gZDNvrYkWJ45u8zmGOMJ
	 fjhTLMGZvyiYNfV7wZEWgZcNpMQ6HD58n7sOK6WHbfyMNZ7XllLKbF9gx1dtJaMwI7
	 5ylRwpZpnZ7IATMFib2XKT+jReDdMeedE4DkDu4N9UNoRfjO4l5jd/pZXCqdwb524G
	 HJPAIQ6KNBDKcqAuyB1KznOoFFcR3Z4dfpswDbovbwuXVJ9nLPFpXKaqsJqZjQSdve
	 ajsI8jvYH8PmbaywiqINH2PFJyRo0BTbIPMDEzOqrTjQzAnTOOng13f/qpq2oT1klm
	 PgAPot5GHPE8TxNRFws+Tbw1lrWSiHBurA4Gs1Qcg4OKUuZyA03Xx9vRMgUC9C8AxD
	 Frnruq808cK+N94jYcR6TwA92EFZkpNZ5rAAJzxOeXkhT6Qj8vaE6azSuExO7JC/F9
	 cA4apNxyzDlJRiNkmAIawdD7RXNm50TjpUTfjJqJNW7J8ep7rruKCRvT18aqNDLqqw
	 OaYABk8ppMXPuqLw0kJ1lpFgN6Nkf4fgtrOG6g0L0osv94tIw34SpG8DalK/pJ89Qt
	 bxtLFILDuVVSX5CmfJleq0HU=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso78624465e9.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:19:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062769; x=1796667569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcudMCGpNAdCcZx+6sAoTet5ZinDgtJI33R6ZgIQi48=;
        b=Ill+TPSol/mtoNvw6eFDU6Gw+vuijrX1rkMwBdYdmBcRHmUZiAg9Oa+7F1YSnlN0Yl
         WcDzDgzYD9DzT8kcP8sBE6TZtgV8Df0sMSwxRaXr8hGAvfbD6FWr5tAWqzsLbBiPxwxy
         2pHHNiw11+1vm86ckyxyCJRIvr3MGMQVE6zKpyKbeEJ+i/bsDx3yxU4F+dtYeFZdDbNM
         op/W6YIBMv+3qbFV/dAzkQw87UsUncGKO1mkSxRgKRI1SE1KLBIaHZQpZvAAkWssh9fz
         T2FS1x5WoKMptSMjbzbfPDHYB54bTDbVZfuycL9JZ8tZfXem+hYt2sXr2sdSayPRfrys
         QRjA==
X-Forwarded-Encrypted: i=1; AL+hErHbb+O9FuzMOiFiaJuHMyXCuy0WEj/tT1epUynWTNm7qp6UVhbztia9ZTCuWJW1SdMIARGvvLT5uPu1@vger.kernel.org
X-Gm-Message-State: APuU4Z/khrB+4aBCUqUNlbx/wtP94BUyL5YjbxSxkVpCaIPtWRumIyvA
	cDX79D+aMK7Dsrd+zm5oRUs7gv7h+5OxYnMZSupV4EsNQXSV21xHTksJDGATn4bCM2b+Sw/TxEP
	otBEQq0mgJL23y+PODEc2GLm5joqH0iOf9GztEZLvajF3E8WJcIJHCgqhmaGmRIp0WVyEO8TmTq
	87YKw=
X-Gm-Gg: AZFdTZePikn6O5hwLbINGmJtCKHqbMZyy890kdSehAO4kCaVClC91LA5CgjEe4LNPTY
	RYaCXbJFtAspcz0XZt2hhg0KBLmhggT0i1GU4Y4IYEKngkoVX3b/xX8nSyEJoeKXgdrJt+NbVHi
	pfhV4ui+BjGI+ycuSsrWVjyD3DlUN04EdTHg72Qjul3JMPMziyTFjr1Qvrol5VQJn16XjJLWIvs
	UzO1xDxfAQrOq3mvwMhI6krv3N2JcZnsO4P8tybjDbpAAnl6Zr33DFGaGI1QlFDIUkOV0KnCFnb
	960UgE4CU5LBNC8fywyGMFeKqQYA2etRoPUez0UzJ7C5JMJr7e5rFO453/cQiKIZa7bxPKKuojU
	2vhPQU4y116AYKJxCWHDp3UR0LWgh5TkhhxIasxy2zp329cuVcwav6ZYRTEo593GmMq35RHAPaX
	/wGOBNYDReFfiu+WjPiNV7y7fh
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr694339405e9.15.1796062768886;
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr694338995e9.15.1796062768593;
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:14 +0100
Subject: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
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
Message-Id: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1778;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=eMC4X4w2SJtftTV78tY97h1nremBNMhhmzOHiofqQFI=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4q9BZyDjMVmQYs5hSrGlno+1ZsUlatxrqMZ
 i5+1Fa8w0uJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KgAKCRATSY8DLM/p
 2pixD/4hd8tjG1/Eso1gS0XV/5hpxlcWheYHzVEprctHovYutLa1X/0sTUVOX4AjJ1QPRFXGWZg
 5Y7vhYgeZPvK40qJILBdmyfLyOxCWmM9AycJlKXNvN8NMSNh8fSxJDgq5D01NqrX3Cvu1lisxEE
 Pz1/wDruE6wr5uCKGNAbX1RKEPOUP2ycwNOq82EN/PJi85Si9ChPFvI2EM80KOfYA5/dWhvj3HP
 VJMXfWXBVf1qJt9iEL8wKsa0lB/H7RVauNvYu2DsyIWEQTR8w35lFJYYXr+54JcplnR+kjEGKu/
 qZ7pdnWykrv5hoIom4JcSTxkyT2Djlo++CGJ4XdTW7SrVKlLQU/Fb7ppGfTAEJhNB2wgqFCa8+q
 6re1Y710cfI3A81/i8cL7u9/fm4lCDc5cFUyUI7NzQiHfKO1Jh/gExsrWaZGlKKVnVdwLScGlgb
 RUhMIkrI6vpU84R9YcF6Q/d66o4JxcrBNEmw69EvVObpxMH+hMbBXsDALD+JawGQjuKYd1zXTfr
 obIKfc+nKsnWNU3nU8f6US8yYZVp5tEoOm8/+lyx/KMEbQwPQCcbXOMf9OiorWcGk6C7XarJ5El
 LioS4hvJlt3cYRRUTtZ2p6LkVeiNYQvj7bb0DD7tscq+JzWzZ4BfW3lgxUKYCyTQLQSNIXX33Tw
 fqz0n/YcDhL4r8Q==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is also available with a Kalambo
(X2P42100) SoC and an LCD panel. Add a new device tree variant
reusing the shared x2-hp-elitebook-x-g2q.dtsi.
This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 arch/arm64/boot/dts/qcom/Makefile                          |  1 +
 .../arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 080c348509408..11ffe19a02167 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -65,6 +65,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-hp-elitebook-x-g2q-lcd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
 lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
diff --git a/arch/arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts b/arch/arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts
new file mode 100644
index 0000000000000..3cc640dbfe992
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/dts-v1/;
+
+#include "kalambo.dtsi"
+#include "x2-hp-elitebook-x-g2q.dtsi"
+
+/ {
+	model = "HP EliteBook X G2q 14 AI (Kalambo LCD)";
+	compatible = "hp,kalambo-elitebook-x-g2q-lcd", "hp,elitebook-x-g2q", "qcom,kalambo";
+};
+
+&panel {
+	compatible = "edp-panel";
+};

-- 
2.55.0

