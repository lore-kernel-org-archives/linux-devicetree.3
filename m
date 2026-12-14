Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269251;
	b=kiVkP0AB97vCq6rCJy9PkcoNqr/66k+y+RJ8mYO3c9j0Ng82qX2h+lHAbPZLx29arY+x
	 CsJVETSylR2YsCua8jg3+JM4FsYx7A/poQsPU79/d5uCss/vLO857/AJ8d5aC4hpK4UFn
	 ZdU1bB31JjmjjBpoApZcNngwS4Bs3zszEZfaUefh7/bfaT8Fc3LuZXX1Mv98B/JJYk4BY
	 gHgvLEJo3qXKhOC2VhzCvb7i0NiVdav9HKdxV+ZWImblHHXTh3+YZtFI68WOZpjg1uJ/1
	 ryqWiGYr+4UQ1lPRGLC8jMcMFHkvz3u2M/uVyns+X136Ao2lgMPaZSBz4OqAO9z9KzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
	b=F54vQVcfMOQR9VsVMUrBa2/A6j4hWt2b9Nq2ahve7N32vojfsJS+kPS30cN+6kU6hchb
	 qvatiLy1QRIIlw+EbVhUOjHd+5x2bfgHN/yT7PloqC82piaGBZRWD1RHRw7AKKeynwJNX
	 EzJ4pxl8Qj2X/oUlBs2GlQkL1H2i0eMszQmtCi7acfp8eslSnWcqu5osuvf27Vl/X7uDG
	 BNXybtHkD+uN3yT7xRyo6mDhp9CqPmYH9HjM4LlBi4XWWOnUGN6rzRsgtblLRYzbYmVEK
	 ZIXEoSlpUSmuBEdL/E0JT8wa4otfZTM5VSXAML3/TJlDT4q9dtLuaD2z2Cmhe7+kDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7jbvD2x;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC548606A33C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC548606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7jbvD2x
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c554563b826so51192766b.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269249; x=1797874049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
        b=z7jbvD2x8vPgmeh5oeQ3fRAFGfFNtVBJIRwqexPmy2EVlMacG+p5Xxa5UCeGgHks7j
         +qrRVkhEsJoBC+KrBOqbAf7rb2aZRKZ8TbzC2kINCxXc7acL6EIxff+TxcDwEuGfU+9r
         34CSUCkD4ISd/RRa5I8plLZyGhsz8Wt9LoWEZkB7Zm/8lub1sAl+JyF0AEAhu85CQUll
         WOo/TdCuF9qy51Cf+ZtXcRMyd4yjMlu2nRxGsmzBq5g3PLsuAL5KOC2H8hGHrRXnOf4O
         QUDwDc1MeBZGOexHtxCRA70n/dU+sqouj+K/4imGYYGQuOo4bgwdsGozW5jPZGOU2kNW
         uDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269249; x=1797874049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
        b=Od4YnPh0dEuDQwUA4UJei/C7ncLbxvmGMOaIvN7D6mKDBFrM+7Bdw/p+U1APnguvXn
         iJBjBjt06Dw5aIVqQWtsMDBJuef3z+yVaG6/EnRQQ2sO2VnqxaGqdaSjGgQBz8XWMlOL
         f1tjGywXZV+VTbTC10VCisr3nYFNgmkZAtSuYaMP4rInOoQWEyQJv8kD1CItIOSQkv6Y
         LgGRmX79vIxM63BRZVkz6kh5PdI+Sq/nfa17upkGt6F7Y3RslHfT/PHnktgeONJr8SFV
         IsDZF8y7/VfADoWJmuFBz/khpZq53W961EAC4uUK+Z82ysnij/o+mXVVmp1+7PDNcXC+
         TouQ==
X-Gm-Message-State: AB4q+uGmYrHUNkJJCA9wDw3AXE4PfHLVtbul/wpVv3ouEnVBz4fYT6YI
	ioEY0EtyOFxCPg02KqfAyv6QkRYGg4wzXwSkbAQ3YslM0qpQyWw9+QSu6NiIjQzj
X-Gm-Gg: AZFdTZcgH6zvR9uvccVaAJcTvbZqAuR8lajH7YqGOlUwz9j9KIMBYuCZ+UbFrgLR2MK
	V+CqharsrjiOLvd73PcHK6e7rQNYc6PXj39UuEpKjyzdqREg1mWgW/3ua0huGLPyzLpDhNZRdQ4
	XnXsZ68SjpLZdSh8ziXgHb3HCFRX4nMnMxIhmqiHUFPV9gaoKE03H0knt5X/SJ7p7I4TQjKvSxw
	mWYQsexqH73fSYUX2skxl/JqCx0ZFPCCiWE4tyLB1tXMriBBC1fe9VenEr+zXl010Cl1K17gAt9
	Teue9866By3rTT2l4bO1mGSeKEtcCBg+cPK9LExWfq0HZ0kpmFKUCasJq09JYe51DmGac+5Vg7e
	gyf2x/NNEUOBLNkB6YUV4BPjb5yIYBtYG1G9YRwllTj1Z8h2a2b8oBa8Cn3Xd+TCbwJvrZTVEYE
	GyCZRrLbTnvqZtYZkOZqvUa9k2rTHL3dilgDFXju67JYix1Z20wzh8dGKiJvOiBmb8EvFzbZd/i
	dLGUNn5rcih2po+PiyaLZ6VorNCBRnnCKwAfI24hMABDyeGD07DyW3pnC7zsXKVGhVpnP6+NTz6
	vj3CuMMi8Izz7aMMaXgbQ7vvokd5xvvnc0c9wpRq53fWqfzRhPYBsSMlrZ2vi+bi6STVodls6DC
	kRhJFlT9pVd8ZOKLm1JrW59AYP5VF7bI1it+MT0vPqfL57ksiFw==
X-Received: by 2002:a17:906:6451:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5639bd2e20mr64358166b.9.1797269249061;
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:28 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 2/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add PM8350C flash LEDs
Date: Mon, 14 Dec 2026 18:27:21 +0100
Message-ID: <20261214172723.674944-3-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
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

The PM8350C flash LED controller drives the rear flash LED, connected to
channels 1 and 4, and the front flash LED, connected to channels 2 and
3. Enable the controller and describe both LEDs.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index b47d3cfcb0f1..c99d90c38625 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -759,6 +759,30 @@ key_vol_up: key-vol-up-n-state {
 	};
 };
 
+&pm8350c_flash {
+	status = "okay";
+
+	led-0 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <1>, <4>;
+		led-max-microamp = <1000000>;
+		flash-max-microamp = <1425000>;
+		flash-max-timeout-us = <1280000>;
+		function-enumerator = <0>;
+	};
+
+	led-1 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <2>, <3>;
+		led-max-microamp = <600000>;
+		flash-max-microamp = <600000>;
+		flash-max-timeout-us = <1280000>;
+		function-enumerator = <1>;
+	};
+};
+
 &pmk8350_adc_tm {
 	status = "okay";
 
-- 
2.55.0

