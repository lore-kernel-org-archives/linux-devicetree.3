Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204058;
	b=FdkI7ve7O8mLHjwfGs2+oKERpUVqVksydWHQfiYPlK8xOdspq3nKyM+GonvxRN7VgWLk
	 H680fYmNYVP3F0eZVpceVDR5QUwA0g7OEbE6DFixu2jDydq4Ow3BnK+oNwu4xHBBBF4dU
	 wUnms7HgRtYqorv4xwXgbD8p3A7ekwusyYWxOmZZaUxHvLa0UKF7gTnaf8uVUGiGcrSbz
	 w3B8ld/riaMq6ZAHPbDo8pS+tcRxwo7jQ9V2MZ9S6UZJpcFYgsTIj7DfLZnoS2r4HeDEv
	 5iQoW4Dpzl1ygDkWmmvu4zz5mHsx00A8MwjnkVN2b8uXe3AVQ/15lt4QdqyZIXedOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
	b=qE0Sak/CZeriE54RVL888WDimZ7ZfrubTafUTSuEcrAcVT+L5RkncM5gOu8gcE/Sgm0O
	 rxfH4zoC7O9Hqp15o7dWg5t55vPc44KYjUDowMx1asHH2XiKERU1RLhpnZfGqB2Ig7rw7
	 kY8IVpUTWTAAmThQythWtZli9q6dFxQanDg/u7v97nM+vpXYzW++4MjFnc3s8HFx/orti
	 1HZOALmVzAANIQ70Gz+7gNvtDoQAZMUMNRo6ESrJ17WWQh2vGZGxnPNKaHcsOqP71SFaE
	 TisWKImC+u2WQDDeSNpRxZRJKB4xH0uYFNIQ/YKzTNX1g7BjOYhnuDRMb5p0N/0YwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8dNW5OO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C94606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8dNW5OO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8752823f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204057; x=1796808857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
        b=c8dNW5OOqQWxIuR3gwdw1FEOxkFVS8ZwxbvyjVaPGc1RRU03M57NmkHKkKO7TlWp71
         v905bVRU8MkOm8uVsGPtYuiOKmFy6oxXAWU7zSrOa3j9i000IMO1iAdngNfr5W3VNoGh
         Iw0/AvBuf+bqV6tMld2qoZ7kVOaIxoiPDE+sYeNZZxZqXSHnCqxbzQZ/yU+eq80Plgnc
         XNh983B/ymFFRSCdPznMQ9rpcCqXtEQwRCtJcIadvFRnTqLPhS/cVOIF0iaTs4YM8uPD
         SYlqNKMhdWd2MWCaQ3TUfqKcYUNMhSqW/EYTVdI98KuqIU5lHG7ifDpwykgssvg16qZw
         nW1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204057; x=1796808857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
        b=mDSZngbAiGXjTL4dcOKZVFPWoEFE/60ACInnOTB5KR5XLHpiY43fZdECExfSNBWf6G
         HFYf4dKL6tM6CYQGJgXn8wCdZD23cYRsuY7WgsK7xNVVkDHBIZ8qC683Okjn5pQjB2uy
         AFVb+qR2EKk0k2c6M6GKRxTysWvAZmAhtPO9WuQX9peu5qi7crvPhtj6LVO88SKQVO35
         oz4B0l3FYfHGdZMMfAq8zQ1IwyTrBA+gRyCG5Va96BmoSEXIAiq9hd1nua1yIB7ujH7Z
         iGXY6oKT0sGY1/Z3084bg13w5dxGW221tdAgU1gsLYlVJqQbudVAhFvzNdQpXGQ2rCqa
         RTFA==
X-Forwarded-Encrypted: i=1; AL+hErGWVlYKYz5wAuYf0Vdi1fbzoPOUtBiR6a7xe1g1O2tfErxZ4Z39ccMiAvJq66EUTK/hyfgK30TIgR/i@vger.kernel.org
X-Gm-Message-State: APuU4Z/oA1yOUyHI+TpMjkBbXeodUzdV7zDJXlGi2oiJGaYigqJnlG1d
	NHNOsMiiagSJx3cy7P0w7ArGx893Mh9A7XMFIJgHtzbqmxJIHDHwH3OD
X-Gm-Gg: AZFdTZejHZTxXAllyT7nifEZ6pMsm6FqF6VhFGZQC/Xdd2PDygBM6Y96eHNxAMV8kJ9
	DeMzVhPkiTS90rn7ffVBqWAzOGMh6A0BjZKR9ptIvX52TUiI4aiCw5ir/MXMYSAv9JSuYZKsIcK
	5iOeWdm2HGMw6MRfwJLc0Emecxm/6HbdmfApVUV5pIaNkqKAhcAtyCPKAZxv2OyhFIYS5jt5BM1
	Zug6sP5o3fuDOd2LpGfZMYGCQ9fcUaujLJWqmWmDEIdI5BKMQL3qkusn7BEVtmJo0/ZfAv/RyKF
	qBCGC4wpuC+5X+XT1t8TH7laPZZLU3/nQOvBYEgW6sB8SdYPhAxr8KcKZN1BIyA/Y92lEhPMZe9
	EDWso4Kj+0ZkPYUb78w7M9eQh5cy5JXFElFATaJnez0nHuM3xQCpXJ593d5t7CoR+xS6lKQkF24
	Yn5VkacQQkCTgyRB+HsVfmWKn2ps3DBe0JyHIcsrAFsHqBLCtYQSEE2kas0z/v64B6groN+UUoI
	j4a528sOU3ODWXyhJ79LWZrFa3ZkuSZOx5X1BvYylZY6CtiUWttSvd8uOTZC7dBhjRw+VDVy2IJ
	q0zMzjcH6iJ+8nkXj1utQzDTC7p2KScK8WPiTlcQe1ZsQnstHqhY/pl0BE9VaC7ADhzrj6Yj7fI
	Lfgt44O5BeEhAWBjBNTLKBFI8ct4qDnVHJgCpRzrinZpLOtozVOLlswCNbASkhqn7uLfFQu7PUY
	Y=
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id ffacd0b85a97d-4aa4e01e2e6mr94201173f8f.2.1796204056523;
        Wed, 02 Dec 2026 01:34:16 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:15 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 09/15] net: dsa: rzn1-a5psw: Add support for optional timestamp clock
Date: Wed,  2 Dec 2026 09:33:50 +0000
Message-ID: <20261202093357.15693-10-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add support for an optional "ts" (timestamp) clock to the RZN1 A5PSW
driver. Some SoC variants provide a dedicated clock source for
timestamping or time synchronization features within the Ethernet
switch IP.

Request and enable this clock during probe if defined in the device tree.
If the clock is not present, the driver continues to operate normally.

This change prepares the driver for Renesas RZ/T2H and RZ/N2H SoCs, where
the Ethernet switch includes a timestamp clock input.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-14-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-9-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v1: https://lore.kernel.org/all/20251121113553.2955854-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 038b6b963761..fef107c9627c 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -1215,6 +1215,7 @@ static int a5psw_probe(struct platform_device *pdev)
 	struct device_node *mdio;
 	struct dsa_switch *ds;
 	struct a5psw *a5psw;
+	struct clk *ts;
 	int ret;
 
 	a5psw = devm_kzalloc_obj(dev, *a5psw);
@@ -1249,6 +1250,13 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	ts = devm_clk_get_optional_enabled(dev, "ts");
+	if (IS_ERR(ts)) {
+		ret = PTR_ERR(ts);
+		dev_err_probe(dev, ret, "failed get ts clock\n");
+		goto free_pcs;
+	}
+
 	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
 	if (IS_ERR(reset)) {
 		ret = PTR_ERR(reset);
-- 
2.56.1

