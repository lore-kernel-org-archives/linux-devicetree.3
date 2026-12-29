Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535901;
	b=Rg1H1Sgb9blGABf0jLCirDR5lZOZF2RVsQRTDbse+JqTNWbzbGFP/GEIicEcy1LtQsrw
	 OYA0FW6ttXQJ9VEe/0xpHPEE/VcpLJy7eoHOzW4b9r76YZOkReVRC0zMNop45rMy2GG7V
	 1tw14sKclVIDA2/o4GdcqkjXUXVUmTixNfCh+UdiUFFhAXHE+OAV3ASsG6tfjf/vRVwaU
	 kMh4uz8dVo8B9jMtjdRcNND8aw5AOr4MZaXMZeCzY2v2Ge5o0/f8q/IVe36avmt+ka4ri
	 nqof+VhjKB1cDqHnw10O+tn41om0ylUG3bh24aOZidNy07iGWkPWs5bbCWjTVNnbDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
	b=KG9Mi4yQ/loUieeBp3NFYWAHsVH1PHtPVeZtQjBV4Jox+qJmWz6drhl3G78wt6afF772
	 e916Ai7At9vFJqibYy8GdFH/jSc/PFQJ8FZtxDP25ggm+QHyvwsqXCBK4+w2S8MBOtP41
	 0Fz5rYPpIYN3GkpjYPQ1mE2y2ff73oONV2VW/Cac/v6lOZtnSORHk0pwj+gBfYdz34p0E
	 kmy5SBHl2B+SUvQsujbnenIcS+lW+Rz9sBfaGrZjEWzY0K1BVH61jOuO+NBlBqMXy0gut
	 ZOa4xrrkGSx/Z7xJuS39G9Ro7cXbqJMWGaQ7kpKszAoyPmVQFnPQLqdh6N6TAAzl/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3baYX7Z;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80AA606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80AA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3baYX7Z
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so4734342c88.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535900; x=1799140700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
        b=E3baYX7ZmUdJt2tNpGmqA8XwHv/KWZCBSLGKrDKbIjy+cZ+p+S/DAVSr23jcqshIyO
         I8V9KvdKspWN6tyaTP7S1cc5Bcq2OEeDF3bWKTdnKao4j1Y1HFD115HfMt7u7vR0pzPs
         pAQ4mOCw9pEFMvTi10WwSto4RtOfATg9gi302Yx/Cf8FI1XPgJZXFRtzbqQRMDgiQ2Ke
         N3qYp9YAot091QZXbBn+N1vg/EUDyK/d4mket6eISdoTjP9eZFWbiEakLhoxrY2qR1Ex
         1ON1i4+Gj10VQnjhs6wQv1fg0zSwswKte1hO6mjQ4FP+YVoBRHRTUjB0HG99ipHOehD1
         2/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535900; x=1799140700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
        b=x2oKLU9PeGJrwlCzpfrJf5rxNo16zd73JvrtfdSzxiJlgGiWsDGsCavl0Not4pXQ+p
         0ezDIopxH4DCFBrtFLl8DD3yIoRi4+RvZtRFV6rMawqMji4h9l23jDOrlNYwnkZbf/rB
         H5G9Q3sc4I9z9doEXO3IrFMlY8DS68AjNC5a8WaLiybQkSGWbdhciPPwAuhbqqsJKMN8
         f+cXwyvx3cch3TOBnUYCFcLaS21v64pr388bjNQ0wvHdGSYKmDjDEvJgUsCZtlualiy9
         7kaRw4D6HoBSM3n1wS8+nEaLFYNtSLghhStBlwbFumbc3Losl0+07MSh0Ei2b36Zkg0L
         03Cw==
X-Forwarded-Encrypted: i=1; AL+hErGivgBftLHUzk03ga5J82WdGr/87xQOOL4gvdsqe+XlzMEGtOXgGp248BXQfFiSSJoLWxXrwn4wayI9@vger.kernel.org
X-Gm-Message-State: AB4q+uFUJ67sRfOp2fYeDhIPZonPvOFfFv7jZidBxNWuJe4ffgG7E8mM
	aUT4cGOx9duFkzrsg9OqsUaB6eTGq1knVr5NddZr1GbDseqDZhxGo4jJ
X-Gm-Gg: AZFdTZfPSupcmrhUX0wpWKIqJkz0jB6KjCjwyDNgb1gT2oyKkjRwwR1l06utydYgXyf
	j+gRu/oI0RAm0u9ZF4cyOLWmR1SvM0dk4FbuMA5wx670vnwAqIZ7xOeMkps0BNngbYiQmBjsqqA
	bGRxMsMQFfTOO5DglEvXI3zX8BI2cvnY5qcL/HifF5OpKLNHMvX+ROn0csa3mxiImOGQFfhOY/H
	zengVj1a6J4UHaVUatxTEdEtQMTNo7dMV2H/VdUyO2liBO+fFLVIFiAT4r6OH20Z6KD2GYI/ca9
	7nhTo4wzFQL9exCn20GWvr3BqcQz+1YAQ9IrAtBPX8dddsa960kIQzdlYWjTsr2dWWJYdRZEzpk
	uRkDc+IvcvzYmeG/zk4s7BHt7BPCc0l0v0psORNzXMHjIE5sfIJwiJOq2bLAggjdpYh2usUxfJE
	RFptAGfJKMrA+kHdIBSgPWjs1H1VfgxcfUU/GwvjAIYKwB1zqrAw8nTMW9+u8EKWd4U/xuXRfHa
	V/8Ry0oHB6QoSlHec9eF8UjL+lhw7KmaeNINI1vZ4whBovxQYVHEs/FK1bnFoDeZ9UvC+Em+XmZ
	H79IN5+GGHrjUaRUK9YpGuUsfV+nAc9QPVzmArP9K+bD+5isJ7TCoD8mJUQa
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr20372718c88.16.1798535899744;
        Tue, 29 Dec 2026 01:18:19 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:19 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 2/6] media: i2c: dw9719: Add support for DW9800W
Date: Tue, 29 Dec 2026 14:47:19 +0530
Message-ID: <20261229091725.345469-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add support for the Dongwoon DW9800W bi-directional VCM driver, which
is register-compatible with DW9800K and uses a default VCM switching
frequency of 0x60.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 3b7ba88fd67c..a2cb94d8d800 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -72,6 +72,13 @@
 #define DW9800K_MODE_SAC_SHIFT		6
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same INFO/CONTROL/
+ * VCM_CURRENT/STATUS/MODE/VCM_FREQ layout and SAC handling) and differs in
+ * its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +86,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +152,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
 			dw9719->vcm_freq = DW9800K_DEFAULT_VCM_FREQ;
 			goto props;
+		case DW9800W:
+			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
+			dw9719->vcm_freq = DW9800W_DEFAULT_VCM_FREQ;
+			goto props;
 		default:
 			break;
 		}
@@ -189,6 +201,7 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +457,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +467,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
