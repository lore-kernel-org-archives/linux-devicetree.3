Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811872;
	b=00OONKNEUs4LWECz7lpCB0sIot9AfBUEJ0VYIztNLuFJsWOB5dChvvsZRHip5zaI/n40
	 dJP/AXtyOtcckWiCCjOfBQLIpJ/2UgekM07PR0fzWiJe3zHGrzHoNeXzSFhjKMz8Z+YPA
	 JRkvbuk8oNErCB/5jl6PbksQGS/DiQR86/GYJHbC4zamv/+5kBnRrI4vo9hypYKkC30TO
	 yRW+/zWCZIEAnudE38EfFPArc/OBj6IwCO1HV5/ibZTkeoco3JU0QL+qSnaUaHhxyvOx3
	 /Q1YthujZa6R7lihsKGUmrQ4yoG3Skpmp2K1G0C+HvFMa7fjV9zV5DJ44wZXyMPFEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CSKqnVox6bL3GHhKiBgtgK993fnOKeiyRfDIe60LF2g=;
	b=Txh0a6GHe8GS7fj1UWEWbsFPI3DfSEQ0E+tIthk+CiGMjmw+fp1/2fdMnm5LufbHWd7l
	 Zx7HtJH5/YaiE62f8JJB+2t+o9ZNIcdHZ0OWPS2pHSaf1Z9lXblC8icdNa/ufbKpM5LJV
	 ConHjjppO/6AhM0RNpIUJtuaN3XlgHASMot0W35II24basboJSGK94mUURdEtdooqOauK
	 elWx1IBBkKKXhcy8qsJiGqVoNg8ysVoRtjcgJ1hZclZA6pR9U0KhjJ5/94KDuRIM8yj1j
	 /ukk2lUJG/5HjClufr4YW4Jusu0kDq8SjFp36Bo/Al+JcO8yQXV9ir8rsnxUKcHYpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApVxP6wJ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4678606A695
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4678606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApVxP6wJ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so613319f8f.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811870; x=1797416670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CSKqnVox6bL3GHhKiBgtgK993fnOKeiyRfDIe60LF2g=;
        b=ApVxP6wJUQhKgQ5VjNJs+WJRwuHOH0zCCIrEv2r8HFveQbGOREtCC8AcnO5ixXWASU
         i0SnWqLT3+opF2laYK4d5Q4z2cbqdgisO1jBvgr6Rn99KXPl6FfELFm0qqWRv1Ky+SFz
         eFQ8jPxoEPPYgtbBfAKAJBMXpwyDgCM44JF2F/K9x9l2rUQ2qxPezZfBOMvhhCYX/Cak
         3uYs74mLhgnVR75ioAogrviorFxmVH0DZn3T9TU910AzzvARuYXFpm2s2RTpEY+fO1jV
         /Qcx7as143MbEHr88dv271gArXPThrzCp1IV1Bh8OQPDa3B16FZKjBMaeB06zMfRmIIP
         lZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811870; x=1797416670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSKqnVox6bL3GHhKiBgtgK993fnOKeiyRfDIe60LF2g=;
        b=UD+hvg85nHVHEIA0dFL7bVDlabNb84BzHvCzZCuBl/vjSqxg1cII0ZxfmRm6e6RwKL
         nmf+HFhHwR9RO2HcP/Cv5dTx8Ihsq4yeA8XtF1ObR8SmpDvZwzPJXW1It3eYZv04pNpz
         EMVUYctv1MAsNean9AI/WvgcoyvTIyTis8cyABrcEpaFJ3O79NTPTTuzWV2SCpgICJW5
         KhQ8sLzZKv0YXE1kESkSHxrNZLNrBI98lhbBNidqFRiA/GzrIgEzjmYy0zvB3mGtqhNI
         yZ8VRe0jISt6hMXtHPlgibF7lRdaUIwYb69wOA/9eZqxwheVXtxnWzai1kgSxc5wwYnc
         0f7g==
X-Forwarded-Encrypted: i=1; AL+hErGrsj+qO/OsWdvXdUk7fUuWVqyhNhRAs5Kh3VLbSP8fybklUr8wZuvbXhwaOyPscQnZC7frrGI10T7x@vger.kernel.org
X-Gm-Message-State: AB4q+uHVO2G/5mUISkMFTL3no++uYl0a9rXF7dpZVUvBg2Dppa9T+psU
	lXwxKlsSEKqrzU3B76SXZnaDYiTy2wJ6DhuwgDsqS/9fCKfFwDvVTZ4AItIn0h6B
X-Gm-Gg: AZFdTZcCVICXOVBizcuvG1zI8VeEP3Re8H2QZPxXEL8jpJC/4J22SuTa8HG1dYRpimu
	fUvWyzYiNNmqhyVnmYKwl3dWHlW0ZxPvB0zFNyxx9z+YgDmsu+eCeDz/oCpn9UoMZmUdq/tEwAJ
	HTblEdy9GYTAr6WPMciMZmozr15UUmlvWP86wYgUhcCLs4wZYJftjAmK6+AnlBUrzdodIUsDahj
	wk6m8sJFf9/UBBzjFjrwipsgzfvx3nNcdG4q+VeM1FqeW+fdF9Dlcd480bOJzW6ZFURtPABsS7N
	JUqYO+EUMOyN5SlTS8oOUjqkSPW/RadJqPcwLq/Fluy4ARuLOv4wAUspfPgtOxKRRLRObRNw911
	tgPWWIM9qew4KPrd99gSmnVnk1yFZ/0r/L363jnZQKPMSDnF7+H3Gz4V8sOqqWcNWh7DVhx2rlC
	ccEbphF1Ej5oJs83jD5n2MxqNp4vZa6HPH9D35B3SGuMqA2kJIto2gPgLxLzoplO3eTAA8Tr/Gy
	mckrE/gBdKDBdJUelYfpJ61pzFDJfy6WwBHZvJ+1XDE5tAcG0AEXFcN8hthNAnBGahcw8kFP8ZP
	68nSsnNE0JbmvRaIH9r13SxT0rmzdiYLMKrk+orvfbasuR7uQuk++nEqK93soybgFcvFrJIKnSM
	LHTd5hp4tAHCch24/5z3zPXsrePMO
X-Received: by 2002:a05:6000:25c4:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e047fedd24mr4616725f8f.27.1796811870350;
        Wed, 09 Dec 2026 02:24:30 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:30 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:23 +0100
Subject: [PATCH v4 8/8] of: unittest: Test fw_devlink with clock nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-8-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Extend the fw_devlink OF unit tests with clock references routed through
a nexus map. Verify that the mapped consumer has exactly one link to the
final clock provider rather than to the nexus.

Also cover a direct clock reference to ensure that it continues to
resolve to the original provider when no map is present.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v3: Route clock-map entries to two providers, use a middle entry (Herve)
    No clock-map-mask: only clock-map applies to clocks (aacc54c67869)
v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-7-17ac82dbe226@toradex.com
---
 drivers/of/unittest-data/tests-phandle.dtsi | 20 ++++++++++++++++++++
 drivers/of/unittest.c                       |  2 ++
 2 files changed, 22 insertions(+)

diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
index 1fd465bb8f79..8f86fcee4093 100644
--- a/drivers/of/unittest-data/tests-phandle.dtsi
+++ b/drivers/of/unittest-data/tests-phandle.dtsi
@@ -81,6 +81,14 @@ consumer-b {
 			};
 
 			fw-devlink-tests {
+				clock_provider_a: clock-controller-a {
+					#clock-cells = <1>;
+				};
+
+				clock_provider_b: clock-controller-b {
+					#clock-cells = <1>;
+				};
+
 				gpio_provider_a: gpio-controller-a {
 					#gpio-cells = <2>;
 				};
@@ -98,8 +106,12 @@ pwm_provider_b: pwm-controller-b {
 				};
 
 				fwdevlink_nexus: nexus {
+					#clock-cells = <1>;
 					#gpio-cells = <2>;
 					#pwm-cells = <2>;
+					clock-map = <1 &clock_provider_a 3>,
+						    <2 &clock_provider_b 5>,
+						    <3 &clock_provider_a 7>;
 					gpio-map = <1 0 &gpio_provider_a 3 0>,
 						   <2 0 &gpio_provider_b 5 0>,
 						   <3 0 &gpio_provider_a 7 0>;
@@ -112,6 +124,14 @@ fwdevlink_nexus: nexus {
 					pwm-map-pass-thru = <0 0xffffffff>;
 				};
 
+				clock-consumer {
+					clocks = <&fwdevlink_nexus 2>;
+				};
+
+				clock-direct-consumer {
+					clocks = <&clock_provider_a 1>;
+				};
+
 				gpio-compat-consumer {
 					gpios = <&fwdevlink_nexus 2 1>;
 				};
diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index dd41205e2981..e99a57638ef1 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -764,6 +764,8 @@ static void __init of_unittest_fw_devlink(void)
 		const char *consumer;
 		const char *supplier;
 	} cases[] = {
+		{ "clock-consumer", "clock-controller-b" },
+		{ "clock-direct-consumer", "clock-controller-a" },
 		{ "gpio-compat-consumer", "gpio-controller-b" },
 		{ "gpio-compat-singular-consumer", "gpio-controller-b" },
 		{ "gpio-consumer", "gpio-controller-b" },

-- 
2.43.0

