Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380154;
	b=2JWeQNwNv6lVv1wDsVKrJ2yRwusAl+NAWtwNV2My6LNgbmxMtrkTIbjdGHHjPFShn4hv
	 8ypuAO3SWJqbYMfXiR2rQBQZIkfF27XA/UBgIpdbH6Ug70tCKGEtYxueg7zI1JeefTfoy
	 p98teC/21jd+CfX7qRbvyGAtTpKZT7Nqyj12Qtbj49+RE25GrOKyxcxA9nnGqp0TKgXZs
	 GOBikhvBBUhs0EgIFMD0+ip4Wp0qKm43DSu7rHM4MhZc4oXgnlkMNWflETSoyOVADHWHM
	 3lOzTaqoM21U7fOyhp2OZrqD7S48PMCAgTiLF8s5KmLQnoVG7eU/0disEJB5rCX38xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
	b=XAewnN2hK0KRZXbeAsmXViml/a3Usse9MVj10iwvys9dGr/YK1mzfJQOjPaP02An9Mvs
	 sGa+CghKDzgO7fafBGDDOjZRTmt5qTKd3yueTn0mtP37PnwRoDsg65dxLTPcbgl8xIx5W
	 QcTLTpjiTigw9W7dEV1yD/uScr14jIJNu25RmSGkQhWsjO7W9ZlnOLiQ/hwkgUtvWDGLL
	 vhPVWTqZN+5o99MjcWVoXekGWoUXAVV2DcEPiAFD8K9TQAdLKqEPcIaziQhGY3nHlvvyw
	 T0PcYZmqxVIEb3cgpudes6xOjMnxnJh/YTIhFpRatSbJLShlP9sXA09LUEmd0wt56Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBKru4X;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C56C606A6B8
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C56C606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBKru4X
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-843cf077f10so1194725a34.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380153; x=1796984953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=cXBKru4XlmldNbX34y7dOQbPTMPdpTfQAHT20gM2Bs9lE9oxnf4M7Wg1Dv5AjrXC3H
         APl7McLGbcaLtawMWMBqCRuC8+NLFJI+wSh6nsqbZ7pJiVpyzQrZQUWuoaXOolVqXY3c
         TsAOgUjPhDxE7KVFRtqSd26PB8psf3cDm2YPlKG1/C3lzBUR5gZ39KAJUKHoWKQlZtk4
         U7AdGfll3A4ZHd3CsEUgqsD9Sde4mhojoIiVf4GXnAo51SEdD0J3R1iy6oRUoU+NyhtC
         I5Fzo3wI3vsT9+gi0cgbs4FcmBjAqVvGUUNvx8EcIp+Qw11OefPts/12/lPS+/JObeX+
         mGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380153; x=1796984953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=NH9k45Rredlo9yAEUYzfr/UpnljAvcU2TOdrMhGTqsqbWtKimLW+xzTEHG980SDyCj
         U9gQLNK0cXbmV1XceaD5AgzurnzwQYyr1eYylF9aYzvHxh5uVJKBfq6SfOf8jgqXoIjW
         Puon88Xr0YMmkeperEVFBtGcsag+ytFY9BqXzDyJySxGsvijKjEcfaYpl++BzOh54iEg
         hwvJyxOYNk7MtgCss/5yGqKwWQUPh+yzeHvqS0lPBUo4Wh6hEGjawGt3DySL0GFW9m9Y
         nrBTd3IZeE/8bj8zs/PX3+TqzPxTHP/Hr6StfiTBzkQtSRMwdmiyORQeBUboRlqJuvti
         g/AQ==
X-Forwarded-Encrypted: i=1; AL+hErHkBQTu57AWaRfSOm2uPJjZYjjuevVKDvl8SrrVqAFfZCkgXZ6IWHHynewx7GPug6yEmoTRqGx8TmQS@vger.kernel.org
X-Gm-Message-State: APuU4Z/XPAlwHOhYV//Hw6qWLox023FT5ChOKguA6CqzcBQZHzMc/5T4
	gNVP9fsjpJyDj8yB9HLlBXTo5YtrDFi0GUuWyw77jvsr3WOB9Ee204I3
X-Gm-Gg: AZFdTZc7Fjwkigf2ltcYmukYd0sVmUlMvDe7XeM0ieAXuVzbrgN1Er7PihOS1FrazU0
	A1/8pbNcpg6aDaylCdeV5bdvfX7OUf1mc6T+ZjLOKhCCl9BOY4M0AG3Hql5oIFwtHC2rRSUJwJp
	Bh4+vJztOeKZaAdXRqmZX3C/vXfQDCJrUu3tBIeKXcDQHjbWQsKbADtAeTHFJNawfL5hOJywjjr
	cS9gg6P9xrBSAzGwlIEuP59kziwHt1FuZJZg+KnHrMSOf49d7Gr3L2+5v96XqVzfi3R2lys+nBr
	KzjaGc+kRg882ihSB256XC0Qaa9jUgEVV/sxIAGiEJLTCTuZmg6/JZGN9sYBAe8xaWcL+TkrHxL
	IoaEbKpZ76rC4Z3RwJD+acISXBtSNTCVMCBQGM9zAhp9J8RCAYp+DKl8wJ9rU61nY7EqL6n0U0N
	9PYURMIRq3+iafwuUP7JsoixWzguHu+wMhS3c9fxcHyilchNhHQMGL6pjuFG5EnCqijt1YnU/jD
	FbgU4HoFrTvpbFE5UUNvXCECl+G6hHD1pjsOE5iQ/bltrIAkfoJws1zuQxOOSq+5jafXo8xL6L3
	f7kjBi3mvXL5PknFgUAY5kchtKofHoz2zG4Y6rUFnQLnX46zd1OHfx6gdJSbDZGw4HqKbVIaNWE
	UwOLpEETRBCxj8dhLSYX0WqvzT9LfZh0qFuzTgG1Q5iZtZPjc8J13gQmIx8UrXC6QfCEt+pBf8o
	QZwD6xgeU9Pbyjnm5RdCy72I9a9Bjk/GAEAEmA68Og83/pdcW64tRgWA==
X-Received: by 2002:a05:6830:a8b:b0:863:6af3:7c32 with SMTP id 46e09a7af769-863f89fb776mr1540834a34.29.1796380152723;
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:50 -0700
Subject: [PATCH v10 05/11] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-5-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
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
index 73bc9e7ab703..d87e2b852c3c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3152,7 +3152,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

