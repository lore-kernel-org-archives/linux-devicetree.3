Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374360;
	b=d7xEAL9y72HtDaQLzsxVR5hvYc52RgH4GuD9eYjIrfYusOhA0Slw4DJQ29EzgEuZSXas
	 UFmKcMiXFd0stUy1xQ3WgYeRYpDEcsxU80UGAiyhZRvPVzlK6Ma+uwgv8FpZTlpMozffK
	 mcWElF4A7R6HraZexUNjml9xKeN1r7rU14VmvARx1WjE17EkEGC4FlD/r49kyJoA8wUPB
	 VOEWYZodb/TYyy27otZMYbRMaAhZu6/ZR+TJNsW1GpFsFYDtvq1ZGDsrfxnMujMt8lLjh
	 xy+48ITnCXPNfYeiVbr23kO4jwDQn/5fRH/fYAWfFK8bSxKVY890WZft5zxVqLFEiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
	b=Gm/Nji16n7LSZnOS6ajdybAEAsJhCsdSTPXQvgDXzw2Bo+xsu4qzcWnVpMsaJtXWuppB
	 9yMI67qIqwT1YSoqAvypY5Vo54oSFFOXVBYlljdGDEijH4Wa+Eu/09HF50BeGZQ1MC+QN
	 6ZV34hNAbWErgOyYc1V1k4SX/7deUJ5d7T/QI//oyD8d0y23xa4/OrHq3CB22Z+iBZ9wI
	 N8H7x6K9i/FCESxejQU1QQbKgOG48mvM++TLk2oNQds1aBzn3MQ6IlNE9Dk/q+HLSrmaW
	 Qak0A2XpqNcGENqzjXzJor4gIfZFFPAZX5zdzyZM1m181Xdc+9ioSZBsS115n9qOdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGrZDA1o;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE2D60A2600
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE2D60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGrZDA1o
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10546925e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374358; x=1797979158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
        b=oGrZDA1ozt73fKlDocFrtbQJhBZUbSTntyBoVJ/mcDqsTKuEvxFyPSTTS/w3zbfdVf
         XeQj6pjsCKZTZyUPlCeSYIC31KvyVzt6RFu3lSMOl/u4BwXCLkZmNVhOTwQxApKwwIIi
         lxF3d13mlBnpl2/H/2xvjgJrxNLQeqLALeWcdkoGhjj2aimRCvM1RDtxfgOKdonB2NK2
         29Swlsk/gMf83rx6Ml087qAh+t4Z5aNvUcs7F0XqNcNkRRpbpgJRP+7QCA2PeSBh9MeS
         ULg5R6izW8WSnETpVD2Mhep5I0PCwGPu3yUC/PpoSmJQRJkagm8ZdsCKhuXZMV841lyn
         8PbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374358; x=1797979158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
        b=iZP7eriFaYuG/ZyYdjXfoazqUleAzQQsYV+4dB1LRBP67Yyma3t0LrguRCiwQGmYr/
         IxwXtEoh9W7nhvEJwTSxXH/PmZieLba9X0njYkP1HOh4mbsR41obOPRa6sUo+ktD8ZK/
         jlyhcew1OI2GAW3exW7eqPhkpMHeDhsuW6HS0KP+tneaMGpYT64ZdspkBAchloKUPkfP
         gFff1HI0ZsHkrMMH9aGXX/Omo6HB2EPTl4aCJNyOFlvopinEAaVHpv4yORICMz4Tt2+u
         mERxaz/Yw0psZ9WZN+ktY/O28gtfPqgiie9rrsrnaynN2346JUWcYKPtIUunryBN6Tvb
         EW0Q==
X-Forwarded-Encrypted: i=1; AL+hErFIC5UhA5t49uw9Rez0mWgc+jrx7GsRgxub7UT/5nWOT1O5gCPSNh8N/KcGvhGWT2Y5yPFk6W/c6yII@vger.kernel.org
X-Gm-Message-State: AB4q+uF7uwLlUxqli9x6V2yUhq9bwikmyT3GqXUdU/Oiw4tmD+bzYI05
	atDCnMQhU1gYu1TtVJEBueAJJRO91g6DE68rtf2ekP05v6a/uE8AAwufvOuWrIYQ
X-Gm-Gg: AZFdTZfkhKawH7AP7TghM6bigf/9HBmHLUi2x/2DOX8GANV61ji1ntxJU0PHhAD+1m7
	6U4g3h38E7QDl/tgbIDo1AiZ0VJdQPLpnfJ2HVUDhdGA5xx9jhygWFOJ514WtrQg86zEA6KB5OU
	MFx/NBL6+3sDaBdbfZscgUQY8SIlBGpQKKnXpfQ3Ed1QP2y+W8tKSm9O1IQNyWkyrONxzwsRcRG
	MzUWrqeY2h5f4uoK9xHTlQKZpAMwVz2z+r0XzMNwqUWzrlhuS6sSXmqRXgYQCiQsjVYvcYFXA0h
	1ovQRIzSaXOYe2d8Iw+k1oZZJJwU+LiOzHQS5APC13YDGkKo/uU8XvykWqVAd9C10El6WDAOT+g
	rKUUqXqs5A0pqlA9SNhraJ9nqp64WrxDJQWXtRxCtzWye+5FDVYG1EX7cHDuwN3YpDHZhlK6r4V
	qchw2/YwY28NqdUNkGfJhyFuRx1zpVAlNC0D+WO67YD34EZsBp4uCS2k9g9X6VWTLQBr5UY1VN9
	M1avyR00HtKkGFJgyfXTRmfzLWgBUsN+jjK/YGXd87GRY9rUcPLawC6CSf+KGyygeMPgYjolLRN
	U1gxtTCqxuEsEOZg5+fycwa1uxRuImbvxA0Ohr88c5GE9n55
X-Received: by 2002:a05:600c:3e8d:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bd9349ad72mr7762775e9.15.1797374358378;
        Tue, 15 Dec 2026 14:39:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm70506405e9.9.2026.12.15.14.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:17 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 06/10] bcma: scan: Skip cores with slave port at address 0
Date: Tue, 15 Dec 2026 23:39:03 +0100
Message-ID: <20261215223908.177979-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 8b00b0d142cf..1a771c2cc966 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -390,7 +390,15 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 * the main register space for the core
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
-	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+	if (tmp == 0) {
+		/*
+		 * A slave port at address 0 is not a register block (e.g. the
+		 * BCM47622 UBUS bridge), skip it.
+		 */
+		bcma_erom_skip_component(bus, eromptr);
+		return -ENXIO;
+	}
+	if (IS_ERR_VALUE_U32(tmp)) {
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
-- 
2.56.1

