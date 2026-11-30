Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062769;
	b=Alx1wt3UwG7wKSEVwL9NTA+w0X4HY3ShLRb5OGxAwARWC4FVCjrufy1HT6pCu4+EMuqw
	 ffLzFS0PIXmH4BMYeK+Xy8eRXwnuDIZwBdPPq5UcLCE8YAx+IHKrH3Z0Bo+8pIc4VD1qq
	 dUEGNKa2Hty4PGu0QaAWOVtsoZhlKH9Ri3lBob0UHvfen2ylZX4OVbqvbiMr6rzOznnrp
	 V9gloP8lzB8iz9eF3RkGvy7tDcLYHeB/GYDKu1CMAM+ocZMWJ693PhXXbYkDwqhiojkY0
	 3Y9QblW8RTDI5lW0l5qEuYANbZKytI+zY2cvmhprILehvg1V4ioNXIf/9FByVPqpdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=STHszbLFjQZjD+WHr+gVHIm6TZI/JiUUAnSu+PJX+Vs=;
	b=zUoPYPk3KuSFlaNnRssSQ64ordOCg11/a+1XT/v3moowtErHJm5eIi5WbbKDx0I92saa
	 TldHV/HV/8d6Wg2/scp5xSN94Vb73XO4+s7fT9+FxqsjovXDu0rlOJYVSzBbNcMCKTuMK
	 nQPrzus4XbsRwrMuabE+DPLc9Y1iAC0TCc/wDjRC1MfHnvy8TUvQIA5Ul+zmVN8UrXDdB
	 o6LM6MWLiy5OLMWzll0tDLbKyfJ66+0q0AtX8FbfAyjf90/LXVByqqISUbTDxZbhAAQPc
	 mGtafe8fte4N95qiDoBHwFPbaRPSg42LWdtSP2TOK+8NZ6enG3PY/5xAOcJJMXUCseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RQ3LJhNL;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3976A606A338
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3976A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RQ3LJhNL
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 627433F675
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062767;
	bh=STHszbLFjQZjD+WHr+gVHIm6TZI/JiUUAnSu+PJX+Vs=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=RQ3LJhNLO/yOy0Dr/cniRVnCZQxDS5l0Cw2UdOkZFzaaPV/YyaZpJrfP30wOlj5vN
	 eOBIeX+0m++6nRBGuQxCec4dOgpTH95NysBnim1vc/8/93HqSQUpQvOubdhk3qGHeR
	 Db9N85+4oVh9KITdMbynkJPNjM9s1k0OIb+UWrP3jtSakSXMv7C/sZNCeKZgiTLnQg
	 z/lBjPCKRDBoXWN4ToF/jOhMP0IU8yTqYm3HxuozA4KaSWZ/EgmqeW1lJPAwQJ35It
	 hRYcOIHP+Kkm5ZM+988L8+Xfx7Bx4puP4tANiWEb0rzXhKWJ7lz17Lr2Al2pqbU1RO
	 D0gKAM9ebxXRLCkfNzoPKJAIE6XklMGsp/NOrxdlDOWgJRYacHI4pd+XAtx4uP4pBc
	 OCH2aGj2xhk2s94rJ8uaeL6h4T+/naNv33tTvYF+TnC4HbRMCbWH5J7VH2BYrIEhS9
	 1DOrYTm3oqelWuFa1FTK4wIWmK6g3rmwy1JUM3kFLRZ6hPKafcdmeYTVbT4Iw3Yunu
	 MiJQ+TzJT1Uln3gCBYQ3HVE2umKDSZNA1r3Dum9WPFlaWEkYWvs9ogaIVTnNWzy/nx
	 luRZLjUAZeXqsuqbfyU5VjyNUwtpGr8nbITN0/COLQNL06M4m4GrCejVi/Gka65ZrY
	 gaah8VAG2xJyXLwkKeLRzclY=
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4915ba023d4so6990568f8f.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:19:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062767; x=1796667567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STHszbLFjQZjD+WHr+gVHIm6TZI/JiUUAnSu+PJX+Vs=;
        b=PUYmQ5ZGtcVTTnJY0PSLXzmRj+q+5Ok/QY/LySXgdRg6xUN1rNjvLL9uwsc4khc0Pf
         juzqzOkAyDN6GyOYenoR6WN1CbG7ImiCGiar0VoUEi5/63qO/mrHqHEirP06w04hzeGt
         8D6QNfQouK2bF6cmBknxT0aAyPACPN6S+WC/LbqMSItbslD/laJozO1jl46M38mCSfaX
         BSsttPZDF59KGz6UOSZuVUK7fEP5wB7wUT/wCCyfb6hNavSEf8z4fhGdJr/DUTaK85od
         KWvqpFcAkga8BT8XEjngZw9q8t+b46U+UPQKvwGQATncruwdA6mh/QV2umPPtAZGK9ES
         okNg==
X-Forwarded-Encrypted: i=1; AL+hErFErBzwBsJS0Rknpa1TCCQXDMoc+JWJEksPtEGB/plM8dK+c9ETNsPJZZp2DQoM4bKaAXJ4Qs9nDsje@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y4ZJL5NdZmIvPEx43G3uhkNlEcvuQiHEArNJLQ7aY0jaQ4hBN
	mepv0d2cWJDHfSQXuBa71PRQUm2cszAnUP9+J7GS8xvehJXw9OOIqu9UOGJIq4fl98+hpxTndQJ
	J+7JVgpfr36QiQCQFRnJdJTeKVQN/bAM4KNUFws4GkbHVKUmV2eQCOcdn/TaCw/QQD6Vi/eDIT6
	ltcvw=
X-Gm-Gg: AZFdTZfaUVFcdNxZWZjThic9Pfi3youJH2oML4rh0cEaMBMDYz+1ikkPx/UnvDwhXfN
	HdsMWHvrWFR8FudR+5sTcv12ErrpozgJeO4NQjLBx+haJM6AvQGBs2/LloEv1+QnJjLQNA4OQiy
	zJaqbVfO7AmxUV0jf7u3ykvCdOlzcV92ZBPE0Cyj6+ZJXYMcx7NX7jOjiKQHfWcXfl3+bJLUaVG
	SCn+XoDaOrTTgqRgIi7e6VX4uz/rSneQ7Z91dTMjqFiLCM/HsZyk8sDFpm3rLRScku08mp1vKJL
	j2DFqynItVSc8CFk4f1w6UljaoD48ihhONZI/vv+ZHHj31e6LmH+YB+iRFB4JEV4lbUWCrBrn7s
	OgsZYCHSJ/k7BcRPFHfnvF6+AuiNoOMrFexZq1uvJ6L35c2kuIu/JfRlxdtZ35zle58GE92Ksb6
	rcHQgretSbV3MtpL+kXXtKDApN
X-Received: by 2002:a05:6000:4704:b0:4a8:5a5b:3b7d with SMTP id ffacd0b85a97d-4abb5eacf4fmr70140944f8f.56.1796062767091;
        Mon, 30 Nov 2026 10:19:27 -0800 (PST)
X-Received: by 2002:a05:6000:4704:b0:4a8:5a5b:3b7d with SMTP id ffacd0b85a97d-4abb5eacf4fmr70140906f8f.56.1796062766777;
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:12 +0100
Subject: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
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
Message-Id: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1988;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=WI4bK9hSf/5r2v9c5I8vtQQQfcFduQpwCZKPA0updQI=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4pFv4wXXGJTV8b51Sw0k/6l4yyQ09zZTHus
 qYCQbu2zxSJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KQAKCRATSY8DLM/p
 2nIiD/9dwq63YH6INmq3Uju5GGWBGcmvcXQQHHvj0/Hh1+l7etcBJPlyuF6kqOWfGaa+CgZ9quE
 GAiq4nC/Z4afQz0e7oMBmYf936PiZurQZl5a9vZUQR2IXqm1yyVf6sUOcBSg1acwUQSLaEFuCA9
 622fqGNPgea17oh8OkgPN1P8LIA/ibWTXOQTbSvG58Lj3q/mXwPrO6eqCdEe02RS5CjlQ1RChOP
 24/xfKIE+8Bh9kRnEzudpUnjxoTDH6bLEZuiAHKnuKxql1ChpsdFn2eVPRJlS5/aDox4BEXn+YM
 6VMKTQTrtgORgqxzdYqGHc0gRuuFQ8QD0WYD6sEV3MebJZ486x51oTlDyXPSSx2MLgDILvUx4pa
 VbctbFG3S3+/L5ZjGUDarztwtEPw6nxX6mNDjkqY4PZgLPZw6GWKPM0EsBLRtN5z521Apdw4HTE
 6qJVxOMKU8eK7ZEYOdSSM0KC7aQflbqHPmI/AL5JwoLtXMHgFTtIPGec75kXpIFCz+DOfSnZoiO
 SgRrp77lf+oqzXv9xD5LY7pLYokhxPrN3upoecHHJjl12rkJPf0YGr7HhNBw+MdhD+2+PhYxCjP
 t7elqsGqQXL7NGfCS3PAUMTxxQ0GruonAyJMZvjZsiJzwlutqDLZYw5gI7uAzZnqCvK0k1HFYnJ
 n9zHEDttapVcZ2Q==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

Update the compatible and model to include panel type and rename the device
tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
compatible.

No other functional change.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 arch/arm64/boot/dts/qcom/Makefile                                     | 2 +-
 ...ymur-hp-elitebook-x-g2q.dts => glymur-hp-elitebook-x-g2q-oled.dts} | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d0..080c348509408 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -22,7 +22,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-zenbook-a14-ux3407na.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-zenbook-a16-ux3607oa.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-crd.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-elitebook-x-g2q.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-elitebook-x-g2q-oled.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts
similarity index 59%
rename from arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
rename to arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts
index 5a55b64e70948..c770f6354660b 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts
@@ -8,6 +8,6 @@
 #include "x2-hp-elitebook-x-g2q.dtsi"
 
 / {
-	model = "HP EliteBook X G2q 14 AI";
-	compatible = "hp,elitebook-x-g2q", "qcom,glymur";
+	model = "HP EliteBook X G2q 14 AI (Glymur OLED)";
+	compatible = "hp,glymur-elitebook-x-g2q-oled", "hp,elitebook-x-g2q", "qcom,glymur";
 };

-- 
2.55.0

