Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726504;
	b=SioeNtj6WiAFk2RT9lta4C3gf3K7gaaDW7VKApazdBhTSv5zkrpCr6wD5FFDhI2molmC
	 J6Jf4H7xdcLIdaSLj+KFrFfRe6SQeSc2ws4YVkmJl2XLMbcAqKzInlrhj9gvK72YsgRbH
	 Hab+0dZv3FqiN9Z7c/cVQ+/AYuKQYXRjTKpHHIrKnGvFXYfF++2M8rH/rQR+50YgfUBQV
	 79HbnCezIUyXeZAVTXDrQGlWCjVvRwveYJOFzSueMNBb6c4YM06bWsQnWEO+DmCHgyz7T
	 aSGRYW07ZMGmjhc7huAKGZUHQ7JM2Fk3W17q0UnPish6XHauH2U1Atda3AEiMxKZGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
	b=cCfcGcM/nAQHEKzmKYvs2L22LwwcIGhsH3W1CxkdD4RbOr0rx8TcD2M6p/9pwFBu+I6d
	 HiPcvOZFuXagZwbQ0cmp7YYY5IG9bSMIdcfRm5e0SXhlcL0LxtNrPzqH1J2pYoxywHJJj
	 3s3obOWHH2hYGsjp1cQMp144ZsE7B2bGVAgP2txx+/04T9iYk6L6lvOX4rjtSLoS5Z5R3
	 9Iw1Bx/tohkEhR6tBBYqtm3vuo8pnc7w5qlaQNNv+Vry7Ue9rxuTA1Rq7Qtaa6Z8aXAcw
	 oZfPFMp8s21vWJI36ze0Qlth0vtomDgLMJXJOOzlUjVKIb9YZ8637w1ffJdvZSMAwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXJwS3SM;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E29606A693
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E29606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXJwS3SM
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5354963a91.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726503; x=1799331303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=bXJwS3SM80ukAoUI9W+7fcypP9kz8VLj3VgdLrEK+n+H9JWop8pqB1bum5H8niqJ8T
         IZVbw4V4FHbY5WSsgvtx88dAlG5xFvdfTE4PVKR2ES2wmF02PAFfgb94scyGZqwVv8tX
         rc+4eA11E6fb8MJ2Y4YL16BcZXnyt12jGGidI+NU1uAauSDoDxvF3T+gtGjGNDE83lqQ
         Np8xt/xZMjXl51CfrHpSI+VDIf8kcxoVDcAHCWk75Kesfn+SF/JGLUEo3z/TRaWTtRoR
         FgRBVdJ77iXdBCq4ykXEUNgRuaPELZBoiFG/TV7UYo3IRPD0+qWEfGLOQAma1pwzTnDp
         Fo1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726503; x=1799331303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=ck+zXALNIYhgr5ad7ap8XEbqZY3f/xgNNGaGXmosUw6dZsQn51YewlrcwT9qIQxn4V
         +TugP3Rzkia+YEjk6hclreLxSAg+jcIdkjVt7s0hbhhHajNWNuY6Ly25bplU5ulxiCsp
         4hZw0lptL39OqTAM23IDp6TTAaCefSw7PiIj7mzKIKalJ4n8oHDIT7LJ6dTJu/Ef8KoW
         P+vSnAZ3/QcqZGxq/mJMyCefUlqgzkm16yX7X+iavlOIl52wJXLWUabiuji46mexjC9v
         f6h5iet2A1AqdUFuwdeL3ZLZn1PkZLccu/Zs3jlM5UBLtIXetD9Y70i7hd8hwHj4DnEP
         pUzw==
X-Gm-Message-State: AB4q+uG6rpS/I42Vc1YHDjr8BO0ET7QKe/VaLTlT+qdCskymIk5boFYo
	VGsBnewL2QVmPFSi0dyXp6h7NvWOxgU0xiqcsVvF7fl/3dUw/DslcXeg
X-Gm-Gg: AZFdTZfRCYvjFI9WhF6ZSysIHSIW01nPUGJ52NJYxPpuAt5tq52vPSDPYnDEv9aR0Pd
	t/p6XQ/4UGgnizu1v+wdIV4C2UqtMiTZhRD6BHfaAVTbRs/l86MQL24WH1O16E8iAVQofzJrZz7
	ZAX5A8RDJ+C9mev8uxeplNVj1aha9EpttydCgjCv4boZ40HFGegpml0IGDR+aS4L/iorR7Zfzdl
	Bdgf300MBlyVtrY9gwnOaz0UWYE5/vqcaZl+kcR1sPZC9rMYedXC/AFLOrUmqY+KKxn4JlxncJE
	POXU6ajdAdZ5Ig38PXmryrk0mn48+hHL9VJXO1/cdrbKdAusvdTnxyDU5KYYgd38d2o46/oE0Ec
	BgZTc+wc6t4yaEcOXHT5NA2nUkkD2MkXq15iJZMsmXRJs06/vINl+gvXB09PTxLC2yjCHjPYxqH
	uqGH5XgDSOWgvFVCtqhmkYEYue5hldd9d2DHDBHigaWyhA6wYuiUCzW91IWHPtOA1jhCom6jqv9
	natay0Z5O+E9CdjRoQVI2rNo5Gn7lBEfAjHaezBxOOQ9ThETEeSnmK/xtV41vB5TLXRyc1v3owj
	0ThkfEhVTO6DiuBbOc2j3Cp/M4XSQkGTvC0wxWAUpmuFBW3kmBhmtZB9ZDqbkyLjWP7+WSYzzF1
	yDKZEry7N5UThqL3oxNL6Mel4AB6k8WhO5pTNusVqJCvEwA==
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr23801211a91.36.1798726503548;
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:53 +0800
Message-ID: <20261231141254.3381544-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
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

Add compatible string for Facebook Baliisland BMC based on AST2600.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420..2522bdc0dc4b 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -86,6 +86,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0

