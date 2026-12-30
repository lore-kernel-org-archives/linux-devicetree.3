Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627404;
	b=NZJ1sTXi9CV/rBgMH13ndrQndSw9zJuwCNsz6SbMjXPa3Xj/IyJWLJR254GUfDyPFjrB
	 8woPwUCDROzrHlRhgxKc0/9jfsOnJt8iFsdyDVXCDz9Hou0uDKcBXCQ/RmS09C3QpCsm8
	 OOJKRXRlwbvzFpALFm5G88dn3DC2qAIRpYbsg6fTSn3is2EQbAF6hfAwGIq9vICdq35Wv
	 mtyeraTigYsi7c0OaXAWZ/S0fO2mHP4HehUiDW0Jj9kh9Pc4GY3YCanWB+Bxm6IWLkXR5
	 Q1UqQsTfXgoXKnT3LIxu2qwovlTZg5cu8BYqX25vqCNam8yKEbbilL5CRQnWPjK0ZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
	b=4M45uA0pZYqmK6HJ1kqBc4xbfQdKVJmi1l7UNvPTU08J+Bp5ouYug7C0CTcAv8eZy5xa
	 hhi48TuOxWn/6Tx0/jBXpIVF3P1WTwNv+hT+tqSq/z/tKd4UPZFon/kHRnmAl2sgX34Vi
	 PRXwI2xNNkJq2dch/aXCt/BJgSYTly6JuGHATMKMJ8Sr2bYcvC9K7bGNQn7mfxI8ntLVQ
	 92njLtGkw2DDPeGfvjW8ChEVaYpYtTFFqsC+RikwUR8UcUtkOwK67VrTFGwClRnq7rHJ1
	 1gbBnzQy8LnULaWLc8V2JjdTvQOGLcnWv4MEql2C97OZLJ+rZo2EpwUi/d5Ay+kJtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JLQlCGJ9;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3F6606A691
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3F6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JLQlCGJ9
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5a81651150so156026066b.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627402; x=1799232202; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=JLQlCGJ9Xp8RytBqoWyLU1GoOJF6h4bVA0N8c9/fJ5iC6fqK8/l1cmmPWAmHOZBLWF
         SVWTiUqdUqKlEy42UVC/eCPw0BRa+9y2JT38CVghu6iJ0CD03MlOmD9geYxC43haCrA5
         9B/3AjwQJKOdgLHF+q6dL2Mb8rcZfHLgzqtNe+sq8Vk6qksbrLL6ilZKn77Z3amXv0tR
         gghXeZ8bjSkqYHV/nxx/e2e92Dc//BaE0E7Sj7PccN0Bh51EUkgNOVFXX88B1QRrf0Ew
         MGae5Ghbq0qMHzLsQi9io4hejcCUVeDY1oijVH3/G1FMUMo0hPbMElhbjPqum7fB7NVG
         Y7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627402; x=1799232202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=h4lMpqlWy8JiHfiP0HTjZBgwqtzNNLwaFyrS3IFSw35yJl9+IPaHq6krIJru2HSXoi
         FO38SsK1xJ6q8OMdixpp9ul8KXfJGwUqjCnzNvTgLDr+f/OkJcJicmT9aFX8LB+rbpQs
         YiHzxEiiv83GOandBocXHekm+MRz7HIcxjn0sgzvufz++/1FyuieSjQYIZPbjUhhn/wm
         /pq8AP2XUeOHP/tRDLfbsJv4DCMPWaVSuY8Ts7ZPGY2nLKpcZa10xCYCTRna+8d9zJaC
         CL0/R30uqbuwh6d6AFEpgLbAtfzGNgh792vAqvRxURIrvS1NafSv4JWp2WqJD2BNDiup
         mXyA==
X-Forwarded-Encrypted: i=1; AL+hErEJC3iD/CF+ZCK0O74wBWSicroWZxrp4wkC9R6z3xkZkbMjow+cPfN5kVU6p13+rm+jyk7pMQ2039im@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSVu/Uy5gsuXwvxMuCs9RZSDO3RM8RufpZyL7pYuUGx5GY4hv
	0gWvPXMq0UNrDcGMJDiM6fjiNMuLjWcJ4WoQ9zruxu0jDb6rvX03VC4nB1ovsGkFXzWlebet391
	1+6Fdpmo=
X-Gm-Gg: AZFdTZfi+y+Vnnlj/RtdcS4HfoD/gkTb0Y/1VryiclP27CIymOJ2Jsgv29ftdQbD2W/
	Q1jK4tv5mN170y6rBnDg7Q0bjHgCLN7rtq9sLLXrJmaAo0/+tLlb/aaGxU2KyOIy7V6xSwekLcu
	AFUtszxClbLztHXUpL6uq1nfj/BeUOYrHQ/Tu1hfgO0FZUSx8GJcU3AjcI+IyvC5UF6fY+SuIQp
	3LsB/ndmH+CKDKLn7NVIHUV91tsdgm5uqVPanDqJencNAFqJxQF/KfzXLqixtJju0oTRtoSw3sr
	QFgo0ylXqHLhqsvUODYOdQhcL/Wuj4GTNxmGsdSa7gjzzuBmkxqw3fcrXQg0hF1LsnbCYT2xMXO
	kz2u8fHglFgElb8pYzAPmJsfZ4N84/G6Kx4j17VCdVKerf9cxDCxSn7BXLJ+PlDKBCha3AqD/f/
	kW3DKp6XA9nLX7x+u7/vqX9UO3Omogck7/nwHGqR+rAJq0G4cKYAEK13OIZheNTnyOkfpjxSV0G
	7d49qR3XAH9h+JYMDuoTKbhF8eLq8LaKpCtCPeJgY3jHJP27ZcIYIeUOwVbeWW+FRkTAFdU6CEF
	/jVLMhP63rQX8OSCAWdyUeEOT5w9LjjUdlColpEYj4YZtkBz3ihBlbhQf8uhXgvNqCXMlS6OM/U
	W4NVXaASa3uIRsGL5u2QMnu2VKNFlBJf3U6EdPbE=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr1582266966b.13.1798627402204;
        Wed, 30 Dec 2026 02:43:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:20 +0000
Subject: [PATCH v2 15/15] scsi: ufs: dwc-google: enable AH8 controller
 power gating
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
Message-Id: <20261230-blazer-ufs-v2-15-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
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

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index bba31304ff62..c91279a1b07f 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -432,8 +432,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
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
 
 	/*

-- 
2.98.0.rc2.307.g244b56dba8-goog

