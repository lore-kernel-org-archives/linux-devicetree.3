Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391757;
	b=KjEY9hcPIIAkK0QosPoUD7RGZi4fd9qFtvnSJRtkyxsIc4hlYArye/3GwHNHMWfxZf54
	 BNKoQ0PbVK/XjW2HK2JbUv3ywESX10R9KiVBw7Dj5+eq9p12Yi9cLoZP/07vdDQY4FMVi
	 v9thorS6WShT3sxVJhWkOwqLTlljVMO5iuyW0k3gaqraEU6E01H43ZNBqsuL82CTQwa6V
	 NBkg0SChX9+0LeucbXXeqwVIjCOj6LgWWN4GBqg6e4TJM8NxZQTPzszMTTt6qNQwwqLMT
	 ShETINp4GZj6AiUH2JfbOvz6Wf0CCFQXD0GMySJTI+DSSgvER1aWa3g2THfNGUSUndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
	b=Nfmv6jKV57OrddHUxtgeWm0SxbB+UIETtlo5njRFmYGhaLnrBMwtaoq/ZgnbrwBebN89
	 CVD84Gy9LgQN8e/WTvBttzfgKDeaybwiGztUnFLb697F1aL3Hl6OLTxUPx2jiufsqQcvC
	 d0yCh8KB+ACntOdDnaZrRFdoMcQZz+3d1jHxQR0JNIPXXVeafKriEmqfHfuS/7Uh5sjej
	 86lEDqHONVWRzaXeVdzNnfb80Hs15buSt8X5VdCUiaddzFZAQFIF+/NeW2GUrOJsZjc1D
	 z75QbD1BqpOqh+UlefNv8kXodWEgGtDjU72mbKXQ5SOuk1qbTktI6iOBhb9leYm/3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sCA/eN9n";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E381A606A69C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E381A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCA/eN9n
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86621a2b50bso17072a34.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391755; x=1797996555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=sCA/eN9nBHfOq+66N1ChbwYaeI36XPaDb/np7Xk/yKJ3VspfgJfj9XaGRJhtcB7WxB
         1b2SnMd9bgixzgLsDMPqcYmVaLuqe18WSYSTooDSZFopWsDOtxxnsIeC6ZSZUAgkhybB
         ABdmdejEl09MpfqFa99uIPDmlnbYTKg7XiSJM3cAMTv04vhnA6LZLHWGPPEnmaPOCPAc
         AmOh18vCZf2rfOLm0T6jm5GK0SYumkHE5TKuqzGN3LbKjjPrLtnnm1bn/sLcmWAJ0lLh
         ovJuDs/l+fpGGaf50O3ma7f61jrkfRYnivPD+qqdafLgEpdZOxP+8p/02inZT+2an+y0
         nTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391755; x=1797996555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=OiulhnUMEcrz9R/FsLuU/uxrlRvHn/oYBioMrtw//bwciK0ByHINcypyWanpRDdw5Z
         E9c7e+Kd8YyU2mGI3dW9SxmEw3F0/sTDJ9Jl7zrXAFn2adTQWNABCwwKGm4MyYyML2fq
         /mYVYyZ+7W/NFKM8ahR08xrz1OzuCy5ytILIxOm2DCaeC1ffD6PVJinM0c4ZuyuWg1/Y
         zNy5QIzRqEjpoCuvLes382HnOYdnNUBaCArxVsO5Pjfwgs5+5nUNV6VCXxgZH4Sju5vK
         Sl8GzhzELW+05mEtg9jk7LcRPVfgnsOVp/3dzSrCg8geQitOi22RZR05e+FWf7x1o4YL
         ZT0Q==
X-Forwarded-Encrypted: i=1; AL+hErGGAwhfwflF8bxKRSKH/y9GMNILaQX+jFkHyVBQvKJdiUbI7qNvU2rllSIAR2Lsw74jYzgFsN/yT4xd@vger.kernel.org
X-Gm-Message-State: AB4q+uH22o+Lwq2TBRRfXcAO7rebvJSlleqiHG5577O8zJ/cCqiAUmy6
	4xi9qOF1UTYTfyO6lTAjIHx57qj03+mwt1c8YPZ1U+R/ZSCSzrvs9LRKxFEeZDGVotM=
X-Gm-Gg: AZFdTZcZPPecnxRZZyZaU1v2E13x7CFxL+efT/67J/0Ymmn+KgIJHySlR/xL2PbvJ4p
	/IJbNMH33YXtayt9UJ2bFm+HA2YGHtmORC2binRLqXqKbLnGPbmG840fz65THaYEABWG9ddMArJ
	LPdiNKpwaiTzKM0EcoXeJzWidXiusx9kZzMYVJ6/SLhFiMgCfqJOupG/SkYy8xHGq80dGYtSZYk
	Q8h+cLRwYzMIWptFpjjdlfZ+x4J9bsTeM0wXEIW85kIMmxQWSsCvFpziZvDxnRbs8NaUrA1jNxC
	JleuQEYf/4Io0VWF3o6gLoaKqPqbMzmaxZAu1VXcsLR6Ayh4pDusDJwvcHTLlVKpht8p0EnCnO8
	6V11HW6f5JCzh3nggqp8Ut/abj5hcm7PEoJbG58k0RjvNQGu9jH0N0JryIsM7MveEZsMbPOWRgJ
	6lDJkgPwg1d+FCGG+v095B9zZWw1fnhIylOD1+Rh4rETtUTByZIl5Mlqi8ylmmdPUV2gr2+ugsg
	2SVxwY27ZaXa97rEU6PggtfZlaODiWluJhukYqQIto7jA5L2jI6VpmmK7JJ4mH87C3dv+tcH/M8
	plHMkzyPYblkB8w/MdgD61MgwpNgF1MaQYPPCxA6YVMXy3qGNtT5jrCHHor4eZLC/bCdsxQWQg+
	8Q/+TacpJOMExHdfOyjcTsPVRC/t0LSfeaQaS8tgqPYCR7qZmkPKbr747GwXh6yr//cJtm7KzTV
	Nv7lPnRkoLM3cvBG1yQSP3mfQFBbTi77S4L4fnwG10TL598BuhAJU2wUV5war3+AZFCZHVPKEYr
	Uk=
X-Received: by 2002:a05:6830:2b24:b0:864:50df:c3f2 with SMTP id 46e09a7af769-8661c7c71cbmr870226a34.0.1797391754931;
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:04 -0700
Subject: [PATCH v14 07/13] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-7-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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

Only select the group after identifying the port. The serial core can
still register a tty for an unknown port after the driver releases its
resources. Clear the group when reusing a slot or restoring an ISA port
so a skipped or failed probe cannot inherit the previous port's group.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..f2a400e9ede3 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -835,6 +835,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.attr_group = NULL;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -961,6 +962,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* The fallback port must use the generic RX trigger handlers. */
 	uart->port.get_rxtrig = NULL;
 	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 9aefdd227251..dc50ad3cf816 100644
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
 
@@ -3153,8 +3154,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0

