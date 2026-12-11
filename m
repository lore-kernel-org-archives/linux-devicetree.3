Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997537;
	b=EUBcbfsk+TlYo/vEaQ8Zc7dOVy7vubQjCCgywqNyn2ar/EQns8aiTaadfhzS2FKC4sUS
	 y76rMmSQApaGbfgUgE6qooSSZUYCZU/1VqJASvBXfwgapVypuF0QJifa0Ipq/3SlswtAn
	 crY2fywZAaI764zf0R9wAJrshkNOnqmgfkuAEpqSM7hI7RGc83Vb+LVBZZ4RGRmImib/k
	 wYdioU1M6qAFkm+33dpziqKRYUOlzvRJ1hiPbmr3u0tjUVhbZeC63V//Lsl37I79MY5SS
	 NX/3Ml5AKWp/z0CXJTKE5TPSE33EBFwG062AkuG76QPxyvG1bAbvPOIXa3w4Dz8jopg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
	b=Sftt6W6B/zelDwcfx8jy1CJIk+MWOkIETFLn3Pl1nljKJkmjv6YzOyp0OHWdWUfT4z6e
	 fsP86ltf2ZqNQuT92STzWhDMC7RhZzOaNzBL+fy8aMVL9iG6/Dv4+tFVZZph6x7RiaBUp
	 Lwk/QqO910oOBy81z8Kd23Rz06jTjPBL3V2L9/bEbKiK3DpCV+4lNEQBih3+i/XF5EiId
	 TgbpeXED4E2ija8HJ9Rfr4Ryt5QpXmBFIBUO3/n5Po6dP4U232KSZ1EjClRjEeIWFygHF
	 7lqodE+qt6cByeYi9uDr2/WirfkWoCISSUlxWMHsdxQoljwwofvXquszZISLsyQ8Xew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNlgnwPw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23902606A699
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23902606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNlgnwPw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so535211f8f.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997536; x=1797602336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=YNlgnwPw0ZFPdss98ez8jtXuDHSLcWLmXk1MYWg0BoH3iKwX+MQw1GTORMwstx/0Kb
         Z05xbLV3fnFNKPRsTOqnyqClqV5eHkUxRplgPBXnBN4IDTGLERI7zSjmI3uQDmDDY5i1
         LehbVOL8iKMedix4F0CMEBI7tgzJqW5lESrji/jKTb5ZTt2AirHw80s9IH5eEDiGqmxX
         NTuWcHQE2SdQjF3XTrVCmncNwFKNGYimcSr/irl3g1d3pR2HH24TBwP08yHd+jn7KvAs
         8ENifbj57lZVRw/cnSAyrhSJ6pZtAMRyp7wyw3qelFLxakvBhBGzDhrV+W3vfIGcxzec
         1Uzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997536; x=1797602336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=JtghDkzkSR3abCCy1QeMQmTLX5kkDx9SwNc/pkqbDJLwU+VuE8V2rcwhqa+kfY/WNL
         CW1uXj7zEiI4b5wcvqFaCkrSEDyKKrnlAqTfwah20fCMlFAVmxnhToQT0ZjWZ+GtWLNw
         NukYZWBKq5IWRCFVP732YsY9G5jMek94cdFczliyY5jl9EBiLDaPFJa50kTdr6P8/x/h
         qM7XUEkUBydBy430RQbUjrPTK22V1RawRptUlQW78EZ7BIbxOfOxJcpe4uXIYSWrJm8L
         W0HcaBMB3boYZHBdldG/u7iIoGZu+wyqTwaxjanaXkNouQ9frG7o0uTff3NQWQg87urp
         l3iA==
X-Forwarded-Encrypted: i=1; AL+hErEnG1pVsMGBMpRWwcsAX/3czTT+BHTH886oqNbPvFvUdxcXKYChWwrGICdl2wGSRlCjucr1A0YfYD6V@vger.kernel.org
X-Gm-Message-State: APuU4Z+H89Xzvs9/lUXv+NoTSzgr7tAdSH2CDYg3w/8PX4G9fKMHJspp
	nrXal00Zd93rraGrnHhXnErWjLOvgn61+BpKjFD+1CNbse+D6HpDm6i2
X-Gm-Gg: AZFdTZdxxNYp890zsdgxqrqluhU6Od6awXwTmBmHBfrdCyyYzpsln7eGFoZXHkNRmXP
	5pbSBd05pGxp2jo0fQqc1DNg1bEg5ku3kz4zwOehbhD9I5SMvZ5IlGbuCqN7tUhbcKXj/yuzx6P
	ZNhxZg3CUskB1pHd3Nh7z7clcvfmt+ZkU+DCAK3ARRQwowzJdK34ENNKP+a7DkCEL9Xi7EZlCfN
	VjwVmkN1xVW7tTsOWNYJUWY61QKP4yXDZMZDcW0BvkY7RSYb8Lp8u9DVTfWbl2Ov5Ra9IMLhFIY
	EnEw1dAXnKLMroHBPoRgBAxyYyfDD12wMbB1juDtu0JIpfa5r+aEV04cWYW4Mhu3aX2C/Z4qO19
	cC9ueRFEtLIuAPhfS+RrJXP/FJ4XYwEqQi26jV37Y0wO1lDrd2sTdAD5TMTAfoYJ9A0+XP9dSjP
	zitQclrEJ3Y7E9Uu6VeeJENQVWgwAZF95I4Vf9xt2CKg/X/LD2rmubCapR0lVURHxN2YZxhLEi0
	YIy0ZOoqG+z5i8zEGk5DkQ5lSr1I2B8LRLDyfqJVd+xNBOBgE5ZPfZ2lQ8OinHBSOzcU51XqfCT
	bWdJn9SovyQ0I91OLGcyR19HtemlD06HezbQP2/ibPGjCnyaZiE=
X-Received: by 2002:a05:600c:6215:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc27b66898mr59300755e9.18.1796997535419;
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 8/9] ARM: dts: sigmastar: v7: Add sizes and ranges to sram
Date: Fri, 11 Dec 2026 14:58:36 +0100
Message-ID: <20261211135837.1216279-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

Add some missing properties to the SRAM node to make the dt
validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index db661e189eec4..e50e4000d1eec 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -187,6 +187,9 @@ pm_uart: serial@221000 {
 		imi: sram@a0000000 {
 			compatible = "mmio-sram";
 			reg = <0xa0000000 0x10000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			ranges = <0 0xa0000000 0x10000>;
 		};
 	};
 };
-- 
2.53.0

