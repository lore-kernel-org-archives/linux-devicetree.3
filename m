Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533932;
	b=Hai8C5xaQRcPLMVULGnx5HVvrM9mst8+dkF47aYQ7LjQPxrXjkA9Fg+k1Ktx4rjARsnv
	 fVxS7VjJBflG2cQsyuSj2XGGmN5q2kXgBqP90hetoTX4V+uy6b2g6jHBDkkZ2MRDDIO/0
	 n/dfmtVWrNobJa8xD5Ibifd+jsP1FogUljLF+hc/IXzlwqtuElUxW12gp9QH1u42LniGD
	 eDlTX51L5WjJl0CVf0xMxrFetCUDpQVXprllZmbXnOpHaM5Y7vS+fBHjvSuimV8iPqjIt
	 N1JT6u4AU50WFB5TuSHpk9yE/JYdAB0yD+SYVWplwfKODFqIHnpxEFSpPGCHD7Shjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
	b=ElzztjieE31k3XQmgFPx2QbYba4ExYqTwQAH56HEZ4y2Uzjmvj/ZrXVOMMD1UzxvFknh
	 I3d2VA+A9owakpkug0Nr2mr465ySHQ01d9tuy0q6QdcBsvrc29yDSkoIFlKwfF889Go71
	 Y3WLQKWPfJ6ZjDkqMVoumU80RW6f3HO9hlJNGbBpHKe36HAmJUhZ7JQL7Q9Tn1sJHpFT8
	 T985VFjaKA3lC+vnrvK45My/pjDP5gwTggDfPDTv0dm0rQGJlmxBMrzbBIPoKgE47POre
	 FqYYM9CtgYZETlrrhMvuSXaEeBDaBJ2gPPb3j0THJpKsvXn5bNFBEhfQOitN+xyXSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kToR25nX;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251C360A380C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251C360A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kToR25nX
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8650c6922d4so426480a34.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533931; x=1798138731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=kToR25nXEPtfG8PiLhVOEpVjdAGgaj/und3rnJS+ZOvc39kXrXy45Ow8VkTFL6ALxx
         nA6ld2UJ2eW7Gihc1XBHH7qT2z5pkvtCC3qo8mpu3m2wGUkIEMLU0hsCjSOLeaIb+9DX
         +2Q5J+XsrJ8X2i7V6p46kU8eNf6I5JZSqAtHp/qhIrJRUvnuze7w/ZBi4++SnUfwVcAF
         t81da2dELndsS3AxbnGqm7KzdZVZrZPCmbkz52Tx3FEeTrlTPaTRiohL86aFCSH3YlhO
         cKyAAdYi1eJd9ouzC+znyTjBj/suIVueAOX2on8OfV3nJD5TVZjIrn1EMCpMx4RQXIro
         Csng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533931; x=1798138731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=bloww5FELlFe00JG0pFl6Gd3hVI0QJ2m2TdaNX3W+kXzUeozMICuFH2/FHpLC2kDkG
         DftrsuzUU8/1+MCA4Tx015Pzzk+ssp6z5CaYqofJYdhgDDARn9DNWPJjwgJWZRo0AYBr
         RdT98Cr803lr3ALdR/bXxgaXsW1qPF6nAitODQVGUZsX1DhA/a6k+QGfTeVnPkscb4Z9
         0RJ0Zmwyt04HrgTrpUSiaHGFRkSa8thaGcGsGEtM+7hh9wi3dtbP3D2qlvdRvz/rXGvm
         IIdDFB4vTyEcNuZ8f11Cx54RIaeqKr4xmCmqcs9mc6SVUg7tT3/1xRPH8KC8gu2Rm4no
         Nxhg==
X-Forwarded-Encrypted: i=1; AL+hErEbiP70b1AMvSzB/lcbbEjJS/p0u5L9QmINpXCRw6rZ13aCs+zEvqpaqe5iSVte8L6YVcg2h+bzOStw@vger.kernel.org
X-Gm-Message-State: AB4q+uHlrE/9hy3Sp7nttlAA/o9vCcO9Velbz0HCeETAwMCcpoxLZg5T
	MTw+FKZ3EW7I4HGoUZJdVVkTvjhQkeA1WDBTz06WcKnpWJwCHJOlV9HsSzTtMZXwf8o=
X-Gm-Gg: AZFdTZdPw3vnRqN6OmLm7JeyO/F+vydYEfG6OqEkFCRgK3clFHBujvT0cGXh4cByoTj
	O0blvgQIXidlOg8L/tIZWIG4bTvQUR3+PtATJVQGB75h/rCrcdO7KjILLCrYUtjiluVDr8ceSQn
	nbAlx0uQhcFzoURr9LFw64htmalt8ALy6+QtV6QEidYmSVE1LYRWVYiSwpon8PCCGDB2oS80i3W
	++2Sv0im2bSCT4gTxqdRbBtOlsJ+yTO5P/2G9ThTyXkMK79VA2vOVB1Beq/9Lg+ASmcRp3mYmYm
	0dHNXJHw/PInJfRAUdonex2GDtjbfrAxzHvfSeJgKuROUQkb2g9aRDEeKdBoVKelOIz4NtXO7du
	9C6HKWiTpDd1M8HRRBUSEjtD3h/3OOL+VX8gVGyFw3EFgc8lPLHqiceeN1biUrRcpe1tTiEC1SQ
	nbsf8oWNwY8gz0/rPj7HLEm+OpdQYwkz6Mt1XzhzFQWELoMzjq/RlCvXS+NKGnHDJGCJG1riwXL
	yv5ttYqaDK8K+HLHSHZY/1rHqj7Ds6zAvgKu3ykQ7RWmqdyR45PRcOstsS/rIEbDB6NGfEhpMvJ
	fnwnz7KMIYmLcamGAcJGoCdNhmGyARcLVWQeXFDz82ET9oUz95dSuviTsnHSdCkxdqWILhvXW3/
	4yengCHZR1ynG6NtYDyAsKR/BqFx7erwCZ93EhdKLT5qps/m9B5cAd1JOy1WK8cKVlSGr5CJMZh
	GgfE1CoexrsJEE0Pnz47EJeuN4n94LdJb37GivNJoorWqS9qckqDCXdaOvxytcvRcHOVTXXuNXO
	1hn4L2kyzepU+j4ZSDOH2mw
X-Received: by 2002:a05:6830:411c:b0:862:c3f1:6353 with SMTP id 46e09a7af769-866303f6e67mr2264941a34.11.1797533931118;
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:41 -0700
Subject: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allwinner D1 uses the same receive trigger encoding across its six UARTs,
but their FIFO capacities differ: UART0 has 64-byte transmit and receive
FIFOs, while UART1 through UART5 have 256-byte FIFOs.

Each UART reports its FIFO depth in the FIFO Clock Control register,
as on A523. The D1 and T113-S3 register maps omit the A523 RS485
control and address match registers at 0xc0 and 0xc4, so sharing the
FIFO depth field does not imply compatibility with A523.

Add a compatible for the D1 integration, also used by D1s, T113 and
R528, with snps,dw-apb-uart as a fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf5..1e41fb8d359e 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart

-- 
2.53.0

