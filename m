Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462545;
	b=WjCmo76UsF9eJ5ZwnXRN8bnqUtfowJZGLk5fugHTzR4uT6hlk8tSw591Jx17kdNVMDE1
	 6sIa75Wn+uskyU+32LLYWYJadiPzWEMHdc0Z+54iuoPcJcUf/bWcjVkyklPIBVtjQ/7ys
	 +i2UR/909WHH9bbCeNkCpSnavZEfelUoncvYFZkuU8YertFNk6fkCvyphEXHap5Z947Hk
	 OawlR35K8TE3lgVxAJlhgPPVxBZgmrgF2k7KvhN91yxopyse96kZBQ3y9VKs8SZ6XjVhM
	 8dfX7DnSaprhgDye7ebCjg0ciLTb+GKxfdaM2esJQu/VzO+KXad3jS+D3097fyDd3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
	b=fh6/INLeu1f/aF7u/WHD5/UIlp8fiLIVESGv++l7lWiUo5a0S1/EYZys3SrVIbBrPhpl
	 J/JBGK6yNR8YXBoy59rGbwAas7zpgZLrYc3+tSSrECDpmXZl/KFrdIriWVqLI3fpPsSrQ
	 UX4nBcSUXqnJfCNL3utUReyCPt6kT5DwKo++v9awwiR+UUzXFf7BOGC/UuPfRARl3T4J0
	 8PkTeDrm4lpXi4hETk2hPoQx9d9nlpIoUHEZYSWIJYNkMJpkC1hj4TtdXQgpW0sPxW8Is
	 uE0oid9zLoQ/MmL81hH2S18Q/au/XN6m7nLvyDVv0WKUQzgKucUnvH312Uaj5O93gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E48606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3344690f8f.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462543; x=1799067343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=FwtZQQhTbVNi2BQImDyIDnFa2R17lJeSbXLupoS5yToZ/Nv4fXNrbytzhEEQloLXIm
         h7EIQSlLXyixQizqlsvgUJmPPsO+xqZj1Fpm5Px7cMTQMrVlOp8OIanB2MyfjoO/iy0q
         VL/CIbNU6yJB4Vkve/6Mzd/Iu3WYLeqZMMMRUXI5m7pslBTqFU50IpkYMGo8jkJmOwaO
         YtQcilZhlcvH7NbjxThLvxwvBWciehJWq6wP3AzoyEWmRNszj0g2y5KTNaEcL3UW6is6
         Hv0VeFH3xRqkmZoiU5+S6CYfLTduvjAWmimKzYKmaSwMqJKtRrDzpK6HEANY5WWDvtZz
         Je2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462543; x=1799067343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=uHnjWWRuYpJdkOFTZgHiKrToxI18Rc44swLBijiYfR5azla4YGVT1Kazv04jPOUS2b
         u7YzsBp6iY0MWdp5TDJDQMcm5rsR1tf+hIGpZWQJOXAO4H3e6oKy8aVEiLHuRiBaWT3h
         MQCExF/+FIKoSmW+plgy5nBv6yft13yAuRqTCRhvZL3tVRuMzyRA+HZEb/jRdNikerjR
         ssK+r14VNWK1r1MN6DreAC7iWWp7maTjfI1Nno0RVPbhVqV+fuYnUaOWf2Htyi5vMn6U
         pdHAvc3Bofj3civTJ80xRw0ZIA4oEAhxFUXAX895A5eRlCEa0xWQBvzlw/vHjxzqqcZn
         aViA==
X-Forwarded-Encrypted: i=1; AL+hErH/UkMQ7RUG1BLpdyWgHKxBG0C07jHZMdif7Ny1jJDcCLThvaIFPGyCNTL7EWTu8mxbFdgJw8zQZal6@vger.kernel.org
X-Gm-Message-State: AB4q+uE68yXdafaGf0nKFcnvjNWcI0va+mMY7XB+HtqAMW/1LYTgzs07
	GUdty38y73ViFPW7AhPe1I6JMP/eALKRo6Frmy0InMEnH+Q4xGFaISmp
X-Gm-Gg: AZFdTZeX3LqZpBZ34ovqXEa5PsJQBJcY/HyOW0b0NBuALARqzDY7SkOafvVSiHtkhtZ
	4IRLuZzae1y4+Xp2WokHxQrRxf4tAdQX5S8YurcWbW+buFlrKXZpLSzQ/sDo5B9xGHMlw981hie
	SE/TtZ2ia9oMZ22K+ZwE6gNxDyVPctWH37Tmw40lnNTCEfSkHyvEQqe/AmDAkRb6zigI08HmqPn
	nXBa01+I/Tu69UdhCzWOstnMnwFpGY3De3ksD5Wdo20UULFv9sD8e9BxvNykzQwhynLM+rs5BGq
	vM3boogtiqn+wkPP23/csnA1CXwmce+/AwHV4KEA6rWyz/AWqS6/tFp/QyWETf+sW3HooxYWBje
	XboRxWfhhgFTBgKuL/96L+jK2Uhuc0BI4UB/f51cjSqyW+M8IJTZl5nyodUjdPxfpgJD3W0pNva
	03/ACurjvyvTFhzSeqPCqyTaMXX08irMcn2LhR6iuIGlzszSqNGnmcQ8/EHlvvDIhAg2CJhHoqq
	Qf7uitl3QzgdZ0CLMWyuopkKcFRXgNCjOrSdqKZlK4JplGckqpAED3auG8J/v5hLNkaRBpNeM/F
	i7S/DxZrXXShAdA4l5nfl4s6lq5a5/3qVQVYibGGK9KW4bFl+Rk5BvEL5rR9WSsTo5uvLHwcV/d
	DqmOQW3m1/QcQQhVSVVJrdoxzJm9bjRhV6zkgiI/eJAoaxGkcR+IxrLXitI9Ck2aFqlF+sGX30I
	zSvlifUhAl2jGZk4a/0Cz7RX6LIi6cxSzTI88unw2c6xOmaARpCnpR1ok=
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr296584855e9.17.1798462543110;
        Mon, 28 Dec 2026 04:55:43 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:42 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v5 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Mon, 28 Dec 2026 13:53:56 +0100
Message-ID: <20261228125528.482525-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v4 https://lore.kernel.org/r/20261224164554.970498-6-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-6-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-5-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.98.0

