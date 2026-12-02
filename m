Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207676;
	b=RL6c8Kucp2P7RBBdmtzb/3rx9UentXg992RPkfLTQCvjtOQXRGlKciZ0PcWSWpQGbNMh
	 ZQRm7xa+rqT3fs8l+nVsFV7HsNWWKmaKA+KayFgJtfleZZ4aLE/4POHmCV1nxXloSLE0O
	 rcvCk9md5MS71TMZE/JnF8aprb5Xb+0p22XezLXXzRjgORAdB3cd/FcjVWcZhv+5zzZNm
	 sTY25zINNWnVgGahoZbFKl/uDR6ObO0ghe4vBhlVmmLqcw5BxgBdv944mZr7benZYD3pv
	 rb0VAiFLQFs3KbXbPL0BPMpvIbCj4sq+WR51a3keT5v7LwTpLhQS9D5mWUZmFDAqfAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
	b=1WYz8kZukixRWWL5mDECzlZsJPLL3ss56+SYkwmCBTunq+0v2lszYmvI/gWD5Goxejav
	 b+reFuV8afW4/1mCpl2f8Z5baIu37n2k6tRyIHc967gAB9MObUYV/HDD/QZyJjz+1qNoP
	 4c3Umga5A+IFujfXJfJvjFKFGHDeihN5o3bbL2GeMNRRMgdRGHs6PUg4Zh32pPLMhdJsZ
	 23LS95CHZjnsOfeqy0wYA9bjCd3T4hVEZP5DW+RHWYr22RA/MATFBUV2nqJFl/GiCKXDW
	 baG+FXWdiA8qED1YbixzPHUQt1R1AmnUyERgpS1cbREOmW46DWUUH3MOhX0MrfIrRGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604D0606A68E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604D0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134596975e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=frQ6rybJMPHDoaay0CTL3Fcysi7l9J/chTddTAWpwHG6my/uc1p6Q0YVsyafGKMJl7
         mfVa6IJiH81bnD6f/06UmtatIBx+WhgK0BOR7rNk6L9XJFW8/AUlVRMc6WKj8PuhGXxF
         dtL0po+mWHj6m+XxNYK1x6zbN7iZJxm6+/9z0FzHzjzx+glHHorNQfed0sHDVoHBGb9n
         X/GHNW8LPqjEmFn+DvgJzS+BlDdmrasWVlmES+l2T94Dalsdcp4w54ZHtgCbb16wIJwt
         9MHRH3fJgkt75rHejWZ70NNlOdarTGDbOSdHPHvx4LdMj/a36zocZQWlcNqZxCftO5SN
         XLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=IGStzDedeuE+vGzM07Yrh1wUbcwCNZ6UEqIhgkzn0VBwr4QiPBpXKIQ+lC7cMNAJXb
         FZetJ+f2UrYJ8XQW874HbLtD3/06iKpirwwai/T/cPowTYv8RQbJVctUEpUZCkyJCUAJ
         a1pXFnN2aWCuooM2EHokN3q5+UPW/L9N4m26q51EJ6JIPBSq+WHnDUC7FWifd18zqw2x
         wxQNknQPi9AZ6kdoIi3WJbsOhcTtJZ2xjhT8bVioUO2NlZjbCOJNfYmHimZajeZdvpGs
         plhzSj6WfArF1h9p3Ncym8+6Ifn/KbgfB0xcWhqndyR/P0vuGg8ljm7MD+IrbQxg4Q44
         gXVg==
X-Forwarded-Encrypted: i=1; AL+hErGwlT+7uKmLvFYnE97N7+Se2JEf8Qk4pLtW54IIZeMtnvctlQMZ111IYUGAoXAGv4djWoh5wHS32vHG@vger.kernel.org
X-Gm-Message-State: APuU4Z/dhosK3MtTYS2T78DamCu4N0PKLwfyn/k71Y971NOQ/MErAkjK
	IbcVQDeDzlT7WRrxo/BDHDIqYefh5bV+ezWmzNjSuzSc1ZjG+fUIM7gdFL8/9wvGS8I=
X-Gm-Gg: AZFdTZee2noLMBUj+CZDUbw3ilyj4ygPf9Sh4wyE6Y8mOufqcuAU4FkuTgSQktoUzAc
	dGoSfac9rb2ClRSO9t8QP6e8sYZFwi6dgKKlrWMR6HHLYLf8yaFjVrUovZYf6Ud+MRcnfDc7YTx
	uxd9kdj4atB0iykQk4uIGsG0wk9hRCkClOnIrBh81U+NBdwrs1yOPNNoKVxOfVX7eSo8RSKz85+
	ZZVAwa3LhYhZBF0CLv9Glv5XA1MX59JEPPci534dPPpFLD4Je0igujc47fBOUGTKhWe2yIez96S
	hcZjTb3E0J+HPqNlzidXdZmSMEvVaiLLKVPFCMwXUbERh1ZMBcNRMzVHcHbHboKxfdJmRNjQRfb
	8TjPzlcAUA0zx3eNzZzWi1RTTxSnUm8X+e8kdewFCUapkEksRV9BsIb8jnpmVcnqep06SQmK2ZG
	bKbeHeOlm8QkpBibrUgtZLTlao4pPY2uf3NOB1xxSRX1uK7kngfHz4tzvmFU5QOMdOzKt9IzOZj
	y8Xh07SbQWOgxR2YtgCuPO63y/gLBS20CkwnDfck7zJhlVHqXcLC7Q/TEVXZQ+EU+iD+CUPRXwU
	pJx8cxD2CtsPq//M9y1vyUNiFE+J1GStZPuamL31t3CbjAUg8cByaXhZvFEudg+4kYQhTYwCRLb
	rENn9DgnP84Qdq18kNHYg9GRhyjqXvxNkPmnriWdqBZ/u5ifiUuqWvdMBxsgMMQkOnbPtroVctp
	JOhCJtrIowmc74nHtbCYpxJzUqYnXmb5RucE48CSpKpKUQTppnYFFz8dZX5hmKCfeIRQ==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr738466395e9.27.1796207673688;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm73265733f8f.56.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Wed,  2 Dec 2026 11:34:21 +0100
Message-ID: <20261202103431.3727508-3-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.1

