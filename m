Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442654;
	b=y7bpERrY6NtN0INcydJN0SYb9t6S8kx5IpyIbPqMunsjb0F9DEb/MasRNbtL3cRHyhV3
	 Lo+xhP2S8ahb5XaFa40JOJoktC6fM0s4ipxYG4revvAgXJC5ivkKQrK9sBeQPosrFY1dY
	 +1LDsogPGDGKrnYCwwbyQuMnNM6a9Y3G/rArMunX6wvuISPKz7l4FffsghXh7/7XJ5Pxy
	 kJ6ZRxaPVUEqxoTGsv7SbJo09pRQDPLxKHt512XsSKp61lRAo1mojW3mAlGjV4/hgIEZZ
	 FKcHwKvXrp17oFj5CZhhz/am0bHas3q+K0CFvXf2E6TPBoFk6WBdv7COa6QuUrZQFVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
	b=QKNLaMcrrmeD8EcnE9/mz5lwbj5ltL9DTB4rfdJST5zY4WHmS/pW0nYD4OSQ4Yylyj/F
	 d+qumCIPjqwZAUaHSVlKzn5w10OrgzBfMxFUvkDBv4zpYUS19RkwnWUo3XUAFPnsP3jWW
	 7VrYaxWKLCKpQmaB2cF1FjVIGY2Jf36AOo33f0PgMPKuubZnfnmdsN40IQBSkJTzWodG8
	 3nqDTauDw1LaManpmgcodtJHMVnc/xvzvhzxnuehJ0PC1IlPx/fUS5NZGdWjkUszMTsCj
	 KDqjTWgxEQgzN/HoYGtpati+JcOMlfYa4oi74JkkcYO2nZmFtMp95t+RBPP52dofdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7sCAwDr;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25633606A338
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25633606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7sCAwDr
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so5233916c88.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442653; x=1798047453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=p7sCAwDrvyTCR5m82NnYtjRpDl39h96nqqzBlqPaJtVTtOnH6WrfQb972YqIJ1LpzI
         Nj4itNGpKDqK90sB6/qX8QGwqo6ACiJkPY2o9wx5JrKYD9E6id3clq2m4+wP+thg6ywu
         2sysOvzYNRbcBTpxYjPF4axaPF6MO5mW3jk9eJMceXxO9kFA0wvlrqsFAzbYxbAMfTQ2
         N5jMMLc4LDpyBxNybOZAutZSBEWBw706Z0CJQpT1GeNU20LWpdjzcSUyTmB/qpamBXRZ
         8kXzGUi+PdXISfVV7PAtPNpfwN6Eju84jGR4XimLK+Ct3IcarlJeab1hr2Zhy9Mo4+8u
         Mdqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442653; x=1798047453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=q39jkm7BlnaU1pF9DjkUIFmj9GrvGb2Ol5MJuizgwoDtqv0ke6OhJgHui+9LXYngMj
         45Tq52B6a3F4Qa69zi2UTiT+3UxaLkTFlnpkmhlcHVkl0391zeeNjhvExKp5k43B8gZX
         hHhaRjtq1h3599tHmwUUE4A1kXavXhAjaTMOAjGjUWGznwalrTsCza3tEWxk9gYhB6ue
         fSL0svzDIG/MnIxLwlqMeDibl22oZ1rKvsQeTq9T1ODLqsnhXQ1zAn80EdGBefFrfyv3
         0GNnB/oA0x7+7Z+CMU5LkyOJnnW/QYpNwvjVkuaHcfai0j4dXjXF9JHQTQyz2lJx5ZVS
         mPuA==
X-Forwarded-Encrypted: i=1; AL+hErE/gP71sHr6uh4hyXz+/K1gV4Iv0y+LfOCoPhKOeiso6mZgUNudW+/m7JpYsqPdRNYr8+xp6Ol4jlwi@vger.kernel.org
X-Gm-Message-State: AB4q+uG8xYVhFci+0B0FkmgTgH6SgLkjmnsFyq66T/5IKtxsOZXAoczg
	vfd+zMGyPqvPipnhKHbcguR0zkpA8S4HyzmQBn2z+X5WFNXqvp6+pfs5
X-Gm-Gg: AZFdTZdOZSYS6beYVWsvJX3dZMLXecNYRUKodj43tOCs/qee1k6zRj2UVTiN+QcyJor
	d6E72UD86/fZl9xfhelSoKNsdWJ8Vmir5kFEDxWLiufdS1V78ayKtj4ZX17KQ5eUAT7U8VpmVgM
	l/oyG4Vmq0jG6arlfwDY1bKEFv7qdVNXEYTo45S2+Jylw2B0SaOs3OLBNA+ZHTWEWpkFYF6l/nn
	Xb57OnrhYDC8CpscX5ifmPCwSvqyvdPhrHI3RAVvHvfJxO2CNYgYYdhQlvLGh99LljkCQKuH4Cn
	f4tLyuBZW2/7pQBpUwjQ+PbWL218ELRk1cy4lyj3dcg/U6ijAFk01gG5tbFGG8BHLI8yzCIEEn1
	OsfBvMnK2VrfFAXFcMmv2SwhgtiEpHI5UNeHJmqUM/mB88CvRBiDP6aYV+q3D+Wa2Oow3OvQqDP
	/jMHL8v5EY8lXeni9Et45ESPwWFMIhtlOEmxbZCfPdZbIPIb5Rv/glRL6bnEUFUI5qxZJUSohSD
	R+3MeI+MJXB+Ngu/LVCG89w3nzPQ+U1kdvCmMfnA2JmnNZdmA8PBnChl0wKD+3Or/5TkNxjkJJ7
	QFEMx8e9IWVQ09Wwc9g4SJaH+XScNSjCXat4MEJYGhwCPHMiyIHr2pycEyqZCn72NuHmBtKGIFi
	Xx4FXX5+IHT4HN3RYHBYD/ES5ygtiHQ==
X-Received: by 2002:a05:7023:d205:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1b8e7ed86f0mr2731280c88.2.1797442653090;
        Wed, 16 Dec 2026 09:37:33 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:32 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:21 +0900
Subject: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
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
Message-Id: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1349;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=IHtZOmCcNvlCURy5TMPUka7H13f+dUtvianMhAEr0Ss=;
 b=Y92P9w5zrRelJkK7WO3z5RddOBldzxcD6J3DpCg18IrX5kGc1b3W5xA9EFi/PG29LL49peWaG
 5BugPNDDz1ID7eP625jPsQWVUfOU3zJRULbV2SLl4ubk5uyLpjVPX4d
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The table lists pins 28 and 20 for the wa_aice3 group, but the driver
uses pins 28 and 29. Pin 20 is a typo, fix it.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index eddbd73f1..991136c02 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -128,7 +128,7 @@ patternProperties:
           "wm_aurt_2"            "uart"      30, 31
           "wm_jtag_1"            "jtag"      20, 21, 22, 23, 24
           "wo0_jtag_1"           "jtag"      25, 26, 27, 28, 29
-          "wa_aice3"             "wa_aice"   28, 20
+          "wa_aice3"             "wa_aice"   28, 29
           "wm_aice2"             "wa_aice"   30, 31
           "i2c0_1"               "i2c"       30, 31
           "u2_phy_i2c"           "i2c"       30, 31

-- 
2.53.0

