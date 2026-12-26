Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273177;
	b=3y+RJuOdY47oy63j3r0tnuc2rZ0cxpWGA+4ByA5oos+6BGLyA+y6Nah7eKj+FXzZMi0q
	 81o/2exqLtW0pgYIjfRonQ/maRZVlt88vrhDGnQeh3VmoR+1yqraA3t1k/EvsNYcLM8Ey
	 rDMt2wiKYjoHnUDxd1yK8qruNJizDNScmLE4f1Woh9D2ay3ImXGmmYwHM/TKnt3jmAUq1
	 h9JXkwS8IgfY1AfQA+b4yYJiqKr7o8lePvOwjCAFWh3x92wvFwOKd444l67f/s4ULD2lr
	 oHzexJ0vJtMb8zsfIFvkG0KniLL7yJQgvT81uwbjJSht1BCrTPpHtQ+BH2oqJlspjjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
	b=5j5HiyBxHlW1b4yaRomcb0TZyMvL7gIA1IkhgIzA2MrSwYyTaYy65gLEfL4TDdP+WfhM
	 Erar/oFAw8fUOonvLNi9dUoe+RhfdFszflrlwZn3pe31IhZ+TteqT/gUoRz0WJYGcPQp2
	 4jwoE3+vcepjflnCUCRwHEtqNvkrdq9+NaYrSwinwxgAwuk5LCwRFUbBrkB+hqcqS30Ou
	 VJNBr/8F2kpZFj+SdbZd1m+iKUsxi6aTEAG8R4dLB4fdhaQxBPkZwn7Q//bB4Bm2rvbqi
	 ZSGbhpixlWeav8AycQcKPPwlooI4t3/CpvxbzC5jmNmo5ZPV8IWVkluCU0BANu0XoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BxWSjrSz;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F60C606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F60C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BxWSjrSz
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so443104a12.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273176; x=1798877976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=BxWSjrSzWJKGrHrZHJH6jA6iKe8//lL6s9Yjj7CGdg67zO6hGEn8fAVFlX2rYGGCYB
         W4NrP0XJkiYNJPNIBfkS1ByxEbJe5q0evYg19/MfaFXbvar6fhUIMBxNLi2+kcOR9b80
         RKIg1QAkUJLJBg59vfKuZ9ctovgV7t2Q8xydY/VXoWN3cNCaAdxkjjLQO/Y6gNjR0cnM
         1lc/Qp8vLy6M5pbxKv6GPT7xHTV5uhueL62bnD0KInzEZR48qiJMUhJv5kxA56Py5b6L
         WsljzLjHQ2pxX1iED8zeLV9NmjO9Ey9d4EDUYEZjWj7WEsZOAyiSBjh+FVbFGXuy9zxE
         13Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273176; x=1798877976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=IvzNhSmwzgjIUEoBPUPJEbY1p2ppQgGMtcLo5z7DONB8HpUqQzjF2jcFAk82EBEvHG
         mgLzZIyeMriUkJhTF4/ic12oVL8lD53djNWQ445GtHfIQFGHTKKcxKHXyy8IL6GNFdU4
         4Rhz6PBb5R6d/9gtA8RPnTA4sHLHky+7IoRi1n7yYDhSam32zaVJ93JmUvb5hLQvngN3
         rwdmwU/XE7aNQ7kKV5jkkQmAxBAX5hX484p8vcUlhIxtkDbeP+aQEe33kC1qWYdXk6Qk
         XCYmVEBIr1MJAvs/OMOd9Tvm+GTsDOT54GI8kvqi7uiN+7mxZOBamdPilLIgLJFwIZEw
         aGtA==
X-Forwarded-Encrypted: i=1; AL+hErHgsh5v7EoYxdh4JfAgVNUsuHtjEF8FavptMqe77kkmete0EDjozz16bGQb0vpnbmCbVUGFubu4baPW@vger.kernel.org
X-Gm-Message-State: AB4q+uE5R6EFaHKp1tCUob4S2pfK/diJRqabBZEpbWp7GE//AZMpNFuw
	rDQSUPUuOGhw8/94cSaV+oS0t2tpQnryX/nTbz6VxK3yuyhKXnXZ71DtsmqTzGr6cvw=
X-Gm-Gg: AZFdTZfqzASWmZtD/Ca5a3AaQke92PhxaJbn+Exn36m2PWFcZLNZzJQLtdYZK1x1LsA
	Z8joqt05FSEMSpd5wS6yKLu3pjjJFiobx/MY13u1KJVxw3A8rp3kthC7Zp4Cwut607jzQv9TAVX
	h7SXeb2IDj7XlHcIGYURkDhv5lbYuiWClMeKB0gfVAZJeX6y6GvbzxaUcNHcF7DRZNYd4NPzU6h
	awC6BoWsdTkJvwgRmFHXxDaELdH8EIlDy/uhxyowFOaxyrLLWBknbUeUiI3RU1qJwZCehZ2WS0k
	ltikhvkLoRGBj4TbvE3YNwYWE7AH7YwMkmt4bkedzESfQA+kBwJhiLFRaJMrGzQw15rZExbwDAH
	JBo+DFqM2ml8YIhCkeKxJFmex+TfySRC3YnJQLss09iipbLqbQQNk9WuS4sX75Rmh0bFUhdU3cc
	i7xsnujgsh+L+MX/XOr5Qe3kv0NgPq6AVPQjfhNFnTHnfhJrpjkwjU93Al4Mrr4oviSC5uCYS9w
	tGtu3podRVFD+hEZK3PUwKWd2lAXwiXcJq3DE+jjHMQ647aaX6mBTWVgNGWRHooL9AdQa4QcSmy
	d19fl4bQ8MOP4KouF8U9p4c22Yx3YTn48gzVr4DAa2oNVbksrzah/5hy0xj5nXhWq7S3oz3xVEb
	5ZmyLAeasUBusVGUrUj3bazXrmc57Btid7FjXbLY=
X-Received: by 2002:a05:6402:c9f0:b0:6cf:bb9b:a1ad with SMTP id 4fb4d7f45d1cf-6d2fce4bda5mr7962377a12.6.1798273175768;
        Sat, 26 Dec 2026 00:19:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:13 +0000
Subject: [PATCH 15/15] scsi: ufs: dwc-google: enable AH8 controller power
 gating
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.

Because controller power gating in Hibern8 loses submission queue
runtime state, Auto-Hibern8 must stay disabled while stopping a
submission queue to abort a command. UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
is already set.

Keep LP_POWER_GATING_EN cleared, as controller power gating during
software-initiated Hibern8 can cause controller register reads to time
out on the interconnect.

Keep M-PHY power gating (MPHY_CBULPH8) cleared as well. M-PHY power
gating discards bootloader CDR gain settings and this driver does not
redo M-PHY initialization yet, so enabling it can stall subsequent power
mode changes on host reset or error recovery.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f706427fa373..d13d7948ae73 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -413,8 +413,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	if (ret)
 		return ret;
 
+	/*
+	 * Power gate the controller in Auto-Hibern8 only. Power gating during
+	 * software-initiated Hibern8 can cause controller register reads to
+	 * time out on the interconnect.
+	 */
 	val = ufshcd_readl(hba, REG_BUSTHRTL);
-	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
+	val |= LP_AH8_POWER_GATING_EN;
+	val &= ~LP_POWER_GATING_EN;
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
 	return 0;

-- 
2.98.0.rc2.307.g244b56dba8-goog

