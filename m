Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894637;
	b=KmdFLB6mp2K5VNDQBFzTLx8bCdBFwVxS+POHgwTOwLe4vG1u6JFURttrGeb2Yuf4slYx
	 rWk2R10fSTVp282cXQjJlhp8ZnqtnnPzadk0X2oTG4YtpfvAsb+xeT/yDuGesNSD131vo
	 tfrG0fRj55MwfqM3cZpKU6aFBQNeW7oi8J+cG8LNKhsD+exCClXUpfeEFiDDOaez/JA68
	 A6gbHtCjgbDZ7dNjNkQZ6wuuNlI2GIasAb7nQRVHEJgSgNMBiPNglaF+tWe9H2BCCWGde
	 0kWuSudAPoSjj46yu4i7BC6X1ZYJU067MNMlyxUR/yv8i8DrbaTr1I0EAFFcaP10RQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=AK9zLDhBHrMGg+yCjxiD7fKj478F/ax75z1pkPAKtCgj7Ehr9mmiinxSTc/mNjbo6qLv
	 5B7CRk/bgG6WG4DBRirjPTnS3Pp8WlNGN0W9b0H2jxzADd/CwlTpxJY5IabjK1XR7Gt0o
	 pNAzV1zGV3IUjkh+ZrCjBmhhVjVRaOMxpvtjuwtPoz/8UWmMOQzga/fTLV419QAp4wnlp
	 erZwRIfOoNa5Cqp2461VYP0dG91VqBErnIeA+zykCjjb13KS8L2NbqCCAznlz91nBt624
	 3d1nunobhQOnCBHIExYiTUI+JVsXX62PgYaHscg5AE6IHSlUsdMIxm7CJDTnvYOpYtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb6RpI4i;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67DA606A6A7
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67DA606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb6RpI4i
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6b1afdf5196so735247eaf.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894635; x=1797499435; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=Lb6RpI4iB3tDSMSKk2cPm4jdb7mWIhrMZfKTPRRKUJtZKUHtRAHk0wtCRuYUoKhLku
         ab7a/09DVYEONhQkFiye5rQDGqfzJqf86U71elF7GGbnUgaH3KI8bsQqo12Sh+FRyt99
         56RqEzwnaHyACySm027NxoC2lRYSqICRqbVBHChSmu81x/XKN4X+fZ9kcWWm5Wtk5+r/
         A5hzx+NO2rXcvL5j8qhoRGw/Ic7jO8UmjcnXeEIJGTNC1tbB8Oqj3FV6Ip1Eb+RIygBD
         eW3loSNWCMJXBxUaCTqXdALLTpH73Q9S6xVaXslqsYfivLoWGNfspeuRmvU44jc2OiKV
         CiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894635; x=1797499435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=KIoAS5AjO76WRtret/gBOspLbz+FptBctnVvkV1Qy9zuu8c2xRmuoNNb6WsH8CjiSB
         cG2TpWVh8qQOlJlnEILQoP7EL5GoYph9ska8hp/DVDHGHerQ3wYi3DESSMzLfnqw6dB/
         65GD+p68pwHOW73ZCnJ3j6b/4jRRglROYX1JdlwbiyHzPn+ApwxY1Myth0PzNnCHopav
         85UsGm6XG4yZccjSdSAWhs+hYm7sFX1vHdd4e3aPbxlJk4b0uz98e8KdbESUaNAeEPts
         6gEPcApIGTd6u774HA+XORmLRI1ZXLYxbhTgcWTK3VuWMZ5uxLOqmA0V7UJj7Fxjrxiu
         9fdQ==
X-Forwarded-Encrypted: i=1; AL+hErHiY4BBC5NWQw3ZVky9R/tZjyybL51y/go/H8avc/SMj/eaxL1oLNFyzH+G9a33P/l7jM/mB9dHmX90@vger.kernel.org
X-Gm-Message-State: APuU4Z9C570EkLbD9YqH9Z1R9TpTgP3F8uYNA8mvxda7XiwJtPGemSIR
	UODGsajC5p1bkTQ6MtJBQxKuvGPG5RSF1WLuTIJZNxiKaTbNGRjYfp87
X-Gm-Gg: AZFdTZe7M8QkNyRoXwyGjNzLBMzkfIFASh3xK7x7/7UMXA4nPb/Th1KkdFppBv4d3gT
	PVHr2AZuSaPwq8QWWmTZLvcB0t9Vc+YieaxUlpJEY0bbvq0PgJOzPwU/iMf0q9X/jruaoBIRpm4
	lghuAp7+cEDV0eNcV2VTn09zeH0tZO3iyXJkTD656oXiwCOwW83UaEnzRrp6i/eo8AM4nzZ2P+i
	jmn5lvIWcDQANwm/c7WP5cB6BktAbBhRSvQ7Jy0ebixaYom/VDj1vv3kPAEIstrKC2A6UlQuZre
	V0FrtMs2jv1MoG1BtfAL7+cGPSHj3DGnWnT9MOCqJw5tfZl3KjFE6s27tEtIf/w/9/DqJ94HBYR
	196YTIYmXMRjs+zudKRV8P2U/7GFTrNcxYVIwkLDOKCHMpk7TnvdKQO0Cp8JE8NjRqxolpY+ItS
	Oi2hCoONM4LjZ20IIl4aC+Aq9VmARI5Hvh8H3+ux6/bTZ84fx2rYBv+8+d3xTuYifZz0yEqK0pL
	HphZMq6RxxLavKSw8QrCYdEWXFRdjZkA34rOkUsw5GXJAP8rwr0vj2jEU7I0yp3BVyhQoacZ6fb
	s+Euz46tritVFCHl3vvuUvhyOHN+UAFiNbHxockDX84UAdomOSHfe4zT5QfqqeMsysR4WWtqZsx
	8jTBAOZuaRBGeYB7z41mi2UGz1QD9ts6S/GaVQV/6ZHF9WnA9E4irqrMkdQpJD0/MfKNPw1VO8N
	0B1Ob0C/nTkuK3yD+mH/6pPdyxhANPXLs3uYWvAZrfX4+/gcIXCRDIPBv8V3Qt9MzIyRkM+pCeI
	7E=
X-Received: by 2002:a05:6820:5709:10b0:71b:d1db:4af6 with SMTP id 006d021491bc7-71c29cacf87mr2766038eaf.83.1796894635704;
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:04 -0700
Subject: [PATCH v11 05/11] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-5-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
index cb882a388e02..15fd4647bb6f 100644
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

