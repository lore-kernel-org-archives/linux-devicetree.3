Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237758;
	b=WIYCxTsbcsYtgFdWna8zKhzylafKB/NLDEn5y1VMPvuBXsLdhHKQ0tWMJiQcH0M3oZ2B
	 GMib5+9XCZgCFmdJ4HumyGd6fhLAbWHJ1MGA3glQ/OxtvDaOVEpeSCdBbknJa+VT970qW
	 XTNiV4bZJJQmbsSeab1fWbkVCwA6W4gBYqgbwJrDUp0N0lCe4DXiIYc+ngajDRWyZy44n
	 C3kTYROgEdq/xKYS97OJ6AM/1FHS/U985/B4EGekxuDchj+v6zJ/qQoR3LslNEnIVC/4w
	 JN/84eHX0/R4wtRyobGHQ7cQyJKlnGh85xcV0YoavK5c7hwWIETTR9XIjdGHcPLXe6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=AsSdMtQokgRXjX1SBNHixrxMpGqCbboD9KNRONElG5jCg+4QUZ3ZNqGYbz0uTbao5UKO
	 KTRPiGya4ALsXeETfZIuprSAdqvO6Sx+CwJHRWw1UoZVNBPCJGwF0WNHnVOyRnvFYv+F4
	 3uQqV1mG1ihzmWHVtAqp7QhdKI470foSoVQR0vlPkWhihd2ibEaFPmcWRlM6m9keAGYy3
	 VNeQAlnuvqKFHZcWZ5LPPjZvAGe/9CoLN6Z40SP/SDswYKPtqB3YwqbtVPSxTZ141jqLC
	 B/UUzf9y1jMbjmd5+b9uqEQnjPeLG0Qpdwcxnc/7MN4mR67fr+DwM7TgO+SrLNNvIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GNMUD7;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA35760A2621
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA35760A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GNMUD7
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86473d9d91eso657073a34.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237757; x=1797842557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=y4GNMUD7o+XllUp8iYwPgXU42kKbJ2h8zcJGdzJLGasZmYLLlVlmcnCs8ZhP2OdSzr
         DrKGP4cT/2V1du+gnFL5wa6sVMOem0ooww6cbo8iBTRQmpBuCrw3C5VCk2zyWmKtE0kA
         dzEqiSAMRYJOEdt26rbR1vW59AL1w2O76X8Kh3D5EWG0T+iXqDrYVaIU4FddKUyeAj3v
         nD8B7xw3QLHUKiFbfDoh3jiKSMn8h/2cso1RGwdv45r+YCwKLErJmsWN9So+zJgrb5hF
         Plk5+Jofgy9bKJG4y6OMJEHzyuXeejgO4I+kLwQNv0VG8vpag3F4RzZ2E9upXssyQKYR
         tyRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237757; x=1797842557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=E+nqsZZDHoJDXtDQ8J1odBY5btVPy8gRDpgmCFnPqR0POAMxvUhLr4bqtoSKz88ufl
         Sa4Q1S6T8xpOn8R00wf53wq3dhpfYGrrBaM2DeO18NP2gKXFfNBZeWd5VmXVA80nEf5K
         z9ws1lXSxxNdsyO8hV4stPzpGqV820PfwvmdF7ZnvoH92+z1XRLpJkSIsP9f7Fs78dFQ
         ZhVFH0Uy6GzlIT+32D/uC2u+ggB03RUDZu8DopeU9c3spCRV7w7Gd6kkQ9oWDrx54Du+
         aN5e/HfGUPcGZ17qCKoH9ON39b8AkJUN/zHrmaqlMiKIKePyUXTFvWWpqJzBonsIv1BC
         6SKQ==
X-Forwarded-Encrypted: i=1; AL+hErFSdDXGNknzRZxXXl+aFzgMRuEhXBWqezccJBJMuxKHsd/D0Wcg8EV7c+zNDcsinpBMVn2/uAfHzOwh@vger.kernel.org
X-Gm-Message-State: APuU4Z8nskvjRXmm0ML+H67Znz8DTzkDdkptNecEkUQfFvA/5OsoZIkU
	E2vCLReVd4aTJN6D0Saqo3N6eNpNGzKCjKhC/Vkq1XJRSdYIK6420bQa
X-Gm-Gg: AZFdTZdDj/cjWc1Jw7XA7hlKgSl+ViabAtImEdz1JLwQXkTCwk9r9/g4C5fygpndrAm
	EzqBmllVcJuoPYG/TMjz2ha45Qzkc4hG5+Iq7a3raC7ja69WaFgN4deXpxn51Pg+L58zSZt2S9/
	f9juv1mfEiUyDHWqU/OqaovB25+odTe290a7gLdxRkdqnlPfPYse4zQdkXwLyvTbxhb2Gm16n8f
	dj4E0iJ2KD2U7mRjnDQ0IXxWR9FK074Jq4pGzCf3yvtLqya5KSmwam+oDSInyXGIw+2NJHc825f
	mtYuFodorXnFHwN++rC8PWeI2JjlCDCMSgC0NdpcZV8ld9DFbaTtyb9xOLFeYQlUaSlDofMHgw5
	vAaFoNd4FVdcrbrxtxnUTBahZKjcA1P2UZCn/1DwX1KwjyXKTi7HEkEyeyVWcJVvCOC7ZNjBfNd
	b7Eo3R3JFU39Xs8TKk/dbgLWG5Rkw2+pTtd7+VzabOQ67afgc9IuX7qWTVzNP3FgyprDcPpZC0Q
	tzc6OVHhYzo3xzZwmZckcHmQnCJ/wCeJNPqiQ1ZbufbUvRbDCnhRDmGbo9sc1/UqRyae7M5obFE
	AUNNEvdg1TznVs7YZFMwTVszLiswh2FdE74nYJZqYNM3qSI8i77dtSPDcriOY+/erovIv+ni3re
	H5ZFgc8gGMTg7fHqbq0UM3J1NDAjRPdvt5ZpoE75IdCrASy5jX3tu0VFPp0R5D9PXNuqgfVbbr8
	SAHllqVnmSLDK2gtp3GCaffxG3LHakaQ9Nc9itv80ohdB07xencXavkU+Rfqg0tkT0RsI3lnLqu
	DXu
X-Received: by 2002:a4a:e912:0:b0:71b:89ce:bb6b with SMTP id 006d021491bc7-71c623dfab0mr5159290eaf.63.1797237756713;
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:25 -0700
Subject: [PATCH v13 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-10-e5ffcdff34d8@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

