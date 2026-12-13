Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161674;
	b=R3vepzevidVSPUZ7lGGxe+Tdayy9TYyIzum2wA45w5j9pbBc9o2kLnteiLaQ2HQsgcFI
	 s4TCfvwOxtsHxuN9tzMdlIgqHheN0ob+HGAz179x68YaqiSJ7sSMkL5CW9pl80Qsx6LSE
	 W+iQ9r4GHqUdLubdKt3GY8jEo/VU1WdigC5gqE+29EC16SktHBEMQXL7H/sJnFEogGSmf
	 /s6/lJGBkNLJRI3fj2FJnbP2zlt8lwfx3v2QN8Zlqvl5juT66oR0/yvHCN3r5MqwRMoZk
	 Je0oxGxY9RY6Eiw8uMn8TsjHciNm1whb4A8WPNwUww0yCaOKxcUMwvrgJnJgr9cuERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
	b=d+bzMabCK+TrWjFkmhFkQoxuGi3UzaEgBKXrIHDvcSJ3X9BWmbTsmlQCWOzs9xdwtua0
	 FnlDQgz8Nr5J8Q99buxCE22hRyC1WjbiR5/LbFzFz0Mh6eYHB/Qk4CmLmW/b4zs461p9D
	 /T0p+OXmVcHDrdzcS4BNFw2Jf2VnSvsws+6h5sSL72vQRh0Gaezle8xSC+R9uFEyZ8t8t
	 00Sl4alQIX3s+TApzr7qFTyIKZ2//vjNaZqXy4CihLqRsHUaoyS1nrbZKQlytelTMhuH7
	 4TNqvVu3QHcfacC5JheJcHII69fgxpkA0FU8XFze9suFEgNnaLdPVdZ8M3iDDjcDY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2440B60A263B
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2440B60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5336a723adso299797966b.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=qJaN5T3898fhLaxUQNZhONMRazlww699UppHTxCIZtwqeNNILcYIawDy0pPyJ7eVRX
         dSIC/RJkOv+khlY5UxIr4eO5Lwh8V5OW/81uDRbH/SkFfpIw6yL+5PDda1gbRbRntSSC
         poOofZod/zrxvyIqYEgtMetv2uOL57Iluvv3yRcjXinW2Y9jsfUhpuDryl0/s9YnTyho
         UnmBNoNkOUVZ6JdoHuiWHE21UCWvV5hrA3aWAMQCYA0Wp1yQuA1xjLqsOtYOIPYA/8+T
         rIPMyEW30t2NWv+CN9fKBxcB8ZBz2Sk/e9Vfmgo2As90hs/LlFheP+zKbVvWfL3OFjHk
         cAog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=kuypiW5G3NrexR0HtBrZDfl5aSn5+BCQnKxOrZlYNJxuyXlg9KK3urr010ML4ubOoU
         eW2/BTqtgm6+of7Ebi1oIWecrgkzd1IR0+oubyO3GT6WsHeBZRoZw7bgwGmGfurqw4hM
         feHm0HSOUHD9V5Ho4SjZLRqrwhg35gywtGDs66e5ZBFoBdSNRq+agC/OpWHQfcxIQbN/
         ISOad5YYFxh+sGb1JFRtl3fLGfG3IKM9sgZYdMj+t/AVvWa2lJXffHfyGx4MSDVKxFMW
         1gL3atUaSxH2WWHWxq+RA2QSB5XjLcC+9H2l9U+Osp0RKkJMQBNDbyEoA0w/brCUZQDW
         57eA==
X-Forwarded-Encrypted: i=1; AL+hErEq/AqIkZVQW+2izCO57UGKIIdfcm5gupUh7AYmzavGOlGmXx1rZUE7FhbXhMn4t7ydLqMK2Ot5JmSU@vger.kernel.org
X-Gm-Message-State: AB4q+uHEkUEybPZIpG86RefmPP3ifW0aL3xtPv0O/qr62pqm1vLbZH1c
	nh9BbrPLk9D5pMe7SzKOXL/0Tw/+MDfN0wGLTbRW2QCW534wk87mWOCwmJIKpUIb
X-Gm-Gg: AZFdTZetdMV/1W8UU/q7TVDA2MEUrHFjdjQsXqoTVJ6eJReNQMpvnFDn8rMNSy9wYAj
	N6x6ByD+qJ6Vw4zgkBPOOqSlHtFT3pruF/4xn3AgaHu7UzYg5Tn8RcnN7TReg+0ZRtry1X2x/Te
	2f0+eIj7ye5WKn/vmZ2aWzKgvpJwfnkQ3hCL+yDKen+ThENvmNc9wL8K2CLNiLR83oVOUwcxbKy
	6SCALfEsIwsKMODWGf/SSeo68wZoeJHmTnm82UFzO2vhue3Sd1wg6QLiddqqih/KRZAeWLcZlKR
	rUDMI3ToWQloRqHQ7IR+4GZ/iWcu37vkvFF4zoDRmhEEMCT7MqdBwSYNktYSbzGDsB/KwbQhmGY
	TJrnCSvLYw0Mpk57aQLAC7x5HHDGiyABA1SCRy5GXC6Erm/HxIwZWL3AvMMUkIb8R8TMWvgAd6i
	LD3hwxXpB/6TdMw2aw9u40y57t1T6YANAA9f7FgRCigE2m5wk4SqB2grfIirKHrjObLTKGr36V1
	UhRZ77i9Ze1wad52tyJfzOQVYjGRxyB5AtwwE0fMbm48X0zat3kh9vPvXeg7YLvzlMNxJD3cxI5
	q5xVLXxPSD4NDnDMs9IOCcfqSQ==
X-Received: by 2002:a17:907:944c:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c55ed956a3amr211557766b.2.1797161672482;
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm57297766b.47.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Sun, 13 Dec 2026 12:33:44 +0100
Message-ID: <20261213113411.2139181-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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
 drivers/bcma/scan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index f764e7d1c573..7c4dbac4206d 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
 	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+		bool zero = tmp == 0;
+
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
 		if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+			/*
+			 * A slave port at address 0 is not a register
+			 * block (e.g. the BCM47622 UBUS bridge), skip it.
+			 */
+			if (zero) {
+				bcma_erom_skip_component(bus, eromptr);
+				return -ENXIO;
+			}
 			return -EILSEQ;
 		} else {
 			bcma_info(bus, "Bridge found\n");
-- 
2.56.1

