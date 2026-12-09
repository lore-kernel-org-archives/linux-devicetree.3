Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811867;
	b=uCEXmfx9K4vm08DAo4kl8VQLnIid0gLU91q13wDh2YdGXsb1FrbBXrY+vNWF6PM4M6C6
	 +cKqMf1p/3RlO5PjmYpvJgRMXik3XD5mQtJJU8t50y3g/fu0LuLWM1m46fKwNbxigxO/j
	 CaFIiD7VkMklEGs4q6b3MJh6ITCWVOVwm75Hv19reC8bF5HbKtuTuOMf6Ft2u9ERQwFvj
	 LvR1h1Dl19dwQoPusMvROwpY4aM4NvvOQgc/8Z/hsBuMSTHalA9rnCDSRu0aHIccRNZnj
	 u9rnZ8nIHPQHLrTFncShKNC1K7etzqspmB93lESabyLQE57Kk2+K/jHKTorSv5r+vBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
	b=SD76FQwYoltRah/qR4eftdPwZKgDFv8uqQT5tvCnA7kfjRGT+o+7d78WSoZwbMEw9P5l
	 xoJcCxHzRB62pDhIxfDIepAzbkJU/9QhQLu1SyxX5FXK2/PSIwhfShwWcvJYbWk6RdMUw
	 0HCJPNyy8EIoEXJQGt4eXrjDxqTRwLzP914A1BL7DOw2QS7Wye05uUdNpWV4Ns5sUktHk
	 NpsR52REPVvLrIH29WTFrNqwhemB2l8B0rm6Zrg58Uo28m/6NfaOzfXpMgIc0taw5FVHE
	 FbKUNF6d1RqccRjIfqtMErc2fCdPWctQxWI3n6Pd14CSUfEGdKpV9yDTWa6GIiOwmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54F7606A6AA
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54F7606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so625440f8f.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811865; x=1797416665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=nj0Tiew2FpTHwOEBfcbCFaxuQiSFToOLBHSBcrHMBiH8AyHFX6lDk6UILUCJ6uWQ3V
         pEiTqeX6r1CgpcGxWKq6MQtcYBZ4nPNHdhfyP+yM3kb1TMCxUqE2ZB33BIQP63JCJJaE
         fdjIj8sT6wF4ubjSsuVnt9RlzpN6Sbk/QUWRSKEB3HKho2h3Hp5ECvg/hQfSkrio+GtF
         AvRN/I5wB6lqQMu62LJq2SFeGaZh5M/eMmy3QzrzTEiKLmm8J2pAnnsXnPHOWIQy6Ilf
         W1pZZsr9FHkRAI1ONvRxbTOE4POH7a+igbICXU7mAD9y2fIY3OLHKpGosngC1ylbA/2i
         Fy6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811865; x=1797416665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=DL7eLet0obm7n7l4x6D5s1jWmeEqDs1XmVkeZWGN6KZ0bdcc4iZ6pWxYjPvyDJFW5A
         ZoOHGLZLk/McdorVopxiPcG62eMpEQl4j+iuuvu28MYlUObIuCnziAGfVYB0azNi1ps0
         8bazqO8lNGzWcjqa8Ls0DjPL72J3B7t4s3x6+TNnrhXuc4l9ENcNsEjTJ+8Tg4fiuuww
         rcCkk+z6ilENLz8DxU6LsrexAdADjAiNuKZ9PFRph84EvLgDIcX2CyBVWpPGqALLgIOh
         tQVoDagd2rvw75npCHD6tb3b5fbYPLb29guf/JMgFj5c7Yb02Uco8aJIV3IQSuaqjgm8
         NzjA==
X-Forwarded-Encrypted: i=1; AL+hErFVlsVh1373dzLp8J8mfOBk+fvN3Ik8ufI1iyaCs+YI9sdjTmnBFzZjRm1NJI0BOpe5qwL2uPWcGE7c@vger.kernel.org
X-Gm-Message-State: AB4q+uF6U2s8lDtWlp5nQl/DHERnbfs5+UEwSWr6jGwUfqcSOU7L8YJR
	Fj5v+la7TVPiMT8av0cDhyPFHq4Zb0IPzr5/umJOROcRgSI0YZys4zClrTXtAqkC
X-Gm-Gg: AZFdTZfksCEYFBntcTbUAVkvB8FMFmNVEBo1g5kBAV9iS8s1QD6LztPvjpAJwQzI79f
	26T+weXdySNZl+OuF6pezACjC9loA6bHnKpSlozjkIkDqNSCKblLUsbwgl6od+NgsHuhKjqrmdC
	ofIDUMMDKIkaitcf8s3KBSI8gYWONimTe99F/UoGMhl4Hf2JZk5C7DcCGGj1sro0R1OHeJRXPgQ
	0Aj+Yw5F0ZKBN0gIW3UYutMPP/Rs4dPWlHpuTHfVTn94sfduSirRc7FPK8wEacVoTq8IcOqJLM8
	5gBsP/jaWArk9EGZJR2bYjE3lAMZ89zhaXakdx0viN8TeH2c312CyXrq9aLZUX8TNu8MnJw67i7
	7g0ty/wJTaJTVcuktiunOgiiATUlzNLZIuMpcxhunVVGeSZlf81iKmVZEyxHvv37hpADrRnDSVQ
	9BRzfpoO5EvzvNeZQb7gt1ULuCCd7WTTh650Btrq6bE8xoL7AhRINT8OubaGk62JlI1UxrXIcG1
	1pfYLYhSGPTcYyw0Gx981qlsdUCSZHkb7n5E9Hgr5t7feU6hXFwP+W/08X1fuiUfcBrFERsqxGb
	4OAcxll6EYkPHhCW5dVskb+qbN+XI5yCr0DfKvo1aSHuXgUHu7Lghr1TTwLcHkyrO4A7ukIc9J/
	W5B9dmteIkddU5zrzCxRWYmHQ3qD9ig==
X-Received: by 2002:adf:ed4a:0:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4e04940bc45mr3559407f8f.32.1796811864978;
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:18 +0100
Subject: [PATCH v4 3/8] of: property: fw_devlink: Report unsupported
 supplier linking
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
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

OF supplier linking is deliberately disabled on OLPC and Intel CE4100
systems. The add_links operation currently returns zero on these systems,
so callers cannot distinguish unsupported linking from success.

Return -EOPNOTSUPP when supplier linking is unsupported. This allows OF
unit tests to skip link assertions on these systems without exposing the
private platform-support predicate.

The driver core ignores the add_links return value and marks the fwnode
as processed regardless, so its link creation and retry behavior remain
unchanged.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 3237361704d6..34609b8339a4 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1714,7 +1714,7 @@ static int of_fwnode_add_links(struct fwnode_handle *fwnode)
 	struct device_node *con_np = to_of_node(fwnode);
 
 	if (!of_is_fwnode_add_links_supported())
-		return 0;
+		return -EOPNOTSUPP;
 
 	if (!con_np)
 		return -EINVAL;

-- 
2.43.0

