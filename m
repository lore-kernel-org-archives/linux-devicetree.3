Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237751;
	b=oFRALAuvxFCjkklnXLobTj2qxLpdY05+NiQlSCW3Ep0HeTo7wx713N4+5GiGgZ0K3mg9
	 DLi14vJfEd/pmgF0X72VFAT1q9TPe5KhFzoaS2lfwFO9pwdCj5fgrrKiO9qew2FfC+88r
	 sV3+zAuqv/KcrBAo1YmTf3+fDvuf13GKVtN1lZ+hpt48uvORfWpseiyhGzqwrTGvoer0L
	 yrXmWBO+Xu+WGFLNzPmUwIoS7x0Su4yIVRjbsXLxoUGmjqIle/eXEsjQDYr4JE+Gz9waM
	 +6r1YyCW5XkQtrh0ZBfRpHzg9sgtdsZ2qC3l92VGbU+nNSLBc567XTVDs8i5AfNFGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
	b=cR4eUOEQ2tcgv0C26LuIlOuT6L88NQRhwaZ6cGHP/EFnOrRUb94UXAyw02zJORhWh1yL
	 XbnieayQ63OGNvzfKWvhbkHG4aJ1YtVq/BMiQZwi35fPjAugHCtxKjGA2aAJCEmW8s3Y4
	 fcWYmPEhgzHFA8qANbKD8oRE7cobr2ln5Xjtb7h9Hv+fqSSnERXf8Zr/3hDajWA/n9ApT
	 Y3kRii1VQ1v7USTSSk/t54QqrbJzKIXE5x695rXS6lcr9M+OuCScHhGuWOKeyggqOj7gM
	 cEt+mAx7nB9doR0s5qduXPzi+xTNMIdgOifdnQ3MMclCd04W33oiHe3KmpzG7HFweSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hN/4+1Wb";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF24D606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF24D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hN/4+1Wb
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71bf012f440so2007925eaf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237750; x=1797842550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=hN/4+1Wb0jBsnG+oGU+5qXUzrhOD62ExE3TcBX7zmL6UF+X1OQrXNeOy4NHaSj1fct
         N0WT/9FtxlXvUA+T4n7tIBuDub0fwGwmPWNj6nwvGluPl4avXwB3wR912Ki2h4+3mwuM
         t0efueztrVEUsQYm7rmgsb4PWPk+zr04fhcXAQcFZAfC4ODTml+7VTGel7ZzdJbqfmDo
         Cr+WEg/idELQy49lypH3oPpZA0efeFHLI8oi8t6VxLlRyoXgj7zQ+79DVtCCktQu5dMG
         H+LGYNloW+bG+31ztBN5d3KTZnDvSL12yz8teM9gK/hB3ZRB+9ZSjgwkDvlx90eKA8a+
         mIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237750; x=1797842550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=yJELEbufLcuRQtVmoyvbhBtYnZIwmmvHpZFjxxvJI2P6n8m7DuJ7x7+pcQ+/y8TIpJ
         qGw5Nb2IIX31ixJPv5cgDqxKCExTpJzk5WR6DO+MImvAUj2FzQYyX67m9sbmhxR2XvAN
         klrsSsbY5yAOwn9I0Wt55/HERYgPRX4IYpeRM/xzofed453huaqjPt9bX6U/bbJj4xsL
         xxpl2/7wNQcficPSxEghmX2Zd91QoTnYMiFA8WfJbaRWmN5o/3B91tgiLDbFjRhwoCdo
         AIBw/7JO/afaUHbF6AgENcL6JEk8eiUVL1CzHRBUOfmPf2l2Q567yRTW4a1uhXsOYZzb
         jWSg==
X-Forwarded-Encrypted: i=1; AL+hErHFEJIjrhyZkULZS6OlMlxhuo67RMByVa18PajtyhfAYCNNzhUF291KCOXT0Ni0IG4NhCYgm9rRXJcQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/vFCEZQWzWOimG2GJKaDeBobaJZbxDrPfgUZhOTDigoBeDUMiJ
	tWQI+hTz2nObTsJZ9o1AhfryFYXooN/O2HeJpxTYZ1kipU2kcoV2dDG1
X-Gm-Gg: AZFdTZc9UMluhv901gGdgr1IxEdvEoSPJHPjVwVtIL6vvwMnRcE6/CyDTJmGeEwOdFl
	4PAx704VsRb1ANC1oPI0BqC1TgpApbzC8grU/vF+FHKkgPtLyo2xZqDf+1Gu5o1MuNEPJYiFxHs
	HvMMPKSGKh5C8MiOMh66WlaoWvBA2smPJeOpsvt7qShp/MatCkbVE7JY74/JVTkEG9liLaXcp9r
	xar3pdAxzpv6y2rp/eCXeYnQ0k+z2/+1FWy67OrTI2TD1KyujhYWh9rto3gJqgCAj84jEzlos0D
	4KNm7Ge0To67TjdCVOooDxviXECw3kFARWg3Xcw8Pyp4wvly9GBKb4ROOHjrSh5mVBQAWqOwkSr
	a25OysgPoGDjt1s88n5GlKZxj+8dlLRT/2/I9sK/UtEPvGDn2zdvBk51nsFZs+MJ02RnJJebLkv
	4cLG0pmdyCmKHVOmaQNoxJcp/ObJRI3xHqBiqmfs532bby/sj60Dml5WQkzb0vZCojxQRTt1pqW
	Q2uJWpG2j7VzrlO6gpOfs6c1eWOBcSJaCAHfyWVPIPgE94XNhfifWBMJ/IhXPtg7YzHoGKscnhh
	fnlnXSnZUIfOp+GfDEHESruFDT39lPYjYgwYnouffQA35E3K5BMazrkGtPAE1DRDykRlg4i5CC1
	o95E4CiDxE/2uBNEMCh8YmVaRxi9mZGKdb84xOZVlldmtBXjfl7m3k5gE58z9bBqJEoZePR6E6c
	c3oyGXaEA3GapGhpKnwcFVdOP/oRL3XVTNidPwuFBNg2h1B37booNtLz2idD0mrILv08bzN7hBz
	okZ
X-Received: by 2002:a05:6820:290f:b0:71b:817f:63cd with SMTP id 006d021491bc7-71c623f1cd9mr6125976eaf.56.1797237749953;
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:20 -0700
Subject: [PATCH v13 05/12] serial: 8250: share the RX trigger conversion
 helper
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-5-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

