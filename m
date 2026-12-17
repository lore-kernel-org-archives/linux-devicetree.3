Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535806;
	b=GKFyY3oBV0IG+SBQ+la72zXBW0iivqSV6GzTQGE2IJ/k/b0L9pmOGS1zQVfBUa8EYbpz
	 hC2h+0+nAYnI2QwMpTwNzV86wgJhx+djzXM4sMr3fL0bpInrHW7JjC7/11ULFcjXsQM9Y
	 9dtxaUFeywyPQaY42S5FdTBVu1tFIXssV08KTqhHjSfVSv5EPkPPcKb8nYHDE19nhxZuq
	 ozVm+Af+jV6desZBGhEIUWIwjLRCyxfkUzFtO7B/jcVGiilcrJayvE9R9/h01AZCtysne
	 hel6MaVK5NE1Xgpuh2NjmQxG6Ip/4RGXR25LdyQ7Ilj1v23Os13vRBEditmCb88et+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
	b=17ui7B1w4p9yTlYhJenOwEdoe004SFR8cefROZIEF+9mjE6ZbbRH+aFS+GXE+cxk3okE
	 +4gkTwJEL1/lV5L505D31JQkk5JA5jXGM6LYiOsSkBpr7BSdXHWKKSh13EJ4vT8ICaWfK
	 Z5QxgOzvzOGx7u2/yZYMKGQcrumtb+YFL4GvfUGX57EqJRGqRGbHT3MuNPZxfNINWHUx0
	 XaPiDWS9t3GdphqerCsfg6wIQmCesMCQrFMCXlbfb/VIrzTIMZJlAAM4iqS6PlO+GZoV0
	 OziKyZ+QkIQuUUow4pHwLh98ZuiiGMDx60avoIbX+pcqasH66eHv9n0OiVuBlFcdbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78888606A6AF
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78888606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566eb60272so199866366b.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535799; x=1798140599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=olLeC89Tn7d6rXGkqpmPZld43iqRa8wKNKB7HEsKNruFrpq5aFj71GgaaRkDFSlwf3
         Hvwbkfp98DgJU7e6bIFxl0nkOZgIF4GnFKLfnYiUjS6QVtmXdzOpMmBJsIWuTWtNzTXO
         zYNS+tA50bJpQjUYlVuNYuMCEl2CS08PFvPr2CRTNHELhgQX+G5d2gV002Ob9cfyacot
         ou1yMRQcmJguRlRHsuSvDLjFNGuvjgN9uo7DSgCyqXZltrQSzo0N/rvw88dgDHjnN8P0
         HNt+g4Y3SPiRFXDrMWz8FxtL1W/epmn3fgMVTPNk2YFCfVx7cCH9ooU1nhuYMuJurQLg
         oAMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535799; x=1798140599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=Q+0tnBPJXWXvsc35pcQdj3LhbHocBGZG+86ip7jQV7H3+O40G08a/fgZ03ow1Q+rLk
         LyZPzb6XoeGCeZI45j/mlpD1gkRxUGsSxsdx2lTXtPR6iRY7AUKSnZZYrc1tPRrbBn9b
         36PQsd8+D7IvR+Ihut0//qcRmBxFrMJ511Xryt9wnigOFMtbbrIhHxBXBqTdsWJ3zXt0
         QxbmLBOWhvrYiRMQHK9mKOYqwjR5+5zmSek1jtpsdB7uYvt3dhj6Ozi/D8IAoXcAScGU
         MFRZObnM47T/rRy+tMVEybbw0hIgiG1U90xF8w8uuIiMSzDEuw8uEX7AniEz/R9bsSsQ
         2gng==
X-Forwarded-Encrypted: i=1; AL+hErG3kNXvG+NBreU/BshQeSdzZCvKmky/k/79NTN6J8EQunwRT4t8T2Qb0BXPUA5/YiaTCkmrd0g3JJhf@vger.kernel.org
X-Gm-Message-State: AB4q+uEhz0QCeygTBY4kaiQAGqfIMyyCKNbu1U1cCwdYZMb4Vd/spEde
	SbuJNh0M68BvdWXVnxAISwYTO4sxt9GGxTw3BEotr/rfLrNSgTRsq0YF
X-Gm-Gg: AZFdTZcJTA3WbT6TGuRJmm9IQiru/YDh9E/UC8skTY4jy0vVbvl3aerXhUs7h6Q2gh4
	rCbFx57gqSOeaUwR7A9uEmmXiJ/1ypEQco3nK1H+vifTvsff345FFe0NMualO8biEg63KxYK2x4
	UKAOCt418IIkBc9PYSgL/qfrYDYcR4q8JlrioZUeK9PtUI+TLagbW9KNzB6faw6ITjtQztgWTIA
	BA8hYB5bV2Zb1iYEg8VR/xOGhY+iTpCIipc+3O+Ikd9dErug3+lHAxPUP3yA+7cKnbyNaNNibgF
	7RBtMbZ/J8AG2GEY+nlr4Yr9dzApY0X3OJipVYXgUPhiu6qnbJqddcOO5trTKQMzSihu9/UVZ3w
	xLbdBGBoZWprgxWsZEKMXOwLHT25cUQEQ9jml2NN9Wm+9/B5UxrqLXejURXpuxsgxgVQxEK75l8
	2unRbZyg7UXsVIoMTmZirnLAvU9zV/YUhOokjBPw5rtYG6114aMnsyVWbOLyXcU0Wn7WCz1C1rw
	03oHRpoxYx/atP/qrJipPmGzQNpDjpCk9EaOxLZQhoh0tcjxIAqyypMGEIz5VQplhwbxRpATo6z
	rzLylyw4DM0VLUln+noGA3PJISdJjWEFgXX2+X4XVrIiA2fuyHmE8j3oPM/FQ7VmG5+pyPX/NYJ
	43LMGW4CK7SOcFhap/aT8uuQnSHOMzxYgB7rzPKOfXfh4FLlCz8gYo8X6JCjljQ==
X-Received: by 2002:a17:906:4fd3:b0:c50:8ff9:4f40 with SMTP id a640c23a62f3a-c56a3569ed2mr208982566b.11.1797535798614;
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/2] usb: xhci: avoid unnecessary ERDP register read when clearing EHB
Date: Thu, 17 Dec 2026 22:30:25 +0300
Message-ID: <20261217193026.24565-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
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

In xhci_update_erst_dequeue(), xhci_read_64(&ir->ir_set->erst_dequeue)
is currently performed unconditionally at function entry. However, when
clear_ehb is true, the early-return check ((temp_64 & ERST_PTR_MASK) ==
(deq & ERST_PTR_MASK) && !clear_ehb) can never trigger and temp_64 is
immediately overwritten before writing ERDP.

Skip reading ERDP when clear_ehb is true, avoiding two redundant
uncached MMIO reads on every xHCI interrupt handler exit.

Measured on a Xiaomi Mi Router 3G v1 (MediaTek MT7621, MIPS 1004Kc)
with a 64 GB USB 3.1 flash drive (SuperSpeed BOT) on top of
imod-interval-ns=0 (with 6.6.119 xhci-hcd/xhci-mtk-hcd):
  - Raw sequential read (256 MiB, bs=1M): 107.07 -> 111.87 MB/s
  - Direct file read (64 MiB, bs=64k):    92.21 -> 98.13 MB/s
  - Direct file read (16 MiB, bs=4k):     12.51 -> 13.39 MB/s
  - Direct file write (64 MiB, bs=64k):   17.52 -> 18.54 MB/s

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/usb/host/xhci-ring.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index ec278a9f9540..3313104ef5ca 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3048,7 +3048,6 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	u64 temp_64;
 	dma_addr_t deq;
 
-	temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
 	deq = xhci_trb_virt_to_dma(ir->event_ring->deq_seg,
 				   ir->event_ring->dequeue);
 	if (deq == 0)
@@ -3057,8 +3056,11 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	 * Per 4.9.4, Software writes to the ERDP register shall always advance
 	 * the Event Ring Dequeue Pointer value.
 	 */
-	if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK) && !clear_ehb)
-		return;
+	if (!clear_ehb) {
+		temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
+		if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK))
+			return;
+	}
 
 	/* Update HC event ring dequeue pointer */
 	temp_64 = ir->event_ring->deq_seg->num & ERST_DESI_MASK;
-- 
2.55.0

