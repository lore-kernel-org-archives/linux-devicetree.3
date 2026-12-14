Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237753;
	b=aVIZzNrxOGItYvoRpK/nzW2YZcq9Z9ZHigNPgpeTbT/u/cl7apth/wnyjwR+s8F83aie
	 qsEjeOwAQpidYwGhb6UZ+vILVl9zkZwFBijbyyxiHjqCy++LAowt6o+U15ZmRLuxT+tlX
	 DwqqMPrBdQyTg5UUrYBWxHrDv8pbUjkf+2i2+1waH3bXaKQQYBQ+fClTLap99R+2lFl1p
	 DOaxGhehv4q8TpAKcY1EGtxT8Ug9+UykpS8HpQ1AMSLAkiSEJmVT0Hlrm2q1bbS4XkXyx
	 ddoliGA7T/NWRJS3KYgtZYIAg1IUJB9bhYPfBr1DlpMzmV9lqwcETMMPshYcvTXlucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
	b=RqVLkTPqIqQcBxLRlALxF00Js8U55dYIzCpratXcVy9N+c/lR5WvGmgkLhB56W4zU1Wg
	 qhLopJ49GZK4Q58W7cXLfuZOnMicd1r6vkKl4ybKTGQm7C8kkzGnjO+rqc9Lge4iSghmn
	 YWr7/WFuyZNQVYx09UaGXC0KCQzu5HOM1vH0vtW5pmgeEjT5cZLEIkx4wzDiAruZMb39M
	 NO4hEZU029eleJfSu9tmmlbYwCYRTNjOAgYFtuARrESWm+mAj7Vb1It/PBttYnHGqFld9
	 sKqGlJ775xEjace3I2a5JEmM/20fQi3iJwn3+fIcsI2BtHHjA8v3ZIc6eSdDHKrtzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucgma1tx;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C2860A2601
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C2860A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucgma1tx
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8629fc8ad64so1836478a34.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237751; x=1797842551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=Ucgma1txTu9qaqf5EaD/OZgFBYkg7bmNGlzkhpJrmYvYaW6oXckhgoJhXoBCRzAL4r
         Ary2pW9MdiOpsqZplzFXFPBZMzWEs36mGs7dUh39T32/6GO4vO1zWsZXSNA+B3gpKTBX
         /HFt3p7jJ7xk/c/I6iXNB3RM8ipnSERQL1uYn7+hIaMeaOPFS9/6KYgC9V6fWhDhrD0J
         c33ZRNQGpC0Pq8DviE3S0v3Nm0PuQO2nKQTy3ArFW0P81SCo77M1Ni8GK5Ewbopjbhho
         lhj4cyHteMb6JDm7cpPZr0b3FCEsi7V55kuGYtl23Dnxm3Zf7y6peq2u5kfs0k/pN3gX
         W95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237751; x=1797842551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=nCwsG3v5TLN5upGj328M19mB4Qye95hAdAM7uI18/w1PMdmxUuFEc0+Z9lm3AKdkAh
         penS3FWjxPYQqdqnYo0HJQILpcMWaAH1EsBpRxTyEQ8H3NVxu4RBfTauZTeta1+k+cLv
         cgFLP2R1zUwnS0n0tPIHmHhidPW4tKNZHC1fGGsgAOryyJdaBcpMh5xPyrQ0yfOtraLa
         nH3GfGDOMIQxqGq/dJvGGEQ4QNW/JkbtLU121pQpkdYnkSmL4k0CoXhRH2+LsRcuKhCC
         w9jsrlnCDGJtAyFifRzU7POxwh6rqEjupX1WJDM4DYndKirwqZMHdliFLtkZOhbo7DID
         VuoA==
X-Forwarded-Encrypted: i=1; AL+hErFY8nFkxNp83XCDqHYmUAmJeijYasTQBXXbwQkbe4171R+3dAr3dTleXI2Eiif6xEYsZIRtU5VQknFK@vger.kernel.org
X-Gm-Message-State: APuU4Z9vB3RrfTTDF44AyMauZ97IP47U1oJVoRslJmU61vLde4UgzqwB
	IxwpSA3ZJSiLK3RvWwMlLOBigwucC2NYK5mgHlnjisa598b/Ow5nSZsGB1Hs0z3QWvo=
X-Gm-Gg: AZFdTZf6hTxlxIkidZoDtq/kAXSJAXMcLhyNuI3k08IkjgpYX4XHrdPuKijFsXsgTEH
	E+sLwbJmPFGfdLXqeNamZ97Z7eAm7F77NPoXOnABcgZSu82hz5UMjJ7Xnw2LPcDn4CUeN7XYycf
	yVWLDu87PL5ydmYCC46NnxKv4oqlwE9kuy791EvjJ5kCFxxnN7AO20pb30JfuZw+bXnLkLrJj3e
	rArBaeClJYaD2HfSIyKdps3WLZOVhkeHh1dGXeQTeE6zujVQSuXZJcvB7vpXNpXJ5hHdQlLnzA6
	OA/kUxj5X63B/G+xFmpEbh3ciaW6vl3S5NmPAK82iZTbafsLhehBym4ygndr2KDsuEdl46APFry
	8+PJouCd5+dHkpVlZtapLT0VtxdRjgJMYvVxGUEu2UV8BmM1K0xZ6gf1nPVZhREPNeUCUp603tU
	3ATBXlEOaIH9yX0tSc0GHNFlAdzZc9acRyl1I6l1GbFA0R85n7BvDt/QFAlAYSaVB8kPjdv+sSK
	X9f5r8R8zH0uuaoTZfa8rkp5Reqv9pk/tKkfhJkSix6vEcTLRzJzWXudI/JOlL/T12MCNKtacqH
	jXrYa5CB+g6FBwkU2syuiA/XcD/+hGA1DJjnYXMHRT2bhiviYHoofFhCvvGKVlQkNRNoDWT6c0S
	sbROgSs7mPlg9egzZ2If7+wU40wgUvFgolKNDjZtx0ISg6gKmjwSMIjci7dtRdps+TUHTgSJF/k
	DjFj29K5nOlefPYiAFc57z5wJqZblr27ba6Jk6OFNMu2JZvE7QrfukboBG/jGfS89eLgEh+/e2K
	9so
X-Received: by 2002:a05:6820:60a:b0:71b:89ce:baea with SMTP id 006d021491bc7-71c623c1f33mr5510069eaf.38.1797237751149;
        Mon, 14 Dec 2026 00:42:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:21 -0700
Subject: [PATCH v13 06/12] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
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

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 9aefdd227251..d01e756cb521 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

