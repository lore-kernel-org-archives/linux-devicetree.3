Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549436;
	b=rslQDPpcUSuxBbhI1AC0OeierJIH91yFZREuhx3PAF0akppeCeblrERUWQ1IiI5FSe9X
	 K1gCwoaZeSeBgEuSW4eANBX1P1l5YkslOsBWpaUWoUx3DP5wjniNHWbKyV3n6d2chv4Lp
	 7JIOaGzc1ltb74cwIyYp4Td0PesUUSIMQ491uj1GsgCIrsAMQLw5wuaywjyZqBnzkhila
	 FRPw6VGRbDzbFZ8p/ZLScmLZtEeKhQNWiiFAj+MQ1jQ4wWe9hTUmOD1LhaYzMBMoZ4ZO6
	 QDVFrbAfryTsGLUvujmE/vVrA3u3QwgU/sPIPn7CCh6dGFzHfjEP5KxLarJKANW+dcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=KgysUKPdUTF56Et+19naoLmZ4AkWNwtHMwljKLgh12qvyyjCXfZ6kkNHUpGLXSsVfoDI
	 4Gxj582XQplTgEIwqEiaKejx+sQcqkm+Q7IyuSV+KM21fd2hfEE4n2jBaO6ouJiknFA11
	 HXwUEVgNxf+e2NCqHCJ8Jr+5I3ymRIgtYTL4ZuCS19xHLBVBXHdxRrMjgfQDC8V3z8r4H
	 UmhKwQTLYNE+Ip8v9XxILQ0s4oSL5vxatHWTBAc6Jf29gFHZYpIe1/jtB77w7JwTkOejt
	 ie8ApOpFSA/ac++WsB5LURnHZxShEQDtF8iPyifs44LwkUipl5qqVbutaTKCJVFDU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cPd3lqXy;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EDC606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cPd3lqXy
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2577338a12.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549435; x=1799154235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=cPd3lqXyda2Ta3OUY2Bzd05RdPKySnN5t0ifSgoPtdJAe/dh7SDpxokKFk/Jev8dSN
         JyDI6BPBRUMmJEwXOmO88dAAwUHbCWNe9+FHv3MFnpnXtLMPnNKatMWcKlkVBWflJ1b+
         OfT/DIXaHZJM0ZPmh/yZZysX+yejm6An2ksRBxIXsec7fTNl2rjuVVOJVRhwYh3ernf7
         nGFCQHSp/eeZ1+aLJ48annQO3svERNLV2mbKViDey7lT185vCzT04Z7mHE5OjyBl7TE5
         j0neZZWQMkoYCFRstroIcIZ/7Z3PKVhXY/PQ/X4RSGIO3tDNwGgabctTpjQbqKLo6ry3
         1bmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549435; x=1799154235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=upFgIlor2+tr3mlBq2OHDhd+pE03F3R0j1vYWeP+o5l3uj4+0g2wPzRPh9SObU1tO4
         MP1D4T7C1yAGLf9/DHnhReWz+BOOSfvDFd2BrPcgD2GNeSlcorz3yHwxJXyJdNhGJT5N
         M8hgri+/xEO6eb5bZEiLgkf0624q8T8CqTVrbZZG5XcAWrBqR3YVdiTHPLauIa0SLW/6
         g30gtdjUzm659w1JHcYrGERL6LQTaZpfU1UJcfG+9m9O4hceEjvcgyEvCEG+abDII0br
         WUt/rcenzjKRzK6TmucSw7zlG980bE8mbXLnHw6c+SRd0IbxVJifQR4A/KGFCkznXiRt
         uIwg==
X-Forwarded-Encrypted: i=1; AL+hErHHEamBHwAjPi2r9RLZX0xMTQarka8LNHYSGW2FAyEjbfUZ1pFlsw6S4yaSXQhUWPUWo5OJ8YJylcBy@vger.kernel.org
X-Gm-Message-State: AB4q+uH8qmcSl2bb4t0cadPPx0Y/p2OeeUG7oIdnaF60xZlSyas3QUE4
	4D0bnPDk8+IcU7eLlFy3t9C1tiPQMWoQUC5nvpbq/f4C1u8M+MepaLvWWQ9ZFcQ0n/E=
X-Gm-Gg: AZFdTZeJITlneqF1xE6zUI3UHPK9iw+d2K28Wt6UdPxMHkQ+NXKBgZv7FrizWvEjOLh
	FyZlQPyTBkcorZ1iZh9VSg5lfL5Nm6BEI2zu1nQO98CBNTObJx8EupngGNRgVFHFj3QOzFBFBDD
	i9NrqICkF3cDJvafs1nXg1PLS+GL+bydJN2MgYh8kkj4zls5aNfF4V0cmI4C8eyT3ZgWNHF1e5H
	R98DfgVzU+ebtAJZRvINWRfByVu+ZRxDhmO6/4JNtZvqj4zdyN88DHz8WoC89leraOjbeBQ1ODG
	RDJnaysQBfYT9gROqEK+CdXVLX/T1Y4roTjNeYo2iQhCQdzoR3KJ2CbbnLmN0vThLqSSCXzsaRc
	aI8i8LUkYOY8Iv8eHsVRd/zuYrXfrVBpWSc7mkuyPUK+/qu7lY2TzP3ifvCKincJFBQ1/q49UXK
	GZoe1QSJlBvPK+pVv4sX3mZzIYghPFt5tRve/qLlwKeygdUI24kfjixmBTfBhrOb909rsecht9G
	tAK2Cjy/AFIpZBsyHF9XqxpRDV8qtZjhaaXqQrZwjDHo+5pdVJE80SwTJVsDhJZgdRNl22BtAqP
	9JKB3Nsh2C69uOQHtKTSBo7EUbm+BwOOU+ktAPnTsbD7qA3IcUsmCxbtg5aVmokZoifZMpQ+gv3
	DjTiqwwPLe/u4p9Z0zeL1b4FZww==
X-Received: by 2002:a17:90b:3ec7:b0:3bc:188f:d875 with SMTP id 98e67ed59e1d1-3bc188fdbdfmr12647087a91.66.1798549434946;
        Tue, 29 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:54 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v7 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Tue, 29 Dec 2026 15:03:09 +0200
Message-ID: <20261229130311.189856-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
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

The SP7021 firmware implements PSCI 0.2 via SMC. Add the psci node
and enable-method = "psci" on each CPU node to allow the kernel to
bring up all four Cortex-A7 cores.

Verified by boot log: "psci: SMC Calling Convention v1.0" and
"smp: Brought up 1 node, 4 CPUs".

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
index 493d32357e4e..b73cfde7ace4 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
@@ -24,27 +24,36 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu1: cpu@1 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <1>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu2: cpu@2 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <2>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu3: cpu@3 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <3>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 	};
 
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
 	gic: interrupt-controller@9f101000 {
 		compatible = "arm,cortex-a7-gic";
 		interrupt-controller;
-- 
2.53.0

