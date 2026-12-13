Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189486;
	b=hMIRZomzQ4rWjBlt4Kwx664rSpCdp6HakScJUyJL/cbFQ/OagiUNbaMTSeIxdHTqJ/mK
	 +ARnf9KAiU7CkaOokqE2kP/tKv9n1BSDfrlakvAspPuWlGtSWFb9BUInNDD6fbD5WXrdb
	 IQ/Q81R5v1cpKn636pwCUrz9oDLmW54Muq3tOcDa3/d/7tCLlMciSYytvHo4pV0IYc5e6
	 ZQzCk4chFh+pcseUeVMTplU57KSNJDzBbSYs4aS9ufPrmjeZWW0AmV8sqsdX7LHCaqDGV
	 Upx+SnNxJpcSaLdY+AeFBAdg2Jicx0BIAfamreCFdiAfVQPBTQ2b9GS+I2mNJfoS7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
	b=4asS+2rY5ceij4AcnvdxXXVcXT8xYmisD1JQl+dEsmgxplXAtWjzNuVfMjLnjxGIJHFk
	 SKQjhjSkRQe2wfA09RPV5cNP2uFTPa6pLyFsL3b/icfwn2A5EmM1VnL5wa9DVHojwKO8J
	 2njAE6hS2vH667aOB8ur5tropPInJeG7CPNs5+8qspOv4thkAXsQ5hFu3SP+sWXXYObEf
	 FPaNPZLIpEOsAsNtwE+PJkaik72AS8iA66jLVueY0ryMIKAObVfvCjIq4qqSsycX84wMy
	 JiBD3x25nWQVvLPHB9Z5uU657+Gocml5ze8d82O8X65i90cbNeSfBaN5wIgPRExQxcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA8bSSrL;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41661606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41661606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA8bSSrL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b3524415so262693eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189485; x=1797794285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=VA8bSSrLW+wMhVrjOPqN4fGwaPUr5PPj+aQdiFoL7Ki2PzykhxvMWajWZ6wxgbgc9W
         Kwmqw8KtH53d8LbcEpmG2eiXMDg79u0PLDFGmAQmmdDBs6mjEte7l94HoZC+aMTMU1v6
         NYqIq5LiDZzk3Wdt3JHf63FFmVAu3DEyEE+7WpSiW9vgc4tKFqgplzLQR6UcDkOclJTl
         SXLeqR2mp+Wl7lwTY6wJt/N3gFXEMC7uSbZoBo/TxqMXYNsWVAVlcPt1kS+9srknW8GA
         Qz1DIovS6WaAE2RNLybQUQMJvDob3e1BOxJu5DYBrWLKPAnQKPbpL8q84wIIvci1j36L
         4ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189485; x=1797794285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=isr3JJsmFU4URznqjBKrb92EMtutFxL/CSylIs9L11+ZF/8nRi6yPpf+yA1a8u4Brw
         uM+j8LVOvcC/8X5LAkur6dCkZXEXu6UJo5pcmgIpIA8lddPL68W4sfi/bstL3vHeclDc
         DvxRjJ4oAkQ3HLdxn/dZm9lJJZ0rr5kqVAWqWsXzfcYdjKEGHjB12eRNZ+Ys+yFdSE+R
         IIAq/Tho6uF3gp0SoHtXybI9QKLlu1b4SA0jUGDQqPidW36cIc3werseYdURcdweBP+W
         YtSpeGb19SR1lNzXu3A9vGTxkbVe7uqr2XCFkvNzukuJtQPM3Sd8o7i5yHeH8EMTOXgz
         7tUA==
X-Gm-Message-State: AB4q+uHnEvnpXGJjCZLaletaMvTPG1saZfH9MGXwFNl1SM1prri3eLHF
	x6G1cjFcgVLU0YVx4Eu9VS++Q16ZZJnP/wQw/99ExFR42jf39mF9uAG28VRFgQ==
X-Gm-Gg: AZFdTZco88Kxs7/JCBnntjBtXcsez1hApvuiyEb4KC9RYRaLjSmWxpfwpTWbGbLRQgD
	qg4+wjFOgnVAJu5+pVFkTwk0PLOaIsjzFV8Qq39tCpXQQl9m5iuACZbwU7cUHm/69u+vnMDrCqY
	idJaCieh3iAcmxZJXs7A6X+SE+x0LXBBJIqK9ltHAF+yqOmJ0sl31YYh2gQCJJzMAEctNT/pwkz
	bnSsyfLnfuUAcgMroErrjPrtezNaOEv9q0veRvPV68UD9ZMxbNqLfi9bJarOOxmX7/8DV/sp0Gh
	HyLrFAiGS+mzzq79XD9ZJ7vCDHUaWXMCz0FHHPwKkM9aQIpMSVcW0+/SaJllut1F3y2r6maH8hk
	z8k2flGz059yYayiDgeBJ87BZKgBP60guoKXTzj5VMPK/SFfVkeSYkZVbKdM2ln9AegiijbZwqf
	sbQ3ECNNJgxyc1pM8iiIfI4wgMlmxrMoNWvVLDNrVGh3wGwlb6ZQ/yck8t/bxF2tTay+fgW//xQ
	ytLQxkltkSqdAzj9gpQU+7agoaexmQGP0sD+UZMV7wVdAqnGXELTaco4HhaZsJ0a9wOMtVcWS7D
	TVDdLLoxe/t7H2n1v8OseThmzTcF7+Bottlbv6ukYA==
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr10411614eec.0.1797189485325;
        Sun, 13 Dec 2026 11:18:05 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:18:04 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:49 +0530
Subject: [PATCH v3 8/9] ARM: dts: ti: omap: omap4-panda-es: drop redundant
 fallback compatibles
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
Message-Id: <20261214-ti-omap-dts-fix-v3-8-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=897;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=SmNs409/H7+v1efIkeAHUNJ+HwrPcpf9Bgf7WKxy1H4=;
 b=p+SCJ1c5jMfh+6QWgtzw81HQqRUUBQAjWlN1z+nID42fr+RA1gxOTqKGnEGNc1Kz4H6u/tGYY
 4dfKVpkJNsHBq4EYcb7mLR+S693n6vR9u00IMNNx5fGQDz0FOPtw+gT
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

PandaBoard-ES uses the OMAP4460 SoC rather than OMAP4430, and no driver
matches "ti,omap4-panda". Drop both redundant strings to match omap.yaml
binding.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
index 70c609811d119..2c7de0bb02d55 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "TI OMAP4 PandaBoard-ES";
-	compatible = "ti,omap4-panda-es", "ti,omap4-panda", "ti,omap4460", "ti,omap4430", "ti,omap4";
+	compatible = "ti,omap4-panda-es", "ti,omap4460", "ti,omap4";
 };
 
 /* Audio routing is different between PandaBoard4430 and PandaBoardES */

-- 
2.56.1

