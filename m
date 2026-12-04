Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380157;
	b=zLhGKOLIa+XnosNASwv2xaCVkmm09mzZpwglKGsb8eIsT7H9sFOfhvn9NBoKlIQopRqP
	 e3mWOt8mwke68Qu75H2NHr0w3BYJM70ivO8uCd+oKb+kJH1yHO55p4muju07LBA7vBtWp
	 uCrgwTxe3uS4o0m9mZhDQuZxDp3RDTEjY28Q0k1I3O9nFeyr6GYDsv9vdDXTSXU6yHy2d
	 2m2NeTfKNGPQSOtNaicujuOAyKPJxUsVpKh3WMNKqL2F4ErZNtbQqSH/rujihR0vTNS0X
	 pXZn93vAJzqAhBb6YcAA0UNY0n4Cm9gcCgBVvWz6J6cC406iAWtYupT/aaf3iRiZSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=NXQOV0+GNqBy+OZMVbCfHqbGU72fco/9WmM4opYa82PwkDDh7JLJzXWm0SwwVepeuKKU
	 qfVjgR31JXbyYS4xtgkd7cQgqtuZPTEXK9SISzliJBWjQr3LmAMBq6Mdz5m1mfe80Bqjn
	 WiVPr0PdxH+UFMvcMNk0mEZuepERWuBV3oeGWOFV+dATJwkLZ2255u/n/5ut5Q3sdo5gM
	 /SBbc4/Y25rUAWJt7jEypJt2JbEON/+AgEcRkgYIEmuNmTXhsz9X63XN7tRfg5WQr7mSP
	 66LXDJVfyOAHRMEVzaiHdvN6tUDgg2EHE05KJMurgHCKjtB2doEiH1V7iSM/4qsVxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd5fy2ur;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA5C606A693
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA5C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd5fy2ur
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b9c2e78aso436728a34.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380156; x=1796984956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=Rd5fy2urz5Qoydr0tecGy0maU/1WvpgBXuaFl7M2P6mZabjpGEsJVg4W1HrSm+IBqL
         ecXifD1aUBFU8bkasAnsf9zOCH2bBiC9n6C/91tt/xTL3HcxpOUF8QfGvpiMSQt5NLye
         MBMDoJAljXmgmDI85TvE3FkSF3xksjf8CXFvAAEPACkAPDogEG1M40wfvikXt4rLSaCG
         3CKg4xJotojs9JT0hF4o6hSFr8KdZurezf7L2H9sac1bBkHVULrHduxiwNLr9V5uHAsw
         Xjtc1T3bTD/aruJeRglg3s8HODVyZle565/yZRXHigKnMwVuBG18hjydZyTq1ml0Ja3a
         MHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380156; x=1796984956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=YJnl0k58npToKhO2YNLMcLomPWjKcsqPeFc0th6dr4/yUVkxRQo67Gpqb3Dl+bqBwX
         yYqfAHQ5Iun1MvbtYM7rrZAdSrIsgLU/I3lCK7reqRwKhvC9KBuaGEGkwHlE3DnuFIdX
         viPyuHD2Hiocka3cJdceaW0JbP/Mu14fxI5Dm0dfnSGbZZjC7/7V0/PkhH4inN9KACdq
         CAvejkMLuQZP7tPHs3rjMhGwtXl1Q3wwOsj9W4ZAztKkiGVen4jmkHXFQb4gu1dRGoB+
         XeT0YeaPzKIRrgk/vuiQPMaDf5VtqsrylPzQDEk/4mACJS2HBts5sTIOADmwVa1RoNp8
         Iu8g==
X-Forwarded-Encrypted: i=1; AL+hErGvZsagBOBwQKp9ok/VbC7e3vkXfbN+zc5dm9K0oyu6LCo4G2HXaZkVZG4VhkxZMfnhkVVhmAvFMsiu@vger.kernel.org
X-Gm-Message-State: APuU4Z+nYTPwJu6gxdFBX5uC42Mo2jEXtOcE8vmQ+u4bpJm2L+Denh3z
	rexvOyRTpekDLQh8l/iBEUtpYw4rEgUAEOtsYktt+nP0nhlzDEOmUwQL
X-Gm-Gg: AZFdTZdCHDEdQ6M5fPrs+KsaPW+fLReC9eEbIlRTLSAjgZszcQgncArfbW7Xm8aBMHj
	2tZbJdPIAgBnO8iod0/hD8IuLYr1lM9T6EuKBAjd4lWILCyfp2kWux5kAbvJTYrOQZnQDBYQfkm
	5H66NSDL0o3wR4vH67L0EqM7+rgf16pw2DNTtCU5JoHyFmqwg7gtKg0crdasbANBbK9aDQC0YIx
	kkscl+y/+dMwHKxFpSxhPZUm+AVaN/7AIe4h0m192nips4dJuIh6SuI7LN4KhXB8eh/RO7FTdIK
	9xlWyyHKT3D1F/bR/9dDz2UGYhYBShksPWZP2f9z9d9BRLh9mM6zpi6JnzPlaZIPk4hb4qQ08SA
	6XKdy9KkfQT+dcfzhP+/PWTgyZDqDxhHUSgEIgcwh1SZjM6nq2Oiv0jMr3u/6KOPu+CfHDHZ7nt
	sN5LNZLrV8+/H280eO396ZScTHMYrrwg/rf4P6Wpk+jc3EZbHz/51bVZ+l/ULer/Z7uJd42mV5b
	bd7JGSSDYC+z9QyjDUfkq8jbQAJ4A7QRiDDY4DVR3R1AiueLAGGxwO0YS1selHW4k19KHMlTYt/
	hgAFO4fTqc1+1gi3fqzL3CvZpzfSMNXylR6G0lQwk3Ou8b01lDM/d06KPwonH7pEed1eawFVjqY
	/KBVXlBKdUJODBs0zxsiXhKu5LEnuLBqSyEB3vpzKFGiTY+7x3v+WfreYksFP5zvPnmj1VVnEZH
	tFkUBQ6XL6DCiJerlkxgIEdlgMAtcbd3e/MRQan++i2GJzcjZxCJTVz6lgM0MFka12eE7pBuc2N
	KA=
X-Received: by 2002:a05:6830:348a:b0:862:c685:84bf with SMTP id 46e09a7af769-863f892762amr1483240a34.4.1796380155767;
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:52 -0700
Subject: [PATCH v10 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-7-1a9fb4f79635@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

