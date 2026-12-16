Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442651;
	b=3RQRpnN2oIX/EkQmsC87J3xqksOx3JBariBIQj4ruwZBoIB2M9hcdVl4KrfWueAId44s
	 76P0gbYN5SziArfuw8rnoxBYA9JsrZ4lIljBDwLtr9QbxjM8VD+qfXCANwDTbBfJa0E4I
	 Qbz8ex+oSNNJsmlnCdaNpPgBdGPXY1cXrfvb7L1doa3fewYVhMkrzBMnLKFl+Asi9kzCA
	 7I0TkayODQRyU39zOfs7AGnMTsgBLebjiOJMs3THW5r4PKidUOZW9krrc2Efpjv962Rre
	 64qHqCfPgwX0Kg4jK8Wfa72aRckP7e5zxlVJIltqn6vW/teu1o8v2inPg/11MLgjP6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
	b=YA0g/oHoesuHRtUgMlH58s5lkUdg1iOEH712zGkDzCRBE9ZgDh8/1x8to1kPUZBa+oAo
	 DdX8yhPfwgNnPiBMjwquUKeDVIJA93Z1RWKkjrf8k1V8xpF8vX8FMKFQ2Zgyx02DUfheC
	 vIkXRMs/uU2v3zhWU7X/v0SjKxV7BpsqkGtcESvqvKOFcFsR7UnY/7CAzC6nTsm0WrrHi
	 RVU3InBWmn0eWZ/F6oB76CnOOlPC+mpK+jRJtWXMqwCupupC74+pZjU3wOJpefD/q+3yF
	 hUqmExgGq03UIMJiJeAP/GcIae91xbozqpKX9Sw+AyOyT4TwmyKuMVeVr/JRlKPjgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXpEIaaZ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3830606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3830606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXpEIaaZ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2977947c88.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442650; x=1798047450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=cXpEIaaZaBFutldVCZw4m6Xu6aLvEDH0c4YmY9+Hxvdt3++Y/nwUYlQIVXrEiUTXb3
         fBrdauLlRdX1L/f8bvl4nf17hbISnP+NI3bje1MSXL32R0Utv+Y0sIi2cEHpJ0J+Y1fN
         e7oTRudO/m6vYijeBUNEwwyG09OL4BBz4B6e/b5HgLf2TZKWPAFpS9mmCLT1TVSG1AgC
         t3IfuF3mw7T768VPPtR5xQd/qsuwNjxPXhwnZMPC2Ly2zl1s3g0gqTHIH5o6WdouDOoO
         VFLdTfcSf2xq/tAwasTfC7AzC/WDiJdO9ojlmg1CiBo0ida7gKb54j1ZUzSvT3/FtBND
         htWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442650; x=1798047450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=UAbXEV+3LU8UN5TsVjhoh3+iXxFybMeKTzXObiUVRy/efAaCbFwbKlXh+VQb5aWb2h
         LLVi+T8ppXl/kmen487eKa2y8JB1TRn5iijHwpX45uN/dhaNrURC2vZDeirNr2870rNx
         LZlBNskiuNn1HGJHkTSBbpjLi3ZBUf1Qk+KYoj6zwJJM1tVli7e3sS8OjJaVhHjlAjVV
         F+hVebBbRK5+fHFE5K7/vf4WexJE5YEi89FpauVQTGLvR5Q3TzY5mMXMMQcMtv5eg84O
         pwYUry7Z6lbuiKVAp43d9v7fmXxp+B/cMPlXO3vtCcL+aQEU7MweTPTuBLSkzWywJcJF
         LA2w==
X-Forwarded-Encrypted: i=1; AL+hErF7dZykxQV6P4M0oisWitJvPBePtKtsEG4x9ctz3LNeDZ5nfptmXKF+CEAE9OvW9JGj7ddjbEAVofhs@vger.kernel.org
X-Gm-Message-State: AB4q+uH3OSyj19+svjkKxrJyia3jgAFClImZsoUiJx0LzRvvuC1wZAdV
	Ejd/BlRr5u/NM5LPEKIgSb5e9p7QAppj0OV9YenYayFtyCebdKx7L83S
X-Gm-Gg: AZFdTZf/56poPCnGcC6pvK/XhpLRLvjuxdKdYGmhWy5N4AcSN79jIcvtrZfIcY9wFMp
	9kaHXl4btY1x4wmmBiOKWCevJg5X8rT1e91aw06ghW5ZlV2Bznvpfh71wNtR0frad1nJNXYqGuO
	h+FilnhgYuChsCHpS60WSRJkVoOnoorGfi5Wy0F9Y2q//usZbVgjuYW9f9vgSiIfu7YpcWdKI4T
	Xc0hlBwRdmMhEB8g0P92n8VfwTB9hbBLLNQjS4cun3JWGC+NPDNrF/6WgYMZ/UslpOU25D/rs69
	i1SJGarxijc7haB/DpfyZfTwlqQvx3coe/05xbbXQYCORwU1nUkC+jtFcLczZxhNE6MhXd1K3l8
	am9XvyRE/Of3TGfhHJw19Hvq6RmQQpUSMluMkgs9PnW2ZfKMDq771rl67KaumM5U50CN96cltRw
	jgaZa+HGVR98xmRqbvM7Ds9LwkrqtSOkKdsvUEVaPezmLrVrdwxMlbiq4JdZERGihpJeB4fjuu4
	cnhs/xsFOamCKNZS9CiqY4B0K42CujUhf2nYdl5hfHdRH0goD2NJ3Fp7pj1K+zfU5gFLy6fVfYY
	n+JYo4dC59DV6aVN7EBKaPmbTi0Se0jnGkxSbhnUaIJI5gtKf410WgCdxJtjXGClSIOt4zSoaEf
	kuX3OwqdJD/dg6KQcNr5cn5p9cSWb7A==
X-Received: by 2002:a05:7022:b154:20b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b85922e485mr3141982c88.21.1797442650026;
        Wed, 16 Dec 2026 09:37:30 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:29 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:20 +0900
Subject: [PATCH 2/3] pinctrl: mediatek: mt7981: Fix names of wm_aice groups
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
Message-Id: <20261217-mt7981-wm-aice-v1-2-f98ec6b99943@gmail.com>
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
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1669;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=gTCjk2lxPyhXuvSG8Ep+ckb42t8mSp0FuGuQsFO8YhI=;
 b=/mz39SZb/7xRpzvk9/sgu93rGdfcdCvOGh2SalyRr9/idWHrsBoc2aqbq1jfk1Wxu5MgKtTkl
 h9OSGtWd5qRBV5kna3CPS0/WGUSlO0VWOikTDbGqiEB3b8WmZVF8Gmc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The groups are registered as wm_aice1 and wm_aice2, but the wa_aice
function lists them as wm_aice1_1 and wm_aice1_2. The pinctrl core needs
the name in both places, so neither spelling works and these pins cannot
be switched to the function.

Use the registered names in the function.

No in-kernel devicetree uses these groups.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Compile tested only.

Fixes: 6c83b2d94fcc ("pinctrl: add mt7981 pinctrl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7981.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7981.c b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
index 62fec9094..4d82c7848 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7981.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
@@ -950,8 +950,8 @@ static const struct group_desc mt7981_groups[] = {
 /* Joint those groups owning the same capability in user point of view which
  * allows that people tend to use through the device tree.
  */
-static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1_1",
-	"wa_aice3", "wm_aice1_2", };
+static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1",
+	"wa_aice3", "wm_aice2", };
 static const char *mt7981_uart_groups[] = { "net_wo0_uart_txd_0", "net_wo0_uart_txd_1",
 	"net_wo0_uart_txd_2", "uart0", "uart1_0", "uart1_1", "uart1_2", "uart1_3", "uart2_0",
 	"uart2_0_tx_rx", "uart2_1", "wm_uart_0", "wm_aurt_1", "wm_aurt_2", };

-- 
2.53.0

