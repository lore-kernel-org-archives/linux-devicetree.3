Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489792;
	b=0MdoKXT4u+UoknAuDKb1189kQCk+HJEiji3qnrFpjPBC8fFExGZRQs6n2ThfZ6Ii+AiX
	 VAWJ5McaM3pP/MjxylYJVNOmacU4j1MwgbU+T+USAIwbK6jKVC8jzaDJBahnlJ3fHFP4T
	 h06UD4Wo7d0L5eggPZa4YmunOGztVBD1F/sS3sQ86siLG4a/fYa86Ssat78Z4lQkMl71S
	 ZUi0wtxdMrJ34XuXzzBtRYMjul76aBn0bD/mHpLQTv4YMewcSR6emP0nB7/HrxXUk9hSw
	 9Fs/q/Ja8IorsPS02A2wy05vLQLy9fMo5ASb38xmDiOm8EaJr3fu3x5VeI19oZffOaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
	b=Etzj3PtwSw9fLB/Yn/LhKS7qN9TtouAs+P4LmhzYqPDfn+iMeK2+RuOw4Ul1cVfomM0h
	 3hE2jA20eC3hEZcIkre/hrRnhFRJPg5IorAC8dU9zHuDrT1WAY4yvwFmAZQBLGeDeApny
	 4rlFyF9mIfzJwF873j60WOQz5ONV/tpjqA72Q/ib5090/VdzHR2x9CNOxSLrq2DvMR4fr
	 1NZOl0h8kry3VnXWf/WPwZFdXLCpASIkSMhRaOXIDb1JS8plJj37a23jgYZZbsuG41c93
	 55CC5TfTn7oMY/7vUhzAXIV7aZfKw7wCdWfCAGXh41KXpDSvNwwrO0oeVAOLxt+Ae0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DE8606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 16:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so11891115e9.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=lP15iKSNjV9OiqyvMFGMNSqxOncvHMivmRrdgs9gu/wxXUmvFRzhyHGbaqhTyMyEWC
         jkOZT0SEWpdgKo9c+oSQcsK8egMQFqAKOWiyNHIWmjMN+87CrBDq5IuQ36qqhbWxiVgX
         RAucut5WxHMElk18kv+280doepC5nNOd+4YPf+zgnWHe1x6kWWrJa8yeJofbb0+felWa
         WvFdTLhNry0B7LZCdxSp0GoiwLJT1sd2Inw2oQpPz8+KlOCcF1jt7MfgUr/wJbqAja1X
         5MmeH74xxAJ/dYgzcnTXV/vPiz0zFko/UGGm4HrqAYj2BI5sLbrP8wawpGc2YoGuzO5i
         3Wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489791; x=1797094591;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=S0C9MIC6hk5eiizYXFJSeKUKPcLz/lHCGGtu+mpaFb6WV/dTIsTrZeFxgG4lfXqYR2
         InWKeB66M1CevFH0h0Fq+7zh1yg+z0hJxSEUSGf+aovuu/vsRjjIaQX2DmFizksz2pzV
         D/iNBU1WuCYd7l/f17OzvHzkhrU4WLyhLwV/uHAeHdrhawSxH+Gf/ujVXCblAEZs9CJD
         2Kautp/p2FnbQhScfCa029F5yvzBzYYOWl4FYOwbdhN/LFhtYLikWlxZy0ufFtplbn8r
         iLLkCfvJxfcBNoSTG+q2qLsZx61Jq1OPIbCNOFmS6aifXEZaQj7qaH7AnhtUixsghQ8d
         /r5g==
X-Forwarded-Encrypted: i=1; AL+hErF2zFMF8ozIkR5U+As5+uHpA2AExh1X404Pr824vOPcBZq5x6znT+HgMkEGDQj2M8ko8S3XhndA6gGe@vger.kernel.org
X-Gm-Message-State: APuU4Z8kVB+FGfOKYhSTSTsIp7qdeSK5cOL5OCC1YJRlPsbXrA9rlUqD
	UtCMo5JCvGsByJ1XOSQQkiyY+UYpJSmEhRHkM2xqEI5xhyqz42t8lExjN22DAQ==
X-Gm-Gg: AZFdTZeRh+iBVFhtCAoi40BOaAq20Z0NHBu+LaNlSLdQGnv4hX2NVOa1vi4roA9LCfE
	NLlB6du+QVWnDZ1S0ccMiQbJ4TXm6FSbevjYanaX5nwe55bfi5zHG7CtDlSytRs+Vpd/U9fglLK
	2VuGD8RB3wQrndCo6QWRm/wD7sYuXEtMJIjwv6x1RZyig+6CN2QFd1zRUCSJP+35RqibkeYIYAD
	G2Ku54aX+3R7bfrJjzjZ036emnfxbh6zn3M3YceWr9m4ax5gyn2UmG9mYR+NwSkuBImjq9z3FRP
	9ppaZPAvQ/mIK9AYjO9H9W1spzQqj8HRHIqEfZvgedYlJrwmVGfHg9IuIzMKLK3HNH/SlizZUEi
	6NAsjnQDVNi6jk8GW0xhkPBCiFvFoK0y6HxixRJUqJeiz04wseV+3YZc0Xqximl028BNs9ysFZ+
	y2/NP137Hl4BiaAopellJwtT4b1KexA1FIbsMuQDcAzg86c/Shob0JCCbDTkAx6+9pYp6h8r870
	Fg+uLr52JB0vjkNg5EpVvvJFR5xkrpJFqp7OAFp/a3Bxa3bOPOUNGra7ry/EtnzckMTIj4uFjbt
	glOOMqmk4MTPZQfy+VERiwEAQmRVv5yub5uo995PVReYcjackHHR1IKyhvaAYsdSsg==
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr102876975e9.35.1796489790645;
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/2] Add RSCI support for RZ/T2N
Date: Sat, 05 Dec 2026 16:56:28 +0000
Message-Id: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIADxCFGsC/32NQQqDMBBFryKzbiRJNZiueo8iMuqoA22UjEiLe
 PfGHqDL9+G9v4NQZBK4ZTtE2lh4DgnMJYNuwjCS4j4xWG2dsbpUqw3N6eCzaTn0HEZRztvWDRb
 LotKQzCXSwO9f9VEnnljWOX5+J5s51/+9zSittK/c1XhEj8W9XfJIgQQl7+YX1MdxfAHx/arIu
 wAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1317;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=o2Lo1OsmpIBT4JZAmo8fDktSdJ+OHF4WSY6+AMFP4T4=;
 b=ur0JFgUrfaplKglecR2YOjxav7s3UgJiMP+BPnOPnUbYzSbexlnCy7G+/vWAxYTqFS3Kaa+40
 ku9ooJ/vZyUDttLP6wwO1yQTM4liUaCKKkkLsCVBRPuFCQ+HR8Z5ADj
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is that its serial clock
(SCK) is connected to a CPG mux that selects between the PLL1/PLL4
dividers and an external clock input.

Because of this clock topology, a separate compatible is added for RZ/T2N
rather than reusing the RZ/T2H one. The driver can tell from the clock
frequency whether the external clock is in use, so no additional DT
property is needed.

Patch 1 documents the RZ/T2N compatible and shares the RZ/T2H
clocks/interrupts constraints.
Patch 2 adds the OF match entry and earlycon declaration to the driver,
reusing the RZ/T2H RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (2):
      dt-bindings: serial: renesas,rsci: Document RZ/T2N support
      serial: sh-sci: Add support for RZ/T2N RSCI

 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 drivers/tty/serial/rsci.c                                  | 1 +
 drivers/tty/serial/sh-sci.c                                | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)
---
base-commit: aefb2932fc3869865e001ba6fe14e2781f5b23d6
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

