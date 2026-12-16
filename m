Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440398;
	b=LcVQyC8IXxi+12J9ISv79B46zsGcodkEqscepVvgb4xfAGtcxwXsYXWM4XM0jYnatiZn
	 2lmXBBPBiZ+3ODmtX2taXAvuZyvj4DJxy+Nuu8z+kjl/jjxuQrpF4CBkWHIQw6Z08AvZr
	 dI9dpeoN/846g0O73/uBDZqde/nxhfpey6X/2tlVOm9glYPGUB6iSJVTeLg3rSGXdpiQd
	 jolVeyWVDDMc0YHF9cSDsqgrw4XMOfaKefBEqleKXc/N6kKRVTzvrudwxiV7GFhy5sxlg
	 R5ZpofO2tA7lZ0Sz1RfoIX1CgwMsKeqRJ+bldnyetDWtK49RKqsuWG9NtGMTCtiHGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440398;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pWCbqpEKCe5CD/zVpJrvBhHUoZvnZOqSg+LoFrxtsFk=;
	b=YGdV1JHgVRTTYQ+qsx4zFvdPkb3hk2WqoeoPK6JhVq85df9J1TiRAAiXANGpuYp0J/Z+
	 PXUcSDQ+Mn+tqGuopsnCOSIhZyx+KXVbIpaE3BhrYukfwF5Rmv0K74sZJpDvUfKsZayYO
	 xmxKq9q/kQ+4RmU/PuxMy/HnShMIj8x2FIE2EvSdgaa6mBbLQVqOp6YxjLn9FVABqyPZQ
	 MvqIcilxPqWKvBHEG3GTZa6839reZPXtgefmJJyJ/PL/X02OVBAtpYQhz4F8l11f0W0kZ
	 l43W3JlPmlrPUuS6o5yp3mDv9sNIfPlUqROiDB7zmzVp7VoIwc+9beNIT3b15UlfOBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ij3d1Mv0;
	arc=none smtp.remote-ip=91.218.175.11
Received: from mta0.migadu.com (out-11.mta0.migadu.com [91.218.175.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D16606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ij3d1Mv0
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NQAWa97EbyHfN6k3JKcAGd5wmJOc6Rb05gyA+8G46tU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440395; v=1; x=1798045195;
 b=ij3d1Mv0k6birWIstTquc78dlbk3IXob0zg4qKvYLSifbswgjWZPgCVAP07ESVFwfuc0qlte
 NPMb+ZqJ171dAguqa5TVDzLO5F/WE+nRfhKkDnGqxDA+w2M6ZJADGowcVxXmFX8s3SNr1wS/wfU
 LaC+OpBSaGhD9y9zRRpzfP1Q=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id afe4552b5e296dc1;
	Wed, 16 Dec 2026 16:59:55 +0000
X-Mizu-Trace-ID: afe4552b5e296dc1
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:44 +0800
Subject: [PATCH v2 2/4] pinctrl: k230: Select GPIO mode when a line is
 requested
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
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-2-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=2645;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=NQAWa97EbyHfN6k3JKcAGd5wmJOc6Rb05gyA+8G46tU=;
 b=1xFJrQ8AHzAdKKVCIfbhTIGEMR9ns45uYIJSwFlAJQkCTHn+xZwXWlnfw4h8w1DDcRLrXxWhg
 B0kA5EkQe9GBrdhkK2B0wKlC5zmHvouUG+dkQddQ9pAY4aIm1LyA2gU
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Select mux 0 and enable both pad buffers when gpiolib requests a line.
The DW APB GPIO controller controls the line direction.

Treat a nonempty function as GPIO when all its pins use mux 0, so strict
controllers accept GPIO-only DT states. Return -ENOTSUPP for unsupported
GPIO persistence.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 drivers/pinctrl/pinctrl-k230.c | 44 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k230.c
index 668bb3c4dfbd..48e9fab6a8d7 100644
--- a/drivers/pinctrl/pinctrl-k230.c
+++ b/drivers/pinctrl/pinctrl-k230.c
@@ -20,6 +20,7 @@
 #include "pinconf.h"
 
 #define K230_NPINS 64
+#define K230_MUX_GPIO 0
 
 #define K230_SHIFT_ST		(0)
 #define K230_SHIFT_DS		(1)
@@ -356,6 +357,8 @@ static int k230_pinconf_set_param(struct pinctrl_dev *pctldev, unsigned int pin,
 		else
 			val &= ~K230_PC_SL;
 		break;
+	case PIN_CONFIG_PERSIST_STATE:
+		return -ENOTSUPP;
 	default:
 		return -EINVAL;
 	}
@@ -458,11 +461,52 @@ static int k230_set_mux(struct pinctrl_dev *pctldev, unsigned int selector,
 	return 0;
 }
 
+static bool k230_function_is_gpio(struct pinctrl_dev *pctldev,
+				  unsigned int selector)
+{
+	struct k230_pinctrl *info = pinctrl_dev_get_drvdata(pctldev);
+	const struct k230_pmx_func *func = &info->functions[selector];
+	bool has_pins = false;
+	unsigned int i, j;
+
+	for (i = 0; i < func->ngroups; i++) {
+		const struct k230_pin_group *grp = &info->groups[func->group_idx[i]];
+
+		for (j = 0; j < grp->num_pins; j++) {
+			if (grp->data[j].func != K230_MUX_GPIO)
+				return false;
+			has_pins = true;
+		}
+	}
+
+	return has_pins;
+}
+
+static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
+				    struct pinctrl_gpio_range *range,
+				    unsigned int pin)
+{
+	struct k230_pinctrl *info = pinctrl_dev_get_drvdata(pctldev);
+	int ret;
+
+	/* Select GPIO and let the GPIO controller drive direction. */
+	ret = regmap_update_bits(info->regmap_base, pin * 4,
+				 K230_PC_SEL | K230_PC_IE | K230_PC_OE,
+				 (K230_MUX_GPIO << K230_SHIFT_SEL) |
+				 K230_PC_IE | K230_PC_OE);
+	if (!ret)
+		k230_pins[pin].drv_data = NULL;
+
+	return ret;
+}
+
 static const struct pinmux_ops k230_pmxops = {
 	.get_functions_count	= k230_get_functions_count,
 	.get_function_name	= k230_get_fname,
 	.get_function_groups	= k230_get_groups,
+	.function_is_gpio	= k230_function_is_gpio,
 	.set_mux		= k230_set_mux,
+	.gpio_request_enable	= k230_gpio_request_enable,
 	.strict			= true,
 };
 

-- 
2.56.1

