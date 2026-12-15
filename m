Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=y+ba4mb2XSSJzxYUX94LZZCUKkZVVWjOe21oCByaM7gI7MAgLQxe/NnrCUbGDXupm19L
	 7JyRL9Iz8Dh6rH5Vmu/1X+CamFuXr8umffJCYjvWX+18/1txkHaOb+3e2kTQ+Oh3DnwCd
	 0tde9fuuBSHUbJczBsS3G/S+ybcUW5G+4pe1Yx4lpTHCApR99ApFB81+fx9UKNoqIw5Hp
	 bGHsu1WOl+yqXwZNtK5VAnQF7uoPoJVq37Y2u/wLUxTBhjUKAI0J2S1FRFVSseOWEE5rL
	 iNQC38rqJkdGy4C3NpYnsVaIi/mLCi7CwYSECDbe9nCXcpG5cmuC79zfOmG6DVZyoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=;
	b=EHnDG9Oy51M1m43+NaShxsWq19S7ID3X4bRs+hX5ZVqP0Cs+yNlVGWPjHZxjsUAnFl/u
	 SznngyOM8k7Lx2LV1cVkJlVx4SpNyXgBBxh7mtp4EYun7yqqIhRuOBIu/m93mSZb1Z0gG
	 X13C6S1qZ+56Mb1qMhbgtdGYP3qMAz6OWXhTTCmNi8A3LyL4dRwVvhV5LcrnfR1OjfsHe
	 tQ7o39+Xxf+1dLFFd7sMBlmn1H4xrlpgnH1A3JYuyun0W6JbmwBZWSx9jW9w0CzSjCTB/
	 NlPgrBCsvMMWXKEYjG6O1rdknL6yyJmQINGVbJhjxVT069kh74OYfiFPYAV7Xhwn4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70900606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70900606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so869530f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:40:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=;
        b=0zIt5/ol0uiqHkZTQDXdQ5JXg3z1cBuIPr6Yvh6ZZkeYzHnum/QPMVMFiJBfRMlav+
         rS+2HpH+Ps2957f2nr0DUOzF4xZY6GcEdNGSG+tSpPOfaZ/0NlqXACyJd7SDEGem+HOM
         D/duyo6mWyUZx28vS5PLfyUFfij4dZLOu9tsFSMpI4Vz1NFLErdMoGwhVL1f18T4XW3a
         NdkVvnFRNDMcz256VCASJKsGD8HkKreUmiiqB0lZ//FjguUFlaGuAmn8+iMZXcnCdZJV
         ecm4Bpybd4LeJn4+pF+S25ytJrSxJhb0JHpfILLLHDXhZhctBI24vmM/k7NPEVj0BMOg
         vSuQ==
X-Forwarded-Encrypted: i=1; AL+hErEslMpM22dva8HkyEHDaYKSur0k7EtyuwwS7OUyBnfKl72pov1poWo/9Zur+qLrYrpn3qWua6sfOWNg@vger.kernel.org
X-Gm-Message-State: AB4q+uE3ycYznwu8Riu5DtMuQxggjhQ6db3Y2rkVowggnWufHpN+ILn9
	twOjf6D4ABOl4XlSAhHW0JDyS4GnghoMRpb6u0oZq/d7coragX51Mwdi
X-Gm-Gg: AZFdTZcL/64rO7aRANaXBChbYMhbc80GGzHvLSxdEffRgcc9StP2crOJy5YUIxqnegE
	ZBBA9RMjSqrNjkCqwPFNd7eTEbhqInNdnf3DdRDy1gTgOsQ1tDdIeFD+XsE1pn5ziAE2ST7srK+
	Ro6oQ4/qbKQ9VsNWQAfll/QuDPetQLTrPtrge0YLu3bzt+g7PssegSVvofN0RsIVWuBAelhNP3C
	yMGWUk2FkzepGCnAHPAl4mtQtGOLvSjFEbrLPcBvRlaENqXxF4dVUERPfvfWz/Exuw2vxjoflAE
	i/V5luvU7Uyj3dGfBkIFo8Ik/64WseJKuvaS4eal9VpDwN3r5/X4EfV0sOhUKc3s/GVK2s/pYnt
	j3S9JSL/QYWTDJ2Lcwmk8f71AuaEWd+yMNqKpvC40XMP6nrnJFOPcaCVVDaCSV6zXfu8fK6QKma
	t8EP8LydIH2F7jjsEnHwC2828M1j07TjmBNsVjlXZxjvcOE9Q/PkPcu9lzqz5P6wUYbV3ZekqOp
	pexSIZfAgVaSrC1HHlA7ftVuo9+basvWEFSMPqISsdCNl933+T85oJg/cvynjzEfWMb/gmXR/L3
	iFeR3OS/8icbXvM5tsQRiTpxSDtCyAPRTpVLsWCnu2LNlGGXTzps1aofi3kHE1kGEw688dF9U9/
	OiTrY4u7gUcQ/5kRxu7mTE1ea
X-Received: by 2002:a05:6000:41d3:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4ea801f2845mr566282f8f.57.1797374437927;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 1/5] arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
Date: Tue, 15 Dec 2026 22:40:27 +0000
Message-ID: <20261215224031.292008-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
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

The eMMC reset pin is wired to GPIOB_9 through a 0 ohm resistor, but
the device tree does not mention it, so Linux never resets the chip. It
takes the card in whatever state the bootloader or the previous kernel
left it in, which is what a warm reboot or a crashed kernel hands over.

Every other Amlogic board with an eMMC describes this line through
mmc-pwrseq-emmc, which pulses it before the card is initialised. Do the
same here.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..124692c6914c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -53,6 +53,11 @@ dc_in: regulator-dc-in {
 		regulator-always-on;
 	};
 
+	emmc_pwrseq: emmc-pwrseq {
+		compatible = "mmc-pwrseq-emmc";
+		reset-gpios = <&gpio GPIOB_9 GPIO_ACTIVE_LOW>;
+	};
+
 	pwm-leds {
 		compatible = "pwm-leds";
 
@@ -463,6 +468,7 @@ &sd_emmc_c {
 	no-sdio;
 	no-sd;
 
+	mmc-pwrseq = <&emmc_pwrseq>;
 	power-domains = <&pwrc PWRC_T7_EMMC_ID>;
 
 	vmmc-supply = <&vddio_3v3>;
-- 
2.56.1

