Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633960;
	b=GuBi+jvsIcooQ1Sql3ugHL+Wxkeuh9S6fsATinpDcTNnyyPXP1yWNJd3S43I/gUBcNMU
	 ztRW3VcXQYcQB9Ohreo5FJ3CSmFUYiXbFmHmMlExrGo89MNFby6K2IWlIvVtc3/W50//E
	 +znLQ2eev13OjZ0cJgsyXiIgfCLj9o0zui/jHV+2HXNe6UQ1RQxaZnClTInzJhJFANHyi
	 MWNMXatLlGFPNVNXaFK80i+ZVro7cWXeRuZF/Cvnfc9K+00E5P0TtaHL8wteWCTgV6+za
	 Ox4UHQVnoPC/3tBmbjqgy7xk59nl6637yXrMQetl+Q0NrNIBfEz6dDCS1ZKYbJ3hizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=49uK/GFjheuBCcbD2ufbT+73bopbse59/gpIf6OHlmXav0GCcOERY+wKIOkpTK0PQOaR
	 uw7/rzBatVL4Nbz8r8d0ynYX5ewTJjsmIUJlDh+kConNijIL0SDTtBoiTMaROnGV/SNSD
	 vlIksL3NZzKfFwPqt8PsSN6IM8RzBex8tXKXXHmlI9Rj2gN4bnouCdEosGpl5m2NcB2cK
	 Tg0triEohaydTnqt3hC9AZ5Mu3RbZJ/+q0DhrBR3HX9iQG1SSj5UN4oNdNN1coN7xIB9B
	 s2yeV2pXqxcIZhGCrYg8YrfVzyNZ0cYp4/r94EPwONzMsFpnttZX8m1+7mjRvjeAT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="uSBua/gm";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82059606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82059606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uSBua/gm
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a358881793so1731518f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633959; x=1797238759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=uSBua/gmBAdwDUC5bOz0Ft9NN47MztDyZHoxWcTiwzI0HB2zexfJoJLNZji0xvpQ6a
         srNcuf3d6p/WVOVD6nu2cixBHQfikZPgYOiPZ8p+UoBj47sdFW1hrZtKU2wLd0QVL6BN
         UAG6Q0aRk3IgXH0Q82AACKn6T8rDjIcVtXSbr5y6PyZOO5xYz9N/hRiUlvFZoedY2N0U
         SZPezrLm0HKVIG+/ZnMVsQYYaJtcwMLoZug2xYSDXiGA45KvxBl6+884LlgrdItuSQAs
         KIlOIdgjBcpzs3OubnAj0XBNsj8CNz2wloK/DUfeuQ5qSCHcSi9Bj2Pv48bAXpKFSkrf
         x39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633959; x=1797238759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=UlGuohzJbfP6INcJ+xb212IdH8N3q+MHtRj1eyD5lpEk719moZDL5BFROOADGz9xuF
         aM8vPGD6k0uW+9GWzF+eJLTfVz/+ew+/4AMfCpky1F18URsCjkS389M+A/dnYBXLwb5f
         oglRrUy8R326XItUYyKmbhw63yL3p8F5mo8Q/CE1XlSCi+/jZyBTa+MYb/pg2IUq+wqf
         0v9cLvFU/yH7atatKjKUxGh6S0hgJ8rAlMUk6vMqrfbq1reqw3BuSQ6GcHdxQRxP8ZAi
         5aGMbq97hx195GbMyz91gXEtnRR3PIxzkP+yciQhS41y7P3oQuMKsUwL7L7bixD2+hAU
         T1nQ==
X-Forwarded-Encrypted: i=1; AL+hErGHvtO8+sKhktJwxbv0h6znHyZogixGixjgxBgk9BHeqNE9Mr6d5PkmBkZtaPI+L/WoChxKXJF6hJNt@vger.kernel.org
X-Gm-Message-State: AB4q+uFC+MFSaQLKzoEO2/bRBdZ33LcHMh6ThV2iMGw42/YetkhZc3yK
	pww2inXCI7JDkGIeE4RJHjq4dWlRfHPkAqVftT1pDFvjwrtoU+G46HZLf5wMt7AFqP4=
X-Gm-Gg: AZFdTZcvx7A1Amr4b3wnu+wmlMyfDpwy50a9oNWSgTCGDUIUEQpfHSgDXOli9UqVyYz
	F5pT+gpOfTljHGAs5jP6n0Hzq/00AW7lRZPZp8jYNCtkjGO2r+TbCvlCR0nzWsLWVrUxkWsBPnq
	mMGnXfLeF43wtUgW8rbq0Clc/MZ6uUCSevIcKwSI4wKjPx+RHWTn480iEtxVSKUyv2CWWftk/ZM
	+nyY5Lj0hNF5Pv34ogn1RUrcCzSKVov9axRiv7gT5DtTAlSYm5u5Dqpl9EthzoV8QuNtM08cVVW
	hEK8tWQxGRd3vtggl2TvlJTaYzI9AySKZ4TQTqu3U3coTYD72upDZY1Z539/BKJ9wwtCAbo3Z96
	hT4cAu3Xxldx8uWEX2/HjWT73YblfJ8genZlyeyKwiEBXaLDvKgsJebfN4N+R1TRM4JdRUTGITF
	llRzOwYaNrgcABTzvUMBJIjqEVm/lZYC9EEsTHOgK5oIAnZKg6Lwf6FbJV5m/uqDXcDxIRzBxxt
	3q6YRYfXeF0tFw9DIXFvu3NzGhouuCtP+nLZWdC3w/viyupa0USOctazKu6C9uDfNQigw7ERlYV
	JQwOyD08YV2/CDP4EipvQtdMUT6BQAhuG0vphwDBqu3+s2+Z3DpUTDUr00oG
X-Received: by 2002:a05:6000:25c6:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4d1e8dbd238mr20046534f8f.10.1796633959061;
        Mon, 07 Dec 2026 00:59:19 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:18 -0800 (PST)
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
Subject: [PATCH v6 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Mon,  7 Dec 2026 10:58:46 +0200
Message-ID: <20261207085848.397481-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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

