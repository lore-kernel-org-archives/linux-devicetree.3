Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830620;
	b=r7+MKz2b0j65yTS+rd+cq90TXwRr6hYqtHfRW/gVt4uASDB2Do3uawn42f2FGv5Y20/+
	 fcGHhZ9R39RXYpzAm/KIeEOwQIrzvevHF5vCEoV/vfrG1Gim1o9MKwWd8xLvyxg3py22O
	 dTuwdiSC2cCpl3uFRsg826dLrWv+Sf4j0mzXTv6P1DaCsODTitztxln1Cw+o2J+2k9LsG
	 U1jo0uO2qxzEE+3C86oubDIW7T7yAeUmZgYqRi6ic429+4o7/A9HAUZ5FVRV11gIAS4gH
	 rWFiebuKcizZe+sRuONCErLsAM64DwXC1C2YHaX6iOD2pRybdikvRiRxj/x8mh9eUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=;
	b=5TxraMUtNNTh2xA/CQjblS3AMypz73RuxbJmBVtNu5CsGbJeNhPnMpDEu7/0Zq2vTX5m
	 Mpw4bVuhXZf7bsNAjpQstIah0PIvt5vgHfoZ54ldMd5TjwDE3wzH86dIlm871e9hc1iIH
	 ZCUU2eOTpqBVcUmYDkyoXAPs1nQyjsfH+SgA6xTD1ZyOSlZDQA8lza5xV4cfcQO52oDR+
	 NRpJcPe7jP92LjpmyjPS7Ep+N/6E4g2ynmr/rnSfIHpaM8GTrqDIfeEW5skqsmKNjhtV5
	 pvsiZbetBMIAUeyABTqYjuSbWKZT9rl1v2a9RQkjDRAEORcg8J1sC2Mc5wEmtR+Nn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuc+1ctU;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B4E606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B4E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuc+1ctU
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so7560245e9.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830616; x=1797435416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=;
        b=zuc+1ctUCLO2eGcHQRO9QYhHWTZiuEbnLsYT3XtL8wItsNmNY30nx2iIc9wjb7oEhh
         ITR5s0qHX+wVDtkMBUkjQ8GDwOFEuaE7Ekwwx4/w8h3dZRdiqPaPfXQEGCU71IS3K/Xk
         IgeTK/HajSMcHjfK6YjakvyT7Vt539PI/0dqgEmOA+SizR7tph8sAL7huY21GhgeI59Q
         64V/cWYhYwffcRAMMul/mWWZrWOt4DOMTo8JINhPUZbSe/UfOWtn2FR23wjjkhFZItBO
         HY6EjMkG/wHfB/ON9S2DNveQM/Tzh3yl2YQee4MY4vMYDFgm5pAnXLxi1ODBFW0h92td
         vajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830616; x=1797435416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=;
        b=G+Yx+e4a5H/0BuxTg9nWeZCILpnvjWydV8bv2nFGhGKpexfIyjiw0Mt6eJpVjeC4q8
         SEOD4eEeeBlRR3gafAvDWjFxT0vTZH6pvRs6iFX2epb2/thNo12ykMiNfMp8oTfP29+J
         JVyLfUqMJgrlESBgv1TR8lp1xjeqObyk3wROsRaLwUy4xj3AznnUNzmPw1eZe+d6EcuE
         fOGfXHqo2C4JTqNuIIyBbL+Fj+C86zIhcrm/OUn7oxp0yd00krhOPXO7VxJFXHbmyx/H
         b14WXDX63tcIiq0i//g7FghRikx5MstiVEmZi35twIUF5XXecM7UyqH1N5JbfFjjI5Sw
         i1zg==
X-Forwarded-Encrypted: i=1; AL+hErEdoph53A14rdpiDIK6ZXqDRNer7sGsM87sj3jBxUD4YvR/CUjMdmhGxgiKWddrNtUfYP8Foi5sjE0V@vger.kernel.org
X-Gm-Message-State: APuU4Z8pj+LUA7yvRFCwbSJZ1oaD1UG8gN9PPoXP9cygv5GGCAAFgk2F
	/JFYpVnSiKRs5s8V3Kay4hbmwQ6aVaODuRV+9KCFKAZOu6LinUvtLjq6pFmeFA==
X-Gm-Gg: AZFdTZd1KlxIOqdL02qqMruXpPT6BaJ8bC4O7NM2E9Z2L0Dpd9JgxLKzjJIlrB/BCSL
	MYIKr7ZgAUohZuQ9IQSuL4T51FZDJ/TEyVFLXUDo7cPiWRQT5qJzMRYgueqiwchmMUIUWz5AVF9
	DtZiXHxAriN+WEcgFocJiodP661HjVzYy8Lf9U+CM0wPkRXHNWFyVPE3+NGovID0vmdFFgH5N9v
	O+mAhptZdEx6JHBtQiJi6vZsUoh6vOSek26l3Ciaq01koVVovUk7hhYrkYHhpIEOHcCKNZ/f9Lv
	47+W3A6sOPWs7j8ulPBG0JWxZmqKZP+6T9xiJqfywxd4jbxArRwR0zZv83eQkKiVSzA3iZA3H+P
	n47Dvppsl5NRJYmiaTpQzaBJOMo2/gYIUBOruCZ9T1389NM5Yy85k+YAB+Kc6/7EH1UJ+4hgPxG
	IsMrWLikOTa5wO5+Fq+1ltVswBZcgIxzB7M3wofNEIypRdPiMm7lUdNpO8eHOczxSg1ANREajNZ
	vgIOfFUXe6gtg9Fe7O3e0KIx0DAKbcvN5qMifhJ3wTRUIF9cmujdoovIj3sHIZKrQLWYvucGS7r
	9j5p3/H4WoNkq27d0vOHcX5ImHpfmTD9mLR2jBpDY3+7IxbQJ0MdzhCREWPYL0Gyz7Twq+KZH03
	9J1KmeCXO3EUe9s4492u5P9SNE7pp+n5yBsSLMFa2ZyTF/wH2daKI7u41Jy3m6VHKTuEKTfyAnZ
	yVe3HtCuO/EljF
X-Received: by 2002:a05:600c:6385:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bc0ed1cd85mr55649195e9.20.1796830616438;
        Wed, 09 Dec 2026 07:36:56 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:55 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 7/7] arm64: dts: broadcom: Add Raspberry Pi 500
Date: Wed,  9 Dec 2026 15:36:27 +0000
Message-ID: <20261209153639.727669-8-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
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

The Raspberry Pi 500/500+ is a model 5B built into a keyboard. There's
two variants that only differ in a few minor ways, the plus variant has
a different keyboard and a NVME drive which is detectable. There are a
few differences to the model 5B.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 arch/arm64/boot/dts/broadcom/Makefile         |  1 +
 .../boot/dts/broadcom/bcm2712-rpi-500.dts     | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts

diff --git a/arch/arm64/boot/dts/broadcom/Makefile b/arch/arm64/boot/dts/broadcom/Makefile
index 01ecfa3041845..65ae2f517c84a 100644
--- a/arch/arm64/boot/dts/broadcom/Makefile
+++ b/arch/arm64/boot/dts/broadcom/Makefile
@@ -8,6 +8,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += bcm2711-rpi-400.dtb \
 			      bcm2711-rpi-cm4-io.dtb \
 			      bcm2712-rpi-5-b.dtb \
 			      bcm2712-d-rpi-5-b.dtb \
+			      bcm2712-rpi-500.dtb \
 			      bcm2837-rpi-2-b.dtb \
 			      bcm2837-rpi-3-a-plus.dtb \
 			      bcm2837-rpi-3-b.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts
new file mode 100644
index 0000000000000..aaa58961bc2ac
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * The Raspberry Pi 500 is a Raspberry Pi 5 built into a keyboard and shares
+ * the board description of the Raspberry Pi 5.
+ */
+/dts-v1/;
+
+#include "bcm2712-rpi-5-b.dtsi"
+
+/ {
+	compatible = "raspberrypi,500", "brcm,bcm2712-d0";
+	model = "Raspberry Pi 500";
+};
+
+&power_button {
+	debounce-interval = <0>;
+};
+
+/* There is no fan connector, and nothing is connected to GPIO45 */
+&rp1_pwm1 {
+	status = "disabled";
+};
-- 
2.56.1

