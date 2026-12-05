Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491374;
	b=IuoVIkJjwS8GGcK0EEYstJkUKAmZwnDVljDRNOR+xoTyoDKYIgC3SbJ4SSi9ZCvVHboN
	 lVMNCJ5Z0fGStdgDC/Ptu2miVOYySWgoKf1CQSUS95p12iTHKxUn3mLu3jmgHZPO09gXO
	 4Ij/SuPG01Is7xDYQzwXx3NTG/7aj2MgkwW3RHEDSbvReitzV9xoosBcohOJ8tBHXU136
	 siLM7Ne42UZvsG/CL2eQ9ikUAmY2jJ6SGsHl56qU040bLCjuvbUKeoFhZ1NqCL2Przbb7
	 VQs4Q0ou34p3nOZqugl5k0hyxvgQrjJ7avP3emQ0FNyl/oyWGR19SuHraT/3njNNW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
	b=CHOFXv6/s8LP7DnqC9I9h0FHaxNemA74fwB1dqisx2/becOsHMsst3PVQ5Tw5A8bJMpT
	 KtwLIEAqnwjtXh6099ouXLmDOUi8mpabsVoj7yFB5lpicKk44Rhcz3CxBOChGfQRjuyUn
	 1bZ1HPeoPtkpprjfMSZll9CH2L/RuTsqbRWDMsgf76I/+d0hqOuoekoewa+IpuHiIrGL+
	 wgFIAAX7VP4c2Vrvu3PAqJU7irIHP96vePgNDXliRSgATpJlxis8znquKmDUeCzZP1BF8
	 ajnghX0ZwA5aoOokbC78LqF+OSqO7md3BBKQ6HEr+qR9FH6fJkLR3yPrNSRPKIhxHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FOc/jDvu";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AA1606A334
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AA1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOc/jDvu
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1110999a91.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491374; x=1797096174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=FOc/jDvuPIpbhMSdPjpyNeV2w7RLk2wAfnbKX3dR19KU2UvQQXIHWOOA/MOtuuhBx4
         P61A0H2eLCd3jeNL9O7f6S6CVD1i4GIsDetolN2z1rwXFEhNwEH6X/4bswG7h4JaDN0R
         S4N3ZyUYWRbYiya6AV7+RMZztXa5rT9Q+ndZVU+4CECdI88yE+wKm0aV85P7VMfzngB6
         /adli4PETyfyqHK5DdFVRrErK5sC117jiq9JTyEK5+ZnZRvMRmbMaId634pZ6bY2Ukap
         YILRtaJ7tNsfN9fvg0S/hhlryOWjlEKCCjNK220qBj40uay+HIL4Xg9KYkTH5jIECRgg
         qPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491374; x=1797096174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=bsU32hkKLTTkrTScQFI7ZM+ir/wZPno+aokuhvGNMEY3X0Uq1ktDCFQSRqKIWONKBP
         fAmMf4hqLsu7Lk4lYYsctgdk0wtnXs2LtlzD5cSrQP67Atk+kOzLFvFOz6k7PMPWRZ+R
         T9EJO5nyf0DdLo/NN8rxT/UxtMzD86AFpt4ncvPslarq6ba6k/HJuCDypC8+xyasAqWf
         uuuDM50VaXsPf9TG/dhwiT583oW4Xmuq1a9fcZzYpBUb/UJIZ8DQCy73x0qi5mQchO6w
         nOLzWuDcndEMSGmq7Y2nEqDnLy87rMLH/Htwuu4yj9ydL16Sxz13oqyyO9N1AqFgTWbq
         pTxQ==
X-Forwarded-Encrypted: i=1; AL+hErFMboSYRmxQYYZP5ITwC0rEvH77BgJmwskz39JuucZEDgGuW8sFbEjYwHPw3A6/hQySlfMhzlD16/qa@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfd7S3hcre05wBL4XWS7+s2hqk+T8jS5eUWDiyN72DNgmRGTP
	qn8k3kxrYcNs2Ts+xcOzGgqEEQeahcMmjpR/pswBsqY8w24iJZ7mymjf
X-Gm-Gg: AZFdTZelfHkuoqfthkSQ62jnSza1xtOtHN+Cpc/HgXRn4HAP0BymAjkvvqMC69t3//v
	xsAQE9pAZ8YJRExZKzShcqvkKB3UXC1O71uMg+FQ59xH3iijkt3BlN3lrESVqDhWk8W8oUASAaR
	FZm9uyZgXSwenAR8Pjq1pn1KyjdHEy/fKc5BkcFDLOlv121jeFzra1bHHNSg65cgMHdu4xKB48j
	Cg+gXHRmv1EIGnerZJ12c70RKmG82rBnGSIWxD2VhtT/4bRuNGjhpIYkpgSry4GTBAdsOEUQw3H
	lW0jfiEb3hR+mmF7IEUdxAWOHTvDvyzJUx4mjoJsToVY3hKjauYCbG3taLgt37vNz1+GQb93xkn
	/YUVSmuPhPhbMcvP14bt4Qz2b/hhS3GDZ0aVFH5bm0uGEQjSRc3dhFLcQOumcdCIEaTJgyi4AB8
	+j/oGWNcalK+XP+XCKV/H3Yblu23e7EFLD+iolAYAW9OY4AxZ9wIm+KFtQ9ryTxcJJSP2Rw7+XB
	i5tSB6AgaGfiSq4T1j2JkoWOZ34htCnPhent5TnVlds70JsfeBlO5fsp14eEHik0dq6BfGpX7Q6
	CEbVlWw8U+KO3pzzCaRxWpEIJxMCA94hkxrKer2tPfK7u7y48XDQE650z50260/tPr382i+gqQj
	FZ28nEFJTk0LEZPdZrYVNasck4M47Lkj9eKDIQl6F+HXG
X-Received: by 2002:a17:90b:1d45:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b5e054c21emr5171119a91.4.1796491373749;
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
Date: Sun,  6 Dec 2026 01:21:46 +0800
Message-ID: <20261205172152.3142989-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, which requires the fe clock.

required_clks is a u64, but mtk_probe() tests it with BIT().
With fe (11) required, along with top_netsys_warp_sel (43),
the probe fails.

Use BIT_ULL().

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 4099d7c426..83a829bfa0 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
 				err = -EPROBE_DEFER;
 				goto err_wed_exit;
 			}
-			if (eth->soc->required_clks & BIT(i)) {
+			if (eth->soc->required_clks & BIT_ULL(i)) {
 				dev_err(&pdev->dev, "clock %s not found\n",
 					mtk_clks_source_name[i]);
 				err = -EINVAL;
-- 
2.53.0

