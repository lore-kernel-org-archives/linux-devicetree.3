Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489794;
	b=vqxfYRIi6NLGVyAyfsow7nWOFt/LDyVG2+Hv/YatSqjhcUU9jLI8svG9o3aU6uKaO8EK
	 VhzRI/92wDDI8SNmNfFys9JCdR0nJwCMzPuaV/3FqFMYfhqMuLt8f8gq+WgqQVb3cRVWC
	 kg1HWZO3y2otBLcwt0TgsDxbb+5D8j8qTi0WiEsJy+g6Yo4X5R+wfLiW8GXH3/y47TknI
	 3lnvcnUMQHUNJ1RYirtGZekvvfs/LISjCXHFi75SiVzBFAtqwOtvx6b/6568m2jWMGTIg
	 1pTZRyXZmOvNCzTciXzgzi5bSYzdrqn/Hc3dJaotIN5DKLvIzbqVWlUJbDBwbyqeEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
	b=DZU6rNrYro2YLLzSdXo6gjye7yk4mn2g+AhfT2E5TCOz2SZKjLIS/9NENxvXVBrDl8wP
	 Qf1cmObUU4P/SM20ZOwrU//jM2NGMGR5Up1Cj9v+BaD3/HJV0B/9zRX45r3ogXA3BD2NX
	 Yo1DODGvP5Mu06sN14LV/6027uN+nHDbwA+J74UjO1sQFEE4iCUWwRNDkeVXdZ8yA2FaJ
	 QLkwVERpLMIzN8TIsPGnnNmMg6bsfUELjjncrYlTOcHjplAgIGnMcjmK6cwnSFG08FN4D
	 PLvQPr2ekEdhPY3sZgmQy1AemHDwrYBL7fo4fC50YZQcgODnZjG7xExOJWkSiRPuh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xbFY/Ngj";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D65606A332
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D65606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbFY/Ngj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13766595e9.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 08:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489792; x=1797094592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
        b=xbFY/NgjwbwzXqKYoLK/iOKun/oZx/HvR44Dx8uLK+eKb0aMz+2+4kIlBsChJy5KyY
         F7BCQxcCHcphBEt2Q576IlZRt7SFwQ2laCpYWyZSrM1C5TMlGwZ41FxIbWm0eKNZuhcR
         N++b1PYyNoVso1KzWDYAc8qD2r3MLa6zn/St+FAkyxRL9SrXij/0iN2I4KgVsT/m6hk1
         xszhb6VpKhbb0obPnDCG0YR331Nsa6JNpvMrIDdw+XvYaiQclRKZcbSH2dpf3q1p3RLa
         Xbq5k1cSYrprVTBu1fjD64ZT7TlS/Y6wNM/bXTYw4MPESzMKJikXMVLjhSZFgqA/mpVw
         3+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489792; x=1797094592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
        b=JfSm1CP7Z+GI1NghQ7aZDAVIo+K3Bx0MjpowIci3HS9S83kUoWBd39WfeEKnkcMoKG
         HK0NGIQ+rgi+bgm7jZZIWSmBveBb4G0IQOf/Ziu3twH179U728ylshLcmgZnWedt32A6
         XjGeReZ7qvYY8OHyDeILAqhyalRWVrDXugnuy/wIHOJiOS2QljEEkw07z1lwxXl5087E
         GaHPQKX2Bo9YTEecThIgfy/SWp55UMuNdsuQKSwxW/jYMVKL99VjqHXyI9qZok2MCmVR
         Ygl0pU0Fr9TTwjISBBBTCxeEcJk3ot307C4CxJYab2rxxZg5B5mf8peW+KgX9SsyJXPK
         Tu6A==
X-Forwarded-Encrypted: i=1; AL+hErGmybbelOz3/4Fs01KFBuIT4QH0pkXAtWBpRFtRhTDYtpyS31/o8cCnM7GuIZa+byYbJVz6MTLkZZlJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ofwr+6mgQbEj4LF6zQpzZExNRiCIHTFW6pfRxR0Mz0ssHs1gE
	e55nf5TJ1rgl7k2dcMzar8/cJvPgtIdfgALg5SxNJWaVlyDcxjKAcl0WjkGSeQ==
X-Gm-Gg: AZFdTZdghGWWq9YUW0XPiljYlhowZyUyPoW7LDpSYTahD6PyIqvD9G4Y/L3lsmReMGW
	Ld73/rc7ltNdbaLw1GOr3+rztRZEOVBvD61inW+5PdV/cmzZLVORger2XZry5TCQPXaX7ICkSvw
	FdLgFFCyttxvRz7z5rK2JrqLaKtSE4zczpu04wksGwtxGPKbIV2jFS1/iZ5ZJ0CE60ExzGhoUSy
	lyUNgpu4nExXDRkuyxO4l2zsQ4vBpVrOPVF/bqpxR9CjRDksMmviSW54iSOi3FdjjbhxmRIPJyF
	qUXBaNR1pz/7lJn1GzLIPRvVQmHH/2Mlgm3PLCBdXVN+NacUylVVfxhgyt7yXk/IIpzm6MZ1vz4
	WarOM20+5MmFauJ27Yd3iXjuEBAuCLaeLOjroMCkIFKvmO3B+4OAUypgwXcXoJrf/O7P9wE7X8L
	UebDos+6xxkxX89zx45xNC1tANmAB4ilsGgBrosnZTR5irM/e35rNGKH0Ehq596u7o/l/2T1Vys
	EwgyOJbYtceOcjG82LxhSM8SBjYjpZSED2mjWBhaz/taW7xIjskh4hXN/X4RCqB3E5RiKiT/khJ
	RcoXgQqCL16n/3xw5i+7boMmb7BnL7uU/iHStHack1YtUWVH0iJXz7hsQiK3JBNHyw==
X-Received: by 2002:a05:600c:1384:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bbeb8cfb40mr118601485e9.16.1796489792365;
        Sat, 05 Dec 2026 08:56:32 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:32 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:30 +0000
Subject: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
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
Message-Id: <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1922;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=aOHUoD/43MUuOOKarnTzXUytTSjFO5M8PXhBpJwP49I=;
 b=RZmZNKs2Az7MsrS4jExGMg60V5ad4ADa1csCwK9MCVneJtaPJkyRyLPWck7w1UputYOey83/9
 ljyI4c6UXX2DguPsZDMPe3ni3kbt89sgytzc5FxGnpEVBbH/6ul2cBh
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RSCI IP on the RZ/T2N (R9A07G076) SoC is similar to that on the
RZ/T2H (R9A09G077) SoC, but its serial clock is connected to a CPG mux
that selects between the PLL1/PLL4 dividers and an external clock input.
The driver can determine from the clock frequency it obtains whether the
external clock is in use, so no extra DT property is needed to describe
that.

Because of this difference, a separate compatible is required. Add the
OF match entry and earlycon declaration for RZ/T2N, reusing the RZ/T2H
RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/tty/serial/rsci.c   | 1 +
 drivers/tty/serial/sh-sci.c | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
index 0391111db8ae..07921da8df17 100644
--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -727,6 +727,7 @@ static int __init rsci_rzt2h_early_console_setup(struct earlycon_device *device,
 	return scix_early_console_setup(device, &of_rsci_rzt2h_data);
 }
 
+OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_console_setup);
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 73639b974c27..3056955ade59 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3692,6 +3692,10 @@ static const struct of_device_id of_sci_match[] __maybe_unused = {
 		.data = &of_sci_scif_rzv2h,
 	},
 #ifdef CONFIG_SERIAL_RSCI
+	{
+		.compatible = "renesas,r9a07g076-rsci",
+		.data = &of_rsci_rzt2h_data,
+	},
 	{
 		.compatible = "renesas,r9a08g046-rsci",
 		.data = &of_rsci_rzg3l_data,

-- 
2.43.0

